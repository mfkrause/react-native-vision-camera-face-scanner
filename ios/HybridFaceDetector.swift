import CoreMotion
import MLKitFaceDetection
import MLKitVision
import NitroModules
import UIKit
import VisionCamera

class HybridFaceDetector: HybridFaceDetectorSpec {
  private let faceDetector: FaceDetector
  private let motionManager = CMMotionManager()
  private let motionQueue = OperationQueue()
  private var deviceOrientation: UIDeviceOrientation = .portrait

  init(options: FaceDetectorOptions) {
    let mlKitOptions = FaceDetectorOptions.toMLKitOptions(options)
    self.faceDetector = FaceDetector.faceDetector(options: mlKitOptions)
    super.init()
    startDeviceOrientationUpdates()
  }

  deinit {
    motionManager.stopAccelerometerUpdates()
  }

  private func startDeviceOrientationUpdates() {
    guard motionManager.isAccelerometerAvailable else { return }
    motionManager.accelerometerUpdateInterval = 0.2
    motionManager.startAccelerometerUpdates(to: motionQueue) { [weak self] data, _ in
      guard let self, let data else { return }
      if let orientation = Self.deviceOrientation(from: data) {
        self.deviceOrientation = orientation
      }
    }
  }

  private static func deviceOrientation(from data: CMAccelerometerData) -> UIDeviceOrientation? {
    let acceleration = data.acceleration
    let xMagnitude = acceleration.x.magnitude
    let yMagnitude = acceleration.y.magnitude
    let zMagnitude = acceleration.z.magnitude

    if zMagnitude > xMagnitude && zMagnitude > yMagnitude {
      return nil
    }

    if xMagnitude > yMagnitude {
      return acceleration.x > 0 ? .landscapeLeft : .landscapeRight
    } else {
      return acceleration.y > 0 ? .portraitUpsideDown : .portrait
    }
  }

  /// Maps device orientation to the UIImage.Orientation that MLKit expects,
  /// based on Google's official MLKit sample code.
  private static func mlKitImageOrientation(
    deviceOrientation: UIDeviceOrientation,
    isMirrored: Bool
  ) -> UIImage.Orientation {
    switch deviceOrientation {
    case .portrait:
      return isMirrored ? .leftMirrored : .right
    case .portraitUpsideDown:
      return isMirrored ? .rightMirrored : .left
    case .landscapeLeft:
      return isMirrored ? .downMirrored : .up
    case .landscapeRight:
      return isMirrored ? .upMirrored : .down
    default:
      return isMirrored ? .leftMirrored : .right
    }
  }

  func detectFaces(frame: any HybridFrameSpec) throws -> [any HybridDetectedFaceSpec] {
    let image = try frame.toMLImage()
    image.orientation = Self.mlKitImageOrientation(
      deviceOrientation: deviceOrientation,
      isMirrored: frame.isMirrored
    )

    let faces = try faceDetector.results(in: image)
    return faces.map { HybridDetectedFace(face: $0) }
  }
}

extension FaceDetectorOptions {
  fileprivate static func toMLKitOptions(_ options: FaceDetectorOptions)
    -> MLKitFaceDetection.FaceDetectorOptions
  {
    let mlOptions = MLKitFaceDetection.FaceDetectorOptions()

    switch options.performanceMode {
    case .fast:
      mlOptions.performanceMode = .fast
    case .accurate:
      mlOptions.performanceMode = .accurate
    }

    switch options.contourMode {
    case .none:
      mlOptions.contourMode = .none
    case .all:
      mlOptions.contourMode = .all
    }

    switch options.classificationMode {
    case .none:
      mlOptions.classificationMode = .none
    case .all:
      mlOptions.classificationMode = .all
    }

    switch options.landmarkMode {
    case .none:
      mlOptions.landmarkMode = .none
    case .all:
      mlOptions.landmarkMode = .all
    }

    mlOptions.minFaceSize = CGFloat(options.minFaceSize)
    mlOptions.isTrackingEnabled = options.trackingEnabled

    return mlOptions
  }
}

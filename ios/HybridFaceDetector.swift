import MLKitFaceDetection
import MLKitVision
import NitroModules
import VisionCamera

class HybridFaceDetector: HybridFaceDetectorSpec {
  private let faceDetector: FaceDetector

  init(options: FaceDetectorOptions) {
    let mlKitOptions = FaceDetectorOptions.toMLKitOptions(options)
    self.faceDetector = FaceDetector.faceDetector(options: mlKitOptions)
    super.init()
  }

  func detectFaces(frame: any HybridFrameSpec) throws -> [any HybridDetectedFaceSpec] {
    let image = try frame.toMLImage()
    let faces = try faceDetector.results(in: image)
    return faces.map { HybridDetectedFace(face: $0) }
  }
}

private extension FaceDetectorOptions {
  static func toMLKitOptions(_ options: FaceDetectorOptions) -> MLKitFaceDetection.FaceDetectorOptions {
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

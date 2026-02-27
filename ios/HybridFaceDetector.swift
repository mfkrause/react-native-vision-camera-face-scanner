import CoreImage
import MLKitFaceDetection
import MLKitVision
import NitroModules
import VisionCamera

class HybridFaceDetector: HybridFaceDetectorSpec {
  private let faceDetector: FaceDetector
  private let inputResolution: Int
  private lazy var ciContext = CIContext(options: [.useSoftwareRenderer: false])

  init(options: FaceDetectorOptions) {
    let mlKitOptions = FaceDetectorOptions.toMLKitOptions(options)
    self.faceDetector = FaceDetector.faceDetector(options: mlKitOptions)
    self.inputResolution = Int(options.inputResolution)
    super.init()
  }

  func detectFaces(frame: any HybridFrameSpec) throws -> [any HybridDetectedFaceSpec] {
    let image: MLImage
    let coordinateScale: CGFloat

    if inputResolution > 0, let (resized, scale) = resizedMLImage(from: frame) {
      image = resized
      coordinateScale = scale
    } else {
      image = try frame.toMLImage()
      coordinateScale = 1.0
    }

    let faces = try faceDetector.results(in: image)
    return faces.map { HybridDetectedFace(face: $0, coordinateScale: coordinateScale) }
  }

  /// Resizes the frame to fit within `inputResolution` on the shorter edge.
  /// Returns the resized MLImage and the scale factor to map coordinates back
  /// to original frame dimensions, or nil if no resize is needed.
  private func resizedMLImage(from frame: any HybridFrameSpec) -> (MLImage, CGFloat)? {
    guard let nativeFrame = frame as? any NativeFrame,
          let sampleBuffer = nativeFrame.sampleBuffer,
          let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer)
    else {
      return nil
    }

    let width = CVPixelBufferGetWidth(pixelBuffer)
    let height = CVPixelBufferGetHeight(pixelBuffer)
    let shorterEdge = min(width, height)

    guard shorterEdge > inputResolution else { return nil }

    let scale = CGFloat(inputResolution) / CGFloat(shorterEdge)
    let newWidth = Int(CGFloat(width) * scale)
    let newHeight = Int(CGFloat(height) * scale)

    // Scale CIImage (lazy — no work done until render)
    let ciImage = CIImage(cvPixelBuffer: pixelBuffer)
      .transformed(by: CGAffineTransform(scaleX: scale, y: scale))

    // Render into a new BGRA pixel buffer at the target size
    var outputBuffer: CVPixelBuffer?
    let status = CVPixelBufferCreate(
      kCFAllocatorDefault, newWidth, newHeight,
      kCVPixelFormatType_32BGRA, nil, &outputBuffer
    )
    guard status == kCVReturnSuccess, let outputBuffer else { return nil }

    ciContext.render(ciImage, to: outputBuffer)

    // Wrap in a CMSampleBuffer so we stay on the MLImage(sampleBuffer:) path
    var formatDescription: CMFormatDescription?
    CMVideoFormatDescriptionCreateForImageBuffer(
      allocator: kCFAllocatorDefault,
      imageBuffer: outputBuffer,
      formatDescriptionOut: &formatDescription
    )
    guard let formatDescription else { return nil }

    var timingInfo = CMSampleTimingInfo(
      duration: .invalid,
      presentationTimeStamp: .zero,
      decodeTimeStamp: .invalid
    )
    var resizedSampleBuffer: CMSampleBuffer?
    CMSampleBufferCreateReadyWithImageBuffer(
      allocator: kCFAllocatorDefault,
      imageBuffer: outputBuffer,
      formatDescription: formatDescription,
      sampleTiming: &timingInfo,
      sampleBufferOut: &resizedSampleBuffer
    )
    guard let resizedSampleBuffer,
          let mlImage = MLImage(sampleBuffer: resizedSampleBuffer)
    else {
      return nil
    }

    mlImage.orientation = frame.orientation.toUIImageOrientation(isMirrored: frame.isMirrored)

    return (mlImage, 1.0 / scale)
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

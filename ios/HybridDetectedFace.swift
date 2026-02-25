import MLKitFaceDetection
import NitroModules

class HybridDetectedFace: HybridDetectedFaceSpec {
  private let face: Face
  private let coordinateScale: CGFloat

  init(face: Face, coordinateScale: CGFloat = 1.0) {
    self.face = face
    self.coordinateScale = coordinateScale
    super.init()
  }

  // MARK: - Bounds & Angles

  var bounds: Rect {
    let frame = face.frame
    let s = Double(coordinateScale)
    return Rect(
      x: frame.origin.x * s,
      y: frame.origin.y * s,
      width: frame.size.width * s,
      height: frame.size.height * s
    )
  }

  var rollAngle: Double { Double(face.headEulerAngleZ) }
  var pitchAngle: Double { Double(face.headEulerAngleX) }
  var yawAngle: Double { Double(face.headEulerAngleY) }

  // MARK: - Classifications

  var smilingProbability: Double? {
    let value = face.smilingProbability
    guard value >= 0 else { return nil }
    return Double(value)
  }

  var leftEyeOpenProbability: Double? {
    let value = face.leftEyeOpenProbability
    guard value >= 0 else { return nil }
    return Double(value)
  }

  var rightEyeOpenProbability: Double? {
    let value = face.rightEyeOpenProbability
    guard value >= 0 else { return nil }
    return Double(value)
  }

  // MARK: - Tracking

  var trackingId: Double? {
    guard face.hasTrackingID else { return nil }
    return Double(face.trackingID)
  }

  // MARK: - Contours

  var contours: (any HybridFaceContoursSpec)? {
    guard face.contour(ofType: .face) != nil else { return nil }
    return HybridFaceContours(face: face, coordinateScale: coordinateScale)
  }

  // MARK: - Landmarks

  var landmarks: (any HybridFaceLandmarksSpec)? {
    guard face.landmark(ofType: .noseBase) != nil else { return nil }
    return HybridFaceLandmarks(face: face, coordinateScale: coordinateScale)
  }
}

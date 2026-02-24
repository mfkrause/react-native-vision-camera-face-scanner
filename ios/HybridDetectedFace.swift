import MLKitFaceDetection
import NitroModules

class HybridDetectedFace: HybridDetectedFaceSpec {
  private let face: Face

  init(face: Face) {
    self.face = face
    super.init()
  }

  // MARK: - Bounds & Angles

  var bounds: Rect {
    let frame = face.frame
    return Rect(
      x: frame.origin.x,
      y: frame.origin.y,
      width: frame.size.width,
      height: frame.size.height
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
    return HybridFaceContours(face: face)
  }

  // MARK: - Landmarks

  var landmarks: (any HybridFaceLandmarksSpec)? {
    guard face.landmark(ofType: .noseBase) != nil else { return nil }
    return HybridFaceLandmarks(face: face)
  }
}

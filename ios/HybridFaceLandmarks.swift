import MLKitFaceDetection
import NitroModules

class HybridFaceLandmarks: HybridFaceLandmarksSpec {
  private let face: Face
  private let coordinateScale: CGFloat

  init(face: Face, coordinateScale: CGFloat = 1.0) {
    self.face = face
    self.coordinateScale = coordinateScale
    super.init()
  }

  var leftCheek: Point? { landmarkPoint(ofType: .leftCheek) }
  var leftEar: Point? { landmarkPoint(ofType: .leftEar) }
  var leftEye: Point? { landmarkPoint(ofType: .leftEye) }
  var mouthBottom: Point? { landmarkPoint(ofType: .mouthBottom) }
  var mouthLeft: Point? { landmarkPoint(ofType: .mouthLeft) }
  var mouthRight: Point? { landmarkPoint(ofType: .mouthRight) }
  var noseBase: Point? { landmarkPoint(ofType: .noseBase) }
  var rightCheek: Point? { landmarkPoint(ofType: .rightCheek) }
  var rightEar: Point? { landmarkPoint(ofType: .rightEar) }
  var rightEye: Point? { landmarkPoint(ofType: .rightEye) }

  private func landmarkPoint(ofType type: FaceLandmarkType) -> Point? {
    guard let landmark = face.landmark(ofType: type) else { return nil }
    let s = Double(coordinateScale)
    return Point(x: Double(landmark.position.x) * s, y: Double(landmark.position.y) * s)
  }
}

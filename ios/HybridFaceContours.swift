import MLKitFaceDetection
import NitroModules

class HybridFaceContours: HybridFaceContoursSpec {
  private let mlFace: Face
  private let coordinateScale: CGFloat

  init(face: Face, coordinateScale: CGFloat = 1.0) {
    self.mlFace = face
    self.coordinateScale = coordinateScale
    super.init()
  }

  var face: [Point] { contourPoints(ofType: .face) }
  var leftEye: [Point] { contourPoints(ofType: .leftEye) }
  var rightEye: [Point] { contourPoints(ofType: .rightEye) }
  var leftEyebrowTop: [Point] { contourPoints(ofType: .leftEyebrowTop) }
  var leftEyebrowBottom: [Point] { contourPoints(ofType: .leftEyebrowBottom) }
  var rightEyebrowTop: [Point] { contourPoints(ofType: .rightEyebrowTop) }
  var rightEyebrowBottom: [Point] { contourPoints(ofType: .rightEyebrowBottom) }
  var upperLipTop: [Point] { contourPoints(ofType: .upperLipTop) }
  var upperLipBottom: [Point] { contourPoints(ofType: .upperLipBottom) }
  var lowerLipTop: [Point] { contourPoints(ofType: .lowerLipTop) }
  var lowerLipBottom: [Point] { contourPoints(ofType: .lowerLipBottom) }
  var noseBridge: [Point] { contourPoints(ofType: .noseBridge) }
  var noseBottom: [Point] { contourPoints(ofType: .noseBottom) }
  var leftCheek: [Point] { contourPoints(ofType: .leftCheek) }
  var rightCheek: [Point] { contourPoints(ofType: .rightCheek) }

  private func contourPoints(ofType type: FaceContourType) -> [Point] {
    guard let contour = mlFace.contour(ofType: type) else { return [] }
    let s = Double(coordinateScale)
    return contour.points.map { Point(x: Double($0.x) * s, y: Double($0.y) * s) }
  }
}

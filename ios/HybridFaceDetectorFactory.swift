import NitroModules

class HybridFaceDetectorFactory: HybridFaceDetectorFactorySpec {
  func createFaceDetector(options: FaceDetectorOptions) throws -> any HybridFaceDetectorSpec {
    return HybridFaceDetector(options: options)
  }
}

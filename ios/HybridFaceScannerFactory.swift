import NitroModules

class HybridFaceScannerFactory: HybridFaceScannerFactorySpec {
  func createFaceDetector(options: FaceScannerOptions) throws -> any HybridFaceScannerSpec {
    return HybridFaceScanner(options: options)
  }
}

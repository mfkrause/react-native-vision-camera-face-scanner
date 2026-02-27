import NitroModules

class HybridFaceScannerFactory: HybridFaceScannerFactorySpec {
  func createFaceScanner(options: FaceScannerOptions) throws -> any HybridFaceScannerSpec {
    return HybridFaceScanner(options: options)
  }
}

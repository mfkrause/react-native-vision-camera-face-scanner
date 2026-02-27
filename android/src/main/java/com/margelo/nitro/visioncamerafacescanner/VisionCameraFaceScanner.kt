package com.margelo.nitro.visioncamerafacescanner

import com.facebook.proguard.annotations.DoNotStrip

@DoNotStrip
class VisionCameraFaceScanner : HybridVisionCameraFaceScannerSpec() {
  override fun multiply(a: Double, b: Double): Double {
    return a * b
  }
}

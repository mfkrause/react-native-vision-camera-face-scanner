package com.margelo.nitro.visioncamerafacedetector
  
import com.facebook.proguard.annotations.DoNotStrip

@DoNotStrip
class VisionCameraFaceDetector : HybridVisionCameraFaceDetectorSpec() {
  override fun multiply(a: Double, b: Double): Double {
    return a * b
  }
}

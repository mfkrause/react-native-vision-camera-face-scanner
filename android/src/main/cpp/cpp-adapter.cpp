#include <jni.h>
#include "VisionCameraFaceDetectorOnLoad.hpp"

JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM* vm, void*) {
  return margelo::nitro::visioncamerafacedetector::initialize(vm);
}

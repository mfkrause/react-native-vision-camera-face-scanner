#include <jni.h>
#include "visioncamerafacescannerOnLoad.hpp"

JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM* vm, void*) {
  return margelo::nitro::visioncamerafacescanner::initialize(vm);
}

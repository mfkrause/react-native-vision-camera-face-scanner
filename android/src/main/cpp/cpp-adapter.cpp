#include <jni.h>
#include "visioncamerafacedetectorOnLoad.hpp"

JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM* vm, void*) {
  return margelo::nitro::visioncamerafacedetector::initialize(vm);
}

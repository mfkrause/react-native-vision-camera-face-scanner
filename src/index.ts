import { NitroModules } from 'react-native-nitro-modules'
import type { VisionCameraFaceDetector as VisionCameraFaceDetectorSpec } from './specs/vision-camera-face-detector.nitro'

export const VisionCameraFaceDetector =
  NitroModules.createHybridObject<VisionCameraFaceDetectorSpec>('VisionCameraFaceDetector')
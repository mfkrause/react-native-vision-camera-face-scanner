import { NitroModules } from 'react-native-nitro-modules';
import type { VisionCameraFaceDetector } from './VisionCameraFaceDetector.nitro';

const VisionCameraFaceDetectorHybridObject =
  NitroModules.createHybridObject<VisionCameraFaceDetector>('VisionCameraFaceDetector');

export function multiply(a: number, b: number): number {
  return VisionCameraFaceDetectorHybridObject.multiply(a, b);
}

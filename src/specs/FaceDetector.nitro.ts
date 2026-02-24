import type { HybridObject } from 'react-native-nitro-modules';
import type { Frame } from 'react-native-vision-camera';
import type { DetectedFace } from './DetectedFace.nitro';

export interface FaceDetector extends HybridObject<{ ios: 'swift'; android: 'kotlin' }> {
  detectFaces(frame: Frame): DetectedFace[];
}

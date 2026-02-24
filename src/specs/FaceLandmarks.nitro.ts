import type { HybridObject } from 'react-native-nitro-modules';
import type { Point } from './DetectedFace.nitro';

export interface FaceLandmarks extends HybridObject<{ ios: 'swift'; android: 'kotlin' }> {
  readonly leftCheek: Point | undefined;
  readonly leftEar: Point | undefined;
  readonly leftEye: Point | undefined;
  readonly mouthBottom: Point | undefined;
  readonly mouthLeft: Point | undefined;
  readonly mouthRight: Point | undefined;
  readonly noseBase: Point | undefined;
  readonly rightCheek: Point | undefined;
  readonly rightEar: Point | undefined;
  readonly rightEye: Point | undefined;
}

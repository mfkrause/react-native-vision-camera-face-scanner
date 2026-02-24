import type { HybridObject } from 'react-native-nitro-modules';
import type { Point } from './DetectedFace.nitro';

export interface FaceContours extends HybridObject<{ ios: 'swift'; android: 'kotlin' }> {
  readonly face: Point[];
  readonly leftEye: Point[];
  readonly rightEye: Point[];
  readonly leftEyebrowTop: Point[];
  readonly leftEyebrowBottom: Point[];
  readonly rightEyebrowTop: Point[];
  readonly rightEyebrowBottom: Point[];
  readonly upperLipTop: Point[];
  readonly upperLipBottom: Point[];
  readonly lowerLipTop: Point[];
  readonly lowerLipBottom: Point[];
  readonly noseBridge: Point[];
  readonly noseBottom: Point[];
  readonly leftCheek: Point[];
  readonly rightCheek: Point[];
}

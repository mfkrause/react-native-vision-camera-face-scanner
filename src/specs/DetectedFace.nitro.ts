import type { HybridObject } from 'react-native-nitro-modules';
import type { FaceContours } from './FaceContours.nitro';
import type { FaceLandmarks } from './FaceLandmarks.nitro';

export interface Point {
  x: number;
  y: number;
}

export interface Rect {
  x: number;
  y: number;
  width: number;
  height: number;
}

export interface DetectedFace extends HybridObject<{ ios: 'swift'; android: 'kotlin' }> {
  readonly bounds: Rect;
  readonly rollAngle: number;
  readonly pitchAngle: number;
  readonly yawAngle: number;
  readonly smilingProbability: number | undefined;
  readonly leftEyeOpenProbability: number | undefined;
  readonly rightEyeOpenProbability: number | undefined;
  readonly trackingId: number | undefined;
  readonly contours: FaceContours | undefined;
  readonly landmarks: FaceLandmarks | undefined;
}

import { useMemo } from 'react';
import { NitroModules } from 'react-native-nitro-modules';
import type {
  FaceDetectorFactory,
  FaceDetectorOptions as FullFaceDetectorOptions,
} from './specs/FaceDetectorFactory.nitro';
import type { FaceDetector } from './specs/FaceDetector.nitro';

export type { FaceDetector } from './specs/FaceDetector.nitro';
export type { DetectedFace, Point, Rect } from './specs/DetectedFace.nitro';
export type { FaceContours } from './specs/FaceContours.nitro';
export type { FaceLandmarks } from './specs/FaceLandmarks.nitro';
export type { PerformanceMode, ContourMode, ClassificationMode, LandmarkMode } from './specs/FaceDetectorOptions';

export type FaceDetectorOptions = Partial<FullFaceDetectorOptions>;

const defaults: FullFaceDetectorOptions = {
  performanceMode: 'fast',
  contourMode: 'none',
  classificationMode: 'none',
  landmarkMode: 'none',
  minFaceSize: 0.15,
  trackingEnabled: false,
  inputResolution: 0,
};

const factory = NitroModules.createHybridObject<FaceDetectorFactory>('FaceDetectorFactory');

export function createFaceDetector(options?: FaceDetectorOptions): FaceDetector {
  return factory.createFaceDetector({ ...defaults, ...options });
}

export function useFaceDetector(options?: FaceDetectorOptions): FaceDetector {
  const resolved = { ...defaults, ...options };
  return useMemo(
    () => factory.createFaceDetector(resolved),
    [
      resolved.performanceMode,
      resolved.contourMode,
      resolved.classificationMode,
      resolved.landmarkMode,
      resolved.minFaceSize,
      resolved.trackingEnabled,
      resolved.inputResolution,
    ]
  );
}

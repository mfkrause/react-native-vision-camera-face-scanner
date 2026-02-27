import { useMemo } from 'react';
import { NitroModules } from 'react-native-nitro-modules';
import type {
  FaceScannerFactory,
  FaceScannerOptions as FullFaceScannerOptions,
} from './specs/FaceScannerFactory.nitro';
import type { FaceScanner } from './specs/FaceScanner.nitro';

export type { FaceScanner } from './specs/FaceScanner.nitro';
export type { DetectedFace, Point, Rect } from './specs/DetectedFace.nitro';
export type { FaceContours } from './specs/FaceContours.nitro';
export type { FaceLandmarks } from './specs/FaceLandmarks.nitro';
export type { PerformanceMode, ContourMode, ClassificationMode, LandmarkMode } from './specs/FaceScannerOptions';

export type FaceScannerOptions = Partial<FullFaceScannerOptions>;

const defaults: FullFaceScannerOptions = {
  performanceMode: 'fast',
  contourMode: 'none',
  classificationMode: 'none',
  landmarkMode: 'none',
  minFaceSize: 0.15,
  trackingEnabled: false,
  inputResolution: 0,
};

const factory = NitroModules.createHybridObject<FaceScannerFactory>('FaceScannerFactory');

export function createFaceScanner(options?: FaceScannerOptions): FaceScanner {
  return factory.createFaceScanner({ ...defaults, ...options });
}

export function useFaceScanner(options?: FaceScannerOptions): FaceScanner {
  const resolved = { ...defaults, ...options };
  return useMemo(
    () => factory.createFaceScanner(resolved),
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

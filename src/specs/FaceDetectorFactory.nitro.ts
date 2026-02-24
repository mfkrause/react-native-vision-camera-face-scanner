import type { HybridObject } from 'react-native-nitro-modules';
import type { FaceDetector } from './FaceDetector.nitro';
import type { PerformanceMode, ContourMode, ClassificationMode, LandmarkMode } from './FaceDetectorOptions';

export interface FaceDetectorOptions {
  performanceMode: PerformanceMode;
  contourMode: ContourMode;
  classificationMode: ClassificationMode;
  landmarkMode: LandmarkMode;
  minFaceSize: number;
  trackingEnabled: boolean;
}

export interface FaceDetectorFactory extends HybridObject<{ ios: 'swift'; android: 'kotlin' }> {
  createFaceDetector(options: FaceDetectorOptions): FaceDetector;
}

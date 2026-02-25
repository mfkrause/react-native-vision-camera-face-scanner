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
  /**
   * Maximum shorter-edge resolution (in pixels) for frames sent to MLKit.
   * When set to a positive value, frames are downscaled before detection
   * and all reported coordinates are scaled back to the original frame size.
   * 0 means no resizing.
   */
  inputResolution: number;
}

export interface FaceDetectorFactory extends HybridObject<{ ios: 'swift'; android: 'kotlin' }> {
  createFaceDetector(options: FaceDetectorOptions): FaceDetector;
}

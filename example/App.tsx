import { useEffect } from "react";
import { LogBox, StyleSheet } from "react-native";
import {
  Templates,
  useCameraDevice,
  useCameraFormat,
  useCameraPermission,
} from "react-native-vision-camera";
import { SkiaCamera, SkiaOnFrameState } from "react-native-vision-camera-skia";
import { useFaceScanner } from "react-native-vision-camera-face-scanner";
import { FillType, PaintStyle, Skia } from "@shopify/react-native-skia";

const IGNORED_LOGS = ["Frame Dropped! Reason: frame-was-late"];

LogBox.ignoreLogs(IGNORED_LOGS);

if (__DEV__) {
  const withoutIgnored =
    (logger: typeof console.log) =>
    (...args: Parameters<typeof console.log>) => {
      const output = args.join(" ");

      if (!IGNORED_LOGS.some((log) => output.includes(log))) {
        logger(...args);
      }
    };

  console.log = withoutIgnored(console.log);
  console.info = withoutIgnored(console.info);
  console.warn = withoutIgnored(console.warn);
  console.error = withoutIgnored(console.error);
}

const FPS = 60;

const paint = Skia.Paint();
paint.setColor(Skia.Color("#FF0000"));

export default function App() {
  const device = useCameraDevice("front");
  const format = useCameraFormat(device, Templates.Video60Fps);
  const permission = useCameraPermission();
  const faceScanner = useFaceScanner({
    contourMode: "all",
    inputResolution: 720,
  });

  useEffect(() => {
    if (permission.canRequestPermission && !permission.hasPermission) {
      permission.requestPermission();
    }
  }, [permission]);

  const onFrame = ({ canvas, frame, frameTexture }: SkiaOnFrameState) => {
    "worklet";
    const faces = faceScanner.detectFaces(frame);

    canvas.drawImage(frameTexture, 0, 0);
    console.log(`Detected ${faces.length} faces!`);
    for (const face of faces) {
      const { contours, bounds } = face;

      const path = Skia.Path.Make();

      paint.setStyle(PaintStyle.Stroke);
      paint.setStrokeWidth(3);
      path.addRect({
        x: bounds.x,
        y: bounds.y,
        width: bounds.width,
        height: bounds.height,
      });
      canvas.drawPath(path, paint);

      path.reset();

      if (!contours) continue;

      paint.setStyle(PaintStyle.Fill);
      path.setFillType(FillType.EvenOdd);

      const allContours = [
        contours.face,
        contours.leftEye,
        contours.rightEye,
        contours.leftEyebrowTop,
        contours.leftEyebrowBottom,
        contours.rightEyebrowTop,
        contours.rightEyebrowBottom,
        contours.upperLipTop,
        contours.upperLipBottom,
        contours.lowerLipTop,
        contours.lowerLipBottom,
        contours.noseBridge,
        contours.noseBottom,
        contours.leftCheek,
        contours.rightCheek,
      ];
      for (const contour of allContours) {
        for (const point of contour) {
          path.addCircle(point.x, point.y, 5);
        }
      }

      canvas.drawPath(path, paint);
    }
  };

  if (!device || !permission.hasPermission) return null;
  return (
    <SkiaCamera
      style={styles.container}
      isActive
      fps={{
        min: Math.min(format?.maxFps ?? Infinity, FPS),
        max: Math.min(format?.maxFps ?? Infinity, FPS),
      }}
      device={device}
      format={format}
      onFrame={onFrame}
    />
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: "000",
  },
});

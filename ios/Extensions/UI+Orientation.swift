import UIKit
import VisionCamera

extension Orientation {
  func toUIImageOrientation(isMirrored: Bool) -> UIImage.Orientation {
    switch (self, isMirrored) {
    case (.up, false): return .up
    case (.up, true): return .upMirrored
    case (.down, false): return .down
    case (.down, true): return .downMirrored
    case (.left, false): return .left
    case (.left, true): return .leftMirrored
    case (.right, false): return .right
    case (.right, true): return .rightMirrored
    }
  }
}

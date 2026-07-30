#import <UIKit/UIKit.h>

// Stage 5 goal: prove the pipeline works end-to-end before touching any
// Camera view hierarchy. This constructor just confirms the dylib injected
// successfully into the Camera process. No hooks yet, no risk to camera
// functionality. Real Camera-specific hooks come once Stage 3 (mapping the
// view hierarchy) is done.

%ctor {
    NSLog(@"[CameraLiquidGlass] loaded into process: %@", [[NSProcessInfo processInfo] processName]);
}

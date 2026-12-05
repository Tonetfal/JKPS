#import <AppKit/AppKit.h>
#include <AppKit/NSWindow.h>
#include "../Headers/PinToTop.hpp"

namespace PinToTop {
    void pinWindowOnTop(void* nativeHandle) {
        NSWindow* window = static_cast<NSWindow*>(nativeHandle);
        [window setLevel:NSFloatingWindowLevel];
    }

    void unPinWindowFromTop(void* nativeHandle) {
        NSWindow* window = static_cast<NSWindow*>(nativeHandle);
        [window setLevel:NSNormalWindowLevel];
    }
}
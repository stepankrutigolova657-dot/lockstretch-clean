#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import <objc/message.h>

static IMP orig_layoutSubviews = NULL;

static void new_layoutSubviews(id self, SEL _cmd) {
    if (orig_layoutSubviews) {
        ((void (*)(id, SEL))orig_layoutSubviews)(self, _cmd);
    }
    if ([self isKindOfClass:[UIView class]]) {
        CGAffineTransform t = CGAffineTransformMakeScale(1.0f, 1.2f);
        ((void (*)(id, SEL, CGAffineTransform))objc_msgSend)(self, @selector(setTransform:), t);
    }
}

__attribute__((constructor))
static void init_tweak(void) {
    Class cls = objc_getClass("SBFLockScreenDateView");
    if (!cls) return;
    Method m = class_getInstanceMethod(cls, @selector(layoutSubviews));
    if (m) {
        orig_layoutSubviews = method_setImplementation(m, (IMP)new_layoutSubviews);
    }
}

#import <UIKit/UIKit.h>
#import <objc/runtime.h>

static IMP orig_layoutSubviews = NULL;

static void new_layoutSubviews(id self, SEL _cmd) {
    if (orig_layoutSubviews) {
        ((void (*)(id, SEL))orig_layoutSubviews)(self, _cmd);
    }
    if ([self isKindOfClass:[UIView class]]) {
        ((UIView *)self).transform = CGAffineTransformMakeScale(1.0, 1.2);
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

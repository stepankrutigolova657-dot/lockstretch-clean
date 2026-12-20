#import <UIKit/UIKit.h>

%hook SBFLockScreenDateView
- (void)layoutSubviews {
    %orig;
    UIView *view = (UIView *)self;
    view.transform = CGAffineTransformMakeScale(1.0, 1.2);
}
%end

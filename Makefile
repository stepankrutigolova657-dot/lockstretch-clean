ARCHS = armv7
TARGET = iphone:clang:latest:9.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = lockstretch
lockstretch_FILES = Tweak.xm
lockstretch_FRAMEWORKS = UIKit
lockstretch_LDFLAGS += -lSystem -Wl,-undefined,dynamic_lookup

include $(THEOS)/makefiles/tweak.mk

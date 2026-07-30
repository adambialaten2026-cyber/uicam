ARCHS = arm64
TARGET := iphone:clang:15.5:15.0

INSTALL_TARGET_PROCESSES = Camera

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = CameraLiquidGlass

CameraLiquidGlass_FILES = Tweak.xm
CameraLiquidGlass_CFLAGS = -fobjc-arc
CameraLiquidGlass_FRAMEWORKS = UIKit QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk

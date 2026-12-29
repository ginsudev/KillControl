MODULES = shook

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = KillControl

KillControl_PRIVATE_FRAMEWORKS = SpringBoard
KillControl_FILES = $(shell find Sources/KillControl -name '*.swift')
KillControl_FILES += $(shell find Sources/KillControlC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
KillControl_FILES += $(shell find Sources/KillControlLoader -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
KillControl_SWIFTFLAGS = -ISources/KillControlC/include
KillControl_CFLAGS = -fobjc-arc -ISources/KillControlC/include -ISources/KillControlLoader/include

include $(THEOS_MAKE_PATH)/tweak.mk

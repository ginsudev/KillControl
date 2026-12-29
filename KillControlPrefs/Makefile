include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = KillControlPrefs

# Inherited from the root Makefile via `export PACKAGE_VERSION`.
PACKAGE_VERSION ?= 0.0.0

KillControlPrefs_FRAMEWORKS = SwiftUI
KillControlPrefs_FILES = $(shell find Sources/KillControlPrefs -name '*.swift') $(shell find Sources/KillControlPrefsC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
KillControlPrefs_SWIFTFLAGS = -ISources/KillControlPrefsC/include
KillControlPrefs_INSTALL_PATH = /Library/PreferenceBundles
KillControlPrefs_CFLAGS = -fobjc-arc -ISources/KillControlPrefsC/include

include $(THEOS_MAKE_PATH)/bundle.mk

# Inject the package version into the staged bundle's Info.plist.
after-KillControlPrefs-stage::
	@plutil -replace CFBundleShortVersionString -string "$(PACKAGE_VERSION)" \
		"$(THEOS_STAGING_DIR)/Library/PreferenceBundles/KillControlPrefs.bundle/Info.plist"
	@plutil -replace CFBundleVersion -string "$(PACKAGE_VERSION)" \
		"$(THEOS_STAGING_DIR)/Library/PreferenceBundles/KillControlPrefs.bundle/Info.plist"

TARGET := iphone:clang:latest:12.0
ARCHS := arm64
include $(THEOS)/makefiles/common.mk
APPLICATION_NAME = GameHub
GameHub_FILES = main.m
GameHub_FRAMEWORKS = UIKit Foundation GameKit
GameHub_LDFLAGS = -Wl,-ld_classic
GameHub_CODESIGN_FLAGS = -Sentitlements.plist
include $(THEOS_MAKE_PATH)/application.mk

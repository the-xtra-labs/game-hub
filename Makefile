TARGET := iphone:clang:latest:12.0
ARCHS := arm64

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = GameCenter
GameCenter_FILES = main.m
GameCenter_FRAMEWORKS = UIKit Foundation GameKit
GameCenter_CODESIGN_FLAGS = -Sentitlements.plist

include $(THEOS_MAKE_PATH)/application.mk
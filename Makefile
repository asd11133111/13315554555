TARGET := iphone:clang:latest:12.0
ARCHS = arm64

# 直接产出 IPA（TrollStore 用）
PACKAGE_FORMAT = ipa

include $(THEOS)/makefiles/common.mk

# 内部编译名保持 OTAAgent（不要改，改了容易出现主程序名对不上的安装失败）
# 桌面显示名由 Resources/Info.plist 的 CFBundleDisplayName 决定 →「小旺数码」
APPLICATION_NAME = OTAAgent

# 显式列出源文件，缺文件时 make 直接报 "No rule to make target"，一眼看出缺哪个
OTAAgent_FILES = Sources/main.m Sources/OTAAppDelegate.m Sources/OTAViewController.m Sources/OTARootHelper.m Sources/OTAHTTPServer.m Sources/OTALicense.m Sources/OTAAssets.m
OTAAgent_FRAMEWORKS = UIKit Foundation
OTAAgent_ARC = yes
# ldid 伪签 + entitlements，TrollStore 安装后才有 root / 免沙盒
OTAAgent_CODESIGN_FLAGS = -Sentitlements.plist

include $(THEOS_MAKE_PATH)/application.mk

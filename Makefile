# GuizmOVPN (openvpn) built as a Theos tool for jailbroken iOS.
# Includes the GUIZMOVPN bridge (SpringBoard status icons) for the GUI app.

TARGET ?= iphone:clang:latest:12.0
ARCHS ?= arm64

include $(THEOS)/makefiles/common.mk

TOOL_NAME = guizmovpn

guizmovpn_FILES = $(filter-out openvpn/win32.c openvpn/lzo.c openvpn/cryptoapi.c openvpn/ieproxy.c, $(wildcard openvpn/*.c))
guizmovpn_CFLAGS = -Iopenvpn -DHAVE_CONFIG_H -Wno-unused-variable -Wno-unused-label -Wno-unused-function -Wno-deprecated-declarations
guizmovpn_LDFLAGS = $(if $(wildcard libpcap.a),libpcap.a,-lpcap) -lresolv
guizmovpn_INSTALL_PATH = /usr/bin

include $(THEOS_MAKE_PATH)/tool.mk

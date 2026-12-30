# GuizmOVPN (openvpn) built as a Theos tool for jailbroken iOS.
# The GUI-app registration (GUIZMOVPN) is removed; tunemu is used.

TARGET ?= iphone:clang:latest:12.0
ARCHS ?= arm64

include $(THEOS)/makefiles/common.mk

TOOL_NAME = guizmovpn

guizmovpn_FILES = $(filter-out openvpn/win32.c openvpn/guizmovpn.c openvpn/cryptoapi.c openvpn/ieproxy.c openvpn/lzo.c, $(wildcard openvpn/*.c))
guizmovpn_CFLAGS = -Iopenvpn -DHAVE_CONFIG_H
guizmovpn_LDFLAGS = -lpcap
guizmovpn_INSTALL_PATH = /usr/bin

include $(THEOS_MAKE_PATH)/tool.mk

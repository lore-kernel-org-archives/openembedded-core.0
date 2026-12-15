Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.95002.1797317277561997162
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 22:47:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=sV8hHKK9;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=CECTYznf;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a2787533cc-7e86ff7b-9c45-4b4c-98a9-07c5bc820e9a-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797317276;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=wjW7vZKf7PRDkd0GJZHHsNSEe3DXEQQqsU+Ler//XOs=;
	b=sV8hHKK9qy45gG8FBuuCs11peRn2IUoaGnBSxqshD7Edd2UhJ/u4JTg+SbE1Qg7n
	WHipYKWycEmCezVzWSAksWotZxhA4DJswLK6fbDXlMKbZG00N0kvW8smLD8qB4gUEfk
	5xNPLKn28XBMMNzRBSnKBuQXNufp/H43P2vMJjX4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797317276;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=wjW7vZKf7PRDkd0GJZHHsNSEe3DXEQQqsU+Ler//XOs=;
	b=CECTYznfnWD9Pg49CDkgMlVY9RwXVFwTb9Ie930oXwFyiu4tZsA5Pkx0F8soIDt9
	q8ma/8E/9EMtNI89fqfJ6F+4quvBGgHO59sWw5dLsXsVvD9v6Gnm5CoebT3evEgAbvP
	F7oiErFpD+mwfGHIqw0hfIzBMkMPW07o94h9Rpjs=
Content-Type: multipart/mixed; boundary="===============4156906995712487607=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libinput: upgrading to 1.33.0 SUCCEEDED
Message-ID: <010101a2787533cc-7e86ff7b-9c45-4b4c-98a9-07c5bc820e9a-000000@us-west-2.amazonses.com>
Date: Tue, 15 Dec 2026 06:47:56 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.15-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 06:48:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252868

--===============4156906995712487607==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libinput* to *1.33.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libinput-upgrade-1.32.0-1.33.0.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 5eadef0a1db20b7fe64edc8c793e75b77a1d7079 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 15 Dec 2026 06:02:50 +0000
Subject: [PATCH] libinput: upgrade 1.32.0 -> 1.33.0

libinput 1.33.0
ci: Bump the Fedoras to 44/45
clang-tidy: explicitly enable some wildcard checks
quirks: mark Apple SPI internal keyboard as internal
triage-policies: add a bugbot label for punting to a plugin
Wake up our epollfd if we're enqueuing an event outside dispatch()
Always NULL our sources when removing them
test: disable tapping for a dwt test
totem: ignore a ABS_MT_TRACKING_ID for an uninitialized slot
libinput 1.32.901
triage-policies: add another AI bugbot hook
touchpad: add a left/right/none tap mapping
touchpad: apply pending tap mappings after release
quirks: tag I2C keyboards as internal
quirks: disable wobble detection on the Apple Magic Trackpad 2
test: split the multitap drag tests into their own collection
touchpad: Add a setting to disable multi finger tap and drag
doc/user: document click lock
evdev: implement click lock for pointer devices
Add the click lock configuration API
touchpad: keep circular scroll a single-finger gesture
touchpad: send a scroll stop event when a circular scroll finger lifts
touchpad: don't drop a circular scroll touch while tap-to-click holds it
touchpad: measure the circular scroll ring from the reachable edge
test: add the Panasonic Let's Note CF-FV1 circular touchpad
quirks: Add Thinkpad P1 Gen9 haptic touchpad
libinput: abort instead of overflowing a reference count
test: pass the caller's location to litest_assert_empty_queue
touchpad: Ignore former palms during tapping correcly
touchpad: sync the current slot after resuming device
quirks: add Getac V120 and S510AD
plugin: reset the debounce state when a device is suspended
plugin: notify plugins when a device is suspended or resumed
quirks: add pressure range for the GPD Pocket 3 stylus
test: add litest_assert_config() as wrapper for config calls
fallback: reset button scrolling on suspend and scroll config changes
fallback: reset middle button emulation when returning to neutral state
Fix touchpad_drag_config_enabledisable test
tools: include hold gestures in libinput recordings
tools: validate recorded pinch rotation and scale as scalars
quirks: Panasonic CF-FV1 ModelCircularTouchpad
fallback: clear last_hw_key_mask when returning to neutral state
doc/user: Add a blurb regarding the AI policy
touchpad: start from the last point when wobble detection enables hysteresis
filter: disallow tiny custom accel steps
quirks: disable the hysteresis on the Framework Laptop 13 Pro touchpad
quirks: add AttrTouchpadHysteresis to enable or disable the hysteresis
Fix various typos
touchpad: don't let wobble detection re-enable hysteresis disabled by a plugin
quirks: Panasonic CF-SC6 ModelCircularTouchpad
quirks: add Getac X600 touchpad
fallback: only offer rotation on devices with relative motion
triage-policies: add a bugbot label for low effort AI issues
triage-policies: add a bugbot message for formatting fixes
triage-policies: Make the expect-mr bugbot message less ambiguous
filter: ignore a zero delta in the custom filter before timing it
Reject a NaN step or point in the custom acceleration config
doc/user: custom profile skips dpi normalization and the multiplier
Fix typo
quirks: Add quirks for RazerBlade182026 and RazerBlade162026 keyboards
quirks: add the Surface Pro Flex Keyboard touchpad over Bluetooth
quirks: remove REL_HWHEEL from the Holtek 04D9:A09F keyboard node
quirks: system-panasonic: add CF-SV8 touchpad
evdev: release keys before notifying paired devices of suspension
[PATCH] Camera: add support for the camera lens cover switch
quirks: trailing newline to 50-system-samsung.quirks
quirks: add 50-system-samsung.quirks
meson.build: only take the version from libinput's own git repository
tools/record: record the ID_INTEGRATION property in the output
---
 .../wayland/{libinput_1.32.0.bb => libinput_1.33.0.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/wayland/{libinput_1.32.0.bb => libinput_1.33.0.bb} (97%)

diff --git a/meta/recipes-graphics/wayland/libinput_1.32.0.bb b/meta/recipes-graphics/wayland/libinput_1.33.0.bb
similarity index 97%
rename from meta/recipes-graphics/wayland/libinput_1.32.0.bb
rename to meta/recipes-graphics/wayland/libinput_1.33.0.bb
index daac1e5a20..69612260e7 100644
--- a/meta/recipes-graphics/wayland/libinput_1.32.0.bb
+++ b/meta/recipes-graphics/wayland/libinput_1.33.0.bb
@@ -15,7 +15,7 @@ DEPENDS = "libevdev udev"
 SRC_URI = "git://gitlab.freedesktop.org/libinput/libinput.git;protocol=https;branch=main;tag=${PV} \
            file://run-ptest \
            "
-SRCREV = "5cf833b572f5a33663888da321dce0ba1abd82a2"
+SRCREV = "751f0c43cdaffa6576601dfedc1e4fb389139745"
 
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+\.\d+\.(?!9\d+)\d+)"
 
-- 
2.47.1


--===============4156906995712487607==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libinput: SRC_URI changed from "git://gitlab.freedesktop.org/libinput/libinput.git;protocol=https;branch=main;tag=1.32.0 file://run-ptest" to "git://gitlab.freedesktop.org/libinput/libinput.git;protocol=https;branch=main;tag=1.33.0 file://run-ptest"
packages/x86-64-v3-poky-linux/libinput: PKGV changed from 1.32.0 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/libinput: PV changed from "1.32.0" to "1.33.0"
packages/x86-64-v3-poky-linux/libinput/libinput-bin: PKGSIZE changed from 67848 to 76040 (+12%)
packages/x86-64-v3-poky-linux/libinput/libinput-bin: PKGV changed from 1.32.0 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-bin: PV changed from "1.32.0" to "1.33.0"
packages/x86-64-v3-poky-linux/libinput/libinput-dbg: PKGSIZE changed from 9321864 to 9801736 (+5%)
packages/x86-64-v3-poky-linux/libinput/libinput-dbg: PKGV changed from 1.32.0 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-dbg: PV changed from "1.32.0" to "1.33.0"
packages/x86-64-v3-poky-linux/libinput/libinput-dev: PKGSIZE changed from 245377 to 264151 (+8%)
packages/x86-64-v3-poky-linux/libinput/libinput-dev: PKGV changed from 1.32.0 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-dev: PV changed from "1.32.0" to "1.33.0"
packages/x86-64-v3-poky-linux/libinput/libinput-doc: PKGSIZE changed from 49842 to 50573 (+1%)
packages/x86-64-v3-poky-linux/libinput/libinput-doc: PKGV changed from 1.32.0 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-doc: PV changed from "1.32.0" to "1.33.0"
packages/x86-64-v3-poky-linux/libinput/libinput-locale: PKGV changed from 1.32.0 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-locale: PV changed from "1.32.0" to "1.33.0"
packages/x86-64-v3-poky-linux/libinput/libinput-ptest: PKGSIZE changed from 1262710 to 1364870 (+8%)
packages/x86-64-v3-poky-linux/libinput/libinput-ptest: PKGV changed from 1.32.0 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-ptest: PV changed from "1.32.0" to "1.33.0"
packages/x86-64-v3-poky-linux/libinput/libinput-src: PKGSIZE changed from 4247342 to 4437459 (+4%)
packages/x86-64-v3-poky-linux/libinput/libinput-src: FILELIST: directory renamed /usr/src/debug/libinput/1.32.0/udev -> /usr/src/debug/libinput/1.33.0/udev, directory renamed /usr/src/debug/libinput/1.32.0/include/valgrind -> /usr/src/debug/libinput/1.33.0/include/valgrind, directory renamed /usr/src/debug/libinput/1.32.0/include/linux/linux -> /usr/src/debug/libinput/1.33.0/include/linux/linux, directory renamed /usr/src/debug/libinput/1.32.0/tools -> /usr/src/debug/libinput/1.33.0/tools, removed "/usr/src/debug/libinput/1.32.0/test/litest-device-touchpad-palm-threshold-zero.c /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard.c /usr/src/debug/libinput/1.32.0/test/litest-device-hp-wmi-hotkeys.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-double-tool.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-forced-tool.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-intuos3-pad.c /usr/src/debug/libinput/1.32.0/src/filter-private.h /usr/src/debug/libi
 nput/1.32.0/test/litest-device-wacom-intuos5-pad.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-forced-tool.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-double-tool.c /usr/src/debug/libinput/1.32.0/test/litest-device-tablet-doubledial.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-bamboo-16fg-pen.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-buttons.c /usr/src/debug/libinput/1.32.0/src/path-seat.c /usr/src/debug/libinput/1.32.0/src/udev-seat.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-isdv4-4200-pen.c /usr/src/debug/libinput/1.32.0/test/litest-device-elantech-touchpad.c /usr/src/debug/libinput/1.32.0/src/udev-seat.h /usr/src/debug/libinput/1.32.0/test/litest-device-ms-nano-transceiver-mouse.c /usr/src/debug/libinput/1.32.0/test/litest-device-tablet-mode-switch.c /usr/src/debug/libinput/1.32.0/test/litest-runner.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-ekr.c /usr/src/debug/libinput/1.32.0/src/util-list.c /
 usr/src/debug/libinput/1.32.0/test/litest-runner.h /usr/src/debug/libinput/1.32.0/src/util-bits.h /usr/src/debug/libinput/1.32.0/src/util-list.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-isdv4-e6-pen.c /usr/src/debug/libinput/1.32.0/test/litest-device-qemu-usb-tablet.c /usr/src/debug/libinput/1.32.0/src/libinput-log.h /usr/src/debug/libinput/1.32.0/src/filter-trackpoint-flat.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-intuos5-pen.c /usr/src/debug/libinput/1.32.0/src/util-files.h /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-virtual.c /usr/src/debug/libinput/1.32.0/test/test-touch.c /usr/src/debug/libinput/1.32.0/src/filter-touchpad.c /usr/src/debug/libinput/1.32.0/test/test-device.c /usr/src/debug/libinput/1.32.0/test/test-pad.c /usr/src/debug/libinput/1.32.0/src/util-files.c /usr/src/debug/libinput/1.32.0/test/litest-device-touch-screen.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-24hd-pen.c /usr/src/debug/libinput/1.32.0/te
 st/test-tablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-wheel-tilt.c /usr/src/debug/libinput/1.32.0/src/evdev-middle-button.c /usr/src/debug/libinput/1.32.0/src/util-libinput.h /usr/src/debug/libinput/1.32.0/test/test-udev.c /usr/src/debug/libinput/1.32.0/src/filter.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin.h /usr/src/debug/libinput/1.32.0/test/test-keyboard.c /usr/src/debug/libinput/1.32.0/src/util-libinput.c /usr/src/debug/libinput/1.32.0/src/filter.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin.c /usr/src/debug/libinput/1.32.0/src/builddir.h /usr/src/debug/libinput/1.32.0/test/test-path.c /usr/src/debug/libinput/1.32.0/test/litest-device-wheel-only.c /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard-razer-blade-stealth.c /usr/src/debug/libinput/1.32.0/test/litest-device-apple-magicmouse.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse.c /usr/src/debug/libinput/1.32.0/test/litest-device-lenovo-scrollpoint.c /usr/src/debug/libinpu
 t/1.32.0/test/test-log.c /usr/src/debug/libinput/1.32.0/src/util-strings.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-tap.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-mouse-wheel-lowres.c /usr/src/debug/libinput/1.32.0/test/litest-device-generic-usb-touchpad.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-mouse-wheel-lowres.h /usr/src/debug/libinput/1.32.0/src/util-strings.h /usr/src/debug/libinput/1.32.0/test/litest-device-apple-internal-keyboard.c /usr/src/debug/libinput/1.32.0/test/test-totem.c /usr/src/debug/libinput/1.32.0/test/litest-device-generic-pressurepad.c /usr/src/debug/libinput/1.32.0/test/litest-device-atmel-hover.c /usr/src/debug/libinput/1.32.0/test/litest-device-bcm5974.c /usr/src/debug/libinput/1.32.0/test/litest-device-generic-usb-keyboard.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-bamboo-2fg-finger.c /usr/src/debug/libinput/1.32.0/src/util-input-event.h /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-phantomclick
 s.c /usr/src/debug/libinput/1.32.0/test/litest-device-touchscreen-mt-tool.c /usr/src/debug/libinput/1.32.0/src/quirks.c /usr/src/debug/libinput/1.32.0/test/litest-device-nexus4-touch-screen.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-pressurepad.c /usr/src/debug/libinput/1.32.0/src/util-range.h /usr/src/debug/libinput/1.32.0/src/quirks.h /usr/src/debug/libinput/1.32.0/test/litest-device-tablet-rel-dial.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-mouse-wheel.c /usr/src/debug/libinput/1.32.0/src/util-stringbuf.h /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-circular-scroll.c /usr/src/debug/libinput/1.32.0/src/filter-flat.c /usr/src/debug/libinput/1.32.0/test/litest-device-aiptek-tablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-huion-pentablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-huion-q620m-dial.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-low-dpi.c /usr/src/debug/libinput/1.32.0/test/litest-device-absinfo-overrid
 e.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-mouse-wheel.h /usr/src/debug/libinput/1.32.0/test/litest-device-ploopy-pavonis-stylus.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-st.c /usr/src/debug/libinput/1.32.0/test/litest-device-vmware-virtual-usb-mouse.c /usr/src/debug/libinput/1.32.0/src/libinput-feature.h /usr/src/debug/libinput/1.32.0/test/litest.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin-mtdev.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-bamboo-2fg-pen.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-mtdev.c /usr/src/debug/libinput/1.32.0/test/litest.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-gestures.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-isdv4-524c-pen.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-system.h /usr/src/debug/libinput/1.32.0/test/litest-device-asus-rog-gladius.c /usr/src/debug/libinput/1.32.0/test/litest-device-ignored-mouse.c /usr/src/debug/libinput/1.32.0/test/litest-de
 vice-calibrated-touchscreen.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-24hdt-pad.c /usr/src/debug/libinput/1.32.0/test/litest-device-acer-hawaii-keyboard.c /usr/src/debug/libinput/1.32.0/test/litest-device-anker-mouse-kbd.c /usr/src/debug/libinput/1.32.0/src/util-matrix.h /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad.c /usr/src/debug/libinput/1.32.0/test/litest-device-acer-hawaii-touchpad.c /usr/src/debug/libinput/1.32.0/test/litest-device-generic-singletouch.c /usr/src/debug/libinput/1.32.0/test/test-trackpoint.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad.h /usr/src/debug/libinput/1.32.0/src/filter-low-dpi.c /usr/src/debug/libinput/1.32.0/test/litest-device-logitech-media-keyboard-elite.c /usr/src/debug/libinput/1.32.0/src/util-udev.h /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-ps2.c /usr/src/debug/libinput/1.32.0/test/test-gestures.c /usr/src/debug/libinput/1.32.0/test/litest-device-apple-appletouch.c /usr/src/debug/libinput/1.32.
 0/test/litest-device-magic-trackpad.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-isdv4-e6-finger.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-pro-16-pad.c /usr/src/debug/libinput/1.32.0/src/libinput-util.h /usr/src/debug/libinput/1.32.0/src/evdev-tablet-pad.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-calibrated-tablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-xen-virtual-pointer.c /usr/src/debug/libinput/1.32.0/test/litest-device-ms-surface-cover.c /usr/src/debug/libinput/1.32.0/src/evdev-tablet-pad.h /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-x1-carbon-3rd.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-hover.c /usr/src/debug/libinput/1.32.0/test/litest-int.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-mobilestudio-pro-pad.c /usr/src/debug/libinput/1.32.0/src/evdev.c /usr/src/debug/libinput/1.32.0/src/timer.c /usr/src/debug/libinput/1.32.0/test/litest-device-touchscreen-invalid-range
 .c /usr/src/debug/libinput/1.32.0/test/litest-device-gpio-keys.c /usr/src/debug/libinput/1.32.0/test/test-touchpad-buttons.c /usr/src/debug/libinput/1.32.0/test/litest-device-cyborg-rat-5.c /usr/src/debug/libinput/1.32.0/src/evdev.h /usr/src/debug/libinput/1.32.0/src/timer.h /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard-razer-blackwidow.c /usr/src/debug/libinput/1.32.0/src/util-prop-parsers.c /usr/src/debug/libinput/1.32.0/src/evdev-fallback.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-proximity-timer.h /usr/src/debug/libinput/1.32.0/test/litest-device-trackpoint.c /usr/src/debug/libinput/1.32.0/src/evdev-fallback.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-proximity-timer.c /usr/src/debug/libinput/1.32.0/src/util-prop-parsers.h /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard-all-codes.c /usr/src/debug/libinput/1.32.0/test/test-quirks.c /usr/src/debug/libinput/1.32.0/test/test-switch.c /usr/src/debug/libinput/1.32.0/test/test-mi
 sc.c /usr/src/debug/libinput/1.32.0/test/litest-device-protocol-a-touch-screen.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-wheel-hires-disabled.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-thumb.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-eraser-button.c /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard-razer-blade-stealth-videoswitch.c /usr/src/debug/libinput/1.32.0/test/litest-device-alps-semi-mt.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-13hdt-pad.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-eraser-button.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-13hdt-pen.c /usr/src/debug/libinput/1.32.0/test/test-touchpad.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-rmi4.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-t440.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-x220.c /usr/src/debug/libinput/1.32.0/test/litest-device-elan-tablet.c /us
 r/src/debug/libinput/1.32.0/src/filter-custom.c /usr/src/debug/libinput/1.32.0/src/filter-tablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-pro-16-finger.c /usr/src/debug/libinput/1.32.0/src/filter-trackpoint.c /usr/src/debug/libinput/1.32.0/test/test-pointer.c /usr/src/debug/libinput/1.32.0/test/litest-device-dell-canvas-totem-touch.c /usr/src/debug/libinput/1.32.0/test/litest-device-panasonic-cf-sv1.c /usr/src/debug/libinput/1.32.0/test/litest-main.c /usr/src/debug/libinput/1.32.0/test/litest-device-uclogic-tablet.c /usr/src/debug/libinput/1.32.0/src/evdev-plugin.c /usr/src/debug/libinput/1.32.0/src/evdev-tablet.c /usr/src/debug/libinput/1.32.0/src/util-multivalue.h /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-i2c.c /usr/src/debug/libinput/1.32.0/test/litest-device-thinkpad-extrabuttons.c /usr/src/debug/libinput/1.32.0/src/evdev-plugin.h /usr/src/debug/libinput/1.32.0/src/evdev-tablet.h /usr/src/debug/libinput/1.32.0/src/evdev-tablet-pad-leds.c
  /usr/src/debug/libinput/1.32.0/test/litest-device-alps-3fg.c /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard-quirked.c /usr/src/debug/libinput/1.32.0/src/filter-touchpad-flat.c /usr/src/debug/libinput/1.32.0/src/filter-touchpad-x230.c /usr/src/debug/libinput/1.32.0/src/libinput-private-config.h /usr/src/debug/libinput/1.32.0/test/litest-device-lid-switch.c /usr/src/debug/libinput/1.32.0/src/util-mem.h /usr/src/debug/libinput/1.32.0/src/libinput-private.h /usr/src/debug/libinput/1.32.0/src/libinput-private-config.c /usr/src/debug/libinput/1.32.0/test/litest-device-alps-dualpoint.c /usr/src/debug/libinput/1.32.0/test/litest-device-touchscreen-fuzz.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-edge-scroll.c /usr/src/debug/libinput/1.32.0/test/test-trackball.c /usr/src/debug/libinput/1.32.0/test/litest-device-waltop-tablet.c /usr/src/debug/libinput/1.32.0/src/libinput-versionsort.h /usr/src/debug/libinput/1.32.0/src/evdev-frame.h /usr/src/debug/libinput/1.32.0/src/u
 til-time.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-intuos5-finger.c /usr/src/debug/libinput/1.32.0/test/litest-device-dell-canvas-totem.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-13hdt-finger.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-pro-16-pen.c /usr/src/debug/libinput/1.32.0/src/util-ratelimit.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin-button-debounce.h /usr/src/debug/libinput/1.32.0/test/litest-device-format-string.c /usr/src/debug/libinput/1.32.0/test/litest-device-yubikey.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-button-debounce.c /usr/src/debug/libinput/1.32.0/src/util-ratelimit.c /usr/src/debug/libinput/1.32.0/test/test-utils.c /usr/src/debug/libinput/1.32.0/test/litest-device-keypad-slide-switch.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-wheel-click-angle.c /usr/src/debug/libinput/1.32.0/src/libinput.h /usr/src/debug/libinput/1.32.0/test/litest-device-lid-switch-surface3.c /usr/s
 rc/debug/libinput/1.32.0/test/litest-device-mouse-roccat.c /usr/src/debug/libinput/1.32.0/test/test-touchpad-tap.c /usr/src/debug/libinput/1.32.0/test/litest-device-logitech-trackball.c /usr/src/debug/libinput/1.32.0/test/litest-device-sony-vaio-keys.c /usr/src/debug/libinput/1.32.0/src/filter-mouse.c /usr/src/debug/libinput/1.32.0/src/libinput.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-12wx-pen.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-wheel-click-count.c /usr/src/debug/libinput/1.32.0/src/util-backtrace.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-bamboo-2fg-pad.c /usr/src/debug/libinput/1.32.0/src/evdev-totem.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-hid4800-pen.c", added "/usr/src/debug/libinput/1.33.0/test/litest-device-touchpad-palm-threshold-zero.c /usr/src/debug/libinput/1.33.0/test/litest-device-keyboard.c /usr/src/debug/libinput/1.33.0/test/litest-device-hp-wmi-hotkeys.c /usr/src/debug/libinput/1.33.0/src/l
 ibinput-plugin-tablet-double-tool.h /usr/src/debug/libinput/1.33.0/src/libinput-plugin-tablet-forced-tool.h /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-intuos3-pad.c /usr/src/debug/libinput/1.33.0/src/filter-private.h /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-intuos5-pad.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-tablet-forced-tool.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-tablet-double-tool.c /usr/src/debug/libinput/1.33.0/test/litest-device-tablet-doubledial.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-bamboo-16fg-pen.c /usr/src/debug/libinput/1.33.0/src/evdev-mt-touchpad-buttons.c /usr/src/debug/libinput/1.33.0/src/path-seat.c /usr/src/debug/libinput/1.33.0/src/udev-seat.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-isdv4-4200-pen.c /usr/src/debug/libinput/1.33.0/test/litest-device-elantech-touchpad.c /usr/src/debug/libinput/1.33.0/src/udev-seat.h /usr/src/debug/libinput/1.33.0/test/litest-device-ms-nano-tran
 sceiver-mouse.c /usr/src/debug/libinput/1.33.0/test/litest-device-tablet-mode-switch.c /usr/src/debug/libinput/1.33.0/test/litest-runner.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-ekr.c /usr/src/debug/libinput/1.33.0/src/util-list.c /usr/src/debug/libinput/1.33.0/test/litest-runner.h /usr/src/debug/libinput/1.33.0/src/util-bits.h /usr/src/debug/libinput/1.33.0/src/util-list.h /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-isdv4-e6-pen.c /usr/src/debug/libinput/1.33.0/test/litest-device-qemu-usb-tablet.c /usr/src/debug/libinput/1.33.0/src/libinput-log.h /usr/src/debug/libinput/1.33.0/src/filter-trackpoint-flat.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-intuos5-pen.c /usr/src/debug/libinput/1.33.0/src/util-files.h /usr/src/debug/libinput/1.33.0/test/litest-device-mouse-virtual.c /usr/src/debug/libinput/1.33.0/test/test-touch.c /usr/src/debug/libinput/1.33.0/src/filter-touchpad.c /usr/src/debug/libinput/1.33.0/test/test-device.c /usr/src/debug/lib
 input/1.33.0/test/test-pad.c /usr/src/debug/libinput/1.33.0/src/util-files.c /usr/src/debug/libinput/1.33.0/test/litest-device-touch-screen.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-cintiq-24hd-pen.c /usr/src/debug/libinput/1.33.0/test/test-tablet.c /usr/src/debug/libinput/1.33.0/test/litest-device-mouse-wheel-tilt.c /usr/src/debug/libinput/1.33.0/src/evdev-middle-button.c /usr/src/debug/libinput/1.33.0/src/util-libinput.h /usr/src/debug/libinput/1.33.0/test/test-udev.c /usr/src/debug/libinput/1.33.0/src/filter.h /usr/src/debug/libinput/1.33.0/src/libinput-plugin.h /usr/src/debug/libinput/1.33.0/test/test-keyboard.c /usr/src/debug/libinput/1.33.0/src/util-libinput.c /usr/src/debug/libinput/1.33.0/src/filter.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin.c /usr/src/debug/libinput/1.33.0/src/builddir.h /usr/src/debug/libinput/1.33.0/test/test-path.c /usr/src/debug/libinput/1.33.0/test/litest-device-wheel-only.c /usr/src/debug/libinput/1.33.0/test/litest-device-ke
 yboard-razer-blade-stealth.c /usr/src/debug/libinput/1.33.0/test/litest-device-apple-magicmouse.c /usr/src/debug/libinput/1.33.0/test/litest-device-mouse.c /usr/src/debug/libinput/1.33.0/test/litest-device-lenovo-scrollpoint.c /usr/src/debug/libinput/1.33.0/test/test-log.c /usr/src/debug/libinput/1.33.0/src/util-strings.c /usr/src/debug/libinput/1.33.0/src/evdev-mt-touchpad-tap.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-mouse-wheel-lowres.c /usr/src/debug/libinput/1.33.0/test/litest-device-generic-usb-touchpad.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-mouse-wheel-lowres.h /usr/src/debug/libinput/1.33.0/src/util-strings.h /usr/src/debug/libinput/1.33.0/test/litest-device-apple-internal-keyboard.c /usr/src/debug/libinput/1.33.0/test/litest-device-touchpad-hysteresis.c /usr/src/debug/libinput/1.33.0/test/test-totem.c /usr/src/debug/libinput/1.33.0/test/litest-device-generic-pressurepad.c /usr/src/debug/libinput/1.33.0/test/litest-device-atmel-hover.c /usr/src/debug
 /libinput/1.33.0/test/litest-device-bcm5974.c /usr/src/debug/libinput/1.33.0/test/litest-device-generic-usb-keyboard.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-bamboo-2fg-finger.c /usr/src/debug/libinput/1.33.0/test/test-click-lock.c /usr/src/debug/libinput/1.33.0/src/util-input-event.h /usr/src/debug/libinput/1.33.0/test/litest-device-synaptics-phantomclicks.c /usr/src/debug/libinput/1.33.0/test/litest-device-touchscreen-mt-tool.c /usr/src/debug/libinput/1.33.0/src/quirks.c /usr/src/debug/libinput/1.33.0/test/litest-device-nexus4-touch-screen.c /usr/src/debug/libinput/1.33.0/test/litest-device-synaptics-pressurepad.c /usr/src/debug/libinput/1.33.0/src/util-range.h /usr/src/debug/libinput/1.33.0/src/quirks.h /usr/src/debug/libinput/1.33.0/test/litest-device-camera-lens-cover-switch.c /usr/src/debug/libinput/1.33.0/test/litest-device-tablet-rel-dial.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-mouse-wheel.c /usr/src/debug/libinput/1.33.0/src/util-stringbuf.h /u
 sr/src/debug/libinput/1.33.0/src/evdev-mt-touchpad-circular-scroll.c /usr/src/debug/libinput/1.33.0/src/filter-flat.c /usr/src/debug/libinput/1.33.0/test/litest-device-aiptek-tablet.c /usr/src/debug/libinput/1.33.0/test/litest-device-huion-pentablet.c /usr/src/debug/libinput/1.33.0/test/litest-device-huion-q620m-dial.c /usr/src/debug/libinput/1.33.0/test/litest-device-mouse-low-dpi.c /usr/src/debug/libinput/1.33.0/test/litest-device-absinfo-override.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-mouse-wheel.h /usr/src/debug/libinput/1.33.0/test/litest-device-ploopy-pavonis-stylus.c /usr/src/debug/libinput/1.33.0/test/litest-device-synaptics-st.c /usr/src/debug/libinput/1.33.0/test/litest-device-vmware-virtual-usb-mouse.c /usr/src/debug/libinput/1.33.0/src/libinput-feature.h /usr/src/debug/libinput/1.33.0/test/litest.h /usr/src/debug/libinput/1.33.0/src/libinput-plugin-mtdev.h /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-bamboo-2fg-pen.c /usr/src/debug/libinput/1.33.
 0/src/libinput-plugin-mtdev.c /usr/src/debug/libinput/1.33.0/test/litest.c /usr/src/debug/libinput/1.33.0/src/evdev-click-lock.c /usr/src/debug/libinput/1.33.0/src/evdev-mt-touchpad-gestures.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-isdv4-524c-pen.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-system.h /usr/src/debug/libinput/1.33.0/test/litest-device-asus-rog-gladius.c /usr/src/debug/libinput/1.33.0/test/litest-device-ignored-mouse.c /usr/src/debug/libinput/1.33.0/test/litest-device-calibrated-touchscreen.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-cintiq-24hdt-pad.c /usr/src/debug/libinput/1.33.0/test/litest-device-acer-hawaii-keyboard.c /usr/src/debug/libinput/1.33.0/test/litest-device-anker-mouse-kbd.c /usr/src/debug/libinput/1.33.0/src/util-matrix.h /usr/src/debug/libinput/1.33.0/src/evdev-mt-touchpad.c /usr/src/debug/libinput/1.33.0/test/litest-device-acer-hawaii-touchpad.c /usr/src/debug/libinput/1.33.0/test/litest-device-generic-singletouc
 h.c /usr/src/debug/libinput/1.33.0/test/test-trackpoint.c /usr/src/debug/libinput/1.33.0/src/evdev-mt-touchpad.h /usr/src/debug/libinput/1.33.0/src/filter-low-dpi.c /usr/src/debug/libinput/1.33.0/test/litest-device-logitech-media-keyboard-elite.c /usr/src/debug/libinput/1.33.0/src/util-udev.h /usr/src/debug/libinput/1.33.0/test/litest-device-mouse-ps2.c /usr/src/debug/libinput/1.33.0/test/test-gestures.c /usr/src/debug/libinput/1.33.0/test/litest-device-apple-appletouch.c /usr/src/debug/libinput/1.33.0/test/litest-device-magic-trackpad.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-isdv4-e6-finger.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-cintiq-pro-16-pad.c /usr/src/debug/libinput/1.33.0/src/libinput-util.h /usr/src/debug/libinput/1.33.0/src/evdev-tablet-pad.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-calibrated-tablet.c /usr/src/debug/libinput/1.33.0/test/litest-device-xen-virtual-pointer.c /usr/src/debug/libinput/1.33.0/test/litest-device-
 ms-surface-cover.c /usr/src/debug/libinput/1.33.0/src/evdev-tablet-pad.h /usr/src/debug/libinput/1.33.0/test/litest-device-synaptics-x1-carbon-3rd.c /usr/src/debug/libinput/1.33.0/test/litest-device-synaptics-hover.c /usr/src/debug/libinput/1.33.0/test/litest-int.h /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-mobilestudio-pro-pad.c /usr/src/debug/libinput/1.33.0/src/evdev.c /usr/src/debug/libinput/1.33.0/src/timer.c /usr/src/debug/libinput/1.33.0/test/litest-device-touchscreen-invalid-range.c /usr/src/debug/libinput/1.33.0/test/litest-device-gpio-keys.c /usr/src/debug/libinput/1.33.0/test/test-touchpad-buttons.c /usr/src/debug/libinput/1.33.0/test/litest-device-cyborg-rat-5.c /usr/src/debug/libinput/1.33.0/src/evdev.h /usr/src/debug/libinput/1.33.0/src/timer.h /usr/src/debug/libinput/1.33.0/test/litest-device-keyboard-razer-blackwidow.c /usr/src/debug/libinput/1.33.0/src/util-prop-parsers.c /usr/src/debug/libinput/1.33.0/src/evdev-fallback.h /usr/src/debug/libinput/1.33.0
 /src/libinput-plugin-tablet-proximity-timer.h /usr/src/debug/libinput/1.33.0/test/litest-device-trackpoint.c /usr/src/debug/libinput/1.33.0/src/evdev-fallback.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-tablet-proximity-timer.c /usr/src/debug/libinput/1.33.0/src/util-prop-parsers.h /usr/src/debug/libinput/1.33.0/test/litest-device-keyboard-all-codes.c /usr/src/debug/libinput/1.33.0/test/test-quirks.c /usr/src/debug/libinput/1.33.0/test/test-switch.c /usr/src/debug/libinput/1.33.0/test/test-misc.c /usr/src/debug/libinput/1.33.0/test/litest-device-protocol-a-touch-screen.c /usr/src/debug/libinput/1.33.0/test/litest-device-mouse-wheel-hires-disabled.c /usr/src/debug/libinput/1.33.0/src/evdev-mt-touchpad-thumb.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-tablet-eraser-button.c /usr/src/debug/libinput/1.33.0/test/litest-device-keyboard-razer-blade-stealth-videoswitch.c /usr/src/debug/libinput/1.33.0/test/litest-device-alps-semi-mt.c /usr/src/debug/libinput/1.33.0/test/li
 test-device-wacom-cintiq-13hdt-pad.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-tablet-eraser-button.h /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-cintiq-13hdt-pen.c /usr/src/debug/libinput/1.33.0/test/test-touchpad.c /usr/src/debug/libinput/1.33.0/test/litest-device-synaptics-rmi4.c /usr/src/debug/libinput/1.33.0/test/litest-device-synaptics-t440.c /usr/src/debug/libinput/1.33.0/test/litest-device-synaptics-x220.c /usr/src/debug/libinput/1.33.0/test/litest-device-elan-tablet.c /usr/src/debug/libinput/1.33.0/src/filter-custom.c /usr/src/debug/libinput/1.33.0/src/filter-tablet.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-cintiq-pro-16-finger.c /usr/src/debug/libinput/1.33.0/src/filter-trackpoint.c /usr/src/debug/libinput/1.33.0/test/test-pointer.c /usr/src/debug/libinput/1.33.0/test/litest-device-dell-canvas-totem-touch.c /usr/src/debug/libinput/1.33.0/test/litest-device-uclogic-tablet.c /usr/src/debug/libinput/1.33.0/test/litest-main.c /usr/src/debug
 /libinput/1.33.0/test/litest-device-panasonic-cf-fv1.c /usr/src/debug/libinput/1.33.0/test/litest-device-panasonic-cf-sv1.c /usr/src/debug/libinput/1.33.0/src/evdev-plugin.c /usr/src/debug/libinput/1.33.0/src/evdev-tablet.c /usr/src/debug/libinput/1.33.0/src/util-multivalue.h /usr/src/debug/libinput/1.33.0/test/litest-device-synaptics-i2c.c /usr/src/debug/libinput/1.33.0/test/litest-device-thinkpad-extrabuttons.c /usr/src/debug/libinput/1.33.0/src/evdev-plugin.h /usr/src/debug/libinput/1.33.0/src/evdev-tablet.h /usr/src/debug/libinput/1.33.0/src/evdev-tablet-pad-leds.c /usr/src/debug/libinput/1.33.0/test/litest-device-alps-3fg.c /usr/src/debug/libinput/1.33.0/test/litest-device-keyboard-quirked.c /usr/src/debug/libinput/1.33.0/src/filter-touchpad-flat.c /usr/src/debug/libinput/1.33.0/src/filter-touchpad-x230.c /usr/src/debug/libinput/1.33.0/src/libinput-private-config.h /usr/src/debug/libinput/1.33.0/test/litest-device-lid-switch.c /usr/src/debug/libinput/1.33.0/src/util-mem.h /usr/
 src/debug/libinput/1.33.0/src/libinput-private.h /usr/src/debug/libinput/1.33.0/src/libinput-private-config.c /usr/src/debug/libinput/1.33.0/test/litest-device-alps-dualpoint.c /usr/src/debug/libinput/1.33.0/test/litest-device-touchscreen-fuzz.c /usr/src/debug/libinput/1.33.0/src/evdev-mt-touchpad-edge-scroll.c /usr/src/debug/libinput/1.33.0/test/test-trackball.c /usr/src/debug/libinput/1.33.0/test/litest-device-waltop-tablet.c /usr/src/debug/libinput/1.33.0/src/libinput-versionsort.h /usr/src/debug/libinput/1.33.0/src/evdev-frame.h /usr/src/debug/libinput/1.33.0/src/util-time.h /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-intuos5-finger.c /usr/src/debug/libinput/1.33.0/test/litest-device-dell-canvas-totem.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-cintiq-13hdt-finger.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-cintiq-pro-16-pen.c /usr/src/debug/libinput/1.33.0/src/util-ratelimit.h /usr/src/debug/libinput/1.33.0/src/libinput-plugin-button-debo
 unce.h /usr/src/debug/libinput/1.33.0/test/litest-device-format-string.c /usr/src/debug/libinput/1.33.0/test/litest-device-yubikey.c /usr/src/debug/libinput/1.33.0/src/libinput-plugin-button-debounce.c /usr/src/debug/libinput/1.33.0/src/util-ratelimit.c /usr/src/debug/libinput/1.33.0/test/test-utils.c /usr/src/debug/libinput/1.33.0/test/litest-device-keypad-slide-switch.c /usr/src/debug/libinput/1.33.0/test/litest-device-mouse-wheel-click-angle.c /usr/src/debug/libinput/1.33.0/src/libinput.h /usr/src/debug/libinput/1.33.0/test/litest-device-lid-switch-surface3.c /usr/src/debug/libinput/1.33.0/test/litest-device-mouse-roccat.c /usr/src/debug/libinput/1.33.0/test/test-touchpad-tap.c /usr/src/debug/libinput/1.33.0/test/litest-device-logitech-trackball.c /usr/src/debug/libinput/1.33.0/test/litest-device-sony-vaio-keys.c /usr/src/debug/libinput/1.33.0/src/filter-mouse.c /usr/src/debug/libinput/1.33.0/src/libinput.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-cintiq-12wx-pen.c
  /usr/src/debug/libinput/1.33.0/test/litest-device-mouse-wheel-click-count.c /usr/src/debug/libinput/1.33.0/src/util-backtrace.h /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-bamboo-2fg-pad.c /usr/src/debug/libinput/1.33.0/src/evdev-totem.c /usr/src/debug/libinput/1.33.0/test/litest-device-wacom-hid4800-pen.c"
packages/x86-64-v3-poky-linux/libinput/libinput-src: PKGV changed from 1.32.0 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-src: PV changed from "1.32.0" to "1.33.0"
packages/x86-64-v3-poky-linux/libinput/libinput-staticdev: PKGV changed from 1.32.0 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-staticdev: PV changed from "1.32.0" to "1.33.0"
packages/x86-64-v3-poky-linux/libinput/libinput: PKGSIZE changed from 1747753 to 1801857 (+3%)
packages/x86-64-v3-poky-linux/libinput/libinput: FILELIST: added "/usr/share/libinput/50-system-samsung.quirks /usr/share/libinput/50-system-getac.quirks /usr/share/libinput/30-vendor-holtek.quirks"
packages/x86-64-v3-poky-linux/libinput/libinput: PKGV changed from 1.32.0 [default] to 1.33.0 [default]
packages/x86-64-v3-poky-linux/libinput/libinput: PV changed from "1.32.0" to "1.33.0"
Changes to packages/x86-64-v3-poky-linux/libinput (sysroot):
  /usr/share/libinput/30-vendor-holtek.quirks was added
  /usr/share/libinput/50-system-getac.quirks was added
  /usr/share/libinput/50-system-samsung.quirks was added

--===============4156906995712487607==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libinput-upgrade-1.32.0-1.33.0.patch"

RnJvbSA1ZWFkZWYwYTFkYjIwYjdmZTY0ZWRjOGM3OTNlNzViNzdhMWQ3MDc5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMTUgRGVjIDIwMjYgMDY6MDI6NTAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJpbnB1dDogdXBncmFkZSAxLjMyLjAgLT4gMS4zMy4wCgpsaWJpbnB1dCAxLjMzLjAKY2k6IEJ1
bXAgdGhlIEZlZG9yYXMgdG8gNDQvNDUKY2xhbmctdGlkeTogZXhwbGljaXRseSBlbmFibGUgc29t
ZSB3aWxkY2FyZCBjaGVja3MKcXVpcmtzOiBtYXJrIEFwcGxlIFNQSSBpbnRlcm5hbCBrZXlib2Fy
ZCBhcyBpbnRlcm5hbAp0cmlhZ2UtcG9saWNpZXM6IGFkZCBhIGJ1Z2JvdCBsYWJlbCBmb3IgcHVu
dGluZyB0byBhIHBsdWdpbgpXYWtlIHVwIG91ciBlcG9sbGZkIGlmIHdlJ3JlIGVucXVldWluZyBh
biBldmVudCBvdXRzaWRlIGRpc3BhdGNoKCkKQWx3YXlzIE5VTEwgb3VyIHNvdXJjZXMgd2hlbiBy
ZW1vdmluZyB0aGVtCnRlc3Q6IGRpc2FibGUgdGFwcGluZyBmb3IgYSBkd3QgdGVzdAp0b3RlbTog
aWdub3JlIGEgQUJTX01UX1RSQUNLSU5HX0lEIGZvciBhbiB1bmluaXRpYWxpemVkIHNsb3QKbGli
aW5wdXQgMS4zMi45MDEKdHJpYWdlLXBvbGljaWVzOiBhZGQgYW5vdGhlciBBSSBidWdib3QgaG9v
awp0b3VjaHBhZDogYWRkIGEgbGVmdC9yaWdodC9ub25lIHRhcCBtYXBwaW5nCnRvdWNocGFkOiBh
cHBseSBwZW5kaW5nIHRhcCBtYXBwaW5ncyBhZnRlciByZWxlYXNlCnF1aXJrczogdGFnIEkyQyBr
ZXlib2FyZHMgYXMgaW50ZXJuYWwKcXVpcmtzOiBkaXNhYmxlIHdvYmJsZSBkZXRlY3Rpb24gb24g
dGhlIEFwcGxlIE1hZ2ljIFRyYWNrcGFkIDIKdGVzdDogc3BsaXQgdGhlIG11bHRpdGFwIGRyYWcg
dGVzdHMgaW50byB0aGVpciBvd24gY29sbGVjdGlvbgp0b3VjaHBhZDogQWRkIGEgc2V0dGluZyB0
byBkaXNhYmxlIG11bHRpIGZpbmdlciB0YXAgYW5kIGRyYWcKZG9jL3VzZXI6IGRvY3VtZW50IGNs
aWNrIGxvY2sKZXZkZXY6IGltcGxlbWVudCBjbGljayBsb2NrIGZvciBwb2ludGVyIGRldmljZXMK
QWRkIHRoZSBjbGljayBsb2NrIGNvbmZpZ3VyYXRpb24gQVBJCnRvdWNocGFkOiBrZWVwIGNpcmN1
bGFyIHNjcm9sbCBhIHNpbmdsZS1maW5nZXIgZ2VzdHVyZQp0b3VjaHBhZDogc2VuZCBhIHNjcm9s
bCBzdG9wIGV2ZW50IHdoZW4gYSBjaXJjdWxhciBzY3JvbGwgZmluZ2VyIGxpZnRzCnRvdWNocGFk
OiBkb24ndCBkcm9wIGEgY2lyY3VsYXIgc2Nyb2xsIHRvdWNoIHdoaWxlIHRhcC10by1jbGljayBo
b2xkcyBpdAp0b3VjaHBhZDogbWVhc3VyZSB0aGUgY2lyY3VsYXIgc2Nyb2xsIHJpbmcgZnJvbSB0
aGUgcmVhY2hhYmxlIGVkZ2UKdGVzdDogYWRkIHRoZSBQYW5hc29uaWMgTGV0J3MgTm90ZSBDRi1G
VjEgY2lyY3VsYXIgdG91Y2hwYWQKcXVpcmtzOiBBZGQgVGhpbmtwYWQgUDEgR2VuOSBoYXB0aWMg
dG91Y2hwYWQKbGliaW5wdXQ6IGFib3J0IGluc3RlYWQgb2Ygb3ZlcmZsb3dpbmcgYSByZWZlcmVu
Y2UgY291bnQKdGVzdDogcGFzcyB0aGUgY2FsbGVyJ3MgbG9jYXRpb24gdG8gbGl0ZXN0X2Fzc2Vy
dF9lbXB0eV9xdWV1ZQp0b3VjaHBhZDogSWdub3JlIGZvcm1lciBwYWxtcyBkdXJpbmcgdGFwcGlu
ZyBjb3JyZWNseQp0b3VjaHBhZDogc3luYyB0aGUgY3VycmVudCBzbG90IGFmdGVyIHJlc3VtaW5n
IGRldmljZQpxdWlya3M6IGFkZCBHZXRhYyBWMTIwIGFuZCBTNTEwQUQKcGx1Z2luOiByZXNldCB0
aGUgZGVib3VuY2Ugc3RhdGUgd2hlbiBhIGRldmljZSBpcyBzdXNwZW5kZWQKcGx1Z2luOiBub3Rp
ZnkgcGx1Z2lucyB3aGVuIGEgZGV2aWNlIGlzIHN1c3BlbmRlZCBvciByZXN1bWVkCnF1aXJrczog
YWRkIHByZXNzdXJlIHJhbmdlIGZvciB0aGUgR1BEIFBvY2tldCAzIHN0eWx1cwp0ZXN0OiBhZGQg
bGl0ZXN0X2Fzc2VydF9jb25maWcoKSBhcyB3cmFwcGVyIGZvciBjb25maWcgY2FsbHMKZmFsbGJh
Y2s6IHJlc2V0IGJ1dHRvbiBzY3JvbGxpbmcgb24gc3VzcGVuZCBhbmQgc2Nyb2xsIGNvbmZpZyBj
aGFuZ2VzCmZhbGxiYWNrOiByZXNldCBtaWRkbGUgYnV0dG9uIGVtdWxhdGlvbiB3aGVuIHJldHVy
bmluZyB0byBuZXV0cmFsIHN0YXRlCkZpeCB0b3VjaHBhZF9kcmFnX2NvbmZpZ19lbmFibGVkaXNh
YmxlIHRlc3QKdG9vbHM6IGluY2x1ZGUgaG9sZCBnZXN0dXJlcyBpbiBsaWJpbnB1dCByZWNvcmRp
bmdzCnRvb2xzOiB2YWxpZGF0ZSByZWNvcmRlZCBwaW5jaCByb3RhdGlvbiBhbmQgc2NhbGUgYXMg
c2NhbGFycwpxdWlya3M6IFBhbmFzb25pYyBDRi1GVjEgTW9kZWxDaXJjdWxhclRvdWNocGFkCmZh
bGxiYWNrOiBjbGVhciBsYXN0X2h3X2tleV9tYXNrIHdoZW4gcmV0dXJuaW5nIHRvIG5ldXRyYWwg
c3RhdGUKZG9jL3VzZXI6IEFkZCBhIGJsdXJiIHJlZ2FyZGluZyB0aGUgQUkgcG9saWN5CnRvdWNo
cGFkOiBzdGFydCBmcm9tIHRoZSBsYXN0IHBvaW50IHdoZW4gd29iYmxlIGRldGVjdGlvbiBlbmFi
bGVzIGh5c3RlcmVzaXMKZmlsdGVyOiBkaXNhbGxvdyB0aW55IGN1c3RvbSBhY2NlbCBzdGVwcwpx
dWlya3M6IGRpc2FibGUgdGhlIGh5c3RlcmVzaXMgb24gdGhlIEZyYW1ld29yayBMYXB0b3AgMTMg
UHJvIHRvdWNocGFkCnF1aXJrczogYWRkIEF0dHJUb3VjaHBhZEh5c3RlcmVzaXMgdG8gZW5hYmxl
IG9yIGRpc2FibGUgdGhlIGh5c3RlcmVzaXMKRml4IHZhcmlvdXMgdHlwb3MKdG91Y2hwYWQ6IGRv
bid0IGxldCB3b2JibGUgZGV0ZWN0aW9uIHJlLWVuYWJsZSBoeXN0ZXJlc2lzIGRpc2FibGVkIGJ5
IGEgcGx1Z2luCnF1aXJrczogUGFuYXNvbmljIENGLVNDNiBNb2RlbENpcmN1bGFyVG91Y2hwYWQK
cXVpcmtzOiBhZGQgR2V0YWMgWDYwMCB0b3VjaHBhZApmYWxsYmFjazogb25seSBvZmZlciByb3Rh
dGlvbiBvbiBkZXZpY2VzIHdpdGggcmVsYXRpdmUgbW90aW9uCnRyaWFnZS1wb2xpY2llczogYWRk
IGEgYnVnYm90IGxhYmVsIGZvciBsb3cgZWZmb3J0IEFJIGlzc3Vlcwp0cmlhZ2UtcG9saWNpZXM6
IGFkZCBhIGJ1Z2JvdCBtZXNzYWdlIGZvciBmb3JtYXR0aW5nIGZpeGVzCnRyaWFnZS1wb2xpY2ll
czogTWFrZSB0aGUgZXhwZWN0LW1yIGJ1Z2JvdCBtZXNzYWdlIGxlc3MgYW1iaWd1b3VzCmZpbHRl
cjogaWdub3JlIGEgemVybyBkZWx0YSBpbiB0aGUgY3VzdG9tIGZpbHRlciBiZWZvcmUgdGltaW5n
IGl0ClJlamVjdCBhIE5hTiBzdGVwIG9yIHBvaW50IGluIHRoZSBjdXN0b20gYWNjZWxlcmF0aW9u
IGNvbmZpZwpkb2MvdXNlcjogY3VzdG9tIHByb2ZpbGUgc2tpcHMgZHBpIG5vcm1hbGl6YXRpb24g
YW5kIHRoZSBtdWx0aXBsaWVyCkZpeCB0eXBvCnF1aXJrczogQWRkIHF1aXJrcyBmb3IgUmF6ZXJC
bGFkZTE4MjAyNiBhbmQgUmF6ZXJCbGFkZTE2MjAyNiBrZXlib2FyZHMKcXVpcmtzOiBhZGQgdGhl
IFN1cmZhY2UgUHJvIEZsZXggS2V5Ym9hcmQgdG91Y2hwYWQgb3ZlciBCbHVldG9vdGgKcXVpcmtz
OiByZW1vdmUgUkVMX0hXSEVFTCBmcm9tIHRoZSBIb2x0ZWsgMDREOTpBMDlGIGtleWJvYXJkIG5v
ZGUKcXVpcmtzOiBzeXN0ZW0tcGFuYXNvbmljOiBhZGQgQ0YtU1Y4IHRvdWNocGFkCmV2ZGV2OiBy
ZWxlYXNlIGtleXMgYmVmb3JlIG5vdGlmeWluZyBwYWlyZWQgZGV2aWNlcyBvZiBzdXNwZW5zaW9u
CltQQVRDSF0gQ2FtZXJhOiBhZGQgc3VwcG9ydCBmb3IgdGhlIGNhbWVyYSBsZW5zIGNvdmVyIHN3
aXRjaApxdWlya3M6IHRyYWlsaW5nIG5ld2xpbmUgdG8gNTAtc3lzdGVtLXNhbXN1bmcucXVpcmtz
CnF1aXJrczogYWRkIDUwLXN5c3RlbS1zYW1zdW5nLnF1aXJrcwptZXNvbi5idWlsZDogb25seSB0
YWtlIHRoZSB2ZXJzaW9uIGZyb20gbGliaW5wdXQncyBvd24gZ2l0IHJlcG9zaXRvcnkKdG9vbHMv
cmVjb3JkOiByZWNvcmQgdGhlIElEX0lOVEVHUkFUSU9OIHByb3BlcnR5IGluIHRoZSBvdXRwdXQK
LS0tCiAuLi4vd2F5bGFuZC97bGliaW5wdXRfMS4zMi4wLmJiID0+IGxpYmlucHV0XzEuMzMuMC5i
Yn0gICAgICAgICAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvd2F5bGFuZC97bGliaW5wdXRf
MS4zMi4wLmJiID0+IGxpYmlucHV0XzEuMzMuMC5iYn0gKDk3JSkKCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtZ3JhcGhpY3Mvd2F5bGFuZC9saWJpbnB1dF8xLjMyLjAuYmIgYi9tZXRhL3JlY2lw
ZXMtZ3JhcGhpY3Mvd2F5bGFuZC9saWJpbnB1dF8xLjMzLjAuYmIKc2ltaWxhcml0eSBpbmRleCA5
NyUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3dheWxhbmQvbGliaW5wdXRfMS4z
Mi4wLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvd2F5bGFuZC9saWJpbnB1dF8x
LjMzLjAuYmIKaW5kZXggZGFhYzFlNWEyMC4uNjk2MTIyNjBlNyAxMDA2NDQKLS0tIGEvbWV0YS9y
ZWNpcGVzLWdyYXBoaWNzL3dheWxhbmQvbGliaW5wdXRfMS4zMi4wLmJiCisrKyBiL21ldGEvcmVj
aXBlcy1ncmFwaGljcy93YXlsYW5kL2xpYmlucHV0XzEuMzMuMC5iYgpAQCAtMTUsNyArMTUsNyBA
QCBERVBFTkRTID0gImxpYmV2ZGV2IHVkZXYiCiBTUkNfVVJJID0gImdpdDovL2dpdGxhYi5mcmVl
ZGVza3RvcC5vcmcvbGliaW5wdXQvbGliaW5wdXQuZ2l0O3Byb3RvY29sPWh0dHBzO2JyYW5jaD1t
YWluO3RhZz0ke1BWfSBcCiAgICAgICAgICAgIGZpbGU6Ly9ydW4tcHRlc3QgXAogICAgICAgICAg
ICAiCi1TUkNSRVYgPSAiNWNmODMzYjU3MmY1YTMzNjYzODg4ZGEzMjFkY2UwYmExYWJkODJhMiIK
K1NSQ1JFViA9ICI3NTFmMGM0M2NkYWZmYTY1NzY2MDFkZmVkYzFlNGZiMzg5MTM5NzQ1IgogCiBV
UFNUUkVBTV9DSEVDS19HSVRUQUdSRUdFWCA9ICIoP1A8cHZlcj5cZCtcLlxkK1wuKD8hOVxkKylc
ZCspIgogCi0tIAoyLjQ3LjEKCg==

--===============4156906995712487607==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libinput-changelog.txt"

libinput 1.33.0
ci: Bump the Fedoras to 44/45
clang-tidy: explicitly enable some wildcard checks
quirks: mark Apple SPI internal keyboard as internal
triage-policies: add a bugbot label for punting to a plugin
Wake up our epollfd if we're enqueuing an event outside dispatch()
Always NULL our sources when removing them
test: disable tapping for a dwt test
totem: ignore a ABS_MT_TRACKING_ID for an uninitialized slot
libinput 1.32.901
triage-policies: add another AI bugbot hook
touchpad: add a left/right/none tap mapping
touchpad: apply pending tap mappings after release
quirks: tag I2C keyboards as internal
quirks: disable wobble detection on the Apple Magic Trackpad 2
test: split the multitap drag tests into their own collection
touchpad: Add a setting to disable multi finger tap and drag
doc/user: document click lock
evdev: implement click lock for pointer devices
Add the click lock configuration API
touchpad: keep circular scroll a single-finger gesture
touchpad: send a scroll stop event when a circular scroll finger lifts
touchpad: don't drop a circular scroll touch while tap-to-click holds it
touchpad: measure the circular scroll ring from the reachable edge
test: add the Panasonic Let's Note CF-FV1 circular touchpad
quirks: Add Thinkpad P1 Gen9 haptic touchpad
libinput: abort instead of overflowing a reference count
test: pass the caller's location to litest_assert_empty_queue
touchpad: Ignore former palms during tapping correcly
touchpad: sync the current slot after resuming device
quirks: add Getac V120 and S510AD
plugin: reset the debounce state when a device is suspended
plugin: notify plugins when a device is suspended or resumed
quirks: add pressure range for the GPD Pocket 3 stylus
test: add litest_assert_config() as wrapper for config calls
fallback: reset button scrolling on suspend and scroll config changes
fallback: reset middle button emulation when returning to neutral state
Fix touchpad_drag_config_enabledisable test
tools: include hold gestures in libinput recordings
tools: validate recorded pinch rotation and scale as scalars
quirks: Panasonic CF-FV1 ModelCircularTouchpad
fallback: clear last_hw_key_mask when returning to neutral state
doc/user: Add a blurb regarding the AI policy
touchpad: start from the last point when wobble detection enables hysteresis
filter: disallow tiny custom accel steps
quirks: disable the hysteresis on the Framework Laptop 13 Pro touchpad
quirks: add AttrTouchpadHysteresis to enable or disable the hysteresis
Fix various typos
touchpad: don't let wobble detection re-enable hysteresis disabled by a plugin
quirks: Panasonic CF-SC6 ModelCircularTouchpad
quirks: add Getac X600 touchpad
fallback: only offer rotation on devices with relative motion
triage-policies: add a bugbot label for low effort AI issues
triage-policies: add a bugbot message for formatting fixes
triage-policies: Make the expect-mr bugbot message less ambiguous
filter: ignore a zero delta in the custom filter before timing it
Reject a NaN step or point in the custom acceleration config
doc/user: custom profile skips dpi normalization and the multiplier
Fix typo
quirks: Add quirks for RazerBlade182026 and RazerBlade162026 keyboards
quirks: add the Surface Pro Flex Keyboard touchpad over Bluetooth
quirks: remove REL_HWHEEL from the Holtek 04D9:A09F keyboard node
quirks: system-panasonic: add CF-SV8 touchpad
evdev: release keys before notifying paired devices of suspension
[PATCH] Camera: add support for the camera lens cover switch
quirks: trailing newline to 50-system-samsung.quirks
quirks: add 50-system-samsung.quirks
meson.build: only take the version from libinput's own git repository
tools/record: record the ID_INTEGRATION property in the output

--===============4156906995712487607==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libinput/libinput-bin: PKGSIZE changed from 67848 to 76040 (+12%)
packages/x86-64-v3-poky-linux/libinput/libinput: FILELIST: added "/usr/share/libinput/50-system-samsung.quirks /usr/share/libinput/50-system-getac.quirks /usr/share/libinput/30-vendor-holtek.quirks"
Changes to packages/x86-64-v3-poky-linux/libinput (sysroot):
  /usr/share/libinput/30-vendor-holtek.quirks was added
  /usr/share/libinput/50-system-getac.quirks was added
  /usr/share/libinput/50-system-samsung.quirks was added

--===============4156906995712487607==--

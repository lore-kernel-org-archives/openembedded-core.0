Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6560.1796711195277408269
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:26:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=oGmICdvA;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=1n9EHLdb;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a254552219-63fa491c-c829-405f-9508-1ad5be3dace2-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796711195;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=nPKEdPCar0m9SQlBj0+xpztN8yz7mCNSnm3oCy49UP4=;
	b=oGmICdvAseMoiVmxNyFNNzK1O2rO5S2xRIGv/vcUX20ZI0wewsOuduetzXuhc4HX
	LX3Bp9e62C5vwbkio40x0zk9cwBsy8UI7a+8NLNR8fXmi6144wLj2jC2a/jHuOrBUXx
	31fLED5oYk5ixv5lXtzPIGt0k8e5zZT0nuKA6snk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796711195;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=nPKEdPCar0m9SQlBj0+xpztN8yz7mCNSnm3oCy49UP4=;
	b=1n9EHLdb1R8JjTJTP005aOJiWiNVIfkueOOXnW3F7vyTl+usE8+7x4Lyho7Fgp9w
	1T/oirH25tQZzk8eOWgPv/C/MNCdbI0RsITLfQLCyzVq0RwDd0njOfFJBazc2xdJV+Q
	R6PRoTH3k2puQxLW5YI9RKEIV+cdIIDcd6EQt29c=
Content-Type: multipart/mixed; boundary="===============5195916100017599342=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] wireplumber: upgrading to 0.5.20 SUCCEEDED
Message-ID: <010101a254552219-63fa491c-c829-405f-9508-1ad5be3dace2-000000@us-west-2.amazonses.com>
Date: Tue, 8 Dec 2026 06:26:35 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.08-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 06:26:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252233

--===============5195916100017599342==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *wireplumber* to *0.5.20* has Succeeded.

Next steps:
    - apply the patch: git am 0001-wireplumber-upgrade-0.5.19-0.5.20.patch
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
From 2bb17e368f76809e52cbbdf30b4743ba9d19d163 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 8 Dec 2026 05:42:22 +0000
Subject: [PATCH] wireplumber: upgrade 0.5.19 -> 0.5.20

WirePlumber 0.5.20
Additions & Enhancements:

  - ASHA hearing aid outputs are now named after the set's HiSyncId, and their
    volume, mute and balance are saved for the set, so that they persist when
    the other hearing aid becomes the leading device (!988)

  - Settings changes now also push a ``setting-changed`` event, so that scripts
    can handle them with event hooks (!943)

  - Reimplemented the event hook sorting using Kahn's algorithm, which is
    simpler and allocates less memory (!986)

  - Non built-in PCI sound cards from NVIDIA, AMD and Intel are now named
    "Graphics Card" instead of after their chip or kernel driver (!993)

Fixes:

  - Fixed sandboxed screencast clients being given access to all objects,
    overriding the restrictions set by the portal, which allowed them to see
    all nodes (!948)

  - Fixed camera portal clients no longer being linked with recent PipeWire
    versions, which also check for port permissions, by giving ports the
    permissions of their node (!968)

  - Fixed changes to other device entries of the permission store, such as the
    microphone, granting or revoking camera access to portal clients (!970)

  - Fixed a second ALSA node with a ".2" name suffix being created when its
    info changes while it is still being created (!991)

  - Fixed streams failing to link and getting destroyed when toggling the mono
    audio setting (!943)

  - Fixed the Xen VM type being reported as "zen", the VMware/VirtualBox regex
    in the ALSA VM rules, and VMs of types unknown to WirePlumber not being
    detected, so that the VM rules apply to them (#1054; !946, !950)

  - Fixed objects being left partially activated when their activation fails
    or is cancelled. The features enabled by that activation are now
    deactivated again (!973)

  - Fixed proxies of registry objects not being able to be bound again after
    destroying them (!972)

Past releases
~~~~~~~~~~~~~

WirePlumber 0.5.19
---
 .../{wireplumber_0.5.19.bb => wireplumber_0.5.20.bb}  | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)
 rename meta/recipes-multimedia/wireplumber/{wireplumber_0.5.19.bb => wireplumber_0.5.20.bb} (96%)

diff --git a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
similarity index 96%
rename from meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb
rename to meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
index 3f1f13a56c..24a7dbde08 100644
--- a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb
+++ b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
@@ -10,12 +10,11 @@ DEPENDS = "glib-2.0 glib-2.0-native lua pipewire \
     ${@bb.utils.contains("DISTRO_FEATURES", "gobject-introspection-data", "python3-native python3-lxml-native doxygen-native", "", d)} \
 "
 
-SRCREV = "4ab992fa2931ae2b17ef73508b1370030b7878c3"
-SRC_URI = " \
-    git://gitlab.freedesktop.org/pipewire/wireplumber.git;branch=master;protocol=https;tag=${PV} \
-    file://run-ptest \
-    file://90-OE-disable-session-dbus-dependent-features.lua \
-"
+SRCREV = "98b35b54a20b601b8861c1d780a9de008dadfbf0"
+SRC_URI = "git://gitlab.freedesktop.org/pipewire/wireplumber.git;branch=0.5;protocol=https;tag=${PV} \
+           file://run-ptest \
+           file://90-OE-disable-session-dbus-dependent-features.lua \
+           "
 
 
 inherit meson pkgconfig gobject-introspection systemd bash-completion ptest
-- 
2.47.1


--===============5195916100017599342==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/wireplumber/libwireplumber: FILELIST: removed "/usr/lib/libwireplumber-0.5.so.0.519.0", added "/usr/lib/libwireplumber-0.5.so.0.520.0"
Changes to packages/x86-64-v3-poky-linux/wireplumber (sysroot):
  /usr/lib/libwireplumber-0.5.so.0 changed symlink target from libwireplumber-0.5.so.0.519.0 to libwireplumber-0.5.so.0.520.0
  /usr/lib/libwireplumber-0.5.so.0.519.0 moved to /usr/lib/libwireplumber-0.5.so.0.520.0
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-standard-event-source: PKGSIZE changed from 26688 to 30784 (+15%)
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-ptest: FILELIST: added "/usr/lib/wireplumber/ptest/wp/test-permission-manager /usr/lib/wireplumber/ptest/wp/test-object"

--===============5195916100017599342==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/wireplumber: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber: SRC_URI changed from "git://gitlab.freedesktop.org/pipewire/wireplumber.git;branch=master;protocol=https;tag=0.5.19 file://run-ptest file://90-OE-disable-session-dbus-dependent-features.lua" to "git://gitlab.freedesktop.org/pipewire/wireplumber.git;branch=0.5;protocol=https;tag=0.5.20 file://run-ptest file://90-OE-disable-session-dbus-dependent-features.lua"
packages/x86-64-v3-poky-linux/wireplumber: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/libwireplumber: FILELIST: removed "/usr/lib/libwireplumber-0.5.so.0.519.0", added "/usr/lib/libwireplumber-0.5.so.0.520.0"
packages/x86-64-v3-poky-linux/wireplumber/libwireplumber: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/libwireplumber: PKGSIZE changed from 680973 to 685069 (+1%)
packages/x86-64-v3-poky-linux/wireplumber/libwireplumber: PV changed from "0.5.19" to "0.5.20"
Changes to packages/x86-64-v3-poky-linux/wireplumber (sysroot):
  /usr/lib/libwireplumber-0.5.so.0 changed symlink target from libwireplumber-0.5.so.0.519.0 to libwireplumber-0.5.so.0.520.0
  /usr/lib/libwireplumber-0.5.so.0.519.0 moved to /usr/lib/libwireplumber-0.5.so.0.520.0
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-bash-completion: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-bash-completion: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dbg: FILELIST: removed "/usr/lib/.debug/libwireplumber-0.5.so.0.519.0", added "/usr/lib/.debug/libwireplumber-0.5.so.0.520.0 /usr/lib/wireplumber/ptest/wp/.debug/test-object /usr/lib/wireplumber/ptest/wp/.debug/test-permission-manager"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dbg: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dbg: PKGSIZE changed from 9058928 to 9235000 (+2%)
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dbg: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-default-config: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-default-config: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dev: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dev: PKGSIZE changed from 1080665 to 1081027 (+0%)
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dev: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-doc: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-doc: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-af: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-af: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-as: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-as: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-be: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-be: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-bg: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-bg: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-bn-in: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-bn-in: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ca: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ca: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-cs: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-cs: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-da: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-da: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-de-ch: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-de-ch: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-de: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-de: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-el: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-el: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-eo: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-eo: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-es: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-es: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fa: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fa: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fi: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fi: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fr: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fr: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-gl: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-gl: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-gu: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-gu: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-he: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-he: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hi: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hi: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hr: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hr: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hu: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hu: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-id: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-id: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-it: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-it: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ja: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ja: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ka: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ka: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-kk: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-kk: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-kn: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-kn: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ko: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ko: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-lt: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-lt: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ml: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ml: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-mr: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-mr: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-my: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-my: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nb: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nb: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nl: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nl: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nn: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nn: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-oc: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-oc: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-or: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-or: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pa: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pa: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pl: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pl: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pt-br: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pt-br: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pt: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pt: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ro: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ro: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ru: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ru: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-si: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-si: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sk: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sk: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sl: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sl: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sr+latin: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sr+latin: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sr: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sr: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sv: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sv: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ta: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ta: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-te: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-te: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-tr: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-tr: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-uk: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-uk: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-zh-cn: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-zh-cn: PKGSIZE changed from 5933 to 6426 (+8%)
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-zh-cn: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-zh-tw: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-zh-tw: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-dbus-connection: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-dbus-connection: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-default-nodes-api: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-default-nodes-api: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-file-monitor-api: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-file-monitor-api: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-log-settings: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-log-settings: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-logind: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-logind: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-lua-scripting: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-lua-scripting: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-meta: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-meta: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-mixer-api: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-mixer-api: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-modem-manager: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-modem-manager: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-mpris: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-mpris: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-notifications-api: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-notifications-api: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-portal-permissionstore: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-portal-permissionstore: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-reserve-device: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-reserve-device: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-settings: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-settings: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-audio-adapter: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-audio-adapter: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-node: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-node: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-standard-link: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-standard-link: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-standard-event-source: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-standard-event-source: PKGSIZE changed from 26688 to 30784 (+15%)
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-standard-event-source: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-ptest: FILELIST: added "/usr/lib/wireplumber/ptest/wp/test-permission-manager /usr/lib/wireplumber/ptest/wp/test-object"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-ptest: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-ptest: PKGSIZE changed from 1513296 to 1579233 (+4%)
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-ptest: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-scripts: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-scripts: PKGSIZE changed from 363216 to 366422 (+1%)
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-scripts: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-src: FILELIST: directory renamed /usr/src/debug/wireplumber/0.5.19/tests/common -> /usr/src/debug/wireplumber/0.5.20/tests/common, directory renamed /usr/src/debug/wireplumber/0.5.19/lib/wp/private -> /usr/src/debug/wireplumber/0.5.20/lib/wp/private, directory renamed /usr/src/debug/wireplumber/0.5.19/src/tools -> /usr/src/debug/wireplumber/0.5.20/src/tools, directory renamed /usr/src/debug/wireplumber/0.5.19/modules -> /usr/src/debug/wireplumber/0.5.20/modules, directory renamed /usr/src/debug/wireplumber/0.5.19/tests/modules -> /usr/src/debug/wireplumber/0.5.20/tests/modules, directory renamed /usr/src/debug/wireplumber/0.5.19/modules/module-lua-scripting/wplua -> /usr/src/debug/wireplumber/0.5.20/modules/module-lua-scripting/wplua, directory renamed /usr/src/debug/wireplumber/0.5.19/lib/wp -> /usr/src/debug/wireplumber/0.5.20/lib/wp, directory renamed /usr/src/debug/wireplumber/0.5.19/src -> /usr/src/debug/wireplumber/0.5.20/sr
 c, directory renamed /usr/src/debug/wireplumber/0.5.19/modules/module-reserve-device -> /usr/src/debug/wireplumber/0.5.20/modules/module-reserve-device, directory renamed /usr/src/debug/wireplumber/0.5.19/modules/module-lua-scripting -> /usr/src/debug/wireplumber/0.5.20/modules/module-lua-scripting, directory renamed /usr/src/debug/wireplumber/0.5.19/tests/wplua -> /usr/src/debug/wireplumber/0.5.20/tests/wplua, directory renamed /usr/src/debug/wireplumber/0.5.19/modules/module-lua-scripting/api -> /usr/src/debug/wireplumber/0.5.20/modules/module-lua-scripting/api, directory renamed /usr/src/debug/wireplumber/0.5.19/tests -> /usr/src/debug/wireplumber/0.5.20/tests, removed "/usr/src/debug/wireplumber/0.5.19/tests/wp/metadata.c /usr/src/debug/wireplumber/0.5.19/tests/wp/state.c /usr/src/debug/wireplumber/0.5.19/tests/wp/proxy.c /usr/src/debug/wireplumber/0.5.19/tests/wp/spa-json.c /usr/src/debug/wireplumber/0.5.19/tests/wp/session-item.c /usr/src/debug/wireplumber/0.5.19/tests/wp/fact
 ory.c /usr/src/debug/wireplumber/0.5.19/tests/wp/spa-type.c /usr/src/debug/wireplumber/0.5.19/tests/wp/dynamic-rules.c /usr/src/debug/wireplumber/0.5.19/tests/wp/json-utils.c /usr/src/debug/wireplumber/0.5.19/tests/wp/client-context.c /usr/src/debug/wireplumber/0.5.19/tests/wp/core.c /usr/src/debug/wireplumber/0.5.19/tests/wp/conf.c /usr/src/debug/wireplumber/0.5.19/tests/wp/settings.c /usr/src/debug/wireplumber/0.5.19/tests/wp/object-manager.c /usr/src/debug/wireplumber/0.5.19/tests/wp/component-loader.c /usr/src/debug/wireplumber/0.5.19/tests/wp/transition.c /usr/src/debug/wireplumber/0.5.19/tests/wp/events.c /usr/src/debug/wireplumber/0.5.19/tests/wp/spa-pod.c /usr/src/debug/wireplumber/0.5.19/tests/wp/properties.c /usr/src/debug/wireplumber/0.5.19/tests/wp/object-interest.c", added "/usr/src/debug/wireplumber/0.5.20/tests/wp/proxy.c /usr/src/debug/wireplumber/0.5.20/tests/wp/state.c /usr/src/debug/wireplumber/0.5.20/tests/wp/session-item.c /usr/src/debug/wireplumber/0.5.20/tests
 /wp/json-utils.c /usr/src/debug/wireplumber/0.5.20/tests/wp/events.c /usr/src/debug/wireplumber/0.5.20/tests/wp/dynamic-rules.c /usr/src/debug/wireplumber/0.5.20/tests/wp/settings.c /usr/src/debug/wireplumber/0.5.20/tests/wp/conf.c /usr/src/debug/wireplumber/0.5.20/tests/wp/core.c /usr/src/debug/wireplumber/0.5.20/tests/wp/spa-pod.c /usr/src/debug/wireplumber/0.5.20/tests/wp/transition.c /usr/src/debug/wireplumber/0.5.20/tests/wp/client-context.c /usr/src/debug/wireplumber/0.5.20/tests/wp/permission-manager.c /usr/src/debug/wireplumber/0.5.20/tests/wp/spa-type.c /usr/src/debug/wireplumber/0.5.20/tests/wp/object-interest.c /usr/src/debug/wireplumber/0.5.20/tests/wp/factory.c /usr/src/debug/wireplumber/0.5.20/tests/wp/component-loader.c /usr/src/debug/wireplumber/0.5.20/tests/wp/object.c /usr/src/debug/wireplumber/0.5.20/tests/wp/spa-json.c /usr/src/debug/wireplumber/0.5.20/tests/wp/metadata.c /usr/src/debug/wireplumber/0.5.20/tests/wp/object-manager.c /usr/src/debug/wireplumber/0.5.2
 0/tests/wp/properties.c"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-src: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-src: PKGSIZE changed from 2110318 to 2149314 (+2%)
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-src: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-staticdev: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-staticdev: PV changed from "0.5.19" to "0.5.20"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber: PKGV changed from 0.5.19 [default] to 0.5.20 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber: PKGSIZE changed from 236596 to 236625 (+0%)
packages/x86-64-v3-poky-linux/wireplumber/wireplumber: PV changed from "0.5.19" to "0.5.20"

--===============5195916100017599342==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="wireplumber-changelog.txt"

WirePlumber 0.5.20
Additions & Enhancements:

  - ASHA hearing aid outputs are now named after the set's HiSyncId, and their
    volume, mute and balance are saved for the set, so that they persist when
    the other hearing aid becomes the leading device (!988)

  - Settings changes now also push a ``setting-changed`` event, so that scripts
    can handle them with event hooks (!943)

  - Reimplemented the event hook sorting using Kahn's algorithm, which is
    simpler and allocates less memory (!986)

  - Non built-in PCI sound cards from NVIDIA, AMD and Intel are now named
    "Graphics Card" instead of after their chip or kernel driver (!993)

Fixes:

  - Fixed sandboxed screencast clients being given access to all objects,
    overriding the restrictions set by the portal, which allowed them to see
    all nodes (!948)

  - Fixed camera portal clients no longer being linked with recent PipeWire
    versions, which also check for port permissions, by giving ports the
    permissions of their node (!968)

  - Fixed changes to other device entries of the permission store, such as the
    microphone, granting or revoking camera access to portal clients (!970)

  - Fixed a second ALSA node with a ".2" name suffix being created when its
    info changes while it is still being created (!991)

  - Fixed streams failing to link and getting destroyed when toggling the mono
    audio setting (!943)

  - Fixed the Xen VM type being reported as "zen", the VMware/VirtualBox regex
    in the ALSA VM rules, and VMs of types unknown to WirePlumber not being
    detected, so that the VM rules apply to them (#1054; !946, !950)

  - Fixed objects being left partially activated when their activation fails
    or is cancelled. The features enabled by that activation are now
    deactivated again (!973)

  - Fixed proxies of registry objects not being able to be bound again after
    destroying them (!972)

Past releases
~~~~~~~~~~~~~

WirePlumber 0.5.19

--===============5195916100017599342==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2019 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies
NOTE: Multiple providers are available for runtime pipewire-modules-protocol-native (pipewire, pipewire-native)
Consider defining a PREFERRED_RPROVIDER entry to match pipewire-modules-protocol-native

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-4e854d5313b980dc0ae63b779748ca7d48bfc7fc"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:4e854d5313b980dc0ae63b779748ca7d48bfc7fc"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 870 Local 605 Mirrors 0 Missed 265 Current 385 (69% match, 78% complete)
done.
Removing 2 stale sstate objects for arch allarch...done.
NOTE: Executing Tasks
NOTE: Running setscene task 410 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 465 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 503 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_qa_setscene)
NOTE: Running setscene task 509 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb:do_populate_lic_setscene)
NOTE: Running setscene task 512 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 528 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 530 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 542 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 545 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 546 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_spdx_setscene)
NOTE: Running setscene task 549 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 570 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland-protocols_1.50.bb:do_create_spdx_setscene)
NOTE: Running setscene task 575 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 586 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/iso-codes/iso-codes_4.20.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 587 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 590 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe wayland-protocols-1.50-r0: task do_create_spdx_setscene: Started
NOTE: recipe lua-5.5.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe wireplumber-0.5.20-r0: task do_populate_lic_setscene: Started
NOTE: recipe iso-codes-4.20.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe lua-5.5.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe fribidi-1.0.18-r0: task do_create_spdx_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 592 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_populate_sysroot_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Succeeded
NOTE: Running setscene task 605 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_create_spdx_setscene)
NOTE: Running setscene task 609 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe make-4.4.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 614 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_packagedata_setscene)
NOTE: Running setscene task 616 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 628 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: recipe wayland-protocols-1.50-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe wireplumber-0.5.20-r0: task do_populate_lic_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 636 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 638 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_recipe_spdx_setscene)
NOTE: recipe fribidi-1.0.18-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe iso-codes-4.20.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 639 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_create_recipe_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 640 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 641 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 642 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 643 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 645 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 646 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libxft-1_2.3.9-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Started
NOTE: recipe readline-8.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe fribidi-1.0.18-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 650 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_create_recipe_spdx_setscene)
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 651 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 652 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 653 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 674 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/iso-codes/iso-codes_4.20.1.bb:do_packagedata_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 678 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_populate_sysroot_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 683 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: Running setscene task 686 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_populate_sysroot_setscene)
NOTE: recipe fribidi-1.0.18-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 688 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_recipe_qa_setscene)
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 691 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_recipe_qa_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 699 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 704 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_recipe_qa_setscene)
NOTE: recipe lua-5.5.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 705 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 706 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 709 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_packagedata_setscene)
NOTE: recipe libxft-1_2.3.9-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe iso-codes-4.20.1-r0: task do_packagedata_setscene: Started
NOTE: recipe icu-79.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 715 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_populate_sysroot_setscene)
NOTE: recipe ffmpeg-9.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe bluez5-5.88-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sbc-2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe pipewire-1.6.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe fribidi-1.0.18-r0: task do_packagedata_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 719 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe cairo-1.18.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe icu-79.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 720 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_recipe_qa_setscene)
NOTE: recipe ffmpeg-9.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 722 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 723 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 726 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bluez5-5.88-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 730 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_populate_sysroot_setscene)
NOTE: recipe sbc-2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 732 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 734 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_packagedata_setscene)
NOTE: Running setscene task 735 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_recipe_qa_setscene)
NOTE: recipe pipewire-1.6.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 737 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe readline-8.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 739 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 741 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 743 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_recipe_qa_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe fribidi-1.0.18-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 745 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_spdx_setscene)
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe orc-0.4.44-r0: task do_recipe_qa_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_packagedata_setscene: Started
NOTE: recipe lua-5.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_packagedata_setscene: Started
NOTE: recipe icu-79.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe orc-0.4.44-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 747 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_recipe_qa_setscene)
NOTE: recipe avahi-0.9~rc5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 754 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 755 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe pixman-1_0.46.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 756 of 1255 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 757 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_recipe_qa_setscene)
NOTE: recipe lua-5.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 759 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_packagedata_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe icu-79.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 761 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 763 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 765 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland-protocols_1.50.bb:do_packagedata_setscene)
NOTE: Running setscene task 766 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_create_spdx_setscene)
NOTE: recipe avahi-0.9~rc5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 769 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 772 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_populate_sysroot_setscene)
NOTE: recipe harfbuzz-15.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 774 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_create_spdx_setscene)
NOTE: Running setscene task 775 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe pango-1.58.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libical-native-4.0.7-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 786 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb:do_create_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe wayland-protocols-1.50-r0: task do_packagedata_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libical-4.0.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 787 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_recipe_qa_setscene)
NOTE: recipe readline-8.3-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 792 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 793 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_spdx_setscene)
NOTE: recipe pango-1.58.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 800 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_create_spdx_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 801 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_recipe_qa_setscene)
NOTE: recipe fontconfig-2.18.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 802 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 803 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe wayland-protocols-1.50-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtheora-1.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 806 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_recipe_qa_setscene)
NOTE: recipe harfbuzz-15.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 813 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_recipe_qa_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 817 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: recipe iso-codes-4.20.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libical-native-4.0.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe cairo-1.18.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 821 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 825 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 831 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 832 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_package_setscene)
NOTE: recipe libdaemon-0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Started
NOTE: recipe fontconfig-2.18.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libglu-2_9.0.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libglu-2_9.0.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 833 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 834 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 835 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_spdx_setscene)
NOTE: Running setscene task 841 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 844 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_packagedata_setscene)
NOTE: Running setscene task 845 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 847 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 850 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 854 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 855 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 857 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 858 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 862 of 1255 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 864 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 871 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_packagedata_setscene)
NOTE: recipe libxv-1.0.13-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Started
NOTE: recipe vala-0.56.19-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe fontconfig-2.18.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe icu-79.1-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe vala-native-0.56.19-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxv-1.0.13-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 872 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vala-0.56.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 873 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libsndfile1-1.2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 874 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_recipe_qa_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe fontconfig-2.18.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 880 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 881 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 883 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_spdx_setscene)
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxext-1_1.3.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 884 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 885 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_recipe_qa_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 886 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 889 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_recipe_qa_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe icu-79.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe pixman-1_0.46.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 893 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 894 of 1255 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_recipe_qa_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe cairo-1.18.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 895 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 896 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_recipe_qa_setscene)
NOTE: recipe icu-79.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe fribidi-1.0.18-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 897 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 899 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe freetype-2.15.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 901 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 902 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_recipe_qa_setscene)
NOTE: recipe fribidi-1.0.18-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe fontconfig-2.18.3-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 903 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_recipe_qa_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe harfbuzz-15.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 906 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 907 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 909 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_spdx_setscene)
NOTE: recipe libical-native-4.0.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 910 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe freetype-2.15.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 911 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_recipe_qa_setscene)
NOTE: recipe harfbuzz-15.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe pixman-1_0.46.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libical-native-4.0.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 912 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe vala-native-0.56.19-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 913 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 914 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe fontconfig-2.18.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 915 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_spdx_setscene)
NOTE: recipe icu-79.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 917 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 918 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 919 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 920 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_spdx_setscene)
NOTE: recipe libvorbis-1.3.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_package_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 922 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_spdx_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe pixman-1_0.46.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 924 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_recipe_qa_setscene)
NOTE: recipe fontconfig-2.18.3-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 925 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_spdx_setscene)
NOTE: recipe kmod-34.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 926 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 927 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 929 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: Running setscene task 930 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 931 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_create_spdx_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 932 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_populate_sysroot_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 933 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 934 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_recipe_qa_setscene)
NOTE: recipe fontconfig-2.18.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 935 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_populate_sysroot_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 937 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 938 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_create_spdx_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 939 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_spdx_setscene)
NOTE: recipe libxft-1_2.3.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 940 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_recipe_qa_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 945 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_packagedata_setscene)
NOTE: Running setscene task 947 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 948 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 951 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_spdx_setscene)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 952 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 953 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 954 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 955 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 956 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 957 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_spdx_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 958 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 960 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 961 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 962 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 963 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_create_recipe_spdx_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 964 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_recipe_qa_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 966 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 967 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb:do_recipe_qa_setscene)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 968 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 969 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 970 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 971 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_spdx_setscene)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 972 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe fontconfig-2.18.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 973 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 974 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 975 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 976 of 1255 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxrender-1_0.9.13-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 977 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 978 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_recipe_qa_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 979 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe fontconfig-2.18.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 980 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_recipe_qa_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 981 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 982 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_recipe_qa_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 983 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 984 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 985 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_recipe_qa_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 986 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libogg-1.3.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe vala-native-0.56.19-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 988 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 989 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 990 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe vala-native-0.56.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libogg-1.3.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 991 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 992 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 998 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 999 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 1000 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1001 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_packagedata_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe icu-79.1-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1002 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1004 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_populate_sysroot_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 1005 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1006 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe icu-79.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe pixman-1_0.46.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1007 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1008 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1009 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe pixman-1_0.46.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxrender-1_0.9.13-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1010 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1011 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe freetype-2.15.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 1013 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 1014 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_packagedata_setscene)
NOTE: Running setscene task 1016 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1018 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 1019 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1020 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1021 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 1022 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_packagedata_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1023 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_packagedata_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1024 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1025 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_populate_sysroot_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1027 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1029 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1030 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1031 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1032 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 1034 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1035 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1037 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1039 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_packagedata_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1042 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1043 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1045 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_recipe_qa_setscene)
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 1047 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1048 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1050 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1051 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_recipe_qa_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1054 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1055 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1056 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1057 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1058 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1060 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_packagedata_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1061 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1063 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_recipe_qa_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1064 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1065 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1066 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1067 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1069 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 1070 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 1071 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1072 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_packagedata_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1073 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_populate_sysroot_setscene)
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1074 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1075 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_populate_sysroot_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1076 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_populate_sysroot_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1079 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_recipe_qa_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1080 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1082 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_packagedata_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1083 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_populate_sysroot_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1084 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1086 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_packagedata_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1087 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_recipe_qa_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1088 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1089 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1095 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 1097 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_recipe_qa_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1098 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1100 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_packagedata_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1102 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_recipe_qa_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 1105 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1106 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_recipe_qa_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_packagedata_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1108 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_recipe_qa_setscene)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1109 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1111 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 1112 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1117 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1120 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1122 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1123 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_populate_sysroot_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1125 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1126 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1127 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1128 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 877 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_fetch)
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1130 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_recipe_qa_setscene)
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 990 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: Running task 1014 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_fetch)
NOTE: recipe libxml2-2.15.4-r0: task do_fetch: Started
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1106 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_write_config)
NOTE: Running setscene task 1132 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 1122 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_fetch)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: Running task 1136 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_fetch)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running task 1144 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_fetch)
NOTE: Running task 1146 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_fetch)
NOTE: Running task 1150 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_fetch)
NOTE: Running task 1152 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_fetch)
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1154 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: Running task 1155 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: Running setscene task 1134 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_fetch: Started
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1135 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_fetch: Succeeded
NOTE: recipe libxml2-2.15.4-r0: task do_fetch: Succeeded
NOTE: Running setscene task 1136 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 1137 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_write_config: Started
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_fetch: Started
NOTE: recipe libogg-1.3.6-r0: task do_fetch: Started
NOTE: recipe readline-8.3-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_fetch: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_fetch: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_fetch: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_write_config: Succeeded
NOTE: recipe libogg-1.3.6-r0: task do_fetch: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_fetch: Succeeded
NOTE: Running setscene task 1138 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1139 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_packagedata_setscene)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_fetch: Succeeded
NOTE: Running setscene task 1140 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running setscene task 1141 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_packagedata_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1143 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1144 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 1145 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_fetch: Succeeded
NOTE: Running setscene task 1146 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Started
NOTE: recipe readline-8.3-r0: task do_fetch: Succeeded
NOTE: Running setscene task 1147 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1149 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_populate_sysroot_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running setscene task 1150 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_populate_sysroot_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1151 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_populate_sysroot_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1152 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_recipe_qa_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1153 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1154 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1155 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1156 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_populate_sysroot_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1157 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1158 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1159 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1162 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1164 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1166 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1167 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1168 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1179 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_recipe_qa_setscene)
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1180 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1181 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1184 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1186 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1188 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_recipe_qa_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1189 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1192 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1194 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1195 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1197 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1199 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1200 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_recipe_qa_setscene)
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1202 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1204 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1206 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1209 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1201 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_unpack)
NOTE: Running task 1203 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: Running task 1204 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_unpack)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 1210 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_unpack)
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1259 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_fetch)
NOTE: Running task 1260 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_unpack)
NOTE: Running task 1261 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_unpack)
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1210 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1211 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1213 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxml2-2.15.4-r0: task do_unpack: Started
NOTE: recipe wayland-1.26.0-r0: task do_unpack: Started
NOTE: Running task 1274 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_fetch)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_unpack: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1276 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_unpack)
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: Running task 1278 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_fetch)
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1280 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe libical-4.0.7-r0: task do_fetch: Started
NOTE: recipe libogg-1.3.6-r0: task do_unpack: Started
NOTE: recipe readline-8.3-r0: task do_unpack: Started
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1287 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_fetch)
NOTE: Running task 1295 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_unpack: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_package_setscene: Started
NOTE: Running task 1296 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_patch)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libical-4.0.7-r0: task do_fetch: Succeeded
NOTE: Running task 1303 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_unpack)
NOTE: recipe libogg-1.3.6-r0: task do_unpack: Succeeded
NOTE: Running task 1304 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_patch)
NOTE: recipe kmod-34.3-r0: task do_fetch: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_fetch: Started
NOTE: recipe readline-8.3-r0: task do_unpack: Succeeded
NOTE: Running task 1305 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_patch)
NOTE: recipe kmod-34.3-r0: task do_fetch: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_fetch: Started
NOTE: Running task 1309 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_fetch)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_fetch: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_unpack: Succeeded
NOTE: Running task 1315 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_unpack)
NOTE: Running task 1316 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_patch)
NOTE: recipe wayland-1.26.0-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_unpack: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_unpack: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1317 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_patch)
NOTE: recipe libogg-1.3.6-r0: task do_patch: Started
NOTE: Running setscene task 1216 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: Running task 1318 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe vala-0.56.19-r0: task do_fetch: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_fetch: Succeeded
NOTE: Running task 1323 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_fetch)
NOTE: recipe readline-8.3-r0: task do_patch: Started
NOTE: recipe libdaemon-0.14-r0: task do_fetch: Started
NOTE: Running task 1324 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_fetch)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_unpack: Succeeded
NOTE: Running task 1325 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_patch)
NOTE: recipe libical-4.0.7-r0: task do_unpack: Started
NOTE: recipe libdaemon-0.14-r0: task do_fetch: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_patch: Started
NOTE: Running task 1327 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe libogg-1.3.6-r0: task do_patch: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_fetch: Started
NOTE: Running task 1370 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_fetch)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_patch: Started
NOTE: Running task 1371 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe libpciaccess-0.19-r0: task do_fetch: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_fetch: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_patch: Succeeded
NOTE: Running task 1381 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_unpack)
NOTE: recipe libpciaccess-0.19-r0: task do_fetch: Succeeded
NOTE: Running task 1383 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_fetch)
NOTE: Running task 1384 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_unpack)
NOTE: Running task 1386 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_fetch)
NOTE: recipe wayland-1.26.0-r0: task do_patch: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_unpack: Succeeded
NOTE: Running task 1387 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1388 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_patch)
NOTE: recipe libdrm-2.4.134-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_patch: Succeeded
NOTE: Running task 1389 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_recipe_qa)
NOTE: recipe libdrm-2.4.134-r0: task do_fetch: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_fetch: Started
NOTE: recipe lua-5.5.1-r0: task do_fetch: Started
NOTE: recipe eudev-3.3.0-r0: task do_unpack: Started
NOTE: Running task 1394 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_fetch)
NOTE: recipe kmod-34.3-r0: task do_unpack: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_fetch: Succeeded
NOTE: Running task 1395 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_fetch)
NOTE: recipe wayland-1.26.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libical-4.0.7-r0: task do_patch: Started
NOTE: recipe readline-8.3-r0: task do_patch: Succeeded
NOTE: recipe libxml2-2.15.4-r0: task do_unpack: Succeeded
NOTE: Running task 1396 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_fetch)
NOTE: Running task 1397 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_patch)
NOTE: recipe lua-5.5.1-r0: task do_fetch: Succeeded
NOTE: recipe venus-protocol-1.1.3-r0: task do_recipe_qa: Started
NOTE: Running task 1398 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_fetch)
NOTE: recipe kmod-34.3-r0: task do_unpack: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_fetch: Started
NOTE: Running task 1399 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_patch)
NOTE: recipe libxshmfence-1.3.3-r0: task do_fetch: Succeeded
NOTE: Running task 1400 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_write_config)
NOTE: recipe xrandr-1_1.5.4-r0: task do_fetch: Started
NOTE: recipe libical-4.0.7-r0: task do_patch: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_fetch: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_fetch: Succeeded
NOTE: Running task 1403 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_unpack)
NOTE: recipe libxml2-2.15.4-r0: task do_patch: Started
NOTE: Running task 1405 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_unpack)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_fetch: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_patch: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_fetch: Succeeded
NOTE: Running task 1406 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_deploy_source_date_epoch)
NOTE: recipe eudev-3.3.0-r0: task do_unpack: Succeeded
NOTE: Running task 1412 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_patch)
NOTE: Running task 1419 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_recipe_qa)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_fetch: Succeeded
NOTE: recipe kmod-34.3-r0: task do_patch: Started
NOTE: Running task 1420 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_deploy_source_date_epoch)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_write_config: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1421 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_fetch)
NOTE: recipe vala-0.56.19-r0: task do_unpack: Started
NOTE: recipe libdaemon-0.14-r0: task do_unpack: Started
NOTE: recipe wayland-1.26.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_write_config: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_unpack: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_deploy_source_date_epoch unihash changed to 7b47977fc9859dd777b576001edf5af3d4f3b12924f5b3d3dc5af8fd9205bbdd
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe eudev-3.3.0-r0: task do_patch: Started
NOTE: recipe libogg-1.3.6-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe kmod-34.3-r0: task do_patch: Succeeded
NOTE: recipe mesa-2_26.3.1-r0: task do_recipe_qa: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_fetch: Started
NOTE: recipe libxml2-2.15.4-r0: task do_patch: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_patch: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_package_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: Running setscene task 1186 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1188 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 1219 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: Running task 1422 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_deploy_source_date_epoch)
NOTE: Running task 1423 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: Running task 1424 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_patch)
NOTE: Running task 1425 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_unpack)
NOTE: Running task 1426 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_unpack)
NOTE: recipe libogg-1.3.6-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_deploy_source_date_epoch unihash changed to 85a5c4b8629ec22430a49b854e1a6d715adf817baf05fbf045ef306aac47426a
NOTE: recipe bash-completion-2.18.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libdaemon-0.14-r0: task do_patch: Started
NOTE: recipe libpciaccess-0.19-r0: task do_unpack: Started
NOTE: recipe bluez5-5.88-r0: task do_unpack: Started
NOTE: recipe libpciaccess-0.19-r0: task do_unpack: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_unpack: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe mesa-2_26.3.1-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 1175 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1184 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1187 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 1225 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running task 1427 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_patch)
NOTE: Running task 1428 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_fetch)
NOTE: Running task 1429 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_patch)
NOTE: recipe libdaemon-0.14-r0: task do_patch: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1433 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_unpack)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_deploy_source_date_epoch unihash changed to cd7562eb7bc9fdd07d74e606dd8543de4c7af74224f34c494861e2653b12bb0e
NOTE: recipe libxml2-2.15.4-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_unpack: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_fetch: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe vala-0.56.19-r0: task do_patch: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_patch: Started
NOTE: recipe libdrm-2.4.134-r0: task do_unpack: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe mesa-2_26.3.1-r0: task do_fetch: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_deploy_source_date_epoch unihash changed to 6e1503f7ff198e2dd58db040a3f9cb7a08743ba084cb6c32a4834b606121433b
NOTE: recipe mesa-2_26.3.1-r0: task do_fetch: Succeeded
NOTE: recipe libdrm-2.4.134-r0: task do_unpack: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_patch: Succeeded
NOTE: recipe libpciaccess-0.19-r0: task do_patch: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_fetch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: Running setscene task 1226 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: Running task 1444 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_unpack)
NOTE: Running task 1445 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_patch)
NOTE: Running task 1447 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_patch)
NOTE: Running task 1449 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_deploy_source_date_epoch)
NOTE: Running task 1451 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_write_config)
NOTE: Running task 1453 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_deploy_source_date_epoch)
NOTE: Running task 1454 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_unpack)
NOTE: Running task 1455 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_write_config)
NOTE: Running task 1456 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_unpack)
NOTE: Running task 1457 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_unpack)
NOTE: Running task 1458 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_unpack)
NOTE: Running task 1459 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_unpack)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1228 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libdrm-2.4.134-r0: task do_patch: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_unpack: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe bluez5-5.88-r0: task do_patch: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_write_config: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_write_config: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_unpack: Started
NOTE: recipe lua-5.5.1-r0: task do_unpack: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_unpack: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_unpack: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_unpack: Started
NOTE: recipe lua-5.5.1-r0: task do_unpack: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_unpack: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_write_config: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_unpack: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_write_config: Succeeded
NOTE: Running setscene task 1230 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running task 1460 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_patch)
NOTE: Running task 1461 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_unpack)
NOTE: Running task 1462 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_unpack)
NOTE: Running task 1463 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_patch)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1232 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_patch: Succeeded
NOTE: Running setscene task 1233 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1234 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_unpack: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_patch: Started
NOTE: recipe lua-5.5.1-r0: task do_patch: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_unpack: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_unpack: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: Running task 1466 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_patch)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_unpack: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_unpack: Succeeded
NOTE: Running task 1467 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_patch)
NOTE: Running task 1468 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_patch)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bluez5-5.88-r0: task do_patch: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1469 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_patch)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_deploy_source_date_epoch unihash changed to e46b41b5cf58d21d500910c589b9e5b60e655990a1b20c465aebbe8bdf0e3472
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_patch: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_patch: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_patch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_patch: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_patch: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_patch: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_deploy_source_date_epoch unihash changed to aa65d7b20b3bda040f824c2d66179591a1e4c6b26dd5f2b5e62860aff57961f5
NOTE: recipe xrandr-1_1.5.4-r0: task do_patch: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_patch: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_patch: Succeeded
NOTE: Running setscene task 1202 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1240 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: Running task 1471 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_fetch)
NOTE: Running task 1556 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_unpack)
NOTE: Running task 1560 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_deploy_source_date_epoch)
NOTE: Running task 1561 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_write_config)
NOTE: Running task 1562 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1565 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_deploy_source_date_epoch)
NOTE: Running task 1576 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_deploy_source_date_epoch)
NOTE: Running task 1577 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_deploy_source_date_epoch)
NOTE: Running task 1578 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_generate_toolchain_file)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_patch: Succeeded
NOTE: Running task 1580 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_fetch)
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_fetch: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_unpack: Succeeded
NOTE: Running task 1581 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_patch)
NOTE: recipe libvorbis-1.3.7-r0: task do_fetch: Succeeded
NOTE: Running task 1582 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_deploy_source_date_epoch)
NOTE: recipe avahi-0.9~rc5-r0: task do_unpack: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libdaemon-0.14-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe eudev-3.3.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libical-4.0.7-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe kmod-34.3-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1583 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_patch)
NOTE: recipe kmod-34.3-r0: task do_write_config: Started
NOTE: recipe libical-4.0.7-r0: task do_generate_toolchain_file: Started
NOTE: recipe flac-1.5.0-r0: task do_fetch: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_unpack: Started
NOTE: Running task 1586 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_deploy_source_date_epoch)
NOTE: recipe flac-1.5.0-r0: task do_fetch: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe kmod-34.3-r0: task do_write_config: Succeeded
NOTE: Running task 1587 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_write_config)
NOTE: Running task 1588 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_unpack)
NOTE: recipe venus-protocol-1.1.3-r0: task do_patch: Started
NOTE: Running task 1594 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_fetch)
NOTE: recipe bluez5-5.88-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libpciaccess-0.19-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1242 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: recipe avahi-0.9~rc5-r0: task do_patch: Started
NOTE: recipe libpciaccess-0.19-r0: task do_write_config: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_unpack: Started
NOTE: recipe libxv-1.0.13-r0: task do_fetch: Started
NOTE: recipe libxv-1.0.13-r0: task do_fetch: Succeeded
NOTE: Running setscene task 1246 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_write_config: Succeeded
NOTE: Running setscene task 1247 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: recipe libdaemon-0.14-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_deploy_source_date_epoch unihash changed to 472846ca1d36a094ab4680f0600b1c2bfc25b366db3ec6093a02a8c341d332ff
NOTE: recipe venus-protocol-1.1.3-r0: task do_patch: Succeeded
NOTE: recipe kmod-34.3-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_unpack: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bluez5-5.88-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_patch: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_deploy_source_date_epoch unihash changed to 0d77d5b8410ec2a3a7475f299a1c5c36a2a26cf39a3e6aeeca7934a8aae36be7
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_deploy_source_date_epoch unihash changed to 2da1986496c418da83afb44cb901fdb043ef5d0d3d14ca32f5bfa4853f00c92e
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_deploy_source_date_epoch unihash changed to 470d85dc649b12958fa07764cd70f6e6fc02be9662e9e2d99096ad33e0eca6b4
NOTE: recipe eudev-3.3.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_deploy_source_date_epoch unihash changed to 81f25fab75a8da89c1fa52b69198f3a30ba1667669c6ac22acfffad7d7d56872
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_deploy_source_date_epoch unihash changed to eaf99a27910550ac3ce35932bb7f8a9f02566aa595ee4b43d6384a20b8f0db35
NOTE: recipe libpciaccess-0.19-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_deploy_source_date_epoch unihash changed to c01e95b3e296025b072e4a8d043eea08110e76f10641cd2d4c8eb5fa0753ef42
NOTE: Running setscene task 1192 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1199 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1201 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1207 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: Running task 1606 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_deploy_source_date_epoch)
NOTE: Running task 1607 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_patch)
NOTE: Running task 1608 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_fetch)
NOTE: Running task 1609 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_deploy_source_date_epoch)
NOTE: Running task 1611 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_write_config)
NOTE: Running task 1621 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_fetch)
NOTE: Running task 1630 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 1632 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_deploy_source_date_epoch)
NOTE: Running task 1633 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_deploy_source_date_epoch)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtheora-1.2.0-r0: task do_fetch: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_patch: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_fetch: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libdrm-2.4.134-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libdrm-2.4.134-r0: task do_write_config: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libsndfile1-1.2.2-r0: task do_fetch: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe libdrm-2.4.134-r0: task do_write_config: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_fetch: Succeeded
NOTE: Running task 1870 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2022 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2023 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2027 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2035 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe libvorbis-1.3.7-r0: task do_patch: Succeeded
NOTE: Running task 2040 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2041 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2042 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe libxml2-2.15.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libogg-1.3.6-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe readline-8.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libdrm-2.4.134-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_deploy_source_date_epoch unihash changed to 053355a84d28b73064a7fb92f82aa13db28ee3a6d0d44ed349b9c24923a63797
NOTE: recipe venus-protocol-1.1.3-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe kmod-34.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libdaemon-0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vala-0.56.19-r0: task do_prepare_recipe_sysroot: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_deploy_source_date_epoch unihash changed to 6d6065037e3b7f3d6d0986aeb9943bb33faa0b5f74189ac8f3825c72cef47a58
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_deploy_source_date_epoch unihash changed to f6dc739945e0e58b274cccce70e300f6f9481ce68085a5ad8d7ea5a71a4ba3f7
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_deploy_source_date_epoch unihash changed to 6e094e06108a0ef9ea6fc97823f3c93df5381df469f7c260a0fedfb03168a5e3
NOTE: recipe libxml2-2.15.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libogg-1.3.6-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe readline-8.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2043 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_configure)
NOTE: Running task 2044 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_configure)
NOTE: Running task 2045 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_configure)
NOTE: Running task 2048 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2067 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe libdaemon-0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2070 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_deploy_source_date_epoch)
NOTE: Running task 2071 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_deploy_source_date_epoch)
NOTE: Running task 2072 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_configure)
NOTE: Running task 2073 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_deploy_source_date_epoch)
NOTE: recipe libogg-1.3.6-r0: task do_configure: Started
NOTE: recipe libxml2-2.15.4-r0: task do_configure: Started
NOTE: recipe readline-8.3-r0: task do_configure: Started
NOTE: recipe libpciaccess-0.19-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libdaemon-0.14-r0: task do_configure: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2074 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_configure)
NOTE: recipe kmod-34.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2075 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_configure)
NOTE: Running task 2076 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_configure)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_configure: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_deploy_source_date_epoch unihash changed to 6196f6fa7dcb7e79d081b746bb1b45c5cd1b266176c8e09915c911fc2b1c94c2
NOTE: recipe kmod-34.3-r0: task do_configure: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_configure: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_deploy_source_date_epoch unihash changed to 7887b112bc9246d8a889cfac14511b03464c49d5a644e3875b829f406f01c5d2
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_deploy_source_date_epoch unihash changed to d30300a7e2c7c545e57d8672ec94f37a8dc6cb22f5c16a32f0c2623a1fa0ad05
NOTE: recipe libpciaccess-0.19-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2077 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_configure)
NOTE: Running task 2078 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_configure)
NOTE: Running task 2079 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_configure)
NOTE: Running task 2081 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_write_config)
NOTE: Running task 2082 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2083 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_prepare_recipe_sysroot)
NOTE: recipe vala-0.56.19-r0: task do_configure: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_configure: Started
NOTE: recipe libpciaccess-0.19-r0: task do_configure: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_write_config: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_write_config: Succeeded
NOTE: Running task 2084 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_write_config)
NOTE: recipe xrandr-1_1.5.4-r0: task do_write_config: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_write_config: Succeeded
NOTE: Running task 2085 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_write_config)
NOTE: recipe libxshmfence-1.3.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_write_config: Started
NOTE: Running task 2086 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_prepare_recipe_sysroot)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_write_config: Succeeded
NOTE: Running task 2087 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_write_config)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_write_config: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_write_config: Succeeded
NOTE: Running task 2088 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_configure)
NOTE: recipe venus-protocol-1.1.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2089 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_configure)
NOTE: recipe libxshmfence-1.3.3-r0: task do_configure: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_configure: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2090 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_configure)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_configure: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_fetch: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2091 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_unpack)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_unpack: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_configure: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_configure: Succeeded
NOTE: Running task 2092 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_compile)
NOTE: Running task 2093 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_compile)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_compile: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_compile: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_compile: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_compile: Succeeded
NOTE: Running task 2094 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_install)
NOTE: Running task 2095 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_install)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_unpack: Succeeded
NOTE: Running task 2096 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_patch)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_install: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_install: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_patch: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_patch: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_fetch: Succeeded
NOTE: Running task 2097 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 2098 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_unpack)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_unpack: Started
NOTE: recipe libpciaccess-0.19-r0: task do_configure: Succeeded
NOTE: Running task 2099 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe venus-protocol-1.1.3-r0: task do_configure: Succeeded
NOTE: Running task 2100 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_compile)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_deploy_source_date_epoch unihash changed to b0a6a1fed6ab613b40733d2c654356aa17cb3518541738e35ac3c793dec8fdd9
NOTE: recipe libpciaccess-0.19-r0: task do_compile: Started
NOTE: Setscene tasks completed
NOTE: Running task 2101 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_generate_toolchain_file)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_install: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_install: Succeeded
NOTE: recipe kmod-34.3-r0: task do_configure: Succeeded
NOTE: Running task 2102 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_compile)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_generate_toolchain_file: Started
NOTE: Running task 2103 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_populate_sysroot)
NOTE: Running task 2104 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_populate_sysroot)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_generate_toolchain_file: Succeeded
NOTE: Running task 2105 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_compile)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe kmod-34.3-r0: task do_compile: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_populate_sysroot: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_populate_sysroot: Started
NOTE: Running task 2121 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_unpack)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_configure: Succeeded
NOTE: Running task 2122 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_compile)
NOTE: recipe venus-protocol-1.1.3-r0: task do_compile: Started
NOTE: recipe flac-1.5.0-r0: task do_unpack: Started
NOTE: recipe libpciaccess-0.19-r0: task do_compile: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_compile: Started
NOTE: Running task 2123 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_install)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_unpack: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_unpack: Succeeded
NOTE: Running task 2124 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_patch)
NOTE: Running task 2144 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_patch)
NOTE: recipe libpciaccess-0.19-r0: task do_install: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_patch: Started
NOTE: recipe flac-1.5.0-r0: task do_patch: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_patch: Succeeded
NOTE: Running task 2145 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_deploy_source_date_epoch)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_populate_sysroot unihash changed to ac9c7ed7b1f71c777cc7ea2b5814256e7e99a4a5d8ed8dd80108d7ab2f5e1a05
NOTE: recipe libxfixes-1_6.0.2-r0: task do_populate_sysroot: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe flac-1.5.0-r0: task do_patch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_populate_sysroot unihash changed to ce168d4732f779d6305984bae3ec059f6e3461e1f33befe9b6aa689758827964
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_compile: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_deploy_source_date_epoch unihash changed to f575383a8ed851628cf951af1a5dd16e89c8702a99e0fc811c61a1618a3b4881
NOTE: Setscene tasks completed
NOTE: Running task 2146 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_generate_toolchain_file)
NOTE: recipe libpciaccess-0.19-r0: task do_install: Succeeded
NOTE: Running task 2147 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2148 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2149 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_install)
NOTE: Running task 2163 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_unpack)
NOTE: Running task 2164 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_populate_sysroot)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_generate_toolchain_file: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxv-1.0.13-r0: task do_unpack: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe libpciaccess-0.19-r0: task do_populate_sysroot: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_install: Started
NOTE: Running task 2165 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_configure)
NOTE: recipe kmod-34.3-r0: task do_compile: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_unpack: Succeeded
NOTE: Running task 2166 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_unpack)
NOTE: Running task 2167 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_install)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_configure: Started
NOTE: recipe libtheora-1.2.0-r0: task do_unpack: Started
NOTE: recipe kmod-34.3-r0: task do_install: Started
NOTE: recipe libtheora-1.2.0-r0: task do_unpack: Succeeded
NOTE: Running task 2168 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_patch)
NOTE: recipe libxv-1.0.13-r0: task do_patch: Started
NOTE: recipe libpciaccess-0.19-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_populate_sysroot unihash changed to d43d3bd3d97b70c50f1ff4090291977f89417797914c760c7d1478610d176342
NOTE: recipe xrandr-1_1.5.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_patch: Succeeded
NOTE: recipe mesa-2_26.3.1-r0: task do_unpack: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2169 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_patch)
NOTE: Running task 2170 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2171 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_configure)
NOTE: Running task 2172 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_configure)
NOTE: Running task 2173 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_patch)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_install: Succeeded
NOTE: recipe libdrm-2.4.134-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_configure: Started
NOTE: recipe libtheora-1.2.0-r0: task do_patch: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_configure: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_patch: Started
NOTE: Running task 2174 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_populate_sysroot)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_configure: Succeeded
NOTE: Running task 2175 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_compile)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_populate_sysroot: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_compile: Started
NOTE: recipe libtheora-1.2.0-r0: task do_patch: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_compile: Succeeded
NOTE: Running task 2177 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_fetch)
NOTE: Running task 2178 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_install)
NOTE: recipe kmod-34.3-r0: task do_install: Succeeded
NOTE: Running task 2179 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_populate_sysroot)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_fetch: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_install: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_fetch: Succeeded
NOTE: Running task 2181 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_unpack)
NOTE: recipe kmod-34.3-r0: task do_populate_sysroot: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_patch: Succeeded
NOTE: Running task 2194 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_deploy_source_date_epoch)
NOTE: recipe libsndfile1-1.2.2-r0: task do_unpack: Started
NOTE: recipe libdrm-2.4.134-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2195 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_configure)
NOTE: recipe libvorbis-1.3.7-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_populate_sysroot: Succeeded
NOTE: recipe libsndfile1-1.2.2-r0: task do_unpack: Succeeded
NOTE: Running task 2196 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_patch)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_populate_sysroot unihash changed to 76567b1a32e565bf9a7e3d2254e20fd76b41f950c8a48aa3f94bd4b1b93b7fe5
NOTE: recipe libdrm-2.4.134-r0: task do_configure: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_patch: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_install: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_deploy_source_date_epoch unihash changed to 99d084da23511c66adfbddb0fb686c18e4f6c9a8bd76cc7bf8bb1808b287e2ab
NOTE: recipe readline-8.3-r0: task do_configure: Succeeded
NOTE: recipe kmod-34.3-r0: task do_populate_sysroot: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2197 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_compile)
NOTE: Running task 2198 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_populate_sysroot)
NOTE: Running task 2199 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2210 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_fetch)
NOTE: Running task 2211 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_fetch)
NOTE: recipe readline-8.3-r0: task do_compile: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_populate_sysroot: Started
NOTE: recipe orc-0.4.44-r0: task do_fetch: Started
NOTE: recipe eudev-3.3.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe pango-1.58.2-r0: task do_fetch: Started
NOTE: recipe orc-0.4.44-r0: task do_fetch: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_fetch: Succeeded
NOTE: Running task 2212 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_fetch)
NOTE: Running task 2214 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_unpack)
NOTE: recipe libglu-2_9.0.3-r0: task do_fetch: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_unpack: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_fetch: Succeeded
NOTE: Running task 2237 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_fetch)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_unpack: Succeeded
NOTE: Running task 2238 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_patch)
NOTE: recipe sbc-2.2-r0: task do_fetch: Started
NOTE: recipe sbc-2.2-r0: task do_fetch: Succeeded
NOTE: Running task 2239 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_fetch)
NOTE: recipe eudev-3.3.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_patch: Started
NOTE: Running task 2240 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_configure)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_fetch: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_fetch: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2241 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_fetch)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_populate_sysroot unihash changed to 91f2bbbde0e24876b89d2d2ccccd649f2e58d651f7fe6f1bc4bf3db06fa7b573
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_patch: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_configure: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_patch: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_fetch: Started
NOTE: recipe ffmpeg-9.1-r0: task do_fetch: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2253 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_deploy_source_date_epoch)
NOTE: Running task 2254 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 2259 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_rust_gen_targets)
NOTE: Running task 2260 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_write_config)
NOTE: recipe flac-1.5.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_rust_gen_targets: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_write_config: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_rust_gen_targets: Succeeded
NOTE: Running task 2261 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_unpack)
NOTE: recipe mesa-2_26.3.1-r0: task do_write_config: Succeeded
NOTE: Running task 2262 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_unpack)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_configure: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_configure: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_unpack: Started
NOTE: Running task 2263 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_compile)
NOTE: Running task 2264 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_compile)
NOTE: recipe orc-0.4.44-r0: task do_unpack: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2265 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_unpack)
NOTE: recipe pango-1.58.2-r0: task do_unpack: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_deploy_source_date_epoch unihash changed to 9bd2ac0a56ae343c79b27974b84a5092b1b65378af2f8b4de023aa91d20e2c7a
NOTE: recipe mesa-2_26.3.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_compile: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_compile: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_unpack: Started
NOTE: Setscene tasks completed
NOTE: recipe libglu-2_9.0.3-r0: task do_unpack: Succeeded
NOTE: Running task 2267 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_patch)
NOTE: Running task 2270 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_deploy_source_date_epoch)
NOTE: Running task 2271 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_patch)
NOTE: recipe pango-1.58.2-r0: task do_unpack: Succeeded
NOTE: Running task 2272 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_patch)
NOTE: recipe libxv-1.0.13-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe orc-0.4.44-r0: task do_patch: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_patch: Started
NOTE: recipe pango-1.58.2-r0: task do_patch: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_compile: Succeeded
NOTE: Running task 2273 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_install)
NOTE: recipe orc-0.4.44-r0: task do_patch: Succeeded
NOTE: recipe libglu-2_9.0.3-r0: task do_patch: Succeeded
NOTE: Running task 2274 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 2275 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_fetch)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_install: Started
NOTE: recipe libtheora-1.2.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe pango-1.58.2-r0: task do_patch: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2277 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_prepare_recipe_sysroot)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_deploy_source_date_epoch unihash changed to 54163e49fc48dcbcfaaf677bc92b8f000407c03700d3b8ca45725b4051f8a219
NOTE: recipe pipewire-1.6.12-r0: task do_fetch: Started
NOTE: recipe libxv-1.0.13-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libtheora-1.2.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2282 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_deploy_source_date_epoch)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_deploy_source_date_epoch unihash changed to a9b754836c9fa8e40209e24f4cdf8b702f20ac8adf12443b6ccfb893ba4969ea
NOTE: recipe pipewire-1.6.12-r0: task do_fetch: Succeeded
NOTE: recipe libsndfile1-1.2.2-r0: task do_deploy_source_date_epoch: Started
NOTE: Setscene tasks completed
NOTE: Running task 2288 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_unpack)
NOTE: Running task 2289 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_unpack)
NOTE: recipe readline-8.3-r0: task do_compile: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2290 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_install)
NOTE: recipe sbc-2.2-r0: task do_unpack: Started
NOTE: Setscene tasks completed
NOTE: Running task 2291 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_configure)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_unpack: Started
NOTE: recipe sbc-2.2-r0: task do_unpack: Succeeded
NOTE: Running task 2292 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_unpack)
NOTE: recipe libsndfile1-1.2.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_deploy_source_date_epoch unihash changed to 360c50a26babff5a6bda9d74b27030294a27601fe782443d9d166a4f3004c82f
NOTE: recipe libxv-1.0.13-r0: task do_configure: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_compile: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_unpack: Started
NOTE: recipe readline-8.3-r0: task do_install: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_install: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2293 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_install)
NOTE: recipe libxml2-2.15.4-r0: task do_configure: Succeeded
NOTE: Running task 2294 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_populate_sysroot)
NOTE: Running task 2295 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_configure_ptest_base)
NOTE: Running task 2298 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_patch)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_unpack: Succeeded
NOTE: Running task 2299 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_patch)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_populate_sysroot: Started
NOTE: recipe sbc-2.2-r0: task do_patch: Started
NOTE: recipe libxml2-2.15.4-r0: task do_configure_ptest_base: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_install: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_patch: Started
NOTE: recipe libdrm-2.4.134-r0: task do_configure: Succeeded
NOTE: recipe libxml2-2.15.4-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2300 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_compile)
NOTE: Running task 2301 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_compile)
NOTE: recipe sbc-2.2-r0: task do_patch: Succeeded
NOTE: Running task 2304 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb:do_recipe_qa)
NOTE: recipe libdrm-2.4.134-r0: task do_compile: Started
NOTE: recipe libxml2-2.15.4-r0: task do_compile: Started
NOTE: recipe wireplumber-0.5.20-r0: task do_recipe_qa: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_patch: Succeeded
NOTE: Running task 2308 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_unpack)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_populate_sysroot unihash changed to 27d2d4f89cddc432ef1bdc97396910e517bec15d75563fda0bfcadc620ac4eed
NOTE: recipe wireplumber-0.5.20-r0: task do_recipe_qa: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_unpack: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_compile: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2309 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_install)
NOTE: Running task 2310 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb:do_fetch)
NOTE: Running task 2337 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_package)
NOTE: recipe readline-8.3-r0: task do_install: Succeeded
NOTE: Running task 2339 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe wireplumber-0.5.20-r0: task do_fetch: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_install: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_package: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_install: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2340 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_populate_sysroot)
NOTE: recipe venus-protocol-1.1.3-r0: task do_populate_sysroot: Started
NOTE: recipe lua-5.5.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2341 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_configure)
NOTE: recipe wireplumber-0.5.20-r0: task do_fetch: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_unpack: Succeeded
NOTE: recipe libogg-1.3.6-r0: task do_configure: Succeeded
NOTE: Running task 2348 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb:do_unpack)
NOTE: Running task 2349 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_patch)
NOTE: Running task 2350 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_compile)
NOTE: recipe lua-5.5.1-r0: task do_configure: Started
NOTE: recipe ffmpeg-9.1-r0: task do_patch: Started
NOTE: recipe wireplumber-0.5.20-r0: task do_unpack: Started
NOTE: recipe libogg-1.3.6-r0: task do_compile: Started
NOTE: recipe lua-5.5.1-r0: task do_configure: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_configure: Succeeded
NOTE: Running task 2351 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_configure_ptest_base)
NOTE: Running task 2352 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_compile)
NOTE: recipe ffmpeg-9.1-r0: task do_patch: Succeeded
NOTE: Running task 2353 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_package)
NOTE: recipe lua-5.5.1-r0: task do_configure_ptest_base: Started
NOTE: recipe libdaemon-0.14-r0: task do_compile: Started
NOTE: recipe pipewire-1.6.12-r0: task do_unpack: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_configure_ptest_base: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2354 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_patch)
NOTE: Running task 2355 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_compile)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_package: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_install: Succeeded
NOTE: recipe venus-protocol-1.1.3-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2360 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_deploy_source_date_epoch)
NOTE: Running task 2361 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_populate_sysroot)
NOTE: recipe pipewire-1.6.12-r0: task do_patch: Started
NOTE: recipe lua-5.5.1-r0: task do_compile: Started
NOTE: recipe orc-0.4.44-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_populate_sysroot: Started
NOTE: recipe pipewire-1.6.12-r0: task do_patch: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2362 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_deploy_source_date_epoch)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_deploy_source_date_epoch unihash changed to 4993794c500bf66b7f92af92f89846eb961c8b26e9715c7fef92649b34a953e6
NOTE: recipe wireplumber-0.5.20-r0: task do_unpack: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_deploy_source_date_epoch: Started
NOTE: Running task 2363 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb:do_patch)
NOTE: Running task 2364 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_deploy_source_date_epoch)
NOTE: recipe xrandr-1_1.5.4-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_populate_sysroot unihash changed to d7f180e04dd089b45d19d751ec41af838a38b56a2e2740a984ed44ec2c9fcf93
NOTE: recipe libglu-2_9.0.3-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe wireplumber-0.5.20-r0: task do_patch: Started
NOTE: recipe pango-1.58.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_deploy_source_date_epoch unihash changed to 8f5cba876609aaedf9892467efa8db020bfaa1e42f544ea4cd8806862e1eb185
NOTE: recipe wireplumber-0.5.20-r0: task do_patch: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_configure: Succeeded
NOTE: recipe libglu-2_9.0.3-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2365 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_compile)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_deploy_source_date_epoch unihash changed to ebdc2e45114cbad322f5ac2197357d4a196c5ee26c67a41794b31a653c87fd85
NOTE: recipe libdrm-2.4.134-r0: task do_compile: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_compile: Started
NOTE: Running task 2366 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_install)
NOTE: Running task 2368 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 2369 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: Running task 2372 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_write_config)
NOTE: Running task 2373 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_prepare_recipe_sysroot)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe orc-0.4.44-r0: task do_write_config: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe orc-0.4.44-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libdrm-2.4.134-r0: task do_install: Started
NOTE: recipe libogg-1.3.6-r0: task do_compile: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_package: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_write_config: Succeeded
NOTE: Running task 2374 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_install)
NOTE: Running task 2375 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_write_config)
NOTE: recipe libdaemon-0.14-r0: task do_compile: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_package unihash changed to 5595877bcc0cfc581e3a73f652fedf6bdbcc6c1d9cd159e112aa5053b4aa94e3
NOTE: recipe pango-1.58.2-r0: task do_write_config: Started
NOTE: recipe libogg-1.3.6-r0: task do_install: Started
NOTE: Running task 2376 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_install)
NOTE: Running task 2377 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_packagedata)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_write_config: Succeeded
NOTE: Running task 2378 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_prepare_recipe_sysroot)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_deploy_source_date_epoch unihash changed to e0d7b8dcd855d5a4530a800c21399628898067d730212e118dfb6d741ed5338b
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_packagedata: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_configure: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libdaemon-0.14-r0: task do_install: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_package: Succeeded
NOTE: Running task 2379 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_compile)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_package unihash changed to 669e2299eddf4c4a8267925257ea38c0e825d535f5a49a21634c81222b167d7d
NOTE: recipe orc-0.4.44-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_compile: Started
NOTE: Running task 2380 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_packagedata)
NOTE: Running task 2381 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_write_config)
NOTE: Running task 2384 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_generate_toolchain_file)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_packagedata unihash changed to c542d1f6ce2cbc2055b3251f24520d4c65e67a4ef6066f387761b6cfbac88305
NOTE: recipe libxrandr-1_1.5.5-r0: task do_packagedata: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_write_config: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_generate_toolchain_file: Started
NOTE: Setscene tasks completed
NOTE: Running task 2385 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe libogg-1.3.6-r0: task do_install: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_install: Succeeded
NOTE: recipe libglu-2_9.0.3-r0: task do_write_config: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_generate_toolchain_file: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2386 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_configure)
NOTE: Running task 2387 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_populate_sysroot)
NOTE: Running task 2388 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_populate_sysroot)
NOTE: Running task 2389 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_package)
NOTE: recipe lua-5.5.1-r0: task do_compile: Succeeded
NOTE: recipe libdrm-2.4.134-r0: task do_install: Succeeded
NOTE: Running task 2390 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_compile_ptest_base)
NOTE: Running task 2391 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_populate_sysroot)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libogg-1.3.6-r0: task do_populate_sysroot: Started
NOTE: recipe orc-0.4.44-r0: task do_configure: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_compile: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_populate_sysroot: Started
NOTE: recipe vala-0.56.19-r0: task do_configure: Succeeded
NOTE: Running task 2392 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_install)
NOTE: Running task 2393 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_compile)
NOTE: recipe libogg-1.3.6-r0: task do_package: Started
NOTE: recipe lua-5.5.1-r0: task do_compile_ptest_base: Started
NOTE: recipe libdrm-2.4.134-r0: task do_populate_sysroot: Started
NOTE: recipe lua-5.5.1-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2394 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_install)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_packagedata unihash changed to 93223c7d6789935c8f39bd8b4734f761ee0edf5a81e0a4413172332f6a34e250
NOTE: recipe vala-0.56.19-r0: task do_compile: Started
NOTE: recipe pango-1.58.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_install: Started
NOTE: recipe lua-5.5.1-r0: task do_install: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2395 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_configure)
NOTE: Running task 2397 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_configure)
NOTE: Running task 2404 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_package)
NOTE: recipe libdaemon-0.14-r0: task do_populate_sysroot: Succeeded
NOTE: recipe libogg-1.3.6-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_populate_sysroot unihash changed to a09ff9554dfea07fa94df8c0dd760e778424c543c6ce9cd229858af96c4487a9
NOTE: recipe pango-1.58.2-r0: task do_configure: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_configure: Started
NOTE: recipe libdrm-2.4.134-r0: task do_populate_sysroot: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_install: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_package: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_install: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_populate_sysroot unihash changed to 21ca3592ac731297367338b29c290a36235ad77919db6878f513ef46cb3d25d8
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_populate_sysroot unihash changed to 28bcb88a79273bc42fe3bfb866de02a2251145e2d3460e7a576e180efd72703f
NOTE: Setscene tasks completed
NOTE: Running task 2405 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2406 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_populate_sysroot)
NOTE: Running task 2407 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2408 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2409 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe libxshmfence-1.3.3-r0: task do_populate_sysroot: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe flac-1.5.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libtheora-1.2.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libtheora-1.2.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2410 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_configure)
NOTE: recipe libvorbis-1.3.7-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2411 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_configure)
NOTE: Running task 2412 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_configure)
NOTE: recipe libtheora-1.2.0-r0: task do_configure: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_configure: Started
NOTE: recipe flac-1.5.0-r0: task do_configure: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_populate_sysroot unihash changed to b82c85585ca5207368f4a8404cb472144a9cccc8781e41cd42fa46d2fe9d1524
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2413 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: Running task 2424 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_deploy_source_date_epoch)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe sbc-2.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe sbc-2.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_deploy_source_date_epoch unihash changed to 94a6c2517bccdd98968822043efa731f895ccdf0bd7a979893596d9838d57077
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: Running task 2425 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_deploy_source_date_epoch)
NOTE: Running task 2426 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_deploy_source_date_epoch)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_package unihash changed to 21a72fdadb6908ca9d63715205ae0d1a01cc5a9ff8851679820f14e1f479d41a
NOTE: recipe ffmpeg-9.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2427 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_configure)
NOTE: Running task 2429 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_write_config)
NOTE: recipe orc-0.4.44-r0: task do_configure: Succeeded
NOTE: Running task 2430 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_compile)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_write_config: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_configure: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_deploy_source_date_epoch unihash changed to 1656f7ae9edef4a66279a584cff2c59d69be7d1e757aa19536fe1f6358e3adbb
NOTE: recipe ffmpeg-9.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_write_config: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_compile: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_deploy_source_date_epoch unihash changed to 81946251480eb2b825c3bb8008d720465bfc4ad11d08a858cc51d0c5935fb7d4
NOTE: Running task 2432 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_packagedata)
NOTE: Running task 2439 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_deploy_source_date_epoch)
NOTE: Running task 2441 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_write_config)
NOTE: recipe libogg-1.3.6-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_package unihash changed to 87b52f207def241de367db341631e207293fb2dad4cece978080b5a8361d61a6
NOTE: recipe libxfixes-1_6.0.2-r0: task do_packagedata: Started
NOTE: recipe pipewire-1.6.12-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe pipewire-1.6.12-r0: task do_write_config: Started
NOTE: recipe pipewire-1.6.12-r0: task do_write_config: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2442 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_packagedata)
NOTE: Running task 2443 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_compile)
NOTE: Running task 2447 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_package)
NOTE: recipe libogg-1.3.6-r0: task do_packagedata: Started
NOTE: recipe pipewire-1.6.12-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_compile: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_deploy_source_date_epoch unihash changed to 06ea2102b57e27ae35b6cfcdb882e8cff5fe9dad670123bd72112cc193626fe5
NOTE: recipe libxfixes-1_6.0.2-r0: task do_packagedata: Succeeded
NOTE: recipe libpciaccess-0.19-r0: task do_package: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_packagedata unihash changed to 4bba54892c8eaa53bd20f019643d688bfd6dfd0abecd43252b3957f36a5c3932
NOTE: Running task 2452 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_install_ptest_base)
NOTE: Running task 2461 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb:do_deploy_source_date_epoch)
NOTE: recipe libogg-1.3.6-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_packagedata unihash changed to 7ca7571be3d4def69d9a2efdf6ae29bfe97bc1092a2ee3b6a09c1424d2e56fe3
NOTE: recipe wireplumber-0.5.20-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe lua-5.5.1-r0: task do_install_ptest_base: Started
NOTE: Setscene tasks completed
NOTE: Running task 2475 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb:do_write_config)
NOTE: recipe lua-5.5.1-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2477 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_create_recipe_spdx)
NOTE: recipe wireplumber-0.5.20-r0: task do_write_config: Started
NOTE: recipe wireplumber-0.5.20-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2479 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_create_recipe_spdx)
NOTE: recipe libogg-1.3.6-r0: task do_create_recipe_spdx: Started
NOTE: recipe wireplumber-0.5.20-r0: task do_write_config: Succeeded
NOTE: Running task 2490 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_package)
NOTE: recipe libxml2-2.15.4-r0: task do_create_recipe_spdx: Started
NOTE: recipe readline-8.3-r0: task do_package: Started
NOTE: recipe libogg-1.3.6-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2494 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_package)
NOTE: recipe libxml2-2.15.4-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2495 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_package)
NOTE: recipe venus-protocol-1.1.3-r0: task do_package: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_package: Started
NOTE: recipe libpciaccess-0.19-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_package unihash changed to 39e5ce791bd5febd064c487644885b53e38fa819b2689e9d981be6b07c2c5de2
NOTE: Setscene tasks completed
NOTE: Running task 2496 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_packagedata)
NOTE: recipe libpciaccess-0.19-r0: task do_packagedata: Started
NOTE: recipe libxml2-2.15.4-r0: task do_compile: Succeeded
NOTE: Running task 2497 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_compile_ptest_base)
NOTE: recipe libxml2-2.15.4-r0: task do_compile_ptest_base: Started
NOTE: recipe libxml2-2.15.4-r0: task do_compile_ptest_base: Succeeded
NOTE: recipe libpciaccess-0.19-r0: task do_packagedata: Succeeded
NOTE: Running task 2498 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_install)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_packagedata unihash changed to 23ccef0866ef1d091b31dbe629363a52900dcd8f305e66909aed946793cf9ffa
NOTE: recipe libxml2-2.15.4-r0: task do_install: Started
NOTE: Setscene tasks completed
NOTE: Running task 2499 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_package)
NOTE: recipe libdrm-2.4.134-r0: task do_package: Started
NOTE: recipe orc-0.4.44-r0: task do_compile: Succeeded
NOTE: Running task 2500 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_install)
NOTE: recipe pango-1.58.2-r0: task do_configure: Succeeded
NOTE: Running task 2501 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_compile)
NOTE: recipe venus-protocol-1.1.3-r0: task do_package: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_install: Started
NOTE: Running task 2502 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_package)
NOTE: recipe pango-1.58.2-r0: task do_compile: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_package: Started
NOTE: recipe libxml2-2.15.4-r0: task do_install: Succeeded
NOTE: Running task 2503 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_install_ptest_base)
NOTE: recipe libxml2-2.15.4-r0: task do_install_ptest_base: Started
NOTE: recipe libxv-1.0.13-r0: task do_configure: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_install: Succeeded
NOTE: Running task 2504 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_compile)
NOTE: Running task 2505 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_populate_sysroot)
NOTE: recipe libxv-1.0.13-r0: task do_compile: Started
NOTE: recipe orc-0.4.44-r0: task do_populate_sysroot: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_package unihash changed to 79835b185846a98e660efc0fa23307906ac553b52260e0b73b5c544a451bd4ab
NOTE: recipe readline-8.3-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_package unihash changed to 3d903e20014d0f18248402d9ecf8bb7366140b9144ecfe829e979fd345c42f3a
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_create_spdx became valid
NOTE: Running setscene task 1242 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_create_spdx_setscene)
NOTE: Running task 2506 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_package)
NOTE: recipe readline-8.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_package: Started
NOTE: recipe orc-0.4.44-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_populate_sysroot unihash changed to df41e026c4764f57b43c16de05fd1452893f171a3b0b6f4b6597638963a11d92
NOTE: recipe readline-8.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1254 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_packagedata_setscene)
NOTE: Running task 2507 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_package)
NOTE: recipe xrandr-1_1.5.4-r0: task do_package: Succeeded
NOTE: recipe readline-8.3-r0: task do_packagedata_setscene: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_package unihash changed to 7f621c3b7f92a4de186244a5ce854141675e5de5cb312d49e725e8eee5effd92
NOTE: recipe libxv-1.0.13-r0: task do_compile: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_package: Started
NOTE: Running task 2508 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_install)
NOTE: recipe readline-8.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2513 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_packagedata)
NOTE: Running task 2514 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_packagedata)
NOTE: recipe venus-protocol-1.1.3-r0: task do_packagedata: Started
NOTE: recipe libxv-1.0.13-r0: task do_install: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_packagedata: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_packagedata: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_packagedata unihash changed to 684fa056d82a68b1036c9a6544755f1ae6a20ad62cbb1410183703bd2558c5cb
NOTE: Running task 2515 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_packagedata)
NOTE: Running task 2516 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_package)
NOTE: recipe libxv-1.0.13-r0: task do_install: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_packagedata: Started
NOTE: Running task 2517 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_populate_sysroot)
NOTE: recipe kmod-34.3-r0: task do_package: Started
NOTE: recipe libxv-1.0.13-r0: task do_populate_sysroot: Started
NOTE: recipe eudev-3.3.0-r0: task do_configure: Succeeded
NOTE: Running task 2518 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_compile)
NOTE: recipe eudev-3.3.0-r0: task do_compile: Started
NOTE: recipe libdrm-2.4.134-r0: task do_package: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_packagedata unihash changed to ed75f22ecb7baa7a4795bde9da4f146a89d8e33725b45bc2ca4f96fd368eae74
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_package unihash changed to ea336c853850ee62e4e9b20fb750f5c0705019233cfe3923752ab5d29523b0f5
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_package unihash changed to 7868ff63443b7f57a61c40e4410f6d19282817207402b794c789ee131dab2bad
NOTE: Running task 2519 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_packagedata)
NOTE: recipe libxv-1.0.13-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2520 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_packagedata)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_package: Succeeded
NOTE: Running task 2523 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_package)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_populate_sysroot unihash changed to d0c998800b27dfefbbeb0c3b08d98eaed7768d978f6cf48cee41c43f1089e422
NOTE: recipe libdrm-2.4.134-r0: task do_packagedata: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_packagedata: Started
NOTE: recipe libxv-1.0.13-r0: task do_package: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_package unihash changed to 40da3153ccc72cb40be46afe764cdaa5fad8475cda3b84d2205dafbd78917cab
NOTE: Setscene tasks completed
NOTE: Running task 2524 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_packagedata)
NOTE: Running task 2526 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_create_recipe_spdx)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_packagedata: Started
NOTE: recipe wayland-1.26.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_packagedata unihash changed to 21fadad3081b78e6c9b083fc4503d87d77fb4251eb683193251f9d14bc37a8bd
NOTE: recipe libdrm-2.4.134-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_packagedata unihash changed to bbec7f0f470cbc1b2dba4ba0bd545a1711b25a499ea8828ac8b1a7010067d67b
NOTE: recipe wayland-1.26.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_compile: Succeeded
NOTE: Running task 2527 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_install)
NOTE: Running task 2528 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_create_recipe_spdx)
NOTE: Running task 2532 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_create_recipe_spdx)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_packagedata: Succeeded
NOTE: Running task 2543 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_create_recipe_spdx)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_packagedata unihash changed to fff67d69e5fec85ca32dc82cef3df278e78f7df3429678e6831f1c619c7830c4
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_recipe_spdx: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_install: Started
NOTE: Setscene tasks completed
NOTE: Running task 2562 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_create_recipe_spdx)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2563 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_create_recipe_spdx)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2569 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_package)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2571 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_package)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_install: Succeeded
NOTE: Running task 2572 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_populate_sysroot)
NOTE: recipe libpciaccess-0.19-r0: task do_create_recipe_spdx: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_package: Started
NOTE: Running task 2573 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_package)
NOTE: recipe libtheora-1.2.0-r0: task do_configure: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_populate_sysroot: Started
NOTE: recipe libdaemon-0.14-r0: task do_package: Started
NOTE: Setscene tasks completed
NOTE: Running task 2574 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_compile)
NOTE: recipe libvorbis-1.3.7-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2575 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_compile)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_package: Started
NOTE: recipe libtheora-1.2.0-r0: task do_compile: Started
NOTE: recipe kmod-34.3-r0: task do_package: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_compile: Started
NOTE: Running task 2576 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_packagedata)
NOTE: recipe libpciaccess-0.19-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2583 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_create_recipe_spdx)
NOTE: recipe kmod-34.3-r0: task do_packagedata: Started
NOTE: recipe libdrm-2.4.134-r0: task do_create_recipe_spdx: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_populate_sysroot unihash changed to 0529fae2b27f19d4901afbb265c153e2c4ad07dd22f8813b459d7b13d2ca01f5
NOTE: recipe libdrm-2.4.134-r0: task do_create_recipe_spdx: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2587 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_create_recipe_spdx)
NOTE: Running task 2594 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_create_recipe_spdx)
NOTE: recipe kmod-34.3-r0: task do_packagedata: Succeeded
NOTE: Running task 2597 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_create_spdx)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_create_recipe_spdx: Started
NOTE: recipe libogg-1.3.6-r0: task do_create_spdx: Started
NOTE: recipe libxml2-2.15.4-r0: task do_install_ptest_base: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_compile: Succeeded
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2598 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_populate_sysroot)
NOTE: Running task 2599 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_install)
NOTE: Running task 2600 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_package)
NOTE: recipe libvorbis-1.3.7-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2606 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_create_recipe_spdx)
NOTE: recipe libxml2-2.15.4-r0: task do_populate_sysroot: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_create_recipe_spdx: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_install: Started
NOTE: recipe libxml2-2.15.4-r0: task do_package: Started
NOTE: recipe libogg-1.3.6-r0: task do_create_spdx: Succeeded
NOTE: Running task 2609 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_create_recipe_spdx)
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_recipe_spdx: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2610 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_create_recipe_spdx)
NOTE: recipe libxv-1.0.13-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_package unihash changed to 7a2fd125609cc55a9db586ea27554056e87b8021379911ebcb6d40ebedff56d8
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_recipe_spdx: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_recipe_spdx: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2611 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_packagedata)
NOTE: Running task 2612 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_create_recipe_spdx)
NOTE: recipe libxv-1.0.13-r0: task do_packagedata: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_compile: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_recipe_spdx: Started
NOTE: Running task 2613 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_install)
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2614 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_create_recipe_spdx)
NOTE: recipe libxml2-2.15.4-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_populate_sysroot unihash changed to 45e8806c8ba2283d0bd57605f9810edc180896a153f1e869266bc611bfa5faf2
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_recipe_spdx: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_packagedata: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_install: Started
NOTE: recipe orc-0.4.44-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_package unihash changed to c15076821074f763b751ab6a8fc54261bea917c9d90f753bbd937154c14aba02
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_packagedata unihash changed to 9bf8a30f4c0ade1ade4bff8fc3b2cdd5dc5e02074c4341f336da3f1c0233b432
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2615 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2616 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2617 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_packagedata)
NOTE: Running task 2625 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_create_recipe_spdx)
NOTE: Running task 2626 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_create_recipe_spdx)
NOTE: recipe wayland-1.26.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe orc-0.4.44-r0: task do_packagedata: Started
NOTE: recipe libdaemon-0.14-r0: task do_package: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_create_recipe_spdx: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_package unihash changed to 7c8d9a6176de30aaddab94944ea439b9e021dad65282f83974048c123b9d7e63
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_create_recipe_spdx: Started
NOTE: Running task 2627 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_packagedata)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_package: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_install: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_package unihash changed to f82dad359afdfe89761548f7b30eee498d53f59f6b7e6151b74f1c90973bdbb9
NOTE: recipe libtheora-1.2.0-r0: task do_compile: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_packagedata: Started
NOTE: recipe flac-1.5.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2628 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_populate_sysroot)
NOTE: recipe orc-0.4.44-r0: task do_packagedata: Succeeded
NOTE: Running task 2629 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_install)
NOTE: recipe mesa-2_26.3.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2630 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_package)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_packagedata unihash changed to 6a37c855a778d26498f426319313dfcf4c989172a1c25f61eb871ab33e82451f
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_populate_sysroot: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_install: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_package: Started
NOTE: recipe libtheora-1.2.0-r0: task do_install: Started
NOTE: recipe wayland-1.26.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2631 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_populate_sysroot)
NOTE: Running task 2632 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_configure)
NOTE: Running task 2633 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_package)
NOTE: Running task 2634 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_packagedata)
NOTE: Running task 2635 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_create_recipe_spdx)
NOTE: recipe libdaemon-0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_packagedata unihash changed to 8bc2b59e72b4cf77ef21425701ff5f4564180c201485ad5a5fa6a1352b4a2a8f
NOTE: recipe libvorbis-1.3.7-r0: task do_populate_sysroot: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_package: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_configure: Started
NOTE: Setscene tasks completed
NOTE: Running task 2636 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_package)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_packagedata: Started
NOTE: Running task 2637 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_configure)
NOTE: recipe kmod-34.3-r0: task do_create_recipe_spdx: Started
NOTE: recipe lua-5.5.1-r0: task do_package: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_configure: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_populate_sysroot unihash changed to 477433c96af8a271a3d237f624f5acb0f42a309def5bf3f03e190f795bc64599
NOTE: recipe kmod-34.3-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_packagedata unihash changed to f0d5085a7c4c0a0dfcade2791f0becfe070f240f2bd801261ac9d1a4ce6091d1
NOTE: recipe libvorbis-1.3.7-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_populate_sysroot unihash changed to 03394e597b88f79449bf445348f7d4d7f672e38c4766938c47f3e2ae3f350ab1
NOTE: recipe libtheora-1.2.0-r0: task do_install: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2638 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_populate_sysroot)
NOTE: Running task 2639 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_package)
NOTE: Running task 2641 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_create_recipe_spdx)
NOTE: Running task 2642 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_create_recipe_spdx)
NOTE: Running task 2649 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_create_recipe_spdx)
NOTE: recipe libtheora-1.2.0-r0: task do_populate_sysroot: Started
NOTE: recipe libxv-1.0.13-r0: task do_create_recipe_spdx: Started
NOTE: recipe libtheora-1.2.0-r0: task do_package: Started
NOTE: recipe libtheora-1.2.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe eudev-3.3.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libtheora-1.2.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2650 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_create_recipe_spdx)
NOTE: recipe libxv-1.0.13-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2651 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_create_recipe_spdx)
NOTE: Running task 2656 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_create_spdx)
NOTE: recipe libtheora-1.2.0-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_populate_sysroot unihash changed to e4f3f243cdd0737a3b28a46ff9709d30bb048d6f1d236b54c03097ea3c78bb37
NOTE: recipe libsndfile1-1.2.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_create_recipe_spdx: Started
NOTE: Setscene tasks completed
NOTE: Running task 2657 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_spdx: Started
NOTE: recipe ffmpeg-9.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2661 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2673 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_create_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_spdx: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_spdx: Started
NOTE: Running task 2674 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_create_recipe_spdx)
NOTE: recipe ffmpeg-9.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2675 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_configure)
NOTE: recipe vala-0.56.19-r0: task do_create_recipe_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: Running task 2682 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_recipe_qa)
NOTE: recipe ffmpeg-9.1-r0: task do_configure: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_recipe_qa: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_spdx: Succeeded
NOTE: Running task 2683 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_fetch)
NOTE: recipe vala-0.56.19-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2687 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_create_spdx)
NOTE: recipe make-4.4.1-r0: task do_fetch: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_recipe_qa: Succeeded
NOTE: Running task 2688 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_fetch)
NOTE: recipe flac-1.5.0-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2689 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_compile)
NOTE: recipe make-4.4.1-r0: task do_fetch: Succeeded
NOTE: Running task 2691 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.7.bb:do_create_recipe_spdx)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_spdx: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_fetch: Started
NOTE: recipe flac-1.5.0-r0: task do_compile: Started
NOTE: recipe libical-4.0.7-r0: task do_create_recipe_spdx: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_spdx: Succeeded
NOTE: recipe libical-4.0.7-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2692 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_create_recipe_spdx)
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_fetch: Succeeded
NOTE: Running task 2694 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_create_recipe_spdx)
NOTE: Running task 2695 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_create_recipe_spdx)
NOTE: recipe orc-0.4.44-r0: task do_create_recipe_spdx: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_create_recipe_spdx: Started
NOTE: recipe pango-1.58.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_package: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_configure: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_package unihash changed to bc3ea26ed370ed7929833d0676e4f2e839e702d69b285b7a9f56d6c525baee5b
NOTE: recipe libglu-2_9.0.3-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2696 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_configure_ptest_base)
NOTE: Running task 2697 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_packagedata)
NOTE: Running task 2699 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_create_recipe_spdx)
NOTE: Running task 2700 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_create_recipe_spdx)
NOTE: Running task 2715 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_create_spdx)
NOTE: recipe lua-5.5.1-r0: task do_package: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_create_recipe_spdx: Started
NOTE: recipe wayland-1.26.0-r0: task do_configure_ptest_base: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_recipe_spdx: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_package unihash changed to 7e5f9c519bdb7bff4a5f6a050b5bd03e2b7b6cd7e29b50dc648987f4418156ab
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_create_spdx became valid
NOTE: recipe libvorbis-1.3.7-r0: task do_packagedata: Started
NOTE: recipe libpciaccess-0.19-r0: task do_create_spdx: Started
NOTE: recipe wayland-1.26.0-r0: task do_configure_ptest_base: Succeeded
NOTE: Running setscene task 1252 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_create_spdx_setscene)
NOTE: Running task 2716 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_compile)
NOTE: recipe libtheora-1.2.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_package unihash changed to e80108153c0875f149588f231436fbad89e6844f0b76e4bb8e6b0d6c5c6e3fd5
NOTE: recipe lua-5.5.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_compile: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_package unihash changed to 6439d412791bf872e4ba6c925562cbd014435601705ecef7d1c75517736eb999
NOTE: recipe libdaemon-0.14-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_packagedata: Succeeded
NOTE: recipe libpciaccess-0.19-r0: task do_create_spdx: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_packagedata unihash changed to af1a3ef9f5c647877fd5313d2f7184cc173d1db535981a909ea2df1fcaba6692
NOTE: Running setscene task 1242 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_packagedata_setscene)
NOTE: Running task 2717 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_packagedata)
NOTE: Running task 2718 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_packagedata)
NOTE: Running task 2719 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_create_spdx)
NOTE: Running task 2721 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_create_spdx)
NOTE: recipe lua-5.5.1-r0: task do_packagedata_setscene: Started
NOTE: Running task 2723 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_unpack)
NOTE: Running task 2724 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_unpack)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_packagedata: Started
NOTE: recipe libtheora-1.2.0-r0: task do_packagedata: Started
NOTE: recipe libdrm-2.4.134-r0: task do_create_spdx: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_create_spdx: Started
NOTE: recipe lua-5.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe make-4.4.1-r0: task do_unpack: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_unpack: Started
NOTE: Setscene tasks completed
NOTE: Running task 2728 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_create_recipe_spdx)
NOTE: recipe make-4.4.1-r0: task do_unpack: Succeeded
NOTE: Running task 2729 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_patch)
NOTE: recipe bluez5-5.88-r0: task do_create_recipe_spdx: Started
NOTE: recipe make-4.4.1-r0: task do_patch: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_packagedata unihash changed to 7643f039da066c17007ac0926bd34a10b295ca2d65be2731a0bbfcbf5ab26ce7
NOTE: recipe libtheora-1.2.0-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_packagedata unihash changed to 0c025917539ceb69e7149e63d9487afb8a46f71d1012981e0ec4134bc0b46fcc
NOTE: recipe libvorbis-1.3.7-r0: task do_create_spdx: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe make-4.4.1-r0: task do_patch: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_compile: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2730 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_create_spdx)
NOTE: recipe libdrm-2.4.134-r0: task do_create_spdx: Succeeded
NOTE: Running task 2731 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_compile_ptest_base)
NOTE: Running task 2732 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_create_recipe_spdx)
NOTE: Running task 2733 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_create_recipe_spdx)
NOTE: Running task 2734 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_create_recipe_spdx)
NOTE: Running task 2735 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_create_recipe_spdx)
NOTE: Running task 2746 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_create_spdx)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_spdx: Started
NOTE: recipe sbc-2.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe wayland-1.26.0-r0: task do_compile_ptest_base: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_create_recipe_spdx: Started
NOTE: recipe ffmpeg-9.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_create_recipe_spdx: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_unpack: Succeeded
NOTE: recipe venus-protocol-1.1.3-r0: task do_create_spdx: Started
NOTE: Running task 2747 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_patch)
NOTE: recipe wayland-1.26.0-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2748 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_install)
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_patch: Started
NOTE: recipe wayland-1.26.0-r0: task do_install: Started
NOTE: recipe sbc-2.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_patch: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2751 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_create_spdx)
NOTE: recipe avahi-0.9~rc5-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2752 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_create_spdx)
NOTE: Running task 2753 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_create_spdx)
NOTE: recipe venus-protocol-1.1.3-r0: task do_create_spdx: Succeeded
NOTE: Running task 2754 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_create_spdx)
NOTE: Running task 2755 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_create_spdx)
NOTE: Running task 2756 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_create_spdx)
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_spdx: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_spdx: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_spdx: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_spdx: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_spdx: Started
NOTE: Running task 2757 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_create_spdx)
NOTE: recipe libxv-1.0.13-r0: task do_create_spdx: Started
NOTE: recipe libtheora-1.2.0-r0: task do_create_spdx: Started
NOTE: recipe kmod-34.3-r0: task do_create_spdx: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_spdx: Succeeded
NOTE: Running task 2770 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_create_recipe_spdx)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_spdx: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_create_spdx: Succeeded
NOTE: Running task 2774 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_deploy_source_date_epoch)
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_spdx: Succeeded
NOTE: Running task 2775 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2776 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_deploy_source_date_epoch)
NOTE: recipe libtheora-1.2.0-r0: task do_create_spdx: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_spdx: Succeeded
NOTE: Running task 2777 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe wayland-1.26.0-r0: task do_install: Succeeded
NOTE: Running task 2785 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_create_spdx)
NOTE: recipe pipewire-1.6.12-r0: task do_create_recipe_spdx: Started
NOTE: recipe make-4.4.1-r0: task do_deploy_source_date_epoch: Started
NOTE: Running task 2786 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_install_ptest_base)
NOTE: recipe make-4.4.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe orc-0.4.44-r0: task do_create_spdx: Started
NOTE: recipe kmod-34.3-r0: task do_create_spdx: Succeeded
NOTE: Running task 2789 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_create_spdx)
NOTE: recipe wayland-1.26.0-r0: task do_install_ptest_base: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_spdx: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe make-4.4.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 2790 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_create_spdx)
NOTE: recipe make-4.4.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_deploy_source_date_epoch unihash changed to 9065b99eef1299eafcace9d93146c25343890bee727624c09df4ce1efc35d41d
NOTE: recipe pipewire-1.6.12-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_compile: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_install_ptest_base: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2791 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_install)
NOTE: Running task 2792 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_populate_sysroot)
NOTE: Running task 2793 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_configure)
NOTE: Running task 2798 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb:do_create_recipe_spdx)
NOTE: recipe libdaemon-0.14-r0: task do_create_spdx: Started
NOTE: Running task 2806 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_write_ipk)
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2807 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_configure)
NOTE: recipe make-4.4.1-r0: task do_configure: Started
NOTE: recipe wayland-1.26.0-r0: task do_populate_sysroot: Started
NOTE: recipe pango-1.58.2-r0: task do_install: Started
NOTE: recipe wireplumber-0.5.20-r0: task do_create_recipe_spdx: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_ipk: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_configure: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_create_spdx: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2808 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_configure_ptest_base)
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_configure: Started
NOTE: Running task 2809 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_write_deb)
NOTE: recipe avahi-0.9~rc5-r0: task do_configure_ptest_base: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_deb: Started
NOTE: recipe libdaemon-0.14-r0: task do_create_spdx: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_spdx: Succeeded
NOTE: recipe wireplumber-0.5.20-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2810 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_write_rpm)
NOTE: recipe avahi-0.9~rc5-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2811 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_qa)
NOTE: Running task 2812 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_compile)
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_rpm: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_package_qa: Started
NOTE: recipe wayland-1.26.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_compile: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_populate_sysroot unihash changed to 6d40b8f5e0e5652639ff0feee57c1c1bf7d7aa43ad01a819a36336e86cd40f6c
NOTE: Setscene tasks completed
NOTE: Running task 2814 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe pango-1.58.2-r0: task do_install: Succeeded
NOTE: Running task 2815 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_populate_sysroot)
NOTE: Running task 2816 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_package)
NOTE: recipe pango-1.58.2-r0: task do_populate_sysroot: Started
NOTE: recipe pango-1.58.2-r0: task do_package: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_configure: Succeeded
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2817 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_configure)
NOTE: Running task 2818 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_configure_ptest_base)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_configure: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_configure_ptest_base: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2819 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_compile)
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_ipk: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_write_ipk unihash changed to 6ff0ea4bd5e79076ae6cd718b1bd19421aef31146a9c0972e0693840adce7047
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_compile: Started
NOTE: recipe pango-1.58.2-r0: task do_populate_sysroot: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_deb: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_write_deb unihash changed to 2d49ff7dae5b2b073d01ea16e1bbdb0f068287503732d074e810c74362b7ba42
NOTE: recipe bash-completion-2.18.0-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_qa unihash changed to bb14e2034eec3151e430b1a4a59441b6ddd6f0fa12aa7dc6060f06b2f554664e
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_configure: Succeeded
NOTE: Running task 2820 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_compile)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_compile: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_rpm: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_write_rpm unihash changed to 27531663049e277152679bbe14e7b529ea923449832e7a221c988e66aeb89491
NOTE: recipe eudev-3.3.0-r0: task do_compile: Succeeded
NOTE: Running task 2821 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_install)
NOTE: recipe eudev-3.3.0-r0: task do_install: Started
NOTE: recipe pango-1.58.2-r0: task do_package: Succeeded
NOTE: Running task 2822 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_packagedata)
NOTE: recipe pango-1.58.2-r0: task do_packagedata: Started
NOTE: recipe eudev-3.3.0-r0: task do_install: Succeeded
NOTE: Running task 2823 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_populate_sysroot)
NOTE: Running task 2824 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_package)
NOTE: recipe eudev-3.3.0-r0: task do_populate_sysroot: Started
NOTE: recipe eudev-3.3.0-r0: task do_package: Started
NOTE: recipe flac-1.5.0-r0: task do_compile: Succeeded
NOTE: Running task 2825 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_install)
NOTE: recipe flac-1.5.0-r0: task do_install: Started
NOTE: recipe eudev-3.3.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_configure: Succeeded
NOTE: Running task 2826 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_compile)
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_compile: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_compile: Succeeded
NOTE: Running task 2827 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_install)
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_install: Started
NOTE: recipe flac-1.5.0-r0: task do_install: Succeeded
NOTE: Running task 2828 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_populate_sysroot)
NOTE: Running task 2829 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_package)
NOTE: recipe flac-1.5.0-r0: task do_populate_sysroot: Started
NOTE: recipe flac-1.5.0-r0: task do_package: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_install: Succeeded
NOTE: Running task 2830 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_package)
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_package: Started
NOTE: recipe flac-1.5.0-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_populate_sysroot unihash changed to a9cb7213e26d4e2dfc4b0c70e19179a7c4c9ef3aa2cd6608a4e18f0dec573d62
NOTE: Running task 2831 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe libsndfile1-1.2.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2832 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_configure)
NOTE: recipe libsndfile1-1.2.2-r0: task do_configure: Started
NOTE: recipe eudev-3.3.0-r0: task do_package: Succeeded
NOTE: Running task 2833 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_packagedata)
NOTE: recipe vala-0.56.19-r0: task do_compile: Succeeded
NOTE: Running task 2834 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_install)
NOTE: recipe eudev-3.3.0-r0: task do_packagedata: Started
NOTE: recipe vala-0.56.19-r0: task do_install: Started
NOTE: recipe make-4.4.1-r0: task do_configure: Succeeded
NOTE: Running task 2835 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_compile)
NOTE: recipe make-4.4.1-r0: task do_compile: Started
NOTE: recipe eudev-3.3.0-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_packagedata unihash changed to d81f30740a76922b84e862dee6cdc9b9e83bfad80ccff856b8b65e7438eff6cf
NOTE: Running task 2836 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_create_spdx)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_compile: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_create_spdx: Started
NOTE: Running task 2837 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_install)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_install: Started
NOTE: recipe libxml2-2.15.4-r0: task do_package: Succeeded
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_install: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_package unihash changed to 2228f81d27bd6883277d948b6bdf79d471d09392a9d38dd92427179bd67afbf9
NOTE: recipe eudev-3.3.0-r0: task do_create_spdx: Succeeded
NOTE: Running task 2838 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_populate_sysroot)
NOTE: Running task 2839 of 2968 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_packagedata)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_populate_sysroot: Started
NOTE: recipe libxml2-2.15.4-r0: task do_packagedata: Started
NOTE: recipe libxml2-2.15.4-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_packagedata unihash changed to d361cfe51e6f7494ac395388cfa1f1be002a504b2491f15bae94c7e8d3adddf4
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe make-4.4.1-r0: task do_compile: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_configure: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_populate_sysroot unihash changed to 9aade3c3777bb0f43afd17af719cd404dcf5e20d1cad37d62cf8098493b104ae
NOTE: recipe pango-1.58.2-r0: task do_packagedata: Failed
NOTE: recipe vala-0.56.19-r0: task do_install: Succeeded
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_package: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_package: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_compile: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_compile: Succeeded
NOTE: recipe libsndfile1-1.2.2-r0: task do_configure: Succeeded
NOTE: Tasks Summary: Attempted 2839 tasks of which 2360 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261208054127.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261208054127.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/pango/1.58.2/temp/log.do_packagedata.828959
Summary: There were 8 ERROR messages, returning a non-zero exit code.
ERROR: pango-1.58.2-r0 do_packagedata: QA Issue: Package version for package pango-src went backwards which would break package feeds (from 0:1.59.0-r0 to 0:1.58.2-r0) [version-going-backwards]
ERROR: pango-1.58.2-r0 do_packagedata: QA Issue: Package version for package pango-dbg went backwards which would break package feeds (from 0:1.59.0-r0 to 0:1.58.2-r0) [version-going-backwards]
ERROR: pango-1.58.2-r0 do_packagedata: QA Issue: Package version for package pango-staticdev went backwards which would break package feeds (from 0:1.59.0-r0 to 0:1.58.2-r0) [version-going-backwards]
ERROR: pango-1.58.2-r0 do_packagedata: QA Issue: Package version for package pango-dev went backwards which would break package feeds (from 0:1.59.0-r0 to 0:1.58.2-r0) [version-going-backwards]
ERROR: pango-1.58.2-r0 do_packagedata: QA Issue: Package version for package pango-doc went backwards which would break package feeds (from 0:1.59.0-r0 to 0:1.58.2-r0) [version-going-backwards]
ERROR: pango-1.58.2-r0 do_packagedata: QA Issue: Package version for package pango-locale went backwards which would break package feeds (from 0:1.59.0-r0 to 0:1.58.2-r0) [version-going-backwards]
ERROR: pango-1.58.2-r0 do_packagedata: QA Issue: Package version for package pango went backwards which would break package feeds (from 0:1.59.0-r0 to 0:1.58.2-r0) [version-going-backwards]
ERROR: pango-1.58.2-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/pango/1.58.2/temp/log.do_packagedata.828959
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_packagedata) failed with exit code '1'

--===============5195916100017599342==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-wireplumber-upgrade-0.5.19-0.5.20.patch"

RnJvbSAyYmIxN2UzNjhmNzY4MDllNTJjYmJkZjMwYjQ3NDNiYTlkMTlkMTYzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgOCBEZWMgMjAyNiAwNTo0MjoyMiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHdp
cmVwbHVtYmVyOiB1cGdyYWRlIDAuNS4xOSAtPiAwLjUuMjAKCldpcmVQbHVtYmVyIDAuNS4yMApB
ZGRpdGlvbnMgJiBFbmhhbmNlbWVudHM6CgogIC0gQVNIQSBoZWFyaW5nIGFpZCBvdXRwdXRzIGFy
ZSBub3cgbmFtZWQgYWZ0ZXIgdGhlIHNldCdzIEhpU3luY0lkLCBhbmQgdGhlaXIKICAgIHZvbHVt
ZSwgbXV0ZSBhbmQgYmFsYW5jZSBhcmUgc2F2ZWQgZm9yIHRoZSBzZXQsIHNvIHRoYXQgdGhleSBw
ZXJzaXN0IHdoZW4KICAgIHRoZSBvdGhlciBoZWFyaW5nIGFpZCBiZWNvbWVzIHRoZSBsZWFkaW5n
IGRldmljZSAoITk4OCkKCiAgLSBTZXR0aW5ncyBjaGFuZ2VzIG5vdyBhbHNvIHB1c2ggYSBgYHNl
dHRpbmctY2hhbmdlZGBgIGV2ZW50LCBzbyB0aGF0IHNjcmlwdHMKICAgIGNhbiBoYW5kbGUgdGhl
bSB3aXRoIGV2ZW50IGhvb2tzICghOTQzKQoKICAtIFJlaW1wbGVtZW50ZWQgdGhlIGV2ZW50IGhv
b2sgc29ydGluZyB1c2luZyBLYWhuJ3MgYWxnb3JpdGhtLCB3aGljaCBpcwogICAgc2ltcGxlciBh
bmQgYWxsb2NhdGVzIGxlc3MgbWVtb3J5ICghOTg2KQoKICAtIE5vbiBidWlsdC1pbiBQQ0kgc291
bmQgY2FyZHMgZnJvbSBOVklESUEsIEFNRCBhbmQgSW50ZWwgYXJlIG5vdyBuYW1lZAogICAgIkdy
YXBoaWNzIENhcmQiIGluc3RlYWQgb2YgYWZ0ZXIgdGhlaXIgY2hpcCBvciBrZXJuZWwgZHJpdmVy
ICghOTkzKQoKRml4ZXM6CgogIC0gRml4ZWQgc2FuZGJveGVkIHNjcmVlbmNhc3QgY2xpZW50cyBi
ZWluZyBnaXZlbiBhY2Nlc3MgdG8gYWxsIG9iamVjdHMsCiAgICBvdmVycmlkaW5nIHRoZSByZXN0
cmljdGlvbnMgc2V0IGJ5IHRoZSBwb3J0YWwsIHdoaWNoIGFsbG93ZWQgdGhlbSB0byBzZWUKICAg
IGFsbCBub2RlcyAoITk0OCkKCiAgLSBGaXhlZCBjYW1lcmEgcG9ydGFsIGNsaWVudHMgbm8gbG9u
Z2VyIGJlaW5nIGxpbmtlZCB3aXRoIHJlY2VudCBQaXBlV2lyZQogICAgdmVyc2lvbnMsIHdoaWNo
IGFsc28gY2hlY2sgZm9yIHBvcnQgcGVybWlzc2lvbnMsIGJ5IGdpdmluZyBwb3J0cyB0aGUKICAg
IHBlcm1pc3Npb25zIG9mIHRoZWlyIG5vZGUgKCE5NjgpCgogIC0gRml4ZWQgY2hhbmdlcyB0byBv
dGhlciBkZXZpY2UgZW50cmllcyBvZiB0aGUgcGVybWlzc2lvbiBzdG9yZSwgc3VjaCBhcyB0aGUK
ICAgIG1pY3JvcGhvbmUsIGdyYW50aW5nIG9yIHJldm9raW5nIGNhbWVyYSBhY2Nlc3MgdG8gcG9y
dGFsIGNsaWVudHMgKCE5NzApCgogIC0gRml4ZWQgYSBzZWNvbmQgQUxTQSBub2RlIHdpdGggYSAi
LjIiIG5hbWUgc3VmZml4IGJlaW5nIGNyZWF0ZWQgd2hlbiBpdHMKICAgIGluZm8gY2hhbmdlcyB3
aGlsZSBpdCBpcyBzdGlsbCBiZWluZyBjcmVhdGVkICghOTkxKQoKICAtIEZpeGVkIHN0cmVhbXMg
ZmFpbGluZyB0byBsaW5rIGFuZCBnZXR0aW5nIGRlc3Ryb3llZCB3aGVuIHRvZ2dsaW5nIHRoZSBt
b25vCiAgICBhdWRpbyBzZXR0aW5nICghOTQzKQoKICAtIEZpeGVkIHRoZSBYZW4gVk0gdHlwZSBi
ZWluZyByZXBvcnRlZCBhcyAiemVuIiwgdGhlIFZNd2FyZS9WaXJ0dWFsQm94IHJlZ2V4CiAgICBp
biB0aGUgQUxTQSBWTSBydWxlcywgYW5kIFZNcyBvZiB0eXBlcyB1bmtub3duIHRvIFdpcmVQbHVt
YmVyIG5vdCBiZWluZwogICAgZGV0ZWN0ZWQsIHNvIHRoYXQgdGhlIFZNIHJ1bGVzIGFwcGx5IHRv
IHRoZW0gKCMxMDU0OyAhOTQ2LCAhOTUwKQoKICAtIEZpeGVkIG9iamVjdHMgYmVpbmcgbGVmdCBw
YXJ0aWFsbHkgYWN0aXZhdGVkIHdoZW4gdGhlaXIgYWN0aXZhdGlvbiBmYWlscwogICAgb3IgaXMg
Y2FuY2VsbGVkLiBUaGUgZmVhdHVyZXMgZW5hYmxlZCBieSB0aGF0IGFjdGl2YXRpb24gYXJlIG5v
dwogICAgZGVhY3RpdmF0ZWQgYWdhaW4gKCE5NzMpCgogIC0gRml4ZWQgcHJveGllcyBvZiByZWdp
c3RyeSBvYmplY3RzIG5vdCBiZWluZyBhYmxlIHRvIGJlIGJvdW5kIGFnYWluIGFmdGVyCiAgICBk
ZXN0cm95aW5nIHRoZW0gKCE5NzIpCgpQYXN0IHJlbGVhc2VzCn5+fn5+fn5+fn5+fn4KCldpcmVQ
bHVtYmVyIDAuNS4xOQotLS0KIC4uLi97d2lyZXBsdW1iZXJfMC41LjE5LmJiID0+IHdpcmVwbHVt
YmVyXzAuNS4yMC5iYn0gIHwgMTEgKysrKystLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2Vy
dGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEv
d2lyZXBsdW1iZXIve3dpcmVwbHVtYmVyXzAuNS4xOS5iYiA9PiB3aXJlcGx1bWJlcl8wLjUuMjAu
YmJ9ICg5NiUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvd2lyZXBsdW1i
ZXIvd2lyZXBsdW1iZXJfMC41LjE5LmJiIGIvbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvd2lyZXBs
dW1iZXIvd2lyZXBsdW1iZXJfMC41LjIwLmJiCnNpbWlsYXJpdHkgaW5kZXggOTYlCnJlbmFtZSBm
cm9tIG1ldGEvcmVjaXBlcy1tdWx0aW1lZGlhL3dpcmVwbHVtYmVyL3dpcmVwbHVtYmVyXzAuNS4x
OS5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvd2lyZXBsdW1iZXIvd2lyZXBs
dW1iZXJfMC41LjIwLmJiCmluZGV4IDNmMWYxM2E1NmMuLjI0YTdkYmRlMDggMTAwNjQ0Ci0tLSBh
L21ldGEvcmVjaXBlcy1tdWx0aW1lZGlhL3dpcmVwbHVtYmVyL3dpcmVwbHVtYmVyXzAuNS4xOS5i
YgorKysgYi9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS93aXJlcGx1bWJlci93aXJlcGx1bWJlcl8w
LjUuMjAuYmIKQEAgLTEwLDEyICsxMCwxMSBAQCBERVBFTkRTID0gImdsaWItMi4wIGdsaWItMi4w
LW5hdGl2ZSBsdWEgcGlwZXdpcmUgXAogICAgICR7QGJiLnV0aWxzLmNvbnRhaW5zKCJESVNUUk9f
RkVBVFVSRVMiLCAiZ29iamVjdC1pbnRyb3NwZWN0aW9uLWRhdGEiLCAicHl0aG9uMy1uYXRpdmUg
cHl0aG9uMy1seG1sLW5hdGl2ZSBkb3h5Z2VuLW5hdGl2ZSIsICIiLCBkKX0gXAogIgogCi1TUkNS
RVYgPSAiNGFiOTkyZmEyOTMxYWUyYjE3ZWY3MzUwOGIxMzcwMDMwYjc4NzhjMyIKLVNSQ19VUkkg
PSAiIFwKLSAgICBnaXQ6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL3BpcGV3aXJlL3dpcmVwbHVt
YmVyLmdpdDticmFuY2g9bWFzdGVyO3Byb3RvY29sPWh0dHBzO3RhZz0ke1BWfSBcCi0gICAgZmls
ZTovL3J1bi1wdGVzdCBcCi0gICAgZmlsZTovLzkwLU9FLWRpc2FibGUtc2Vzc2lvbi1kYnVzLWRl
cGVuZGVudC1mZWF0dXJlcy5sdWEgXAotIgorU1JDUkVWID0gIjk4YjM1YjU0YTIwYjYwMWI4ODYx
YzFkNzgwYTlkZTAwOGRhZGZiZjAiCitTUkNfVVJJID0gImdpdDovL2dpdGxhYi5mcmVlZGVza3Rv
cC5vcmcvcGlwZXdpcmUvd2lyZXBsdW1iZXIuZ2l0O2JyYW5jaD0wLjU7cHJvdG9jb2w9aHR0cHM7
dGFnPSR7UFZ9IFwKKyAgICAgICAgICAgZmlsZTovL3J1bi1wdGVzdCBcCisgICAgICAgICAgIGZp
bGU6Ly85MC1PRS1kaXNhYmxlLXNlc3Npb24tZGJ1cy1kZXBlbmRlbnQtZmVhdHVyZXMubHVhIFwK
KyAgICAgICAgICAgIgogCiAKIGluaGVyaXQgbWVzb24gcGtnY29uZmlnIGdvYmplY3QtaW50cm9z
cGVjdGlvbiBzeXN0ZW1kIGJhc2gtY29tcGxldGlvbiBwdGVzdAotLSAKMi40Ny4xCgo=

--===============5195916100017599342==--

Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6578.1796970923949928459
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 22:35:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ipN9tW4e;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=W+lJBtCU;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a263d044cb-1f343612-3420-4fd3-bdd2-78bcb3dd7a57-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796970923;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=VbkPWK6e71d5F9/NJW8CbBn5czExgpdldTnn0EJXOsw=;
	b=ipN9tW4eHiw3vOTHAYYIfgjaKBS4doFeq9iKVZrf6RX9y4cWEoeasXVV3OJriKC2
	aXPZkDbJlMqsCML+KSEhWA7JxY3TxjISmTE6dLWXbBg0W0mcKOSn8N/rjKeOnXOAx+d
	tbYXSV6XWLSU5LVtQkNeEgiUCW0uwlaoY/ELGKYA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796970923;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=VbkPWK6e71d5F9/NJW8CbBn5czExgpdldTnn0EJXOsw=;
	b=W+lJBtCUaPwuLrrG+p0VZEPHJ4kRHgosEr4H3/o87FrOwjY2cun5ATyyVj/zkLia
	+M1WNQZXBr8jcTwfy1CLaGJO/qbe98Dw6lSGhU0oRAOy88UEZKPbrdPEKIUs032e2mh
	u0+4yceQU0F5FSRz6HJ323D6cF1vWqP1UFhCQzEI=
Content-Type: multipart/mixed; boundary="===============1137295191196686937=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] wireplumber: upgrading to 0.5.21 SUCCEEDED
Message-ID: <010101a263d044cb-1f343612-3420-4fd3-bdd2-78bcb3dd7a57-000000@us-west-2.amazonses.com>
Date: Fri, 11 Dec 2026 06:35:23 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:35:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252603

--===============1137295191196686937==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *wireplumber* to *0.5.21* has Succeeded.

Next steps:
    - apply the patch: git am 0001-wireplumber-upgrade-0.5.20-0.5.21.patch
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
From 242f07324b12ed9ba96c6c3ea99266d3a8dc4503 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 11 Dec 2026 06:31:49 +0000
Subject: [PATCH] wireplumber: upgrade 0.5.20 -> 0.5.21

WirePlumber 0.5.21
Highlights:

  - This release reverts a change from version 0.5.20 that renamed some sound
    cards and broke user rules matching on their description. Users are
    encouraged to upgrade to this release and avoid using 0.5.20.

Fixes:

  - Reverted naming NVIDIA, AMD and Intel sound cards "Graphics Card", as it
    also matched sound cards that are not graphics cards (!993)

Past releases
~~~~~~~~~~~~~

WirePlumber 0.5.20
---
 .../{wireplumber_0.5.20.bb => wireplumber_0.5.21.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-multimedia/wireplumber/{wireplumber_0.5.20.bb => wireplumber_0.5.21.bb} (99%)

diff --git a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb
similarity index 99%
rename from meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
rename to meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb
index 24a7dbde08..a1ea2bb62c 100644
--- a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
+++ b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb
@@ -10,7 +10,7 @@ DEPENDS = "glib-2.0 glib-2.0-native lua pipewire \
     ${@bb.utils.contains("DISTRO_FEATURES", "gobject-introspection-data", "python3-native python3-lxml-native doxygen-native", "", d)} \
 "
 
-SRCREV = "98b35b54a20b601b8861c1d780a9de008dadfbf0"
+SRCREV = "e1517228aba0b604bfdc410e4ae58a5faee1deba"
 SRC_URI = "git://gitlab.freedesktop.org/pipewire/wireplumber.git;branch=0.5;protocol=https;tag=${PV} \
            file://run-ptest \
            file://90-OE-disable-session-dbus-dependent-features.lua \
-- 
2.47.1


--===============1137295191196686937==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="wireplumber-changelog.txt"

WirePlumber 0.5.21
Highlights:

  - This release reverts a change from version 0.5.20 that renamed some sound
    cards and broke user rules matching on their description. Users are
    encouraged to upgrade to this release and avoid using 0.5.20.

Fixes:

  - Reverted naming NVIDIA, AMD and Intel sound cards "Graphics Card", as it
    also matched sound cards that are not graphics cards (!993)

Past releases
~~~~~~~~~~~~~

WirePlumber 0.5.20

--===============1137295191196686937==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-wireplumber-upgrade-0.5.20-0.5.21.patch"

RnJvbSAyNDJmMDczMjRiMTJlZDliYTk2YzZjM2VhOTkyNjZkM2E4ZGM0NTAzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTEgRGVjIDIwMjYgMDY6MzE6NDkgKzAwMDAKU3ViamVjdDogW1BBVENIXSB3
aXJlcGx1bWJlcjogdXBncmFkZSAwLjUuMjAgLT4gMC41LjIxCgpXaXJlUGx1bWJlciAwLjUuMjEK
SGlnaGxpZ2h0czoKCiAgLSBUaGlzIHJlbGVhc2UgcmV2ZXJ0cyBhIGNoYW5nZSBmcm9tIHZlcnNp
b24gMC41LjIwIHRoYXQgcmVuYW1lZCBzb21lIHNvdW5kCiAgICBjYXJkcyBhbmQgYnJva2UgdXNl
ciBydWxlcyBtYXRjaGluZyBvbiB0aGVpciBkZXNjcmlwdGlvbi4gVXNlcnMgYXJlCiAgICBlbmNv
dXJhZ2VkIHRvIHVwZ3JhZGUgdG8gdGhpcyByZWxlYXNlIGFuZCBhdm9pZCB1c2luZyAwLjUuMjAu
CgpGaXhlczoKCiAgLSBSZXZlcnRlZCBuYW1pbmcgTlZJRElBLCBBTUQgYW5kIEludGVsIHNvdW5k
IGNhcmRzICJHcmFwaGljcyBDYXJkIiwgYXMgaXQKICAgIGFsc28gbWF0Y2hlZCBzb3VuZCBjYXJk
cyB0aGF0IGFyZSBub3QgZ3JhcGhpY3MgY2FyZHMgKCE5OTMpCgpQYXN0IHJlbGVhc2VzCn5+fn5+
fn5+fn5+fn4KCldpcmVQbHVtYmVyIDAuNS4yMAotLS0KIC4uLi97d2lyZXBsdW1iZXJfMC41LjIw
LmJiID0+IHdpcmVwbHVtYmVyXzAuNS4yMS5iYn0gICAgICAgICAgICB8IDIgKy0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBl
cy1tdWx0aW1lZGlhL3dpcmVwbHVtYmVyL3t3aXJlcGx1bWJlcl8wLjUuMjAuYmIgPT4gd2lyZXBs
dW1iZXJfMC41LjIxLmJifSAoOTklKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1tdWx0aW1l
ZGlhL3dpcmVwbHVtYmVyL3dpcmVwbHVtYmVyXzAuNS4yMC5iYiBiL21ldGEvcmVjaXBlcy1tdWx0
aW1lZGlhL3dpcmVwbHVtYmVyL3dpcmVwbHVtYmVyXzAuNS4yMS5iYgpzaW1pbGFyaXR5IGluZGV4
IDk5JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtbXVsdGltZWRpYS93aXJlcGx1bWJlci93aXJl
cGx1bWJlcl8wLjUuMjAuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1tdWx0aW1lZGlhL3dpcmVw
bHVtYmVyL3dpcmVwbHVtYmVyXzAuNS4yMS5iYgppbmRleCAyNGE3ZGJkZTA4Li5hMWVhMmJiNjJj
IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS93aXJlcGx1bWJlci93aXJlcGx1
bWJlcl8wLjUuMjAuYmIKKysrIGIvbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvd2lyZXBsdW1iZXIv
d2lyZXBsdW1iZXJfMC41LjIxLmJiCkBAIC0xMCw3ICsxMCw3IEBAIERFUEVORFMgPSAiZ2xpYi0y
LjAgZ2xpYi0yLjAtbmF0aXZlIGx1YSBwaXBld2lyZSBcCiAgICAgJHtAYmIudXRpbHMuY29udGFp
bnMoIkRJU1RST19GRUFUVVJFUyIsICJnb2JqZWN0LWludHJvc3BlY3Rpb24tZGF0YSIsICJweXRo
b24zLW5hdGl2ZSBweXRob24zLWx4bWwtbmF0aXZlIGRveHlnZW4tbmF0aXZlIiwgIiIsIGQpfSBc
CiAiCiAKLVNSQ1JFViA9ICI5OGIzNWI1NGEyMGI2MDFiODg2MWMxZDc4MGE5ZGUwMDhkYWRmYmYw
IgorU1JDUkVWID0gImUxNTE3MjI4YWJhMGI2MDRiZmRjNDEwZTRhZTU4YTVmYWVlMWRlYmEiCiBT
UkNfVVJJID0gImdpdDovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvcGlwZXdpcmUvd2lyZXBsdW1i
ZXIuZ2l0O2JyYW5jaD0wLjU7cHJvdG9jb2w9aHR0cHM7dGFnPSR7UFZ9IFwKICAgICAgICAgICAg
ZmlsZTovL3J1bi1wdGVzdCBcCiAgICAgICAgICAgIGZpbGU6Ly85MC1PRS1kaXNhYmxlLXNlc3Np
b24tZGJ1cy1kZXBlbmRlbnQtZmVhdHVyZXMubHVhIFwKLS0gCjIuNDcuMQoK

--===============1137295191196686937==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2020 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies
NOTE: Multiple providers are available for runtime pipewire-modules-protocol-native (pipewire, pipewire-native)
Consider defining a PREFERRED_RPROVIDER entry to match pipewire-modules-protocol-native

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-ce4106187f7cdec87dc18d0980aac5a5755d2666"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:ce4106187f7cdec87dc18d0980aac5a5755d2666"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 862 Local 807 Mirrors 0 Missed 55 Current 393 (93% match, 95% complete)
done.
Removing 2 stale sstate objects for arch allarch...done.
NOTE: Executing Tasks
NOTE: Running setscene task 409 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 419 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_populate_lic_setscene)
NOTE: Running setscene task 498 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 515 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnome-desktop-testing/gnome-desktop-testing_2021.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 523 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 525 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_qa_setscene)
NOTE: Running setscene task 535 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 541 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 546 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_create_spdx_setscene)
NOTE: Running setscene task 550 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 552 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_create_spdx_setscene)
NOTE: Running setscene task 554 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 555 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 558 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_spdx_setscene)
NOTE: Running setscene task 561 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 563 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_populate_sysroot_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe sbc-2.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_populate_lic_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_create_spdx_setscene: Started
NOTE: recipe ffmpeg-9.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bluez5-5.88-r0: task do_create_spdx_setscene: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: Running setscene task 567 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_recipe_qa_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe make-4.4.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 568 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_packagedata_setscene)
NOTE: Running setscene task 569 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 570 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: recipe wireplumber-0.5.21-r0: task do_populate_lic_setscene: Succeeded
NOTE: recipe sbc-2.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gnome-desktop-testing-2021.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 572 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 573 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 578 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 579 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_create_spdx_setscene)
NOTE: recipe ffmpeg-9.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 580 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 581 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 582 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 583 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.9.bb:do_create_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 584 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 585 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_create_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 588 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_create_spdx_setscene)
NOTE: recipe lua-5.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Started
NOTE: recipe sbc-2.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libical-4.0.9-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bluez5-5.88-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe ffmpeg-9.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 589 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_create_spdx_setscene)
NOTE: recipe lua-5.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 590 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_packagedata_setscene)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 592 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_create_spdx_setscene)
NOTE: recipe libsndfile1-1.2.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe sbc-2.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 593 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 594 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_populate_sysroot_setscene)
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 595 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 597 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_packagedata_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 599 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 600 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_create_spdx_setscene)
NOTE: recipe bluez5-5.88-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libical-4.0.9-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 602 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 603 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_create_spdx_setscene)
NOTE: recipe ffmpeg-9.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libglu-2_9.0.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 604 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 605 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_recipe_qa_setscene)
NOTE: recipe orc-0.4.44-r0: task do_create_spdx_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 606 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_packagedata_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 607 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/iso-codes/iso-codes_4.20.1.bb:do_create_spdx_setscene)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_packagedata_setscene: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe sbc-2.2-r0: task do_packagedata_setscene: Started
NOTE: recipe bluez5-5.88-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 608 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libvorbis-1.3.7-r0: task do_create_spdx_setscene: Started
NOTE: recipe sbc-2.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxv-1.0.13-r0: task do_create_spdx_setscene: Started
NOTE: recipe orc-0.4.44-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 609 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe kmod-34.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe iso-codes-4.20.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe pipewire-1.6.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bluez5-5.88-r0: task do_packagedata_setscene: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 610 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_packagedata_setscene)
NOTE: recipe libsndfile1-1.2.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 611 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.9.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libtheora-1.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 612 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libvorbis-1.3.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 613 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_create_spdx_setscene)
NOTE: recipe sbc-2.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 614 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 615 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_spdx_setscene)
NOTE: recipe pipewire-1.6.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 618 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: recipe kmod-34.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 620 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bluez5-5.88-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe iso-codes-4.20.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe sbc-2.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 623 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 624 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 625 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_spdx_setscene)
NOTE: recipe bluez5-5.88-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 627 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_create_spdx_setscene)
NOTE: recipe libical-4.0.9-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 629 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_create_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe ffmpeg-9.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 630 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe pango-1.58.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 631 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_spdx_setscene)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libical-4.0.9-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 634 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: recipe vala-0.56.19-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 637 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 638 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 639 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libglu-2_9.0.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 643 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe ffmpeg-9.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 644 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 645 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe mesa-2_26.3.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 646 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_spdx_setscene)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe flac-1.5.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 651 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 652 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 653 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_create_spdx_setscene)
NOTE: recipe vala-0.56.19-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 654 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_recipe_qa_setscene)
NOTE: recipe libsndfile1-1.2.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ffmpeg-9.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 655 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libsndfile1-1.2.2-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 656 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_recipe_qa_setscene)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 657 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.9.bb:do_populate_sysroot_setscene)
NOTE: recipe mesa-2_26.3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 658 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_packagedata_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 660 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_populate_sysroot_setscene)
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 662 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 663 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_create_recipe_spdx_setscene)
NOTE: recipe avahi-0.9~rc5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtheora-1.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libsndfile1-1.2.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 664 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 665 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: recipe libical-4.0.9-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libsndfile1-1.2.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 666 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 667 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 668 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 669 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 671 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_packagedata_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 672 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 673 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_create_spdx_setscene)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 674 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_create_spdx_setscene)
NOTE: recipe libvorbis-1.3.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 675 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.9.bb:do_packagedata_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 676 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe orc-0.4.44-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe readline-8.3-r0: task do_packagedata_setscene: Started
NOTE: recipe kmod-34.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxv-1.0.13-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libical-4.0.9-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 677 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 678 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_package_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libical-4.0.9-r0: task do_packagedata_setscene: Started
NOTE: recipe pango-1.58.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe kmod-34.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxv-1.0.13-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libical-4.0.9-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 679 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 680 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 681 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 682 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 683 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 686 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 687 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 688 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 689 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_create_spdx_setscene)
NOTE: Running setscene task 690 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/bluez5/bluez5_5.88.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 693 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 695 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 696 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 697 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 698 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_populate_sysroot_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe fribidi-1.0.18-r0: task do_create_spdx_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_packagedata_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libdaemon-0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe pango-1.58.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bluez5-5.88-r0: task do_recipe_qa_setscene: Started
NOTE: recipe orc-0.4.44-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 700 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 701 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_populate_sysroot_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 702 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 704 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/sbc/sbc_2.2.bb:do_recipe_qa_setscene)
NOTE: recipe bluez5-5.88-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 706 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 707 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_create_spdx_setscene)
NOTE: Running setscene task 708 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_create_spdx_setscene)
NOTE: Running setscene task 709 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland-protocols_1.50.bb:do_create_spdx_setscene)
NOTE: recipe fribidi-1.0.18-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 710 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 711 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_create_recipe_spdx_setscene)
NOTE: recipe flac-1.5.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 712 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_packagedata_setscene)
NOTE: recipe libogg-1.3.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 714 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 715 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_create_spdx_setscene)
NOTE: recipe libglu-2_9.0.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sbc-2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe pango-1.58.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe wayland-protocols-1.50-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 718 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_create_recipe_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 721 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_packagedata_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_create_spdx_setscene: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe libogg-1.3.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 723 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_packagedata_setscene)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_packagedata_setscene: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sbc-2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 724 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_packagedata_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 725 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_packagedata_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe wayland-protocols-1.50-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe vala-0.56.19-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 726 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 727 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 728 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_packagedata_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 729 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_create_spdx_setscene)
NOTE: recipe orc-0.4.44-r0: task do_packagedata_setscene: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 730 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: recipe libglu-2_9.0.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 731 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe mesa-2_26.3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 732 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_recipe_qa_setscene)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 733 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb:do_recipe_qa_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_packagedata_setscene: Started
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 734 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_create_spdx_setscene)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 735 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_populate_sysroot_setscene)
NOTE: recipe vala-0.56.19-r0: task do_packagedata_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe orc-0.4.44-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 736 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_packagedata_setscene)
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 737 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libical/libical_4.0.9.bb:do_recipe_qa_setscene)
NOTE: recipe pixman-1_0.46.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe pango-1.58.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_package_setscene: Started
NOTE: Running setscene task 739 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 740 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_populate_sysroot_setscene)
NOTE: recipe libxv-1.0.13-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 741 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_populate_sysroot_setscene)
NOTE: recipe vala-0.56.19-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 742 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 743 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_packagedata_setscene)
NOTE: Running setscene task 744 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 746 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/ffmpeg/ffmpeg_9.1.bb:do_recipe_qa_setscene)
NOTE: recipe harfbuzz-15.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 747 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_populate_sysroot_setscene)
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/gstreamer1.0/1.28.9/temp/log.do_packagedata_setscene.961498
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_populate_sysroot_setscene: Succeeded
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Running setscene task 749 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_packagedata_setscene)
NOTE: Running setscene task 750 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_create_spdx_setscene)
NOTE: recipe gstreamer1.0-plugins-base-1.28.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 751 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_spdx_setscene)
NOTE: recipe libical-4.0.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 752 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_packagedata_setscene)
NOTE: recipe libsndfile1-1.2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libvorbis-1.3.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libtheora-1.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxv-1.0.13-r0: task do_packagedata_setscene: Started
NOTE: recipe libogg-1.3.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ffmpeg-9.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxv-1.0.13-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 753 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libical-4.0.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libvorbis-1.3.7-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 754 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_create_spdx_setscene)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 755 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_populate_sysroot_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsndfile1-1.2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 756 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.4.bb:do_populate_sysroot_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_packagedata_setscene: Started
NOTE: recipe ffmpeg-9.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 757 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libogg-1.3.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 758 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.4.bb:do_packagedata_setscene)
NOTE: recipe libxv-1.0.13-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 760 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_create_spdx_setscene)
NOTE: recipe libvorbis-1.3.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 762 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 764 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_create_spdx_setscene)
NOTE: recipe vala-0.56.19-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe icu-79.1-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 766 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_create_spdx_setscene)
NOTE: recipe libvorbis-1.3.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 767 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 770 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/flac/flac_1.5.0.bb:do_recipe_qa_setscene)
NOTE: recipe kmod-34.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 772 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libglu-2_9.0.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 774 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_recipe_qa_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 775 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 776 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_create_recipe_spdx_setscene)
NOTE: recipe kmod-34.4-r0: task do_packagedata_setscene: Started
NOTE: recipe icu-79.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxext-1_1.3.7-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 777 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_packagedata_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_create_spdx_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 778 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe kmod-34.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 779 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_package_setscene)
NOTE: Running setscene task 780 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe flac-1.5.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxext-1_1.3.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 782 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vala-0.56.19-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 784 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 786 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_create_spdx_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 787 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_populate_sysroot_setscene)
NOTE: recipe fribidi-1.0.18-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 788 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_recipe_qa_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe kmod-34.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 790 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_packagedata_setscene)
NOTE: Running setscene task 791 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_packagedata_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 792 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_spdx_setscene)
NOTE: Running setscene task 794 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_packagedata_setscene)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 795 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/pango/pango_1.58.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 796 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe venus-protocol-1.1.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe fontconfig-2.18.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libogg-1.3.6-r0: task do_packagedata_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_package_setscene: Started
NOTE: recipe fribidi-1.0.18-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxft-1_2.3.9-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 797 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe venus-protocol-1.1.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 799 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 801 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe pango-1.58.2-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 803 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 804 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_spdx_setscene)
NOTE: recipe icu-79.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe fontconfig-2.18.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 805 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_populate_sysroot_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 806 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libogg-1.3.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe pixman-1_0.46.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 807 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxft-1_2.3.9-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 808 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 809 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe pango-1.58.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 810 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_create_recipe_spdx_setscene)
NOTE: recipe harfbuzz-15.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 816 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb:do_recipe_qa_setscene)
NOTE: recipe fribidi-1.0.18-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe icu-79.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libtheora-1.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 817 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/orc/orc_0.4.44.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 818 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_recipe_qa_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 819 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_packagedata_setscene)
NOTE: recipe libxft-1_2.3.9-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe freetype-2.15.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libtheora-1.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 820 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxv_1.0.13.bb:do_recipe_qa_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 821 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_populate_sysroot_setscene)
NOTE: recipe orc-0.4.44-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 822 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/vala/vala_0.56.19.bb:do_recipe_qa_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe fribidi-1.0.18-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 823 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 824 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe freetype-2.15.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 825 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_populate_sysroot_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 826 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 828 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe alsa-lib-1.2.16.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 829 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_create_spdx_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 830 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_spdx_setscene)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe orc-0.4.44-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe mesa-2_26.3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libxv-1.0.13-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 833 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 834 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_recipe_qa_setscene)
NOTE: recipe libxft-1_2.3.9-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 835 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_packagedata_setscene)
NOTE: recipe libogg-1.3.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe vala-0.56.19-r0: task do_recipe_qa_setscene: Started
NOTE: recipe fontconfig-2.18.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxv-1.0.13-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 836 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_spdx_setscene)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_create_spdx_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe vala-0.56.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe icu-79.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 837 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb:do_recipe_qa_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 838 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: recipe libogg-1.3.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe fontconfig-2.18.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 839 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 840 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_packagedata_setscene)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 841 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_packagedata_setscene)
NOTE: recipe mesa-2_26.3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libglu-2_9.0.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 842 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 844 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 845 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_spdx_setscene)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 846 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 848 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_spdx_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 849 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 852 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_packagedata_setscene)
NOTE: recipe libvorbis-1.3.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: recipe icu-79.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 853 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_packagedata_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 854 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_populate_sysroot_setscene)
NOTE: recipe libvorbis-1.3.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 856 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libogg/libogg_1.3.6.bb:do_recipe_qa_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx_setscene: Started
NOTE: recipe freetype-2.15.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 857 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 860 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 861 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 862 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb:do_recipe_qa_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe freetype-2.15.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 863 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 864 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libogg-1.3.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe cairo-1.18.6-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 865 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 866 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_packagedata_setscene)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 867 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe cairo-1.18.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 869 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_spdx_setscene)
NOTE: Running setscene task 870 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 871 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.4.bb:do_recipe_qa_setscene)
NOTE: recipe libogg-1.3.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 872 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_populate_sysroot_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 873 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_spdx_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 874 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe cairo-1.18.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 875 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxft-1_2.3.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 876 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_spdx_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxext-1_1.3.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 877 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: Running setscene task 878 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_populate_sysroot_setscene)
NOTE: recipe kmod-34.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 879 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_populate_sysroot_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 880 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_populate_sysroot_setscene)
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 881 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 883 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_packagedata_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 885 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe kmod-34.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe venus-protocol-1.1.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 886 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 887 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 888 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe icu-79.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 890 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 891 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 892 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 893 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 894 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 895 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_spdx_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 898 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_create_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 899 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_spdx_setscene)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 900 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/harfbuzz/harfbuzz_15.2.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 901 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_create_recipe_spdx_setscene)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 902 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_spdx_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe venus-protocol-1.1.3-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 905 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_create_spdx_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 906 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 907 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 908 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/fribidi/fribidi_1.0.18.bb:do_recipe_qa_setscene)
NOTE: recipe icu-79.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 909 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 911 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 912 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 915 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_spdx_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 916 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_recipe_qa_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 917 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_packagedata_setscene)
NOTE: recipe fribidi-1.0.18-r0: task do_recipe_qa_setscene: Started
NOTE: recipe harfbuzz-15.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 921 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 922 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 923 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 924 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 925 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 926 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe fribidi-1.0.18-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 927 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 928 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 929 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_recipe_qa_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 932 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_packagedata_setscene)
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 933 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 934 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe pixman-1_0.46.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 936 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 939 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/icu/icu_79.1.bb:do_recipe_qa_setscene)
NOTE: recipe xrandr-1_1.5.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 942 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_populate_sysroot_setscene)
NOTE: recipe bash-completion-2.19.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 943 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_packagedata_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 944 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_populate_sysroot_setscene)
NOTE: recipe mesa-2_26.3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 945 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe pixman-1_0.46.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 946 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 947 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 948 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb:do_populate_sysroot_setscene)
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe icu-79.1-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 951 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 952 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb:do_packagedata_setscene)
NOTE: recipe pixman-1_0.46.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe mesa-2_26.3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 953 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 955 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 956 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 957 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 959 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe icu-79.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 960 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe fontconfig-2.18.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_packagedata_setscene: Started
NOTE: recipe fontconfig-2.18.4-r0: task do_packagedata_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 961 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 962 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 964 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 965 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_packagedata_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 966 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 967 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_recipe_qa_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 968 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe fontconfig-2.18.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe fontconfig-2.18.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 970 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 972 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 974 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 975 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_recipe_qa_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 977 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 978 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 979 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_package_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 980 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 981 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/cairo/cairo_1.18.6.bb:do_recipe_qa_setscene)
NOTE: recipe bash-completion-2.19.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 983 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_recipe_qa_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 985 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 986 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpciaccess-0.19-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 987 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 990 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 992 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb:do_recipe_qa_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 994 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 995 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_recipe_qa_setscene)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe cairo-1.18.6-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 996 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_recipe_qa_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libdrm-2.4.134-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 999 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 1001 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1002 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1004 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_packagedata_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_packagedata_setscene: Started
NOTE: recipe fontconfig-2.18.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1005 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe cairo-1.18.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1007 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_recipe_qa_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1008 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1009 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_recipe_qa_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxdamage-1_1.1.7-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1010 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_populate_sysroot_setscene)
NOTE: recipe fontconfig-2.18.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1012 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_recipe_qa_setscene)
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe freetype-2.15.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1013 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/pixman_0.46.4.bb:do_recipe_qa_setscene)
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe freetype-2.15.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1014 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1017 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 1018 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/venus-protocol_1.1.3.bb:do_recipe_qa_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1019 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_recipe_qa_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe pixman-1_0.46.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1020 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1021 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_packagedata_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 1022 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1023 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1024 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1028 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_packagedata_setscene)
NOTE: recipe freetype-2.15.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe venus-protocol-1.1.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1030 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_packagedata_setscene)
NOTE: recipe xrandr-1_1.5.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1031 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1033 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_populate_sysroot_setscene)
NOTE: recipe pixman-1_0.46.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1035 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_recipe_qa_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1036 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_packagedata_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 1037 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_populate_sysroot_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe venus-protocol-1.1.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1039 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_recipe_qa_setscene)
NOTE: recipe xrandr-1_1.5.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxml2-2.15.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1040 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_populate_sysroot_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1042 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/freetype/freetype_2.15.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_packagedata_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1043 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1044 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1045 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1046 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe freetype-2.15.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxext-1_1.3.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1047 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxml2-2.15.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1051 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_recipe_qa_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1054 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_packagedata_setscene)
NOTE: Running setscene task 1055 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1056 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 1057 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 1059 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_packagedata_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe freetype-2.15.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1060 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_recipe_qa_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 1062 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_packagedata_setscene)
NOTE: Running setscene task 1064 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_recipe_qa_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1066 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_recipe_qa_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxml2-2.15.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1068 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_populate_sysroot_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_packagedata_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1069 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_recipe_qa_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1070 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1071 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxrender-1_0.9.13-r0: task do_recipe_qa_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1074 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_packagedata_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1076 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1077 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_packagedata_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1079 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1082 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1083 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_populate_sysroot_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1085 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1086 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1088 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_recipe_qa_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1089 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1090 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1093 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_recipe_qa_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1095 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 1096 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 1097 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1098 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_packagedata_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1100 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1101 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1102 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1103 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1104 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1105 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1106 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1108 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1109 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1110 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_populate_sysroot_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1111 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_populate_sysroot_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1113 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1114 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1116 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1119 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 1120 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1121 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1122 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1123 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1124 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1125 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_packagedata_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1126 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1128 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1130 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1131 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_populate_sysroot_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1132 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1133 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1134 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1135 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1139 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 1141 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_packagedata_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1142 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1143 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1146 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_recipe_qa_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1147 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1148 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_recipe_qa_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1149 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1150 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1152 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_packagedata_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1153 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_populate_sysroot_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1154 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_packagedata_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1157 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1159 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1162 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1164 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1165 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1168 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_packagedata_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1169 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1171 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1172 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1176 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1177 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1178 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1179 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1181 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1186 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_recipe_qa_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1187 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1189 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1190 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1193 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1194 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1196 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1199 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1201 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1202 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1203 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1205 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1207 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1209 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe bash-completion-2.19.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1211 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package_setscene)
NOTE: recipe bash-completion-2.19.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1080 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1214 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_recipe_qa_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1216 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_package_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running task 1272 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: Running task 1273 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1319 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_fetch)
NOTE: Running task 1326 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_fetch)
NOTE: Running task 1381 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe libpam-1.7.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libdaemon-0.14-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running task 1503 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe libdaemon-0.14-r0: task do_fetch: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_fetch: Started
NOTE: recipe lua-5.5.1-r0: task do_fetch: Started
NOTE: Running task 1545 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_unpack)
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe lua-5.5.1-r0: task do_fetch: Succeeded
NOTE: Running task 1705 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_unpack)
NOTE: recipe libdaemon-0.14-r0: task do_unpack: Started
NOTE: Running task 1729 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_fetch)
NOTE: Running task 1749 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_recipe_qa)
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_unpack: Succeeded
NOTE: Running task 1787 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: Running task 1788 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_patch)
NOTE: Running task 1801 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_write_config)
NOTE: Running task 1823 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_write_config)
NOTE: recipe lua-5.5.1-r0: task do_unpack: Started
NOTE: Running task 1913 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_fetch)
NOTE: Running task 1922 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_create_recipe_spdx)
NOTE: recipe pipewire-1.6.12-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_recipe_qa: Started
NOTE: Running task 1959 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_create_recipe_spdx)
NOTE: recipe lua-5.5.1-r0: task do_unpack: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_patch: Started
NOTE: Running task 1972 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_patch)
NOTE: recipe pipewire-1.6.12-r0: task do_write_config: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_write_config: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: recipe make-4.4.1-r0: task do_fetch: Started
NOTE: recipe libdaemon-0.14-r0: task do_create_recipe_spdx: Started
NOTE: Running task 1973 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe pipewire-1.6.12-r0: task do_write_config: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_write_config: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_patch: Started
NOTE: recipe make-4.4.1-r0: task do_fetch: Succeeded
NOTE: Running task 1974 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_unpack)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe libdaemon-0.14-r0: task do_patch: Succeeded
NOTE: Running task 1975 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_deploy_source_date_epoch)
NOTE: recipe wireplumber-0.5.21-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1976 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_fetch)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: recipe make-4.4.1-r0: task do_unpack: Started
NOTE: recipe lua-5.5.1-r0: task do_patch: Succeeded
NOTE: Running task 1977 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: Running task 1978 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_deploy_source_date_epoch)
NOTE: recipe pipewire-1.6.12-r0: task do_fetch: Succeeded
NOTE: Running task 1979 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_unpack)
NOTE: recipe libdaemon-0.14-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe make-4.4.1-r0: task do_unpack: Succeeded
NOTE: Running task 1980 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_patch)
NOTE: recipe bash-completion-2.19.0-r0: task do_package_setscene: Succeeded
NOTE: recipe wireplumber-0.5.21-r0: task do_fetch: Started
NOTE: Running setscene task 1217 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 1218 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1219 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: recipe lua-5.5.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe pipewire-1.6.12-r0: task do_unpack: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_patch: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 1220 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_recipe_qa_setscene)
NOTE: recipe libdaemon-0.14-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_create_recipe_spdx: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_deploy_source_date_epoch unihash changed to 472846ca1d36a094ab4680f0600b1c2bfc25b366db3ec6093a02a8c341d332ff
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe wireplumber-0.5.21-r0: task do_fetch: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_recipe_qa_setscene: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_deploy_source_date_epoch unihash changed to add5f815fb8417689f24e0b72e29a4cdf19062f7e14f741d680b47092d52c3f0
NOTE: recipe make-4.4.1-r0: task do_patch: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1212 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1213 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 1225 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running task 1986 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_unpack)
NOTE: Running task 1987 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_create_recipe_spdx)
NOTE: Running task 1988 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_deploy_source_date_epoch)
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: Running task 1989 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: Running task 1990 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_unpack: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_create_recipe_spdx: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1227 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe avahi-0.9~rc5-r0: task do_fetch: Succeeded
NOTE: Running task 1996 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_unpack)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_unpack: Started
NOTE: recipe make-4.4.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_deploy_source_date_epoch unihash changed to 9065b99eef1299eafcace9d93146c25343890bee727624c09df4ce1efc35d41d
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1229 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: recipe avahi-0.9~rc5-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running setscene task 1230 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: Running setscene task 1231 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running task 1997 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_create_recipe_spdx)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1232 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1233 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe pipewire-1.6.12-r0: task do_unpack: Succeeded
NOTE: Running task 1998 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_patch)
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe pipewire-1.6.12-r0: task do_create_recipe_spdx: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe pipewire-1.6.12-r0: task do_patch: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1238 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1240 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_unpack: Succeeded
NOTE: Running task 2001 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_patch)
NOTE: recipe pipewire-1.6.12-r0: task do_patch: Succeeded
NOTE: Running task 2002 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_deploy_source_date_epoch)
NOTE: recipe pipewire-1.6.12-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 2003 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_create_recipe_spdx)
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe wireplumber-0.5.21-r0: task do_patch: Started
NOTE: recipe pipewire-1.6.12-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1241 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1243 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1244 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1247 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: recipe wireplumber-0.5.21-r0: task do_create_recipe_spdx: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_patch: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 2017 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_deploy_source_date_epoch)
NOTE: recipe avahi-0.9~rc5-r0: task do_unpack: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 2019 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_patch)
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe wireplumber-0.5.21-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe pipewire-1.6.12-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_patch: Started
NOTE: Running setscene task 1251 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_deploy_source_date_epoch unihash changed to 06ea2102b57e27ae35b6cfcdb882e8cff5fe9dad670123bd72112cc193626fe5
NOTE: recipe wireplumber-0.5.21-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1246 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1255 of 1255 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_patch: Succeeded
NOTE: Running task 2038 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_deploy_source_date_epoch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe avahi-0.9~rc5-r0: task do_deploy_source_date_epoch: Started
NOTE: Running task 2486 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2525 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2764 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb:do_packagedata)
NOTE: Running task 2858 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe libdaemon-0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2881 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package_write_ipk)
NOTE: Running task 2882 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package_write_deb)
NOTE: recipe lua-5.5.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 2883 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package_write_rpm)
NOTE: Running task 2884 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package_qa)
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_packagedata: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe make-4.4.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_package_write_ipk: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_deploy_source_date_epoch unihash changed to 6d6065037e3b7f3d6d0986aeb9943bb33faa0b5f74189ac8f3825c72cef47a58
NOTE: recipe lua-5.5.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_package_write_deb: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_package_write_rpm: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_package_qa: Started
NOTE: Setscene tasks completed
NOTE: Running task 2885 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_configure)
NOTE: recipe libdaemon-0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2886 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_configure)
NOTE: recipe lua-5.5.1-r0: task do_configure: Started
NOTE: recipe make-4.4.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2887 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_configure)
NOTE: recipe libdaemon-0.14-r0: task do_configure: Started
NOTE: recipe lua-5.5.1-r0: task do_configure: Succeeded
NOTE: recipe make-4.4.1-r0: task do_configure: Started
NOTE: Running task 2888 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_configure_ptest_base)
NOTE: recipe lua-5.5.1-r0: task do_configure_ptest_base: Started
NOTE: recipe lua-5.5.1-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2889 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_compile)
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: recipe gstreamer1.0-1.28.9-r0: task do_packagedata: Succeeded
NOTE: Running task 2890 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe lua-5.5.1-r0: task do_compile: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: Setscene tasks completed
NOTE: Running task 2900 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_package_write_ipk: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package_write_ipk unihash changed to 46ebc732a9b5a30f00352d0eb5ed845293f64e62469f7e98f822a2ad37163585
NOTE: recipe bash-completion-2.19.0-r0: task do_package_write_deb: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package_qa unihash changed to eb7c27bf0ce4ead96d6c85d6a9722403da7df4debe2865b15debb798f4219dbf
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package_write_deb unihash changed to 893776d2b2a84b34878beb96fdbf842a3398c2c91887f2f7ba0e97060c041efa
NOTE: recipe lua-5.5.1-r0: task do_compile: Succeeded
NOTE: Running task 2909 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_compile_ptest_base)
NOTE: recipe lua-5.5.1-r0: task do_compile_ptest_base: Started
NOTE: recipe lua-5.5.1-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2910 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_install)
NOTE: recipe lua-5.5.1-r0: task do_install: Started
NOTE: recipe lua-5.5.1-r0: task do_install: Succeeded
NOTE: Running task 2911 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_install_ptest_base)
NOTE: recipe bash-completion-2.19.0-r0: task do_package_write_rpm: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_install_ptest_base: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package_write_rpm unihash changed to ee709b9660c2c71550b4eab7af438ce5a719ea26a3fcbe5e562bf88c9a061384
NOTE: recipe lua-5.5.1-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2912 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_populate_sysroot)
NOTE: Running task 2913 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_package)
NOTE: recipe lua-5.5.1-r0: task do_populate_sysroot: Started
NOTE: recipe lua-5.5.1-r0: task do_package: Started
NOTE: recipe lua-5.5.1-r0: task do_populate_sysroot: Succeeded
NOTE: recipe lua-5.5.1-r0: task do_package: Succeeded
NOTE: Running task 2914 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_packagedata)
NOTE: recipe lua-5.5.1-r0: task do_packagedata: Started
NOTE: recipe lua-5.5.1-r0: task do_packagedata: Succeeded
NOTE: Running task 2915 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/lua/lua_5.5.1.bb:do_create_spdx)
NOTE: recipe lua-5.5.1-r0: task do_create_spdx: Started
NOTE: recipe lua-5.5.1-r0: task do_create_spdx: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_configure: Succeeded
NOTE: Running task 2916 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_compile)
NOTE: recipe libdaemon-0.14-r0: task do_compile: Started
NOTE: recipe make-4.4.1-r0: task do_configure: Succeeded
NOTE: Running task 2917 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_compile)
NOTE: recipe make-4.4.1-r0: task do_compile: Started
NOTE: recipe libdaemon-0.14-r0: task do_compile: Succeeded
NOTE: Running task 2918 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_install)
NOTE: recipe libdaemon-0.14-r0: task do_install: Started
NOTE: recipe libdaemon-0.14-r0: task do_install: Succeeded
NOTE: Running task 2919 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_populate_sysroot)
NOTE: Running task 2920 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_package)
NOTE: recipe libdaemon-0.14-r0: task do_populate_sysroot: Started
NOTE: recipe libdaemon-0.14-r0: task do_package: Started
NOTE: recipe libdaemon-0.14-r0: task do_populate_sysroot: Succeeded
NOTE: recipe make-4.4.1-r0: task do_compile: Succeeded
NOTE: Running task 2921 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_install)
NOTE: Running task 2922 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_prepare_recipe_sysroot)
NOTE: recipe make-4.4.1-r0: task do_install: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe make-4.4.1-r0: task do_install: Succeeded
NOTE: Running task 2923 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package)
NOTE: recipe make-4.4.1-r0: task do_package: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2924 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_configure)
NOTE: recipe avahi-0.9~rc5-r0: task do_configure: Started
NOTE: recipe libdaemon-0.14-r0: task do_package: Succeeded
NOTE: Running task 2925 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_packagedata)
NOTE: recipe libdaemon-0.14-r0: task do_packagedata: Started
NOTE: recipe libdaemon-0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_packagedata unihash changed to 8bc2b59e72b4cf77ef21425701ff5f4564180c201485ad5a5fa6a1352b4a2a8f
NOTE: Setscene tasks completed
NOTE: Running task 2926 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_create_spdx)
NOTE: recipe libdaemon-0.14-r0: task do_create_spdx: Started
NOTE: recipe libdaemon-0.14-r0: task do_create_spdx: Succeeded
NOTE: recipe make-4.4.1-r0: task do_package: Succeeded
NOTE: Running task 2927 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_packagedata)
NOTE: recipe make-4.4.1-r0: task do_packagedata: Started
NOTE: recipe make-4.4.1-r0: task do_packagedata: Succeeded
NOTE: Running task 2928 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_package_write_ipk)
NOTE: Running task 2929 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_package_write_deb)
NOTE: Running task 2930 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_package_write_rpm)
NOTE: Running task 2931 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_package_qa)
NOTE: recipe dbus-1.16.4-r0: task do_package_write_ipk: Started
NOTE: recipe dbus-1.16.4-r0: task do_package_write_deb: Started
NOTE: recipe dbus-1.16.4-r0: task do_package_write_rpm: Started
NOTE: recipe dbus-1.16.4-r0: task do_package_qa: Started
NOTE: recipe dbus-1.16.4-r0: task do_package_write_ipk: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_package_qa: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_package_write_rpm: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_package_write_deb: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2932 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_configure_ptest_base)
NOTE: recipe avahi-0.9~rc5-r0: task do_configure_ptest_base: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2933 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_compile)
NOTE: recipe avahi-0.9~rc5-r0: task do_compile: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_compile: Succeeded
NOTE: Running task 2934 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_compile_ptest_base)
NOTE: recipe avahi-0.9~rc5-r0: task do_compile_ptest_base: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2935 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_install)
NOTE: recipe avahi-0.9~rc5-r0: task do_install: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_install: Succeeded
NOTE: Running task 2936 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_install_ptest_base)
NOTE: recipe avahi-0.9~rc5-r0: task do_install_ptest_base: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2937 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_populate_sysroot)
NOTE: Running task 2938 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_package)
NOTE: recipe avahi-0.9~rc5-r0: task do_populate_sysroot: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_package: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2939 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_prepare_recipe_sysroot)
NOTE: recipe pipewire-1.6.12-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe pipewire-1.6.12-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2940 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_configure)
NOTE: recipe pipewire-1.6.12-r0: task do_configure: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_package: Succeeded
NOTE: Running task 2941 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_packagedata)
NOTE: recipe avahi-0.9~rc5-r0: task do_packagedata: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_packagedata: Succeeded
NOTE: Running task 2942 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_create_spdx)
NOTE: recipe avahi-0.9~rc5-r0: task do_create_spdx: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_create_spdx: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_configure: Succeeded
NOTE: Running task 2943 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_compile)
NOTE: recipe pipewire-1.6.12-r0: task do_compile: Started
NOTE: recipe pipewire-1.6.12-r0: task do_compile: Succeeded
NOTE: Running task 2944 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_install)
NOTE: recipe pipewire-1.6.12-r0: task do_install: Started
NOTE: recipe pipewire-1.6.12-r0: task do_install: Succeeded
NOTE: Running task 2945 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_populate_sysroot)
NOTE: Running task 2946 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package)
NOTE: recipe pipewire-1.6.12-r0: task do_populate_sysroot: Started
NOTE: recipe pipewire-1.6.12-r0: task do_package: Started
NOTE: recipe pipewire-1.6.12-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2947 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_prepare_recipe_sysroot)
NOTE: recipe wireplumber-0.5.21-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2948 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_configure)
NOTE: recipe wireplumber-0.5.21-r0: task do_configure: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_configure: Succeeded
NOTE: Running task 2949 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_configure_ptest_base)
NOTE: recipe wireplumber-0.5.21-r0: task do_configure_ptest_base: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2950 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_compile)
NOTE: recipe wireplumber-0.5.21-r0: task do_compile: Started
NOTE: recipe pipewire-1.6.12-r0: task do_package: Succeeded
NOTE: Running task 2951 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_packagedata)
NOTE: recipe pipewire-1.6.12-r0: task do_packagedata: Started
NOTE: recipe pipewire-1.6.12-r0: task do_packagedata: Succeeded
NOTE: Running task 2952 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_create_spdx)
NOTE: recipe pipewire-1.6.12-r0: task do_create_spdx: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_compile: Succeeded
NOTE: Running task 2953 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_compile_ptest_base)
NOTE: recipe wireplumber-0.5.21-r0: task do_compile_ptest_base: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2954 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_install)
NOTE: recipe wireplumber-0.5.21-r0: task do_install: Started
NOTE: recipe pipewire-1.6.12-r0: task do_create_spdx: Succeeded
NOTE: recipe wireplumber-0.5.21-r0: task do_install: Succeeded
NOTE: Running task 2955 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_install_ptest_base)
NOTE: recipe wireplumber-0.5.21-r0: task do_install_ptest_base: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2956 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_package)
NOTE: Running task 2957 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_populate_sysroot)
NOTE: recipe wireplumber-0.5.21-r0: task do_package: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_populate_sysroot: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_populate_sysroot: Succeeded
NOTE: recipe wireplumber-0.5.21-r0: task do_package: Succeeded
NOTE: Running task 2958 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_packagedata)
NOTE: recipe wireplumber-0.5.21-r0: task do_packagedata: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_packagedata: Succeeded
NOTE: Running task 2959 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_create_spdx)
NOTE: Running task 2960 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package_write_ipk)
NOTE: Running task 2961 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package_write_deb)
NOTE: Running task 2962 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package_write_rpm)
NOTE: Running task 2963 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package_qa)
NOTE: recipe wireplumber-0.5.21-r0: task do_create_spdx: Started
NOTE: Running task 2964 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_package_write_ipk)
NOTE: Running task 2965 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_package_write_deb)
NOTE: Running task 2966 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_package_write_rpm)
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_ipk: Started
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_deb: Started
NOTE: Running task 2967 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_package_qa)
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_rpm: Started
NOTE: recipe pipewire-1.6.12-r0: task do_package_qa: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_package_write_ipk: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_package_write_deb: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_package_write_rpm: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_package_qa: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_create_spdx: Succeeded
NOTE: Running task 2968 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_create_package_spdx)
NOTE: recipe wireplumber-0.5.21-r0: task do_create_package_spdx: Started
NOTE: recipe wireplumber-0.5.21-r0: task do_package_write_ipk: Succeeded
NOTE: recipe wireplumber-0.5.21-r0: task do_package_write_rpm: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_ipk: Succeeded
NOTE: recipe wireplumber-0.5.21-r0: task do_create_package_spdx: Succeeded
NOTE: recipe wireplumber-0.5.21-r0: task do_package_qa: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_rpm: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb:do_package_qa unihash changed to 8a709eafa3a5a91f1cf4e95ad7066ba332ece3f3fbe40d59ab75201e3509abbb
NOTE: recipe wireplumber-0.5.21-r0: task do_package_write_deb: Succeeded
NOTE: recipe pipewire-1.6.12-r0: task do_package_write_deb: Succeeded
NOTE: Running noexec task 2969 of 2969 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb:do_build)
NOTE: Tasks Summary: Attempted 2969 tasks of which 2852 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 55 ERROR messages, returning a non-zero exit code.
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-src went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-dbg went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-ptest went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-staticdev went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-dev went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-doc went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-af went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-ar went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-ast went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-az went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-be went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-bg went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-ca went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-cs went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-da went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-de went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-el went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-en-gb went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-eo went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-es went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-eu went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-fi went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-fr went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-fur went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-gl went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-hr went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-hu went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-id went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-it went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-ja went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-ka went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-kk went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-ko went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-lt went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-lv went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-nb went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-nl went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-pl went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-pt-br went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-ro went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-ru went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-rw went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-sk went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-sl went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-sq went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-sr went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-sv went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-tr went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-uk went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-vi went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-zh-cn went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-locale-zh-tw went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0 went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: QA Issue: Package version for package gstreamer1.0-bash-completion went backwards which would break package feeds (from 0:1.28.10-r0 to 0:1.28.9-r0) [version-going-backwards]
ERROR: gstreamer1.0-1.28.9-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============1137295191196686937==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/wireplumber: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber: SRC_URI changed from "git://gitlab.freedesktop.org/pipewire/wireplumber.git;branch=0.5;protocol=https;tag=0.5.20 file://run-ptest file://90-OE-disable-session-dbus-dependent-features.lua" to "git://gitlab.freedesktop.org/pipewire/wireplumber.git;branch=0.5;protocol=https;tag=0.5.21 file://run-ptest file://90-OE-disable-session-dbus-dependent-features.lua"
packages/x86-64-v3-poky-linux/wireplumber: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/libwireplumber: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/libwireplumber: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/libwireplumber: FILELIST: removed "/usr/lib/libwireplumber-0.5.so.0.520.0", added "/usr/lib/libwireplumber-0.5.so.0.521.0"
Changes to packages/x86-64-v3-poky-linux/wireplumber (sysroot):
  /usr/lib/libwireplumber-0.5.so.0 changed symlink target from libwireplumber-0.5.so.0.520.0 to libwireplumber-0.5.so.0.521.0
  /usr/lib/libwireplumber-0.5.so.0.520.0 moved to /usr/lib/libwireplumber-0.5.so.0.521.0
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-bash-completion: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-bash-completion: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dbg: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dbg: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dbg: FILELIST: removed "/usr/lib/.debug/libwireplumber-0.5.so.0.520.0", added "/usr/lib/.debug/libwireplumber-0.5.so.0.521.0"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-default-config: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-default-config: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dev: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-dev: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-doc: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-doc: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-af: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-af: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-as: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-as: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-be: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-be: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-bg: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-bg: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-bn-in: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-bn-in: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ca: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ca: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-cs: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-cs: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-da: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-da: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-de-ch: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-de-ch: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-de: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-de: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-el: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-el: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-eo: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-eo: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-es: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-es: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fa: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fa: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fi: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fi: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fr: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-fr: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-gl: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-gl: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-gu: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-gu: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-he: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-he: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hi: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hi: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hr: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hr: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hu: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-hu: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-id: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-id: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-it: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-it: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ja: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ja: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ka: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ka: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-kk: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-kk: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-kn: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-kn: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ko: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ko: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-lt: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-lt: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ml: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ml: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-mr: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-mr: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-my: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-my: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nb: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nb: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nl: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nl: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nn: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-nn: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-oc: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-oc: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-or: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-or: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pa: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pa: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pl: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pl: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pt-br: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pt-br: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pt: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-pt: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ro: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ro: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ru: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ru: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-si: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-si: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sk: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sk: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sl: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sl: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sr+latin: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sr+latin: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sr: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sr: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sv: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-sv: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ta: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-ta: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-te: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-te: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-tr: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-tr: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-uk: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-uk: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-zh-cn: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-zh-cn: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-zh-tw: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-locale-zh-tw: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-dbus-connection: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-dbus-connection: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-default-nodes-api: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-default-nodes-api: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-file-monitor-api: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-file-monitor-api: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-log-settings: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-log-settings: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-logind: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-logind: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-lua-scripting: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-lua-scripting: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-meta: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-meta: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-mixer-api: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-mixer-api: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-modem-manager: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-modem-manager: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-mpris: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-mpris: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-notifications-api: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-notifications-api: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-portal-permissionstore: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-portal-permissionstore: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-reserve-device: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-reserve-device: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-settings: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-settings: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-audio-adapter: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-audio-adapter: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-node: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-node: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-standard-link: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-si-standard-link: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-standard-event-source: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules-standard-event-source: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-modules: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-ptest: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-ptest: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-scripts: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-scripts: PKGSIZE changed from 366422 to 366128 (-0%)
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-scripts: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-src: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-src: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-src: FILELIST: directory renamed /usr/src/debug/wireplumber/0.5.20/modules/module-reserve-device -> /usr/src/debug/wireplumber/0.5.21/modules/module-reserve-device, directory renamed /usr/src/debug/wireplumber/0.5.20/src -> /usr/src/debug/wireplumber/0.5.21/src, directory renamed /usr/src/debug/wireplumber/0.5.20/tests/modules -> /usr/src/debug/wireplumber/0.5.21/tests/modules, directory renamed /usr/src/debug/wireplumber/0.5.20/modules/module-lua-scripting/api -> /usr/src/debug/wireplumber/0.5.21/modules/module-lua-scripting/api, directory renamed /usr/src/debug/wireplumber/0.5.20/modules/module-lua-scripting -> /usr/src/debug/wireplumber/0.5.21/modules/module-lua-scripting, directory renamed /usr/src/debug/wireplumber/0.5.20/lib/wp/private -> /usr/src/debug/wireplumber/0.5.21/lib/wp/private, directory renamed /usr/src/debug/wireplumber/0.5.20/tests/common -> /usr/src/debug/wireplumber/0.5.21/tests/common, directory renamed /usr/
 src/debug/wireplumber/0.5.20/tests/wplua -> /usr/src/debug/wireplumber/0.5.21/tests/wplua, directory renamed /usr/src/debug/wireplumber/0.5.20/tests -> /usr/src/debug/wireplumber/0.5.21/tests, directory renamed /usr/src/debug/wireplumber/0.5.20/modules/module-lua-scripting/wplua -> /usr/src/debug/wireplumber/0.5.21/modules/module-lua-scripting/wplua, directory renamed /usr/src/debug/wireplumber/0.5.20/lib/wp -> /usr/src/debug/wireplumber/0.5.21/lib/wp, directory renamed /usr/src/debug/wireplumber/0.5.20/tests/wp -> /usr/src/debug/wireplumber/0.5.21/tests/wp, directory renamed /usr/src/debug/wireplumber/0.5.20/src/tools -> /usr/src/debug/wireplumber/0.5.21/src/tools, directory renamed /usr/src/debug/wireplumber/0.5.20/modules -> /usr/src/debug/wireplumber/0.5.21/modules
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-staticdev: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber-staticdev: PKGV changed from 0.5.20 [default] to 0.5.21 [default]
packages/x86-64-v3-poky-linux/wireplumber/wireplumber: PV changed from "0.5.20" to "0.5.21"
packages/x86-64-v3-poky-linux/wireplumber/wireplumber: PKGV changed from 0.5.20 [default] to 0.5.21 [default]

--===============1137295191196686937==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/wireplumber/libwireplumber: FILELIST: removed "/usr/lib/libwireplumber-0.5.so.0.520.0", added "/usr/lib/libwireplumber-0.5.so.0.521.0"
Changes to packages/x86-64-v3-poky-linux/wireplumber (sysroot):
  /usr/lib/libwireplumber-0.5.so.0 changed symlink target from libwireplumber-0.5.so.0.520.0 to libwireplumber-0.5.so.0.521.0
  /usr/lib/libwireplumber-0.5.so.0.520.0 moved to /usr/lib/libwireplumber-0.5.so.0.521.0

--===============1137295191196686937==--

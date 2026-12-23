Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14236.1798044375068858066
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=fz6cd2Ux;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=MfK50qyD;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a2a3cbd5c4-9251b390-285a-494f-b3e4-129f1f1c5acf-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044374;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=L1TDpozywNoS/UeqiixtL2iWZNKQg2albzs1XwCKTR0=;
	b=fz6cd2Ux4CQLa1oFADTSaIudI8PfOnLaEKXjqbjrSKvvuZcn3VIKYnRTiyQeGubd
	HytVl90BVfkzu7hdewTJaPpMzv4DfusASiQVeIu2fIvbGYoxN1ZISadetSBzRq4ISfK
	szrTPVUYrYg0wZaBqd5HsucolnhCaYk9SH8c3DsM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044374;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=L1TDpozywNoS/UeqiixtL2iWZNKQg2albzs1XwCKTR0=;
	b=MfK50qyDERFcQ5Dv/jaiDTqcRAVBXPYiFjjKbrOzqr/V8FnlPB5Mt/pH5J8pqEoa
	RX1dGQSl+sWpXCK9ISFo9IhI0y8lTJzCcmUj1LHIwRSFBHlMhEhc475BDTASrx6AG5W
	KvPA4GhGLVblPGFD8+4LQ8mRtN0dh8tTppFmRoxA=
Content-Type: multipart/mixed; boundary="===============5833118546355733730=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] screen: upgrading to 5.0.4 SUCCEEDED
Message-ID: <010101a2a3cbd5c4-9251b390-285a-494f-b3e4-129f1f1c5acf-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:14 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253624

--===============5833118546355733730==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *screen* to *5.0.4* has Succeeded.

Next steps:
    - apply the patch: git am 0001-screen-upgrade-5.0.3-5.0.4.patch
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
From 3764c5d1862519ff466b69f7c4f10b80f9395316 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 23 Dec 2026 16:37:59 +0000
Subject: [PATCH] screen: upgrade 5.0.3 -> 5.0.4

Version 5.0.4 (22/12/26):
---
 .../screen/{screen_5.0.3.bb => screen_5.0.4.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/screen/{screen_5.0.3.bb => screen_5.0.4.bb} (95%)

diff --git a/meta/recipes-extended/screen/screen_5.0.3.bb b/meta/recipes-extended/screen/screen_5.0.4.bb
similarity index 95%
rename from meta/recipes-extended/screen/screen_5.0.3.bb
rename to meta/recipes-extended/screen/screen_5.0.4.bb
index b9831cafae..4278ff50d0 100644
--- a/meta/recipes-extended/screen/screen_5.0.3.bb
+++ b/meta/recipes-extended/screen/screen_5.0.4.bb
@@ -20,7 +20,7 @@ SRC_URI = "${GNU_MIRROR}/screen/screen-${PV}.tar.gz \
            ${@bb.utils.contains('DISTRO_FEATURES', 'pam', 'file://screen.pam', '', d)} \
            "
 
-SRC_URI[sha256sum] = "941c98ffecdca4bff4bbd1cd6f08fbd18967353affc46521040a999dafbd39a2"
+SRC_URI[sha256sum] = "8abd465f20e7f5e0eb506557bfdb8f9dea411667a34403aad20b6391c718aa21"
 
 inherit autotools-brokensep texinfo
 
-- 
2.47.1


--===============5833118546355733730==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-screen-upgrade-5.0.3-5.0.4.patch"

RnJvbSAzNzY0YzVkMTg2MjUxOWZmNDY2YjY5ZjdjNGYxMGI4MGY5Mzk1MzE2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTY6Mzc6NTkgKzAwMDAKU3ViamVjdDogW1BBVENIXSBz
Y3JlZW46IHVwZ3JhZGUgNS4wLjMgLT4gNS4wLjQKClZlcnNpb24gNS4wLjQgKDIyLzEyLzI2KToK
LS0tCiAuLi4vc2NyZWVuL3tzY3JlZW5fNS4wLjMuYmIgPT4gc2NyZWVuXzUuMC40LmJifSAgICAg
ICAgICAgICAgICAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvc2NyZWVuL3tzY3JlZW5fNS4w
LjMuYmIgPT4gc2NyZWVuXzUuMC40LmJifSAoOTUlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBl
cy1leHRlbmRlZC9zY3JlZW4vc2NyZWVuXzUuMC4zLmJiIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVk
L3NjcmVlbi9zY3JlZW5fNS4wLjQuYmIKc2ltaWxhcml0eSBpbmRleCA5NSUKcmVuYW1lIGZyb20g
bWV0YS9yZWNpcGVzLWV4dGVuZGVkL3NjcmVlbi9zY3JlZW5fNS4wLjMuYmIKcmVuYW1lIHRvIG1l
dGEvcmVjaXBlcy1leHRlbmRlZC9zY3JlZW4vc2NyZWVuXzUuMC40LmJiCmluZGV4IGI5ODMxY2Fm
YWUuLjQyNzhmZjUwZDAgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1leHRlbmRlZC9zY3JlZW4v
c2NyZWVuXzUuMC4zLmJiCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9zY3JlZW4vc2NyZWVu
XzUuMC40LmJiCkBAIC0yMCw3ICsyMCw3IEBAIFNSQ19VUkkgPSAiJHtHTlVfTUlSUk9SfS9zY3Jl
ZW4vc2NyZWVuLSR7UFZ9LnRhci5neiBcCiAgICAgICAgICAgICR7QGJiLnV0aWxzLmNvbnRhaW5z
KCdESVNUUk9fRkVBVFVSRVMnLCAncGFtJywgJ2ZpbGU6Ly9zY3JlZW4ucGFtJywgJycsIGQpfSBc
CiAgICAgICAgICAgICIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjk0MWM5OGZmZWNkY2E0YmZm
NGJiZDFjZDZmMDhmYmQxODk2NzM1M2FmZmM0NjUyMTA0MGE5OTlkYWZiZDM5YTIiCitTUkNfVVJJ
W3NoYTI1NnN1bV0gPSAiOGFiZDQ2NWYyMGU3ZjVlMGViNTA2NTU3YmZkYjhmOWRlYTQxMTY2N2Ez
NDQwM2FhZDIwYjYzOTFjNzE4YWEyMSIKIAogaW5oZXJpdCBhdXRvdG9vbHMtYnJva2Vuc2VwIHRl
eGluZm8KIAotLSAKMi40Ny4xCgo=

--===============5833118546355733730==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/screen/screen: FILELIST: removed "/usr/bin/screen-5.0.3", added "/usr/bin/screen-5.0.4"

--===============5833118546355733730==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="screen-changelog.txt"

Version 5.0.4 (22/12/26):

--===============5833118546355733730==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/screen: PV changed from "5.0.3" to "5.0.4"
packages/x86-64-v3-poky-linux/screen: SRC_URI changed from "https://ftpmirror.gnu.org//screen/screen-5.0.3.tar.gz file://screen.pam" to "https://ftpmirror.gnu.org//screen/screen-5.0.4.tar.gz file://screen.pam"
packages/x86-64-v3-poky-linux/screen: PKGV changed from 5.0.3 [default] to 5.0.4 [default]
packages/x86-64-v3-poky-linux/screen/screen-dbg: PV changed from "5.0.3" to "5.0.4"
packages/x86-64-v3-poky-linux/screen/screen-dbg: FILELIST: removed "/usr/bin/.debug/screen-5.0.3", added "/usr/bin/.debug/screen-5.0.4"
packages/x86-64-v3-poky-linux/screen/screen-dbg: PKGV changed from 5.0.3 [default] to 5.0.4 [default]
packages/x86-64-v3-poky-linux/screen/screen-dbg: PKGSIZE changed from 1375192 to 1385640 (+1%)
packages/x86-64-v3-poky-linux/screen/screen-dev: PV changed from "5.0.3" to "5.0.4"
packages/x86-64-v3-poky-linux/screen/screen-dev: PKGV changed from 5.0.3 [default] to 5.0.4 [default]
packages/x86-64-v3-poky-linux/screen/screen-doc: PV changed from "5.0.3" to "5.0.4"
packages/x86-64-v3-poky-linux/screen/screen-doc: PKGV changed from 5.0.3 [default] to 5.0.4 [default]
packages/x86-64-v3-poky-linux/screen/screen-doc: PKGSIZE changed from 166062 to 166836 (+0%)
packages/x86-64-v3-poky-linux/screen/screen-locale: PV changed from "5.0.3" to "5.0.4"
packages/x86-64-v3-poky-linux/screen/screen-locale: PKGV changed from 5.0.3 [default] to 5.0.4 [default]
packages/x86-64-v3-poky-linux/screen/screen-src: PV changed from "5.0.3" to "5.0.4"
packages/x86-64-v3-poky-linux/screen/screen-src: FILELIST: removed "/usr/src/debug/screen/5.0.3/encoding.h /usr/src/debug/screen/5.0.3/winmsg.c /usr/src/debug/screen/5.0.3/viewport.c /usr/src/debug/screen/5.0.3/attacher.c /usr/src/debug/screen/5.0.3/viewport.h /usr/src/debug/screen/5.0.3/winmsg.h /usr/src/debug/screen/5.0.3/encoding.c /usr/src/debug/screen/5.0.3/attacher.h /usr/src/debug/screen/5.0.3/dumptermcap.h /usr/src/debug/screen/5.0.3/winmsgbuf.h /usr/src/debug/screen/5.0.3/list_generic.h /usr/src/debug/screen/5.0.3/canvas.c /usr/src/debug/screen/5.0.3/logfile.c /usr/src/debug/screen/5.0.3/list_display.c /usr/src/debug/screen/5.0.3/list_generic.c /usr/src/debug/screen/5.0.3/list_license.c /usr/src/debug/screen/5.0.3/winmsgbuf.c /usr/src/debug/screen/5.0.3/logfile.h /usr/src/debug/screen/5.0.3/canvas.h /usr/src/debug/screen/5.0.3/screen.h /usr/src/debug/screen/5.0.3/layout.c /usr/src/debug/screen/5.0.3/search.h /usr/src/debug/screen/5.0.3/layout.h /usr/src/debug/screen/5.0.3/sc
 reen.c /usr/src/debug/screen/5.0.3/search.c /usr/src/debug/screen/5.0.3/ansi.h /usr/src/debug/screen/5.0.3/pty.h /usr/src/debug/screen/5.0.3/tty.h /usr/src/debug/screen/5.0.3/winmsgcond.h /usr/src/debug/screen/5.0.3/winmsgcond.c /usr/src/debug/screen/5.0.3/pty.c /usr/src/debug/screen/5.0.3/tty.c /usr/src/debug/screen/5.0.3/term.c /usr/src/debug/screen/5.0.3/list_window.c /usr/src/debug/screen/5.0.3/utmp.c /usr/src/debug/screen/5.0.3/display.h /usr/src/debug/screen/5.0.3/image.h /usr/src/debug/screen/5.0.3/fileio.h /usr/src/debug/screen/5.0.3/sched.h /usr/src/debug/screen/5.0.3/window.h /usr/src/debug/screen/5.0.3/termcap.h /usr/src/debug/screen/5.0.3/kmapdef.h /usr/src/debug/screen/5.0.3/fileio.c /usr/src/debug/screen/5.0.3/display.c /usr/src/debug/screen/5.0.3/termcap.c /usr/src/debug/screen/5.0.3/window.c /usr/src/debug/screen/5.0.3/sched.c /usr/src/debug/screen/5.0.3/layer.c /usr/src/debug/screen/5.0.3/resize.c /usr/src/debug/screen/5.0.3/input.h /usr/src/debug/screen/5.0.3/backt
 ick.c /usr/src/debug/screen/5.0.3/kmapdef.c /usr/src/debug/screen/5.0.3/process.h /usr/src/debug/screen/5.0.3/resize.h /usr/src/debug/screen/5.0.3/socket.c /usr/src/debug/screen/5.0.3/layer.h /usr/src/debug/screen/5.0.3/socket.h /usr/src/debug/screen/5.0.3/telnet.c /usr/src/debug/screen/5.0.3/misc.h /usr/src/debug/screen/5.0.3/process.c /usr/src/debug/screen/5.0.3/term.h /usr/src/debug/screen/5.0.3/comm.h /usr/src/debug/screen/5.0.3/backtick.h /usr/src/debug/screen/5.0.3/acls.h /usr/src/debug/screen/5.0.3/help.h /usr/src/debug/screen/5.0.3/input.c /usr/src/debug/screen/5.0.3/acls.c /usr/src/debug/screen/5.0.3/ansi.c /usr/src/debug/screen/5.0.3/comm.c /usr/src/debug/screen/5.0.3/help.c /usr/src/debug/screen/5.0.3/mark.h /usr/src/debug/screen/5.0.3/mark.c /usr/src/debug/screen/5.0.3/misc.c", added "/usr/src/debug/screen/5.0.4/encoding.h /usr/src/debug/screen/5.0.4/winmsg.c /usr/src/debug/screen/5.0.4/viewport.c /usr/src/debug/screen/5.0.4/attacher.c /usr/src/debug/screen/5.0.4/viewpor
 t.h /usr/src/debug/screen/5.0.4/winmsg.h /usr/src/debug/screen/5.0.4/encoding.c /usr/src/debug/screen/5.0.4/attacher.h /usr/src/debug/screen/5.0.4/dumptermcap.h /usr/src/debug/screen/5.0.4/winmsgbuf.h /usr/src/debug/screen/5.0.4/list_generic.h /usr/src/debug/screen/5.0.4/nethack.c /usr/src/debug/screen/5.0.4/canvas.c /usr/src/debug/screen/5.0.4/logfile.c /usr/src/debug/screen/5.0.4/list_display.c /usr/src/debug/screen/5.0.4/list_generic.c /usr/src/debug/screen/5.0.4/list_license.c /usr/src/debug/screen/5.0.4/winmsgbuf.c /usr/src/debug/screen/5.0.4/logfile.h /usr/src/debug/screen/5.0.4/canvas.h /usr/src/debug/screen/5.0.4/screen.h /usr/src/debug/screen/5.0.4/layout.c /usr/src/debug/screen/5.0.4/search.h /usr/src/debug/screen/5.0.4/layout.h /usr/src/debug/screen/5.0.4/screen.c /usr/src/debug/screen/5.0.4/search.c /usr/src/debug/screen/5.0.4/pty.h /usr/src/debug/screen/5.0.4/tty.h /usr/src/debug/screen/5.0.4/winmsgcond.h /usr/src/debug/screen/5.0.4/winmsgcond.c /usr/src/debug/screen/5.
 0.4/pty.c /usr/src/debug/screen/5.0.4/tty.c /usr/src/debug/screen/5.0.4/misc.c /usr/src/debug/screen/5.0.4/list_window.c /usr/src/debug/screen/5.0.4/term.c /usr/src/debug/screen/5.0.4/display.h /usr/src/debug/screen/5.0.4/image.h /usr/src/debug/screen/5.0.4/fileio.h /usr/src/debug/screen/5.0.4/sched.h /usr/src/debug/screen/5.0.4/window.h /usr/src/debug/screen/5.0.4/termcap.h /usr/src/debug/screen/5.0.4/kmapdef.h /usr/src/debug/screen/5.0.4/fileio.c /usr/src/debug/screen/5.0.4/mark.h /usr/src/debug/screen/5.0.4/display.c /usr/src/debug/screen/5.0.4/termcap.c /usr/src/debug/screen/5.0.4/window.c /usr/src/debug/screen/5.0.4/sched.c /usr/src/debug/screen/5.0.4/layer.c /usr/src/debug/screen/5.0.4/resize.c /usr/src/debug/screen/5.0.4/input.h /usr/src/debug/screen/5.0.4/backtick.c /usr/src/debug/screen/5.0.4/kmapdef.c /usr/src/debug/screen/5.0.4/process.h /usr/src/debug/screen/5.0.4/resize.h /usr/src/debug/screen/5.0.4/socket.c /usr/src/debug/screen/5.0.4/layer.h /usr/src/debug/screen/5.0.
 4/socket.h /usr/src/debug/screen/5.0.4/telnet.c /usr/src/debug/screen/5.0.4/misc.h /usr/src/debug/screen/5.0.4/process.c /usr/src/debug/screen/5.0.4/term.h /usr/src/debug/screen/5.0.4/comm.h /usr/src/debug/screen/5.0.4/backtick.h /usr/src/debug/screen/5.0.4/utmp.c /usr/src/debug/screen/5.0.4/acls.h /usr/src/debug/screen/5.0.4/help.h /usr/src/debug/screen/5.0.4/input.c /usr/src/debug/screen/5.0.4/acls.c /usr/src/debug/screen/5.0.4/ansi.c /usr/src/debug/screen/5.0.4/comm.c /usr/src/debug/screen/5.0.4/nethack.h /usr/src/debug/screen/5.0.4/help.c /usr/src/debug/screen/5.0.4/mark.c /usr/src/debug/screen/5.0.4/ansi.h"
packages/x86-64-v3-poky-linux/screen/screen-src: PKGV changed from 5.0.3 [default] to 5.0.4 [default]
packages/x86-64-v3-poky-linux/screen/screen-src: PKGSIZE changed from 959727 to 974036 (+1%)
packages/x86-64-v3-poky-linux/screen/screen-staticdev: PV changed from "5.0.3" to "5.0.4"
packages/x86-64-v3-poky-linux/screen/screen-staticdev: PKGV changed from 5.0.3 [default] to 5.0.4 [default]
packages/x86-64-v3-poky-linux/screen/screen: PV changed from "5.0.3" to "5.0.4"
packages/x86-64-v3-poky-linux/screen/screen: FILELIST: removed "/usr/bin/screen-5.0.3", added "/usr/bin/screen-5.0.4"
packages/x86-64-v3-poky-linux/screen/screen: PKGV changed from 5.0.3 [default] to 5.0.4 [default]
packages/x86-64-v3-poky-linux/screen/screen: PKGSIZE changed from 761189 to 777637 (+2%)

--===============5833118546355733730==--

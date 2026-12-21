Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.44513.1797831104280224144
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 21:31:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=SPT0fitL;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=4qy3hSNK;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a29715941a-d5261f64-afd8-4252-b87a-d9a48c603b05-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797831103;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=aCKvnyHAjhaIl+W2hpl83bz2XCDpx0VMhiOSQU0x8Qk=;
	b=SPT0fitL2vTvhGVifwNbVRqdp7NERNQ64OsG1vZ3CJxmtkFVrDrf3PJp9/3tw+iF
	lQoHDX39x22jdiIsdyeJEnLiumU2/xSr75Lz1VcuCET9PTemfXmQCZNmY7iYccblTLX
	RaAPeVepyoarMaBXC0pcVGmvalTNs7F5ldN7gcvw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797831103;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=aCKvnyHAjhaIl+W2hpl83bz2XCDpx0VMhiOSQU0x8Qk=;
	b=4qy3hSNKBZYQ0knOmmPHvNwy8H/tgypRLMt+iCBotcr1cFaRwNLU65TLUdzn33a7
	uvycFy3F1m/w5u7F6p1/5Q4JgLNnWUXyecqdPwYl4bzh0JFb2A++eRlVTdldIWBOmAc
	+RcUN7FYzeI4Q8Q6zkExyJuPcPPu4SmnAzYqKWA8=
Content-Type: multipart/mixed; boundary="===============0440383885104102250=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Markus Volk <f_l_k@t-online.de>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] appstream: upgrading to 1.2.4 SUCCEEDED
Message-ID: <010101a29715941a-d5261f64-afd8-4252-b87a-d9a48c603b05-000000@us-west-2.amazonses.com>
Date: Mon, 21 Dec 2026 05:31:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.21-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 05:31:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253428

--===============0440383885104102250==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *appstream* to *1.2.4* has Succeeded.

Next steps:
    - apply the patch: git am 0001-appstream-upgrade-1.2.3-1.2.4.patch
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
From 5193c0567a4460ab9ff7980f83f0ca22fdbecce4 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Mon, 21 Dec 2026 05:31:37 +0000
Subject: [PATCH] appstream: upgrade 1.2.3 -> 1.2.4

Version 1.2.4
~~~~~~~~~~~~~
Released: 2026-12-20

Features:
Bugfixes:

Contributors:
 Eike Hein, Matthias Klumpp
---
 .../appstream/appstream/0002-Do-not-build-qt-tests.patch        | 2 +-
 ...3-Fix-PACKAGE_PREFIX_DIR-in-qt-cmake-AppStreamQtConfig.patch | 2 +-
 .../appstream/{appstream_1.2.3.bb => appstream_1.2.4.bb}        | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)
 rename meta/recipes-support/appstream/{appstream_1.2.3.bb => appstream_1.2.4.bb} (95%)

diff --git a/meta/recipes-support/appstream/appstream/0002-Do-not-build-qt-tests.patch b/meta/recipes-support/appstream/appstream/0002-Do-not-build-qt-tests.patch
index b1993f58c2..2ac229108b 100644
--- a/meta/recipes-support/appstream/appstream/0002-Do-not-build-qt-tests.patch
+++ b/meta/recipes-support/appstream/appstream/0002-Do-not-build-qt-tests.patch
@@ -1,4 +1,4 @@
-From bdf11270cdd510f119a8be42cad3d417e9aa0072 Mon Sep 17 00:00:00 2001
+From 8a4b20c746f70d43bb76074676bf71522c455f62 Mon Sep 17 00:00:00 2001
 From: Marc Ferland <marc.ferland@sonatest.com>
 Date: Fri, 26 Jul 2024 15:41:00 -0400
 Subject: [PATCH] Do not build qt/tests
diff --git a/meta/recipes-support/appstream/appstream/0003-Fix-PACKAGE_PREFIX_DIR-in-qt-cmake-AppStreamQtConfig.patch b/meta/recipes-support/appstream/appstream/0003-Fix-PACKAGE_PREFIX_DIR-in-qt-cmake-AppStreamQtConfig.patch
index 06196f7639..e927c7c7af 100644
--- a/meta/recipes-support/appstream/appstream/0003-Fix-PACKAGE_PREFIX_DIR-in-qt-cmake-AppStreamQtConfig.patch
+++ b/meta/recipes-support/appstream/appstream/0003-Fix-PACKAGE_PREFIX_DIR-in-qt-cmake-AppStreamQtConfig.patch
@@ -1,4 +1,4 @@
-From 393214ea44d02eb83cb186c3864764206727bd39 Mon Sep 17 00:00:00 2001
+From d46febb59d83d7e74ef378090691b5a9fadc4845 Mon Sep 17 00:00:00 2001
 From: Marc Ferland <marc.ferland@sonatest.com>
 Date: Mon, 29 Jul 2024 09:35:51 -0400
 Subject: [PATCH] Fix PACKAGE_PREFIX_DIR in qt/cmake/AppStreamQtConfig.cmake.in
diff --git a/meta/recipes-support/appstream/appstream_1.2.3.bb b/meta/recipes-support/appstream/appstream_1.2.4.bb
similarity index 95%
rename from meta/recipes-support/appstream/appstream_1.2.3.bb
rename to meta/recipes-support/appstream/appstream_1.2.4.bb
index 0a01c9b11a..21a1e11a32 100644
--- a/meta/recipes-support/appstream/appstream_1.2.3.bb
+++ b/meta/recipes-support/appstream/appstream_1.2.4.bb
@@ -22,7 +22,7 @@ SRC_URI = "https://www.freedesktop.org/software/appstream/releases/AppStream-${P
            file://0002-Do-not-build-qt-tests.patch \
            file://0003-Fix-PACKAGE_PREFIX_DIR-in-qt-cmake-AppStreamQtConfig.patch \
            "
-SRC_URI[sha256sum] = "8daa01a4d66c73f036aa92af9bf76abfe8408eaa76fcda6ca54fa8ef5b93ed17"
+SRC_URI[sha256sum] = "2c47e781e9c51962bb4b37e5f016aa975f39be016d880878c5778215a737e551"
 
 S = "${UNPACKDIR}/AppStream-${PV}"
 
-- 
2.47.1


--===============0440383885104102250==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/appstream/appstream-bash-completion: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-bash-completion: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-dbg: FILELIST: removed "/usr/lib/.debug/libappstream.so.1.2.3", added "/usr/lib/.debug/libappstream.so.1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-dbg: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-dbg: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-dbg: PKGSIZE changed from 2944888 to 2974672 (+1%)
packages/x86-64-v3-poky-linux/appstream/appstream-dev: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-dev: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-dev: PKGSIZE changed from 1375289 to 1380001 (+0%)
packages/x86-64-v3-poky-linux/appstream/appstream-doc: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-doc: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-doc: PKGSIZE changed from 2853395 to 2854985 (+0%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ain: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ain: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ar: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ar: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-bg: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-bg: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-bn-bd: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-bn-bd: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-bn: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-bn: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ca: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ca: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ckb: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ckb: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ckb: PKGSIZE changed from 7654 to 7653 (-0%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-cs: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-cs: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-da: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-da: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-de: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-de: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-en-gb: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-en-gb: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-en-gb: PKGSIZE changed from 109567 to 109696 (+0%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-eo: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-eo: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-eo: PKGSIZE changed from 72247 to 72655 (+1%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-es: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-es: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-es: PKGSIZE changed from 118273 to 117874 (-0%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-et: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-et: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-eu: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-eu: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-fi: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-fi: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-fr: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-fr: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-gd: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-gd: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-gl: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-gl: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-he: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-he: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-hi: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-hi: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-hr: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-hr: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-hu: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-hu: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ia: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ia: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ia: PKGSIZE changed from 346 to 418 (+21%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-id: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-id: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-id: PKGSIZE changed from 120190 to 119807 (-0%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-it: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-it: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ja: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ja: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ka: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ka: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-kk: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-kk: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-kk: PKGSIZE changed from 166468 to 166721 (+0%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ko: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ko: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-kw: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-kw: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-lt: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-lt: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-nb: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-nb: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-nb: PKGSIZE changed from 123336 to 122964 (-0%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-nl: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-nl: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-nn: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-nn: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-nn: PKGSIZE changed from 123448 to 123073 (-0%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-oc: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-oc: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-pl: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-pl: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-pl: PKGSIZE changed from 132339 to 133221 (+1%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-pt-br: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-pt-br: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-pt-br: PKGSIZE changed from 124593 to 130421 (+5%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-pt: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-pt: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-pt: PKGSIZE changed from 130696 to 132180 (+1%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ro: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ro: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ro: PKGSIZE changed from 135628 to 137119 (+1%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-rom: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-rom: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ru: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ru: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ru: PKGSIZE changed from 161454 to 168960 (+5%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sk: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sk: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sl: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sl: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sl: PKGSIZE changed from 126144 to 127657 (+1%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sr+latin: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sr+latin: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sr: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sr: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sv: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sv: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-sv: PKGSIZE changed from 125956 to 126802 (+1%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ta: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-ta: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-th: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-th: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-tr: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-tr: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-tr: PKGSIZE changed from 123487 to 123844 (+0%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-uk: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-uk: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-uk: PKGSIZE changed from 163663 to 163133 (-0%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-zh-cn: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-zh-cn: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-locale-zh-cn: PKGSIZE changed from 110955 to 116204 (+5%)
packages/x86-64-v3-poky-linux/appstream/appstream-locale-zh-tw: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-locale-zh-tw: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-src: FILELIST: directory renamed /usr/src/debug/appstream/1.2.3/tools -> /usr/src/debug/appstream/1.2.4/tools, directory renamed /usr/src/debug/appstream/1.2.3/src -> /usr/src/debug/appstream/1.2.4/src
packages/x86-64-v3-poky-linux/appstream/appstream-src: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-src: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream-src: PKGSIZE changed from 2156316 to 2180194 (+1%)
packages/x86-64-v3-poky-linux/appstream/appstream-staticdev: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream-staticdev: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream: FILELIST: removed "/usr/lib/libappstream.so.1.2.3", added "/usr/lib/libappstream.so.1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream/appstream: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
packages/x86-64-v3-poky-linux/appstream/appstream: PKGSIZE changed from 1140762 to 1151955 (+1%)
packages/x86-64-v3-poky-linux/appstream: PACKAGES: added "appstream-locale-mk"
packages/x86-64-v3-poky-linux/appstream: SRC_URI changed from "https://www.freedesktop.org/software/appstream/releases/AppStream-1.2.3.tar.xz file://0002-Do-not-build-qt-tests.patch file://0003-Fix-PACKAGE_PREFIX_DIR-in-qt-cmake-AppStreamQtConfig.patch" to "https://www.freedesktop.org/software/appstream/releases/AppStream-1.2.4.tar.xz file://0002-Do-not-build-qt-tests.patch file://0003-Fix-PACKAGE_PREFIX_DIR-in-qt-cmake-AppStreamQtConfig.patch"
packages/x86-64-v3-poky-linux/appstream: PV changed from "1.2.3" to "1.2.4"
packages/x86-64-v3-poky-linux/appstream: PKGV changed from 1.2.3 [default] to 1.2.4 [default]
Changes to packages/x86-64-v3-poky-linux/appstream (sysroot):
  /usr/lib/libappstream.so.5 changed symlink target from libappstream.so.1.2.3 to libappstream.so.1.2.4
  /usr/lib/libappstream.so.1.2.3 moved to /usr/lib/libappstream.so.1.2.4
Changes to packages/x86_64-linux/appstream-native (sysroot):
  /usr/lib/libappstream.so.5 changed symlink target from libappstream.so.1.2.3 to libappstream.so.1.2.4
  /usr/lib/libappstream.so.1.2.3 moved to /usr/lib/libappstream.so.1.2.4

--===============0440383885104102250==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="appstream-changelog.txt"

Version 1.2.4
~~~~~~~~~~~~~
Released: 2026-12-20

Features:
Bugfixes:

Contributors:
 Eike Hein, Matthias Klumpp

--===============0440383885104102250==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-appstream-upgrade-1.2.3-1.2.4.patch"

RnJvbSA1MTkzYzA1NjdhNDQ2MGFiOWZmNzk4MGY4M2YwY2EyMmZkYmVjY2U0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IE1vbiwgMjEgRGVjIDIwMjYgMDU6MzE6MzcgKzAwMDAKU3ViamVjdDogW1BBVENIXSBh
cHBzdHJlYW06IHVwZ3JhZGUgMS4yLjMgLT4gMS4yLjQKClZlcnNpb24gMS4yLjQKfn5+fn5+fn5+
fn5+fgpSZWxlYXNlZDogMjAyNi0xMi0yMAoKRmVhdHVyZXM6CkJ1Z2ZpeGVzOgoKQ29udHJpYnV0
b3JzOgogRWlrZSBIZWluLCBNYXR0aGlhcyBLbHVtcHAKLS0tCiAuLi4vYXBwc3RyZWFtL2FwcHN0
cmVhbS8wMDAyLURvLW5vdC1idWlsZC1xdC10ZXN0cy5wYXRjaCAgICAgICAgfCAyICstCiAuLi4z
LUZpeC1QQUNLQUdFX1BSRUZJWF9ESVItaW4tcXQtY21ha2UtQXBwU3RyZWFtUXRDb25maWcucGF0
Y2ggfCAyICstCiAuLi4vYXBwc3RyZWFtL3thcHBzdHJlYW1fMS4yLjMuYmIgPT4gYXBwc3RyZWFt
XzEuMi40LmJifSAgICAgICAgfCAyICstCiAzIGZpbGVzIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygr
KSwgMyBkZWxldGlvbnMoLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtc3VwcG9ydC9hcHBzdHJlYW0v
e2FwcHN0cmVhbV8xLjIuMy5iYiA9PiBhcHBzdHJlYW1fMS4yLjQuYmJ9ICg5NSUpCgpkaWZmIC0t
Z2l0IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvYXBwc3RyZWFtL2FwcHN0cmVhbS8wMDAyLURvLW5v
dC1idWlsZC1xdC10ZXN0cy5wYXRjaCBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2FwcHN0cmVhbS9h
cHBzdHJlYW0vMDAwMi1Eby1ub3QtYnVpbGQtcXQtdGVzdHMucGF0Y2gKaW5kZXggYjE5OTNmNThj
Mi4uMmFjMjI5MTA4YiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvYXBwc3RyZWFt
L2FwcHN0cmVhbS8wMDAyLURvLW5vdC1idWlsZC1xdC10ZXN0cy5wYXRjaAorKysgYi9tZXRhL3Jl
Y2lwZXMtc3VwcG9ydC9hcHBzdHJlYW0vYXBwc3RyZWFtLzAwMDItRG8tbm90LWJ1aWxkLXF0LXRl
c3RzLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSBiZGYxMTI3MGNkZDUxMGYxMTlhOGJlNDJj
YWQzZDQxN2U5YWEwMDcyIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA4YTRiMjBjNzQ2
ZjcwZDQzYmI3NjA3NDY3NmJmNzE1MjJjNDU1ZjYyIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQog
RnJvbTogTWFyYyBGZXJsYW5kIDxtYXJjLmZlcmxhbmRAc29uYXRlc3QuY29tPgogRGF0ZTogRnJp
LCAyNiBKdWwgMjAyNCAxNTo0MTowMCAtMDQwMAogU3ViamVjdDogW1BBVENIXSBEbyBub3QgYnVp
bGQgcXQvdGVzdHMKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2FwcHN0cmVhbS9h
cHBzdHJlYW0vMDAwMy1GaXgtUEFDS0FHRV9QUkVGSVhfRElSLWluLXF0LWNtYWtlLUFwcFN0cmVh
bVF0Q29uZmlnLnBhdGNoIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvYXBwc3RyZWFtL2FwcHN0cmVh
bS8wMDAzLUZpeC1QQUNLQUdFX1BSRUZJWF9ESVItaW4tcXQtY21ha2UtQXBwU3RyZWFtUXRDb25m
aWcucGF0Y2gKaW5kZXggMDYxOTZmNzYzOS4uZTkyN2M3YzdhZiAxMDA2NDQKLS0tIGEvbWV0YS9y
ZWNpcGVzLXN1cHBvcnQvYXBwc3RyZWFtL2FwcHN0cmVhbS8wMDAzLUZpeC1QQUNLQUdFX1BSRUZJ
WF9ESVItaW4tcXQtY21ha2UtQXBwU3RyZWFtUXRDb25maWcucGF0Y2gKKysrIGIvbWV0YS9yZWNp
cGVzLXN1cHBvcnQvYXBwc3RyZWFtL2FwcHN0cmVhbS8wMDAzLUZpeC1QQUNLQUdFX1BSRUZJWF9E
SVItaW4tcXQtY21ha2UtQXBwU3RyZWFtUXRDb25maWcucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1G
cm9tIDM5MzIxNGVhNDRkMDJlYjgzY2IxODZjMzg2NDc2NDIwNjcyN2JkMzkgTW9uIFNlcCAxNyAw
MDowMDowMCAyMDAxCitGcm9tIGQ0NmZlYmI1OWQ4M2Q3ZTc0ZWYzNzgwOTA2OTFiNWE5ZmFkYzQ4
NDUgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBNYXJjIEZlcmxhbmQgPG1hcmMuZmVy
bGFuZEBzb25hdGVzdC5jb20+CiBEYXRlOiBNb24sIDI5IEp1bCAyMDI0IDA5OjM1OjUxIC0wNDAw
CiBTdWJqZWN0OiBbUEFUQ0hdIEZpeCBQQUNLQUdFX1BSRUZJWF9ESVIgaW4gcXQvY21ha2UvQXBw
U3RyZWFtUXRDb25maWcuY21ha2UuaW4KZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0
L2FwcHN0cmVhbS9hcHBzdHJlYW1fMS4yLjMuYmIgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9hcHBz
dHJlYW0vYXBwc3RyZWFtXzEuMi40LmJiCnNpbWlsYXJpdHkgaW5kZXggOTUlCnJlbmFtZSBmcm9t
IG1ldGEvcmVjaXBlcy1zdXBwb3J0L2FwcHN0cmVhbS9hcHBzdHJlYW1fMS4yLjMuYmIKcmVuYW1l
IHRvIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2FwcHN0cmVhbS9hcHBzdHJlYW1fMS4yLjQuYmIKaW5k
ZXggMGEwMWM5YjExYS4uMjFhMWUxMWEzMiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1cHBv
cnQvYXBwc3RyZWFtL2FwcHN0cmVhbV8xLjIuMy5iYgorKysgYi9tZXRhL3JlY2lwZXMtc3VwcG9y
dC9hcHBzdHJlYW0vYXBwc3RyZWFtXzEuMi40LmJiCkBAIC0yMiw3ICsyMiw3IEBAIFNSQ19VUkkg
PSAiaHR0cHM6Ly93d3cuZnJlZWRlc2t0b3Aub3JnL3NvZnR3YXJlL2FwcHN0cmVhbS9yZWxlYXNl
cy9BcHBTdHJlYW0tJHtQCiAgICAgICAgICAgIGZpbGU6Ly8wMDAyLURvLW5vdC1idWlsZC1xdC10
ZXN0cy5wYXRjaCBcCiAgICAgICAgICAgIGZpbGU6Ly8wMDAzLUZpeC1QQUNLQUdFX1BSRUZJWF9E
SVItaW4tcXQtY21ha2UtQXBwU3RyZWFtUXRDb25maWcucGF0Y2ggXAogICAgICAgICAgICAiCi1T
UkNfVVJJW3NoYTI1NnN1bV0gPSAiOGRhYTAxYTRkNjZjNzNmMDM2YWE5MmFmOWJmNzZhYmZlODQw
OGVhYTc2ZmNkYTZjYTU0ZmE4ZWY1YjkzZWQxNyIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICIyYzQ3
ZTc4MWU5YzUxOTYyYmI0YjM3ZTVmMDE2YWE5NzVmMzliZTAxNmQ4ODA4NzhjNTc3ODIxNWE3Mzdl
NTUxIgogCiBTID0gIiR7VU5QQUNLRElSfS9BcHBTdHJlYW0tJHtQVn0iCiAKLS0gCjIuNDcuMQoK

--===============0440383885104102250==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/appstream/appstream-locale-ia: PKGSIZE changed from 346 to 418 (+21%)
packages/x86-64-v3-poky-linux/appstream/appstream: FILELIST: removed "/usr/lib/libappstream.so.1.2.3", added "/usr/lib/libappstream.so.1.2.4"
packages/x86-64-v3-poky-linux/appstream: PACKAGES: added "appstream-locale-mk"
Changes to packages/x86-64-v3-poky-linux/appstream (sysroot):
  /usr/lib/libappstream.so.5 changed symlink target from libappstream.so.1.2.3 to libappstream.so.1.2.4
  /usr/lib/libappstream.so.1.2.3 moved to /usr/lib/libappstream.so.1.2.4
Changes to packages/x86_64-linux/appstream-native (sysroot):
  /usr/lib/libappstream.so.5 changed symlink target from libappstream.so.1.2.3 to libappstream.so.1.2.4
  /usr/lib/libappstream.so.1.2.3 moved to /usr/lib/libappstream.so.1.2.4

--===============0440383885104102250==--

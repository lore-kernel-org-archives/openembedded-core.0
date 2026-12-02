Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31395.1796196167599165081
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 23:22:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=S2OD6HDr;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=LODWgvYb;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a235a26c63-975c408f-f837-4455-ab42-9dff74c248b3-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796196166;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=JdpuhFtqDcYYfoykwYxDTcd05AB/FUlAAHKBL9n3qUs=;
	b=S2OD6HDrFfTZ0K3EeqcyKiMhIoJ6Hk4t5SPefCDflKFLb/YKssyaf4ttOMdiqKDX
	ahtvTDT+4Ry7gGSaIpoOiaYXS22L8rY9WYCmsyOVWXOX93lhIM7GxFquKqGXXy/z3Qa
	4RE1D6p1i27pRxQr4K1fGY5GgITwNBRae6/WBqdw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796196166;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=JdpuhFtqDcYYfoykwYxDTcd05AB/FUlAAHKBL9n3qUs=;
	b=LODWgvYbKehCynCCMGSMj8A87/P72fQzdw3yJk3/xcdsZJmsO6NPKJ/wQ0Z+LstD
	tEKh16JRHOyhVDJMCsEhUzAvxkQFW7vRZaLcooILKmt3+PtuIneINfN2kLUe9ZaLe+D
	fp5XTK/hwAVF2FYm+uq/meCp3MDA0P1EynKawUIU=
Content-Type: multipart/mixed; boundary="===============6712712799657013960=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libpam: upgrading to 1.7.4 SUCCEEDED
Message-ID: <010101a235a26c63-975c408f-f837-4455-ab42-9dff74c248b3-000000@us-west-2.amazonses.com>
Date: Wed, 2 Dec 2026 07:22:46 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.02-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 07:22:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251798

--===============6712712799657013960==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libpam* to *1.7.4* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libpam-upgrade-1.7.3-1.7.4.patch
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
From 3b998429f4204efdf3bc772576606d7afac6d6a6 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 2 Dec 2026 06:15:21 +0000
Subject: [PATCH] libpam: upgrade 1.7.3 -> 1.7.4

Release 1.7.4
---
 meta/recipes-extended/pam/{libpam_1.7.3.bb => libpam_1.7.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/pam/{libpam_1.7.3.bb => libpam_1.7.4.bb} (98%)

diff --git a/meta/recipes-extended/pam/libpam_1.7.3.bb b/meta/recipes-extended/pam/libpam_1.7.4.bb
similarity index 98%
rename from meta/recipes-extended/pam/libpam_1.7.3.bb
rename to meta/recipes-extended/pam/libpam_1.7.4.bb
index 31e14a724a..e9d66edb4d 100644
--- a/meta/recipes-extended/pam/libpam_1.7.3.bb
+++ b/meta/recipes-extended/pam/libpam_1.7.4.bb
@@ -24,7 +24,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/Linux-PAM-${PV}.tar.xz \
            file://pam-volatiles.conf \
            "
 
-SRC_URI[sha256sum] = "2ce4765fd49df6693771ef2941f81e33d8ee14b94a81a5c7b369aa3b137b85a5"
+SRC_URI[sha256sum] = "c343f85891c6fbdd039599612a63144a4c6ebc1b74cad7cfd1e49315d67c0ab2"
 
 DEPENDS = "bison-native flex-native libxml2-native virtual/crypt"
 
-- 
2.47.1


--===============6712712799657013960==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libpam: SRC_URI changed from "https://github.com/linux-pam/linux-pam/releases/download/v1.7.3/Linux-PAM-1.7.3.tar.xz file://99_pam file://pam.d/common-account file://pam.d/common-auth file://pam.d/common-password file://pam.d/common-session file://pam.d/common-session-noninteractive file://pam.d/other file://run-ptest file://pam-volatiles.conf" to "https://github.com/linux-pam/linux-pam/releases/download/v1.7.4/Linux-PAM-1.7.4.tar.xz file://99_pam file://pam.d/common-account file://pam.d/common-auth file://pam.d/common-password file://pam.d/common-session file://pam.d/common-session-noninteractive file://pam.d/other file://run-ptest file://pam-volatiles.conf"
packages/x86-64-v3-poky-linux/libpam: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-dbg: FILELIST: added "/usr/lib/libpam/ptest/tests/.debug/tst-pam_modutil_ingroup"
packages/x86-64-v3-poky-linux/libpam/libpam-dbg: PKGSIZE changed from 2189184 to 2235448 (+2%)
packages/x86-64-v3-poky-linux/libpam/libpam-dbg: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-dbg: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-dev: PKGSIZE changed from 51193 to 51384 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-dev: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-dev: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-doc: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-doc: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-af: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-af: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-am: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-am: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ar: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ar: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-as: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-as: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-az: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-az: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-be: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-be: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bg: PKGSIZE changed from 12278 to 13101 (+7%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bg: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bg: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bn-in: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bn-in: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bs: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-bs: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ca: PKGSIZE changed from 10180 to 10672 (+5%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ca: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ca: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-cs: PKGSIZE changed from 10615 to 10617 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-cs: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-cs: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-cy: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-cy: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-da: PKGSIZE changed from 10041 to 10043 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-da: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-da: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-de-ch: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-de-ch: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-de: PKGSIZE changed from 10462 to 10464 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-de: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-de: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-el: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-el: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-eo: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-eo: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-es: PKGSIZE changed from 10642 to 10644 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-es: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-es: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-et: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-et: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-eu: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-eu: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fa: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fa: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fi: PKGSIZE changed from 10323 to 10325 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fi: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fi: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fr: PKGSIZE changed from 10838 to 10840 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fr: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-fr: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ga: PKGSIZE changed from 11140 to 11142 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ga: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ga: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-gl: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-gl: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-gu: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-gu: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-he: PKGSIZE changed from 11101 to 11103 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-he: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-he: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hi: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hi: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hr: PKGSIZE changed from 10194 to 10196 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hr: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hr: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hu: PKGSIZE changed from 10695 to 10697 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hu: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-hu: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ia: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ia: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-id: PKGSIZE changed from 9997 to 9999 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-id: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-id: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-is: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-is: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-it: PKGSIZE changed from 10286 to 10288 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-it: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-it: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ja: PKGSIZE changed from 11150 to 11152 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ja: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ja: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ka: PKGSIZE changed from 15696 to 15698 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ka: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ka: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kab: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kab: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kk: PKGSIZE changed from 12932 to 12934 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kk: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kk: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-km: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-km: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ko: PKGSIZE changed from 10765 to 10767 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ko: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ko: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kw-gb: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-kw-gb: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ky: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ky: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-lt: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-lt: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-lv: PKGSIZE changed from 527 to 10808 (+1951%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-lv: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-lv: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mk: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mk: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ml: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ml: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mr: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-mr: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ms: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ms: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-my: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-my: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nb: PKGSIZE changed from 9296 to 9298 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nb: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nb: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ne: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ne: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nl: PKGSIZE changed from 9802 to 9804 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nl: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nl: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nn: PKGSIZE changed from 9942 to 9944 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-nn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-or: PKGSIZE changed from 15425 to 15427 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-or: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-or: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pa: PKGSIZE changed from 14846 to 14848 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pa: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pa: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pl: PKGSIZE changed from 10498 to 10500 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pl: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pl: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt-br: PKGSIZE changed from 10056 to 10058 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt-br: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt-br: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt: PKGSIZE changed from 10150 to 10152 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-pt: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ro: PKGSIZE changed from 10775 to 10777 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ro: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ro: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ru: PKGSIZE changed from 13691 to 13693 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ru: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ru: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-si: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-si: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sk: PKGSIZE changed from 10266 to 10268 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sk: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sk: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sl: PKGSIZE changed from 10364 to 10366 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sl: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sl: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sq: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sq: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sr+latin: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sr+latin: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sr: PKGSIZE changed from 13147 to 13149 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sr: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sr: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sv: PKGSIZE changed from 10117 to 10119 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sv: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-sv: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ta: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ta: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-te: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-te: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-tg: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-tg: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-th: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-th: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-tr: PKGSIZE changed from 10215 to 10217 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-tr: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-tr: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-uk: PKGSIZE changed from 13604 to 13606 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-uk: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-uk: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ur: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-ur: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-vi: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-vi: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-yo: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-yo: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-cn: PKGSIZE changed from 9479 to 9481 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-cn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-cn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-hk: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-hk: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-tw: PKGSIZE changed from 8846 to 8848 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-tw: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zh-tw: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zu: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-locale-zu: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-ptest: FILELIST: added "/usr/lib/libpam/ptest/tests/tst-pam_modutil_ingroup"
packages/x86-64-v3-poky-linux/libpam/libpam-ptest: PKGSIZE changed from 274195 to 288787 (+5%)
packages/x86-64-v3-poky-linux/libpam/libpam-ptest: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-ptest: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-runtime: PKGSIZE changed from 149709 to 149757 (+0%)
packages/x86-64-v3-poky-linux/libpam/libpam-runtime: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-runtime: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-src: FILELIST: directory renamed /usr/src/debug/libpam/1.7.3/libpam/include -> /usr/src/debug/libpam/1.7.4/libpam/include, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_keyinit -> /usr/src/debug/libpam/1.7.4/modules/pam_keyinit, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_warn -> /usr/src/debug/libpam/1.7.4/modules/pam_warn, directory renamed /usr/src/debug/libpam/1.7.3/libpam_misc/include/security -> /usr/src/debug/libpam/1.7.4/libpam_misc/include/security, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_usertype -> /usr/src/debug/libpam/1.7.4/modules/pam_usertype, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_timestamp -> /usr/src/debug/libpam/1.7.4/modules/pam_timestamp, directory renamed /usr/src/debug/libpam/1.7.3/libpam_internal/include -> /usr/src/debug/libpam/1.7.4/libpam_internal/include, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_pwhistory -> /usr/src/debug/libpam/1.7.
 4/modules/pam_pwhistory, directory renamed /usr/src/debug/libpam/1.7.3/libpam_misc -> /usr/src/debug/libpam/1.7.4/libpam_misc, directory renamed /usr/src/debug/libpam/1.7.3/libpam/include/security -> /usr/src/debug/libpam/1.7.4/libpam/include/security, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_limits -> /usr/src/debug/libpam/1.7.4/modules/pam_limits, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_issue -> /usr/src/debug/libpam/1.7.4/modules/pam_issue, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_mkhomedir -> /usr/src/debug/libpam/1.7.4/modules/pam_mkhomedir, directory renamed /usr/src/debug/libpam/1.7.3/libpamc -> /usr/src/debug/libpam/1.7.4/libpamc, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_deny -> /usr/src/debug/libpam/1.7.4/modules/pam_deny, directory renamed /usr/src/debug/libpam/1.7.3/libpam -> /usr/src/debug/libpam/1.7.4/libpam, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_listfile -> /usr/src/debug/libpam/1.
 7.4/modules/pam_listfile, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_access -> /usr/src/debug/libpam/1.7.4/modules/pam_access, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_permit -> /usr/src/debug/libpam/1.7.4/modules/pam_permit, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_echo -> /usr/src/debug/libpam/1.7.4/modules/pam_echo, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_filter -> /usr/src/debug/libpam/1.7.4/modules/pam_filter, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_securetty -> /usr/src/debug/libpam/1.7.4/modules/pam_securetty, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_canonicalize_user -> /usr/src/debug/libpam/1.7.4/modules/pam_canonicalize_user, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_faildelay -> /usr/src/debug/libpam/1.7.4/modules/pam_faildelay, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_nologin -> /usr/src/debug/libpam/1.7.4/modules/pam_nologin, directory r
 enamed /usr/src/debug/libpam/1.7.3/modules/pam_namespace -> /usr/src/debug/libpam/1.7.4/modules/pam_namespace, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_ftp -> /usr/src/debug/libpam/1.7.4/modules/pam_ftp, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_mail -> /usr/src/debug/libpam/1.7.4/modules/pam_mail, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_exec -> /usr/src/debug/libpam/1.7.4/modules/pam_exec, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_localuser -> /usr/src/debug/libpam/1.7.4/modules/pam_localuser, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_group -> /usr/src/debug/libpam/1.7.4/modules/pam_group, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_shells -> /usr/src/debug/libpam/1.7.4/modules/pam_shells, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_env -> /usr/src/debug/libpam/1.7.4/modules/pam_env, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_unix -> /usr/src/debug/libpam/1.
 7.4/modules/pam_unix, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_stress -> /usr/src/debug/libpam/1.7.4/modules/pam_stress, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_umask -> /usr/src/debug/libpam/1.7.4/modules/pam_umask, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_time -> /usr/src/debug/libpam/1.7.4/modules/pam_time, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_loginuid -> /usr/src/debug/libpam/1.7.4/modules/pam_loginuid, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_setquota -> /usr/src/debug/libpam/1.7.4/modules/pam_setquota, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_xauth -> /usr/src/debug/libpam/1.7.4/modules/pam_xauth, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_wheel -> /usr/src/debug/libpam/1.7.4/modules/pam_wheel, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_faillock -> /usr/src/debug/libpam/1.7.4/modules/pam_faillock, directory renamed /usr/src/debug/libpam/1.7.3
 /modules/pam_debug -> /usr/src/debug/libpam/1.7.4/modules/pam_debug, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_filter/upperLOWER -> /usr/src/debug/libpam/1.7.4/modules/pam_filter/upperLOWER, directory renamed /usr/src/debug/libpam/1.7.3/libpamc/include/security -> /usr/src/debug/libpam/1.7.4/libpamc/include/security, directory renamed /usr/src/debug/libpam/1.7.3/libpam_internal -> /usr/src/debug/libpam/1.7.4/libpam_internal, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_rhosts -> /usr/src/debug/libpam/1.7.4/modules/pam_rhosts, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_succeed_if -> /usr/src/debug/libpam/1.7.4/modules/pam_succeed_if, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_rootok -> /usr/src/debug/libpam/1.7.4/modules/pam_rootok, directory renamed /usr/src/debug/libpam/1.7.3/modules/pam_motd -> /usr/src/debug/libpam/1.7.4/modules/pam_motd, removed "/usr/src/debug/libpam/1.7.3/tests/tst-pam_end.c /usr/src/debug/libpam/1.7.3
 /tests/tst-pam_acct_mgmt.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_mkargv.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_get_authtok.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_getenvlist.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_fail_delay.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_close_session.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_get_item.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_set_item.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_authenticate.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_start.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_open_session.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_get_data.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_set_data.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_chauthtok.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_get_user.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_setcred.c /usr/src/debug/libpam/1.7.3/tests/tst-dlopen.c /usr/src/debug/libpam/1.7.3/tests/tst-pam_start_confdir.c", added "/usr/src/debug/libpam/1.7.4/tests/tst-pam_end.
 c /usr/src/debug/libpam/1.7.4/tests/tst-pam_acct_mgmt.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_mkargv.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_get_authtok.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_getenvlist.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_modutil_ingroup.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_fail_delay.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_close_session.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_get_item.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_set_item.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_authenticate.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_start.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_open_session.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_get_data.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_set_data.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_chauthtok.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_get_user.c /usr/src/debug/libpam/1.7.4/tests/tst-pam_setcred.c /usr/src/debug/libpam/1.7.4/tests/tst-dlopen.c /usr/src/debug/libpam/1.
 7.4/tests/tst-pam_start_confdir.c"
packages/x86-64-v3-poky-linux/libpam/libpam-src: PKGSIZE changed from 1067204 to 1079809 (+1%)
packages/x86-64-v3-poky-linux/libpam/libpam-src: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-src: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-staticdev: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-staticdev: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam-xtests: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam-xtests: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/libpam: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/libpam: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-filter-upperlower: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-filter-upperlower: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-access: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-access: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-canonicalize-user: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-canonicalize-user: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-debug: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-debug: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-deny: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-deny: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-echo: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-echo: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-env: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-env: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-exec: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-exec: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-faildelay: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-faildelay: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-faillock: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-faillock: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-filter: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-filter: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-ftp: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-ftp: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-group: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-group: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-issue: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-issue: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-keyinit: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-keyinit: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-limits: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-limits: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-listfile: PKGSIZE changed from 14224 to 18320 (+29%)
packages/x86-64-v3-poky-linux/libpam/pam-plugin-listfile: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-listfile: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-localuser: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-localuser: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-loginuid: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-loginuid: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-mail: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-mail: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-mkhomedir: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-mkhomedir: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-motd: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-motd: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-namespace: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-namespace: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-nologin: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-nologin: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-permit: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-permit: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-pwhistory: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-pwhistory: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-rhosts: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-rhosts: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-rootok: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-rootok: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-securetty: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-securetty: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-setquota: PKGSIZE changed from 14224 to 18320 (+29%)
packages/x86-64-v3-poky-linux/libpam/pam-plugin-setquota: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-setquota: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-shells: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-shells: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-stress: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-stress: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-succeed-if: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-succeed-if: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-time: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-time: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-timestamp: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-timestamp: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-umask: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-umask: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-unix: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-unix: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-usertype: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-usertype: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-warn: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-warn: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-wheel: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-wheel: PKGV changed from 1.7.3 [default] to 1.7.4 [default]
packages/x86-64-v3-poky-linux/libpam/pam-plugin-xauth: PV changed from "1.7.3" to "1.7.4"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-xauth: PKGV changed from 1.7.3 [default] to 1.7.4 [default]

--===============6712712799657013960==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libpam-changelog.txt"

Release 1.7.4

--===============6712712799657013960==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libpam-upgrade-1.7.3-1.7.4.patch"

RnJvbSAzYjk5ODQyOWY0MjA0ZWZkZjNiYzc3MjU3NjYwNmQ3YWZhYzZkNmE2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAwNjoxNToyMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YnBhbTogdXBncmFkZSAxLjcuMyAtPiAxLjcuNAoKUmVsZWFzZSAxLjcuNAotLS0KIG1ldGEvcmVj
aXBlcy1leHRlbmRlZC9wYW0ve2xpYnBhbV8xLjcuMy5iYiA9PiBsaWJwYW1fMS43LjQuYmJ9IHwg
MiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5h
bWUgbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3BhbS97bGlicGFtXzEuNy4zLmJiID0+IGxpYnBhbV8x
LjcuNC5iYn0gKDk4JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGFtL2xp
YnBhbV8xLjcuMy5iYiBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9wYW0vbGlicGFtXzEuNy40LmJi
CnNpbWlsYXJpdHkgaW5kZXggOTglCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1leHRlbmRlZC9w
YW0vbGlicGFtXzEuNy4zLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGFtL2xp
YnBhbV8xLjcuNC5iYgppbmRleCAzMWUxNGE3MjRhLi5lOWQ2NmVkYjRkIDEwMDY0NAotLS0gYS9t
ZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGFtL2xpYnBhbV8xLjcuMy5iYgorKysgYi9tZXRhL3JlY2lw
ZXMtZXh0ZW5kZWQvcGFtL2xpYnBhbV8xLjcuNC5iYgpAQCAtMjQsNyArMjQsNyBAQCBTUkNfVVJJ
ID0gIiR7R0lUSFVCX0JBU0VfVVJJfS9kb3dubG9hZC92JHtQVn0vTGludXgtUEFNLSR7UFZ9LnRh
ci54eiBcCiAgICAgICAgICAgIGZpbGU6Ly9wYW0tdm9sYXRpbGVzLmNvbmYgXAogICAgICAgICAg
ICAiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICIyY2U0NzY1ZmQ0OWRmNjY5Mzc3MWVmMjk0MWY4
MWUzM2Q4ZWUxNGI5NGE4MWE1YzdiMzY5YWEzYjEzN2I4NWE1IgorU1JDX1VSSVtzaGEyNTZzdW1d
ID0gImMzNDNmODU4OTFjNmZiZGQwMzk1OTk2MTJhNjMxNDRhNGM2ZWJjMWI3NGNhZDdjZmQxZTQ5
MzE1ZDY3YzBhYjIiCiAKIERFUEVORFMgPSAiYmlzb24tbmF0aXZlIGZsZXgtbmF0aXZlIGxpYnht
bDItbmF0aXZlIHZpcnR1YWwvY3J5cHQiCiAKLS0gCjIuNDcuMQoK

--===============6712712799657013960==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libpam/libpam-locale-lv: PKGSIZE changed from 527 to 10808 (+1951%)
packages/x86-64-v3-poky-linux/libpam/libpam-ptest: FILELIST: added "/usr/lib/libpam/ptest/tests/tst-pam_modutil_ingroup"
packages/x86-64-v3-poky-linux/libpam/pam-plugin-listfile: PKGSIZE changed from 14224 to 18320 (+29%)
packages/x86-64-v3-poky-linux/libpam/pam-plugin-setquota: PKGSIZE changed from 14224 to 18320 (+29%)

--===============6712712799657013960==--

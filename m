Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.22416.1798176965199205288
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 21:36:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=rNGPU3GY;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=aqMWFhZm;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a2abb2ff17-193449cc-c37c-4b78-acba-b30b4f32f8eb-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798176964;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=RxRvwJYtKiV3UovIoyDA031PXMegEsulwXP9v7WVZuM=;
	b=rNGPU3GYw6hTmZbaXs/JifMMYqXTlZpgFZ1CgIyjU5GZQTqPEF6Xb46zD36dR+VD
	wKm4oLQXQcqQx5ZAPZpxj2L5o+paOiK0VXXNIB/2Hnt/y08dHFTMRZuWRAIAdG+75eW
	P96EnQkKX74k/2Ro6iXasjTBkDzBrnxhfn3tdEV8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798176964;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=RxRvwJYtKiV3UovIoyDA031PXMegEsulwXP9v7WVZuM=;
	b=aqMWFhZm4Rm0pWhSktJG8+LgN1eHvr716454RKrWK/u6S83cu2Ae8dIOBTAlKSb6
	Kc0zp+hl4nzDXJrRFrOslo23uDeeua6gCLiXqbXdiqUgUp1BT2zyhXpV9fdP0jxgKoI
	zVF9G5B4KwFpQdGOj5gZOF3SgQtwjKI50gelfZtg=
Content-Type: multipart/mixed; boundary="===============4846543029109823890=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Sumanth Gavini <sumanth.gavini@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] shadow: upgrading to 4.21.1 SUCCEEDED
Message-ID: <010101a2abb2ff17-193449cc-c37c-4b78-acba-b30b4f32f8eb-000000@us-west-2.amazonses.com>
Date: Fri, 25 Dec 2026 05:36:04 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.25-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 05:36:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253670

--===============4846543029109823890==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *shadow* to *4.21.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-shadow-upgrade-4.20.5-4.21.1.patch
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
From 976f052def6030298eaac9be38752d68c90151de Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 25 Dec 2026 05:32:59 +0000
Subject: [PATCH] shadow: upgrade 4.20.5 -> 4.21.1

---
 meta/recipes-extended/shadow/files/notallylog.patch         | 6 +++---
 .../shadow/{shadow_4.20.5.bb => shadow_4.21.1.bb}           | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-extended/shadow/{shadow_4.20.5.bb => shadow_4.21.1.bb} (98%)

diff --git a/meta/recipes-extended/shadow/files/notallylog.patch b/meta/recipes-extended/shadow/files/notallylog.patch
index 5cd90db0d7..f7702fec4c 100644
--- a/meta/recipes-extended/shadow/files/notallylog.patch
+++ b/meta/recipes-extended/shadow/files/notallylog.patch
@@ -1,4 +1,4 @@
-From 59631c954f3bb7327a8a3245f6d9a85803717f39 Mon Sep 17 00:00:00 2001
+From d9a5a6e975730b5f8e2980e6d01b7f6339d5755b Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Tue, 21 Apr 2026 11:30:52 +0100
 Subject: [PATCH] shadow: Disable tallylog execution
@@ -12,10 +12,10 @@ Upstream-Status: Inappropriate [OE cross configuration specific]
  1 file changed, 3 insertions(+)
 
 diff --git a/src/useradd.c b/src/useradd.c
-index 5f84153..0030852 100644
+index 216fc63..0191043 100644
 --- a/src/useradd.c
 +++ b/src/useradd.c
-@@ -2014,6 +2014,9 @@ static void tallylog_reset (const char *user_name)
+@@ -2015,6 +2015,9 @@ static void tallylog_reset (const char *user_name)
  	int failed;
  	int status;
  
diff --git a/meta/recipes-extended/shadow/shadow_4.20.5.bb b/meta/recipes-extended/shadow/shadow_4.21.1.bb
similarity index 98%
rename from meta/recipes-extended/shadow/shadow_4.20.5.bb
rename to meta/recipes-extended/shadow/shadow_4.21.1.bb
index 0f0ee8b941..04e0d5a03b 100644
--- a/meta/recipes-extended/shadow/shadow_4.20.5.bb
+++ b/meta/recipes-extended/shadow/shadow_4.21.1.bb
@@ -23,7 +23,7 @@ SRC_URI:append:class-target = " \
 SRC_URI:append:class-native = " \
            file://notallylog.patch \
            "
-SRC_URI[sha256sum] = "c7ce155bebc99f4dafe2bd00b169257b25ce462df6ff35f5bba9859889817278"
+SRC_URI[sha256sum] = "dd059558f688829ab536d865c88ef312ec583dfa41ef5c3550cbf14996ce720a"
 UPSTREAM_CHECK_REGEX = "releases/tag/v?(?P<pver>\d+(\.\d+)+)$"
 
 # Additional Policy files for PAM
-- 
2.47.1


--===============4846543029109823890==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/shadow: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow: PACKAGES: added "shadow-locale-lv"
packages/x86-64-v3-poky-linux/shadow: SRC_URI changed from "https://github.com/shadow-maint/shadow/releases/download/4.20.5/shadow-4.20.5.tar.gz file://pam.d/chfn file://pam.d/chpasswd file://pam.d/chsh file://pam.d/login file://pam.d/newusers file://pam.d/passwd file://pam.d/su file://useradd file://login_defs_pam.sed" to "https://github.com/shadow-maint/shadow/releases/download/4.21.1/shadow-4.21.1.tar.gz file://pam.d/chfn file://pam.d/chpasswd file://pam.d/chsh file://pam.d/login file://pam.d/newusers file://pam.d/passwd file://pam.d/su file://useradd file://login_defs_pam.sed"
packages/x86-64-v3-poky-linux/shadow/shadow-base: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-base: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-base: PKGSIZE changed from 178435 to 182530 (+2%)
packages/x86-64-v3-poky-linux/shadow/shadow-dbg: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-dbg: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-dbg: PKGSIZE changed from 7930072 to 8102152 (+2%)
packages/x86-64-v3-poky-linux/shadow/shadow-dbg: FILELIST: removed "/usr/lib/.debug/libsubid.so.6.0.0", added "/usr/lib/.debug/libsubid.so.7.0.0"
packages/x86-64-v3-poky-linux/shadow/shadow-dev: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-dev: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-dev: PKGSIZE changed from 5415 to 5314 (-2%)
packages/x86-64-v3-poky-linux/shadow/shadow-doc: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-doc: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-doc: PKGSIZE changed from 274878 to 275862 (+0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-bs: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-bs: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ca: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ca: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-cs: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-cs: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-da: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-da: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-de: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-de: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-de: PKGSIZE changed from 79315 to 87525 (+10%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-dz: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-dz: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-el: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-el: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-es: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-es: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-es: PKGSIZE changed from 48837 to 77489 (+59%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-eu: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-eu: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-fi: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-fi: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-fr: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-fr: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-gl: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-gl: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-he: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-he: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-hu: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-hu: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-id: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-id: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-it: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-it: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ja: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ja: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ka: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ka: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-kk: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-kk: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-km: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-km: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ko: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ko: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ko: PKGSIZE changed from 25341 to 87814 (+247%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nb: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nb: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ne: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ne: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nl: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nl: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nl: PKGSIZE changed from 76448 to 84003 (+10%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nn: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nn: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pl: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pl: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt-br: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt-br: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt-br: PKGSIZE changed from 46413 to 82885 (+79%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ro: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ro: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ro: PKGSIZE changed from 79639 to 87501 (+10%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ru: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ru: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sk: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sk: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sq: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sq: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sv: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sv: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sv: PKGSIZE changed from 44355 to 81691 (+84%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-tl: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-tl: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-tr: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-tr: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-uk: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-uk: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-uk: PKGSIZE changed from 95284 to 104953 (+10%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-vi: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-vi: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-cn: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-cn: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-cn: PKGSIZE changed from 55466 to 61108 (+10%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-tw: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-tw: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-tw: PKGSIZE changed from 53242 to 69576 (+31%)
packages/x86-64-v3-poky-linux/shadow/shadow-src: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-src: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow-src: PKGSIZE changed from 1107044 to 1113137 (+1%)
packages/x86-64-v3-poky-linux/shadow/shadow-src: FILELIST: directory renamed /usr/src/debug/shadow/4.20.5/lib/string -> /usr/src/debug/shadow/4.21.1/lib/string, directory renamed /usr/src/debug/shadow/4.20.5/lib/string/strtok -> /usr/src/debug/shadow/4.21.1/lib/string/strtok, directory renamed /usr/src/debug/shadow/4.20.5/lib/atoi -> /usr/src/debug/shadow/4.21.1/lib/atoi, directory renamed /usr/src/debug/shadow/4.20.5/lib/io/fgets -> /usr/src/debug/shadow/4.21.1/lib/io/fgets, directory renamed /usr/src/debug/shadow/4.20.5/lib/getopt -> /usr/src/debug/shadow/4.21.1/lib/getopt, directory renamed /usr/src/debug/shadow/4.20.5/lib/search/l -> /usr/src/debug/shadow/4.21.1/lib/search/l, directory renamed /usr/src/debug/shadow/4.20.5/lib/fs/open -> /usr/src/debug/shadow/4.21.1/lib/fs/open, directory renamed /usr/src/debug/shadow/4.20.5/lib/shadow/gshadow -> /usr/src/debug/shadow/4.21.1/lib/shadow/gshadow, directory renamed /usr/src/debug/shadow/4.20.5/lib/shadow/group -> /usr/src/debug/shado
 w/4.21.1/lib/shadow/group, directory renamed /usr/src/debug/shadow/4.20.5/lib/search/cmp -> /usr/src/debug/shadow/4.21.1/lib/search/cmp, directory renamed /usr/src/debug/shadow/4.20.5/libsubid -> /usr/src/debug/shadow/4.21.1/libsubid, directory renamed /usr/src/debug/shadow/4.20.5/lib/string/strchr -> /usr/src/debug/shadow/4.21.1/lib/string/strchr, directory renamed /usr/src/debug/shadow/4.20.5/lib/alloc -> /usr/src/debug/shadow/4.21.1/lib/alloc, directory renamed /usr/src/debug/shadow/4.20.5/lib/string/sprintf -> /usr/src/debug/shadow/4.21.1/lib/string/sprintf, directory renamed /usr/src/debug/shadow/4.20.5/lib/io -> /usr/src/debug/shadow/4.21.1/lib/io, directory renamed /usr/src/debug/shadow/4.20.5/lib -> /usr/src/debug/shadow/4.21.1/lib, directory renamed /usr/src/debug/shadow/4.20.5/lib/atoi/strtoi -> /usr/src/debug/shadow/4.21.1/lib/atoi/strtoi, directory renamed /usr/src/debug/shadow/4.20.5/lib/search/sort -> /usr/src/debug/shadow/4.21.1/lib/search/sort, directory renamed /usr
 /src/debug/shadow/4.20.5/lib/string/ctype -> /usr/src/debug/shadow/4.21.1/lib/string/ctype, directory renamed /usr/src/debug/shadow/4.20.5/lib/fs/mkstemp -> /usr/src/debug/shadow/4.21.1/lib/fs/mkstemp, directory renamed /usr/src/debug/shadow/4.20.5/lib/shadow/passwd -> /usr/src/debug/shadow/4.21.1/lib/shadow/passwd, directory renamed /usr/src/debug/shadow/4.20.5/lib/shadow/grp -> /usr/src/debug/shadow/4.21.1/lib/shadow/grp, directory renamed /usr/src/debug/shadow/4.20.5/lib/string/strspn -> /usr/src/debug/shadow/4.21.1/lib/string/strspn, directory renamed /usr/src/debug/shadow/4.20.5/lib/string/memset -> /usr/src/debug/shadow/4.21.1/lib/memory/memset, directory renamed /usr/src/debug/shadow/4.20.5/src -> /usr/src/debug/shadow/4.21.1/src, directory renamed /usr/src/debug/shadow/4.20.5/lib/fs/readlink -> /usr/src/debug/shadow/4.21.1/lib/fs/readlink, directory renamed /usr/src/debug/shadow/4.20.5/lib/time -> /usr/src/debug/shadow/4.21.1/lib/time, directory renamed /usr/src/debug/shadow
 /4.20.5/lib/shadow/shadow -> /usr/src/debug/shadow/4.21.1/lib/shadow/shadow, removed "/usr/src/debug/shadow/4.20.5/lib/string/strcmp/strprefix.h /usr/src/debug/shadow/4.20.5/lib/string/strcmp/strcaseprefix.h /usr/src/debug/shadow/4.20.5/lib/string/strcmp/strneq.h /usr/src/debug/shadow/4.20.5/lib/string/strdup/strdup.c /usr/src/debug/shadow/4.20.5/lib/string/strcpy/strtcpy.c /usr/src/debug/shadow/4.20.5/lib/string/strdup/strndupa.c /usr/src/debug/shadow/4.20.5/lib/string/strdup/memdup.c /usr/src/debug/shadow/4.20.5/lib/string/strcmp/strneq.c /usr/src/debug/shadow/4.20.5/lib/string/strcmp/strcaseprefix.c /usr/src/debug/shadow/4.20.5/lib/string/strcmp/strcaseeq.c /usr/src/debug/shadow/4.20.5/lib/string/strcmp/strprefix.c /usr/src/debug/shadow/4.20.5/lib/string/strcpy/strtcpy.h /usr/src/debug/shadow/4.20.5/lib/string/strcmp/streq.c /usr/src/debug/shadow/4.20.5/lib/string/strcpy/stpecpy.c /usr/src/debug/shadow/4.20.5/lib/string/strcpy/strncpy.c /usr/src/debug/shadow/4.20.5/lib/string/str
 cpy/strncat.c /usr/src/debug/shadow/4.20.5/lib/string/strdup/strndup.c /usr/src/debug/shadow/4.20.5/lib/string/strcpy/stpecpy.h", added "/usr/src/debug/shadow/4.21.1/lib/memory/memcpy/memcpy.c /usr/src/debug/shadow/4.21.1/lib/memory/memcpy/strncpytail.c /usr/src/debug/shadow/4.21.1/lib/string/strcpy/stpecpy.c /usr/src/debug/shadow/4.21.1/lib/string/strcpy/stpecpy.h /usr/src/debug/shadow/4.21.1/lib/memory/memcpy/strncpytail.h /usr/src/debug/shadow/4.21.1/lib/string/strdup/strdup.c /usr/src/debug/shadow/4.21.1/lib/string/strcpy/strtcat.h /usr/src/debug/shadow/4.21.1/lib/string/strzero/strzero.c /usr/src/debug/shadow/4.21.1/lib/memory/strnlen/strnlen.c /usr/src/debug/shadow/4.21.1/lib/string/strzero/strzero.h /usr/src/debug/shadow/4.21.1/lib/memory/memcmp/memeq.c /usr/src/debug/shadow/4.21.1/lib/string/strcpy/strtcat.c /usr/src/debug/shadow/4.21.1/lib/memory/memcpy/strncat.c /usr/src/debug/shadow/4.21.1/lib/memory/memdup/memdup.h /usr/src/debug/shadow/4.21.1/lib/memory/memdup/memdup.c 
 /usr/src/debug/shadow/4.21.1/lib/string/strcmp/streq.c /usr/src/debug/shadow/4.21.1/lib/memory/memdup/strndup.c /usr/src/debug/shadow/4.21.1/lib/string/strcmp/strprefix.h /usr/src/debug/shadow/4.21.1/lib/string/strcmp/strcaseprefix.h /usr/src/debug/shadow/4.21.1/lib/memory/memcpy/strncpy.c /usr/src/debug/shadow/4.21.1/lib/string/strcpy/strtcpy.c /usr/src/debug/shadow/4.21.1/lib/string/strcmp/strcaseprefix.c /usr/src/debug/shadow/4.21.1/lib/string/strcmp/strcaseeq.c /usr/src/debug/shadow/4.21.1/lib/string/strcmp/strprefix.c /usr/src/debug/shadow/4.21.1/lib/string/strcpy/strtcpy.h /usr/src/debug/shadow/4.21.1/lib/memory/memcmp/strneq.h /usr/src/debug/shadow/4.21.1/lib/memory/memcmp/strneq.c"
packages/x86-64-v3-poky-linux/shadow/shadow-staticdev: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-staticdev: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow: PKGV changed from 4.20.5 [default] to 4.21.1 [default]
packages/x86-64-v3-poky-linux/shadow/shadow: PV changed from "4.20.5" to "4.21.1"
packages/x86-64-v3-poky-linux/shadow/shadow: PKGSIZE changed from 2149985 to 2178625 (+1%)
packages/x86-64-v3-poky-linux/shadow/shadow: FILELIST: removed "/usr/lib/libsubid.so.6.0.0 /usr/lib/libsubid.so.6", added "/usr/lib/libsubid.so.7.0.0 /usr/lib/libsubid.so.7"
Changes to packages/x86-64-v3-poky-linux/shadow (sysroot):
  /usr/lib/libsubid.so changed symlink target from libsubid.so.6.0.0 to libsubid.so.7.0.0
  /usr/lib/libsubid.so.6.0.0 moved to /usr/lib/libsubid.so.7.0.0
  /usr/lib/libsubid.so.6 moved to /usr/lib/libsubid.so.7
Changes to packages/x86_64-linux/shadow-native (sysroot):
  /usr/lib/libsubid.so changed symlink target from libsubid.so.6.0.0 to libsubid.so.7.0.0
  /lib-shadow-deps/libsubid.so.6 moved to /lib-shadow-deps/libsubid.so.7
  /usr/lib/libsubid.so.6.0.0 moved to /usr/lib/libsubid.so.7.0.0
  /usr/lib/libsubid.so.6 moved to /usr/lib/libsubid.so.7

--===============4846543029109823890==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-shadow-upgrade-4.20.5-4.21.1.patch"

RnJvbSA5NzZmMDUyZGVmNjAzMDI5OGVhYWM5YmUzODc1MmQ2OGM5MDE1MWRlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMjUgRGVjIDIwMjYgMDU6MzI6NTkgKzAwMDAKU3ViamVjdDogW1BBVENIXSBz
aGFkb3c6IHVwZ3JhZGUgNC4yMC41IC0+IDQuMjEuMQoKLS0tCiBtZXRhL3JlY2lwZXMtZXh0ZW5k
ZWQvc2hhZG93L2ZpbGVzL25vdGFsbHlsb2cucGF0Y2ggICAgICAgICB8IDYgKysrLS0tCiAuLi4v
c2hhZG93L3tzaGFkb3dfNC4yMC41LmJiID0+IHNoYWRvd180LjIxLjEuYmJ9ICAgICAgICAgICB8
IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQog
cmVuYW1lIG1ldGEvcmVjaXBlcy1leHRlbmRlZC9zaGFkb3cve3NoYWRvd180LjIwLjUuYmIgPT4g
c2hhZG93XzQuMjEuMS5iYn0gKDk4JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5k
ZWQvc2hhZG93L2ZpbGVzL25vdGFsbHlsb2cucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQv
c2hhZG93L2ZpbGVzL25vdGFsbHlsb2cucGF0Y2gKaW5kZXggNWNkOTBkYjBkNy4uZjc3MDJmZWM0
YyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3NoYWRvdy9maWxlcy9ub3RhbGx5
bG9nLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9zaGFkb3cvZmlsZXMvbm90YWxs
eWxvZy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gNTk2MzFjOTU0ZjNiYjczMjdhOGEzMjQ1
ZjZkOWE4NTgwMzcxN2YzOSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gZDlhNWE2ZTk3
NTczMGI1ZjhlMjk4MGU2ZDAxYjdmNjMzOWQ1NzU1YiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEK
IEZyb206IFJpY2hhcmQgUHVyZGllIDxyaWNoYXJkLnB1cmRpZUBsaW51eGZvdW5kYXRpb24ub3Jn
PgogRGF0ZTogVHVlLCAyMSBBcHIgMjAyNiAxMTozMDo1MiArMDEwMAogU3ViamVjdDogW1BBVENI
XSBzaGFkb3c6IERpc2FibGUgdGFsbHlsb2cgZXhlY3V0aW9uCkBAIC0xMiwxMCArMTIsMTAgQEAg
VXBzdHJlYW0tU3RhdHVzOiBJbmFwcHJvcHJpYXRlIFtPRSBjcm9zcyBjb25maWd1cmF0aW9uIHNw
ZWNpZmljXQogIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKIAogZGlmZiAtLWdpdCBh
L3NyYy91c2VyYWRkLmMgYi9zcmMvdXNlcmFkZC5jCi1pbmRleCA1Zjg0MTUzLi4wMDMwODUyIDEw
MDY0NAoraW5kZXggMjE2ZmM2My4uMDE5MTA0MyAxMDA2NDQKIC0tLSBhL3NyYy91c2VyYWRkLmMK
ICsrKyBiL3NyYy91c2VyYWRkLmMKLUBAIC0yMDE0LDYgKzIwMTQsOSBAQCBzdGF0aWMgdm9pZCB0
YWxseWxvZ19yZXNldCAoY29uc3QgY2hhciAqdXNlcl9uYW1lKQorQEAgLTIwMTUsNiArMjAxNSw5
IEBAIHN0YXRpYyB2b2lkIHRhbGx5bG9nX3Jlc2V0IChjb25zdCBjaGFyICp1c2VyX25hbWUpCiAg
CWludCBmYWlsZWQ7CiAgCWludCBzdGF0dXM7CiAgCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMt
ZXh0ZW5kZWQvc2hhZG93L3NoYWRvd180LjIwLjUuYmIgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQv
c2hhZG93L3NoYWRvd180LjIxLjEuYmIKc2ltaWxhcml0eSBpbmRleCA5OCUKcmVuYW1lIGZyb20g
bWV0YS9yZWNpcGVzLWV4dGVuZGVkL3NoYWRvdy9zaGFkb3dfNC4yMC41LmJiCnJlbmFtZSB0byBt
ZXRhL3JlY2lwZXMtZXh0ZW5kZWQvc2hhZG93L3NoYWRvd180LjIxLjEuYmIKaW5kZXggMGYwZWU4
Yjk0MS4uMDRlMGQ1YTAzYiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3NoYWRv
dy9zaGFkb3dfNC4yMC41LmJiCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9zaGFkb3cvc2hh
ZG93XzQuMjEuMS5iYgpAQCAtMjMsNyArMjMsNyBAQCBTUkNfVVJJOmFwcGVuZDpjbGFzcy10YXJn
ZXQgPSAiIFwKIFNSQ19VUkk6YXBwZW5kOmNsYXNzLW5hdGl2ZSA9ICIgXAogICAgICAgICAgICBm
aWxlOi8vbm90YWxseWxvZy5wYXRjaCBcCiAgICAgICAgICAgICIKLVNSQ19VUklbc2hhMjU2c3Vt
XSA9ICJjN2NlMTU1YmViYzk5ZjRkYWZlMmJkMDBiMTY5MjU3YjI1Y2U0NjJkZjZmZjM1ZjViYmE5
ODU5ODg5ODE3Mjc4IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gImRkMDU5NTU4ZjY4ODgyOWFiNTM2
ZDg2NWM4OGVmMzEyZWM1ODNkZmE0MWVmNWMzNTUwY2JmMTQ5OTZjZTcyMGEiCiBVUFNUUkVBTV9D
SEVDS19SRUdFWCA9ICJyZWxlYXNlcy90YWcvdj8oP1A8cHZlcj5cZCsoXC5cZCspKykkIgogCiAj
IEFkZGl0aW9uYWwgUG9saWN5IGZpbGVzIGZvciBQQU0KLS0gCjIuNDcuMQoK

--===============4846543029109823890==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/shadow: PACKAGES: added "shadow-locale-lv"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-de: PKGSIZE changed from 79315 to 87525 (+10%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-es: PKGSIZE changed from 48837 to 77489 (+59%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ko: PKGSIZE changed from 25341 to 87814 (+247%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt-br: PKGSIZE changed from 46413 to 82885 (+79%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sv: PKGSIZE changed from 44355 to 81691 (+84%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-uk: PKGSIZE changed from 95284 to 104953 (+10%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-cn: PKGSIZE changed from 55466 to 61108 (+10%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-tw: PKGSIZE changed from 53242 to 69576 (+31%)
packages/x86-64-v3-poky-linux/shadow/shadow: FILELIST: removed "/usr/lib/libsubid.so.6 /usr/lib/libsubid.so.6.0.0", added "/usr/lib/libsubid.so.7 /usr/lib/libsubid.so.7.0.0"
Changes to packages/x86-64-v3-poky-linux/shadow (sysroot):
  /usr/lib/libsubid.so changed symlink target from libsubid.so.6.0.0 to libsubid.so.7.0.0
  /usr/lib/libsubid.so.6.0.0 moved to /usr/lib/libsubid.so.7.0.0
  /usr/lib/libsubid.so.6 moved to /usr/lib/libsubid.so.7
Changes to packages/x86_64-linux/shadow-native (sysroot):
  /usr/lib/libsubid.so changed symlink target from libsubid.so.6.0.0 to libsubid.so.7.0.0
  /lib-shadow-deps/libsubid.so.6 moved to /lib-shadow-deps/libsubid.so.7
  /usr/lib/libsubid.so.6.0.0 moved to /usr/lib/libsubid.so.7.0.0
  /usr/lib/libsubid.so.6 moved to /usr/lib/libsubid.so.7

--===============4846543029109823890==--

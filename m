Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5351.1797404083808822825
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ALPUS1kz;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=UcQI5IFi;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a27da1c318-aa485461-0906-4372-a3fc-7b8491cea588-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404083;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=Xqlh2QFBE+ldQ7yaM/He1SDDPY6jzVDAxvWDDIM2bVw=;
	b=ALPUS1kznQpJamzm+SXSvNIFY3yy2fuxtQSurNh/YphVLx6HMT2zJ8uQPsWYaXBv
	4bipIlW6lDcOOdQto8BWPSwgntU7vq8VLLtZpxXoa7PevgW+/IkJg/E3lW175A7elx7
	DugPc7yCiooOKTA9UFPfQ2MmlpisLjoICYD8VsNc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404083;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=Xqlh2QFBE+ldQ7yaM/He1SDDPY6jzVDAxvWDDIM2bVw=;
	b=UcQI5IFiFZ976k0SP/k3IMahAllWqqe6NayTfhT5D1j4nAreuyI1dIxvDwYsTZkS
	L1YMSoLqk6nFWPlsqjstGePVDGq+HwRNJyymFetC0Z8ZSxtp2Hz8/eTqFAWz1x0qEi5
	OTYStqIMUxyygE3h7LjTc+j09IzVOFltcozI6y54=
Content-Type: multipart/mixed; boundary="===============8571104459547889533=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Sumanth Gavini <sumanth.gavini@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] shadow: upgrading to 4.20.5 SUCCEEDED
Message-ID: <010101a27da1c318-aa485461-0906-4372-a3fc-7b8491cea588-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:42 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253047

--===============8571104459547889533==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *shadow* to *4.20.5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-shadow-upgrade-4.20.4-4.20.5.patch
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
From f76f81fe31ff8ebc450b174bda464a579d3c54e9 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 06:03:40 +0000
Subject: [PATCH] shadow: upgrade 4.20.4 -> 4.20.5

---
 meta/recipes-extended/shadow/files/notallylog.patch         | 6 +++---
 .../shadow/{shadow_4.20.4.bb => shadow_4.20.5.bb}           | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-extended/shadow/{shadow_4.20.4.bb => shadow_4.20.5.bb} (98%)

diff --git a/meta/recipes-extended/shadow/files/notallylog.patch b/meta/recipes-extended/shadow/files/notallylog.patch
index 5a51d03692..5cd90db0d7 100644
--- a/meta/recipes-extended/shadow/files/notallylog.patch
+++ b/meta/recipes-extended/shadow/files/notallylog.patch
@@ -1,4 +1,4 @@
-From 9cb5b470b3d704dc6b987a67d08a622b79702212 Mon Sep 17 00:00:00 2001
+From 59631c954f3bb7327a8a3245f6d9a85803717f39 Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Tue, 21 Apr 2026 11:30:52 +0100
 Subject: [PATCH] shadow: Disable tallylog execution
@@ -12,10 +12,10 @@ Upstream-Status: Inappropriate [OE cross configuration specific]
  1 file changed, 3 insertions(+)
 
 diff --git a/src/useradd.c b/src/useradd.c
-index 5404b46..78bb70a 100644
+index 5f84153..0030852 100644
 --- a/src/useradd.c
 +++ b/src/useradd.c
-@@ -2015,6 +2015,9 @@ static void tallylog_reset (const char *user_name)
+@@ -2014,6 +2014,9 @@ static void tallylog_reset (const char *user_name)
  	int failed;
  	int status;
  
diff --git a/meta/recipes-extended/shadow/shadow_4.20.4.bb b/meta/recipes-extended/shadow/shadow_4.20.5.bb
similarity index 98%
rename from meta/recipes-extended/shadow/shadow_4.20.4.bb
rename to meta/recipes-extended/shadow/shadow_4.20.5.bb
index 6d3c8915cd..0f0ee8b941 100644
--- a/meta/recipes-extended/shadow/shadow_4.20.4.bb
+++ b/meta/recipes-extended/shadow/shadow_4.20.5.bb
@@ -23,7 +23,7 @@ SRC_URI:append:class-target = " \
 SRC_URI:append:class-native = " \
            file://notallylog.patch \
            "
-SRC_URI[sha256sum] = "041728ec7eaf1c4d45b5a861ce28f66a42d156a6a04ae725336bf4c997b74885"
+SRC_URI[sha256sum] = "c7ce155bebc99f4dafe2bd00b169257b25ce462df6ff35f5bba9859889817278"
 UPSTREAM_CHECK_REGEX = "releases/tag/v?(?P<pver>\d+(\.\d+)+)$"
 
 # Additional Policy files for PAM
-- 
2.47.1


--===============8571104459547889533==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/shadow: SRC_URI changed from "https://github.com/shadow-maint/shadow/releases/download/4.20.4/shadow-4.20.4.tar.gz file://pam.d/chfn file://pam.d/chpasswd file://pam.d/chsh file://pam.d/login file://pam.d/newusers file://pam.d/passwd file://pam.d/su file://useradd file://login_defs_pam.sed" to "https://github.com/shadow-maint/shadow/releases/download/4.20.5/shadow-4.20.5.tar.gz file://pam.d/chfn file://pam.d/chpasswd file://pam.d/chsh file://pam.d/login file://pam.d/newusers file://pam.d/passwd file://pam.d/su file://useradd file://login_defs_pam.sed"
packages/x86-64-v3-poky-linux/shadow: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-base: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-base: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-base: PKGSIZE changed from 178627 to 178435 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-dbg: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-dbg: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-dbg: PKGSIZE changed from 7917848 to 7930072 (+0%)
packages/x86-64-v3-poky-linux/shadow/shadow-dev: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-dev: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-doc: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-doc: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-bs: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-bs: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ca: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ca: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ca: PKGSIZE changed from 70415 to 70318 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-cs: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-cs: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-cs: PKGSIZE changed from 55979 to 55886 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-da: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-da: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-da: PKGSIZE changed from 50989 to 50871 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-de: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-de: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-de: PKGSIZE changed from 79411 to 79315 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-dz: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-dz: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-el: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-el: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-el: PKGSIZE changed from 68689 to 68576 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-es: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-es: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-eu: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-eu: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-fi: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-fi: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-fr: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-fr: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-fr: PKGSIZE changed from 71889 to 71791 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-gl: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-gl: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-he: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-he: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-hu: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-hu: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-id: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-id: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-it: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-it: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ja: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ja: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ja: PKGSIZE changed from 58835 to 58712 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ka: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ka: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ka: PKGSIZE changed from 107547 to 107378 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-kk: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-kk: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-kk: PKGSIZE changed from 91619 to 91497 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-km: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-km: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ko: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ko: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nb: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nb: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nb: PKGSIZE changed from 53070 to 52930 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ne: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ne: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nl: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nl: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nl: PKGSIZE changed from 76539 to 76448 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nn: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-nn: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pl: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pl: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt-br: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt-br: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-pt: PKGSIZE changed from 54348 to 54250 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ro: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ro: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ro: PKGSIZE changed from 79739 to 79639 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ru: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ru: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-ru: PKGSIZE changed from 72874 to 72698 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sk: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sk: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sq: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sq: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sv: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-sv: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-tl: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-tl: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-tr: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-tr: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-uk: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-uk: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-uk: PKGSIZE changed from 95413 to 95284 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-vi: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-vi: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-vi: PKGSIZE changed from 60167 to 60055 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-cn: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-cn: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-cn: PKGSIZE changed from 55559 to 55466 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-tw: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-tw: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-locale-zh-tw: PKGSIZE changed from 53329 to 53242 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-src: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-src: FILELIST: directory renamed /usr/src/debug/shadow/4.20.4/lib/shadow/shadow -> /usr/src/debug/shadow/4.20.5/lib/shadow/shadow, directory renamed /usr/src/debug/shadow/4.20.4/lib/string/strtok -> /usr/src/debug/shadow/4.20.5/lib/string/strtok, directory renamed /usr/src/debug/shadow/4.20.4/lib/string -> /usr/src/debug/shadow/4.20.5/lib/string, directory renamed /usr/src/debug/shadow/4.20.4/lib/string/ctype -> /usr/src/debug/shadow/4.20.5/lib/string/ctype, directory renamed /usr/src/debug/shadow/4.20.4/lib/search/sort -> /usr/src/debug/shadow/4.20.5/lib/search/sort, directory renamed /usr/src/debug/shadow/4.20.4/lib -> /usr/src/debug/shadow/4.20.5/lib, directory renamed /usr/src/debug/shadow/4.20.4/src -> /usr/src/debug/shadow/4.20.5/src, directory renamed /usr/src/debug/shadow/4.20.4/lib/string/memset -> /usr/src/debug/shadow/4.20.5/lib/string/memset, directory renamed /usr/src/debug/shadow/4.20.4/lib/string/sprintf -> /usr/src/debug/sha
 dow/4.20.5/lib/string/sprintf, directory renamed /usr/src/debug/shadow/4.20.4/lib/atoi/strtoi -> /usr/src/debug/shadow/4.20.5/lib/atoi/strtoi, directory renamed /usr/src/debug/shadow/4.20.4/lib/fs/mkstemp -> /usr/src/debug/shadow/4.20.5/lib/fs/mkstemp, directory renamed /usr/src/debug/shadow/4.20.4/lib/fs/readlink -> /usr/src/debug/shadow/4.20.5/lib/fs/readlink, directory renamed /usr/src/debug/shadow/4.20.4/lib/time -> /usr/src/debug/shadow/4.20.5/lib/time, directory renamed /usr/src/debug/shadow/4.20.4/lib/string/strchr -> /usr/src/debug/shadow/4.20.5/lib/string/strchr, directory renamed /usr/src/debug/shadow/4.20.4/lib/fs/open -> /usr/src/debug/shadow/4.20.5/lib/fs/open, directory renamed /usr/src/debug/shadow/4.20.4/lib/alloc -> /usr/src/debug/shadow/4.20.5/lib/alloc, directory renamed /usr/src/debug/shadow/4.20.4/libsubid -> /usr/src/debug/shadow/4.20.5/libsubid, directory renamed /usr/src/debug/shadow/4.20.4/lib/string/strspn -> /usr/src/debug/shadow/4.20.5/lib/string/strspn, 
 directory renamed /usr/src/debug/shadow/4.20.4/lib/shadow/group -> /usr/src/debug/shadow/4.20.5/lib/shadow/group, directory renamed /usr/src/debug/shadow/4.20.4/lib/search/cmp -> /usr/src/debug/shadow/4.20.5/lib/search/cmp, directory renamed /usr/src/debug/shadow/4.20.4/lib/shadow/passwd -> /usr/src/debug/shadow/4.20.5/lib/shadow/passwd, directory renamed /usr/src/debug/shadow/4.20.4/lib/string/strdup -> /usr/src/debug/shadow/4.20.5/lib/string/strdup, directory renamed /usr/src/debug/shadow/4.20.4/lib/io -> /usr/src/debug/shadow/4.20.5/lib/io, directory renamed /usr/src/debug/shadow/4.20.4/lib/string/strcmp -> /usr/src/debug/shadow/4.20.5/lib/string/strcmp, directory renamed /usr/src/debug/shadow/4.20.4/lib/atoi -> /usr/src/debug/shadow/4.20.5/lib/atoi, directory renamed /usr/src/debug/shadow/4.20.4/lib/search/l -> /usr/src/debug/shadow/4.20.5/lib/search/l, directory renamed /usr/src/debug/shadow/4.20.4/lib/shadow/grp -> /usr/src/debug/shadow/4.20.5/lib/shadow/grp, directory renamed
  /usr/src/debug/shadow/4.20.4/lib/shadow/gshadow -> /usr/src/debug/shadow/4.20.5/lib/shadow/gshadow, directory renamed /usr/src/debug/shadow/4.20.4/lib/string/strcpy -> /usr/src/debug/shadow/4.20.5/lib/string/strcpy, directory renamed /usr/src/debug/shadow/4.20.4/lib/io/fgets -> /usr/src/debug/shadow/4.20.5/lib/io/fgets, added "/usr/src/debug/shadow/4.20.5/lib/getopt/getopt.h /usr/src/debug/shadow/4.20.5/lib/getopt/getopt.c"
packages/x86-64-v3-poky-linux/shadow/shadow-src: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow-src: PKGSIZE changed from 1107095 to 1107044 (-0%)
packages/x86-64-v3-poky-linux/shadow/shadow-staticdev: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow-staticdev: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow: PV changed from "4.20.4" to "4.20.5"
packages/x86-64-v3-poky-linux/shadow/shadow: PKGV changed from 4.20.4 [default] to 4.20.5 [default]
packages/x86-64-v3-poky-linux/shadow/shadow: PKGSIZE changed from 2148169 to 2149985 (+0%)

--===============8571104459547889533==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-shadow-upgrade-4.20.4-4.20.5.patch"

RnJvbSBmNzZmODFmZTMxZmY4ZWJjNDUwYjE3NGJkYTQ2NGE1NzlkM2M1NGU5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDY6MDM6NDAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBz
aGFkb3c6IHVwZ3JhZGUgNC4yMC40IC0+IDQuMjAuNQoKLS0tCiBtZXRhL3JlY2lwZXMtZXh0ZW5k
ZWQvc2hhZG93L2ZpbGVzL25vdGFsbHlsb2cucGF0Y2ggICAgICAgICB8IDYgKysrLS0tCiAuLi4v
c2hhZG93L3tzaGFkb3dfNC4yMC40LmJiID0+IHNoYWRvd180LjIwLjUuYmJ9ICAgICAgICAgICB8
IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQog
cmVuYW1lIG1ldGEvcmVjaXBlcy1leHRlbmRlZC9zaGFkb3cve3NoYWRvd180LjIwLjQuYmIgPT4g
c2hhZG93XzQuMjAuNS5iYn0gKDk4JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5k
ZWQvc2hhZG93L2ZpbGVzL25vdGFsbHlsb2cucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQv
c2hhZG93L2ZpbGVzL25vdGFsbHlsb2cucGF0Y2gKaW5kZXggNWE1MWQwMzY5Mi4uNWNkOTBkYjBk
NyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3NoYWRvdy9maWxlcy9ub3RhbGx5
bG9nLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9zaGFkb3cvZmlsZXMvbm90YWxs
eWxvZy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gOWNiNWI0NzBiM2Q3MDRkYzZiOTg3YTY3
ZDA4YTYyMmI3OTcwMjIxMiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNTk2MzFjOTU0
ZjNiYjczMjdhOGEzMjQ1ZjZkOWE4NTgwMzcxN2YzOSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEK
IEZyb206IFJpY2hhcmQgUHVyZGllIDxyaWNoYXJkLnB1cmRpZUBsaW51eGZvdW5kYXRpb24ub3Jn
PgogRGF0ZTogVHVlLCAyMSBBcHIgMjAyNiAxMTozMDo1MiArMDEwMAogU3ViamVjdDogW1BBVENI
XSBzaGFkb3c6IERpc2FibGUgdGFsbHlsb2cgZXhlY3V0aW9uCkBAIC0xMiwxMCArMTIsMTAgQEAg
VXBzdHJlYW0tU3RhdHVzOiBJbmFwcHJvcHJpYXRlIFtPRSBjcm9zcyBjb25maWd1cmF0aW9uIHNw
ZWNpZmljXQogIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKIAogZGlmZiAtLWdpdCBh
L3NyYy91c2VyYWRkLmMgYi9zcmMvdXNlcmFkZC5jCi1pbmRleCA1NDA0YjQ2Li43OGJiNzBhIDEw
MDY0NAoraW5kZXggNWY4NDE1My4uMDAzMDg1MiAxMDA2NDQKIC0tLSBhL3NyYy91c2VyYWRkLmMK
ICsrKyBiL3NyYy91c2VyYWRkLmMKLUBAIC0yMDE1LDYgKzIwMTUsOSBAQCBzdGF0aWMgdm9pZCB0
YWxseWxvZ19yZXNldCAoY29uc3QgY2hhciAqdXNlcl9uYW1lKQorQEAgLTIwMTQsNiArMjAxNCw5
IEBAIHN0YXRpYyB2b2lkIHRhbGx5bG9nX3Jlc2V0IChjb25zdCBjaGFyICp1c2VyX25hbWUpCiAg
CWludCBmYWlsZWQ7CiAgCWludCBzdGF0dXM7CiAgCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMt
ZXh0ZW5kZWQvc2hhZG93L3NoYWRvd180LjIwLjQuYmIgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQv
c2hhZG93L3NoYWRvd180LjIwLjUuYmIKc2ltaWxhcml0eSBpbmRleCA5OCUKcmVuYW1lIGZyb20g
bWV0YS9yZWNpcGVzLWV4dGVuZGVkL3NoYWRvdy9zaGFkb3dfNC4yMC40LmJiCnJlbmFtZSB0byBt
ZXRhL3JlY2lwZXMtZXh0ZW5kZWQvc2hhZG93L3NoYWRvd180LjIwLjUuYmIKaW5kZXggNmQzYzg5
MTVjZC4uMGYwZWU4Yjk0MSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3NoYWRv
dy9zaGFkb3dfNC4yMC40LmJiCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9zaGFkb3cvc2hh
ZG93XzQuMjAuNS5iYgpAQCAtMjMsNyArMjMsNyBAQCBTUkNfVVJJOmFwcGVuZDpjbGFzcy10YXJn
ZXQgPSAiIFwKIFNSQ19VUkk6YXBwZW5kOmNsYXNzLW5hdGl2ZSA9ICIgXAogICAgICAgICAgICBm
aWxlOi8vbm90YWxseWxvZy5wYXRjaCBcCiAgICAgICAgICAgICIKLVNSQ19VUklbc2hhMjU2c3Vt
XSA9ICIwNDE3MjhlYzdlYWYxYzRkNDViNWE4NjFjZTI4ZjY2YTQyZDE1NmE2YTA0YWU3MjUzMzZi
ZjRjOTk3Yjc0ODg1IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gImM3Y2UxNTViZWJjOTlmNGRhZmUy
YmQwMGIxNjkyNTdiMjVjZTQ2MmRmNmZmMzVmNWJiYTk4NTk4ODk4MTcyNzgiCiBVUFNUUkVBTV9D
SEVDS19SRUdFWCA9ICJyZWxlYXNlcy90YWcvdj8oP1A8cHZlcj5cZCsoXC5cZCspKykkIgogCiAj
IEFkZGl0aW9uYWwgUG9saWN5IGZpbGVzIGZvciBQQU0KLS0gCjIuNDcuMQoK

--===============8571104459547889533==--

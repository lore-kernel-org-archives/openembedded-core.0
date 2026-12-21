Received: from rcdn-iport-2.cisco.com (rcdn-iport-2.cisco.com [173.37.86.73])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.44476.1797831966596031127
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 21:46:06 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=Zw9zOtt8;
 spf=pass (domain: cisco.com, ip: 173.37.86.73, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=6287; q=dns/txt;
  s=iport01; t=1797831966; x=1799041566;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=oM9PSvtvP6RSDu4uKltmuYjxomz8geMijlSHxOhh5TY=;
  b=Zw9zOtt8YMMitLm2PaZY9O86FKukK0GjwpyFvtAnUlYJqXoN35pgCn2Z
   uV++lg8HQQ0rBRL4wT87b1CxaBbA4Km9sB2RkzF/2VniKRNJ/xue0s9xP
   8RTgmPLZuB4bpRWg9QN9RCE+ypEm3feRvG0llbWd4+iHbNcaCQArE6MH3
   +fk2e7lZpK66NVZBoOQdbKYrUb6Kjcks867a4acA/LiuhQ46r1S/jVDu0
   QMg5fTdzhxoqpCugbvu3Q7P6Xjmlk4XYJHAd373KkiGGJbc2J9drqeHa5
   j58vFm2IjlIPhzDSvyYYqq8rpD6u9RyQ6EZ1p2b7YUPjoiuUfnh3YyDuI
   g==;
X-CSE-ConnectionGUID: kxrwapJ8T0y/jQ58D6lUcA==
X-CSE-MsgGUID: 1fZYu0FxS+Wr2yhQjH6N9g==
X-IPAS-Result: =?us-ascii?q?A0BGAgDVvChr/43/Ja1aglmCV3VgQ0mWTQOLZpJDgX4LA?=
 =?us-ascii?q?QEBDyEPFAQBAYUFAo4mAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE4ZPD?=
 =?us-ascii?q?ZASAQIBAwEmCwEYAS0QHAMBAi8gBwQjCBAJgwIBgjoDNwMRBrxIGzeBeTOBA?=
 =?us-ascii?q?YMpAdogDYJbAQsUAYE4hUKDAoUoXRgBhQAnGxuBcoEVg2qCH0IDAoE1hm4Eg?=
 =?us-ascii?q?iJ6EoFUHmOFMoZXAoFHihlIgR4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXg?=
 =?us-ascii?q?QcbBgWBHIEegRKBA1uBKyZdASGBBoF1AoJQggACAUZBDgdFUwklQxJHJCIIE?=
 =?us-ascii?q?gkBExosCoEaNTwJJj8VDGcLGgVgCAINDG85EDAcJC8FFyY8GweBDCccGhYOA?=
 =?us-ascii?q?iUGEx8LgQMYBQdoBxUnGQEEGA1IESw3FRkEPm4HlUN4gVxGBgF0GgETFgIgg?=
 =?us-ascii?q?SU4B3OSdDyReqAgcQoog3uMJo1AggCFfBozhVulGJkIjguEC5FtXSuEQIFoP?=
 =?us-ascii?q?IFZcBU7DQSCVglKGQ+OLhaGNoI9yUgnMgI7AQEHAgcOAwuBaJABgX8BAQ?=
IronPort-Data: A9a23:wHM7xKkkDayt1MaBOyjUntHo5gyIJ0RdPkR7XQ2eYbSJt1+Wr1Gzt
 xJOWD+OO/iIN2Gmc94gbtmwoUMO7JDRz4RlTAtsqyg0EFtH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+Zy31GONgWYubDtOsfrb8nuDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FY4I4Pl+GUMey
 aQJbzI0M0Cv2eaLy5vuH4GAhux7RCXqFJkUtnclyXTSCuwrBMifBa7L/tRfmjw3g6iiH96HO
 JFfMmUpNkmdJUQTYz/7C7pm9AusrnX8fjlRqUOcjaE2+GPUigd21dABNfKIJofQFZQNwhrwS
 mTupmrLMwxCGsykigWfqGOsv+3vwwWqV9dHfFG/3rsw6LGJ/UQMARsZUEqTr+S7i1KlRpRUL
 El80jAvpqg77kDtVsTnUxy1iHqFuAMMVd1NFeEz9ACKzOzT+QnxLm8cQzhMbdYruMM7SXkh0
 UWEt9foHiB09rqNRHSQ872ZoT+/NW4SN2BqWMMfZREO79+mpMQ4iQjCC44/VqW0ldbyXzr3x
 lhmsRQDulnatuZTv43TwLwNq27ESkThJuLt2jjqYw==
IronPort-HdrOrdr: A9a23:KAAnwK2qUAnbN9Lub3oOGAqjBJAkLtp133Aq2lEZdPWaSKOlfq
 eV7ZMmPHDP6Qr5NEtMpTnEAtjjfZq+z+8Q3WBuB9eftWDd0QPCRr2Kr7GSpgEIcBeRygcy78
 tdmtBFeb7NJGk/q9rm6w+lFNtl6tyG/Ke0wdr69R5WPGdXg2UK1XYANu5deXcGPTV7OQ==
X-Talos-CUID: =?us-ascii?q?9a23=3AXLO4aGn7y6QMrf38aYl2Ss2ZKhDXOX7N1mjZO23?=
 =?us-ascii?q?oNT54D7+sFA+8pqdZmOM7zg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AihfNCw95EuCYIVSyO81l2VKQf55m0ZWzUG4dqtY?=
 =?us-ascii?q?5oZOVNRVyG2m73TviFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,117,1794873600"; 
   d="scan'208";a="543289044"
Received: from rcdn-l-core-04.cisco.com ([173.37.255.141])
  by rcdn-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 21 Dec 2026 05:45:55 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-04.cisco.com (Postfix) with ESMTPS id BA88E1800018D;
	Mon, 21 Dec 2026 05:45:55 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 630DACBF201; Sun, 20 Dec 2026 21:45:55 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Wang Mingyu <wangmy@fujitsu.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][scarthgap][PATCH v2 1/6] rsync: upgrade 3.2.7 -> 3.3.0
Date: Sun, 20 Dec 2026 21:45:47 -0800
Message-Id: <20261221054552.1558403-2-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261221054552.1558403-1-dkelaiya@cisco.com>
References: <20261221054552.1558403-1-dkelaiya@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: rcdn-l-core-04.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 05:46:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253440
Content-Type: text/plain; charset="utf-8"

From: Wang Mingyu <wangmy@fujitsu.com>

0001-Add-missing-prototypes-to-function-declarations.patch
makefile-no-rebuild.patch
refreshed for 3.3.0

Changelog:
==========
- Fixed a bug with '--sparse --inplace' where a trailing gap in the source
  file would not clear out the trailing data in the destination file.
- Fixed an buffer overflow in the checksum2 code if SHA1 is being used for
  the checksum2 algorithm.
- Fixed an issue when rsync is compiled using '_FORTIFY_SOURCE' so that the
  extra tests don't complain about a strlcpy() limit value (which was too
  large, even though it wasn't possible for the larger value to cause an
  overflow).
- Add a backtick to the list of characters that the filename quoting needs to
  escape using backslashes.
- Fixed a string-comparison issue in the internal handling of '--progress' (a
  locale such as tr_TR.utf-8 needed the internal triggering of '--info' options
  to use upper-case flag names to ensure that they match).
- Make sure that a local transfer marks the sender side as trusted.
- Change the argv handling to work with a newer popt library -- one that likes
  to free more data than it used to.
- Rsync now calls 'OpenSSL_add_all_algorithms()' when compiled against an older
  openssl library.
- Fixed a problem in the daemon auth for older protocols (29 and before) if the
  openssl library is being used to compute MD4 checksums.
- Fixed 'rsync -VV' on Cygwin -- it needed a flush of stdout.
- Fixed an old stats bug that counted devices as symlinks.

Signed-off-by: Wang Mingyu <wangmy@fujitsu.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 2c3b75a1f3b6d3177603b8982d61c5b8ba73aef0)
Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
 ...issing-prototypes-to-function-declarations.patch | 13 ++++++-------
 .../rsync/files/makefile-no-rebuild.patch           |  7 +++----
 .../rsync/{rsync_3.2.7.bb => rsync_3.3.0.bb}        |  2 +-
 3 files changed, 10 insertions(+), 12 deletions(-)
 rename meta/recipes-devtools/rsync/{rsync_3.2.7.bb => rsync_3.3.0.bb} (97%)

diff --git a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch b/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch
index 8895adad749..2379de84f25 100644
--- a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch
+++ b/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch
@@ -1,4 +1,4 @@
-From 651425fced0691d9063fe417388ba6ca1c38c40b Mon Sep 17 00:00:00 2001
+From 2beb35c34c45320144f37b12ef4d72fb8734280e Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Mon, 29 Aug 2022 19:53:28 -0700
 Subject: [PATCH] Add missing prototypes to function declarations
@@ -15,7 +15,6 @@ Fixes errors like
 
 Upstream-Status: Submitted [https://lists.samba.org/archive/rsync/2022-August/032858.html]
 Signed-off-by: Khem Raj <raj.khem@gmail.com>
-
 ---
  checksum.c       | 2 +-
  exclude.c        | 2 +-
@@ -30,10 +29,10 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  10 files changed, 12 insertions(+), 13 deletions(-)
 
 diff --git a/checksum.c b/checksum.c
-index 60de365..67a9e16 100644
+index cb21882..736818b 100644
 --- a/checksum.c
 +++ b/checksum.c
-@@ -778,7 +778,7 @@ static void verify_digest(struct name_num_item *nni, BOOL check_auth_list)
+@@ -779,7 +779,7 @@ static void verify_digest(struct name_num_item *nni, BOOL check_auth_list)
  }
  #endif
  
@@ -43,7 +42,7 @@ index 60de365..67a9e16 100644
  #if defined SUPPORT_XXH3 || defined USE_OPENSSL
  	struct name_num_item *nni;
 diff --git a/exclude.c b/exclude.c
-index ffe55b1..a85ea76 100644
+index 87edbcf..ae0de2f 100644
 --- a/exclude.c
 +++ b/exclude.c
 @@ -363,7 +363,7 @@ void implied_include_partial_string(const char *s_start, const char *s_end)
@@ -96,10 +95,10 @@ index e4ba1cc..8482b71 100644
  	int options = LOG_PID;
  
 diff --git a/main.c b/main.c
-index d2a7b9b..c50af45 100644
+index 0c60b86..4bc664a 100644
 --- a/main.c
 +++ b/main.c
-@@ -244,7 +244,7 @@ void read_del_stats(int f)
+@@ -246,7 +246,7 @@ void read_del_stats(int f)
  	stats.deleted_files += stats.deleted_specials = read_varint(f);
  }
  
diff --git a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
index 92ed1f4419b..0c9ce8b8e3d 100644
--- a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
+++ b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
@@ -1,4 +1,4 @@
-From 81700d1a0e51391028c761cc8ef1cd660084d114 Mon Sep 17 00:00:00 2001
+From f446686c26c499e15ef17d495a93cfbc20e16090 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Tue, 12 Apr 2016 15:51:54 +0100
 Subject: [PATCH] rsync: remove upstream's rebuild logic
@@ -8,16 +8,15 @@ generally overcomplicated, and we ensure that autoreconf is invoked if required.
 
 Upstream-Status: Inappropriate
 Signed-off-by: Ross Burton <ross.burton@intel.com>
-
 ---
  Makefile.in | 54 -----------------------------------------------------
  1 file changed, 54 deletions(-)
 
 diff --git a/Makefile.in b/Makefile.in
-index 3cde955..d963a70 100644
+index a1253e5..a084935 100644
 --- a/Makefile.in
 +++ b/Makefile.in
-@@ -190,60 +190,6 @@ gensend: gen
+@@ -192,60 +192,6 @@ gensend: gen
  	fi
  	rsync -aic $(GENFILES) git-version.h $${SAMBA_HOST-samba.org}:/home/ftp/pub/rsync/generated-files/ || true
  
diff --git a/meta/recipes-devtools/rsync/rsync_3.2.7.bb b/meta/recipes-devtools/rsync/rsync_3.3.0.bb
similarity index 97%
rename from meta/recipes-devtools/rsync/rsync_3.2.7.bb
rename to meta/recipes-devtools/rsync/rsync_3.3.0.bb
index 2a1c3d9d56e..defd522b7c2 100644
--- a/meta/recipes-devtools/rsync/rsync_3.2.7.bb
+++ b/meta/recipes-devtools/rsync/rsync_3.3.0.bb
@@ -30,7 +30,7 @@ SRC_URI = "https://download.samba.org/pub/${BPN}/src/${BP}.tar.gz \
            file://CVE-2025-10158.patch \
            file://CVE-2026-41035.patch \
            "
-SRC_URI[sha256sum] = "4e7d9d3f6ed10878c58c5fb724a67dacf4b6aac7340b13e488fb2dc41346f2bb"
+SRC_URI[sha256sum] = "7399e9a6708c32d678a72a63219e96f23be0be2336e50fd1348498d07041df90"
 
 inherit autotools-brokensep
 
-- 
2.35.6


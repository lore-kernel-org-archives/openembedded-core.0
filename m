Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4038.1796795601197957923
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:53:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=dfGTXvwy;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=ahfYpa1h;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2595d0e73-e5b7382f-fb80-4d80-8683-d11e2b618258-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796795600;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=woCEPrlSIYGu5DJcGaKugOW2+p+WL7HcpqmVgJwED4I=;
	b=dfGTXvwyClWJJuCungpW2NywnGFWgN3+7gGTuafdAOZ+8kzfencMO8u5m/i73f1P
	QFh/nuiihyd5L9gyK5utRsClhGghi5nDzmfW9452CcFJnGCSM9j6l+Uhmpc7Lhkli6p
	Sj+3OxWGjlJ638858cotPY7+wre6OYwjJfsll/bw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796795600;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=woCEPrlSIYGu5DJcGaKugOW2+p+WL7HcpqmVgJwED4I=;
	b=ahfYpa1h0wa+FcDZfs8rZjjd5U3Qfhm/K/PM6zwHX9jhFYJQAWkJzQJwKdOf4YHb
	LoG7Bq6oC9DB+EtFaz33YO2i64l9RdhbgDkBFF8THhKaL29BoT8nBSXZj3S+/PfwIs9
	05biuMtx4F0YPln5iA+N2ceGKve0j8fIR0/mBm88=
Content-Type: multipart/mixed; boundary="===============5698800076060377938=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ahmed Merdan <ahmed.merdan@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] cups: upgrading to 2.4.21 SUCCEEDED
Message-ID: <010101a2595d0e73-e5b7382f-fb80-4d80-8683-d11e2b618258-000000@us-west-2.amazonses.com>
Date: Wed, 9 Dec 2026 05:53:20 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:53:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252339

--===============5698800076060377938==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *cups* to *2.4.21* has Succeeded.

Next steps:
    - apply the patch: git am 0001-cups-upgrade-2.4.20-2.4.21.patch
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
From ca0161f893cab9eff4f5626b9003d2285f48132e Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 9 Dec 2026 05:28:14 +0000
Subject: [PATCH] cups: upgrade 2.4.20 -> 2.4.21

v2.4.21 - 2026-12-08
--------------------

- SECURITY-5.5: Mitigated DoS via deffered chunks on IPP connections
  (CVE-2026-118978)
- SECURITY-5.5: The scheduler could hang saving authentication information
  (GHSA-8g82-45xh-j7qh)
- SECURITY-4.3: The IPP parser workaround for broken out-of-band values could
  yield NULL string pointers that later caused a crash (GHSA-x75c-fjjg-wmmp)
- SECURITY-3.3: The scheduler did not protect against malicious clients that
  held multiple open print jobs (CVE-2026-107885 / GHSA-hhw5-qqmc-p6rg)
- SECURITY-3.3: Job ticket comments could cause the scheduler to crash
  (CVE-2026-107655)
- SECURITY-3.3: The scheduler did not prevent malicious clients from changing
  read-only print job attributes (GHSA-3mc2-9qgx-j5rx)
- SECURITY-3.3: The scheduler did not prevent print jobs that directly used a
  printer-specific MIME media type (GHSA-fw5x-gqfr-7jh7)
- SECURITY-3.3: The scheduler did not reserve enough space for certain
  resolution option values (GHSA-56v5-mj3w-4f59)
- SECURITY-3.3: Local certificates used a weak random number generator on some
  platforms (GHSA-f33q-qc2j-585m)
- SECURITY-3.3: The scheduler did not fully validate job subscription
  attributes (GHSA-p6cf-j6h3-rcf7)
- SECURITY-3.3: The scheduler did not always encode octetString options as hex
  or protect against Foomatic driver vulnerabilities (GHSA-w5p3-jrq8-wx4v)
- SECURITY-3.3: The URI parser allowed the host field to contain a domain
  socket path (GHSA-5v9q-84cf-2ww4)
- SECURITY-3.3: The scheduler did not wait for pending jobs to complete before
  deleting a temporary printer (GHSA-hqv8-7q2h-gr4q)
- SECURITY-3.3: The scheduler could crash when purging jobs
  (GHSA-7p2g-2mq7-49vp)
- SECURITY-3.3: The scheduler did not validate the job-sheets attribute group
  (GHSA-xffw-v7h2-9vcf)
- SECURITY-3.3: The scheduler did not protect against extra group separators in
  job creation requests (GHSA-xvwj-4wgx-qjpc)
- SECURITY-3.3: The scheduler did not protect job-priority from invalid values
  (GHSA-572w-qjg6-xvmj)
- SECURITY-2.5: Local authentication tokens could be disclosed and used in a
  replay attack (GHSA-8q78-mrwh-rm85)
- SECURITY-2.3: `cupsGetDests` did not validate printer/server responses
  (GHSA-hp44-ph36-rc52)
- SECURITY-2.3: CUPS-Get-Document did not use the destination printer's policy
  settings (GHSA-prqr-xrqh-456q)
- SECURITY-2.0: Network backends could crash with malicious SNMP supply level
  reporting from a printer, stopping the queue (GHSA-g863-fq3c-86jm,
  GHSA-5cpc-rwrw-jp83)
- Added new `JobTicketComments` directive to "cups-files.conf" to enable job
  ticket comment support.
- Added a USB quirk rule for the Canon PIXMA Pro 9000 (Issue #1818)
- Updated `cupsRasterReadHeader` to reject raster data with a 0 resolution
  (Issue #1771)
- Updated scheduler to better handle speculative browser TLS connections
  (Issue #1799)
- Updated IPP Everywhere queries when setting up queues (Issue #1819)
- Updated the D-Bus notifier to support multiple subscriptions (Issue #1824)
- Updated the documentation for `cupsRasterRead/WritePixels` to be explicit that
  only a single line of raster pixels can be read/written at a time
  (Issue #1838)
- Updated `ppdOpen` to prevent non-standard CustomPageSize parameters
  (Issue #1849)
- Updated `ippValidateAttribute` to allow mixed case for naturalLanguage values
  (Issue #1853)
- Updated the HTTP parser to strip trailing whitespace in header values, reject
  unknown transfer encodings.
- Updated the HTTP parser to skip trailer headers and chunk extensions.
- Updated the HTTP parser to validate Content-Length values.
- Updated the rastertoepson driver to better validate the raster header.
- Updated PPD: job message handling to filter out special characters.
- Fixed builds on systems without Avahi/mDNSResponder (Issue #1739)
- Fixed unintended usage of C99 language feature (Issue #1742)
- Fixed regression in mailto notifier address validation (Issue #1744)
- Fixed a potential integer overflow in the web interface (Issue #1748)
- Fixed regression with setting up temporary queues (Issue #1751)
- Fixed "job-media-sheets-completed" value (Issue #1758)
- Fixed `ippValidateAttribute` not returning `0` for too-long URIs (Issue #1769)
- Fixed `PassEnv` handling of comma separators (Issue #1770)
- Fixed SNMP supply name escaping (Issue #1786)
- Fixed ColorModel/print-color-mode precedence (Issue #1797)
- Fixed timeouts with GNU TLS (Issue #1810)
- Fixed scheduler use-after-free on failed jobs with no history (Issue #1812)
- Fixed scheduler error handling when the MIME database is empty (Issue #1826)
- Fixed support for PWG media sizes without a corresponding PPD size name
  (Issue #1829)
- Fixed printcap file output to filter out control characters from the printer
  description string (Issue #1832)
- Fixed and issue with the scheduler accepting a Send-Document for a closed job
  (Issue #1834)
- Fixed potential IPP file variable expansion error (Issue #1835)
- Fixed a schedul

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 meta/recipes-extended/cups/cups.inc           |  1 -
 .../cups/0001-use-echo-only-in-init.patch     |  2 +-
 ...-don-t-try-to-run-generated-binaries.patch |  2 +-
 ...-fix-multilib-install-file-conflicts.patch |  2 +-
 ...Fix-regression-with-temporary-queues.patch | 43 -------------------
 .../cups/cups/libexecdir.patch                |  2 +-
 .../cups/{cups_2.4.20.bb => cups_2.4.21.bb}   |  2 +-
 7 files changed, 5 insertions(+), 49 deletions(-)
 delete mode 100644 meta/recipes-extended/cups/cups/0005-Fix-regression-with-temporary-queues.patch
 rename meta/recipes-extended/cups/{cups_2.4.20.bb => cups_2.4.21.bb} (51%)

diff --git a/meta/recipes-extended/cups/cups.inc b/meta/recipes-extended/cups/cups.inc
index b7579ff70a..f82fc0a1aa 100644
--- a/meta/recipes-extended/cups/cups.inc
+++ b/meta/recipes-extended/cups/cups.inc
@@ -13,7 +13,6 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/cups-${PV}-source.tar.gz \
            file://0002-don-t-try-to-run-generated-binaries.patch \
            file://libexecdir.patch \
            file://0004-cups-fix-multilib-install-file-conflicts.patch \
-           file://0005-Fix-regression-with-temporary-queues.patch \
            file://volatiles.99_cups \
            file://cups-volatiles.conf \
            "
diff --git a/meta/recipes-extended/cups/cups/0001-use-echo-only-in-init.patch b/meta/recipes-extended/cups/cups/0001-use-echo-only-in-init.patch
index ca92548cbe..b3abe2636b 100644
--- a/meta/recipes-extended/cups/cups/0001-use-echo-only-in-init.patch
+++ b/meta/recipes-extended/cups/cups/0001-use-echo-only-in-init.patch
@@ -1,4 +1,4 @@
-From 4b7e48fb41dce9c10a4c4f91dc9fabfb14b9f1d7 Mon Sep 17 00:00:00 2001
+From 7edf09d0a98bc17cb134e07df3fbfeb8307876ac Mon Sep 17 00:00:00 2001
 From: Saul Wold <sgw@linux.intel.com>
 Date: Thu, 13 Dec 2012 19:03:52 -0800
 Subject: [PATCH] use echo only in init
diff --git a/meta/recipes-extended/cups/cups/0002-don-t-try-to-run-generated-binaries.patch b/meta/recipes-extended/cups/cups/0002-don-t-try-to-run-generated-binaries.patch
index b79b8be307..0837a83e35 100644
--- a/meta/recipes-extended/cups/cups/0002-don-t-try-to-run-generated-binaries.patch
+++ b/meta/recipes-extended/cups/cups/0002-don-t-try-to-run-generated-binaries.patch
@@ -1,4 +1,4 @@
-From 9818e95ed747752e37d792693d3bf971af765084 Mon Sep 17 00:00:00 2001
+From 2d177661006cfd9cb1581ec9777c9afc0bba0994 Mon Sep 17 00:00:00 2001
 From: Koen Kooi <koen@dominion.thruhere.net>
 Date: Sun, 30 Jan 2011 16:37:27 +0100
 Subject: [PATCH] don't try to run generated binaries
diff --git a/meta/recipes-extended/cups/cups/0004-cups-fix-multilib-install-file-conflicts.patch b/meta/recipes-extended/cups/cups/0004-cups-fix-multilib-install-file-conflicts.patch
index 7dd5920338..5a590160c5 100644
--- a/meta/recipes-extended/cups/cups/0004-cups-fix-multilib-install-file-conflicts.patch
+++ b/meta/recipes-extended/cups/cups/0004-cups-fix-multilib-install-file-conflicts.patch
@@ -1,4 +1,4 @@
-From c9c54505f5c1f77d598e8e1baea09a3794a4f5d9 Mon Sep 17 00:00:00 2001
+From 30b9c5de371e570d32dd1c672cfe042d6a449875 Mon Sep 17 00:00:00 2001
 From: Kai Kang <kai.kang@windriver.com>
 Date: Wed, 3 Oct 2018 00:27:11 +0800
 Subject: [PATCH] cups: fix multilib install file conflicts
diff --git a/meta/recipes-extended/cups/cups/0005-Fix-regression-with-temporary-queues.patch b/meta/recipes-extended/cups/cups/0005-Fix-regression-with-temporary-queues.patch
deleted file mode 100644
index 67586dd3d8..0000000000
--- a/meta/recipes-extended/cups/cups/0005-Fix-regression-with-temporary-queues.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From 67dcee9f60a2a1410993510ab00c7203af5c5804 Mon Sep 17 00:00:00 2001
-From: Michael R Sweet <msweet@msweet.org>
-Date: Fri, 9 Oct 2026 12:01:20 -0400
-Subject: [PATCH] Fix regression with temporary queues (Issue #1751)
-
-create_local_printer() took the device URI into device_uri_ptr, but still
-split and stored the former printer-name pointer, so every temporary queue
-got the device URI "://" and failed.
-
-Combines the upstream commits 67dcee9f60 and e11ff1a9e8 on the 2.4.x
-branch, without the CHANGES.md entry.
-
-Upstream-Status: Backport [https://github.com/OpenPrinting/cups/commit/67dcee9f60a2a1410993510ab00c7203af5c5804, https://github.com/OpenPrinting/cups/commit/e11ff1a9e8c6ec71edbaac5d5e5590d11aff64ef]
-Signed-off-by: Markus Volk <f_l_k@t-online.de>
----
-diff --git a/scheduler/ipp.c b/scheduler/ipp.c
-index af8cf12..96364f4 100644
---- a/scheduler/ipp.c
-+++ b/scheduler/ipp.c
-@@ -5796,11 +5796,11 @@ create_local_printer(
- 
-   if (nameptr)
-   {
--    size_t host_len,
--        server_name_len;
-+    size_t	host_len,		/* Length of hostname */
-+		server_name_len;	/* Length of server name */
- 
-     /* Get host name of device URI */
--    httpSeparateURI(HTTP_URI_CODING_ALL, ptr,
-+    httpSeparateURI(HTTP_URI_CODING_ALL, device_uri_ptr,
- 		    scheme, sizeof(scheme), userpass, sizeof(userpass), host,
- 		    sizeof(host), &port, resource, sizeof(resource));
- 
-@@ -5832,7 +5832,7 @@ create_local_printer(
-     cupsdSetDeviceURI(printer, uri);
-   }
-   else
--    cupsdSetDeviceURI(printer, ptr);
-+    cupsdSetDeviceURI(printer, device_uri_ptr);
- 
-   if (printer_geo_location)
-     cupsdSetString(&printer->geo_location, ippGetString(printer_geo_location, 0, NULL));
diff --git a/meta/recipes-extended/cups/cups/libexecdir.patch b/meta/recipes-extended/cups/cups/libexecdir.patch
index 4fdc2d7da4..e0fca703aa 100644
--- a/meta/recipes-extended/cups/cups/libexecdir.patch
+++ b/meta/recipes-extended/cups/cups/libexecdir.patch
@@ -1,4 +1,4 @@
-From 97f71812d2553661ccac15eaf7fd354824339ef8 Mon Sep 17 00:00:00 2001
+From 245d9ef2ff1fbe2702b03799a7fc64165989cb1b Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@arm.com>
 Date: Tue, 13 Jul 2021 12:56:30 +0100
 Subject: [PATCH] Use $libexecdir instead of hardcoding $prefix/lib as this
diff --git a/meta/recipes-extended/cups/cups_2.4.20.bb b/meta/recipes-extended/cups/cups_2.4.21.bb
similarity index 51%
rename from meta/recipes-extended/cups/cups_2.4.20.bb
rename to meta/recipes-extended/cups/cups_2.4.21.bb
index 18ab74c783..6b17a58323 100644
--- a/meta/recipes-extended/cups/cups_2.4.20.bb
+++ b/meta/recipes-extended/cups/cups_2.4.21.bb
@@ -2,4 +2,4 @@ require cups.inc
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
-SRC_URI[sha256sum] = "ab4d9cd7f3e58060091d2b24972223d6401675f11c49b65abf4f6ef31dea22ff"
+SRC_URI[sha256sum] = "7ec48cf2a818266a31f8c38cb4c986c689f7776605de83b352a55e7281bea70f"
-- 
2.47.1


--===============5698800076060377938==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="cups-changelog.txt"

v2.4.21 - 2026-12-08
--------------------

- SECURITY-5.5: Mitigated DoS via deffered chunks on IPP connections
  (CVE-2026-118978)
- SECURITY-5.5: The scheduler could hang saving authentication information
  (GHSA-8g82-45xh-j7qh)
- SECURITY-4.3: The IPP parser workaround for broken out-of-band values could
  yield NULL string pointers that later caused a crash (GHSA-x75c-fjjg-wmmp)
- SECURITY-3.3: The scheduler did not protect against malicious clients that
  held multiple open print jobs (CVE-2026-107885 / GHSA-hhw5-qqmc-p6rg)
- SECURITY-3.3: Job ticket comments could cause the scheduler to crash
  (CVE-2026-107655)
- SECURITY-3.3: The scheduler did not prevent malicious clients from changing
  read-only print job attributes (GHSA-3mc2-9qgx-j5rx)
- SECURITY-3.3: The scheduler did not prevent print jobs that directly used a
  printer-specific MIME media type (GHSA-fw5x-gqfr-7jh7)
- SECURITY-3.3: The scheduler did not reserve enough space for certain
  resolution option values (GHSA-56v5-mj3w-4f59)
- SECURITY-3.3: Local certificates used a weak random number generator on some
  platforms (GHSA-f33q-qc2j-585m)
- SECURITY-3.3: The scheduler did not fully validate job subscription
  attributes (GHSA-p6cf-j6h3-rcf7)
- SECURITY-3.3: The scheduler did not always encode octetString options as hex
  or protect against Foomatic driver vulnerabilities (GHSA-w5p3-jrq8-wx4v)
- SECURITY-3.3: The URI parser allowed the host field to contain a domain
  socket path (GHSA-5v9q-84cf-2ww4)
- SECURITY-3.3: The scheduler did not wait for pending jobs to complete before
  deleting a temporary printer (GHSA-hqv8-7q2h-gr4q)
- SECURITY-3.3: The scheduler could crash when purging jobs
  (GHSA-7p2g-2mq7-49vp)
- SECURITY-3.3: The scheduler did not validate the job-sheets attribute group
  (GHSA-xffw-v7h2-9vcf)
- SECURITY-3.3: The scheduler did not protect against extra group separators in
  job creation requests (GHSA-xvwj-4wgx-qjpc)
- SECURITY-3.3: The scheduler did not protect job-priority from invalid values
  (GHSA-572w-qjg6-xvmj)
- SECURITY-2.5: Local authentication tokens could be disclosed and used in a
  replay attack (GHSA-8q78-mrwh-rm85)
- SECURITY-2.3: `cupsGetDests` did not validate printer/server responses
  (GHSA-hp44-ph36-rc52)
- SECURITY-2.3: CUPS-Get-Document did not use the destination printer's policy
  settings (GHSA-prqr-xrqh-456q)
- SECURITY-2.0: Network backends could crash with malicious SNMP supply level
  reporting from a printer, stopping the queue (GHSA-g863-fq3c-86jm,
  GHSA-5cpc-rwrw-jp83)
- Added new `JobTicketComments` directive to "cups-files.conf" to enable job
  ticket comment support.
- Added a USB quirk rule for the Canon PIXMA Pro 9000 (Issue #1818)
- Updated `cupsRasterReadHeader` to reject raster data with a 0 resolution
  (Issue #1771)
- Updated scheduler to better handle speculative browser TLS connections
  (Issue #1799)
- Updated IPP Everywhere queries when setting up queues (Issue #1819)
- Updated the D-Bus notifier to support multiple subscriptions (Issue #1824)
- Updated the documentation for `cupsRasterRead/WritePixels` to be explicit that
  only a single line of raster pixels can be read/written at a time
  (Issue #1838)
- Updated `ppdOpen` to prevent non-standard CustomPageSize parameters
  (Issue #1849)
- Updated `ippValidateAttribute` to allow mixed case for naturalLanguage values
  (Issue #1853)
- Updated the HTTP parser to strip trailing whitespace in header values, reject
  unknown transfer encodings.
- Updated the HTTP parser to skip trailer headers and chunk extensions.
- Updated the HTTP parser to validate Content-Length values.
- Updated the rastertoepson driver to better validate the raster header.
- Updated PPD: job message handling to filter out special characters.
- Fixed builds on systems without Avahi/mDNSResponder (Issue #1739)
- Fixed unintended usage of C99 language feature (Issue #1742)
- Fixed regression in mailto notifier address validation (Issue #1744)
- Fixed a potential integer overflow in the web interface (Issue #1748)
- Fixed regression with setting up temporary queues (Issue #1751)
- Fixed "job-media-sheets-completed" value (Issue #1758)
- Fixed `ippValidateAttribute` not returning `0` for too-long URIs (Issue #1769)
- Fixed `PassEnv` handling of comma separators (Issue #1770)
- Fixed SNMP supply name escaping (Issue #1786)
- Fixed ColorModel/print-color-mode precedence (Issue #1797)
- Fixed timeouts with GNU TLS (Issue #1810)
- Fixed scheduler use-after-free on failed jobs with no history (Issue #1812)
- Fixed scheduler error handling when the MIME database is empty (Issue #1826)
- Fixed support for PWG media sizes without a corresponding PPD size name
  (Issue #1829)
- Fixed printcap file output to filter out control characters from the printer
  description string (Issue #1832)
- Fixed and issue with the scheduler accepting a Send-Document for a closed job
  (Issue #1834)
- Fixed potential IPP file variable expansion error (Issue #1835)
- Fixed a scheduler busy tracking issue that could "lose" jobs when shutdown or
  restarted (Issue #1837)
- Fixed a potential integer overflow with `pwgMediaForPWG`.
- Fixed a scheduler issue with the encoding of "octetString" options for
  filters (Issue #1831)
- Fixed scheduler handling of CUPS-Get-PPD with a class without a printer or
  PPD (Issue #1851)
- Fixed the loading of the default DigestOptions value.
- Fixed issues related to extension tag values.
- Fixed `httpAddrListen` error handling on Windows.
- Fixed management of name/textWithLanguage language identifiers.
- Fixed `ppdEmitString` buffer overflow with certain custom values.
- Fixed a memory leak on HTTP connections if the content coding for the current
  request or response is interrupted.
- Fixed event logging of moved jobs.
- Fixed an issue when deleting an attribute while iterating over the attributes
  in a message.

  (CVE-2026-107888 / GHSA-qqm8-4q5h-jg55)
  submissions (CVE-2026-107890 / GHSA-wjc4-qhjr-5m5x)
  (CVE-2026-107886 / GHSA-pwg4-pv39-8c22)

--===============5698800076060377938==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/cups/cups-dbg: PKGSIZE changed from 9084464 to 9105096 (+0%)
packages/x86-64-v3-poky-linux/cups/cups-dbg: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-dbg: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-dev: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-dev: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-doc: PKGSIZE changed from 227477 to 227815 (+0%)
packages/x86-64-v3-poky-linux/cups/cups-doc: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-doc: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-lib: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-lib: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-libimage: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-libimage: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-ca: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-ca: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-cs: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-cs: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-da: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-da: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-de: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-de: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-en: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-en: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-es: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-es: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-fr: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-fr: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-it: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-it: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-ja: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-ja: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-pt-br: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-pt-br: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-ru: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-ru: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-locale-zh-cn: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-locale-zh-cn: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-src: PKGSIZE changed from 6020464 to 6038931 (+0%)
packages/x86-64-v3-poky-linux/cups/cups-src: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-src: FILELIST: directory renamed /usr/src/debug/cups/2.4.20/cgi-bin -> /usr/src/debug/cups/2.4.21/cgi-bin, directory renamed /usr/src/debug/cups/2.4.20/filter -> /usr/src/debug/cups/2.4.21/filter, directory renamed /usr/src/debug/cups/2.4.20/systemv -> /usr/src/debug/cups/2.4.21/systemv, directory renamed /usr/src/debug/cups/2.4.20/ppdc -> /usr/src/debug/cups/2.4.21/ppdc, directory renamed /usr/src/debug/cups/2.4.20/monitor -> /usr/src/debug/cups/2.4.21/monitor, directory renamed /usr/src/debug/cups/2.4.20/cups -> /usr/src/debug/cups/2.4.21/cups, directory renamed /usr/src/debug/cups/2.4.20/backend -> /usr/src/debug/cups/2.4.21/backend, directory renamed /usr/src/debug/cups/2.4.20/berkeley -> /usr/src/debug/cups/2.4.21/berkeley, directory renamed /usr/src/debug/cups/2.4.20/scheduler -> /usr/src/debug/cups/2.4.21/scheduler, directory renamed /usr/src/debug/cups/2.4.20/tools -> /usr/src/debug/cups/2.4.21/tools, directory renamed /usr/src/debug/cu
 ps/2.4.20/notifier -> /usr/src/debug/cups/2.4.21/notifier
packages/x86-64-v3-poky-linux/cups/cups-src: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-staticdev: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-staticdev: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups-webif: PKGSIZE changed from 1567826 to 1593171 (+2%)
packages/x86-64-v3-poky-linux/cups/cups-webif: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups-webif: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups/cups: PKGSIZE changed from 7391089 to 7395302 (+0%)
packages/x86-64-v3-poky-linux/cups/cups: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups/cups: PV changed from "2.4.20" to "2.4.21"
packages/x86-64-v3-poky-linux/cups: SRC_URI changed from "https://github.com/OpenPrinting/cups/releases/download/v2.4.20/cups-2.4.20-source.tar.gz file://0001-use-echo-only-in-init.patch file://0002-don-t-try-to-run-generated-binaries.patch file://libexecdir.patch file://0004-cups-fix-multilib-install-file-conflicts.patch file://0005-Fix-regression-with-temporary-queues.patch file://volatiles.99_cups file://cups-volatiles.conf" to "https://github.com/OpenPrinting/cups/releases/download/v2.4.21/cups-2.4.21-source.tar.gz file://0001-use-echo-only-in-init.patch file://0002-don-t-try-to-run-generated-binaries.patch file://libexecdir.patch file://0004-cups-fix-multilib-install-file-conflicts.patch file://volatiles.99_cups file://cups-volatiles.conf"
packages/x86-64-v3-poky-linux/cups: PKGV changed from 2.4.20 [default] to 2.4.21 [default]
packages/x86-64-v3-poky-linux/cups: PV changed from "2.4.20" to "2.4.21"

--===============5698800076060377938==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-cups-upgrade-2.4.20-2.4.21.patch"

RnJvbSBjYTAxNjFmODkzY2FiOWVmZjRmNTYyNmI5MDAzZDIyODVmNDgxMzJlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgOSBEZWMgMjAyNiAwNToyODoxNCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGN1
cHM6IHVwZ3JhZGUgMi40LjIwIC0+IDIuNC4yMQoKdjIuNC4yMSAtIDIwMjYtMTItMDgKLS0tLS0t
LS0tLS0tLS0tLS0tLS0KCi0gU0VDVVJJVFktNS41OiBNaXRpZ2F0ZWQgRG9TIHZpYSBkZWZmZXJl
ZCBjaHVua3Mgb24gSVBQIGNvbm5lY3Rpb25zCiAgKENWRS0yMDI2LTExODk3OCkKLSBTRUNVUklU
WS01LjU6IFRoZSBzY2hlZHVsZXIgY291bGQgaGFuZyBzYXZpbmcgYXV0aGVudGljYXRpb24gaW5m
b3JtYXRpb24KICAoR0hTQS04ZzgyLTQ1eGgtajdxaCkKLSBTRUNVUklUWS00LjM6IFRoZSBJUFAg
cGFyc2VyIHdvcmthcm91bmQgZm9yIGJyb2tlbiBvdXQtb2YtYmFuZCB2YWx1ZXMgY291bGQKICB5
aWVsZCBOVUxMIHN0cmluZyBwb2ludGVycyB0aGF0IGxhdGVyIGNhdXNlZCBhIGNyYXNoIChHSFNB
LXg3NWMtZmpqZy13bW1wKQotIFNFQ1VSSVRZLTMuMzogVGhlIHNjaGVkdWxlciBkaWQgbm90IHBy
b3RlY3QgYWdhaW5zdCBtYWxpY2lvdXMgY2xpZW50cyB0aGF0CiAgaGVsZCBtdWx0aXBsZSBvcGVu
IHByaW50IGpvYnMgKENWRS0yMDI2LTEwNzg4NSAvIEdIU0EtaGh3NS1xcW1jLXA2cmcpCi0gU0VD
VVJJVFktMy4zOiBKb2IgdGlja2V0IGNvbW1lbnRzIGNvdWxkIGNhdXNlIHRoZSBzY2hlZHVsZXIg
dG8gY3Jhc2gKICAoQ1ZFLTIwMjYtMTA3NjU1KQotIFNFQ1VSSVRZLTMuMzogVGhlIHNjaGVkdWxl
ciBkaWQgbm90IHByZXZlbnQgbWFsaWNpb3VzIGNsaWVudHMgZnJvbSBjaGFuZ2luZwogIHJlYWQt
b25seSBwcmludCBqb2IgYXR0cmlidXRlcyAoR0hTQS0zbWMyLTlxZ3gtajVyeCkKLSBTRUNVUklU
WS0zLjM6IFRoZSBzY2hlZHVsZXIgZGlkIG5vdCBwcmV2ZW50IHByaW50IGpvYnMgdGhhdCBkaXJl
Y3RseSB1c2VkIGEKICBwcmludGVyLXNwZWNpZmljIE1JTUUgbWVkaWEgdHlwZSAoR0hTQS1mdzV4
LWdxZnItN2poNykKLSBTRUNVUklUWS0zLjM6IFRoZSBzY2hlZHVsZXIgZGlkIG5vdCByZXNlcnZl
IGVub3VnaCBzcGFjZSBmb3IgY2VydGFpbgogIHJlc29sdXRpb24gb3B0aW9uIHZhbHVlcyAoR0hT
QS01NnY1LW1qM3ctNGY1OSkKLSBTRUNVUklUWS0zLjM6IExvY2FsIGNlcnRpZmljYXRlcyB1c2Vk
IGEgd2VhayByYW5kb20gbnVtYmVyIGdlbmVyYXRvciBvbiBzb21lCiAgcGxhdGZvcm1zIChHSFNB
LWYzM3EtcWMyai01ODVtKQotIFNFQ1VSSVRZLTMuMzogVGhlIHNjaGVkdWxlciBkaWQgbm90IGZ1
bGx5IHZhbGlkYXRlIGpvYiBzdWJzY3JpcHRpb24KICBhdHRyaWJ1dGVzIChHSFNBLXA2Y2YtajZo
My1yY2Y3KQotIFNFQ1VSSVRZLTMuMzogVGhlIHNjaGVkdWxlciBkaWQgbm90IGFsd2F5cyBlbmNv
ZGUgb2N0ZXRTdHJpbmcgb3B0aW9ucyBhcyBoZXgKICBvciBwcm90ZWN0IGFnYWluc3QgRm9vbWF0
aWMgZHJpdmVyIHZ1bG5lcmFiaWxpdGllcyAoR0hTQS13NXAzLWpycTgtd3g0dikKLSBTRUNVUklU
WS0zLjM6IFRoZSBVUkkgcGFyc2VyIGFsbG93ZWQgdGhlIGhvc3QgZmllbGQgdG8gY29udGFpbiBh
IGRvbWFpbgogIHNvY2tldCBwYXRoIChHSFNBLTV2OXEtODRjZi0yd3c0KQotIFNFQ1VSSVRZLTMu
MzogVGhlIHNjaGVkdWxlciBkaWQgbm90IHdhaXQgZm9yIHBlbmRpbmcgam9icyB0byBjb21wbGV0
ZSBiZWZvcmUKICBkZWxldGluZyBhIHRlbXBvcmFyeSBwcmludGVyIChHSFNBLWhxdjgtN3EyaC1n
cjRxKQotIFNFQ1VSSVRZLTMuMzogVGhlIHNjaGVkdWxlciBjb3VsZCBjcmFzaCB3aGVuIHB1cmdp
bmcgam9icwogIChHSFNBLTdwMmctMm1xNy00OXZwKQotIFNFQ1VSSVRZLTMuMzogVGhlIHNjaGVk
dWxlciBkaWQgbm90IHZhbGlkYXRlIHRoZSBqb2Itc2hlZXRzIGF0dHJpYnV0ZSBncm91cAogIChH
SFNBLXhmZnctdjdoMi05dmNmKQotIFNFQ1VSSVRZLTMuMzogVGhlIHNjaGVkdWxlciBkaWQgbm90
IHByb3RlY3QgYWdhaW5zdCBleHRyYSBncm91cCBzZXBhcmF0b3JzIGluCiAgam9iIGNyZWF0aW9u
IHJlcXVlc3RzIChHSFNBLXh2d2otNHdneC1xanBjKQotIFNFQ1VSSVRZLTMuMzogVGhlIHNjaGVk
dWxlciBkaWQgbm90IHByb3RlY3Qgam9iLXByaW9yaXR5IGZyb20gaW52YWxpZCB2YWx1ZXMKICAo
R0hTQS01NzJ3LXFqZzYteHZtaikKLSBTRUNVUklUWS0yLjU6IExvY2FsIGF1dGhlbnRpY2F0aW9u
IHRva2VucyBjb3VsZCBiZSBkaXNjbG9zZWQgYW5kIHVzZWQgaW4gYQogIHJlcGxheSBhdHRhY2sg
KEdIU0EtOHE3OC1tcndoLXJtODUpCi0gU0VDVVJJVFktMi4zOiBgY3Vwc0dldERlc3RzYCBkaWQg
bm90IHZhbGlkYXRlIHByaW50ZXIvc2VydmVyIHJlc3BvbnNlcwogIChHSFNBLWhwNDQtcGgzNi1y
YzUyKQotIFNFQ1VSSVRZLTIuMzogQ1VQUy1HZXQtRG9jdW1lbnQgZGlkIG5vdCB1c2UgdGhlIGRl
c3RpbmF0aW9uIHByaW50ZXIncyBwb2xpY3kKICBzZXR0aW5ncyAoR0hTQS1wcnFyLXhycWgtNDU2
cSkKLSBTRUNVUklUWS0yLjA6IE5ldHdvcmsgYmFja2VuZHMgY291bGQgY3Jhc2ggd2l0aCBtYWxp
Y2lvdXMgU05NUCBzdXBwbHkgbGV2ZWwKICByZXBvcnRpbmcgZnJvbSBhIHByaW50ZXIsIHN0b3Bw
aW5nIHRoZSBxdWV1ZSAoR0hTQS1nODYzLWZxM2MtODZqbSwKICBHSFNBLTVjcGMtcndydy1qcDgz
KQotIEFkZGVkIG5ldyBgSm9iVGlja2V0Q29tbWVudHNgIGRpcmVjdGl2ZSB0byAiY3Vwcy1maWxl
cy5jb25mIiB0byBlbmFibGUgam9iCiAgdGlja2V0IGNvbW1lbnQgc3VwcG9ydC4KLSBBZGRlZCBh
IFVTQiBxdWlyayBydWxlIGZvciB0aGUgQ2Fub24gUElYTUEgUHJvIDkwMDAgKElzc3VlICMxODE4
KQotIFVwZGF0ZWQgYGN1cHNSYXN0ZXJSZWFkSGVhZGVyYCB0byByZWplY3QgcmFzdGVyIGRhdGEg
d2l0aCBhIDAgcmVzb2x1dGlvbgogIChJc3N1ZSAjMTc3MSkKLSBVcGRhdGVkIHNjaGVkdWxlciB0
byBiZXR0ZXIgaGFuZGxlIHNwZWN1bGF0aXZlIGJyb3dzZXIgVExTIGNvbm5lY3Rpb25zCiAgKElz
c3VlICMxNzk5KQotIFVwZGF0ZWQgSVBQIEV2ZXJ5d2hlcmUgcXVlcmllcyB3aGVuIHNldHRpbmcg
dXAgcXVldWVzIChJc3N1ZSAjMTgxOSkKLSBVcGRhdGVkIHRoZSBELUJ1cyBub3RpZmllciB0byBz
dXBwb3J0IG11bHRpcGxlIHN1YnNjcmlwdGlvbnMgKElzc3VlICMxODI0KQotIFVwZGF0ZWQgdGhl
IGRvY3VtZW50YXRpb24gZm9yIGBjdXBzUmFzdGVyUmVhZC9Xcml0ZVBpeGVsc2AgdG8gYmUgZXhw
bGljaXQgdGhhdAogIG9ubHkgYSBzaW5nbGUgbGluZSBvZiByYXN0ZXIgcGl4ZWxzIGNhbiBiZSBy
ZWFkL3dyaXR0ZW4gYXQgYSB0aW1lCiAgKElzc3VlICMxODM4KQotIFVwZGF0ZWQgYHBwZE9wZW5g
IHRvIHByZXZlbnQgbm9uLXN0YW5kYXJkIEN1c3RvbVBhZ2VTaXplIHBhcmFtZXRlcnMKICAoSXNz
dWUgIzE4NDkpCi0gVXBkYXRlZCBgaXBwVmFsaWRhdGVBdHRyaWJ1dGVgIHRvIGFsbG93IG1peGVk
IGNhc2UgZm9yIG5hdHVyYWxMYW5ndWFnZSB2YWx1ZXMKICAoSXNzdWUgIzE4NTMpCi0gVXBkYXRl
ZCB0aGUgSFRUUCBwYXJzZXIgdG8gc3RyaXAgdHJhaWxpbmcgd2hpdGVzcGFjZSBpbiBoZWFkZXIg
dmFsdWVzLCByZWplY3QKICB1bmtub3duIHRyYW5zZmVyIGVuY29kaW5ncy4KLSBVcGRhdGVkIHRo
ZSBIVFRQIHBhcnNlciB0byBza2lwIHRyYWlsZXIgaGVhZGVycyBhbmQgY2h1bmsgZXh0ZW5zaW9u
cy4KLSBVcGRhdGVkIHRoZSBIVFRQIHBhcnNlciB0byB2YWxpZGF0ZSBDb250ZW50LUxlbmd0aCB2
YWx1ZXMuCi0gVXBkYXRlZCB0aGUgcmFzdGVydG9lcHNvbiBkcml2ZXIgdG8gYmV0dGVyIHZhbGlk
YXRlIHRoZSByYXN0ZXIgaGVhZGVyLgotIFVwZGF0ZWQgUFBEOiBqb2IgbWVzc2FnZSBoYW5kbGlu
ZyB0byBmaWx0ZXIgb3V0IHNwZWNpYWwgY2hhcmFjdGVycy4KLSBGaXhlZCBidWlsZHMgb24gc3lz
dGVtcyB3aXRob3V0IEF2YWhpL21ETlNSZXNwb25kZXIgKElzc3VlICMxNzM5KQotIEZpeGVkIHVu
aW50ZW5kZWQgdXNhZ2Ugb2YgQzk5IGxhbmd1YWdlIGZlYXR1cmUgKElzc3VlICMxNzQyKQotIEZp
eGVkIHJlZ3Jlc3Npb24gaW4gbWFpbHRvIG5vdGlmaWVyIGFkZHJlc3MgdmFsaWRhdGlvbiAoSXNz
dWUgIzE3NDQpCi0gRml4ZWQgYSBwb3RlbnRpYWwgaW50ZWdlciBvdmVyZmxvdyBpbiB0aGUgd2Vi
IGludGVyZmFjZSAoSXNzdWUgIzE3NDgpCi0gRml4ZWQgcmVncmVzc2lvbiB3aXRoIHNldHRpbmcg
dXAgdGVtcG9yYXJ5IHF1ZXVlcyAoSXNzdWUgIzE3NTEpCi0gRml4ZWQgImpvYi1tZWRpYS1zaGVl
dHMtY29tcGxldGVkIiB2YWx1ZSAoSXNzdWUgIzE3NTgpCi0gRml4ZWQgYGlwcFZhbGlkYXRlQXR0
cmlidXRlYCBub3QgcmV0dXJuaW5nIGAwYCBmb3IgdG9vLWxvbmcgVVJJcyAoSXNzdWUgIzE3Njkp
Ci0gRml4ZWQgYFBhc3NFbnZgIGhhbmRsaW5nIG9mIGNvbW1hIHNlcGFyYXRvcnMgKElzc3VlICMx
NzcwKQotIEZpeGVkIFNOTVAgc3VwcGx5IG5hbWUgZXNjYXBpbmcgKElzc3VlICMxNzg2KQotIEZp
eGVkIENvbG9yTW9kZWwvcHJpbnQtY29sb3ItbW9kZSBwcmVjZWRlbmNlIChJc3N1ZSAjMTc5NykK
LSBGaXhlZCB0aW1lb3V0cyB3aXRoIEdOVSBUTFMgKElzc3VlICMxODEwKQotIEZpeGVkIHNjaGVk
dWxlciB1c2UtYWZ0ZXItZnJlZSBvbiBmYWlsZWQgam9icyB3aXRoIG5vIGhpc3RvcnkgKElzc3Vl
ICMxODEyKQotIEZpeGVkIHNjaGVkdWxlciBlcnJvciBoYW5kbGluZyB3aGVuIHRoZSBNSU1FIGRh
dGFiYXNlIGlzIGVtcHR5IChJc3N1ZSAjMTgyNikKLSBGaXhlZCBzdXBwb3J0IGZvciBQV0cgbWVk
aWEgc2l6ZXMgd2l0aG91dCBhIGNvcnJlc3BvbmRpbmcgUFBEIHNpemUgbmFtZQogIChJc3N1ZSAj
MTgyOSkKLSBGaXhlZCBwcmludGNhcCBmaWxlIG91dHB1dCB0byBmaWx0ZXIgb3V0IGNvbnRyb2wg
Y2hhcmFjdGVycyBmcm9tIHRoZSBwcmludGVyCiAgZGVzY3JpcHRpb24gc3RyaW5nIChJc3N1ZSAj
MTgzMikKLSBGaXhlZCBhbmQgaXNzdWUgd2l0aCB0aGUgc2NoZWR1bGVyIGFjY2VwdGluZyBhIFNl
bmQtRG9jdW1lbnQgZm9yIGEgY2xvc2VkIGpvYgogIChJc3N1ZSAjMTgzNCkKLSBGaXhlZCBwb3Rl
bnRpYWwgSVBQIGZpbGUgdmFyaWFibGUgZXhwYW5zaW9uIGVycm9yIChJc3N1ZSAjMTgzNSkKLSBG
aXhlZCBhIHNjaGVkdWwKCltDaGFuZ2Vsb2cgdHJ1bmNhdGVkIGFzIGl0IGV4Y2VlZHMgNTAwMCBj
aGFyYWN0ZXJzOwp0aGUgZnVsbCBjaGFuZ2Vsb2cgY2FuIGJlIGZvdW5kIGluIGFuIGF0dGFjaG1l
bnQgdG8gdGhlIEFVSCBlbWFpbF0KLS0tCiBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3Vwcy9jdXBz
LmluYyAgICAgICAgICAgfCAgMSAtCiAuLi4vY3Vwcy8wMDAxLXVzZS1lY2hvLW9ubHktaW4taW5p
dC5wYXRjaCAgICAgfCAgMiArLQogLi4uLWRvbi10LXRyeS10by1ydW4tZ2VuZXJhdGVkLWJpbmFy
aWVzLnBhdGNoIHwgIDIgKy0KIC4uLi1maXgtbXVsdGlsaWItaW5zdGFsbC1maWxlLWNvbmZsaWN0
cy5wYXRjaCB8ICAyICstCiAuLi5GaXgtcmVncmVzc2lvbi13aXRoLXRlbXBvcmFyeS1xdWV1ZXMu
cGF0Y2ggfCA0MyAtLS0tLS0tLS0tLS0tLS0tLS0tCiAuLi4vY3Vwcy9jdXBzL2xpYmV4ZWNkaXIu
cGF0Y2ggICAgICAgICAgICAgICAgfCAgMiArLQogLi4uL2N1cHMve2N1cHNfMi40LjIwLmJiID0+
IGN1cHNfMi40LjIxLmJifSAgIHwgIDIgKy0KIDcgZmlsZXMgY2hhbmdlZCwgNSBpbnNlcnRpb25z
KCspLCA0OSBkZWxldGlvbnMoLSkKIGRlbGV0ZSBtb2RlIDEwMDY0NCBtZXRhL3JlY2lwZXMtZXh0
ZW5kZWQvY3Vwcy9jdXBzLzAwMDUtRml4LXJlZ3Jlc3Npb24td2l0aC10ZW1wb3JhcnktcXVldWVz
LnBhdGNoCiByZW5hbWUgbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2N1cHMve2N1cHNfMi40LjIwLmJi
ID0+IGN1cHNfMi40LjIxLmJifSAoNTElKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1leHRl
bmRlZC9jdXBzL2N1cHMuaW5jIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2N1cHMvY3Vwcy5pbmMK
aW5kZXggYjc1NzlmZjcwYS4uZjgyZmMwYTFhYSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4
dGVuZGVkL2N1cHMvY3Vwcy5pbmMKKysrIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2N1cHMvY3Vw
cy5pbmMKQEAgLTEzLDcgKzEzLDYgQEAgU1JDX1VSSSA9ICIke0dJVEhVQl9CQVNFX1VSSX0vZG93
bmxvYWQvdiR7UFZ9L2N1cHMtJHtQVn0tc291cmNlLnRhci5neiBcCiAgICAgICAgICAgIGZpbGU6
Ly8wMDAyLWRvbi10LXRyeS10by1ydW4tZ2VuZXJhdGVkLWJpbmFyaWVzLnBhdGNoIFwKICAgICAg
ICAgICAgZmlsZTovL2xpYmV4ZWNkaXIucGF0Y2ggXAogICAgICAgICAgICBmaWxlOi8vMDAwNC1j
dXBzLWZpeC1tdWx0aWxpYi1pbnN0YWxsLWZpbGUtY29uZmxpY3RzLnBhdGNoIFwKLSAgICAgICAg
ICAgZmlsZTovLzAwMDUtRml4LXJlZ3Jlc3Npb24td2l0aC10ZW1wb3JhcnktcXVldWVzLnBhdGNo
IFwKICAgICAgICAgICAgZmlsZTovL3ZvbGF0aWxlcy45OV9jdXBzIFwKICAgICAgICAgICAgZmls
ZTovL2N1cHMtdm9sYXRpbGVzLmNvbmYgXAogICAgICAgICAgICAiCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtZXh0ZW5kZWQvY3Vwcy9jdXBzLzAwMDEtdXNlLWVjaG8tb25seS1pbi1pbml0LnBh
dGNoIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2N1cHMvY3Vwcy8wMDAxLXVzZS1lY2hvLW9ubHkt
aW4taW5pdC5wYXRjaAppbmRleCBjYTkyNTQ4Y2JlLi5iM2FiZTI2MzZiIDEwMDY0NAotLS0gYS9t
ZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3Vwcy9jdXBzLzAwMDEtdXNlLWVjaG8tb25seS1pbi1pbml0
LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9jdXBzL2N1cHMvMDAwMS11c2UtZWNo
by1vbmx5LWluLWluaXQucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDRiN2U0OGZiNDFkY2U5
YzEwYTRjNGY5MWRjOWZhYmZiMTRiOWYxZDcgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9t
IDdlZGYwOWQwYTk4YmMxN2NiMTM0ZTA3ZGYzZmJmZWI4MzA3ODc2YWMgTW9uIFNlcCAxNyAwMDow
MDowMCAyMDAxCiBGcm9tOiBTYXVsIFdvbGQgPHNnd0BsaW51eC5pbnRlbC5jb20+CiBEYXRlOiBU
aHUsIDEzIERlYyAyMDEyIDE5OjAzOjUyIC0wODAwCiBTdWJqZWN0OiBbUEFUQ0hdIHVzZSBlY2hv
IG9ubHkgaW4gaW5pdApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2N1cHMvY3Vw
cy8wMDAyLWRvbi10LXRyeS10by1ydW4tZ2VuZXJhdGVkLWJpbmFyaWVzLnBhdGNoIGIvbWV0YS9y
ZWNpcGVzLWV4dGVuZGVkL2N1cHMvY3Vwcy8wMDAyLWRvbi10LXRyeS10by1ydW4tZ2VuZXJhdGVk
LWJpbmFyaWVzLnBhdGNoCmluZGV4IGI3OWI4YmUzMDcuLjA4MzdhODNlMzUgMTAwNjQ0Ci0tLSBh
L21ldGEvcmVjaXBlcy1leHRlbmRlZC9jdXBzL2N1cHMvMDAwMi1kb24tdC10cnktdG8tcnVuLWdl
bmVyYXRlZC1iaW5hcmllcy5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3Vwcy9j
dXBzLzAwMDItZG9uLXQtdHJ5LXRvLXJ1bi1nZW5lcmF0ZWQtYmluYXJpZXMucGF0Y2gKQEAgLTEs
NCArMSw0IEBACi1Gcm9tIDk4MThlOTVlZDc0Nzc1MmUzN2Q3OTI2OTNkM2JmOTcxYWY3NjUwODQg
TW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDJkMTc3NjYxMDA2Y2ZkOWNiMTU4MWVjOTc3
N2M5YWZjMGJiYTA5OTQgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBLb2VuIEtvb2kg
PGtvZW5AZG9taW5pb24udGhydWhlcmUubmV0PgogRGF0ZTogU3VuLCAzMCBKYW4gMjAxMSAxNjoz
NzoyNyArMDEwMAogU3ViamVjdDogW1BBVENIXSBkb24ndCB0cnkgdG8gcnVuIGdlbmVyYXRlZCBi
aW5hcmllcwpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2N1cHMvY3Vwcy8wMDA0
LWN1cHMtZml4LW11bHRpbGliLWluc3RhbGwtZmlsZS1jb25mbGljdHMucGF0Y2ggYi9tZXRhL3Jl
Y2lwZXMtZXh0ZW5kZWQvY3Vwcy9jdXBzLzAwMDQtY3Vwcy1maXgtbXVsdGlsaWItaW5zdGFsbC1m
aWxlLWNvbmZsaWN0cy5wYXRjaAppbmRleCA3ZGQ1OTIwMzM4Li41YTU5MDE2MGM1IDEwMDY0NAot
LS0gYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3Vwcy9jdXBzLzAwMDQtY3Vwcy1maXgtbXVsdGls
aWItaW5zdGFsbC1maWxlLWNvbmZsaWN0cy5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5k
ZWQvY3Vwcy9jdXBzLzAwMDQtY3Vwcy1maXgtbXVsdGlsaWItaW5zdGFsbC1maWxlLWNvbmZsaWN0
cy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gYzljNTQ1MDVmNWMxZjc3ZDU5OGU4ZTFiYWVh
MDlhMzc5NGE0ZjVkOSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gMzBiOWM1ZGUzNzFl
NTcwZDMyZGQxYzY3MmNmZTA0MmQ2YTQ0OTg3NSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZy
b206IEthaSBLYW5nIDxrYWkua2FuZ0B3aW5kcml2ZXIuY29tPgogRGF0ZTogV2VkLCAzIE9jdCAy
MDE4IDAwOjI3OjExICswODAwCiBTdWJqZWN0OiBbUEFUQ0hdIGN1cHM6IGZpeCBtdWx0aWxpYiBp
bnN0YWxsIGZpbGUgY29uZmxpY3RzCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQv
Y3Vwcy9jdXBzLzAwMDUtRml4LXJlZ3Jlc3Npb24td2l0aC10ZW1wb3JhcnktcXVldWVzLnBhdGNo
IGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2N1cHMvY3Vwcy8wMDA1LUZpeC1yZWdyZXNzaW9uLXdp
dGgtdGVtcG9yYXJ5LXF1ZXVlcy5wYXRjaApkZWxldGVkIGZpbGUgbW9kZSAxMDA2NDQKaW5kZXgg
Njc1ODZkZDNkOC4uMDAwMDAwMDAwMAotLS0gYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3Vwcy9j
dXBzLzAwMDUtRml4LXJlZ3Jlc3Npb24td2l0aC10ZW1wb3JhcnktcXVldWVzLnBhdGNoCisrKyAv
ZGV2L251bGwKQEAgLTEsNDMgKzAsMCBAQAotRnJvbSA2N2RjZWU5ZjYwYTJhMTQxMDk5MzUxMGFi
MDBjNzIwM2FmNWM1ODA0IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQotRnJvbTogTWljaGFlbCBS
IFN3ZWV0IDxtc3dlZXRAbXN3ZWV0Lm9yZz4KLURhdGU6IEZyaSwgOSBPY3QgMjAyNiAxMjowMToy
MCAtMDQwMAotU3ViamVjdDogW1BBVENIXSBGaXggcmVncmVzc2lvbiB3aXRoIHRlbXBvcmFyeSBx
dWV1ZXMgKElzc3VlICMxNzUxKQotCi1jcmVhdGVfbG9jYWxfcHJpbnRlcigpIHRvb2sgdGhlIGRl
dmljZSBVUkkgaW50byBkZXZpY2VfdXJpX3B0ciwgYnV0IHN0aWxsCi1zcGxpdCBhbmQgc3RvcmVk
IHRoZSBmb3JtZXIgcHJpbnRlci1uYW1lIHBvaW50ZXIsIHNvIGV2ZXJ5IHRlbXBvcmFyeSBxdWV1
ZQotZ290IHRoZSBkZXZpY2UgVVJJICI6Ly8iIGFuZCBmYWlsZWQuCi0KLUNvbWJpbmVzIHRoZSB1
cHN0cmVhbSBjb21taXRzIDY3ZGNlZTlmNjAgYW5kIGUxMWZmMWE5ZTggb24gdGhlIDIuNC54Ci1i
cmFuY2gsIHdpdGhvdXQgdGhlIENIQU5HRVMubWQgZW50cnkuCi0KLVVwc3RyZWFtLVN0YXR1czog
QmFja3BvcnQgW2h0dHBzOi8vZ2l0aHViLmNvbS9PcGVuUHJpbnRpbmcvY3Vwcy9jb21taXQvNjdk
Y2VlOWY2MGEyYTE0MTA5OTM1MTBhYjAwYzcyMDNhZjVjNTgwNCwgaHR0cHM6Ly9naXRodWIuY29t
L09wZW5QcmludGluZy9jdXBzL2NvbW1pdC9lMTFmZjFhOWU4YzZlYzcxZWRiYWFjNWQ1ZTU1OTBk
MTFhZmY2NGVmXQotU2lnbmVkLW9mZi1ieTogTWFya3VzIFZvbGsgPGZfbF9rQHQtb25saW5lLmRl
PgotLS0tCi1kaWZmIC0tZ2l0IGEvc2NoZWR1bGVyL2lwcC5jIGIvc2NoZWR1bGVyL2lwcC5jCi1p
bmRleCBhZjhjZjEyLi45NjM2NGY0IDEwMDY0NAotLS0tIGEvc2NoZWR1bGVyL2lwcC5jCi0rKysg
Yi9zY2hlZHVsZXIvaXBwLmMKLUBAIC01Nzk2LDExICs1Nzk2LDExIEBAIGNyZWF0ZV9sb2NhbF9w
cmludGVyKAotIAotICAgaWYgKG5hbWVwdHIpCi0gICB7Ci0tICAgIHNpemVfdCBob3N0X2xlbiwK
LS0gICAgICAgIHNlcnZlcl9uYW1lX2xlbjsKLSsgICAgc2l6ZV90CWhvc3RfbGVuLAkJLyogTGVu
Z3RoIG9mIGhvc3RuYW1lICovCi0rCQlzZXJ2ZXJfbmFtZV9sZW47CS8qIExlbmd0aCBvZiBzZXJ2
ZXIgbmFtZSAqLwotIAotICAgICAvKiBHZXQgaG9zdCBuYW1lIG9mIGRldmljZSBVUkkgKi8KLS0g
ICAgaHR0cFNlcGFyYXRlVVJJKEhUVFBfVVJJX0NPRElOR19BTEwsIHB0ciwKLSsgICAgaHR0cFNl
cGFyYXRlVVJJKEhUVFBfVVJJX0NPRElOR19BTEwsIGRldmljZV91cmlfcHRyLAotIAkJICAgIHNj
aGVtZSwgc2l6ZW9mKHNjaGVtZSksIHVzZXJwYXNzLCBzaXplb2YodXNlcnBhc3MpLCBob3N0LAot
IAkJICAgIHNpemVvZihob3N0KSwgJnBvcnQsIHJlc291cmNlLCBzaXplb2YocmVzb3VyY2UpKTsK
LSAKLUBAIC01ODMyLDcgKzU4MzIsNyBAQCBjcmVhdGVfbG9jYWxfcHJpbnRlcigKLSAgICAgY3Vw
c2RTZXREZXZpY2VVUkkocHJpbnRlciwgdXJpKTsKLSAgIH0KLSAgIGVsc2UKLS0gICAgY3Vwc2RT
ZXREZXZpY2VVUkkocHJpbnRlciwgcHRyKTsKLSsgICAgY3Vwc2RTZXREZXZpY2VVUkkocHJpbnRl
ciwgZGV2aWNlX3VyaV9wdHIpOwotIAotICAgaWYgKHByaW50ZXJfZ2VvX2xvY2F0aW9uKQotICAg
ICBjdXBzZFNldFN0cmluZygmcHJpbnRlci0+Z2VvX2xvY2F0aW9uLCBpcHBHZXRTdHJpbmcocHJp
bnRlcl9nZW9fbG9jYXRpb24sIDAsIE5VTEwpKTsKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1l
eHRlbmRlZC9jdXBzL2N1cHMvbGliZXhlY2Rpci5wYXRjaCBiL21ldGEvcmVjaXBlcy1leHRlbmRl
ZC9jdXBzL2N1cHMvbGliZXhlY2Rpci5wYXRjaAppbmRleCA0ZmRjMmQ3ZGE0Li5lMGZjYTcwM2Fh
IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3Vwcy9jdXBzL2xpYmV4ZWNkaXIu
cGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2N1cHMvY3Vwcy9saWJleGVjZGlyLnBh
dGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSA5N2Y3MTgxMmQyNTUzNjYxY2NhYzE1ZWFmN2ZkMzU0
ODI0MzM5ZWY4IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSAyNDVkOWVmMmZmMWZiZTI3
MDJiMDM3OTlhN2ZjNjQxNjU5ODljYjFiIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTog
Um9zcyBCdXJ0b24gPHJvc3MuYnVydG9uQGFybS5jb20+CiBEYXRlOiBUdWUsIDEzIEp1bCAyMDIx
IDEyOjU2OjMwICswMTAwCiBTdWJqZWN0OiBbUEFUQ0hdIFVzZSAkbGliZXhlY2RpciBpbnN0ZWFk
IG9mIGhhcmRjb2RpbmcgJHByZWZpeC9saWIgYXMgdGhpcwpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNp
cGVzLWV4dGVuZGVkL2N1cHMvY3Vwc18yLjQuMjAuYmIgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQv
Y3Vwcy9jdXBzXzIuNC4yMS5iYgpzaW1pbGFyaXR5IGluZGV4IDUxJQpyZW5hbWUgZnJvbSBtZXRh
L3JlY2lwZXMtZXh0ZW5kZWQvY3Vwcy9jdXBzXzIuNC4yMC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNp
cGVzLWV4dGVuZGVkL2N1cHMvY3Vwc18yLjQuMjEuYmIKaW5kZXggMThhYjc0Yzc4My4uNmIxN2E1
ODMyMyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2N1cHMvY3Vwc18yLjQuMjAu
YmIKKysrIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2N1cHMvY3Vwc18yLjQuMjEuYmIKQEAgLTIs
NCArMiw0IEBAIHJlcXVpcmUgY3Vwcy5pbmMKIAogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8v
TElDRU5TRTttZDU9M2I4M2VmOTYzODdmMTQ2NTVmYzg1NGRkYzNjNmJkNTciCiAKLVNSQ19VUklb
c2hhMjU2c3VtXSA9ICJhYjRkOWNkN2YzZTU4MDYwMDkxZDJiMjQ5NzIyMjNkNjQwMTY3NWYxMWM0
OWI2NWFiZjRmNmVmMzFkZWEyMmZmIgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjdlYzQ4Y2YyYTgx
ODI2NmEzMWY4YzM4Y2I0Yzk4NmM2ODlmNzc3NjYwNWRlODNiMzUyYTU1ZTcyODFiZWE3MGYiCi0t
IAoyLjQ3LjEKCg==

--===============5698800076060377938==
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

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-5ff3f853f9edbc193ea026f49b8d9c4a876dab9f"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:5ff3f853f9edbc193ea026f49b8d9c4a876dab9f"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 529 Local 493 Mirrors 0 Missed 36 Current 274 (93% match, 95% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 310 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_populate_lic_setscene)
NOTE: Running setscene task 371 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_create_spdx_setscene)
NOTE: Running setscene task 373 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 375 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 376 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 385 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 386 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_create_spdx_setscene)
NOTE: Running setscene task 388 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 389 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_spdx_setscene)
NOTE: Running setscene task 390 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 392 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_recipe_qa_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe cups-2.4.21-r0: task do_populate_lic_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libdaemon-0.14-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_create_spdx_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe procps-4.0.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 395 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_create_recipe_spdx_setscene)
NOTE: recipe cups-2.4.21-r0: task do_populate_lic_setscene: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 396 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 397 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 398 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 399 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 400 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 401 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 402 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 403 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 405 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 406 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 407 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 408 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 414 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 416 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 417 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_packagedata_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libdaemon-0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_packagedata_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 419 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_populate_sysroot_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 422 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 423 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe kmod-34.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 426 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 427 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_packagedata_setscene)
NOTE: Running setscene task 428 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libcap-2.78-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 429 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 430 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_packagedata_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 431 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 432 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 434 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 435 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_populate_sysroot_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 436 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 437 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 438 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_recipe_qa_setscene)
NOTE: recipe libdaemon-0.14-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 439 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_populate_sysroot_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_packagedata_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libdaemon-0.14-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 440 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libusb1-1.0.30-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 441 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 442 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe avahi-0.9~rc5-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 443 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_spdx_setscene)
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe kmod-34.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 444 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_spdx_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 446 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 447 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 450 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 451 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_recipe_qa_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 452 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb:do_recipe_qa_setscene)
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/dbus/1.16.4/temp/log.do_packagedata_setscene.1253073
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Running setscene task 453 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libusb1-1.0.30-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 455 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 456 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 460 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_package_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libjpeg-turbo-1_3.2.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 461 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 462 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_spdx_setscene)
NOTE: Running setscene task 463 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 464 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 465 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 466 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 467 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 468 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 469 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 470 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_spdx_setscene)
NOTE: Running setscene task 471 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 474 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 476 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 478 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 479 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_packagedata_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 480 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_spdx_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 481 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 482 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 483 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 484 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_recipe_qa_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 486 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_spdx_setscene)
NOTE: Running setscene task 487 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libdaemon/libdaemon_0.14.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 488 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 489 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 490 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 491 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe kmod-34.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 493 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 494 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe kmod-34.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 497 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_recipe_qa_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 498 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libdaemon-0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 499 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_spdx_setscene)
NOTE: recipe kmod-34.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 500 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 501 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_spdx_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libdaemon-0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 502 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 503 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 504 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 505 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 506 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 507 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 508 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 509 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 510 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe kmod-34.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 511 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 512 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 513 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 514 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 515 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 516 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_package_setscene: Started
NOTE: Running setscene task 517 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 773 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_fetch)
NOTE: Running task 775 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_fetch)
NOTE: Running setscene task 518 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 519 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 520 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 521 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 522 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 523 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 524 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 525 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 526 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe libusb1-1.0.30-r0: task do_fetch: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 527 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 528 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 529 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_fetch: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 530 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libusb1-1.0.30-r0: task do_fetch: Succeeded
NOTE: Running setscene task 531 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 783 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_unpack)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 532 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 803 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_recipe_qa)
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 805 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libusb1-1.0.30-r0: task do_unpack: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe procps-4.0.7-r0: task do_fetch: Started
NOTE: recipe cups-2.4.21-r0: task do_recipe_qa: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 533 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 534 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 535 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libusb1-1.0.30-r0: task do_unpack: Succeeded
NOTE: Running task 848 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_patch)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe cups-2.4.21-r0: task do_recipe_qa: Succeeded
NOTE: recipe libusb1-1.0.30-r0: task do_patch: Started
NOTE: Running task 849 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_fetch)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 536 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 537 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libusb1-1.0.30-r0: task do_patch: Succeeded
NOTE: recipe cups-2.4.21-r0: task do_fetch: Started
NOTE: Running task 850 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_deploy_source_date_epoch)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe cups-2.4.21-r0: task do_fetch: Succeeded
NOTE: Running task 851 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_unpack)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libusb1-1.0.30-r0: task do_deploy_source_date_epoch: Started
NOTE: Running setscene task 538 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 539 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe cups-2.4.21-r0: task do_unpack: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 540 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 541 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: Running setscene task 542 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 543 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 544 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe dbus-1.16.4-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 545 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 547 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 548 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_packagedata_setscene)
NOTE: Running setscene task 549 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 550 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 551 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_packagedata_setscene)
NOTE: Running setscene task 552 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: recipe cups-2.4.21-r0: task do_unpack: Succeeded
NOTE: Running setscene task 553 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_populate_sysroot_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_fetch: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 556 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_populate_sysroot_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 557 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_packagedata_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 558 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 560 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 561 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 562 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 563 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libusb1-1.0.30-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 565 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 566 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 570 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_packagedata_setscene)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_deploy_source_date_epoch unihash changed to d82010f5f6bd1f785d61926e0d0f3c9c058030ea408fae91e7fdc261fe1c3a37
NOTE: Running setscene task 558 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe dbus-1.16.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 560 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_packagedata_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 563 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 567 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_recipe_qa_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 568 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 571 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 577 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 579 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 586 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_populate_sysroot_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 587 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 588 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_recipe_qa_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 874 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_unpack)
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 592 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_packagedata_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 905 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_patch)
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 922 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_create_recipe_spdx)
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 925 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: Running task 933 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_create_recipe_spdx)
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_unpack: Started
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 594 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 595 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 596 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 597 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_packagedata_setscene)
NOTE: recipe cups-2.4.21-r0: task do_patch: Started
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libusb1-1.0.30-r0: task do_create_recipe_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 598 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 601 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_recipe_qa_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running setscene task 602 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe procps-4.0.7-r0: task do_create_recipe_spdx: Started
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 605 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 606 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 607 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 608 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 611 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_populate_sysroot_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 612 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_packagedata_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 613 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_packagedata_setscene)
NOTE: Running setscene task 615 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 616 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_populate_sysroot_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 617 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe libusb1-1.0.30-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running setscene task 618 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_recipe_qa_setscene)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 623 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_packagedata_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 624 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_recipe_qa_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 625 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_populate_sysroot_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 629 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_recipe_qa_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 630 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Started
NOTE: recipe cups-2.4.21-r0: task do_patch: Succeeded
NOTE: Running task 961 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 632 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 634 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_packagedata_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 635 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 636 of 803 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_populate_sysroot_setscene)
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 643 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 644 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: Running setscene task 645 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_recipe_qa_setscene)
NOTE: recipe procps-4.0.7-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 650 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 651 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_recipe_qa_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 999 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running task 1005 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_deploy_source_date_epoch)
NOTE: Running task 1006 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 654 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_recipe_qa_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gobject-introspection-native-1.86.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe cups-2.4.21-r0: task do_deploy_source_date_epoch: Started
NOTE: Running task 1012 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_create_recipe_spdx)
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_unpack: Succeeded
NOTE: Running task 1029 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 656 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_recipe_qa_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: recipe cups-2.4.21-r0: task do_create_recipe_spdx: Started
NOTE: Running task 1036 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe gobject-introspection-native-1.86.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 658 of 803 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_recipe_qa_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 660 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_recipe_qa_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_patch: Started
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: Running setscene task 662 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 663 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 664 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 665 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 666 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: Running setscene task 667 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe cups-2.4.21-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running setscene task 668 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 670 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_populate_sysroot_setscene)
NOTE: recipe gobject-introspection-native-1.86.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 671 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: Running setscene task 672 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 673 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 675 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_populate_sysroot_setscene)
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gobject-introspection-native-1.86.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 676 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_recipe_qa_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe procps-4.0.7-r0: task do_fetch: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_patch: Succeeded
NOTE: Running setscene task 677 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 678 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 680 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 681 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 683 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 684 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 685 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 687 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 689 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 691 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 693 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata_setscene)
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 694 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 695 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 701 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 706 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe cups-2.4.21-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 707 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 711 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 713 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 716 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 718 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 720 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 724 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 727 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 728 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 729 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 731 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 733 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 735 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 737 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 738 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 741 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 1179 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1199 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_unpack)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 743 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 744 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libcap-ng-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 746 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe procps-4.0.7-r0: task do_unpack: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: Running setscene task 748 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 750 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_recipe_qa_setscene)
NOTE: Running task 1241 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 753 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_recipe_qa_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 755 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 757 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 759 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 760 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 762 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 764 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 765 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 766 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe procps-4.0.7-r0: task do_unpack: Succeeded
NOTE: Running task 1268 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_patch)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 769 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: Running setscene task 770 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 771 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe procps-4.0.7-r0: task do_patch: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 773 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 774 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe procps-4.0.7-r0: task do_patch: Succeeded
NOTE: Running task 1271 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_deploy_source_date_epoch)
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 778 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 779 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 783 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 787 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_deploy_source_date_epoch unihash changed to bf8d166c30a8060d968ed02934e4ca5f53ca026b201d909f72b4ee99caa851de
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 789 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 790 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 801 of 803 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1371 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: Running task 1377 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1737 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1833 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_prepare_recipe_sysroot)
NOTE: recipe libusb1-1.0.30-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe procps-4.0.7-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: Setscene tasks completed
NOTE: Running task 1868 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_prepare_recipe_sysroot)
NOTE: recipe procps-4.0.7-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1869 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_configure)
NOTE: recipe libusb1-1.0.30-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 1870 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_configure)
NOTE: recipe procps-4.0.7-r0: task do_configure: Started
NOTE: recipe libusb1-1.0.30-r0: task do_configure: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1871 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_configure)
NOTE: recipe avahi-0.9~rc5-r0: task do_configure: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: Running task 1872 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: Setscene tasks completed
NOTE: Running task 1874 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_packagedata)
NOTE: Running task 1875 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: recipe dbus-1.16.4-r0: task do_packagedata: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_packagedata: Succeeded
NOTE: recipe libusb1-1.0.30-r0: task do_configure: Succeeded
NOTE: Running task 1877 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_configure_ptest_base)
NOTE: recipe libusb1-1.0.30-r0: task do_configure_ptest_base: Started
NOTE: recipe libusb1-1.0.30-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1878 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_compile)
NOTE: recipe libusb1-1.0.30-r0: task do_compile: Started
NOTE: recipe libusb1-1.0.30-r0: task do_compile: Succeeded
NOTE: Running task 1879 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_compile_ptest_base)
NOTE: recipe libusb1-1.0.30-r0: task do_compile_ptest_base: Started
NOTE: recipe libusb1-1.0.30-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1880 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_install)
NOTE: recipe libusb1-1.0.30-r0: task do_install: Started
NOTE: recipe libusb1-1.0.30-r0: task do_install: Succeeded
NOTE: Running task 1881 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_install_ptest_base)
NOTE: recipe libusb1-1.0.30-r0: task do_install_ptest_base: Started
NOTE: recipe libusb1-1.0.30-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1882 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_package)
NOTE: Running task 1883 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_populate_sysroot)
NOTE: recipe libusb1-1.0.30-r0: task do_package: Started
NOTE: recipe libusb1-1.0.30-r0: task do_populate_sysroot: Started
NOTE: recipe libusb1-1.0.30-r0: task do_populate_sysroot: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_configure: Succeeded
NOTE: Running task 1884 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_compile)
NOTE: recipe procps-4.0.7-r0: task do_compile: Started
NOTE: recipe libusb1-1.0.30-r0: task do_package: Succeeded
NOTE: Running task 1885 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_packagedata)
NOTE: recipe libusb1-1.0.30-r0: task do_packagedata: Started
NOTE: recipe libusb1-1.0.30-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_packagedata unihash changed to 3a0cd4d674277bd346bf649ff16472865cd00955b44e016d11d75d3e425cb425
NOTE: Setscene tasks completed
NOTE: Running task 1886 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_create_spdx)
NOTE: recipe libusb1-1.0.30-r0: task do_create_spdx: Started
NOTE: recipe libusb1-1.0.30-r0: task do_create_spdx: Succeeded
NOTE: recipe avahi-0.9~rc5-r0: task do_configure: Succeeded
NOTE: Running task 1887 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_configure_ptest_base)
NOTE: recipe avahi-0.9~rc5-r0: task do_configure_ptest_base: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1888 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_compile)
NOTE: recipe avahi-0.9~rc5-r0: task do_compile: Started
NOTE: recipe procps-4.0.7-r0: task do_compile: Succeeded
NOTE: Running task 1889 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_install)
NOTE: recipe procps-4.0.7-r0: task do_install: Started
NOTE: recipe procps-4.0.7-r0: task do_install: Succeeded
NOTE: Running task 1890 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_package)
NOTE: Running task 1891 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_populate_sysroot)
NOTE: recipe procps-4.0.7-r0: task do_populate_sysroot: Started
NOTE: recipe procps-4.0.7-r0: task do_package: Started
NOTE: recipe procps-4.0.7-r0: task do_populate_sysroot: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_package unihash changed to 90e0779a5f5435432a8fff231c71e94138f6569f4b7895bafe0ff905ef93616a
NOTE: Setscene tasks completed
NOTE: Running task 1892 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_packagedata)
NOTE: recipe procps-4.0.7-r0: task do_packagedata: Started
NOTE: recipe procps-4.0.7-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_packagedata unihash changed to 2a490ffb92b1648d1fac943eeed5009b4d554f31bad05b7a221c7fc659d83152
NOTE: Setscene tasks completed
NOTE: Running task 1893 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_create_spdx)
NOTE: Running task 1894 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_package_write_ipk)
NOTE: Running task 1895 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_package_write_deb)
NOTE: Running task 1896 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_package_write_rpm)
NOTE: Running task 1897 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_package_qa)
NOTE: recipe procps-4.0.7-r0: task do_create_spdx: Started
NOTE: recipe procps-4.0.7-r0: task do_package_write_ipk: Started
NOTE: recipe procps-4.0.7-r0: task do_package_write_deb: Started
NOTE: recipe procps-4.0.7-r0: task do_package_write_rpm: Started
NOTE: recipe procps-4.0.7-r0: task do_package_qa: Started
NOTE: recipe procps-4.0.7-r0: task do_package_write_ipk: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_create_spdx: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_package_write_rpm: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_package_write_deb: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_package_qa unihash changed to b95702faa38426e4c20fc3739e7a689c366c196b924c3615b2f7a18d6bc8d215
NOTE: recipe avahi-0.9~rc5-r0: task do_compile: Succeeded
NOTE: Running task 1898 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_compile_ptest_base)
NOTE: recipe avahi-0.9~rc5-r0: task do_compile_ptest_base: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1899 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_install)
NOTE: recipe avahi-0.9~rc5-r0: task do_install: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_install: Succeeded
NOTE: Running task 1900 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_install_ptest_base)
NOTE: recipe avahi-0.9~rc5-r0: task do_install_ptest_base: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1901 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_package)
NOTE: Running task 1902 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_populate_sysroot)
NOTE: recipe avahi-0.9~rc5-r0: task do_package: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_populate_sysroot: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1903 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_prepare_recipe_sysroot)
NOTE: recipe cups-2.4.21-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe cups-2.4.21-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1904 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_configure)
NOTE: recipe cups-2.4.21-r0: task do_configure: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_package: Succeeded
NOTE: Running task 1905 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_packagedata)
NOTE: recipe avahi-0.9~rc5-r0: task do_packagedata: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_packagedata unihash changed to db052b7af9c893695a748d573d60cdb799b68d0c7bb17dd41683970edd87d1d8
NOTE: Setscene tasks completed
NOTE: Running task 1906 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/avahi/avahi_0.9.bb:do_create_spdx)
NOTE: recipe avahi-0.9~rc5-r0: task do_create_spdx: Started
NOTE: recipe avahi-0.9~rc5-r0: task do_create_spdx: Succeeded
NOTE: recipe cups-2.4.21-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1907 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_compile)
NOTE: recipe cups-2.4.21-r0: task do_compile: Started
NOTE: recipe cups-2.4.21-r0: task do_compile: Succeeded
NOTE: Running task 1908 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_install)
NOTE: recipe cups-2.4.21-r0: task do_install: Started
NOTE: recipe cups-2.4.21-r0: task do_install: Succeeded
NOTE: Running task 1909 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_package)
NOTE: Running task 1910 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_populate_sysroot)
NOTE: recipe cups-2.4.21-r0: task do_package: Started
NOTE: recipe cups-2.4.21-r0: task do_populate_sysroot: Started
NOTE: recipe cups-2.4.21-r0: task do_populate_sysroot: Succeeded
NOTE: recipe cups-2.4.21-r0: task do_package: Succeeded
NOTE: Running task 1911 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_packagedata)
NOTE: recipe cups-2.4.21-r0: task do_packagedata: Started
NOTE: recipe cups-2.4.21-r0: task do_packagedata: Succeeded
NOTE: Running task 1912 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_create_spdx)
NOTE: Running task 1913 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_package_write_ipk)
NOTE: Running task 1914 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_package_write_deb)
NOTE: Running task 1915 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_package_write_rpm)
NOTE: Running task 1916 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_package_qa)
NOTE: recipe cups-2.4.21-r0: task do_create_spdx: Started
NOTE: recipe cups-2.4.21-r0: task do_package_write_ipk: Started
NOTE: recipe cups-2.4.21-r0: task do_package_write_deb: Started
NOTE: recipe cups-2.4.21-r0: task do_package_write_rpm: Started
NOTE: recipe cups-2.4.21-r0: task do_package_qa: Started
NOTE: recipe cups-2.4.21-r0: task do_package_write_ipk: Succeeded
NOTE: recipe cups-2.4.21-r0: task do_create_spdx: Succeeded
NOTE: Running task 1917 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_create_package_spdx)
NOTE: recipe cups-2.4.21-r0: task do_create_package_spdx: Started
NOTE: recipe cups-2.4.21-r0: task do_package_write_rpm: Succeeded
NOTE: recipe cups-2.4.21-r0: task do_package_qa: Succeeded
NOTE: recipe cups-2.4.21-r0: task do_create_package_spdx: Succeeded
NOTE: recipe cups-2.4.21-r0: task do_package_write_deb: Succeeded
NOTE: Running noexec task 1918 of 1918 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/cups/cups_2.4.21.bb:do_build)
NOTE: Tasks Summary: Attempted 1918 tasks of which 1839 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 13 ERROR messages, returning a non-zero exit code.
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-src went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-dbg went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-lib went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-common went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-daemon went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-tools went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-ptest went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-staticdev went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-dev went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-doc went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus-locale went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: QA Issue: Package version for package dbus went backwards which would break package feeds (from 0:1.16.6-r0 to 0:1.16.4-r0) [version-going-backwards]
ERROR: dbus-1.16.4-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============5698800076060377938==--

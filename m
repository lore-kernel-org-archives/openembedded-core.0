Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6714.1797637094916649064
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 15:38:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=V97Osh/S;
 spf=none, err=permanent DNS error (domain: ala-lpggp3.wrs.com, ip: 205.220.166.238, mailfrom: prvs=6812fb5723=sgavini@ala-lpggp3.wrs.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRih7318058
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 15:38:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=bKk8luDkT
	RB0jZMvjUvxeO0A5aLL9i+VYM7cC//j4DE=; b=V97Osh/SNVgfdQtOtXOe9k6Pn
	lCluOGYiJFMwAjcDJlZj/a7b1QY6xpAMpObS34EbmJOBR9+z/NU84oB1M0ln9Ol/
	9bNtwf3RX2eRdDuHSa55tbiW0lEpGsqEb4abhre5N87KXT+GBfJ0fNIBQbBPxnFI
	mP+Ol/fuqyomesAIdEhAMpCX4AH25re7Dr2VnMIXUHPUloWDcgD7PByOahuCDmUW
	I8aNq/UFRlfsGPejpeW6q8i0/si+HM3lCjbRoll0Oqbz+fFIc+7vTg8f+qmWfs2P
	qvTRHIhLhe/YcAsO2GipNrgTAfYOUMjZKv7k17I8ceOCrF4D5SXT29QpK/mqQ==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e41cnu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 15:38:14 -0800 (PST)
Received: from ala-p2exch02.corp.ad.wrs.com (10.11.226.102) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Fri, 18 Dec 2026 15:38:13 -0800
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-p2exch02.corp.ad.wrs.com (10.11.226.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.46; Fri, 18 Dec 2026 15:38:13 -0800
Received: from ala-lpggp3.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Fri, 18 Dec 2026 15:38:13 -0800
Received: by ala-lpggp3.wrs.com (Postfix, from userid 1762445539)
	id 58B4A900243; Fri, 18 Dec 2026 15:38:13 -0800 (PST)
From: Sumanth Gavini <sumanth.gavini@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <sumanth.gavini@windriver.com>, <randy.macleod@windriver.com>
Subject: [PATCH] cups: upgrade 2.4.20 -> 2.4.21
Date: Fri, 18 Dec 2026 15:38:13 -0800
Message-ID: <20261218233813.1600683-1-sumanth.gavini@windriver.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b25c3e6 cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=HK-ge7EqtdluswH-FwHe:22 a=F_ubicZDAAAA:20 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8
 a=QyXUC8HyAAAA:8 a=GNEw3xDRAAAA:8 a=aTVoPYTGAAAA:8 a=7CQSdrXTAAAA:8
 a=hx-rZt-pCmnljA-tmEAA:9 a=2HCbwR3C1Vjj8MO2:21 a=FdTzh2GWekK77mhwV6Dw:22
 a=Gbt7yw0KH3r5R2uzA50C:22 a=rKT3Ez47ESLuxQAP_tCa:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=T4ePOxbeM0j_U6mZtZMW:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfX6VFwc4SQ+PuA
 A5mzQtP1bo2o+jsappftsJt8IKiHmTHyUBnSHYUDDuwTHDerqhbu8QoehYoVu9+rYKDF7XhVB+C
 Ta9FGBTdR5JAsQiqxpfCwQy/q10kc+erQWXvNqWHSMaHohUJHPt6EtqtvMfSCTgOLuwed+JmpyO
 27ZZUhCyGmZtkfmSpoJJzVeKFWWndIsBi4D2brpidGnG8uNniMZJi6IFXRe2D2I1dBnqsz5hdis
 T10JMw7rHx5BrlNBqs47j7y+sQjpdTjcUHmeAjXhrXeLp29PnqmqKicN8UHR818v+BTr+nBPNez
 9JEf9AcLrtcZzAiFtQJLfDyo45/rM2JhRzT1QCS+VeAlQUYCr01xUnr/lmr0Zlyi3ruIbkFV7Uf
 IpCD6LsdO7ToMMZ8sh+V95yvmTaYX+UB4WQgPIBLQVSXqW6pyJAvhnD4Z0CAmyx/Rs2KNijws0a
 kG7/9HnKpsnvs4Hcbng==
X-Proofpoint-ORIG-GUID: BgWs4-yisCbRsFS1yOiNXDwIZjti_ZZH
X-Proofpoint-GUID: BgWs4-yisCbRsFS1yOiNXDwIZjti_ZZH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfXzz5z9ioPMJxW
 5G1RQF61QkaG9Haw1ZW+cmgh3yXlBFT18cCGRo0nXdfpPejPbMQXa1uJAPYEnFLpPE+iYFkjP+j
 Q7Or5kv4tIru6rlJxGExH6CkuXxBfgrKCI4COo7wQog2Cyo5SoKy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180094
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 23:38:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253336
Content-Type: text/plain; charset="utf-8"

Release Notes: https://github.com/OpenPrinting/cups/releases/tag/v2.4.21

Changes: https://github.com/OpenPrinting/cups/blob/v2.4.21/CHANGES.md#v2421---2026-12-08

Assigned CVE ids:
    CVE-2026-118978, CVE-2026-107885, CVE-2026-107655

Drop 0005-Fix-regression-with-temporary-queues.patch, as the fix is
included in 2.4.21 (Issue #1751).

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

Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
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
index 3afa85f686..1b4aa46560 100644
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

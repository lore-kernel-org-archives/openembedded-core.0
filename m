Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.765.1797536292430738496
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 11:38:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=jDFoUj79;
 spf=none, err=permanent DNS error (domain: ala-lpggp3.wrs.com, ip: 205.220.178.238, mailfrom: prvs=681111e7fd=sgavini@ala-lpggp3.wrs.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJbPMc1411480
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 19:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=gqjbpU+hu
	vFL5mH/uUWpPwULYZUgtnouMgZjpiT2C7k=; b=jDFoUj7986QFU9R+ecvhQuQdo
	s1NqAEIoCXMr7zRfQkMXfuAXkzc7skRwRmh3UIIpRMJHrJy+R9To6cqSS8eRIg3P
	LPYE3Ym4AFGVwb12qaS2C3tp+OJKsakTrI1z3/P7H3E4lrg9HCa9u1FpdFfBnZ7J
	Uz7yXvdzq9Si3yNChY3ZDGep8TWuRP1QghNOg+T0WDxHcUDLZFMTsu/flOZQGvT8
	L6HzSJUAk8Vsg4YSYmDIoCcDYWTWZBAKrFhVpMn7Kub2nuJFdrYneAXxe9N68Vso
	YZi76dgolRz3IlShWdlkqpKrLJ2hpuVgp4qvE2xRMH04iCxMfvmQCdB3BmXkA==
Received: from ala-exchng02.corp.ad.wrs.com (ala-exchng02.wrs.com [128.224.246.37])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat7say-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 19:38:10 +0000 (GMT)
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Thu, 17 Dec 2026 11:38:09 -0800
Received: from ala-lpggp3.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Thu, 17 Dec 2026 11:38:09 -0800
Received: by ala-lpggp3.wrs.com (Postfix, from userid 1762445539)
	id 2F3B49000A8; Thu, 17 Dec 2026 11:38:09 -0800 (PST)
From: Sumanth Gavini <sumanth.gavini@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <randy.macleod@windriver.com>, <sumanth.gavini@windriver.com>
Subject: [PATCH] shadow: upgrade 4.20.4 -> 4.20.5
Date: Thu, 17 Dec 2026 11:38:09 -0800
Message-ID: <20261217193809.3004638-1-sumanth.gavini@windriver.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX1hhiAwgruuGd
 OYGbKySiyIEumwmnfxY4DSXfhvQsW4q+eFuF3K4DIUqrGsughPqECXst/HXtNLRqOggkHfxAgYV
 4ddWhObzez0WwfXGZ0FPJeFppKvUdM3RaI+xbJ7kYc/7hRzR+Qcv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX9GSowFyk79d1
 K6kCH3yXDVEv/zV+tNi6McjiNEqtmQrbKFZggLqN2l3mRc7YE4OcxCHliz9beX3G/TjZwDWr+Bm
 Ryz/8WAjPOPPq79ug0BF4XyUaL/++5gnt1H1ZubB+S+VolmLFl/Gh3K77SEp9Kwh2hnT8j5Dj50
 6VTj+gQHKPG9qJIHzPyMALWPbu/Ja9ZGc8+oV/tBT4t98l0dxp0MufTI1FKPWFVkKEK96GOijsv
 v6azlNSeovf8myFckeqcArg3krWWJ7JaflcjfAnnf9yKWMtjvQNElCm2s5VpFS/8VFDnnF/BiPm
 Z/ggFrxb4pz/LuSsBKEZHIyGsJiPccqsKD/OZa4ZWZoC9H1UknEyahakER1m1ST7n+r5hRw9pvH
 2VldzxZHV5o/L/tbiFFS0gAqrpvtNxM05vQKzS4OedPEMaGprxmpp47F/i5RGD5uqACLYc18iv6
 Sap8MoxAEsSlKIW7kvg==
X-Proofpoint-ORIG-GUID: CKmBZ1_xQcuzZ6sz_1WsIS2_-Q-83yqo
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b243a22 cx=c_pps
 a=Lg6ja3A245NiLSnFpY5YKQ==:117 a=Lg6ja3A245NiLSnFpY5YKQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=fTW__CHxibyLmBMfj2wP:22 a=jVwDQN0dAAAA:20 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8
 a=ag1SF4gXAAAA:8 a=EGBzTaqeR_HJUzqZ_UAA:9 a=FdTzh2GWekK77mhwV6Dw:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: CKmBZ1_xQcuzZ6sz_1WsIS2_-Q-83yqo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 19:38:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253233
Content-Type: text/plain; charset="utf-8"

ChangeLog:
https://github.com/shadow-maint/shadow/releases/tag/4.20.5

Compare log: https://github.com/shadow-maint/shadow/compare/4.20.4...4.20.5

Security fixes:
* *: Fix parsing of '--prefix', '--root', and '--' options.
  (CVE-2026-150246)

Refresh notallylog.patch (patch header hash and line offset only).

Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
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

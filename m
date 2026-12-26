Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37462.1798261570639848421
 for <openembedded-core@lists.openembedded.org>;
 Fri, 25 Dec 2026 21:06:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=fRWX+Tb4;
 spf=none, err=permanent DNS error (domain: ala-lpggp3.wrs.com, ip: 205.220.166.238, mailfrom: prvs=68201bc62e=sgavini@ala-lpggp3.wrs.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ4mQBV2026328
	for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 21:06:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=zwQe3e+Ko
	OuxhR9IkC7MOpTL+ECk5DhWAapk6R+lbOc=; b=fRWX+Tb4cTWRi81rfXneoGAQA
	tU3/47BVIWr5mzrk3Y2YDQb8Xh+6N25LiAhKA6siCqdvTMslePKMuTdOAbSyL5eJ
	ebzPfvrvIxhbekSkN3vYZ0+pnpuYH2R/rcl9w3hQKHD8DcNrrVTwTDwdLOObtV95
	gGSqMkzIEJf/BZI6xWTHo5c/Ia2Q3DVzuWnlN6HKK9/huSKdZMtswEBq/rx1/60V
	WHm/nvqbrAruoLw1MuIFvIcDOF+rQoP5BHV67/Lw9bKyDlf4golZpaWzo4sEa4yu
	5iZSy/4L0U2FLYRvxSTjYMKcv54nwlhvsw9mkr3oXTMojt6bSCv1tl6Gs6sfg==
Received: from ala-exchng02.corp.ad.wrs.com (ala-exchng02.wrs.com [128.224.246.37])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jntajq49y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 21:06:09 -0800 (PST)
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Fri, 25 Dec 2026 21:06:09 -0800
Received: from ala-lpggp3.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Fri, 25 Dec 2026 21:06:09 -0800
Received: by ala-lpggp3.wrs.com (Postfix, from userid 1762445539)
	id 59BDF9000D7; Fri, 25 Dec 2026 21:06:09 -0800 (PST)
From: Sumanth Gavini <sumanth.gavini@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <sumanth.gavini@windriver.com>
Subject: [PATCH] shadow: upgrade 4.20.5 -> 4.21.1
Date: Fri, 25 Dec 2026 21:06:09 -0800
Message-ID: <20261226050609.317582-1-sumanth.gavini@windriver.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: vgKbjmIFAzaWJSMeSlGcx3QJda-H6FHP
X-Proofpoint-ORIG-GUID: vgKbjmIFAzaWJSMeSlGcx3QJda-H6FHP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAyMCBTYWx0ZWRfX5k7ZEsYC+pQB
 lkrfODVgWQCDGZ5AvAsyGlNUFNv/1Gwf09ICrT2yAdtDuiZrVR6L/fJjTHnZ649fAxsIOQ+he3t
 iQKpg0UXiFSEXHRO59/OQJ0h9YzgWIYTsdCiJezd5MCFuZ+DvMUOp9MlLm1x/euVKK7959xWT7T
 Tj9FJZjrvxCSzKPElwmns4Q+rLB/B9Ov7SoqoIvayEslFTOhxHGsfWrWoLu9fpsBJfOUEeuPEOi
 BT8Mkvv3mXgCo/r24vk1XoDWqK98GGABz4PVdW/Mxv6YxKVLulXHtDHh8tOoAQn1GADa23PUtkI
 G6n/tbprXZhI69tWWZj/OL8sc3JiTcOBMyy7p1J6CEQaDaJDpewmze5DnR7GTXTzEUXCe/95eUz
 3sfflSDqX3l8zp3wMRYhmenaFHTv1MX+vHOX3gHD9b72hcRLqvg+BiGhhIiQNLx7FpOKRXf0hY+
 3u4JqlyyIVnTfmESd3g==
X-Authority-Analysis: v=2.4 cv=e9aT2qp/ c=1 sm=1 tr=0 ts=6b2f4b42 cx=c_pps
 a=Lg6ja3A245NiLSnFpY5YKQ==:117 a=Lg6ja3A245NiLSnFpY5YKQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=iKiJcTA2PjBS6x5JeXcw:22 a=jVwDQN0dAAAA:20 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8
 a=ag1SF4gXAAAA:8 a=cCGhvKooFpM8N-oXgDIA:9 a=FdTzh2GWekK77mhwV6Dw:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAyMCBTYWx0ZWRfXw7B4Y/xmSNfu
 ZqS2U6k4tXgOtjzxEehFeY2IBMzRSRs0F9hOsvKFzSDWrmlLhyWZbadjGREoCZ9W0l3UIhoIZZ3
 R9CGBPMHDt50qoHAg5wWbngcPjjumKPhZhwn0UVSdG9o5flWFX7O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612260020
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 05:06:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253677
Content-Type: text/plain; charset="utf-8"

ChangeLog:
https://github.com/shadow-maint/shadow/releases/tag/4.21.1
https://github.com/shadow-maint/shadow/releases/tag/4.21.0

Compare log: https://github.com/shadow-maint/shadow/compare/4.20.5...4.21.1

4.21.0 was withdrawn upstream ("DO NOT USE. Use 4.21.1 instead"), so this
upgrades straight to 4.21.1.

Security fixes (4.21.1):
* *: "08" was accepted as a valid user name.
* newuidmap(1), newgidmap(1): Usernames composed of digits were
  interpreted as UID/GID, and allowed to modify files owned by that
  UID/GID.

Changes from 4.21.0:
* Defaults: /etc/porttime is now disabled by default (deprecated; it
  affects su(1) and login(1)). OE does not ship /etc/porttime and the
  recipe already comments out PORTTIME_CHECKS_ENAB, so no recipe change
  is needed.
* passwd -k/--keep-tokens and shadow(5) .sp_lstchg are un-deprecated.

Refresh notallylog.patch (patch header hash and line offset only).
No license change: COPYING and the LIC_FILES_CHKSUM entries are unchanged.

Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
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

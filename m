Received: from mx08-0040c702.pphosted.com (mx08-0040c702.pphosted.com [185.183.31.154])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.103550.1797350682873599265
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:04:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@karlstorz.com header.s=S-DKIM-20210427 header.b=iztDmTAU;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: karlstorz.com, ip: 185.183.31.154, mailfrom: prvs=2809c0bddf=pascal.weisser.ext@karlstorz.com)
Received: from pps.filterd (m0267678.ppops.net [127.0.0.1])
	by mx07-0040c702.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFEIMCS4041252
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:04:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=karlstorz.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=S-DKIM-20210427; bh=My75w
	1LabkmGu1lawsB9NlGMaTXzeQ0ENYtrTcbaBmQ=; b=iztDmTAUbHNTX84ejeIkC
	u2kZraD6Xcl1VsSaYwA5v/cKkUp/bcAQrcE0dENHUc9p0e1Kc4LfEXogbj9CloAf
	KpPbXX8od81EXqmi7+0UT0IB7+EVv7uBQ9LzThVKaLfIebe3HQQj7CBHvq/pWUNu
	rw/Kkd2nvERyjPpdqrmGH9+6RWHVfGsJvlu/ke6w20nCopqqRygr9znMA5IA0Kf1
	Ofk30r727BBZvbmzxCyN1j7ukEfadGQnNs737GawCaqiHejNc9Ti1B0FlBKoQLZE
	UcGZC3Xl7/aBbn7YwYoKZaTzTlupaKs9M/uMNztEKAxh7PpgybqB//paRLf4dpnh
	A==
Received: from tut-ex02-pv.kstg.corp ([62.134.76.232])
	by mx07-0040c702.pphosted.com (PPS) with ESMTPS id 4jk76s8hn0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:04:40 +0000 (GMT)
Received: from TUT-EX01-PV.KSTG.corp (10.0.10.190) by TUT-EX02-PV.KSTG.corp
 (10.0.10.191) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 17:04:40 +0100
Received: from TUTN-GJJX4N4.fritz.box (10.0.10.41) by
 InternalSMTPRelay.KSTG.corp (10.0.10.190) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 17:04:40 +0100
From: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>
To: <openembedded-core@lists.openembedded.org>
CC: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>
Subject: [PATCH v2] opkg-arch-config: provide LIC_FILES_CHECKSUM
Date: Tue, 15 Dec 2026 17:04:25 +0100
Message-ID: <20261215160425.210684-1-pascal.weisser.ext@karlstorz.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=AfskjHXG c=1 sm=1 tr=0 ts=6b216518 cx=c_pps
 a=OToaj9FDvIz41JSycRbD4A==:117 a=OToaj9FDvIz41JSycRbD4A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=DBWTBMGyQNCzyBkTEoZL:22
 a=-VCclSYHLTda9MBvNMHz:22 a=iGHA9ds3AAAA:8 a=n9SCklZpAAAA:8
 a=mYcsNQsIuXN1n0v2jxkA:9 a=nM-MV4yxpKKO9kiQg6Ot:22 a=MDYma9B3dblYkEs0OMj2:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX6mONExltPIdI
 893Gf51OJg1u/V0tMPxYWjwj8/Nbf79zyEzyOG8OEaynHopAYPmyJeJ6o+HUHXScvWr14mQpueV
 QHf1QHtFuGLrAMLj4dVO8MBto5WCttIFll+zb4NEXosbaTg7Kg8cSzrSzt9TmCMrI9cC533RdWU
 mx467k98Il3IfNtTECWTrMUuD+n3SdFS+S7Obs1g2Fs5XzDtlH/Y9NX5V53xF96XXT2kQVh6no6
 DbOYkL5OrilYWm8LuzS1qLYkJ6g4Ifpws2B1NnApb8IHjXEe5KF+8ED3iv54pB51Ip4TF+lX7i4
 FUIbMQU+9YNR+Fb1122UF1yjCZ2dFnjTFhmT8rhu6wloylJuxDndDmcxvf7GtOONT8vXMY2wqWC
 ID36K3I86hTsyaJKeMsFljMEB9UtPd2On51RtAVYsIp4JYjaK/AWIYIq2n3LxcyQIzrs1HjlS0f
 eqtjuKeVbgZyowbx/Ow==
X-Proofpoint-GUID: cztFxXoN9BSNnE1CGsLD1QWZNjUQcbT2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX3Vn3W/ra83FC
 ymtNRinhPmFmM+2Sso0nI+8zf9pJm7aqKEVI+lTVx/3lyeXiHO6MKh/xM5RfvSuk2+p5OSzdBXO
 FIldruJM5q2RrCkzCzxH4pVuzuaAeXvTJDagSo4T01kJfudEEX9T
X-Proofpoint-ORIG-GUID: cztFxXoN9BSNnE1CGsLD1QWZNjUQcbT2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:04:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252921
Content-Type: text/plain; charset="utf-8"

The variable LIC_FILES_CHECKSUM is mandatory for all recipes unless LICENSE
is set to "CLOSED" according to the documentation.

License-Update: no change of license, just provided missing
LIC_FILES_CHECKSUM for opkg-arch-config

Signed-off-by: Weisser, Pascal <pascal.weisser.ext@karlstorz.com>
---
 meta/recipes-devtools/opkg/opkg-arch-config_1.0.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-devtools/opkg/opkg-arch-config_1.0.bb b/meta/recipes-devtools/opkg/opkg-arch-config_1.0.bb
index 4034a6ddec..901a1656be 100644
--- a/meta/recipes-devtools/opkg/opkg-arch-config_1.0.bb
+++ b/meta/recipes-devtools/opkg/opkg-arch-config_1.0.bb
@@ -1,6 +1,7 @@
 SUMMARY = "Architecture-dependent configuration for opkg"
 HOMEPAGE = "https://git.yoctoproject.org/opkg/"
 LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COREBASE}/meta/COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
 S = "${UNPACKDIR}"
-- 
2.56.1


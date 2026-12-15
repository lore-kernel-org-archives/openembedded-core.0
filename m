Received: from mx07-0040c702.pphosted.com (mx07-0040c702.pphosted.com [205.220.184.135])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102627.1797348829544149972
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:33:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@karlstorz.com header.s=S-DKIM-20210427 header.b=jXqE02DT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: karlstorz.com, ip: 205.220.184.135, mailfrom: prvs=2809c0bddf=pascal.weisser.ext@karlstorz.com)
Received: from pps.filterd (m0267679.ppops.net [127.0.0.1])
	by mx07-0040c702.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0vWu4051700
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:33:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=karlstorz.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=S-DKIM-20210427; bh=Vyul+
	oqcZHgaOPhJsAZ7S9tjYBY1jubW9ATWNv/0UyE=; b=jXqE02DT/MrLF5iedICC/
	LLeri91JqqYTO61o2oYV0GCWsFo+GF/4EiaWIps5OsIVSOoyz37PepE4/uqjEn0/
	yoWoc8i5xFrO1yYTWQK1bEEzCnNTzXC4MTPaAVhL9jx4M0JpJy85dDIypEOpVgkL
	3bAi2+619FArEgCOxR9PAQnUdCnmHAXV2zXVJyyDHXHRvtCONoB82hwnWIKhbfWp
	h5OOCCnWKhz8ft6rBULwnJGf8Oto7fdMlwvhw0RMjnh2L3dN8QBTu6enP1c2Oey1
	PNwsgdqtCRFhKIxYg7ve3GObOh0wAlAk/yMFwKwDmxLtSiqXhHbPURGe+13HfJAv
	A==
Received: from tut-ex01-pv.kstg.corp ([62.134.76.232])
	by mx07-0040c702.pphosted.com (PPS) with ESMTPS id 4jk1fn9qq6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:33:47 +0000 (GMT)
Received: from TUT-EX01-PV.KSTG.corp (10.0.10.190) by TUT-EX01-PV.KSTG.corp
 (10.0.10.190) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 16:33:46 +0100
Received: from TUTN-GJJX4N4.fritz.box (10.0.10.41) by
 InternalSMTPRelay.KSTG.corp (10.0.10.190) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 16:33:46 +0100
From: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>
To: <openembedded-core@lists.openembedded.org>
CC: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>
Subject: [PATCH] opkg-arch-config: provide LIC_FILES_CHECKSUM
Date: Tue, 15 Dec 2026 16:33:22 +0100
Message-ID: <20261215153323.192373-1-pascal.weisser.ext@karlstorz.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=bKCDs/+Z c=1 sm=1 tr=0 ts=6b215ddb cx=c_pps
 a=OToaj9FDvIz41JSycRbD4A==:117 a=OToaj9FDvIz41JSycRbD4A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=DBWTBMGyQNCzyBkTEoZL:22
 a=Mf5tFF2oQ1p1YQ6vkpes:22 a=iGHA9ds3AAAA:8 a=n9SCklZpAAAA:8
 a=mYcsNQsIuXN1n0v2jxkA:9 a=nM-MV4yxpKKO9kiQg6Ot:22 a=MDYma9B3dblYkEs0OMj2:22
X-Proofpoint-GUID: djtj4kIQ2BbvoxutoUUCHUlDJaiWiXNj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX5adgKIYPOO4F
 kUj0BXnED4wz4I7amn2DZaWz6K4/AZFwmj1RuDq8zUuFgQ1ZFUxv57tReTlMi3XfwXsrtMYCwY2
 cXA0d6iMdauzFdsUgmARW/Ox1w5lS3GVhtp6GgNS9IrPn0hhT35N8nmATGzD4lKROLnslF5SmOA
 PIZrDQNJtF6sUOxG01kCK6kSnjcXlbWzcSWIxFqvZbazqhFNqPbtRszafrHG/sGo2pzN7pBW28k
 QM+JupBOBkHegQWWHf2vTHb3oox8whQPFgDlfKoyBEEQwdKR7sE42Xeem8FBsbGCx6+owr8ymRC
 EaMkrUUdyVT1MuqGypaPsnQhXEvCyZBNn4m7uwIABUdrgiwX2B8E8YbQ7ABTtvz5WhtDK7xSotU
 S+5aNzL2TBSXPfdk8YJ4Nj24SEPx2MweqhP9VLsVmigmqMpZnJgyZ7nYov6Aar453l6NNz/2mvl
 3avCxyAv/ET7NA7XifQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX+sggKyhzVaKl
 kmSnp17jfLQmndfePVdJznnUJHFaLSzOYibgc7EoH6OmwIlj1CvXBoBvzIvqJXA7Uzi4wo00J2b
 PFxGx5+YNam9+7yPH48yX981yInD/JIoGw2isBFFlSEPagvcAtkM
X-Proofpoint-ORIG-GUID: djtj4kIQ2BbvoxutoUUCHUlDJaiWiXNj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:33:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252908
Content-Type: text/plain; charset="utf-8"

The variable LIC_FILES_CHECKSUM is mandatory for all recipes unless LICENSE
is set to "CLOSED" according to the documentation.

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


Received: from mx08-0040c702.pphosted.com (mx08-0040c702.pphosted.com [185.183.31.154])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102628.1797348831717862646
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:33:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@karlstorz.com header.s=S-DKIM-20210427 header.b=P44xygvZ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: karlstorz.com, ip: 185.183.31.154, mailfrom: prvs=2809c0bddf=pascal.weisser.ext@karlstorz.com)
Received: from pps.filterd (m0267678.ppops.net [127.0.0.1])
	by mx07-0040c702.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFEIGj94040846
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:33:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=karlstorz.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	S-DKIM-20210427; bh=Vyul+oqcZHgaOPhJsAZ7S9tjYBY1jubW9ATWNv/0UyE=; b=
	P44xygvZQmfpiJst5VDapabh+99esQoR2+UNyiypUpyCCH64AgFvj4eMKAZ5/vAY
	Qvw1PXR99vd82G3a/ygCogsqDDyki8Usb/LxmBqeOUPZ+OzsEDLy0LmAPhslIEXb
	E6g6RGi52IYor9GeTZuoqVo2a2TS8u66dhcQ1KGw4i8dii27SLcpiz7ERYZEoU3J
	M4U7KRVHqYVM66QwqSI8/2IiLXdHz7IbdBXPhJKJpqEbMMeMEd3a5B9mkf7pc16E
	/DFAKjcpY5vCwDLhEVneleV7h38eu9rtOfgN4oN6jg1UMyoeD8qOh47lDqAOfGP4
	EqQB9QIMZqeAnjB3tG/+EA==
Received: from tut-ex01-pv.kstg.corp ([62.134.76.232])
	by mx07-0040c702.pphosted.com (PPS) with ESMTPS id 4jk76s8d4q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:33:48 +0000 (GMT)
Received: from TUT-EX01-PV.KSTG.corp (10.0.10.190) by TUT-EX01-PV.KSTG.corp
 (10.0.10.190) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 16:33:48 +0100
Received: from TUTN-GJJX4N4.fritz.box (10.0.10.41) by
 InternalSMTPRelay.KSTG.corp (10.0.10.190) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 16:33:48 +0100
From: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>
To: <openembedded-core@lists.openembedded.org>
CC: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>
Subject: [PATCH] opkg-arch-config: provide LIC_FILES_CHECKSUM
Date: Tue, 15 Dec 2026 16:33:23 +0100
Message-ID: <20261215153323.192373-2-pascal.weisser.ext@karlstorz.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215153323.192373-1-pascal.weisser.ext@karlstorz.com>
References: <20261215153323.192373-1-pascal.weisser.ext@karlstorz.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=AfskjHXG c=1 sm=1 tr=0 ts=6b215ddc cx=c_pps
 a=OToaj9FDvIz41JSycRbD4A==:117 a=OToaj9FDvIz41JSycRbD4A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=DBWTBMGyQNCzyBkTEoZL:22
 a=-VCclSYHLTda9MBvNMHz:22 a=iGHA9ds3AAAA:8 a=n9SCklZpAAAA:8
 a=mYcsNQsIuXN1n0v2jxkA:9 a=nM-MV4yxpKKO9kiQg6Ot:22 a=MDYma9B3dblYkEs0OMj2:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX5A0gLzzRsRG9
 lNsiTc49xat3fyfhIBZNHZIUWwNBP1BicXTgyZ75EPEcfi3zqp0FWwozKAP15UJnAPt9PEN4ids
 C+GC0j/zYa2gFADcl6gq8jOtr2xjAUL1/0sPoP9McIOUBxLHxo4xXfAVNWcemSt7nwj24azWyNy
 HKd2cQnoMFt+2IwrB1zilTXr2BvX0xtAA+SurFGS9pncDn+z/3shycBCI0TnXqez6BmUwvzZJ9R
 GXhXZH/H2lDmHbxzFmnvUF11fWER4XMRBD8N5E3vzTEBVcCtLcoRxYL77zCLsvLj3qt3uWJJFjI
 e7KLMGJleeBNdBNsesXfGwru57OXUeWT7V1h4JAAIpbY/yY92XiBdXifi37T/xwHhTHzdA6pr1I
 CzaIEogeCPTYdTvjL9hJx2tYfp8GQ2ik6PmzOUfzswakNS4RSsEUG7eP0jW/pNXU+7HILPTnSd+
 0HBDPAa2SPUt8RN2gDA==
X-Proofpoint-GUID: QBJUGk7DJAANJONn-zFRU3GlRUC5VVKE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX0bubIVSHB9GJ
 RR/rCwbdwgQPxbSF9HH71x5QDe91DggL9FIvT1eEGFidh0VQeJn0r1f+eH/Rbm4gR4/8zTABvPQ
 RvmTBcHIOCpoUQTUKI4kwsv6TZ6JUWvOslyKb+CeZ7utJOdxjSln
X-Proofpoint-ORIG-GUID: QBJUGk7DJAANJONn-zFRU3GlRUC5VVKE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:33:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252909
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


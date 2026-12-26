Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.44243.1798301826459315418
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 08:17:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=lb6ybV26;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68209aac76=venkata.navuduri@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGFLV43206914
	for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 08:17:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=HotHy+f+Z
	7ifOVV6G1Es1jBGDJmedB4+Wi58XXDVj1k=; b=lb6ybV26clDSh/I2pVPp20QKG
	NaZEuzbNILWkZReAI2glSwviGfbGH4J5CEow6f6CP2Yt8lpdDWUc2SnElyR6JZlS
	qsM2QQdqLoLF82H6pXuUP2xwBxvzk6rWzv7TiFzLbkXMSAtW/PxeZh6Gt1lVMvgT
	Zc1YkxW9jxtxMTyB8wrjnaUfra/KtUI/0ejny3w1g3k8oCGuRE/jdAxxmw3hRWPl
	xnbHPXJylf75CR+ByU9MUksEXtyyyEjWLqT5cJF/GBfu9bnjT+XlfuEUS9Pjac1U
	vU7yhJ9u8pJDkti/5uoeTW7mtUtt3nfWnrabqh0SUMfeWrXTJnz9i/DbL4PXw==
Received: from ala-exchng02.corp.ad.wrs.com (ala-exchng02.wrs.com [128.224.246.37])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jtdyj0353-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 08:17:05 -0800 (PST)
Received: from ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Sat, 26 Dec 2026 08:17:04 -0800
Received: from oak-lpgbuild12.wrs.com (10.11.232.110) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Sat, 26 Dec 2026 08:17:04 -0800
From: Venkata Adhitya Navuduri <Venkata.Navuduri@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <Randy.MacLeod@windriver.com>, <Ahmed.Merdan@windriver.com>,
        "Venkata
 Adhitya Navuduri" <Venkata.Navuduri@windriver.com>
Subject: [PATCH] debianutils: upgrade 5.24 -> 5.25
Date: Sat, 26 Dec 2026 16:17:02 +0000
Message-ID: <20261226161702.3978834-1-Venkata.Navuduri@windriver.com>
X-Mailer: git-send-email 2.49.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: b4IecBI58FzblM4pbUkQtFJ1SU8gFT2H
X-Authority-Analysis: v=2.4 cv=Cbidd7rl c=1 sm=1 tr=0 ts=6b2fe881 cx=c_pps
 a=Lg6ja3A245NiLSnFpY5YKQ==:117 a=Lg6ja3A245NiLSnFpY5YKQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=iKiJcTA2PjBS6x5JeXcw:22 a=xNf9USuDAAAA:8 a=t7CeM3EgAAAA:8
 a=AaUxI1j0dFjDR8SmoukA:9 a=3w6iy9BqfFbDrj__1GvT:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA2NCBTYWx0ZWRfXz0uvephktI/1
 7hbZtm0R7JVsvpMu3sXZP3by6vjmGbc6J8QjlZFPrSwaGA0utHqbmAd9I9arqcgOzmOKo6p+HTr
 R+krTnA/6t6qvXEr+gu4zcE8L7Q85C6td4mS7zKLzIjWoHvLXbEHmm01VQGf8KYtnTZFS7tmSF4
 t1kTBfIDo3dn33DfxtnQ8eEBqfchiMrzxhDRgdR/ZU6B8+VJtruoeXBpOd2pmHLahNrdi/0BnYd
 eZtgVhL/YKEflxOmYWK7hdrrHI/1n3WLcQLXJ/aVkzZnJBYncdGdivvOZNbeLohngzgoBIxPGiZ
 6VuzZgUMo8K6bx4ML7yIYmO2W/q/fvxXjaMXcEqEbJ1QMKXyvljBs8x4XpyJysMRdVDklh3Rcsd
 nVLd7ul/JykGAkqo3fmwaR1oEkde6tjUznx/FzSSOwXQxri/8GOecwq7/NJmKgf7s/px3GMaEFm
 GLpQBaYBamrbWKJxBJQ==
X-Proofpoint-ORIG-GUID: b4IecBI58FzblM4pbUkQtFJ1SU8gFT2H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA2NCBTYWx0ZWRfX5FovvqaNgT81
 96wZoUes9ZEcJ1/dfaBG9+d28UmuRQhDlIFrbwosnzkDTYiE56yJm/L/L7hE8Vz4dhK0rdUy37c
 VYjXMVHEz1ke6HhVH5aULTqrRZqlmjWxt+kdRW/wTTmSHCfEqJ93
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 phishscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612260064
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 16:17:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253684
Content-Type: text/plain; charset="utf-8"

Release notes:
https://salsa.debian.org/debian/debianutils/-/blob/debian/5.25/debian/changelog

Changes in 5.25:
- savelog: fix the gzip error message for "savelog -C -d".
- ischroot: return a non-zero value unless the process is actually
  inside a chroot (it returned 0 in unshare mode).
- Man page fixes for add-shell, remove-shell, update-shells, run-parts
  and which.
- debian/copyright: remove the old FSF postal addresses.

The recipe has no local patches, so only LIC_FILES_CHKSUM and SRCREV
change.

License-Update: the old FSF postal addresses were removed from
debian/copyright. The license terms are unchanged.

Tested on qemux86-64 with core-image-minimal including debianutils:
the image has debianutils and debianutils-run-parts 5.25, and
which, run-parts and savelog run. debianutils-native also builds.

Note that run-parts --version still prints 5.24, because the upstream
5.25 tag did not update DEBIANUTILS_VERSION in acinclude.m4.

Signed-off-by: Venkata Adhitya Navuduri <Venkata.Navuduri@windriver.com>
---
 .../debianutils/{debianutils_5.24.bb => debianutils_5.25.bb}  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-support/debianutils/{debianutils_5.24.bb => debianutils_5.25.bb} (93%)

diff --git a/meta/recipes-support/debianutils/debianutils_5.24.bb b/meta/recipes-support/debianutils/debianutils_5.25.bb
similarity index 93%
rename from meta/recipes-support/debianutils/debianutils_5.24.bb
rename to meta/recipes-support/debianutils/debianutils_5.25.bb
index 89522eb82d..cf5093e521 100644
--- a/meta/recipes-support/debianutils/debianutils_5.24.bb
+++ b/meta/recipes-support/debianutils/debianutils_5.25.bb
@@ -6,12 +6,12 @@ HOMEPAGE = "https://packages.debian.org/sid/debianutils"
 BUGTRACKER = "https://bugs.debian.org/cgi-bin/pkgreport.cgi?pkg=debianutils;dist=unstable"
 SECTION = "base"
 LICENSE = "GPL-2.0-only AND SMAIL-GPL"
-LIC_FILES_CHKSUM = "file://debian/copyright;md5=4b667f30411d21bc8fd7db85d502a8e9"
+LIC_FILES_CHKSUM = "file://debian/copyright;md5=68a71d0343c320440de349506f6d815f"
 
 SRC_URI = "git://salsa.debian.org/debian/debianutils.git;protocol=https;branch=master;tag=debian/${PV} \
            "
 
-SRCREV = "015efec85971f1ce0fcfe6e26180f574846036ca"
+SRCREV = "a592bf6b39b5aedae6b9212dce4b4df36b49e18f"
 
 inherit autotools update-alternatives
 

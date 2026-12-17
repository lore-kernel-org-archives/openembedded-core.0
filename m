Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12127.1797474996685252937
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 18:36:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=Z2POMEnG;
 spf=none, err=permanent DNS error (domain: oak-lpgbuild08.wrs.com, ip: 205.220.178.238, mailfrom: prvs=681169f817=sgavini@oak-lpgbuild08.wrs.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNt9lD3533106;
	Thu, 17 Dec 2026 02:36:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=cnKRh8jhh
	9HKbbldlvdswBAdfBOxU2I/RgUpcUmRoKY=; b=Z2POMEnGcd6YQXdr1AJ6FMSoz
	bBia8A0jN/WDzXkioejT6VwfC6faAx1WMJIaF/qDMSWxo4xQx61lctCH1zoC3J6o
	FMGczkHVKDJNeOAfNkqgYS44HeQqXQit//OYQZ5qWNv9TMJPN7sr+a8t2wIJ8VfK
	Gg57l0+Qj84Wq3izDFnB8da41UquB3xyq8CbPILnU5vqDWkk8agqjcsGbuKbFGjd
	CDFo3GWhY9/03X2/sBOph+r9qdD/D9ysgvxw/8wyV6irKI5e+6XzHsziWvU/sV0B
	kVN7uwO4uJN104w83+eYWAMPI87tMsBrlu2vvx83/IA5p/1xbSsf6hurO2yLw==
Received: from ala-exchng02.corp.ad.wrs.com (ala-exchng02.wrs.com [128.224.246.37])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat6nwe-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 02:36:32 +0000 (GMT)
Received: from ala-p2exch02.corp.ad.wrs.com (10.11.226.102) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Wed, 16 Dec 2026 18:36:31 -0800
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-p2exch02.corp.ad.wrs.com (10.11.226.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.46; Wed, 16 Dec 2026 18:36:30 -0800
Received: from oak-lpgbuild08.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Wed, 16 Dec 2026 18:36:30 -0800
Received: by oak-lpgbuild08.wrs.com (Postfix, from userid 1762445539)
	id CD37441C0A6B; Thu, 17 Dec 2026 02:36:30 +0000 (UTC)
From: Sumanth Gavini <sumanth.gavini@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <randy.macleod@windriver.com>, <jaipaul.cheernam@est.tech>,
        <sumanth.gavini@windriver.com>
Subject: [PATCH RESEND 0/1] rpm: upgrade 6.1.0 -> 6.1.1
Date: Thu, 17 Dec 2026 02:36:29 +0000
Message-ID: <20261217023630.3157209-1-sumanth.gavini@windriver.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMCBTYWx0ZWRfXxkIbA+8NMYfc
 rmWR8cckyU0/nomLNxMOF2DK7m27D9Ea8inUpN5hXeDHlAx+qQp+oDVQ+co71HmVNMQjb/keSHA
 imH7kDUQU2ZDDgPbcGhvMZWeJjKi2ljlr1z1bfP4NIw9EseF5MJl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMCBTYWx0ZWRfXwMk5tM4yYRsC
 HAYlhFGVrL/snh88EA2RVS+SBkUg0ImLCQ+Nsq0DJn2Kz0FSPWkgyy78h3kz6+tH7N9HPgjwEsa
 opsiMoLrfbHpo6qb8e00iqFM88BivD2srPzuPPdKG6RTn6rljsFiq38JtuM4BUGpsZeoWK989Dx
 W55iXd4vcxedHX8CpWyUeKOlKeMQIwNYfobi9rr/8zeTOWoWWF7PAWpxTuF2St4iBCK2iikFIgd
 y9LoiH9uKP035UFqXiW1LPlgq/dRdW+6wCizp5N0fsmztbPkkdIYHPdfW+UWF9UmlINP/Er6dQ2
 CwSw9bNz7lsqaYi93JStv3K93hIeh6bjVM8xRnfHqjwedQdj9H71A+t/V46K+Wtbv90+yW1/TlV
 u/uP8nKjcKVV7+5hV9wVKHvuAVjnByW94rZAr6SvfkLi2l6ioaqLJjW+sVy2QImVXUoaNjOXL+8
 GS+E2+1La0MfoC8pDOg==
X-Proofpoint-ORIG-GUID: 08EAS9gYWU9pIMBO4qPXKef7_fpt3D9C
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b234ab0 cx=c_pps
 a=Lg6ja3A245NiLSnFpY5YKQ==:117 a=Lg6ja3A245NiLSnFpY5YKQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=fTW__CHxibyLmBMfj2wP:22 a=7-tjtpTsqQGEWhBsC9AA:9
X-Proofpoint-GUID: 08EAS9gYWU9pIMBO4qPXKef7_fpt3D9C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170010
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253131
Content-Type: text/plain; charset="utf-8"

Upgrade rpm from 6.1.0 to 6.1.1. This is a bug fix and security release
that includes fixes for CVE-2026-95519, CVE-2026-95520, CVE-2026-95521,
CVE-2026-84837, CVE-2026-84838 and CVE-2026-103242.

Recipe changes:
- rpm_6.1.0.bb is renamed to rpm_6.1.1.bb and SRCREV is updated.
- The existing patches in meta/recipes-devtools/rpm/files are refreshed
  to apply on 6.1.1.
- LIC_FILES_CHKSUM is unchanged. COPYING is identical in the 6.1.0 and
  6.1.1 release tags (md5 173bb5fcd0680812f4771daa00511604).

Testing:
The following commands were run successfully:

  bitbake rpm-native -c cleansstate && bitbake rpm-native
  bitbake rpm nativesdk-rpm
  bitbake core-image-minimal core-image-sato-sdk

core-image-minimal was booted in qemu (qemuarm64) and rpm --version
reports 6.1.1.

Sumanth Gavini (1):
  rpm: upgrade 6.1.0 -> 6.1.1

 ...Add-a-color-setting-for-mips64_n32-binaries.patch | 10 +++++-----
 ...s.txt-look-for-lua-with-pkg-config-rather-t.patch |  6 +++---
 ...d-an-unsatisfiable-dependency-when-building.patch |  9 +++++----
 ...rdcode-lib-rpm-as-the-installation-path-for.patch |  6 +++---
 .../0001-Do-not-read-config-files-from-HOME.patch    |  2 +-
 ...set-the-PATH-environment-variable-before-ru.patch |  6 +++---
 ...s-installing-execute-package-scriptlets-wit.patch |  8 ++++----
 ...k.c-do-not-insert-payloadflags-into-.rpm-me.patch |  6 +++---
 .../0001-lib-headerfmt.cc-Remove-format-module.patch |  5 +----
 ...saction.c-fix-file-conflicts-for-MIPS64-N32.patch |  4 ++--
 ...-Set-_pkgverify_level-to-digest-as-RCPM-4.2.patch |  9 +++------
 .../0001-tools-elfdeps.cc-Remove-format-module.patch |  7 ++-----
 ...rt-for-prefixing-etc-from-RPM_ETCCONFIGDIR-.patch |  4 ++--
 ...glob.c-avoid-using-GLOB_BRACE-if-undefined-.patch |  6 +++---
 ...-install-the-pkgconfig-dependency-generator.patch |  5 ++++-
 ....c-change-logging-level-around-scriptlets-t.patch | 12 ++++++------
 .../0017-critically-fail-if-post-install-fails.patch |  7 ++-----
 .../rpm/{rpm_6.1.0.bb => rpm_6.1.1.bb}               |  2 +-
 18 files changed, 53 insertions(+), 61 deletions(-)
 rename meta/recipes-devtools/rpm/{rpm_6.1.0.bb => rpm_6.1.1.bb} (99%)


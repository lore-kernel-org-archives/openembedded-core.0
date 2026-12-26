Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37577.1798260128544167228
 for <openembedded-core@lists.openembedded.org>;
 Fri, 25 Dec 2026 20:42:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=Bl2tVixe;
 spf=none, err=permanent DNS error (domain: ala-lpggp3.wrs.com, ip: 205.220.166.238, mailfrom: prvs=68201bc62e=sgavini@ala-lpggp3.wrs.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ4Uk021475799
	for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 20:42:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=hEtjrs1Sl
	GnNcbUjBfseCAVzK7KRh8fhd5kvi+Vcqxc=; b=Bl2tVixeOx/7h8No79eIaUiUG
	XueqGHDxW3nzhYyV3ocPB9LHtSYxluusU1MBn7KxrTj+XZbuu1qg8eriHF+Ckg4l
	Uz7Vyx5dLdHZjwqrG7jGZAwdAixr2RmpVZU99jUl+aGv40K62qI+aqmBxNiM2Z07
	zh5fOXYZI3mbCH1UdSs8nup8xcjonZc+D66SZzSmRvUdUrtwxUwQDG31Rh2mH4BY
	7x6CkMccuygifdJ5IyRz3I8hZc3UanDlxWzl9zPkh6NVpzvPquN3Ker8zU7zFBo9
	ZGyNnAfPfibeQDqksvgnHhL85mSsy6uL3waAVLspl56jD1vU/0a2xJ2awDoEg==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4js2a81gaq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 20:42:07 -0800 (PST)
Received: from ala-p2exch02.corp.ad.wrs.com (10.11.226.102) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Fri, 25 Dec 2026 20:42:07 -0800
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-p2exch02.corp.ad.wrs.com (10.11.226.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 25 Dec 2026 20:42:07 -0800
Received: from ala-lpggp3.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Fri, 25 Dec 2026 20:42:06 -0800
Received: by ala-lpggp3.wrs.com (Postfix, from userid 1762445539)
	id EFFD59000D7; Fri, 25 Dec 2026 20:42:06 -0800 (PST)
From: Sumanth Gavini <sumanth.gavini@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <sumanth.gavini@windriver.com>
Subject: [PATCH] git: upgrade 2.56.1 -> 2.98.0
Date: Fri, 25 Dec 2026 20:42:06 -0800
Message-ID: <20261226044206.203551-1-sumanth.gavini@windriver.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAxOCBTYWx0ZWRfXzSmACuEMeGPp
 1Itom4GLY2u3bzeHtcqLftz7WK8PZrUNTHWTxe1actBeSXzMyGCspidR+tri8JX+oObGiTRNfC+
 civ9cV5pNpng9PfotAQjITcocBPFXPjWjeW7egmy6nrvPWMKbFcT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAxOCBTYWx0ZWRfX3cew9gKqcFMk
 G6fRMyTOAArLbU4GsUEC1hCD3hqK62g9VSMT3OZLNuUrVqX4hNfn5niibR7A7P5AlrTs5d/jucM
 RRmSyONoA6ZE8TGX76dx8rE7oyJjZzDTJyZXCikjHei42Mow1CT8GY/uIDjQTWzZPAbC5YKS/Yv
 NTDnnrTsCYP9kPfAub4drfEfGNg6wIncHfcUrYdpQGOIAkIzix7gDftln0M8b2suwq7TbkGbOWh
 0AvRxu8/q/S6FJciVKipB8japPD835qUf+3X2OedakNE0cbUDAUvOo4IR/ASydSpA6ko2t9k0I+
 kGsbjBY8hEVwTya9BpjHVrBBAOIUtZvguAFm4GzFA7U0Pbyf+5MTs6WH1/16in5f3te5LuyJG0+
 MW+IJEkSTdm03LOTHiYTUsHQOLyFEtd3K7cenQZtcRXXnFDaGP8k0ep+oWxScDshcQsef51lohN
 KqDMZIgzKj6UMpJ/pIA==
X-Proofpoint-ORIG-GUID: sCfcXDyyOXdEutwoJaMk6Mch_FdCgZXx
X-Authority-Analysis: v=2.4 cv=ULFIjyfy c=1 sm=1 tr=0 ts=6b2f459f cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=HK-ge7EqtdluswH-FwHe:22 a=p0WdMEafAAAA:8 a=t7CeM3EgAAAA:8 a=ag1SF4gXAAAA:8
 a=nORHaUNTceFoBLtvKdQA:9 a=FdTzh2GWekK77mhwV6Dw:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-GUID: sCfcXDyyOXdEutwoJaMk6Mch_FdCgZXx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 malwarescore=0 phishscore=0 clxscore=1015
 bulkscore=0 impostorscore=0 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260018
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 04:42:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253676
Content-Type: text/plain; charset="utf-8"

Git v2.98 is the antepenultimate release before Git 3.0.

Release notes:
https://gitlab.com/git-scm/git/-/blob/v2.98.0/Documentation/RelNotes/2.98.0.adoc

Highlights:
* git history (experimental): new 'squash' subcommand.
* New 'report' hook for git receive-pack.
* USE_NSEC build knob replaced by runtime config core.useNanosec.
* 'ref storage format' terminology unified; --ref-storage-format now
  accepts <format>://<payload>.
* git var can print identity components and takes multiple keys.
* git blame/annotate use .git-blame-ignore-revs by default if present.

The release notes list no CVE fixes.

Refresh fixsort.patch (patch header hash only).
No license change: COPYING and all LIC_FILES_CHKSUM entries are unchanged.

Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
---
 meta/recipes-devtools/git/git/fixsort.patch                | 2 +-
 meta/recipes-devtools/git/{git_2.56.1.bb => git_2.98.0.bb} | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-devtools/git/{git_2.56.1.bb => git_2.98.0.bb} (98%)

diff --git a/meta/recipes-devtools/git/git/fixsort.patch b/meta/recipes-devtools/git/git/fixsort.patch
index c68f7be5d3..0ced6b511e 100644
--- a/meta/recipes-devtools/git/git/fixsort.patch
+++ b/meta/recipes-devtools/git/git/fixsort.patch
@@ -1,4 +1,4 @@
-From d6a4fa6fa4529f37856913b598d4b3760d64e7a3 Mon Sep 17 00:00:00 2001
+From 9b2b71bd4e69d5d37b231c59aec201ecbc522722 Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Wed, 17 Feb 2021 17:57:13 +0000
 Subject: [PATCH] generate-configlist.sh: Fix determinism issue
diff --git a/meta/recipes-devtools/git/git_2.56.1.bb b/meta/recipes-devtools/git/git_2.98.0.bb
similarity index 98%
rename from meta/recipes-devtools/git/git_2.56.1.bb
rename to meta/recipes-devtools/git/git_2.98.0.bb
index 48a92673cf..1bffed234d 100644
--- a/meta/recipes-devtools/git/git_2.56.1.bb
+++ b/meta/recipes-devtools/git/git_2.98.0.bb
@@ -175,7 +175,7 @@ EXTRA_OECONF += "ac_cv_snprintf_returns_bogus=no \
                  "
 EXTRA_OEMAKE += "NO_GETTEXT=1"
 
-SRC_URI[tarball.sha256sum] = "fd0c0495427dc9ac445fdced8e36bb5eb6f233a14da5db3c6dfd8dcfa7f85761"
+SRC_URI[tarball.sha256sum] = "c11dc31fe699c007d646d1d109be63afceb6da1e0c33b71b6e0e7bab4b95bca7"
 
 CVE_STATUS[CVE-2024-32002] = "fixed-version: fixed since v2.46.0"
 CVE_STATUS[CVE-2024-50349] = "fixed-version: fixed since v2.49.0"

Received: from rcdn-iport-9.cisco.com (rcdn-iport-9.cisco.com [173.37.86.80])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.44643.1797831956919194888
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 21:45:57 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=he46tZq+;
 spf=pass (domain: cisco.com, ip: 173.37.86.80, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4330; q=dns/txt;
  s=iport01; t=1797831956; x=1799041556;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=K96lG4ikKxzGGsb9Z35L1+r/9sLpdOROhlRLqR/p06I=;
  b=he46tZq+Q5BiV7fFRK8cIJT/0DMe05tw1bPoBPqt1U2FFGRB7W5dvfFj
   sPaWN92HScWrLTgGJAE+ZYOVi4zskofydHnzG9P53zLaJBpsQ5haLySeR
   WvfMhFnEvKKIUm56150Q3vKnwhTjnJeBVQoiPJyrdWR6NrPKiu4XuyKnv
   5zHGdCjXuXqPrlPBkjmEM/xma6ZuAvYqUb1g0rdrh1BNP4qxnc4nyGHvR
   1Ux0N3utHfYT4jPb+MlUEX5c1opGK3K8ppm0Nnd6LVybbgGD3rMyacDxd
   NJ51Z4rna/A4ACpu96yP0AdUetd4BUl/cKNCSJxef5MBaIQtsBLrKUbjA
   w==;
X-CSE-ConnectionGUID: 8/h9znPdS8K8Cd6yDfyvpg==
X-CSE-MsgGUID: 8L9zjIa9T/yr/4kN9nSAXQ==
X-IPAS-Result: =?us-ascii?q?A0BaAwCkuyhr/5H/Ja1aglmDTGBDSQSTWAGCcJ4sgX4LA?=
 =?us-ascii?q?QEBDyEWDQQBAYUFjigCJjQJDgECBgUBAQEBAQoBAQUBAQECAQcFgQ4Thk8Nk?=
 =?us-ascii?q?BUBBCYLARgBLTBYBEQagmgBgnQDEbxRGzeBeTOBAYMpATkBgRrbQBWBOIVCi?=
 =?us-ascii?q?Cp1AYUAJxsbgXKBFYNqgmECAQEBgU6GVQSCInoSglWMCYFJihlIgR4DWSwBV?=
 =?us-ascii?q?RMNCgsHBYFoAzUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBKyZdASGBBoF1A?=
 =?us-ascii?q?oJQggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVgCAIND?=
 =?us-ascii?q?G85EDAcJC8FFyY8GweBDCccGhYOAiUGEx8LgQMYBQdoBxUnGQEEGA1IESw3F?=
 =?us-ascii?q?RkEPm4HlUN4gimBDwciAoEYZUaTKDyReqERCiiDe4wmjUCHfBozqnOZCI4Ll?=
 =?us-ascii?q?lWEa4FoPIFZcBWCbgEzCQpAGQ+SJIUTyUgnMgIBCDIBAQcCBw4DC4FokAKBf?=
 =?us-ascii?q?gEB?=
IronPort-Data: A9a23:REPrq6hGuOOiIxfSsv2nocjfX161MREKZh0ujC45NGQN5FlHY01je
 htvDzuHOfuDNGXyL4xzbYW+oUwPu5HXyIRnQVY+pHw9QiJjpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeOULOZ82QsaDxNsfjb8EkHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqVIveYmE2d2+
 cdIC2AmYk6Sq+yn3qq0H7wEasQLdKEHPasFsX1miDWcBvE8TNWbE+PB5MRT23E7gcUm8fT2P
 pVCL2EwKk6dPlsWZgp/5JEWxI9EglHzcDBcoVOErII84nPYy0p6172F3N/9J4HUG5sMxhbEz
 o7A1zTdUwMYFdXO9X2U6DXwhcmemxjSaLtHQdVU8dYv2jV/3Fc7DwUbU1a+q/S1hkOyHtlYM
 UE8/is1sbN081SmSNT4VRC0rHOI+BkGVLJt//YS8gqBzO/Qpg2eHGVBFm4HY909v8hwTjsvv
 rOUo+7U6fVUmOX9YRqgGn289Fte5QB9wbc+WBI5
IronPort-HdrOrdr: A9a23:Sj3Lmq2sI4c+5kD1MiWZAwqjBIQkLtp133Aq2lEZdPWaSKOlfq
 eV7ZEmPHDP6Qr5NEtMpTniAtjjfZqjz/5ICOAqVN/INjUO01HHEGgN1+ffKkXbak7D398Y87
 t8eK5jD9C1J117gcHmpDScKb8bsb26GGTCv5a585+rJjsaDJ1d0w==
X-Talos-CUID: =?us-ascii?q?9a23=3AeLxycGkfYq4EShqGLJ2N69bW9rrXOS2azCbCJXe?=
 =?us-ascii?q?0MjZKGJaZF0689rJ6i8U7zg=3D=3D?=
X-Talos-MUID: 9a23:ufhoJwqnibuaAJweXzIez2FGZdVqwq3/NAcci9JauO/VMxdZCw7I2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,117,1794873600"; 
   d="scan'208";a="556661084"
Received: from rcdn-l-core-08.cisco.com ([173.37.255.145])
  by rcdn-iport-9.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 21 Dec 2026 05:45:55 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-08.cisco.com (Postfix) with ESMTPS id B7A15180001C1;
	Mon, 21 Dec 2026 05:45:55 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 5FDEDCC1611; Sun, 20 Dec 2026 21:45:55 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][scarthgap][PATCH v2 0/6] rsync: upgrade 3.2.7 -> 3.5.1
Date: Sun, 20 Dec 2026 21:45:46 -0800
Message-Id: <20261221054552.1558403-1-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: rcdn-l-core-08.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 05:46:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253434
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Supersedes: https://lore-kernel.gnuweeb.org/openembedded-core/20261030050243.1395053-1-dkelaiya%40cisco.com/T/

The Yocto TSC approved rsync upgrades for Scarthgap and Wrynose as
a stable-branch exception [1]. This series supersedes the earlier
single-patch submission with six OE-Core master upgrades [2]-[7],
applied in version order.

Changes since the single-patch submission:
- Split the combined upgrade into six master cherry-picks, retaining
  each original author, sign-offs, and master commit provenance.
- Move removal of all twelve CVE-2024 backports to v3.4.1.
  Eleven are included in v3.4.0 [8]; the
  CVE-2024-12087-0003.patch follow-up [9] first shipped
  in v3.4.1. Remove CVE-2025-10158 and CVE-2026-41035
  backports at the 3.4.2 step. Each intermediate recipe
  now applies only the source patches it needs.
- The final 3.5.1 tree is unchanged from the single-patch submission.

[1] https://lists.openembedded.org/g/openembedded-core/message/248203
[2] https://github.com/openembedded/openembedded-core/commit/2c3b75a1f3b6d3177603b8982d61c5b8ba73aef0
[3] https://github.com/openembedded/openembedded-core/commit/25e139d8b2a52c85cf1353c8da246aedaedb40d1
[4] https://github.com/openembedded/openembedded-core/commit/7ae818a6c3635bff7701c339174b6d281a507462
[5] https://github.com/openembedded/openembedded-core/commit/3f583855eece3b022dec3703e6622eedac0159e9
[6] https://github.com/openembedded/openembedded-core/commit/5a5de1c212718d3918dfbe9b6ab770dd76316d6f
[7] https://github.com/openembedded/openembedded-core/commit/6367a867b6a6079bf83eeffcc8bca5f5ec22b7ab
[8] https://download.samba.org/pub/rsync/NEWS.html
[9] https://github.com/RsyncProject/rsync/commit/996af4a79f9afe4d7158ecdd87c78cee382c6b39

Archana Polampalli (1):
  rsync: upgrade 3.3.0 -> 3.4.1

Jaipaul Cheernam (2):
  rsync: upgrade 3.4.4 -> 3.5.0
  rsync: upgrade 3.5.0 -> 3.5.1

Richard Purdie (2):
  rsync: upgrade 3.4.1 -> 3.4.2
  rsync: upgrade 3.4.2 -> 3.4.4

Wang Mingyu (1):
  rsync: upgrade 3.2.7 -> 3.3.0

 ...-prototypes-to-function-declarations.patch | 126 ++----------
 .../rsync/files/CVE-2024-12084-0001.patch     | 156 --------------
 .../rsync/files/CVE-2024-12084-0002.patch     |  43 ----
 .../rsync/files/CVE-2024-12085.patch          |  32 ---
 .../rsync/files/CVE-2024-12086-0001.patch     |  42 ----
 .../rsync/files/CVE-2024-12086-0002.patch     | 108 ----------
 .../rsync/files/CVE-2024-12086-0003.patch     | 108 ----------
 .../rsync/files/CVE-2024-12086-0004.patch     |  41 ----
 .../rsync/files/CVE-2024-12087-0001.patch     |  49 -----
 .../rsync/files/CVE-2024-12087-0002.patch     |  31 ---
 .../rsync/files/CVE-2024-12087-0003.patch     |  40 ----
 .../rsync/files/CVE-2024-12088.patch          | 141 -------------
 .../rsync/files/CVE-2024-12747.patch          | 192 ------------------
 .../rsync/files/CVE-2025-10158.patch          |  36 ----
 .../rsync/files/CVE-2026-41035.patch          |  39 ----
 .../rsync/files/determism.patch               |  20 +-
 .../rsync/files/makefile-no-rebuild.patch     |  11 +-
 .../rsync/{rsync_3.2.7.bb => rsync_3.5.1.bb}  |  17 +-
 18 files changed, 37 insertions(+), 1195 deletions(-)
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12084-0001.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12084-0002.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12085.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12086-0001.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12086-0002.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12086-0003.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12086-0004.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12087-0001.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12087-0002.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12087-0003.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12088.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2024-12747.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2025-10158.patch
 delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2026-41035.patch
 rename meta/recipes-devtools/rsync/{rsync_3.2.7.bb => rsync_3.5.1.bb} (79%)

-- 
2.35.6


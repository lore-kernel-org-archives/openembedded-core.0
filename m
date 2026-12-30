Received: from rcdn-iport-4.cisco.com (rcdn-iport-4.cisco.com [173.37.86.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10243.1798608380951682750
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:26:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=ZhDXEiUJ;
 spf=pass (domain: cisco.com, ip: 173.37.86.75, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4184; q=dns/txt;
  s=iport01; t=1798608380; x=1799817980;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=w9giUnIZRf1AN/0QLNTXzDKXXRFxieCjKbGf+q1E+5w=;
  b=ZhDXEiUJY2qhUA8Qh5XGEFHO9GTzkfHkQyBB70aHrSo5lgXshx1ckMFo
   E2uFuHBbt45NKeq9mKFIoIPiqB/jFJ6o1huRhGJI2TT2DOqTC7wcEWP6u
   3u9FWVR6bhOIQK5sisV8g8N2QECRTG/NbGPeKSn19OQ9Zu6F9y9zbu7/3
   DF6+XkJiHNCd4IWuMylRNJpDVMbHYefkxO3FzZHGDvCb4BGFF0lrmDI5s
   ZNIZXlqCoFCeWTf67DxTlpiy1N7qX71iRlp6XTS2eBbEP03d0vXJ+ATvq
   HEsO7d8QEKK4E4AMFcmlcrfcwe77u7kudQDTshC7iRSsDwDWhntMgRmKG
   w==;
X-CSE-ConnectionGUID: e9037GQsRTOH/B9dr51u8g==
X-CSE-MsgGUID: XSjKpCKUQqyoMIRzgesgMA==
X-IPAS-Result: =?us-ascii?q?A0BXAwCilDRr/4v/Ja1aHgE8DAILgWWDTGFCSZNcAU+CI?=
 =?us-ascii?q?YEWnRaBfgsBAQEPKhoEAQGTMQImNAkOAQIGBQEBAQEBCgEBBQEBAQIBBwWBD?=
 =?us-ascii?q?hOGXJBLARgBXVxEgwIBgnQCAbk/giyBAYMpAYFU20AVgTiFQogqdoUAJxsbg?=
 =?us-ascii?q?XKBFYJ0dosJBIINFXoSjl6MCUiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjO?=
 =?us-ascii?q?xeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdQKCUIIAAgFGQQ4HRVMJJUMSRyQiC?=
 =?us-ascii?q?BIJARMaLAqBGjU8CSY/FQxnCxoFYAgCDQxxORAwHCQvBRcmPBsHgQwnHBoWD?=
 =?us-ascii?q?gIlBhMfC4EAGAUHZgcVJyhHDUgRLDcVGQQ+bgeVbXiCL1kKKwEHKIEwORAvH?=
 =?us-ascii?q?JJ/klqhEQoog3uMJpU8GjOqc5kIhBifLk1NhGuBaDyBWXAVgyIJShkP1UIkN?=
 =?us-ascii?q?T0CBwIHDgMLkWgCJgIFgVEBAQ?=
IronPort-Data: A9a23:IOfzZqiGze7hZPWkDELWD88LX161MREKZh0ujC45NGQN5FlHY01je
 htvDDjTOfmOZ2LxedElbI3j9UoFuZPUy9JkHVNorS8zFy1jpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeOULOZ82QsaDxNsfjS8EgHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUVq74sXk537
 sYkDxBKREGPnb/v3eK0H7wEasQLdKEHPasFsX1miDWcBvE8TNWbGePB5MRT23E7gcUm8fT2P
 pVCL2EwKk6dPlsWYQZ/5JEWxI9EglH2aCVRslecv4I84nPYy0p6172F3N/9J4LSFJwExh/Gz
 o7A11TCADICH/+i8COU9VeNvP3AkDj0fatHQdVU8dYv2jV/3Fc7DwUbU1a+q/S1hkOyHtlYM
 UE8/is1sbN081SmSNT4VRC0rHOI+BkGVLJt//YS8gqBzO/Qpg2eHGVBFmQHY909v8hwTjsvv
 rOUo+7U6fVUmOX9YRqgGn289Fte5QB9wbc+WBI5
IronPort-HdrOrdr: A9a23:EeVEz6imFQ6WUVj825zYrhwkYXBQXuoji2hC6mlwRA09TyX+rb
 HNoB1173HJYVoqNU3I+urwW5VoP0m8yXcd2+B4Vt2ftWLd11dAQrsP0WKb+V3dMhy70PJB3q
 F9dKU7ItjxAV9myfve2mCDYrMdKB3tytHOuQ8YpE0dKT1XVw==
X-Talos-CUID: 9a23:5UZUWGDX4DJCJKb6EyQ2rBVLNfk+SEH67DD6ckOiVD90GLLAHA==
X-Talos-MUID: 9a23:Rmct/gZiKHQ2U+BThwTupylJF/pR+rWpLWE3g5oLoMahHHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="560919016"
Received: from rcdn-l-core-02.cisco.com ([173.37.255.139])
  by rcdn-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:26:19 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-02.cisco.com (Postfix) with ESMTPS id B599718000362
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:19 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 5ED46CC1634; Tue, 29 Dec 2026 21:26:19 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH v2 00/09] openssh: Security fixes
Date: Tue, 29 Dec 2026 21:26:00 -0800
Message-Id: <20261230052609.3623151-1-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-02.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253814
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This series addresses ten OpenSSH CVEs in the Blacksail
openssh 10.5p1 recipe. Eight patches backport source fixes for nine
CVEs. One patch records that CVE-2026-106588 does not apply to the
recipe's Linux build.

OpenSSH 10.5p1 already includes fixes for CVE-2026-73283,
CVE-2026-73282 and CVE-2026-73281. They are part of the baseline
and are not resent in this series.

The source backports cover CVE-2026-106584, CVE-2026-106586,
CVE-2026-106587, CVE-2026-106582, CVE-2026-106585,
CVE-2026-106583, CVE-2026-106552, CVE-2026-106553 and
CVE-2026-106555. One patch addresses both CVE-2026-106553
and CVE-2026-106555. The configuration status patch covers
CVE-2026-106588.

CVE-2026-106589 remains unignored. The stock Linux build enables file
descriptor passing, but a customized build using
--disable-fd-passing can remain affected.

Changes in v2:
- Include the upstream RevokedKeys and ChannelTimeout array follow-up
  for CVE-2026-106587.
- Include the upstream negative-timestamp follow-up for
  CVE-2026-106584, which handles DST conversion across the epoch.
- Remove v1's platform-based CVE_STATUS for CVE-2026-106589. The
  v1 patch was metadata-only, and its unconditional status could hide
  the CVE in builds that explicitly disable FD passing.
- Retain the upstream authopt test follow-ups for CVE-2026-106586
  and document their separate AArch64 QEMU user-mode validation.
- Explain the 10.5p1 post-authentication behavior retained in the
  CVE-2026-106587 backport; omit revision-header-only notes.
- Clarify that the scalar CVE-2026-106587 fix shipped in 10.6p1;
  the array follow-up came later.
- Rebase onto Blacksail commit 3fe445a. The OpenSSH recipe baseline
  is unchanged.

Ashishkumar Parmar (9):
  openssh: Fix CVE-2026-106584
  openssh: Fix CVE-2026-106586
  openssh: Fix CVE-2026-106587
  openssh: Fix CVE-2026-106582
  openssh: Fix CVE-2026-106585
  openssh: Ignore CVE-2026-106588
  openssh: Fix CVE-2026-106583
  openssh: Fix CVE-2026-106552
  openssh: Fix CVE-2026-106553 and CVE-2026-106555

 .../openssh/openssh/CVE-2026-106552.patch     |  59 ++++++++++
 .../CVE-2026-106553_CVE-2026-106555_p1.patch  | 103 ++++++++++++++++++
 .../CVE-2026-106553_CVE-2026-106555_p2.patch  |  78 +++++++++++++
 .../CVE-2026-106553_CVE-2026-106555_p3.patch  |  53 +++++++++
 .../openssh/openssh/CVE-2026-106582.patch     |  95 ++++++++++++++++
 .../openssh/openssh/CVE-2026-106583.patch     |  39 +++++++
 .../openssh/openssh/CVE-2026-106584.patch     |  46 ++++++++
 .../openssh/openssh/CVE-2026-106585.patch     |  35 ++++++
 .../openssh/openssh/CVE-2026-106586_p1.patch  |  33 ++++++
 .../openssh/openssh/CVE-2026-106586_p2.patch  |  95 ++++++++++++++++
 .../openssh/openssh/CVE-2026-106586_p3.patch  |  32 ++++++
 .../openssh/openssh/CVE-2026-106587_p1.patch  |  57 ++++++++++
 .../openssh/openssh/CVE-2026-106587_p2.patch  |  48 ++++++++
 .../openssh/openssh_10.5p1.bb                 |  14 +++
 14 files changed, 787 insertions(+)
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106552.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106553_CVE-2026-106555_p1.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106553_CVE-2026-106555_p2.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106553_CVE-2026-106555_p3.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106582.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106583.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106584.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106585.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106586_p1.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106586_p2.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106586_p3.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106587_p1.patch
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106587_p2.patch

-- 
2.35.6


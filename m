Received: from rcdn-iport-5.cisco.com (rcdn-iport-5.cisco.com [173.37.86.76])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10559.1798610273213751814
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:57:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=JpuxVxOe;
 spf=pass (domain: cisco.com, ip: 173.37.86.76, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=3286; q=dns/txt;
  s=iport01; t=1798610273; x=1799819873;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Oszg6K0Ug3LE50/2d1H264yRnE5Dlf9aUkCv42CTTYM=;
  b=JpuxVxOetfA9aO5Y3b+g4z8aS4PhyYzu3Z9/32//vmMiSrjQ5syVi6Uo
   9njJLlPIpXUw6wYjY+CaME2sT3yjL5lOiHEOzgJuPFSZWcd+z0Fuq4yHr
   HFK6/mT8/nmATOQW25TyZjHOhpjs6updhazYsFjlNILqbguVr4RH0t0mO
   ypQIgvGwBCXM5NiIkudZZa2qvkOPzpVns9AaEoO6Bx1R+fX4XG1M6c2yk
   p05WQnmDNYwqU+uxANcw84Lr50UP3ryRemGZ/vSsxs4VGqRo9/qMo9j+d
   Ak6uswQDYqUpwAIJq5bCFm1aFkMzKT2lH5BdB5a2U9VHZpZjdcceYwUy8
   A==;
X-CSE-ConnectionGUID: 7CZek3jyTQui77hBcRE9jg==
X-CSE-MsgGUID: 88Rr3aV7ST6ulSnpzlaTiw==
X-IPAS-Result: =?us-ascii?q?A0AwDAAlnDRr/5D/Ja1QChwBAQE8AQEEBAEBAgEBBwEBg?=
 =?us-ascii?q?WUCg0pgQ0mTXAFPgiGeLIF+CwEBAQ8HAiEaBAEBkzECJjQJDgECBgUBAQEBA?=
 =?us-ascii?q?QoBAQUBAQECAQcFgQ4ThlyQSwEYAV1cRIMCAYJ0A7kwgiyBAYMpAYFU20AUA?=
 =?us-ascii?q?YE4AYVBiCp2hQAnGxuBcoR/hBaGcwSCIoEMgXKMbIwJSIEeA1ksAVUTDQoLB?=
 =?us-ascii?q?wWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXiGBBoF1AoJQggACA?=
 =?us-ascii?q?UZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVgCAINDHE5EDAcJ?=
 =?us-ascii?q?C8FFyY8GweBDCccGhYOAiUGEx8LgQAYBQdmBxUnKEcNSBEsNxUZBD5uB5Vte?=
 =?us-ascii?q?IIvWDcHKIEwOAEQL5MbklqhEQoog3uMJpU8GjOqc5giZoQYny5NTYRrgWg8R?=
 =?us-ascii?q?oETcBWDIglKGQ/VSycyPQIHAgcOAwuTaAEB?=
IronPort-Data: A9a23:68KMKKuxtZAjf04OT9R/EHgUBefnVABfMUV32f8akzHdYApBsoF/q
 tZmKT+POPyPMDage9glPNnj8U4GvZ/dyIBrHAVo+3g1HiNDgMeUXt7xwmUckM+xwmwvaGo9s
 q3yv/GZdJhcokf0/0nrb/656ykmiMlkf5KkYMbcICd9WAR4fykojBNnioYRj5Vh6TSDK1vlV
 eja/YuFaTdJ5xYuajhKsvjZ+Us01BjPkGpwUmIWNKgjUGD2zxH5PLpHTYmtIn3xRJVjH+LSb
 47r0LGj82rFyAwmA9Wjn6yTWhVirmn6ZFXmZtJ+AsBOszAazsAA+v9T2Mk0NS+7vw60c+VZk
 72hg3AfpTABZcUgkMxFO/VR/roX0aduoNcrKlDn2SCfItGvn3bEm51T4E8K0YIwpc1FDGIV9
 +0kES0MMU+DremM7eO5Rbw57igjBJGD0II3oHpsy3TdSP0hW52GG/qM7t5D1zB2jcdLdRrcT
 5NGMnw0M1KaPkAJYwtLYH49tL/Aan3XcyFYoVGcv4I84nPYy0p6172F3N/9J4LTH58KxRnEz
 o7A1zSpOAtBPeLA8gbb73aXgPfdmSrHWZ1HQdVU8dYv2jV/3Fc7DwUbU1a+q/S1hkOyHtlYM
 UE8/is1sbN081SmSNT4VRC0rHOI+BkGVLJt//YS8gqBzO/Qpg2eHGVBFmEHY909v8hwTjsvv
 rOUo+7U6fVUmOX9YRqgGn289Fte5QB9wbc+WBI5
IronPort-HdrOrdr: A9a23:aToaZ6C0dDVkip/lHemc55DYdb4zR+YMi2TDsHoBKyC9Hfb3qy
 nDppkmPHzP+VUssQ8b+OxoUZPoKRi3yXcf2+Ys1NmZMDUOwFHJEKhSqa3/3jbnByryssRZ1a
 tmbuxCLeeYNykesS4/izPIdOrJB7K8gcSVuds=
X-Talos-CUID: 9a23:S0hYCG0O4DbR6+9SyPv1KbxfResXf36GzmbsGlK5VjlpYravZA6S9/Yx
X-Talos-MUID: =?us-ascii?q?9a23=3AyXAZuA5xHBHe30Q0jhVZ+qZgxow4s560U0kzzq4?=
 =?us-ascii?q?65dSADipoKTOUsDWoF9o=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="561227374"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:57:52 +0000
Received: from sjc-ads-5245.cisco.com (sjc-ads-5245.cisco.com [10.28.23.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 2F16F180003C6
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:57:52 +0000 (GMT)
Received: by sjc-ads-5245.cisco.com (Postfix, from userid 1887505)
	id CBE3ACC1611; Tue, 29 Dec 2026 21:57:51 -0800 (PST)
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <hthakar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose][PATCH v2 0/9] openssh: Security fixes
Date: Tue, 29 Dec 2026 21:57:42 -0800
Message-Id: <20261230055751.3584905-1-hthakar@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5245.cisco.com [10.28.23.9];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.23.9, sjc-ads-5245.cisco.com
X-Outbound-Node: rcdn-l-core-07.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:57:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253821
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

This series addresses ten OpenSSH CVEs in the Wrynose OpenSSH 10.3p1
recipe. Eight patches backport fixes for nine CVEs. One records
CVE-2026-106588 as not applicable to the Linux recipe.

Changes in v2
- Rebase onto Wrynose commit 005751ae88bc.
- Identify the files whose upstream $OpenBSD revision headers were
  omitted from the backports.
- Remove redundant cherry-pick trailers from the embedded patches and
  retain the upstream commit URLs in Upstream-Status.
- Explain why 2/9 keeps both authopt unit-test follow-ups and
  record the direct test results and recipe-sysroot command.
- In 3/9, explain why 10.3p1 keeps the post-authentication cleanup
  and remove the extra blank line from the pre-authentication hunk.
- Drop the CVE-2026-106589 status override and leave it to normal OE
  CVE matching when the database includes the record.
- In 7/9, regenerate the ssh_valid_ruser() diff with normal context.

Hetvi Thakar (9):
  openssh: fix CVE-2026-106584
  openssh: fix CVE-2026-106586
  openssh: fix CVE-2026-106587
  openssh: fix CVE-2026-106582
  openssh: fix CVE-2026-106585
  openssh: Ignore CVE-2026-106588
  openssh: fix CVE-2026-106583
  openssh: fix CVE-2026-106552
  openssh: fix CVE-2026-106553 and CVE-2026-106555

 .../openssh/openssh/CVE-2026-106552.patch     |  62 +++++++++++
 .../CVE-2026-106553_CVE-2026-106555_p1.patch  | 100 ++++++++++++++++++
 .../CVE-2026-106553_CVE-2026-106555_p2.patch  |  80 ++++++++++++++
 .../CVE-2026-106553_CVE-2026-106555_p3.patch  |  55 ++++++++++
 .../openssh/openssh/CVE-2026-106582.patch     |  95 +++++++++++++++++
 .../openssh/openssh/CVE-2026-106583.patch     |  44 ++++++++
 .../openssh/openssh/CVE-2026-106584.patch     |  36 +++++++
 .../openssh/openssh/CVE-2026-106585.patch     |  42 ++++++++
 .../openssh/openssh/CVE-2026-106586_p1.patch  |  37 +++++++
 .../openssh/openssh/CVE-2026-106586_p2.patch  |  99 +++++++++++++++++
 .../openssh/openssh/CVE-2026-106586_p3.patch  |  37 +++++++
 .../openssh/openssh/CVE-2026-106587.patch     |  59 +++++++++++
 .../openssh/openssh_10.3p1.bb                 |  13 +++
 13 files changed, 759 insertions(+)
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
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106587.patch


base-commit: 005751ae88bc419529d88956863050e51c0d4336
-- 
2.35.6


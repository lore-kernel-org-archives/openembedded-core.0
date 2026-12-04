Received: from aer-iport-8.cisco.com (aer-iport-8.cisco.com [173.38.203.70])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4724.1796377890842772679
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:51:31 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=QVLiV3KZ;
 spf=pass (domain: cisco.com, ip: 173.38.203.70, mailfrom: yurade@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1209; q=dns/txt;
  s=iport01; t=1796377891; x=1797587491;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=M78Cfgvf5eVQqdBwANdIYGo947gy6H3I/obNkviiCrM=;
  b=QVLiV3KZmWatn62zJd/hxO2yI2/695h3ffe3xXc9OgfOOLswm6A8iKeN
   Y+TAwQExoLZqUWCnJCj1khOqXsisGH2tv8mb86rSZ3l3VolQC4FPyf37P
   K5lSCBwpQU4C3x2rAZJKRuWchfqm3yOaZFx+rkvt1K9g03mRF5IT6FeDs
   A+jGWfzJpfrMRv5raxUtATFVBE6fD5uad0et6w4imdZKGBCv5316Hvmsn
   L81cqL5mU+4wEjfayy0yYoGRL2RsbSHSduJm84Ecj7/MIAPzoaz/MteTm
   Xx4qP1TKp+TrCw0oeej9dzgD1EWhLnAw2Nzj3eOojflLht/3E1qYgRmlI
   g==;
X-CSE-ConnectionGUID: OxJJscfmQt607+h7lQiW7g==
X-CSE-MsgGUID: aVPee+UAS92yOScLdi1vVA==
X-IPAS-Result: =?us-ascii?q?A0A/AgCVjBJr/89K/pBaglmCV3VhQkkDlCmgToF+DwEBA?=
 =?us-ascii?q?Q89FAQBAZMrAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBAgEHBYEOE?=
 =?us-ascii?q?4ZPDZBLAYFSRIMCAYJ0AgERuGGCLIEBhH7ZS4FoAQsUAYE4jWl1AYR+JxuBS?=
 =?us-ascii?q?USBFYNqgQWBXAKCLYV5BIMcEpoESIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdg?=
 =?us-ascii?q?SM7F4EHGwYFgRyBHoESgQNbgSsmXiGBBoF2AoJRggACAUZBDgdFUwklQxJHJ?=
 =?us-ascii?q?CIIEgkBExosCoEaNTwJJj8VDGcLGgVhCAINDHI5EDAcJC8FFyY8GweBDCcdG?=
 =?us-ascii?q?xcOAigGFSELgQsaBQc0GA1IESw3FRkEPm4HlHqDH4EOLCCBZSeldaERhC2MJ?=
 =?us-ascii?q?ZU7GjOqcwuYfY4LllSEa4FoPIFZMxoIGxWCbgEzCUoZD445g2vODiQ1Di8BA?=
 =?us-ascii?q?QcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:+wn4CaDSyqKCdhVW/2Piw5YqxClBgxIJ4kV8jS/XYbTApGklgzMHy
 DNKCDrVOvuJZjT3LYhybt62oEsEvpSAztFhOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX9h2YtWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE5OVMLlo9M4gh5rgvXiJOq
 vghKQ9SYUXW7w626OrTpuhEj8k5ac2uN4QFtzQ4k3fSDO0tRtbIRKCiCd1whWtswJoTQbCBO
 4xDMWUHgBfoO3WjPn8GFYg3kOqAjXjkeDoeo1WQzUYyyzaJlFUuieG2WDbTUtW0fchY3Xuxn
 TOc7kPCCTUWNYWB9xPQpxpAgceKx0sXQrk6E6W18PNvilCfymEfTRYRT1aTpfiillX4XMpSL
 UER8CcioaU+skuxQbHAswaQqXOe+xpZUN1KHqhitkeGy7Hf5ECSAW1soiN9VeHKffQeHVQCv
 mJlVfuwbdCzmNV5kU6gy4o=
IronPort-HdrOrdr: A9a23:suoYFqhvXyGphDmVWKd6o9PNYHBQXuoji2hC6mlwRA09TyX+rb
 HNoB1173HJYVoqNU3I+urwW5VoP0m8yXcd2+B4Vt2ftWLd11dAQrsP0WKb+V3dMhy70PJB3q
 F9dKU7ItjxAV9myfve2mCDYrMdKB3tytHOuQ8YpE0dKT1XVw==
X-Talos-CUID: =?us-ascii?q?9a23=3ArCdyLGg89RR0vSDYn6qV5vAaLTJuVW3/7mzbLUq?=
 =?us-ascii?q?BFTgxF/6VFlup+Zw7nJ87?=
X-Talos-MUID: 9a23:yaRfpASPZvZZl/hvRXTluglvOYRVyp//UlEqqp4it8jdKxJZbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="62017113"
Received: from aer-l-core-06.cisco.com ([144.254.74.207])
  by aer-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 09:51:27 +0000
Received: from sjc-ads-1246.cisco.com (sjc-ads-1246.cisco.com [171.70.58.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-06.cisco.com (Postfix) with ESMTPS id 32C531800049D
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 09:51:27 +0000 (GMT)
Received: by sjc-ads-1246.cisco.com (Postfix, from userid 1889728)
	id D5B14CC12A6; Fri,  4 Dec 2026 01:51:25 -0800 (PST)
From: Yogita Urade <yurade@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose][PATCH 1/2] avahi: set status for CVE-2026-58406
Date: Fri,  4 Dec 2026 01:51:24 -0800
Message-Id: <20261204095125.3240890-1-yurade@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-1246.cisco.com [171.70.58.188];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.58.188, sjc-ads-1246.cisco.com
X-Outbound-Node: aer-l-core-06.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 09:51:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251946
Content-Type: text/plain; charset="utf-8"

According to the upstream advisory [1], the crash requires
NetBSD-specific ctype guard-page behavior and does not affect
the Linux glibc or musl targets supported by OpenEmbedded.

Therefore, mark CVE-2026-58406 as not applicable.

[1] https://github.com/avahi/avahi/security/advisories/GHSA-8pmv-23p5-92mw

Signed-off-by: Yogita Urade <yurade@cisco.com>
---
 meta/recipes-connectivity/avahi/avahi_0.8.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-connectivity/avahi/avahi_0.8.bb b/meta/recipes-connectivity/avahi/avahi_0.8.bb
index 0042c3c2e3..7c4ec2b935 100644
--- a/meta/recipes-connectivity/avahi/avahi_0.8.bb
+++ b/meta/recipes-connectivity/avahi/avahi_0.8.bb
@@ -49,6 +49,7 @@ GITHUB_BASE_URI = "https://github.com/avahi/avahi/releases/"
 SRC_URI[sha256sum] = "060309d7a333d38d951bc27598c677af1796934dbd98e1024e7ad8de798fedda"
 
 CVE_STATUS[CVE-2021-26720] = "not-applicable-platform: Issue only affects Debian/SUSE"
+CVE_STATUS[CVE-2026-58406] = "not-applicable-platform: Requires NetBSD-specific ctype guard-page behavior; not applicable to OpenEmbedded Linux glibc/musl targets"
 
 DEPENDS = "expat libcap libdaemon glib-2.0 glib-2.0-native"
 
-- 
2.35.6


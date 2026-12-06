Received: from aer-iport-6.cisco.com (aer-iport-6.cisco.com [173.38.203.68])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.973.1796583665731425016
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 11:01:06 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=AvDSf5RI;
 spf=pass (domain: cisco.com, ip: 173.38.203.68, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1294; q=dns/txt;
  s=iport01; t=1796583665; x=1797793265;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=rwDChZJlsaj6xEuWaP6UqIedF2SVIjB+q5Vc1AnmXuw=;
  b=AvDSf5RII+rhrPdp7cwGKoY543MD4MSS4MsYaX9R00VTFzTeRBNicWUR
   7WyrtHqvKHasK9fJxHpaXkdvI59YmtIVHOHvx+5iDAtV9UCvibR1Het8a
   cic6ACZQDgIeapq0ld94jX7jU2bTgD5vMPiNr3y1j9eJiBQSJ7A03Jr1n
   2OOYYuDanpveYaIIBkJ3QYalRk/o5F9pMu5IIjY6Rj3qh0oBemi1h3PvR
   TROZXK/UcQVNQb5B/rTbz4yAiekRY12RiJnYsWgPPjCAAoBLavujEbCFa
   IYUr0QCWWUqykR2d3T465/0Ca5pL4C7vV7jiJkzhxpZVs6zEhM1Ay/ilf
   w==;
X-CSE-ConnectionGUID: G+j2UDwVQsKwAhgM6f+u0w==
X-CSE-MsgGUID: /D5Ef2IbSv+BD5LtKETKiw==
X-IPAS-Result: =?us-ascii?q?A0BFCAD5rxVr/9FK/pBaHgEBCxIMggULgiaBJmBDSQSEV?=
 =?us-ascii?q?bAhgX4PAQEBD0oHBAEBhD9GjiYCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBA?=
 =?us-ascii?q?QUBAQECAQcFgQ4Thk8NkBUnDwEYAS0wBQImAi1EgwIBgnQDEbo7eoEygQGDK?=
 =?us-ascii?q?QGBVNs/FYEKLoVCgyABhQZ1AYR+JxsbgXKEf4EFAQmBUgICgiuDD4JqBIIie?=
 =?us-ascii?q?hKCX4wGizxIgQIcA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7Fy9YGwYFgRyBH?=
 =?us-ascii?q?oESgQNbgSsmXQEhgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBG?=
 =?us-ascii?q?jU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELG?=
 =?us-ascii?q?gUHZhgNSBEsNxUZBD0BbgeVGoMfgQ8HJIEbe5NOkj2hEQoog3uMJZU7GjOqc?=
 =?us-ascii?q?wuYfY4LlgVPhGuBaDyBWXAVgyIJCkAZD445g2uFE8lIJzICAQEHMgEBBwIHA?=
 =?us-ascii?q?QwBAwuBaJIAAQE?=
IronPort-Data: A9a23:yFMJpq81Drki13V2Wz2ZDrUD1H+TJUtcMsCJ2f8bNWPcYEJGY0x3z
 GQfXT+Ga/7YY2b1L9F1YIW1/E5T6MTXnYVqHAZsrChEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDpKs/jrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kZfo9Cx8poP1hV1
 uMxKD8oMB7AmrqplefTpulE3qzPLeHiMZlavjRryivUSK52B5vCWK7No9Rf2V/chOgXQaqYP
 ZdFL2UzKk6YMnWjOX9PYH46tOuri332cixRgFmUvqEwpWPUyWSd1ZCzaoOJJITXHK25mG7fi
 j/r8T7YCCoEd/azlB6Z0V+Qpe7QyHaTtIU6UefQGuRRqFqLy2oeDRcbWVe2rbyyjVSzc9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHsg/IHc9NdCag+rQqK0KeRu1bfDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9EBpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:11NAn6EhXNaWnPIJpLqExMeALOsnbusQ8zAXPo5KJiC9Ffbo8/
 xG/c5rsCMc5wxxZJhNo7290cq7MBHhHOBOgbX5VI3KNGKNhILCFu9fBOXZrwEIYxeOldJ15O
 NHb7V0DsH2ABxRiMb35xT9LvMbqeP3l5xBQYzlvg5QpcYAUdAH0ztE
X-Talos-CUID: =?us-ascii?q?9a23=3APm03pGu6vQ2w0ctAxObBzqu76IsKMX+H8VvPHXa?=
 =?us-ascii?q?jKnlASLKwF1HT5ft7xp8=3D?=
X-Talos-MUID: 9a23:8UdCRQX4bbzh7jfq/HjA2RxsbuZi2LrtImxQtYkllvWnNDMlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,82,1794873600"; 
   d="scan'208";a="62146051"
Received: from aer-l-core-08.cisco.com ([144.254.74.209])
  by aer-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 06 Dec 2026 19:01:02 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-08.cisco.com (Postfix) with ESMTPS id AA03118000189;
	Sun,  6 Dec 2026 19:01:01 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 5BE99CC1611; Sun,  6 Dec 2026 11:01:00 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][blacksail][PATCH 0/1] expat: add a regression test for CVE-2026-117610
Date: Sun,  6 Dec 2026 11:00:56 -0800
Message-Id: <20261206190057.584912-1-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-08.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 19:01:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252130
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

João's Blacksail backport [1] includes the parser fix for
CVE-2026-117610 but leaves out the upstream regression test [2].
Yoann requested this test as a separate Blacksail patch [3].

Apply this test-only follow-up after João's backport [1]. It
adapts the upstream test to the XML_Char helpers in Expat 2.8.5.
It also asserts that the processing instruction callback runs
exactly once. The test is part of runtests, which the recipe
installs in the ptest package.

All six recipe patches applied without fuzz to Expat 2.8.5. The
host CMake build passed, and runtests reported 4,956 checks with
zero failures, including the revised regression.

[1] https://patchwork.yoctoproject.org/project/oe-core/patch/20261118103042.1825679-3-joaomarcos.costa%40bootlin.com/
[2] https://github.com/libexpat/libexpat/commit/cedb704d2cad9d6ef77f8f172104d3e751eccfd2
[3] https://patchwork.yoctoproject.org/comment/43683/

Darsh Kelaiya (1):
  expat: add regression test for CVE-2026-117610

 .../expat/CVE-2026-117610-regression.patch    | 100 ++++++++++++++++++
 meta/recipes-core/expat/expat_2.8.5.bb        |   1 +
 2 files changed, 101 insertions(+)
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-117610-regression.patch

-- 
2.35.6

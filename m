Received: from rcdn-iport-1.cisco.com (rcdn-iport-1.cisco.com [173.37.86.72])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10234.1798608380870494914
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:26:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=ZSozNg7u;
 spf=pass (domain: cisco.com, ip: 173.37.86.72, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=3604; q=dns/txt;
  s=iport01; t=1798608381; x=1799817981;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=QDfT7rxJEgJ4jcF5w24dQg5cwEuhfPjcSEK88gpy28c=;
  b=ZSozNg7u95XTM8oh8Qrmw/nvgelg9uzdRUFGSKBu5RJ+GhfiTnFVzyCK
   GCHhw+hziWkjFLqQEzUFLYJ8mjcwyhWRaw9l5dItVO340TvufAoRAzKUM
   zDDGq1FVfnXouA8FijRjULqutOJC6w9qznZWpYpMssO+mENth7Wd2Tdv/
   kUZ8ZnIue51fRqyxGh9ZKYLeKD73ZfVPm+pJcB6bitDMniSlOt4EutwJo
   UgiPKaOLkwKkCZRghB6MjjlVEvCtKdUYKp3L9C2rShkWQdxcGWw0dcljN
   /kC0yaSjOzyDMRqGtVrCSTgu8ZB8GEXYPf2dro76DXyYPWLKGzAgPy6Lq
   A==;
X-CSE-ConnectionGUID: fB2slACiQ82dy+Db7v1qAQ==
X-CSE-MsgGUID: 1JZbSP+bRPGlUHN7M7e9Ew==
X-IPAS-Result: =?us-ascii?q?A0BFAgCilDRr/5D/Ja1aglmCV3VhQkkDlCmCIQOeKYF+C?=
 =?us-ascii?q?wEBAQ83DQQBAYQ/RgKOKgImNAkOAQIGBQEBAQEBCgEBBQEBAQIBBwWBDhOGT?=
 =?us-ascii?q?w2QEgECAQMyARgBPRwDAQIvKyMIEAmDAgGCdAIBEbhcGzeCLIEBgykBPwJDU?=
 =?us-ascii?q?Ns0AQsUAYE4hUKIKl0YAYJNgjMnGxuBcoEVg2qBBYFcAgOBRYZeBIIiehKBV?=
 =?us-ascii?q?B6MbAKBRYpCSIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBH?=
 =?us-ascii?q?oESgQNbgSsmXiGBBoF1AoJQggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaN?=
 =?us-ascii?q?TwJJj8VDGcLGgVgCAINDHE5EDAcJC8FFyY8GweBDCccGhYOAiUGEx8LgQAYB?=
 =?us-ascii?q?QdmBxUnKEcNSBEsNxUZBD5uB5VteIIvexMBK4IsBqVvoREKKIN7jCaVPBozq?=
 =?us-ascii?q?nMLmH2OC5ZVhGuBaDyBWXAVgyIJShkPjjmDa4UTvgskNQsDLwEBBwIHDgMLg?=
 =?us-ascii?q?WiSAAEB?=
IronPort-Data: A9a23:ikgbJqM5oEN9GV/vrR30lsFynXyQoLVcMsEvi/4bfWQNrUpzgWYHy
 TQZWjiHbveIM2fze4pza4qw/B4Fu8TTz9NqS3M5pCpnJ55oRWUpJjg4wmPYZX76whjrFRo/h
 ykmQoCeap1yFjmM/ErF3oHJ9RFUzbuPSqf3FNnKMyVwQR4MYCo6gHqPocZh6mJTqYb/WVLlV
 e/a+ZWFZgb/gW8saQr41orawP9RlKWq0N8nlgRWicBj5Df2i3QTBZQDEqC9R1OQapVUBOOzW
 9HYx7i/+G7Dlz91Yj9yuu+mGqGiaue60Tmm0hK6aYD76vRxjnBaPpIACRYpQRw/ZwNlMDxG4
 I4lWZSYEW/FN0BX8QgXe0Ew/ypWZcWq9FJbSJSymZT78qHIT5fj6/tEVloyFKYZw7YtDXAN2
 fZHNmkURynW0opawJrjIgVtrt4oIM+uOMYUvWttiGmGS/0nWpvEBa7N4Le03h9p2ZsIRqmYP
 ZdEL2MzMHwsYDUXUrsTIJslhO6yg3DlWzZZs1mS46Ew5gA/ySQsjuCzb4OFK4DiqcN9x2Sqr
 Fn+vG7DOj4eCfy5lh/a/yOBmbqa9c/8cMdIfFGizdZtmFCVy2kZBREaWFf+qv6jh2a6WslDM
 AoT4icooK04+UCnQ9W7WAe3yENopTYGUNZWVul/4waXx++MvECSB3MPSXhKb9lOWNIKeAHGH
 2Shx7vBbQGDepXMIZ5B3t94dQ+PBBU=
IronPort-HdrOrdr: A9a23:qhQu7q7tz8+vqYSQWgPXwOTXdLJyesId70hD6qkXc20wTiX2ra
 6TdZgguCMczQxhO03I+urwXZVoP0m8yXcd2+B4Vt2ftUvdyQmVxepZgrcKrQeNJ8SHzI5g/J
 YlVbRiA9vtClU/p8P77A6kV+sE+rC8gceVbSO09QYVcemsAJsQiTtENg==
X-Talos-CUID: 9a23:1eSmrm+3XgxNJmDYOwOVv0A+QNshW1bc9SeKL177JWw2VuSMYGbFrQ==
X-Talos-MUID: 9a23:L25T6QY3GWpUpeBT7h3ejgpad81S24uqNWArzrBZtpipKnkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="560671894"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 05:26:20 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 2851818000F05
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:20 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 810C5CBF230; Tue, 29 Dec 2026 21:26:19 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH v2 08/09] openssh: Fix CVE-2026-106552
Date: Tue, 29 Dec 2026 21:26:08 -0800
Message-Id: <20261230052609.3623151-9-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230052609.3623151-1-asparmar@cisco.com>
References: <20261230052609.3623151-1-asparmar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-07.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:26:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253817
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix as referenced in [2], using the
commit shown in [1].

[1] https://github.com/openssh/openssh-portable/commit/c07ea2180adebd6019a6ebdd89becb9d9f4b4897
[2] https://ubuntu.com/security/CVE-2026-106552

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 .../openssh/openssh/CVE-2026-106552.patch     | 59 +++++++++++++++++++
 .../openssh/openssh_10.5p1.bb                 |  1 +
 2 files changed, 60 insertions(+)
 create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-106552.patch

diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106552.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106552.patch
new file mode 100644
index 0000000..d0a54ba
--- /dev/null
+++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106552.patch
@@ -0,0 +1,59 @@
+From 9e11e8374641ab756401ccb84119572bfa20177a Mon Sep 17 00:00:00 2001
+From: "djm@openbsd.org" <djm@openbsd.org>
+Date: Thu, 1 Oct 2026 03:11:49 +0000
+Subject: [PATCH] upstream: sftp: be stricter in accepting paths returned by
+ the
+
+server for SSH_FXP_REALPATH or SSH2_FXP_READDIR replies, as these can be used
+in some situations to decide the destination path for recursive transfers.
+
+Report and patch from Junghoon Cho
+
+OpenBSD-Commit-ID: ad357002a1b75c87113f01086a9f0c12c36082d8
+
+CVE: CVE-2026-106552
+Upstream-Status: Backport [https://github.com/openssh/openssh-portable/commit/c07ea2180adebd6019a6ebdd89becb9d9f4b4897]
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ sftp-client.c |  3 ++-
+ sftp.c        | 12 +++++++++---
+ 2 files changed, 11 insertions(+), 4 deletions(-)
+
+diff --git a/sftp-client.c b/sftp-client.c
+index 1f03112..9b7d0a0 100644
+--- a/sftp-client.c
++++ b/sftp-client.c
+@@ -791,7 +791,8 @@ sftp_lsreaddir(struct sftp_conn *conn, const char *path, int print_flag,
+ 			 * These can be used to attack recursive ops
+ 			 * (e.g. send '../../../../etc/passwd')
+ 			 */
+-			if (strpbrk(filename, SFTP_DIRECTORY_CHARS) != NULL) {
++			if (*filename == '\0' ||
++			    strpbrk(filename, SFTP_DIRECTORY_CHARS) != NULL) {
+ 				error("Server sent suspect path \"%s\" "
+ 				    "during readdir of \"%s\"", filename, path);
+ 			} else if (dir) {
+diff --git a/sftp.c b/sftp.c
+index 31d8fa4..8cdcd44 100644
+--- a/sftp.c
++++ b/sftp.c
+@@ -675,9 +675,15 @@ process_get(struct sftp_conn *conn, const char *src, const char *dst,
+ 			goto out;
+ 		}
+ 
+-		/* Special handling for dest of '..' */
+-		if (strcmp(filename, "..") == 0)
+-			filename = "."; /* Download to dest, not dest/.. */
++		/*
++		 * Special handling for destinations of '..' and remote roots.
++		 * In particular, never select the local root as an implicit
++		 * destination for a remote root.
++		 */
++		if (strcmp(filename, "..") == 0 ||
++		    (filename[0] != '\0' &&
++		    filename[strspn(filename, "/")] == '\0'))
++			filename = ".";
+ 
+ 		if (g.gl_matchc == 1 && dst) {
+ 			if (local_is_dir(dst)) {
diff --git a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
index 3ee3ba4..9edd2cf 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.5p1.bb
@@ -34,6 +34,7 @@ SRC_URI = "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-${PV}.ta
            file://CVE-2026-106582.patch \
            file://CVE-2026-106585.patch \
            file://CVE-2026-106583.patch \
+           file://CVE-2026-106552.patch \
            "
 SRC_URI[sha256sum] = "d44d28a839ea9daf969cc69150fde59910b2b39361dad81a3bd6cbd19218db11"
 
-- 
2.35.6


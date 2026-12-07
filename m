Received: from aer-iport-1.cisco.com (aer-iport-1.cisco.com [173.38.203.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12325.1796633581206596724
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 00:53:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=SGxtC/eT;
 spf=pass (domain: cisco.com, ip: 173.38.203.51, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4450; q=dns/txt;
  s=iport01; t=1796633581; x=1797843181;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=14U7GttQohPPqrw5ZBZOhxfc4dyfiU79cimAVA0yOlk=;
  b=SGxtC/eTA/zPyPB162vykzI69wcOVhxwFanxsu9ZZVzky1PgG2J759BP
   dNdK7T5tT+euEVi3k77W4mPCRgFwp774Eje09zhHXWAHtoqyvuL33Y+dU
   rmrdw3GObC4O/GesFK1Anacf9qTZ4xAxkQAqhDhEBrFNhXf8d3Xxkf4zO
   LtzvV6E8Xe+Q1Ab0vB8X+7wIZqfE34SenYIwxdsiUVFx+SWKQo29LiFun
   0gA+PuP1zU+TVPnDFLxu1zlHyAkWvRIchJNzzrLdzppO6xA2o6ptkf7O0
   wf/voZWWnjNyMs8RaAaWxddeisuVfUiIn6Q4Iham4QWIC/bLPTx91KLvX
   g==;
X-CSE-ConnectionGUID: 17DEGJ32RWu/asR/bMp9Nw==
X-CSE-MsgGUID: zsS2Csx5R/6XQvqjyOlpNw==
X-IPAS-Result: =?us-ascii?q?A0BDAgC2cxZr/9RK/pBaglmCV3VhQkkDlCmCIYEWnReBf?=
 =?us-ascii?q?g8BAQEPRA0EAQGTKwImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGTw2QEgEtCwFyAwECWiMhgwIBgnQCARG5Dhs3gXkzgQGEftszAQsUA?=
 =?us-ascii?q?YE4hUKIJ10YAYR+JxsbgXKBFYJ0doEFgVwCiCYEgiKBDIFUGAaMcwKBSIlyS?=
 =?us-ascii?q?IEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmX?=
 =?us-ascii?q?iGBBoF2AoJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLG?=
 =?us-ascii?q?gVhCAINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQdmGA1IESw3F?=
 =?us-ascii?q?RkEPm4HlRqDHy0QUQElBnsWgRscATGSXpJJgTWfXAoog3uMJZU7GjOFW6UYC?=
 =?us-ascii?q?5h9jguWBFCEa4FoPIFZcBWDIglKGQ+OLgsLg2CEB8pUJDULAy8BAQcCBw4DC?=
 =?us-ascii?q?4FokSBgAQE?=
IronPort-Data: A9a23:gfjPlqmjsV+KqcSMA8U9EOro5gzVJ0RdPkR7XQ2eYbSJt1+Wr1Gzt
 xIcCGyDP/bcMWT9eYgnOY61p0hXuZ+HndRkQQRl+Xg9EVtH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+Zy31GONgWYubDtOs/3b8XuDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FdRH1stYIzoUz
 8MFbzkWVFeJovrn5q3uH4GAhux7RCXqFIoSoDRkiDreF/tjGMmFSKTR7tge1zA17ixMNa+CO
 4xDNGYpM0iGOUQVUrsUIMpWcOOAj2LneiddoUi9rqss6G+Vxwt0uFToGISJK4PTHJ0N9qqej
 nDdxD7SGQFHDpvB+QOb63C9oevXuzyuDer+E5X9rJaGmma7wXQeDhATX1a3rfS1z0W5Qd93L
 00P5jFoqrA/8kGuRNTxUxC05nmesXYht8F4GuAgrQXIwa3O7kPAXy4PTyVKb5ots8peqSEW6
 2JlVujBXVRH2IB5g1rEnltIhVte4RQoEFI=
IronPort-HdrOrdr: A9a23:Cc9CUqi4KOTOF5+oJWvCMyclxHBQXuoji2hC6mlwRA09TyX+rb
 HNoB1173HJYVoqNU3I+urwW5VoP0m8yXcd2+B4Vt2ftWLd11dAQrsP0WKb+V3dMhy70PJB3q
 F9dKU7ItjxAV9myfve2mCDYrMdKB3tytHOuQ8YpE0dKT1XVw==
X-Talos-CUID: =?us-ascii?q?9a23=3AOZ3ThWovOrwPJuiQVVSfzOLmUZl6XlDy7iyKGXC?=
 =?us-ascii?q?lTm9ycvqfbEfB3rwxxg=3D=3D?=
X-Talos-MUID: 9a23:gAzPGgb/EdZvx+BTpSTX3hp5JJpSpPqeMV4Uk4Qhv9GiKnkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="64971100"
Received: from aer-l-core-11.cisco.com ([144.254.74.212])
  by aer-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 08:52:55 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-11.cisco.com (Postfix) with ESMTPS id 47F9718000418
	for <openembedded-core@lists.openembedded.org>; Mon,  7 Dec 2026 08:52:55 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id EE464CC1634; Mon,  7 Dec 2026 00:52:53 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH] cups: Fix CVE-2026-107885
Date: Mon,  7 Dec 2026 00:52:46 -0800
Message-Id: <20261207085246.3200053-1-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: aer-l-core-11.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 08:53:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252176
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch backports the upstream fix for CVE-2026-107885. The fixing
commit is referenced in [1], and the security advisory is in [2].

[1] https://github.com/OpenPrinting/cups/commit/6c61d23f5523055ec4374465e85d1dec9396994f
[2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-hhw5-qqmc-p6rg

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 meta/recipes-extended/cups/cups.inc           |  1 +
 .../cups/cups/CVE-2026-107885.patch           | 91 +++++++++++++++++++
 2 files changed, 92 insertions(+)
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-107885.patch

diff --git a/meta/recipes-extended/cups/cups.inc b/meta/recipes-extended/cups/cups.inc
index f82fc0a..2e876c4 100644
--- a/meta/recipes-extended/cups/cups.inc
+++ b/meta/recipes-extended/cups/cups.inc
@@ -15,6 +15,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/cups-${PV}-source.tar.gz \
            file://0004-cups-fix-multilib-install-file-conflicts.patch \
            file://volatiles.99_cups \
            file://cups-volatiles.conf \
+           file://CVE-2026-107885.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/OpenPrinting/cups/releases"
diff --git a/meta/recipes-extended/cups/cups/CVE-2026-107885.patch b/meta/recipes-extended/cups/cups/CVE-2026-107885.patch
new file mode 100644
index 0000000..d1a6cb6
--- /dev/null
+++ b/meta/recipes-extended/cups/cups/CVE-2026-107885.patch
@@ -0,0 +1,91 @@
+From 3908a9b1c33a77b63fe104fa3cba4878fb8aabb4 Mon Sep 17 00:00:00 2001
+From: Michael R Sweet <msweet@msweet.org>
+Date: Tue, 6 Oct 2026 10:07:21 -0400
+Subject: [PATCH] Don't allow clients to hold a job open longer than the
+ multiple-operation-time-out value (GHSA-hhw5-qqmc-p6rg)
+
+CVE: CVE-2026-107885
+Upstream-Status: Backport [https://github.com/OpenPrinting/cups/commit/6c61d23f5523055ec4374465e85d1dec9396994f]
+
+Backport Changes:
+- Omit the upstream v2.4.21 CHANGES.md release note because the target
+  source lacks that release section.
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ scheduler/ipp.c |  2 +-
+ scheduler/job.c | 22 +++++++++++++---------
+ scheduler/job.h |  2 +-
+ 3 files changed, 15 insertions(+), 11 deletions(-)
+
+diff --git a/scheduler/ipp.c b/scheduler/ipp.c
+index af8cf12..e50dade 100644
+--- a/scheduler/ipp.c
++++ b/scheduler/ipp.c
+@@ -5277,7 +5277,7 @@ create_job(cupsd_client_t  *con,	/* I - Client connection */
+   if ((job = add_job(con, printer, NULL)) == NULL)
+     return;
+ 
+-  job->pending_timeout = 1;
++  job->pending_timeout = time(NULL) + MultipleOperationTimeout;
+ 
+  /*
+   * Save and log the job...
+diff --git a/scheduler/job.c b/scheduler/job.c
+index 1104d39..5b4f8a4 100644
+--- a/scheduler/job.c
++++ b/scheduler/job.c
+@@ -287,17 +287,19 @@ cupsdCheckJobs(void)
+ 	* the job so we can start printing...
+ 	*/
+ 
+-        cupsd_client_t	*con;		/* Current client connection */
++        if (curtime < job->pending_timeout)
++        {
++	  cupsd_client_t	*con;		/* Current client connection */
+ 
+-	for (con = (cupsd_client_t *)cupsArrayFirst(Clients);
+-	     con;
+-	     con = (cupsd_client_t *)cupsArrayNext(Clients))
+-	  if (con->request &&
+-	      con->request->request.op.operation_id == IPP_SEND_DOCUMENT)
+-	    break;
++	  for (con = (cupsd_client_t *)cupsArrayFirst(Clients); con; con = (cupsd_client_t *)cupsArrayNext(Clients))
++	  {
++	    if (con->request && con->request->request.op.operation_id == IPP_SEND_DOCUMENT)
++	      break;
++	  }
+ 
+-        if (con)
+-	  continue;
++	  if (con)
++	    continue;
++	}
+ 
+         if (cupsdTimeoutJob(job))
+ 	  continue;
+@@ -306,7 +308,9 @@ cupsdCheckJobs(void)
+ 	cupsdLogJob(job, CUPSD_LOG_ERROR, "Job submission timed out.");
+       }
+       else
++      {
+ 	cupsdSetJobState(job, IPP_JOB_PENDING, CUPSD_JOB_DEFAULT, "Job hold expired.");
++      }
+     }
+ 
+    /*
+diff --git a/scheduler/job.h b/scheduler/job.h
+index b482086..47ea2d6 100644
+--- a/scheduler/job.h
++++ b/scheduler/job.h
+@@ -30,7 +30,7 @@ struct cupsd_job_s			/**** Job request ****/
+ 			priority,	/* Job priority */
+ 			dirty;		/* Do we need to write the "c" file? */
+   ipp_jstate_t		state_value;	/* Cached job-state */
+-  int			pending_timeout;/* Non-zero if the job was created and
++  time_t		pending_timeout;/* Non-zero if the job was created and
+ 					 * waiting on files */
+   char			*username;	/* Printing user */
+   char			*dest;		/* Destination printer or class */
+-- 
+2.35.6

base-commit: 28fa337f9075c8f991441e713cbf5a56d66737af
-- 
2.35.6


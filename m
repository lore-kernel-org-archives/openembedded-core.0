Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12961.1798133277903966684
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 09:27:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=KI2Lbk6m;
 spf=pass (domain: mvista.com, ip: 209.85.210.177, mailfrom: sdoshi@mvista.com)
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1552770b3a.0
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 09:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1798133277; x=1798738077; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QspFJKijK3lgdUiozEzG7HTCX7HPind6KoP1c+pdjhI=;
        b=KI2Lbk6mdh0hjG2e5t7HnEPeDvYSCqT+3Ev99SPC1m18hdUotuYBHZXW04U2YhfqAj
         j6ZpJchyh81Wnuu8zR8DfsY5wJYJcv66ys3ozClpkBtbRknyiv+dQrv8wXH4NPuS8mZE
         +Wu2mWyHNr+ATi+8tuf/zRimXxzMBJK/sWa/s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133277; x=1798738077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QspFJKijK3lgdUiozEzG7HTCX7HPind6KoP1c+pdjhI=;
        b=QAAakcc5YkkEK33GkhbyIeEnfdUQMmF4V5/mp2ffyP3CoShiWuhpW2rfTuqzCFBFU0
         U6BmodBUKTN4A8RFjjgiWtMUmENnPRPnF1E2jXIeZO7co2ngCCyM1TPZe0ipkFgRCwH5
         l1NNIQ6l8le9youcOagjcZLEfQ2q9u9djKttsPbyyQSCI2XMahsUPZPa8LofHfq5uWvS
         H3xodl22Bh/mRids8R7cmj1f8mz9wRqlvcNHdeDtZgx7Ddh1aVDD4yREG+FZ+kh219Yt
         cgflN0YBXEtRivCji3++6ID3ZCYSrKZQO0Z5LMeDRbhL5lseZIlEWQx33KC7n5v0ydRm
         +Isw==
X-Gm-Message-State: AB4q+uEAGvGPvZb9x6eYNKTm5mO07i3XVbyw+Nxmk3qA5p92Ty5R+3D1
	ZM/+vOnTyU02gSr4z6rQ0xWKEHoZkbfhx7m7Hn+dP9nDKBFW1P2N7zUnMr/yc3QUWPn/rGT1VsH
	b9FeVqqE=
X-Gm-Gg: AZFdTZd56g9Xw/DFW1ADEf/k1vi3sS96zHk9Y9OXBZVIN+utIztntXqYGRcgZwBDAmN
	dg43vh6xBpf19afNHSjrSNQHeCC//1J1js4Q+b7/wBLYlYUMZQuCeu25CtDNC9knTcyw3P6RG4Y
	cGdxn5FjWzvS8wjeINWnJlZ0e6KUrv40zoHf5NENjuvuN3OBOkiWkLPigl64wU5br+eFd3ddi7d
	MKEE0acFM6U8GMHHpZ14JsJlKeDw1pTf7VVnNg+lcV2i6KFzQw6c8naBxxvYiPTuBMOShRA2rWs
	TicYS8cKgnlB8+Ga4NMFjEnnUo43crqnhSTiYAvJrd8OvZ/jh9T8SWcU8MWbGY5Cos87IGqUoO8
	1V/W67AmHNpsIDgyvHCafwxcjjxOwyO3rEmzwYH7W8JJyDudZZnp7Rw2anLyMaQf2BE7Lpkvn5+
	JkDQwQkBLNcqlsHeZFvK82VVnmEpCjVGdapweFrzj8qAj4HKxI24mMBwx0wps4Tp8M8Zo0V/2mu
	ZQ61zXDAsclZAHaDGkNX/4aSFmiLq9gNoR7WAw+BZr5JSmkFO8FJl/Lxgl9OfQJH4WBXtBiVjFL
	PmONBrjBQBcELTvEqHsLtP4Mu7CHVEISb7exO+A8NR++R4AggbvQBodBeWM=
X-Received: by 2002:a05:6a00:1254:b0:8b5:fbd0:cb49 with SMTP id d2e1a72fcca58-8f26fc1fa0emr7277468b3a.21.1798133276888;
        Thu, 24 Dec 2026 09:27:56 -0800 (PST)
Return-Path: <sdoshi@mvista.com>
Received: from localhost.localdomain ([103.178.154.75])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b2d0sm12900875b3a.15.2026.12.24.09.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:27:56 -0800 (PST)
From: Siddharth <sdoshi@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Siddharth Doshi <sdoshi@mvista.com>
Subject: [OE-core][scarthgap][PATCHv2] bind: upgrade 9.18.49 -> 9.18.50+git
Date: Thu, 24 Dec 2026 22:57:49 +0530
Message-Id: <20261224172749.558019-1-sdoshi@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 17:28:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253657
Content-Type: text/plain; charset="utf-8"

From: Siddharth Doshi <sdoshi@mvista.com>

Bump bind9 to 9.18.50+git, latest commit as on Dec-18-26 to include all CVE-fixes.

CVE's fixed:
CVE-2026-10723
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-10723
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/348fd47f7636f610a39ba98427fcacab8e62389b

CVE-2026-10822
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-10822
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/c5d2fc706ca3635d9928c1cc68db73bffb35d772

CVE-2026-11331
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-11331
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/4fd0755bdd08471f74e6e4c76cd2326f356e0a61

CVE-2026-11622
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-11622
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/14d23a4955c62efe974266a8e96a8c5d7caad040

CVE-2026-11721
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-11721
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/58812f64bf14b3930f5bb90a2d0e1f59bc8260b4

CVE-2026-12617
	- ref:
	 [1] Fixed as per -> https://github.com/isc-projects/bind9/commit/5a0cef5bdb077df73fa59504efb8ca4c8b0a84c5

CVE-2026-13204
	- ref:
	 [1] Fixed as per -> https://github.com/isc-projects/bind9/commit/b9ff2c9a36bb678fd1393d4f932b35a6882cd2a8

CVE-2026-13321
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-13321
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/36f3d50f9c8ebc8d25ee033e707ca502e20b083f

CVE-2026-19033
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-19033
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/5330f5ffbd864ff283c68116fdde59e2ae97bdaf

CVE-2026-19630
	- ref:
	 [1] Fixed as per -> https://github.com/isc-projects/bind9/commit/a1a3e57ed785cc9268b9269bc51b5b553028032f

CVE-2026-19662
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-19662
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/794b0dff3cda4d0f4bcb05d07a134def3f75ab90

CVE-2026-19666
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-19666
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/78175f9749fecdac4eb0d4b08dd064968b4c55f8

CVE-2026-19667
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-19667
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/c4203fb70e3985452afddeadb7075aa91ae05d7d

CVE-2026-19941
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-19941
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/d9ae565b8aa553ccf025cb8fef842b2f5ad2f2e2

CVE-2026-75029
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-75029
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/e3eeb6d9846b27758e076955b8310856b8d5d515

CVE-2026-78301
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-78301
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/a638cd47dc2b66e98cd912eb6fe090c6a72b14f6

CVE-2026-80274
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-80274
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/2c72008b25c916d75dd4df34550954feb75a1ccd

CVE-2026-81563
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-81563
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/2c06dd156f2338bb873d7ae775a7e2fca37d0bc9

CVE-2026-81736
	- ref:
	 [1] Mentioned under "upstream" in https://ubuntu.com/security/CVE-2026-81736
	 [2] Also mentioned in -> https://github.com/isc-projects/bind9/commit/17177ec18a4a62b7c67a6d76b3e8efb94886caa6

CVE-2026-94300
	- ref:
	 [1] Fixed as per -> https://github.com/isc-projects/bind9/commit/8f32d7b27caf2c0f7ba2b4ae656e124f975025e6

CVE-2026-96888
	- ref:
	 [1] Fixed as per -> https://github.com/isc-projects/bind9/commit/5b4a28852868a0c1f24bc7e934a314df55478da7

CVE-2026-97313
	- ref:
	 [1] Fixed as per -> https://github.com/isc-projects/bind9/commit/7be9e88b8ea5d405ae531fa59a48a24f83331875

Other Changes between 9.18.49 -> 9.18.50+
==========================================
https://github.com/isc-projects/bind9/compare/v9.18.49...bind-9.18

Signed-off-by: Siddharth Doshi <sdoshi@mvista.com>
---
 .../bind/bind/CVE-2026-19667-1.patch          | 139 -------
 .../bind/bind/CVE-2026-19667-2.patch          | 355 ------------------
 .../bind/{bind_9.18.49.bb => bind_9.18.bb}    |  50 ++-
 3 files changed, 42 insertions(+), 502 deletions(-)
 delete mode 100644 meta/recipes-connectivity/bind/bind/CVE-2026-19667-1.patch
 delete mode 100644 meta/recipes-connectivity/bind/bind/CVE-2026-19667-2.patch
 rename meta/recipes-connectivity/bind/{bind_9.18.49.bb => bind_9.18.bb} (62%)

diff --git a/meta/recipes-connectivity/bind/bind/CVE-2026-19667-1.patch b/meta/recipes-connectivity/bind/bind/CVE-2026-19667-1.patch
deleted file mode 100644
index 5c52e42034..0000000000
--- a/meta/recipes-connectivity/bind/bind/CVE-2026-19667-1.patch
+++ /dev/null
@@ -1,139 +0,0 @@
-From e5c7129b2d312d14759aa8b4a146f78a6a60020e Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Ond=C5=99ej=20Sur=C3=BD?= <ondrej@isc.org>
-Date: Thu, 6 Aug 2026 17:15:26 +0200
-Subject: [PATCH 1/2] Reject negative cache records that do not fit in a
- dns_rdata_t
-
-dns_ncache_add() assembles each negative cache record in a 64 KiB stack
-buffer and then stores its size in dns_rdata_t.length, which is 16 bits
-wide.  A record that fills the buffer exactly is recorded as being zero
-bytes long, which is small enough to satisfy the size checks in
-dns_rdataslab_fromrdataset() that would otherwise have rejected it.  The
-truncated record is committed to the cache, and every reader of it then
-fails an assertion.
-
-A response whose authority section repeats one SOA record, with MNAME
-and RNAME compressed against a long QNAME, expands to exactly that size,
-so check the length where the record is produced rather than relying on
-the slab code to notice.  Every other way of building a dns_rdata_t
-already refuses anything longer than DNS_RDATA_MAXLENGTH.
-
-While here, refuse a singleton RRset with more than one record and a
-second SOA RRset as DNS_R_TOOMANYRECORDS, which is now also what more
-than DNS_NCACHE_RDATA records reports instead of ISC_R_NOSPACE.  The
-message parser and the resolver already reject duplicate singletons
-and a second SOA on their own, but dns_ncache_add() should not depend
-on its callers for that.
-
-Co-authored-by: Mark Andrews <marka@isc.org>
-(cherry picked from commit 8b20ed0a647cd1e9efc3bf442fc5d898f6a4de57)
-
-CVE: CVE-2026-19667
-Upstream-Status: Backport [https://github.com/isc-projects/bind9/commit/c4203fb70e3985452afddeadb7075aa91ae05d7d]
-
-Signed-off-by: Rohini Sangam <rsangam@mvista.com>
----
- lib/dns/ncache.c | 48 +++++++++++++++++++++++++++++++++++++++++++++---
- 1 file changed, 45 insertions(+), 3 deletions(-)
-
-diff --git a/lib/dns/ncache.c b/lib/dns/ncache.c
-index c99c266..bab42bf 100644
---- a/lib/dns/ncache.c
-+++ b/lib/dns/ncache.c
-@@ -63,14 +63,30 @@ copy_rdataset(dns_rdataset_t *rdataset, isc_buffer_t *buffer) {
- 		return ISC_R_NOSPACE;
- 	}
- 	count = dns_rdataset_count(rdataset);
-+
-+	/*
-+	 * Reject duplicate singleton records.
-+	 */
-+	if (dns_rdatatype_issingleton(rdataset->type) && count != 1) {
-+		return DNS_R_TOOMANYRECORDS;
-+	}
-+
- 	INSIST(count <= 65535);
- 	isc_buffer_putuint16(buffer, (uint16_t)count);
- 
-+	if (ar.length < 2 + count * 2) {
-+		/*
-+		 * The count took 2 bytes and each rdata needs at least 2
-+		 * more for its length.  Bail early if that cannot fit.
-+		 */
-+		return ISC_R_NOSPACE;
-+	}
-+
- 	result = dns_rdataset_first(rdataset);
- 	while (result == ISC_R_SUCCESS) {
- 		dns_rdataset_current(rdataset, &rdata);
- 		dns_rdata_toregion(&rdata, &r);
--		INSIST(r.length <= 65535);
-+		INSIST(r.length <= DNS_RDATA_MAXLENGTH);
- 		isc_buffer_availableregion(buffer, &ar);
- 		if (ar.length < 2) {
- 			return ISC_R_NOSPACE;
-@@ -79,6 +95,7 @@ copy_rdataset(dns_rdataset_t *rdataset, isc_buffer_t *buffer) {
- 		 * Copy the rdata length to the buffer.
- 		 */
- 		isc_buffer_putuint16(buffer, (uint16_t)r.length);
-+
- 		/*
- 		 * Copy the rdata to the buffer.
- 		 */
-@@ -129,8 +146,9 @@ addoptout(dns_message_t *message, dns_db_t *cache, dns_dbnode_t *node,
- 	dns_rdata_t rdata[DNS_NCACHE_RDATA];
- 	dns_rdataset_t ncrdataset;
- 	dns_rdatalist_t ncrdatalist;
--	unsigned char data[65536];
-+	unsigned char data[UINT16_MAX];
- 	unsigned int next = 0;
-+	bool seen_soa = false;
- 
- 	/*
- 	 * Convert the authority data from 'message' into a negative cache
-@@ -177,6 +195,20 @@ addoptout(dns_message_t *message, dns_db_t *cache, dns_dbnode_t *node,
- 					continue;
- 				}
- 				type = rdataset->type;
-+
-+				/*
-+				 * A negative response carries one SOA
-+				 * RRset.  The resolver rejects a second
-+				 * one before it gets here; don't rely on
-+				 * that.
-+				 */
-+				if (type == dns_rdatatype_soa) {
-+					if (seen_soa) {
-+						return DNS_R_TOOMANYRECORDS;
-+					}
-+					seen_soa = true;
-+				}
-+
- 				if (type == dns_rdatatype_rrsig) {
- 					type = rdataset->covers;
- 				}
-@@ -224,10 +256,20 @@ addoptout(dns_message_t *message, dns_db_t *cache, dns_dbnode_t *node,
- 					}
- 
- 					if (next >= DNS_NCACHE_RDATA) {
--						return ISC_R_NOSPACE;
-+						return DNS_R_TOOMANYRECORDS;
- 					}
- 					dns_rdata_init(&rdata[next]);
- 					isc_buffer_remainingregion(&buffer, &r);
-+					/*
-+					 * dns_rdata_t.length is 16 bits wide,
-+					 * so a longer record would be silently
-+					 * truncated here and would then pass
-+					 * the size checks in
-+					 * dns_rdataslab_fromrdataset().
-+					 */
-+					if (r.length > DNS_RDATA_MAXLENGTH) {
-+						return ISC_R_NOSPACE;
-+					}
- 					rdata[next].data = r.base;
- 					rdata[next].length = r.length;
- 					rdata[next].rdclass =
--- 
-2.44.4
-
diff --git a/meta/recipes-connectivity/bind/bind/CVE-2026-19667-2.patch b/meta/recipes-connectivity/bind/bind/CVE-2026-19667-2.patch
deleted file mode 100644
index 8427eae31f..0000000000
--- a/meta/recipes-connectivity/bind/bind/CVE-2026-19667-2.patch
+++ /dev/null
@@ -1,355 +0,0 @@
-From 993d10fe15adbac485d399f1e4144b55ed226ecf Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Ond=C5=99ej=20Sur=C3=BD?= <ondrej@isc.org>
-Date: Tue, 1 Sep 2026 10:05:05 +0200
-Subject: [PATCH 2/2] Test that an oversized negative cache record is rejected
-
-Nothing exercised dns_ncache_add() with a record too large to store, so
-the missing range check went unnoticed for as long as the length field
-was wide enough to hold one.
-
-The record has to be built below the message parser.  SOA is the only
-record type whose negative cache form is larger than its wire form, and
-the parser now collapses repeated identical SOA records into one, so a
-response can no longer be made to reach the limit.  Assemble the
-authority section by hand instead, sized to the exact 64 KiB fill that
-used to be stored as a zero-length record and to either side of
-DNS_RDATA_MAXLENGTH, and cover the singleton and record-count
-rejections while at it.
-
-Assisted-by: Claude:claude-fable-5
-(cherry picked from commit a82c98e5db5b0ca3e2a1e2f42bcd7374d0235f70)
-
-CVE: CVE-2026-19667
-Upstream-Status: Backport [https://github.com/isc-projects/bind9/commit/993d10fe15adbac485d399f1e4144b55ed226ecf]
-
-Signed-off-by: Rohini Sangam <rsangam@mvista.com>
----
- tests/dns/Makefile.am   |   1 +
- tests/dns/ncache_test.c | 303 ++++++++++++++++++++++++++++++++++++++++
- 2 files changed, 304 insertions(+)
- create mode 100644 tests/dns/ncache_test.c
-
-diff --git a/tests/dns/Makefile.am b/tests/dns/Makefile.am
-index 7062c60..512329e 100644
---- a/tests/dns/Makefile.am
-+++ b/tests/dns/Makefile.am
-@@ -27,6 +27,7 @@ check_PROGRAMS =		\
- 	dst_test		\
- 	keytable_test		\
- 	name_test		\
-+	ncache_test		\
- 	nsec3_test		\
- 	nsec3param_test		\
- 	private_test		\
-diff --git a/tests/dns/ncache_test.c b/tests/dns/ncache_test.c
-new file mode 100644
-index 0000000..19a30b2
---- /dev/null
-+++ b/tests/dns/ncache_test.c
-@@ -0,0 +1,303 @@
-+/*
-+ * Copyright (C) Internet Systems Consortium, Inc. ("ISC")
-+ *
-+ * SPDX-License-Identifier: MPL-2.0
-+ *
-+ * This Source Code Form is subject to the terms of the Mozilla Public
-+ * License, v. 2.0. If a copy of the MPL was not distributed with this
-+ * file, you can obtain one at https://mozilla.org/MPL/2.0/.
-+ *
-+ * See the COPYRIGHT file distributed with this work for additional
-+ * information regarding copyright ownership.
-+ */
-+
-+#include <inttypes.h>
-+#include <sched.h> /* IWYU pragma: keep */
-+#include <setjmp.h>
-+#include <stdarg.h>
-+#include <stdbool.h>
-+#include <stddef.h>
-+#include <stdlib.h>
-+#include <string.h>
-+
-+#define UNIT_TESTING
-+#include <cmocka.h>
-+
-+#include <isc/stdtime.h>
-+#include <isc/util.h>
-+
-+#include <dns/db.h>
-+#include <dns/message.h>
-+#include <dns/name.h>
-+#include <dns/ncache.h>
-+#include <dns/rdata.h>
-+#include <dns/rdatalist.h>
-+#include <dns/rdataset.h>
-+#include <dns/result.h>
-+
-+#include <tests/dns.h>
-+
-+/*
-+ * dns_ncache_add() turns every RRset it keeps from the authority section
-+ * into one negative cache record laid out as
-+ *
-+ *	owner name | type | trust | count | count * (rdlen | rdata)
-+ *
-+ * The rdata is copied verbatim and never parsed, so the tests below fill
-+ * it from this buffer and only care about its length.
-+ */
-+static unsigned char filler[UINT16_MAX];
-+
-+/*
-+ * dns_rdataslab_fromrdataset() stores each record behind a 2-byte length,
-+ * or an 8-byte length, offset and order header with --enable-fixed-rrset,
-+ * and refuses a record that would exceed DNS_RDATA_MAXLENGTH together
-+ * with that header.
-+ */
-+#if DNS_RDATASET_FIXED
-+#define SLAB_OVERHEAD 8
-+#else
-+#define SLAB_OVERHEAD 2
-+#endif
-+
-+static dns_name_t *
-+name_fromstring(dns_fixedname_t *fixed, const char *namestr) {
-+	dns_name_t *name = dns_fixedname_initname(fixed);
-+	isc_result_t result;
-+
-+	result = dns_name_fromstring(name, namestr, 0, NULL);
-+	assert_int_equal(result, ISC_R_SUCCESS);
-+
-+	return name;
-+}
-+
-+static dns_message_t *
-+negative_response(void) {
-+	dns_message_t *msg = NULL;
-+
-+	dns_message_create(mctx, DNS_MESSAGE_INTENTRENDER, &msg);
-+	msg->flags = DNS_MESSAGEFLAG_QR | DNS_MESSAGEFLAG_AA;
-+	msg->rcode = dns_rcode_nxdomain;
-+
-+	return msg;
-+}
-+
-+/*
-+ * Add an RRset of 'count' rdatas to the authority section of 'msg', at
-+ * 'ownerstr', marked for negative caching the way the resolver marks
-+ * them.  The rdata lengths are chosen so that the negative cache record
-+ * built from the RRset is exactly 'size' bytes long.
-+ */
-+static void
-+add_rrset(dns_message_t *msg, const char *ownerstr, dns_rdatatype_t type,
-+	  dns_rdatatype_t covers, unsigned int count, size_t size) {
-+	dns_name_t *name = NULL;
-+	dns_rdatalist_t *rdatalist = NULL;
-+	dns_rdataset_t *rdataset = NULL;
-+	size_t payload, rdlen;
-+	isc_result_t result;
-+
-+	result = dns_message_gettempname(msg, &name);
-+	assert_int_equal(result, ISC_R_SUCCESS);
-+	name_fromstring((dns_fixedname_t *)name, ownerstr);
-+	name->attributes |= DNS_NAMEATTR_NCACHE;
-+
-+	result = dns_message_gettemprdatalist(msg, &rdatalist);
-+	assert_int_equal(result, ISC_R_SUCCESS);
-+	rdatalist->rdclass = dns_rdataclass_in;
-+	rdatalist->type = type;
-+	rdatalist->covers = covers;
-+	rdatalist->ttl = 3600;
-+
-+	/*
-+	 * Split the rdata bytes evenly, giving the remainder to the first
-+	 * rdatas one byte at a time.
-+	 */
-+	assert_true(size >= name->length + 5 + count * 2);
-+	payload = size - name->length - 5 - count * 2;
-+	rdlen = payload / count;
-+
-+	for (unsigned int i = 0; i < count; i++) {
-+		dns_rdata_t *rdata = NULL;
-+
-+		result = dns_message_gettemprdata(msg, &rdata);
-+		assert_int_equal(result, ISC_R_SUCCESS);
-+		rdata->rdclass = dns_rdataclass_in;
-+		rdata->type = type;
-+		rdata->data = filler;
-+		rdata->length = rdlen + (i < payload % count ? 1 : 0);
-+		assert_true(rdata->length <= DNS_RDATA_MAXLENGTH);
-+		ISC_LIST_APPEND(rdatalist->rdata, rdata, link);
-+	}
-+
-+	result = dns_message_gettemprdataset(msg, &rdataset);
-+	assert_int_equal(result, ISC_R_SUCCESS);
-+	result = dns_rdatalist_tordataset(rdatalist, rdataset);
-+	assert_int_equal(result, ISC_R_SUCCESS);
-+	rdataset->trust = dns_trust_authauthority;
-+	rdataset->attributes |= DNS_RDATASETATTR_NCACHE;
-+	ISC_LIST_APPEND(name->list, rdataset, link);
-+
-+	dns_message_addname(msg, name, DNS_SECTION_AUTHORITY);
-+	/*
-+	 * dns_ncache_add() skips the section when its count is zero.
-+	 */
-+	msg->counts[DNS_SECTION_AUTHORITY] += count;
-+}
-+
-+/*
-+ * Cache 'msg' as an NXDOMAIN for 'qname' in a fresh cache and return the
-+ * result of dns_ncache_add(), and in 'find_result' what a lookup of
-+ * 'qname' sees afterwards: DNS_R_NCACHENXDOMAIN if the record was stored,
-+ * ISC_R_NOTFOUND if it was rejected.
-+ */
-+static isc_result_t
-+ncache_add(dns_message_t *msg, const dns_name_t *qname,
-+	   isc_result_t *find_result) {
-+	isc_stdtime_t now;
-+	dns_db_t *db = NULL;
-+	dns_dbnode_t *node = NULL;
-+	dns_fixedname_t ffound;
-+	dns_name_t *found = dns_fixedname_initname(&ffound);
-+	dns_rdataset_t rdataset = DNS_RDATASET_INIT;
-+	isc_result_t result;
-+
-+	isc_stdtime_get(&now);
-+
-+	result = dns_db_create(mctx, "rbt", dns_rootname, dns_dbtype_cache,
-+			       dns_rdataclass_in, 0, NULL, &db);
-+	assert_int_equal(result, ISC_R_SUCCESS);
-+
-+	result = dns_db_findnode(db, qname, true, &node);
-+	assert_int_equal(result, ISC_R_SUCCESS);
-+
-+	result = dns_ncache_add(msg, db, node, dns_rdatatype_any, now, 0, 3600,
-+				NULL);
-+
-+	dns_db_detachnode(db, &node);
-+
-+	*find_result = dns_db_find(db, qname, NULL, dns_rdatatype_a, 0, now,
-+				   NULL, found, &rdataset, NULL);
-+	if (dns_rdataset_isassociated(&rdataset)) {
-+		dns_rdataset_disassociate(&rdataset);
-+	}
-+
-+	dns_db_detach(&db);
-+
-+	return result;
-+}
-+
-+/*
-+ * A record that does not fit in dns_rdata_t.length must be rejected.
-+ * Its size used to be truncated to 16 bits instead, so a record of
-+ * exactly 65536 bytes was committed to the cache with a length of zero
-+ * and every subsequent reader of the cache entry failed an assertion.
-+ */
-+ISC_RUN_TEST_IMPL(ncache_add_size) {
-+	struct {
-+		size_t size;
-+		isc_result_t expected;
-+	} tests[] = {
-+		/*
-+		 * The largest record that can be stored: the slab needs
-+		 * SLAB_OVERHEAD more bytes for its record header.
-+		 */
-+		{ DNS_RDATA_MAXLENGTH - SLAB_OVERHEAD, ISC_R_SUCCESS },
-+		{ DNS_RDATA_MAXLENGTH + 1, ISC_R_NOSPACE },
-+		{ 65536, ISC_R_NOSPACE },
-+	};
-+	dns_fixedname_t fqname;
-+	dns_name_t *qname = name_fromstring(&fqname, "missing.example.");
-+
-+	for (size_t i = 0; i < ARRAY_SIZE(tests); i++) {
-+		dns_message_t *msg = negative_response();
-+		isc_result_t result, find_result;
-+
-+		/*
-+		 * Two RRSIG(NSEC) records, because a single rdata cannot be
-+		 * longer than DNS_RDATA_MAXLENGTH.
-+		 */
-+		add_rrset(msg, "example.", dns_rdatatype_rrsig,
-+			  dns_rdatatype_nsec, 2, tests[i].size);
-+
-+		result = ncache_add(msg, qname, &find_result);
-+		assert_int_equal(result, tests[i].expected);
-+		assert_int_equal(find_result, tests[i].expected == ISC_R_SUCCESS
-+						      ? DNS_R_NCACHENXDOMAIN
-+						      : ISC_R_NOTFOUND);
-+
-+		dns_message_detach(&msg);
-+	}
-+}
-+
-+/*
-+ * A negative response holds at most one SOA record.  The message parser
-+ * and the resolver enforce that on their own, so exercise the checks in
-+ * dns_ncache_add() with hand-built messages.
-+ */
-+ISC_RUN_TEST_IMPL(ncache_add_soa) {
-+	dns_fixedname_t fqname;
-+	dns_name_t *qname = name_fromstring(&fqname, "missing.example.");
-+	dns_message_t *msg = NULL;
-+	isc_result_t result, find_result;
-+
-+	/* One SOA is fine. */
-+	msg = negative_response();
-+	add_rrset(msg, "example.", dns_rdatatype_soa, dns_rdatatype_none, 1,
-+		  100);
-+	result = ncache_add(msg, qname, &find_result);
-+	assert_int_equal(result, ISC_R_SUCCESS);
-+	assert_int_equal(find_result, DNS_R_NCACHENXDOMAIN);
-+	dns_message_detach(&msg);
-+
-+	/* Two SOA records in one RRset are not. */
-+	msg = negative_response();
-+	add_rrset(msg, "example.", dns_rdatatype_soa, dns_rdatatype_none, 2,
-+		  100);
-+	result = ncache_add(msg, qname, &find_result);
-+	assert_int_equal(result, DNS_R_TOOMANYRECORDS);
-+	assert_int_equal(find_result, ISC_R_NOTFOUND);
-+	dns_message_detach(&msg);
-+
-+	/* Neither are two SOA RRsets. */
-+	msg = negative_response();
-+	add_rrset(msg, "example.", dns_rdatatype_soa, dns_rdatatype_none, 1,
-+		  100);
-+	add_rrset(msg, "sub.example.", dns_rdatatype_soa, dns_rdatatype_none, 1,
-+		  100);
-+	result = ncache_add(msg, qname, &find_result);
-+	assert_int_equal(result, DNS_R_TOOMANYRECORDS);
-+	assert_int_equal(find_result, ISC_R_NOTFOUND);
-+	dns_message_detach(&msg);
-+}
-+
-+/*
-+ * dns_ncache_add() stores at most DNS_NCACHE_RDATA (100) records.
-+ */
-+ISC_RUN_TEST_IMPL(ncache_add_count) {
-+	dns_fixedname_t fqname;
-+	dns_name_t *qname = name_fromstring(&fqname, "missing.example.");
-+	dns_message_t *msg = negative_response();
-+	isc_result_t result, find_result;
-+
-+	for (unsigned int i = 0; i < 101; i++) {
-+		char owner[64];
-+
-+		snprintf(owner, sizeof(owner), "nsec%u.example.", i);
-+		add_rrset(msg, owner, dns_rdatatype_nsec, dns_rdatatype_none, 1,
-+			  100);
-+	}
-+
-+	result = ncache_add(msg, qname, &find_result);
-+	assert_int_equal(result, DNS_R_TOOMANYRECORDS);
-+	assert_int_equal(find_result, ISC_R_NOTFOUND);
-+	dns_message_detach(&msg);
-+}
-+
-+ISC_TEST_LIST_START
-+ISC_TEST_ENTRY(ncache_add_size)
-+ISC_TEST_ENTRY(ncache_add_soa)
-+ISC_TEST_ENTRY(ncache_add_count)
-+ISC_TEST_LIST_END
-+
-+ISC_TEST_MAIN
--- 
-2.44.4
-
diff --git a/meta/recipes-connectivity/bind/bind_9.18.49.bb b/meta/recipes-connectivity/bind/bind_9.18.bb
similarity index 62%
rename from meta/recipes-connectivity/bind/bind_9.18.49.bb
rename to meta/recipes-connectivity/bind/bind_9.18.bb
index fef00e363f..6720c4c080 100644
--- a/meta/recipes-connectivity/bind/bind_9.18.49.bb
+++ b/meta/recipes-connectivity/bind/bind_9.18.bb
@@ -8,7 +8,9 @@ LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=c7a0b6d9a1b692a5da9af9d503671f43"
 
 DEPENDS = "openssl libcap zlib libuv"
 
-SRC_URI = "https://ftp.isc.org/isc/bind9/${PV}/${BPN}-${PV}.tar.xz \
+PV = "9.18.50+git"
+
+SRC_URI = "git://gitlab.isc.org/isc-projects/bind9.git;protocol=https;branch=bind-9.18 \
            file://conf.patch \
            file://named.service \
            file://bind9 \
@@ -18,16 +20,40 @@ SRC_URI = "https://ftp.isc.org/isc/bind9/${PV}/${BPN}-${PV}.tar.xz \
            file://bind-ensure-searching-for-json-headers-searches-sysr.patch \
            file://0001-named-lwresd-V-and-start-log-hide-build-options.patch \
            file://0001-avoid-start-failure-with-bind-user.patch \
-           file://CVE-2026-19667-1.patch \
-           file://CVE-2026-19667-2.patch \
            "
 
-SRC_URI[sha256sum] = "c43ce4548ebed788cd9df63658a7de105ceafba43fcd63fa352b1093e525cd24"
+SRCREV = "4b06d00d3d4c53ee05acb55c47ef8b2d8deff956"
+
+S = "${WORKDIR}/git"
 
 UPSTREAM_CHECK_URI = "https://ftp.isc.org/isc/bind9/"
 # follow the ESV versions divisible by 2
 UPSTREAM_CHECK_REGEX = "(?P<pver>9.(\d*[02468])+(\.\d+)+(-P\d+)*)/"
 
+# Issues fixed by moving to bind git snapshot of 9.18.50+
+CVE_STATUS[CVE-2026-10723] = "cpe-stable-backport: fixed by 348fd47 on bind-9.18"
+CVE_STATUS[CVE-2026-10822] = "cpe-stable-backport: fixed by c5d2fc7 on bind-9.18"
+CVE_STATUS[CVE-2026-11331] = "cpe-stable-backport: fixed by 4fd0755 on bind-9.18"
+CVE_STATUS[CVE-2026-11622] = "cpe-stable-backport: fixed by 14d23a4 on bind-9.18"
+CVE_STATUS[CVE-2026-11721] = "cpe-stable-backport: fixed by 58812f6 on bind-9.18"
+CVE_STATUS[CVE-2026-12617] = "cpe-stable-backport: fixed by 5a0cef5 on bind-9.18"
+CVE_STATUS[CVE-2026-13204] = "cpe-stable-backport: fixed by b9ff2c9 on bind-9.18"
+CVE_STATUS[CVE-2026-13321] = "cpe-stable-backport: fixed by 36f3d50 on bind-9.18"
+CVE_STATUS[CVE-2026-19033] = "cpe-stable-backport: fixed by 5330f5f on bind-9.18"
+CVE_STATUS[CVE-2026-19630] = "cpe-stable-backport: fixed by a1a3e57 on bind-9.18"
+CVE_STATUS[CVE-2026-19662] = "cpe-stable-backport: fixed by 794b0df on bind-9.18"
+CVE_STATUS[CVE-2026-19666] = "cpe-stable-backport: fixed by 78175f9 on bind-9.18"
+CVE_STATUS[CVE-2026-19667] = "cpe-stable-backport: fixed by c4203fb on bind-9.18"
+CVE_STATUS[CVE-2026-19941] = "cpe-stable-backport: fixed by d9ae565 on bind-9.18"
+CVE_STATUS[CVE-2026-75029] = "cpe-stable-backport: fixed by e3eeb6d on bind-9.18"
+CVE_STATUS[CVE-2026-78301] = "cpe-stable-backport: fixed by a638cd4 on bind-9.18"
+CVE_STATUS[CVE-2026-80274] = "cpe-stable-backport: fixed by 2c72008 on bind-9.18"
+CVE_STATUS[CVE-2026-81563] = "cpe-stable-backport: fixed by 2c06dd1 on bind-9.18"
+CVE_STATUS[CVE-2026-81736] = "cpe-stable-backport: fixed by 17177ec on bind-9.18"
+CVE_STATUS[CVE-2026-94300] = "cpe-stable-backport: fixed by 8f32d7b on bind-9.18"
+CVE_STATUS[CVE-2026-96888] = "cpe-stable-backport: fixed by 5b4a288 on bind-9.18"
+CVE_STATUS[CVE-2026-97313] = "cpe-stable-backport: fixed by 7be9e88 on bind-9.18"
+
 # Issue only affects dhcpd with recent bind versions. We don't ship dhcpd anymore
 # so the issue doesn't affect us.
 CVE_STATUS[CVE-2019-6470] = "not-applicable-config: Issue only affects dhcpd with recent bind versions and we don't ship dhcpd anymore."
@@ -107,9 +133,17 @@ FILES:${PN}-dev += "${bindir}/isc-config.h"
 FILES:${PN} += "${sbindir}/generate-rndc-key.sh"
 
 PACKAGE_BEFORE_PN += "${PN}-libs"
-# special arrangement below due to
-# https://github.com/isc-projects/bind9/commit/0e25af628cd776f98c04fc4cc59048f5448f6c88
-FILES_SOLIBSDEV = "${libdir}/*[!0-9].so ${libdir}/libbind9.so"
-FILES:${PN}-libs = "${libdir}/named/*.so* ${libdir}/*-${PV}.so"
+FILES_SOLIBSDEV = ""
+FILES:${PN}-dev:remove = "${libdir}/lib*.so"
+FILES:${PN}-dev += " \
+    ${libdir}/libbind9.so \
+    ${libdir}/libdns.so \
+    ${libdir}/libirs.so \
+    ${libdir}/libisc.so \
+    ${libdir}/libisccc.so \
+    ${libdir}/libisccfg.so \
+    ${libdir}/libns.so \
+"
+FILES:${PN}-libs = "${libdir}/named/*.so* ${libdir}/lib*-*.so"
 
 DEV_PKG_DEPENDENCY = ""
-- 
2.34.1


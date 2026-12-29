Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.858.1798506523420572949
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:08:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=C5+axMRv;
 spf=pass (domain: konsulko.com, ip: 209.85.215.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so3160086a12.1
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798506523; x=1799111323; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/qBWOkYGfK7OfKUbiZOBJYz0ojV763CTOFsv49jGgc=;
        b=C5+axMRvSqFEpLQWIbtyqVESbmGP9iDdC3pbbyhURqpLstvEBgni3SaAwEoK2zetaR
         ScQnN6gVY0+vjcH9aaroTrly4MgWXWfhjvxKX9svdha7E5as5egxJyTS7RxOSPC8wKzJ
         K/+IbYKaVMRc29kWXHyYXGXQc7/9LmT8nqMhE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506523; x=1799111323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/qBWOkYGfK7OfKUbiZOBJYz0ojV763CTOFsv49jGgc=;
        b=lymqjy6TrVW7PYLzoVTIkkdVMjbxA/t5iswzPMArUy1GMfwBuhOqClxaJdUj8lc4wl
         AMM78IyjWYDfL19F/7fh5w4KMhlIOxIxGPtd+wkTTi5q/Hixb67m4b85oDbLtYr1xGaH
         ixNMW/dYu9bNezITo6zuq3BaEdcOx91Rlxf5ISI6hQHJ/Z8y4zDckgfEz28oNh8DZtJj
         8kn9sn+3d+gVaU6XBskcidQ2/kpDf9k+/ML8gMmWVElTEY5XngMa/1toNTdrkqFjvEzX
         zOuMujbNnN6262XnwVQhhyd4yvYXtdLG4j2pdAHUCD/8PAkeiAoZI2kIESAZ+0lBHRC+
         RWAg==
X-Gm-Message-State: AB4q+uFnJbx83D5yXmbfrDzL9z9cx9N41fhocfRJ4PV+Hg7lH1JP2v4O
	9OsgsAmAAV+fG2xcceSn31coeYFXnfHFLQLozlHBUP+lKjf9zdinV2FBtRqGDquburfSeKslGAG
	YgjeW
X-Gm-Gg: AZFdTZcEUtAqeE/3qopj33SlgcRrDvax96G1JtoBjSLuLTXtFqcbVIxlS8wzMsTuuFx
	4/Wc8pH1cdC/QzGlOpscyeEoe/V+tSUhcVRP61PDF81jnFSMfyHJx+TxdLFrwUzXVqU8s7TTZTP
	qdVAzKTdYwTb7fhn+Cr/bjkfOOoJRjUPX+1p9u6BqGDUPZnv/51dWsYEDcs8ETDdRUj+9CVl6y9
	Eqp75npiSW/MXUbV8e29cC4b4tgqAEg0t2250JK/zC/K2I1EhOqqk8Rws8nTKgrOFUzaZGQZ0j9
	HcNANUdeiQn6WBupjYl7XGubIdS6rH/we6sSg1J37/2sriC0sY7VLIDnP2kHxpqBb587YFqVZqs
	zD5R3FZ0I39uDnw59dSLXYEjGj6dL4/igUV5k0qnAzJXyDUl3dEwjf7qFGP2yiwF5EQYoPqtpVM
	IVt7B6/bsbgKYJj36SB+3nSuLBE3ioEiWZ3daHZTPpsW3gB7TuwhcY44rhgOy5Epb/oQ8pJuFD7
	a/As51IkIxivm9uv/qBJSLZpF2SXg52oJA2s8a57PbMdP26Q0nKvUBK3pTJkJdJaRzLOvQsMdn2
	dP+hYYCS00KJBOwn1tOMNzEZPvNL0FOadKmx+RS/ZM71X83tkZ7u2itMm7s3UB+LT2H0bZSMbW6
	nf4dEbvtLyx1z8ecUFnF1B5rN5XZDUMLmOtanCk2J52ew0iUgKvcIbEhW
X-Received: by 2002:a05:6a20:958f:b0:3fb:1640:c501 with SMTP id adf61e73a8af0-430dd41b5ffmr19827868637.42.1798506522555;
        Mon, 28 Dec 2026 17:08:42 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:8aa:ec1c:f08:6f97])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0993963sm806644a12.3.2026.12.28.17.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:08:42 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 5/7] sqlite3: fix five FTS5 CVEs
Date: Mon, 28 Dec 2026 17:08:13 -0800
Message-ID: <20261229010820.1002351-5-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229010820.1002351-1-tim.orling@konsulko.com>
References: <20261229010820.1002351-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:08:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253771
Content-Type: text/plain; charset="utf-8"

Backport the upstream fixes for CVE-2026-152923, CVE-2026-154739,
CVE-2026-154740, CVE-2026-154741 and CVE-2026-154742, as 3.55.0 is still
the latest release. FTS5 is enabled in the default PACKAGECONFIG.

The upstream commits change ext/fts5, so the patches apply the same
changes to the sqlite3.c amalgamation. One commit fixes both
CVE-2026-154740 and CVE-2026-154742.

Tested on qemuarm64 with tests based on the upstream ones for all five
CVEs, which fail without the patches. Build tested on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../sqlite/sqlite3/CVE-2026-152923.patch      | 30 +++++++
 .../sqlite/sqlite3/CVE-2026-154739.patch      | 88 +++++++++++++++++++
 .../CVE-2026-154740_CVE-2026-154742.patch     | 55 ++++++++++++
 .../sqlite/sqlite3/CVE-2026-154741.patch      | 73 +++++++++++++++
 meta/recipes-support/sqlite/sqlite3_3.55.0.bb |  4 +
 5 files changed, 250 insertions(+)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-152923.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-154739.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-154740_CVE-2026-154742.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-154741.patch

diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-152923.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-152923.patch
new file mode 100644
index 0000000000..e14933f568
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-152923.patch
@@ -0,0 +1,30 @@
+From 3504ed01978e059f6cdc1610d91e6ce77b59cd2b Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Tue, 15 Dec 2026 16:02:52 +0000
+Subject: [PATCH] Prevent an fts5 cursor that is already at EOF from being
+ passed to an auxiliary function. Report [bugs:/info/2026-12-15T01:45:17Z |
+ 2026-12-15T01:45:17Z].
+
+FossilOrigin-Name: c4b3ee0d699a02c2e4018d2880bb57eafb68418aa2ca33a1873bebc2e02bc7f5
+
+CVE: CVE-2026-152923
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/3504ed01978e059f6cdc1610d91e6ce77b59cd2b]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the ext/fts5 changes to the sqlite3.c amalgamation, drop the tests.
+---
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -270187,7 +270187,11 @@
+   iCsrId = sqlite3_value_int64(argv[0]);
+ 
+   pCsr = fts5CursorFromCsrid(pAux->pGlobal, iCsrId);
+-  if( pCsr==0 || (pCsr->ePlan==0 || pCsr->ePlan==FTS5_PLAN_SPECIAL) ){
++  if( pCsr==0 
++   || pCsr->ePlan==0 
++   || pCsr->ePlan==FTS5_PLAN_SPECIAL 
++   || CsrFlagTest(pCsr, FTS5CSR_EOF)
++  ){
+     fts5ResultError(context, "no such cursor: %lld", iCsrId);
+   }else{
+     sqlite3_vtab *pTab = pCsr->base.pVtab;
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-154739.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-154739.patch
new file mode 100644
index 0000000000..a98431c06f
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-154739.patch
@@ -0,0 +1,88 @@
+From 2f98790dd224128726c92a5771334d50fbab5f3a Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Wed, 16 Dec 2026 18:52:40 +0000
+Subject: [PATCH] Address another heap buffer overflow in fts5. Report
+ [bugs:/info/2026-12-16T02:05:18Z | 2026-12-16T02:05:18Z].
+
+FossilOrigin-Name: bbbd431a20ffcc90d52cffd1e35eff7eeaef507b686aba88b1374b610bfd6377
+
+CVE: CVE-2026-154739
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/2f98790dd224128726c92a5771334d50fbab5f3a]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the ext/fts5 changes to the sqlite3.c amalgamation, drop the tests.
+---
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -248565,6 +248565,14 @@
+ #define FTS5_MAX_TOKEN_SIZE 32768
+ 
+ /*
++** Each time a blob is read from the %_data table, it is padded with this
++** many zero bytes. This makes it easier to decode the various record formats
++** without overreading if the records are corrupt.
++*/
++#define FTS5_DATA_ZERO_PADDING 8
++#define FTS5_DATA_PADDING 20
++
++/*
+ ** Maximum number of prefix indexes on single FTS5 table. This must be
+ ** less than 32. If it is set to anything large than that, an #error
+ ** directive in fts5_index.c will cause the build to fail.
+@@ -253171,7 +253179,14 @@
+     if( pgsz<32 || pgsz>FTS5_MAX_PAGE_SIZE ){
+       bBadkey = 1;
+     }else{
+-      pConfig->pgsz = pgsz;
++      /* In practice, a leaf page may be larger than the configured maximum
++      ** size by up to 14 bytes - a rowid varint (9 bytes) followed by a
++      ** position-list size varint (5 bytes). Because the size of the leaf is
++      ** stored in an unsigned 16-bit field, the configured size must be
++      ** small enough that this cannot overflow. FTS5_DATA_PADDING is the
++      ** number of bytes by which leaf buffers are over-allocated to allow
++      ** for the same thing.  */
++      pConfig->pgsz = MIN(pgsz, (0xFFFF - FTS5_DATA_PADDING));
+     }
+   }
+ 
+@@ -254312,7 +254327,16 @@
+         if( bMatch==0 ) break;
+       }else{
+         Fts5IndexIter *pIter = pPhrase->aTerm[0].pIter;
+-        fts5BufferSet(&rc, &pPhrase->poslist, pIter->nData, pIter->pData);
++        Fts5Buffer *pBuf = &pPhrase->poslist;
++
++        /* Add zero padding following the position list, so that decoding a
++        ** corrupt list that ends with a truncated varint does not read past
++        ** the end of the buffer.  */
++        pBuf->n = 0;
++        if( 0==fts5BufferGrow(&rc, pBuf, pIter->nData+FTS5_DATA_ZERO_PADDING) ){
++          fts5BufferSet(&rc, pBuf, pIter->nData, pIter->pData);
++          memset(&pBuf->p[pBuf->n], 0, FTS5_DATA_ZERO_PADDING);
++        }
+       }
+     }
+ 
+@@ -257597,14 +257621,6 @@
+ #endif
+ 
+ 
+-/*
+-** Each time a blob is read from the %_data table, it is padded with this
+-** many zero bytes. This makes it easier to decode the various record formats
+-** without overreading if the records are corrupt.
+-*/
+-#define FTS5_DATA_ZERO_PADDING 8
+-#define FTS5_DATA_PADDING 20
+-
+ typedef struct Fts5Data Fts5Data;
+ typedef struct Fts5DlidxIter Fts5DlidxIter;
+ typedef struct Fts5DlidxLvl Fts5DlidxLvl;
+@@ -261818,6 +261834,7 @@
+ 
+   /* Set the szLeaf header field. */
+   assert( 0==fts5GetU16(&pPage->buf.p[2]) );
++  assert_nc( pPage->buf.n<=0xFFFF );
+   fts5PutU16(&pPage->buf.p[2], (u16)pPage->buf.n);
+ 
+   if( pWriter->bFirstTermInPage ){
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-154740_CVE-2026-154742.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-154740_CVE-2026-154742.patch
new file mode 100644
index 0000000000..73dda3fadd
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-154740_CVE-2026-154742.patch
@@ -0,0 +1,55 @@
+From 2e21a28e8d6f579abceae3e995797a866e83356e Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Wed, 16 Dec 2026 18:09:43 +0000
+Subject: [PATCH] Fix a buffer overflow in fts5 when merging prefix indexes.
+ Report [bugs:/info/2026-12-16T02:03:22Z | 2026-12-16T02:03:22Z].
+
+FossilOrigin-Name: 89c3edfb3a112e136e1d5e1fc5f15d2e46bd59b6ec8d066af217734ab075bc02
+
+CVE: CVE-2026-154740
+CVE: CVE-2026-154742
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/2e21a28e8d6f579abceae3e995797a866e83356e]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the ext/fts5 changes to the sqlite3.c amalgamation, drop the tests.
+---
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -252006,8 +252006,13 @@
+       iOff = ((i64)iVal) << 32;
+       assert( iOff>=0 );
+       fts5FastGetVarint32(a, i, iVal);
+-      if( iVal<2 ){
+-        /* This is a corrupt record. So stop parsing it here. */
++      if( iVal<2 || i>n ){
++        /* This is a corrupt record. The "iVal<2" case is a malformed
++        ** position. The "i>n" case is a column marker that is the last
++        ** thing in the position list, so that the two varints above were
++        ** read from the bytes that follow it (the next entry's rowid delta
++        ** and size, or buffer padding) instead of from this position list.
++        ** Either way, stop parsing the record here. */
+         *piOff = -1;
+         return 1;
+       }
+@@ -259583,6 +259588,12 @@
+       int nTerm = 0;
+       int nList;
+       sqlite3Fts5HashScanNext(p->pHash);
++      /* Advancing the scan finalizes the size field of the position list
++      ** just stepped over (see sqlite3Fts5HashScanEntry()), so it can no
++      ** longer be appended to. Clear the bDelete flag here for the same
++      ** reason it is cleared in fts5SegIterHashInit(): to prevent a
++      ** subsequent write from appending to a finalized posting. */
++      p->bDelete = 0;
+       sqlite3Fts5HashScanEntry(p->pHash, &zTerm, &nTerm, &pList, &nList);
+       if( pList==0 ) goto next_none_eof;
+       pIter->pLeaf->p = (u8*)pList;
+@@ -259660,6 +259671,8 @@
+     assert( (pIter->flags & FTS5_SEGITER_ONETERM) || pbNewTerm );
+     if( 0==(pIter->flags & FTS5_SEGITER_ONETERM) ){
+       sqlite3Fts5HashScanNext(p->pHash);
++      /* See the comment on the same assignment in fts5SegIterNext_None(). */
++      p->bDelete = 0;
+       sqlite3Fts5HashScanEntry(p->pHash, &zTerm, &nTerm, &pList, &nList);
+     }
+     if( pList==0 ){
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-154741.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-154741.patch
new file mode 100644
index 0000000000..1060d90295
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-154741.patch
@@ -0,0 +1,73 @@
+From 028c36f0c9d947aae67fe00aa37b7464c6596d7a Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Wed, 16 Dec 2026 16:27:46 +0000
+Subject: [PATCH] Use sqlite3_result_pointer() and sqlite3_value_pointer() to
+ pass cursor pointers to fts5 auxiliary functions. Fix for report
+ [bugs:/info/2026-12-16T02:07:49Z | 2026-12-16T02:07:49Z].
+
+FossilOrigin-Name: e9fd3210bcce206cb2f60f8f1a454517b86555f2127874c35eeb4559a37f66f5
+
+CVE: CVE-2026-154741
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/028c36f0c9d947aae67fe00aa37b7464c6596d7a]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the ext/fts5 changes to the sqlite3.c amalgamation, drop the tests.
+---
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -267375,6 +267375,12 @@
+ #define SZ_FTS5SORTER(N) (offsetof(Fts5Sorter,nIdx)+((N+2)/2)*sizeof(i64))
+ 
+ /*
++** Pointer type used with sqlite3_result_pointer() and sqlite3_value_pointer()
++** to pass FTS5 cursors to auxiliary functions.
++*/
++#define FTS5_CURSOR_PTR "fts5cursor"
++
++/*
+ ** Virtual-table cursor object.
+ **
+ ** iSpecial:
+@@ -270180,21 +270186,16 @@
+ 
+   Fts5Auxiliary *pAux;
+   Fts5Cursor *pCsr;
+-  i64 iCsrId;
+ 
+   assert( argc>=1 );
+   pAux = (Fts5Auxiliary*)sqlite3_user_data(context);
+-  iCsrId = sqlite3_value_int64(argv[0]);
+ 
+-  pCsr = fts5CursorFromCsrid(pAux->pGlobal, iCsrId);
+-  if( pCsr==0 
+-   || pCsr->ePlan==0 
+-   || pCsr->ePlan==FTS5_PLAN_SPECIAL 
+-   || CsrFlagTest(pCsr, FTS5CSR_EOF)
+-  ){
+-    fts5ResultError(context, "no such cursor: %lld", iCsrId);
++  pCsr = (Fts5Cursor*)sqlite3_value_pointer(argv[0], FTS5_CURSOR_PTR);
++  if( pCsr==0 || pCsr->ePlan==0 || pCsr->ePlan==FTS5_PLAN_SPECIAL ){
++    fts5ResultError(context, "no such cursor");
+   }else{
+     sqlite3_vtab *pTab = pCsr->base.pVtab;
++    assert( CsrFlagTest(pCsr, FTS5CSR_EOF)==0 );
+     fts5ApiInvoke(pAux, pCsr, context, argc-1, &argv[1]);
+     sqlite3_free(pTab->zErrMsg);
+     pTab->zErrMsg = 0;
+@@ -270315,10 +270316,12 @@
+ 
+   if( iCol==pConfig->nCol ){
+     /* User is requesting the value of the special column with the same name
+-    ** as the table. Return the cursor integer id number. This value is only
+-    ** useful in that it may be passed as the first argument to an FTS5
+-    ** auxiliary function.  */
+-    sqlite3_result_int64(pCtx, pCsr->iCsrId);
++    ** as the table. Return a pointer to the cursor, using the pointer-passing
++    ** interface. SQL sees this value as NULL. It is only useful in that it 
++    ** may be passed as the first argument to an FTS5 auxiliary function. A
++    ** pointer is used instead of an integer id so that SQL code cannot forge
++    ** a reference to some other cursor.  */
++    sqlite3_result_pointer(pCtx, (void*)pCsr, FTS5_CURSOR_PTR, 0);
+   }else if( iCol==pConfig->nCol+1 ){
+     /* The value of the "rank" column. */
+ 
diff --git a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
index 134d876e4d..1a15f90c78 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
@@ -21,6 +21,10 @@ B = "${WORKDIR}/build"
 
 SRC_URI = "https://www.sqlite.org/2026/sqlite-autoconf-${SQLITE_PV}.tar.gz"
 SRC_URI += "file://0001-Add-option-to-disable-zlib.patch"
+SRC_URI += "file://CVE-2026-152923.patch"
+SRC_URI += "file://CVE-2026-154741.patch"
+SRC_URI += "file://CVE-2026-154740_CVE-2026-154742.patch"
+SRC_URI += "file://CVE-2026-154739.patch"
 
 SRC_URI[sha256sum] = "1d9c4569215c99f8e8e1c4a8aa405a89105de45bb1ce010a6bfba9dfa74049e8"
 
-- 
2.47.3


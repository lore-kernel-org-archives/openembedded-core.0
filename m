Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2939.1798827911855604135
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 10:25:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=a4qkySdN;
 spf=pass (domain: konsulko.com, ip: 209.85.214.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7a7d28898so60341455ad.0
        for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 10:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798827911; x=1799432711; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nmJ5fkHIb6QQWqn3pLcW8v+4AjzCF+l1IAjcRiYwC48=;
        b=a4qkySdNErMAvt2+donIplNxvVYX6t/KKgwhvHL2wXK5IGaMnQSrd8RZ4tklSQ1wVa
         97qojxfrjUubOf2gh3J9FonP0txJTXOnxhdNyTQuyiYdULn/Xd9ePa81+UNpGVnDUyoj
         Hpqe912ribnu8rhMlo/KFzn45b+dYhge9zocw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827911; x=1799432711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nmJ5fkHIb6QQWqn3pLcW8v+4AjzCF+l1IAjcRiYwC48=;
        b=PIZW3w8lqV2xvlcO7PSwI6A9F3subPzQavK2rJQbjysvvNKN/FZoLIb02Ueszs6PsY
         lh611y521o2SWjEvmNlOFwCegPGJGpJU/wFf+zCDG/Gam0LDg5sJTRnegy8ZmwwhTI8X
         c3vkQ4z42LSsjH9b7FXTrnWxnhmjHHzuGhnEXyrEM6Nqh7SJJHGcdruwwQSzh/tUUYbb
         kIM1DXGDmRYFE4QlHsrQAtlzjBfRr02OaGJy9NkwnokkqajJxSCeD7t/e3JUmHyitp7a
         WqovtrrqcHuesRBN+fdRowUKKNm5LqZK9XUe8niRT4ZM4ZH5cXW1DuX+B7MeIRVBMj1b
         k1yw==
X-Gm-Message-State: AB4q+uHnPVTY+GYwp2/FOB20ibg8rJlUvNhk/BLf8Eem+SAWixKDeY7J
	HjkDVGKeTd8ic+94xwUTHHFN+5MpGpEAakT85hX0nsO+XQ/Vc4D5g121ctFePgyy4LbCvnGKas7
	JwKUh
X-Gm-Gg: AZFdTZdgGHTbX6PO+C4b2rrekmMASCLrXAMYI9j8QsJmbmKEjGSsWPg37ZHbfDdeKhT
	/n52EOwH3Wh5+tNSi7J9ojCbHBvOavFi6SK3MnWmOG54MEmQE1n3pQVScs4dU8gTYh2o0QfYkLq
	SW8AtZmN9lzEpKsfhjRy4kNrWVfX+u9VCuiphoMsstkIDyIE35T2LaAtp3awxhaATTvwV7EkSKz
	n5J97Zc6lbQAdV8rQbKRT7muiDqsDLp1FBzotqk7DOK3Md85/wMXbMbAoG9rQqhZrWUmleniCU9
	cvibB2ueZnBETCfCmtR+dgQjMFyuGteJa3s3F5xkUc5gD3QCEnsinptVGPWXI9fomxTAc3oFB3/
	c7CXodnqHtfMrfrKYrl6YIYAcNmBJsKkT1RUXJdKSjBlLmVPD5kDXLjhi/dJ+wcYjc0+Ubfh2Pl
	ILRaSn7n3gpGPdDmtMGEk7ibgN9l41mH3bJqUhOgl+8jpvZbQx805wgbnJay3/ty+VBKVZ0fpPK
	9tAHSUn9dNclXRSr00mKjVErM3xe5TavbOgiEGbPIiTmcpWSt0tjh6ocmyL3BYjsaBBgHg0jNU2
	x5xDVFDBbAp8Q3rtD74ESbVfhu/Q/TZmvcUWC0/eC0VQr31I8CJ/J5EP3xCxEXq5tLF9AN4RONW
	6QnuEOvcCtswuxtSltbprFtmHGB604bRiBIwa0Q==
X-Received: by 2002:a17:902:e88b:b0:2f7:784a:a099 with SMTP id d9443c01a7336-2f7784aa341mr272334125ad.37.1798827910904;
        Fri, 01 Jan 2027 10:25:10 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:4193:9b40:b64c:2612])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2fa4ad5eaacsm309695ad.57.2027.01.01.10.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:25:10 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH v2 3/3] sqlite3: fix eight CVEs
Date: Fri,  1 Jan 2027 10:25:07 -0800
Message-ID: <20270101182507.1580814-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 18:25:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253914
Content-Type: text/plain; charset="utf-8"

Backport the upstream fixes for CVE-2026-161338, CVE-2026-161339,
CVE-2026-162305, CVE-2026-162306, CVE-2026-162307, CVE-2026-162312,
CVE-2026-162442 and CVE-2026-162672, as 3.55.0 is still the latest
release. They fix FTS3, FTS5, R-Tree and JSON issues, the expression
depth limit for generated columns, and defensive mode on shadow tables.
FTS4, FTS5 and R-Tree are enabled in the default PACKAGECONFIG.

The patches apply the upstream ext/ and src/ changes to the sqlite3.c
amalgamation. Two needed small adaptations to 3.55.0, which are noted in
the patches.

Tested with the upstream tests for each CVE, run as SQL in the shell
against an ASAN build of the patched amalgamation. Without the patches
seven of them crash or give the wrong result. CVE-2026-162312 needs
OOM fault injection, so only its normal path was tested.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../sqlite/sqlite3/CVE-2026-161338.patch      | 100 ++++++++++
 .../sqlite/sqlite3/CVE-2026-161339.patch      |  36 ++++
 .../sqlite/sqlite3/CVE-2026-162305.patch      |  34 ++++
 .../sqlite/sqlite3/CVE-2026-162306.patch      | 177 ++++++++++++++++++
 .../sqlite/sqlite3/CVE-2026-162307.patch      |  68 +++++++
 .../sqlite/sqlite3/CVE-2026-162312.patch      |  35 ++++
 .../sqlite/sqlite3/CVE-2026-162442.patch      |  66 +++++++
 .../sqlite/sqlite3/CVE-2026-162672.patch      |  43 +++++
 meta/recipes-support/sqlite/sqlite3_3.55.0.bb |   8 +
 9 files changed, 567 insertions(+)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-161338.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-161339.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162305.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162306.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162307.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162312.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162442.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162672.patch

diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-161338.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-161338.patch
new file mode 100644
index 0000000000..acd12ef714
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-161338.patch
@@ -0,0 +1,100 @@
+From 775866a8b0cc2640e487c8cea2eefb084a642273 Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Mon, 28 Dec 2026 17:42:19 +0000
+Subject: [PATCH] Take further steps to prevent fts5 from attempting re-entrant
+ flushes of its internal tables to disk. Report
+ [bugs:/info/2026-12-28T06:46:45Z | 2026-12-28T06:46:45Z].
+
+FossilOrigin-Name: fbc3da7601d1c34aa4ebb4f0f1e41c20a1f0976c75cedbe03075a189b8c7c1db
+
+CVE: CVE-2026-161338
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/775866a8b0cc2640e487c8cea2eefb084a642273]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the ext/fts5 changes to the sqlite3.c amalgamation, drop the tests.
+---
+diff --git sqlite3.c sqlite3.c
+index 9211cfb..909af08 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -248727,6 +248727,8 @@ struct Fts5Config {
+   int bLock;                      /* True when table is preparing statement */
+   int bInsttokenQuery;            /* Current query uses fts5_insttoken() */
+ 
++  int bInFlush;                   /* True while writing pending data to disk */
++
+   /* Values loaded from the %_config table */
+   int iVersion;                   /* fts5 file format 'version' */
+   int iCookie;                    /* Incremented when %_config is modified */
+@@ -257671,7 +257673,6 @@ struct Fts5Index {
+   /* Error state. */
+   int rc;                         /* Current error code */
+   int flushRc;
+-  int bInSync;                    /* True while inside sqlite3Fts5IndexSync() */
+ 
+   /* State used by the fts5DataXXX() functions. */
+   sqlite3_blob *pReader;          /* RO incr-blob open on %_data table */
+@@ -263411,6 +263412,8 @@ static void fts5FlushOneHash(Fts5Index *p){
+ ** Flush any data stored in the in-memory hash tables to the database.
+ */
+ static void fts5IndexFlush(Fts5Index *p){
++  if( p->pConfig->bInFlush ) return;
++
+   /* Unless it is empty, flush the hash table to disk */
+   if( p->flushRc ){
+     p->rc = p->flushRc;
+@@ -263418,7 +263421,9 @@ static void fts5IndexFlush(Fts5Index *p){
+   }
+   if( p->nPendingData || p->nContentlessDelete ){
+     assert( p->pHash );
++    p->pConfig->bInFlush = 1;
+     fts5FlushOneHash(p);
++    p->pConfig->bInFlush = 0;
+     if( p->rc==SQLITE_OK ){
+       sqlite3Fts5HashClear(p->pHash);
+       p->nPendingData = 0;
+@@ -264415,17 +264420,9 @@ static int sqlite3Fts5IndexBeginWrite(Fts5Index *p, int bDelete, i64 iRowid){
+ */
+ static int sqlite3Fts5IndexSync(Fts5Index *p){
+   assert( p->rc==SQLITE_OK );
+-  /* Flushing may run internal SQL statements (e.g. secure-delete updates of
+-  ** the %_idx table). If such a statement opens a statement journal it
+-  ** invokes the xSavepoint() method of this same table, which lands back
+-  ** here before the outer flush has cleared the hash table. Without this
+-  ** guard that recurses until the stack overflows. The outer flush is still
+-  ** running and will write everything out, so the nested call is a no-op. */
+-  if( p->bInSync ) return SQLITE_OK;
+-  p->bInSync = 1;
++  assert( p->pConfig->bInFlush==0 );
+   fts5IndexFlush(p);
+   fts5IndexCloseReader(p);
+-  p->bInSync = 0;
+   return fts5IndexReturn(p);
+ }
+ 
+@@ -272753,10 +272750,15 @@ static int sqlite3Fts5StorageRowCount(Fts5Storage *p, i64 *pnRow){
+ ** Flush any data currently held in-memory to disk.
+ */
+ static int sqlite3Fts5StorageSync(Fts5Storage *p){
++  Fts5Config *pConfig = p->pConfig;
+   int rc = SQLITE_OK;
+-  i64 iLastRowid = sqlite3_last_insert_rowid(p->pConfig->db);
++  i64 iLastRowid = sqlite3_last_insert_rowid(pConfig->db);
++
++  if( pConfig->bInFlush ) return SQLITE_OK;
+   if( p->bTotalsValid ){
++    pConfig->bInFlush = 1;
+     rc = fts5StorageSaveTotals(p);
++    pConfig->bInFlush = 0;
+     if( rc==SQLITE_OK ){
+       p->bTotalsValid = 0;
+     }
+@@ -272764,7 +272766,7 @@ static int sqlite3Fts5StorageSync(Fts5Storage *p){
+   if( rc==SQLITE_OK ){
+     rc = sqlite3Fts5IndexSync(p->pIndex);
+   }
+-  sqlite3_set_last_insert_rowid(p->pConfig->db, iLastRowid);
++  sqlite3_set_last_insert_rowid(pConfig->db, iLastRowid);
+   return rc;
+ }
+ 
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-161339.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-161339.patch
new file mode 100644
index 0000000000..357429814e
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-161339.patch
@@ -0,0 +1,36 @@
+From 106755d1166e88aeb9bb2e97647514871af46204 Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Mon, 28 Dec 2026 18:37:23 +0000
+Subject: [PATCH] Ensure that FTS5 "ORDER BY rank" queries correctly handle the
+ FTS5 table being flushed to disk while they are running. Report
+ [bugs:/info/2026-12-28T06:50:58Z | 2026-12-28T06:50:58Z].
+
+FossilOrigin-Name: a8ebd42853d66e972984ac47bc65ddcf3a70210a867234be2ae11374cdab8d6b
+
+CVE: CVE-2026-161339
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/106755d1166e88aeb9bb2e97647514871af46204]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the ext/fts5 change to the sqlite3.c amalgamation, drop the tests.
+---
+diff --git sqlite3.c sqlite3.c
+index 909af08..686b6ae 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -268160,13 +268160,13 @@ static int fts5SorterNext(Fts5Cursor *pCsr){
+ 
+ 
+ /*
+-** Set the FTS5CSR_REQUIRE_RESEEK flag on all FTS5_PLAN_MATCH cursors
+-** open on table pTab.
++** Set the FTS5CSR_REQUIRE_RESEEK flag on all FTS5_PLAN_MATCH and
++** FTS5_PLAN_SOURCE cursors open on table pTab.
+ */
+ static void fts5TripCursors(Fts5FullTable *pTab){
+   Fts5Cursor *pCsr;
+   for(pCsr=pTab->pGlobal->pCsr; pCsr; pCsr=pCsr->pNext){
+-    if( pCsr->ePlan==FTS5_PLAN_MATCH
++    if( (pCsr->ePlan==FTS5_PLAN_MATCH || pCsr->ePlan==FTS5_PLAN_SOURCE)
+      && pCsr->base.pVtab==(sqlite3_vtab*)pTab
+     ){
+       CsrFlagSet(pCsr, FTS5CSR_REQUIRE_RESEEK);
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-162305.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162305.patch
new file mode 100644
index 0000000000..9bfa7730e1
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162305.patch
@@ -0,0 +1,34 @@
+From ed87e3c0f2c4b880f4fdfdcef80a1e073b90d051 Mon Sep 17 00:00:00 2001
+From: stephan <stephan@noemail.net>
+Date: Mon, 28 Dec 2026 21:27:27 +0000
+Subject: [PATCH] rtree extension: do not read past the end of the xUpdate args
+ array if a comment in the CREATE VIRTUAL TABLE hides some of the auxiliary
+ columns. [bugs:cb9ffe6b73|Bug report 2026-12-28T20:33:44Z].
+
+FossilOrigin-Name: d85cc64f4e5de60cb8d4dda1d01dc24d89eeb32af6dd285a91f3a7bf68782e29
+
+CVE: CVE-2026-162305
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/ed87e3c0f2c4b880f4fdfdcef80a1e073b90d051]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the ext/rtree change to the sqlite3.c amalgamation, drop the test.
+---
+diff --git sqlite3.c sqlite3.c
+index 686b6ae..fcff2d7 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -227686,8 +227686,13 @@ static int rtreeUpdate(
+     if( rc==SQLITE_OK && pRtree->nAux ){
+       sqlite3_stmt *pUp = pRtree->pWriteAux;
+       int jj;
++      int nn = nData - (pRtree->nDim2+3);
++      /* As with the coordinates above, there can be fewer values than
++      ** expected if the rtree is mis-declared.  Any missing auxiliary
++      ** columns are left as NULL. */
++      if( nn>pRtree->nAux ) nn = pRtree->nAux;
+       sqlite3_bind_int64(pUp, 1, *pRowid);
+-      for(jj=0; jj<pRtree->nAux; jj++){
++      for(jj=0; jj<nn; jj++){
+         sqlite3_bind_value(pUp, jj+2, aData[pRtree->nDim2+3+jj]);
+       }
+       sqlite3_step(pUp);
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-162306.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162306.patch
new file mode 100644
index 0000000000..e386a01044
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162306.patch
@@ -0,0 +1,177 @@
+From 932afe8238c0ff7c665c6ec16d75119a6b361a18 Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Mon, 28 Dec 2026 21:17:03 +0000
+Subject: [PATCH] Use sqlite3_result_pointer()/value_pointer() to pass the fts5
+ table pointer to the fts5vocab module. Report
+ [bugs:/info/2026-12-28T19:17:12Z | 2026-12-28T19:17:12Z].
+
+FossilOrigin-Name: 3a2b8b0a09d0b44f17e5a62210d94cf1ef2f88eb1903193c98ade8cc84f1386e
+
+CVE: CVE-2026-162306
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/932afe8238c0ff7c665c6ec16d75119a6b361a18]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the ext/fts5 changes to the sqlite3.c amalgamation, drop the tests.
+---
+diff --git sqlite3.c sqlite3.c
+index fcff2d7..27c28e9 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -249141,7 +249141,11 @@ struct Fts5Table {
+ 
+ static int sqlite3Fts5LoadTokenizer(Fts5Config *pConfig);
+ 
+-static Fts5Table *sqlite3Fts5TableFromCsrid(Fts5Global*, i64);
++/*
++** Pointer type used with sqlite3_result_pointer() and sqlite3_value_pointer()
++** to pass an (Fts5Table*) to the fts5vocab module.
++*/
++#define FTS5_TABLE_PTR "fts5table"
+ 
+ static int sqlite3Fts5FlushToDisk(Fts5Table*);
+ 
+@@ -267302,7 +267306,6 @@ struct Fts5TransactionState {
+ struct Fts5Global {
+   fts5_api api;                   /* User visible part of object (see fts5.h) */
+   sqlite3 *db;                    /* Associated database connection */
+-  i64 iNextId;                    /* Used to allocate unique cursor ids */
+   Fts5Auxiliary *pAux;            /* First in list of all aux. functions */
+   Fts5TokenizerModule *pTok;      /* First in list of all tokenizer modules */
+   Fts5TokenizerModule *pDfltTok;  /* Default tokenizer module */
+@@ -267417,7 +267420,9 @@ struct Fts5Sorter {
+ **
+ ** iSpecial:
+ **   If this is a 'special' query (refer to function fts5SpecialMatch()),
+-**   then this variable contains the result of the query.
++**   then this variable contains the result of the query. Except, if the
++**   query is '*id', then this is set to -1 and the result is a pointer to 
++**   the Fts5Table object, passed using sqlite3_result_pointer().
+ **
+ ** iFirstRowid, iLastRowid:
+ **   These variables are only used for FTS5_PLAN_MATCH cursors. Assuming the
+@@ -267435,7 +267440,6 @@ struct Fts5Cursor {
+   sqlite3_vtab_cursor base;       /* Base class used by SQLite core */
+   Fts5Cursor *pNext;              /* Next cursor in Fts5Cursor.pCsr list */
+   int *aColumnSize;               /* Values for xColumnSize() */
+-  i64 iCsrId;                     /* Cursor id */
+ 
+   /* Zero from this point onwards on cursor reset */
+   int ePlan;                      /* FTS5_PLAN_XXX value */
+@@ -268035,7 +268039,6 @@ static int fts5OpenMethod(sqlite3_vtab *pVTab, sqlite3_vtab_cursor **ppCsr){
+       pCsr->aColumnSize = (int*)&pCsr[1];
+       pCsr->pNext = pGlobal->pCsr;
+       pGlobal->pCsr = pCsr;
+-      pCsr->iCsrId = ++pGlobal->iNextId;
+     }else{
+       rc = SQLITE_NOMEM;
+     }
+@@ -268408,7 +268411,7 @@ static int fts5SpecialMatch(
+     pCsr->iSpecial = sqlite3Fts5IndexReads(pTab->p.pIndex);
+   }
+   else if( n==2 && 0==sqlite3_strnicmp("id", z, n) ){
+-    pCsr->iSpecial = pCsr->iCsrId;
++    pCsr->iSpecial = -1;
+   }
+   else{
+     /* An unrecognized directive. Return an error message. */
+@@ -270187,14 +270190,6 @@ static void fts5ApiInvoke(
+   pCsr->pAux = 0;
+ }
+ 
+-static Fts5Cursor *fts5CursorFromCsrid(Fts5Global *pGlobal, i64 iCsrId){
+-  Fts5Cursor *pCsr;
+-  for(pCsr=pGlobal->pCsr; pCsr; pCsr=pCsr->pNext){
+-    if( pCsr->iCsrId==iCsrId ) break;
+-  }
+-  return pCsr;
+-}
+-
+ /*
+ ** Parameter zFmt is a printf() style formatting string. This function
+ ** formats it using the trailing arguments and returns the result as
+@@ -270252,22 +270247,6 @@ static void fts5ApiCallback(
+ }
+ 
+ 
+-/*
+-** Given cursor id iId, return a pointer to the corresponding Fts5Table
+-** object. Or NULL If the cursor id does not exist.
+-*/
+-static Fts5Table *sqlite3Fts5TableFromCsrid(
+-  Fts5Global *pGlobal,            /* FTS5 global context for db handle */
+-  i64 iCsrId                      /* Id of cursor to find */
+-){
+-  Fts5Cursor *pCsr;
+-  pCsr = fts5CursorFromCsrid(pGlobal, iCsrId);
+-  if( pCsr ){
+-    return (Fts5Table*)pCsr->base.pVtab;
+-  }
+-  return 0;
+-}
+-
+ /*
+ ** Return a "position-list blob" corresponding to the current position of
+ ** cursor pCsr via sqlite3_result_blob(). A position-list blob contains
+@@ -270359,7 +270338,13 @@ static int fts5ColumnMethod(
+ 
+   if( pCsr->ePlan==FTS5_PLAN_SPECIAL ){
+     if( iCol==pConfig->nCol ){
+-      sqlite3_result_int64(pCtx, pCsr->iSpecial);
++      if( pCsr->iSpecial==-1 ){
++        /* Used by fts5vocab to find the Fts5Table object. A pointer is used
++        ** so that the value cannot be forged by some other type of table.  */
++        sqlite3_result_pointer(pCtx, (void*)&pTab->p, FTS5_TABLE_PTR, 0);
++      }else{
++        sqlite3_result_int64(pCtx, pCsr->iSpecial);
++      }
+     }
+   }else
+ 
+@@ -275477,7 +275462,6 @@ struct Fts5VocabTable {
+   char *zFts5Tbl;                 /* Name of fts5 table */
+   char *zFts5Db;                  /* Db containing fts5 table */
+   sqlite3 *db;                    /* Database handle */
+-  Fts5Global *pGlobal;            /* FTS5 global object for this database */
+   int eType;                      /* FTS5_VOCAB_COL, ROW or INSTANCE */
+   unsigned bBusy;                 /* True if busy */
+   int bUtf8;                      /* True if the database encoding is UTF-8 */
+@@ -275623,7 +275607,7 @@ static int fts5VocabDestroyMethod(sqlite3_vtab *pVtab){
+ */
+ static int fts5VocabInitVtab(
+   sqlite3 *db,                    /* The SQLite database connection */
+-  void *pAux,                     /* Pointer to Fts5Global object */
++  void *pAux,                     /* Pointer to Fts5Global object (unused) */
+   int argc,                       /* Number of elements in argv array */
+   const char * const *argv,       /* xCreate/xConnect argument array */
+   sqlite3_vtab **ppVTab,          /* Write the resulting vtab structure here */
+@@ -275639,6 +275623,7 @@ static int fts5VocabInitVtab(
+   int rc = SQLITE_OK;             /* Return code */
+   int bDb;
+ 
++  UNUSED_PARAM(pAux);
+   bDb = (argc==6 && strlen(argv[1])==4 && memcmp("temp", argv[1], 4)==0);
+ 
+   if( argc!=5 && bDb==0 ){
+@@ -275662,7 +275647,6 @@ static int fts5VocabInitVtab(
+     nByte = sizeof(Fts5VocabTable) + nDb + nTab;
+     pRet = sqlite3Fts5MallocZero(&rc, nByte);
+     if( pRet ){
+-      pRet->pGlobal = (Fts5Global*)pAux;
+       pRet->eType = eType;
+       pRet->db = db;
+       pRet->bUtf8 = fts5VocabIsUtf8(db);
+@@ -275823,8 +275807,12 @@ static int fts5VocabOpenMethod(
+ 
+   pTab->bBusy = 1;
+   if( pStmt && sqlite3_step(pStmt)==SQLITE_ROW ){
+-    i64 iId = sqlite3_column_int64(pStmt, 0);
+-    pFts5 = sqlite3Fts5TableFromCsrid(pTab->pGlobal, iId);
++    /* If zFts5Tbl is not really an fts5 table, then the value returned by the
++    ** query is not an FTS5_TABLE_PTR pointer and pFts5 is set to NULL. If it 
++    ** is, then pStmt holds a reference to the fts5 table.  */
++    pFts5 = (Fts5Table*)sqlite3_value_pointer(
++        sqlite3_column_value(pStmt, 0), FTS5_TABLE_PTR
++    );
+   }
+   pTab->bBusy = 0;
+ 
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-162307.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162307.patch
new file mode 100644
index 0000000000..d7ab4254eb
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162307.patch
@@ -0,0 +1,68 @@
+From 2845f9e77b8bbea9927bc3aca028824df69145ac Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Tue, 29 Dec 2026 20:29:07 +0000
+Subject: [PATCH] Fix a minor OOB write in fts3 when processing corrupt
+ records. Report [bugs:/info/2026-12-28T20:35:59Z | 2026-12-28T20:35:59Z].
+
+FossilOrigin-Name: 36e9fb5730320a5d14cd2a6d14f39e97c9bae2408414d3429494ecd3f51d297f
+
+CVE: CVE-2026-162307
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/2845f9e77b8bbea9927bc3aca028824df69145ac]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the ext/fts3 change to the sqlite3.c amalgamation, drop the test.
+3.55.0 does not read the tree height from the root node in fts3TruncateSegment(),
+so only the fts3TruncateNode() call is changed to use the padded copy.
+---
+diff --git sqlite3.c sqlite3.c
+index 5270258..f8367c6 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -213717,6 +213717,10 @@ static void nodeReaderRelease(NodeReader *p){
+ ** If successful, SQLITE_OK is returned and the NodeReader object set to
+ ** point to the first entry on the node (if any). Otherwise, an SQLite
+ ** error code is returned.
++**
++** Buffer aNode[] must be followed by at least FTS3_NODE_PADDING bytes of
++** zeroed padding, so that a varint that is truncated by the end of a corrupt
++** node may be safely decoded.
+ */
+ static int nodeReaderInit(NodeReader *p, const char *aNode, int nNode){
+   memset(p, 0, sizeof(NodeReader));
+@@ -213727,6 +213731,7 @@ static int nodeReaderInit(NodeReader *p, const char *aNode, int nNode){
+   if( aNode && aNode[0] ){
+     /* An internal node. */
+     p->iOff = 1 + sqlite3Fts3GetVarint(&p->aNode[1], &p->iChild);
++    if( p->iOff>nNode ) return FTS_CORRUPT_VTAB;
+   }else{
+     p->iOff = 1;
+   }
+@@ -214518,7 +214523,7 @@ static void fts3StartNode(Blob *pNode, int iHeight, sqlite3_int64 iChild){
+ ** or greater than zTerm/nTerm (for internal nodes) from aNode/nNode.
+ */
+ static int fts3TruncateNode(
+-  const char *aNode,              /* Current node image */
++  const char *aNode,              /* Current node image (with padding) */
+   int nNode,                      /* Size of aNode in bytes */
+   Blob *pNew,                     /* OUT: Write new node image here */
+   const char *zTerm,              /* Omit all terms smaller than this */
+@@ -214598,8 +214603,18 @@ static int fts3TruncateSegment(
+     if( SQLITE_ROW==sqlite3_step(pFetch) ){
+       const char *aRoot = sqlite3_column_blob(pFetch, 4);
+       int nRoot = sqlite3_column_bytes(pFetch, 4);
++      char *aCopy;                /* Copy of aRoot[] with padding added */
++
+       iOldStart = sqlite3_column_int64(pFetch, 1);
+-      rc = fts3TruncateNode(aRoot, nRoot, &root, zTerm, nTerm, &iBlock);
++      aCopy = (char*)sqlite3_malloc64((i64)nRoot + FTS3_NODE_PADDING);
++      if( aCopy==0 ){
++        rc = SQLITE_NOMEM;
++      }else{
++        if( nRoot>0 ) memcpy(aCopy, aRoot, nRoot);
++        memset(&aCopy[nRoot], 0, FTS3_NODE_PADDING);
++        rc = fts3TruncateNode(aCopy, nRoot, &root, zTerm, nTerm, &iBlock);
++        sqlite3_free(aCopy);
++      }
+     }
+     rc2 = sqlite3_reset(pFetch);
+     if( rc==SQLITE_OK ) rc = rc2;
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-162312.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162312.patch
new file mode 100644
index 0000000000..20d1311a00
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162312.patch
@@ -0,0 +1,35 @@
+From 7d7f091ddeed8278646a999fd3c3e97cd189031a Mon Sep 17 00:00:00 2001
+From: drh <>
+Date: Tue, 29 Dec 2026 23:09:31 +0000
+Subject: [PATCH] Early detection of OOM in jsonEach()/jsonTree() with larger
+ root path values that need to be copied.
+ [bugs:/forumpost/2026-12-28T20:32:50Z|Bug 2026-12-28T20:32:50Z].
+
+FossilOrigin-Name: 338ac7843fa075d3d2dfe21ce9ad5954213cf1259da99fa9340371caa8fc9b21
+
+CVE: CVE-2026-162312
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/7d7f091ddeed8278646a999fd3c3e97cd189031a]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the src/json.c change to the sqlite3.c amalgamation, drop the test.
+---
+diff --git sqlite3.c sqlite3.c
+index 27c28e9..ae2eee4 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -223789,6 +223789,7 @@ static int jsonEachOpen(sqlite3_vtab *p, sqlite3_vtab_cursor **ppCursor){
+ static void jsonEachCursorReset(JsonEachCursor *p){
+   jsonParseReset(&p->sParse);
+   jsonStringReset(&p->path);
++  p->path.eErr = 0;
+   sqlite3DbFree(p->db, p->aParent);
+   p->iRowid = 0;
+   p->i = 0;
+@@ -224225,6 +224226,7 @@ static int jsonEachFilter(
+     p->nRoot = 1;
+     jsonAppendRaw(&p->path, "$", 1);
+   }
++  if( p->path.eErr ) return SQLITE_NOMEM;
+   p->nParent = 0;
+   n = jsonbPayloadSize(&p->sParse, i, &sz);
+   p->iEnd = i+n+sz;
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-162442.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162442.patch
new file mode 100644
index 0000000000..a57d1c8d5d
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162442.patch
@@ -0,0 +1,66 @@
+From 318e80e8f8a1c16476597e17ad268405f91e638c Mon Sep 17 00:00:00 2001
+From: drh <>
+Date: Tue, 29 Dec 2026 20:37:45 +0000
+Subject: [PATCH] When coding a generated column, count the height of its
+ expression, not just one level, against SQLITE_LIMIT_EXPR_DEPTH. A short
+ chain of generated columns, each with a deeply nested expression, could
+ otherwise recurse deep enough to overflow the stack.
+ [bugs:/forumpost/2026-12-29T19:00:38Z|Bug 2026-12-29T19:00:38Z].
+
+FossilOrigin-Name: a920708e936e798ad453e5a09bffd3c5e9d83ac013d9b32b4fe911fee4a25879
+
+CVE: CVE-2026-162442
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/318e80e8f8a1c16476597e17ad268405f91e638c]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the src/expr.c change to the sqlite3.c amalgamation, drop the test.
+3.55.0 does not save and restore pParse->bClrSubtype in
+sqlite3ExprCodeGeneratedColumn(), so that context differs.
+---
+diff --git sqlite3.c sqlite3.c
+index f8367c6..63cbebb 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -119718,24 +119718,29 @@ SQLITE_PRIVATE void sqlite3ExprCodeGeneratedColumn(
+   int iAddr;
+   Vdbe *v = pParse->pVdbe;
+   int nErr = pParse->nErr;
++  Expr *pExpr = sqlite3ColumnExpr(pTab,pCol);
++#if SQLITE_MAX_EXPR_DEPTH>0
++  int nDepth = 1 + (ALWAYS(pExpr!=0) ? pExpr->nHeight : 0);
++#endif
+   assert( v!=0 );
+   assert( pParse->iSelfTab!=0 );
+ #if SQLITE_MAX_EXPR_DEPTH>0
+   /* Limit the depth of generated columns that depend on other generated
+-  ** columns, to avoid a stack overflow. */
+-  if( pParse->nNestSel >= pParse->db->aLimit[SQLITE_LIMIT_EXPR_DEPTH] ){
++  ** columns, to avoid a stack overflow.  Each column counts for the
++  ** height of its expression, since coding it recurses that deep. */
++  if( pParse->nNestSel+nDepth > pParse->db->aLimit[SQLITE_LIMIT_EXPR_DEPTH] ){
+     sqlite3ErrorMsg(pParse, "generated columns nested too deep");
+     pParse->db->errByteOffset = -1;
+     return;
+   }
+-  pParse->nNestSel++;
++  pParse->nNestSel += nDepth;
+ #endif
+   if( pParse->iSelfTab>0 ){
+     iAddr = sqlite3VdbeAddOp3(v, OP_IfNullRow, pParse->iSelfTab-1, 0, regOut);
+   }else{
+     iAddr = 0;
+   }
+-  sqlite3ExprCodeCopy(pParse, sqlite3ColumnExpr(pTab,pCol), regOut);
++  sqlite3ExprCodeCopy(pParse, pExpr, regOut);
+   if( (pCol->colFlags & COLFLAG_VIRTUAL)!=0
+    && (pTab->tabFlags & TF_Strict)!=0
+   ){
+@@ -119748,7 +119753,7 @@ SQLITE_PRIVATE void sqlite3ExprCodeGeneratedColumn(
+   if( iAddr ) sqlite3VdbeJumpHere(v, iAddr);
+   if( pParse->nErr>nErr ) pParse->db->errByteOffset = -1;
+ #if SQLITE_MAX_EXPR_DEPTH>0
+-  pParse->nNestSel--;
++  pParse->nNestSel -= nDepth;
+   assert( pParse->nNestSel>=0 );
+ #endif
+ }
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-162672.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162672.patch
new file mode 100644
index 0000000000..7eca8a68bd
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-162672.patch
@@ -0,0 +1,43 @@
+From d2708a67f8a10270ad563b2f21933a4caf580bcb Mon Sep 17 00:00:00 2001
+From: drh <>
+Date: Wed, 30 Dec 2026 16:35:40 +0000
+Subject: [PATCH] In defensive mode, do not let a trigger write to a shadow
+ table, even when the trigger fires from within SQL run by the virtual table
+ itself, for example through a foreign key cascade.
+ [bugs:/forumpost/2026-12-28T20:35:11Z|Bug 2026-12-28T20:35:11Z].
+
+FossilOrigin-Name: 072c06af7c7b17bb53e378781f2576f7622a0086e1748ea374ce5c32254d9088
+
+CVE: CVE-2026-162672
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/d2708a67f8a10270ad563b2f21933a4caf580bcb]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the src/delete.c change to the sqlite3.c amalgamation, drop the test.
+---
+diff --git sqlite3.c sqlite3.c
+index ae2eee4..5270258 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -136051,8 +136051,8 @@ SQLITE_PRIVATE void sqlite3CodeChangeCount(Vdbe *v, int regCounter, const char *
+ **      been specified
+ **
+ **   4) The table is a shadow table, the database connection is in
+-**      defensive mode, and the current sqlite3_prepare()
+-**      is for a top-level SQL statement.
++**      defensive mode, and either a trigger is being coded or the
++**      current sqlite3_prepare() is for a top-level SQL statement.
+ */
+ static int vtabIsReadOnly(Parse *pParse, Table *pTab){
+   assert( IsVirtual(pTab) );
+@@ -136086,6 +136086,11 @@ static int tabIsReadOnly(Parse *pParse, Table *pTab){
+     return sqlite3WritableSchema(db)==0 && pParse->nested==0;
+   }
+   assert( pTab->tabFlags & TF_Shadow );
++  if( pParse->pToplevel!=0 && (db->flags & SQLITE_Defensive)!=0 ){
++    /* A trigger may not write to a shadow table in defensive mode, even
++    ** when it fires from within SQL run by the virtual table itself. */
++    return 1;
++  }
+   return sqlite3ReadOnlyShadowTables(db);
+ }
+ 
diff --git a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
index 64586bdcbb..e4023f5edb 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
@@ -27,6 +27,14 @@ SRC_URI = "\
     file://CVE-2026-154740_CVE-2026-154742.patch \
     file://CVE-2026-154739.patch \
     file://0002-fts5-fix-buffer-overread-with-overloaded-infix-operator.patch \
+    file://CVE-2026-161338.patch \
+    file://CVE-2026-161339.patch \
+    file://CVE-2026-162305.patch \
+    file://CVE-2026-162306.patch \
+    file://CVE-2026-162307.patch \
+    file://CVE-2026-162312.patch \
+    file://CVE-2026-162442.patch \
+    file://CVE-2026-162672.patch \
 "
 
 SRC_URI[sha256sum] = "1d9c4569215c99f8e8e1c4a8aa405a89105de45bb1ce010a6bfba9dfa74049e8"
-- 
2.47.3


Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.114.1798751416109994180
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 13:10:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=d9dvl3ck;
 spf=pass (domain: konsulko.com, ip: 209.85.215.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso4363149a12.0
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 13:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798751415; x=1799356215; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B9kBSo5r+YUMqrXn8na/m1PMLABIUHmjVc9MzpIjr1Q=;
        b=d9dvl3ckIWjfy8AxB3fZfdTyjmDqVs1Tufm6er3gvn+lFmz1NpUc4tEBcG4yib/GzE
         eHMTapyc5q73SMbnlOUERjeO2ItdNbr0u6cP9qRVS2jEvmXkPyrmi86JPmi/Gh0F1xX3
         no0jW8DGo6RbQWS/KWp8W0F0Rw9XSs89Ygxus=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751415; x=1799356215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9kBSo5r+YUMqrXn8na/m1PMLABIUHmjVc9MzpIjr1Q=;
        b=Sy3arM8eBmio9PPDi76Ssdw0xsxwsxH7O4tG2x6wA5csb5GxMeXq5RMLue0523AaUe
         2LT3FQVQsLAcx/ePsMasavYOVxruidTklZ41i7n1jsYcDL4ADTvmj/NCf6vjdmdsdZ4M
         Ll8qIHIPeLemyp6XM6+uanStvUfcxNm4VWEdvDjW9Fy/k9k/9OUwB58TL6n9c+DP0t8u
         hulh/Fh7N1C8OKhE1AGwumBYlRaYBhifwJDVyiA8aleSHSVgO7t70V2SVuriYgg/2o+l
         uONJFLO5jc4jIZX3KwZk2kzuYWnJRDrmIEnkJ/iQgGJkC8FIyHT5Fz/IZDUJkJlD59Y0
         eCHw==
X-Gm-Message-State: AB4q+uHENkVUdkvgsITQjQWz0Po649c4xHx20fa24X+GJUGZ6SxD4eGf
	eicovMeSUPvQO/vB4mepZnN2PqrcVgtB4cxXeJEbLPGZaaOgh845JqA9x9dIC9KXIi+G3zEY/Yj
	CQOhg
X-Gm-Gg: AZFdTZdKd3RG8lIPboTUuz14jIkQPy3xjs0dq0Bk0w4rbD6BuZAG66wAPxHk+eUT3kw
	9Tr9E0zVfj0MFi8XNaOdb+I885m5PyaG+LgQ4VBp/WVGUoKEeB9HHkXRgRWSep+Y4/VtSQrAbr1
	ZLIEv3J5uQHNpAuyKoBvQzJn9MvoVSXvSIiyKwYgmQ2TpvAsI4nrob/NTHGmf8NXUN1y24M8lyN
	bsX9W6BrhvInq4RASm9AMo+GvxJdhC8Naynx7RgDWs73JF9q59AyHM+sGTEJrCTL69VUnDZafGm
	tXdNp1QnG4/beE0pnfSpg+YGGr7pvYiYGm/JRQ1Bcfkw+xDVkIRzFFodVUxe7fCtWo8X95pM5Q+
	xVDLWcU37bHsGQpXPQTOj+ZqsbLfK3+Mx/kDTWvLeGaOROFRLG3yO/qrEr9WA2aUtHmwZHOgxI1
	i26imBs7saoWc2WO2d3vQJUJwQeuhJTEKSJ91tx60aQl+LPN1NC1b0KWf/LuPwbVtk8rFxo3HV1
	r5AFofvb2GmfqWB0/M1Bm5pPhyTK+1zBXrQbeQDevkh9mIFWhux55s3n1rlYxEJ7Cg+g/vSak4Y
	c6HldMAFfHC50LwcYjK2kRpo70azZwbkiv9KppPQF2uA2LncR1KKMPcKKHnBIR5K9ObueGbcarE
	GPG/UrSXGrSTI7flhlG7BdeWC77BgBwfhnLF5Ow==
X-Received: by 2002:a05:6a20:3d19:b0:42f:57f2:16f6 with SMTP id adf61e73a8af0-430dabf259amr29765021637.5.1798751415387;
        Thu, 31 Dec 2026 13:10:15 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:9003:d2ff:c175:bbb2])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4534dde92sm17195303a12.0.2026.12.31.13.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:10:14 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>,
	Paul Barker <paul@pbarker.dev>
Subject: [PATCH] sqlite3: fix fts5 buffer overread from the CVE-2026-154741 fix
Date: Thu, 31 Dec 2026 13:05:49 -0800
Message-ID: <20261231210548.3784841-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 21:10:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253895
Content-Type: text/plain; charset="utf-8"

The CVE-2026-154741 backport (upstream check-in e9fd3210bcce206c) drops
the EOF check on the cursor in fts5ApiCallback(). An fts5 auxiliary
function that overloads an infix operator such as GLOB can be passed a
cursor from another fts5 scan that is already at EOF, which causes a
buffer overread. Backport the upstream fix, which restores the check.
Released 3.55.0 does not have the problem, only the patched recipe.

Tested with upstream's fts5aux2.test 2.1 as a C program against the
patched amalgamation: without this patch, a SQLITE_DEBUG build fails the
assert in fts5ApiCallback(); with it, the query returns "no such cursor".

Suggested-by: Paul Barker <paul@pbarker.dev>
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---

Applies on top of v2 of "sqlite3: fix five FTS5 CVEs".

 ...rread-with-overloaded-infix-operator.patch | 49 +++++++++++++++++++
 meta/recipes-support/sqlite/sqlite3_3.55.0.bb |  1 +
 2 files changed, 50 insertions(+)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/0002-fts5-fix-buffer-overread-with-overloaded-infix-operator.patch

diff --git a/meta/recipes-support/sqlite/sqlite3/0002-fts5-fix-buffer-overread-with-overloaded-infix-operator.patch b/meta/recipes-support/sqlite/sqlite3/0002-fts5-fix-buffer-overread-with-overloaded-infix-operator.patch
new file mode 100644
index 0000000000..26c723fe50
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/0002-fts5-fix-buffer-overread-with-overloaded-infix-operator.patch
@@ -0,0 +1,49 @@
+From ba0c2b9d4a8f3a74f72b5b6ba05bfc3b711740ed Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Fri, 18 Dec 2026 15:37:27 +0000
+Subject: [PATCH] Fix a buffer overread in fts5 involving an overloaded infix
+ operator (e.g. GLOB) with fts5 cursor values on both sides and aggregate
+ queries. This fixes a problem introduced with [e9fd3210bcce206c].
+
+FossilOrigin-Name: 72c47a9d7546b119e1a7f0f1968f065808f70844a062c0b997f851e03f82b2d4
+
+Fixes a regression from the CVE-2026-154741 fix (FossilOrigin-Name
+e9fd3210bcce206c, backported in CVE-2026-154741.patch).
+
+CVE: CVE-2026-154741
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/ba0c2b9d4a8f3a74f72b5b6ba05bfc3b711740ed]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: apply the ext/fts5 change to the sqlite3.c amalgamation, drop the test.
+---
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -270219,9 +270219,26 @@
+ 
+   assert( argc>=1 );
+   pAux = (Fts5Auxiliary*)sqlite3_user_data(context);
+-
+   pCsr = (Fts5Cursor*)sqlite3_value_pointer(argv[0], FTS5_CURSOR_PTR);
+-  if( pCsr==0 || pCsr->ePlan==0 || pCsr->ePlan==FTS5_PLAN_SPECIAL ){
++
++  /* The CsrFlagTest(pCsr, FTS5CSR_EOF) is required because if "glob"
++  ** (or any other infix function name) is overloaded, then when processing
++  ** an expression like (a GLOB b), if "a" is an FTS5 column, then the
++  ** overloaded FTS5 version will be used and eventually this function called.
++  ** However, in this function, argv[0] is actually "b" and argv[1] is "a". If
++  ** you work hard enough, you can craft an SQL statement that passes
++  ** a cursor pointer from another FTS5 scan as argument "b". If this cursor
++  ** is already at EOF, problems occur.  
++  **
++  ** This is not ideal - ideal would be being able to tell if this call
++  ** were as a result of an infix function call - but it is enough for 
++  ** memory safety, as virtual table cursors are always kept open until
++  ** the statement (or trigger program) is reset or finalized.  */
++  if( pCsr==0 
++   || pCsr->ePlan==0 
++   || pCsr->ePlan==FTS5_PLAN_SPECIAL 
++   || CsrFlagTest(pCsr, FTS5CSR_EOF)
++  ){
+     fts5ResultError(context, "no such cursor");
+   }else{
+     sqlite3_vtab *pTab = pCsr->base.pVtab;
diff --git a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
index 8c8d9e0386..64586bdcbb 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
@@ -26,6 +26,7 @@ SRC_URI = "\
     file://CVE-2026-154741.patch \
     file://CVE-2026-154740_CVE-2026-154742.patch \
     file://CVE-2026-154739.patch \
+    file://0002-fts5-fix-buffer-overread-with-overloaded-infix-operator.patch \
 "
 
 SRC_URI[sha256sum] = "1d9c4569215c99f8e8e1c4a8aa405a89105de45bb1ce010a6bfba9dfa74049e8"
-- 
2.47.3


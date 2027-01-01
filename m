Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2992.1798827890685359235
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 10:24:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=myKhKdWH;
 spf=pass (domain: konsulko.com, ip: 209.85.214.181, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso30684945ad.0
        for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 10:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798827890; x=1799432690; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LwgTqDTB2xSDu1IVFEVbVJrlzm5PrmXCx0Nr+lVHchc=;
        b=myKhKdWHioUd+Hn1Kaaua+9U7Pqt57jk3S28IK5MxNCKnptajW51Vt2cYKoArSLoT5
         mIl5BA4CBlrii4lIaRFwhl7dQ6biQqWQ2L/HgVXZldd4M85VUt1tuqxnrmwLbCICmmfz
         Ru/BC5cogSKzYfYMGxw1l2l3dhQMGC6KoVCbA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827890; x=1799432690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwgTqDTB2xSDu1IVFEVbVJrlzm5PrmXCx0Nr+lVHchc=;
        b=tKXgQt4Jd+V7fiS9rBh14zuASdElbQC7dSuFajoUA9Ts+pLoga0aAiaEDZ/taff69M
         IvPzp+7lWl/OwrJxziG+VZ4yNouikYGo7xWevzhFdBdBrSrt0PPS7Zmnoe5Eu3+6ygzk
         cQqa2k+mZXMatFckuxavUWp8tFwGPQFc/UMAREsmv1ItyOEIIw0V/vpbIsdVGBfX6Vj7
         1g1KwZTYbulK9jicc2UUeUfleVWvc4kjqZto76WkQd4tIJ7/TChGEKlepWLq2fpPzLPL
         Bh8mj7Z/4/TIJmfFaBjs3GIXk2V8hskB7yTX0RWVyL8D4VORCRLanhXk+BrbOHe+djNd
         oOlA==
X-Gm-Message-State: AB4q+uEdkgzghQxG3xwoqceiKtg3K1drhi0d9F5yKGYkgoeyGi+TUNaN
	E288pir5bjjzksg64uqPBmJ9MF8D8BVR64WX7Y1V/oXlp2ZIRdQ6PobCGNHTUR030/6YsPVk4Io
	TTXLP
X-Gm-Gg: AZFdTZe4UWAemC615YWugnoi85E6N8T2MNB17mEufjB5iV290/Zw3lTZOyHdB4DMHhj
	hAH0hJmTPzRkhHbyTo5KaiClN13JLIdXyHiMRSRDXcYBjsV9EhlAjF48lImvKiUWBcfwhX7hPV1
	CfcewV1XsphmGUDFCoOy7BjKkMWHPh7otH1usm3LAzGUmOeSVmehW9c6Y07ASqD1Akbj24fG7fz
	pDpY5RklVzWVHlEAXAhqQZixvu8jMhWbaSuKki0q0btZTavhKCzvc5h9q5doIcNTmV6po3aMDgS
	oxX7H65zwF8jixmC8q7V5Tmd4GOZbaX/r/p+1q6DeNMU1qaj+mArekrCIXhnqsFS6RbfedaAHk7
	E8jvHfIcX8z8ZLWlHH2i5OxFVg44gHeEHZXX1JhsJ+Ztvz/RhRjr2p/0L+AZeJ0mIYa/NPLpXI8
	hhE4JLD6ZlPDpehE+z4ZP5F5wNwrgtyetBgmmyHE6Cin6HkaJ6XGrqT8URxYc46kLb7ilnjhd4r
	solOVyTqH+IOVuUQHaFoL5kyVXN0KpNRQhF2ZkcDYBjMHipnAPWLWySZMUstn+5j6D6SdYIaPze
	fTbNgAhO6ZI860NQgQ0AhfBZWLo1vOlI/zLMRn0qknEyoB+NzBKpfNFlUOqpOyvWyU6vV5hElTP
	ai1hn09ongctEWr9pR0UNTd0l5XW3LXDS2BA+Cg==
X-Received: by 2002:a17:902:f687:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f7720fd602mr265699455ad.8.1798827890029;
        Fri, 01 Jan 2027 10:24:50 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:4193:9b40:b64c:2612])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f809ace54asm128353775ad.41.2027.01.01.10.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:24:49 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>,
	Paul Barker <paul@pbarker.dev>
Subject: [PATCH v2 2/3] sqlite3: fix fts5 buffer overread from the CVE-2026-154741 fix
Date: Fri,  1 Jan 2027 10:24:47 -0800
Message-ID: <20270101182447.1573582-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 18:24:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253913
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


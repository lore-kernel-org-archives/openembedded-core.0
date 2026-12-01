Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11384.1796134011067999941
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 06:06:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=EVKsXtuC;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D3F50C2B9CA;
	Tue,  1 Dec 2026 14:06:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4F5B0603CB;
	Tue,  1 Dec 2026 14:06:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5BFA811EA25B9;
	Tue, 01 Dec 2026 15:06:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796134007; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=s5/DZflBxjBDFUmVkgodszxVbBOeccGVBVMLX6z8ZuA=;
	b=EVKsXtuC3zqFP08nFNp8ZApalm9pArhApJM2cPIcF5C+S0NYQPsTFFJ7JS1klzXPOt9tgY
	gWyvUQUyaC7bm6Lji3IMur/YexybcgZqRIqngV/fDS/MMsIvq+mSUhxkbOnMaXWt3QyEwC
	oMSe0noDwQ9/OZev5w/Kw/YSzuOW80BCm6QdtRt5peZivk03/vNQjEUr5ppp5vC303eqjR
	U1TESvRWwUOFRdyxgYaMeM/vFhpISrnwQatGMWj54KKTbEKLkdH/I9gg8JJrBDuxjBUuwd
	ph2l46XlBT2v1N6ok7jndg0cmXXxCFaM9y3zk9kRaPFbBnrKa5IiazeHLEk5wg==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	devanshp@cisco.com,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [scarthgap][PATCH v3 2/3] sqlite3: fix CVE-2026-119374
Date: Tue,  1 Dec 2026 14:54:21 +0100
Message-ID: <20261201135422.739530-3-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201135422.739530-1-joaomarcos.costa@bootlin.com>
References: <20261201135422.739530-1-joaomarcos.costa@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 14:06:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251738

This vulnerability, marked as High [1], was fixed upstream [2] since
3.54.0.

Backport the fix to sqlite v3.45.3.

Some function/macro definitions are required to compile the backported
code, and they are provided in the *-pre*.patch files.

[1] https://nvd.nist.gov/vuln/detail/cve-2026-119374
[2] https://github.com/sqlite/sqlite/commit/d9de6eedbe918c074c7556400fa21=
df5960704d9

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
---
 .../sqlite/sqlite3/CVE-2026-119374-pre1.patch | 48 ++++++++++++
 .../sqlite/sqlite3/CVE-2026-119374-pre2.patch | 63 +++++++++++++++
 .../sqlite/sqlite3/CVE-2026-119374.patch      | 77 +++++++++++++++++++
 meta/recipes-support/sqlite/sqlite3_3.45.3.bb |  3 +
 4 files changed, 191 insertions(+)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119374-p=
re1.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119374-p=
re2.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119374.p=
atch

diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-119374-pre1.pat=
ch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-119374-pre1.patch
new file mode 100644
index 0000000000..7389a0360d
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-119374-pre1.patch
@@ -0,0 +1,48 @@
+From 6cacfd570351dd29f8b77cb5b4f8d998c153f25e Mon Sep 17 00:00:00 2001
+From: =3D?UTF-8?q?Jo=3DC3=3DA3o=3D20Marcos=3D20Costa?=3D <joaomarcos.cos=
ta@bootlin.com>
+Date: Wed, 25 Nov 2026 14:49:35 +0100
+Subject: [PATCH] sqlite3.c: add sqlite3Fts5ConfigErrmsg helper
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+This function was introduced at [1], and it is required by the backport =
patch for CVE-2026-119374.
+
+Please note this is a partial backport, whose sole purpose is to include
+sqlite3Fts5ConfigErrmsg()'s definition.
+
+[1] https://github.com/sqlite/sqlite/commit/2ec78c0e4bab11ce288a830c3a13=
fe34a9224c4a
+
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/2ec78=
c0e4bab11ce288a830c3a13fe34a9224c4a]
+
+Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.c=
osta@bootlin.com>
+---
+ sqlite3.c | 15 +++++++++++++++
+ 1 file changed, 15 insertions(+)
+
+diff --git a/sqlite3.c b/sqlite3.c
+index 2b1e6b9..2e72623 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -239371,6 +239371,21 @@ struct Fts5SegIter {
+   u8 bDel;                        /* True if the delete flag is set */
+ };
+=20
++void sqlite3Fts5ConfigErrmsg(Fts5Config *pConfig, const char *zFmt, ...=
){
++  va_list ap;                     /* ... printf arguments */
++  char *zMsg =3D 0;
++
++  va_start(ap, zFmt);
++  zMsg =3D sqlite3_vmprintf(zFmt, ap);
++  if( pConfig->pzErrmsg ){
++    *pConfig->pzErrmsg =3D zMsg;
++  }else{
++    sqlite3_free(zMsg);
++  }
++
++  va_end(ap);
++}
++
+ /*
+ ** Array of tombstone pages. Reference counted.
+ */
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-119374-pre2.pat=
ch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-119374-pre2.patch
new file mode 100644
index 0000000000..46c08a2141
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-119374-pre2.patch
@@ -0,0 +1,63 @@
+From 510868087841ded36812a35629d6a45ea210b4c8 Mon Sep 17 00:00:00 2001
+From: =3D?UTF-8?q?Jo=3DC3=3DA3o=3D20Marcos=3D20Costa?=3D <joaomarcos.cos=
ta@bootlin.com>
+Date: Wed, 25 Nov 2026 14:58:50 +0100
+Subject: [PATCH] sqlite3.c: add fts5IndexCorrupt* helpers
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+These macros/functions were introduced at [1], and they are required by =
the backport patch for CVE-2026-119374.
+
+Please note this is a partial backport, whose sole purpose is to include
+the definitions for FTS5_CORRUPT_ROWID, FTS5_CORRUPT_ITER, and
+FTS5_CORRUPT_IDX.
+
+[1] https://github.com/sqlite/sqlite/commit/fe182f74b28db7db54656a19de97=
069e1ac69470
+
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/fe182=
f74b28db7db54656a19de97069e1ac69470]
+
+Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.c=
osta@bootlin.com>
+---
+ sqlite3.c | 29 +++++++++++++++++++++++++++++
+ 1 file changed, 29 insertions(+)
+
+diff --git a/sqlite3.c b/sqlite3.c
+index 2e72623..4d0513e 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -239386,6 +239386,35 @@ void sqlite3Fts5ConfigErrmsg(Fts5Config *pCon=
fig, const char *zFmt, ...){
+   va_end(ap);
+ }
+=20
++static int fts5IndexCorruptRowid(Fts5Index *pIdx, i64 iRowid){
++  pIdx->rc =3D FTS5_CORRUPT;
++  sqlite3Fts5ConfigErrmsg(pIdx->pConfig,=20
++      "fts5: corruption found reading blob %lld from table \"%s\"",=20
++      iRowid, pIdx->pConfig->zName
++  );
++  return SQLITE_CORRUPT_VTAB;
++}
++#define FTS5_CORRUPT_ROWID(pIdx, iRowid) fts5IndexCorruptRowid(pIdx, iR=
owid)
++
++static int fts5IndexCorruptIter(Fts5Index *pIdx, Fts5SegIter *pIter){
++  pIdx->rc =3D FTS5_CORRUPT;
++  sqlite3Fts5ConfigErrmsg(pIdx->pConfig,=20
++      "fts5: corruption on page %d, segment %d, table \"%s\"",=20
++      pIter->iLeafPgno, pIter->pSeg->iSegid, pIdx->pConfig->zName
++  );
++  return SQLITE_CORRUPT_VTAB;
++}
++#define FTS5_CORRUPT_ITER(pIdx, pIter) fts5IndexCorruptIter(pIdx, pIter=
)
++
++static int fts5IndexCorruptIdx(Fts5Index *pIdx){
++  pIdx->rc =3D FTS5_CORRUPT;
++  sqlite3Fts5ConfigErrmsg(pIdx->pConfig,=20
++      "fts5: corruption in table \"%s\"", pIdx->pConfig->zName
++  );
++  return SQLITE_CORRUPT_VTAB;
++}
++#define FTS5_CORRUPT_IDX(pIdx) fts5IndexCorruptIdx(pIdx)
++
+ /*
+ ** Array of tombstone pages. Reference counted.
+ */
diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-119374.patch b/=
meta/recipes-support/sqlite/sqlite3/CVE-2026-119374.patch
new file mode 100644
index 0000000000..73a26d742f
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-119374.patch
@@ -0,0 +1,77 @@
+From 3fd778cd4c43e0f718f04141fc069bdc9c24e563 Mon Sep 17 00:00:00 2001
+From: =3D?UTF-8?q?Jo=3DC3=3DA3o=3D20Marcos=3D20Costa?=3D <joaomarcos.cos=
ta@bootlin.com>
+Date: Wed, 4 Nov 2026 17:07:06 +0100
+Subject: [PATCH] Fix a problem in fts5 secure-delete code that could lea=
d to a
+ buffer overrun when dealing with a strategically corrupted database. Pr=
oblem
+ reported by YEONBA.
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+FossilOrigin-Name: 9cd4f9e9205c5a5096388397a39349db9ff5377d19095c6b20388=
ff799969c31
+
+CVE: CVE-2026-119374
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/d9de6=
eedbe918c074c7556400fa21df5960704d9]
+
+Backport Changes:
+- Applied the upstream fts5DoSecureDelete() fix from ext/fts5/fts5_index=
.c
+  to sqlite3.c because the Yocto sqlite-autoconf source uses the
+  amalgamated SQLite layout.
+- Omitted ext/fts5/test/fts5corruptB.test because this extracted
+  recipe source contains the SQLite autoconf/amalgamation layout and
+  does not carry the upstream Tcl test tree.
+- Omitted Git mirror metadata files manifest and manifest.uuid because
+  they are not required for the security fix in this source layout.
+
+Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.c=
osta@bootlin.com>
+---
+ sqlite3.c | 17 +++++++++++------
+ 1 file changed, 11 insertions(+), 6 deletions(-)
+
+diff --git a/sqlite3.c b/sqlite3.c
+index 4d0513e..3ba2e27 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -244287,31 +244287,36 @@ static void fts5DoSecureDelete(
+     const int nMove =3D nPg - iNextOff;     /* Number of bytes to move =
*/
+     int nShift =3D iNextOff - iOff;         /* Distance to move them */
+=20
++    int nNewPg =3D 0;
+     int iPrevKeyOut =3D 0;
+-    int iKeyIn =3D 0;
++    i64 iKeyIn =3D 0;
+=20
+     memmove(&aPg[iOff], &aPg[iNextOff], nMove);
+     iPgIdx -=3D nShift;
+-    nPg =3D iPgIdx;
++    nNewPg =3D iPgIdx;
+     fts5PutU16(&aPg[2], iPgIdx);
+=20
+     for(iIdx=3D0; iIdx<nIdx; /* no-op */){
+       u32 iVal =3D 0;
+       iIdx +=3D fts5GetVarint32(&aIdx[iIdx], iVal);
+       iKeyIn +=3D iVal;
++      if( iKeyIn>nPg ){
++        FTS5_CORRUPT_IDX(p);
++        break;
++      }
+       if( iKeyIn!=3DiDelKeyOff ){
+         int iKeyOut =3D (iKeyIn - (iKeyIn>iOff ? nShift : 0));
+-        nPg +=3D sqlite3Fts5PutVarint(&aPg[nPg], iKeyOut - iPrevKeyOut)=
;
++        nNewPg +=3D sqlite3Fts5PutVarint(&aPg[nNewPg], iKeyOut - iPrevK=
eyOut);
+         iPrevKeyOut =3D iKeyOut;
+       }
+     }
+=20
+-    if( iPgIdx=3D=3DnPg && nIdx>0 && pSeg->iLeafPgno!=3D1 ){
++    if( p->rc=3D=3DSQLITE_OK && iPgIdx=3D=3DnNewPg && nIdx>0 && pSeg->i=
LeafPgno!=3D1 ){
+       fts5SecureDeleteIdxEntry(p, iSegid, pSeg->iLeafPgno);
+     }
+=20
+-    assert_nc( nPg>4 || fts5GetU16(aPg)=3D=3D0 );
+-    fts5DataWrite(p, FTS5_SEGMENT_ROWID(iSegid,pSeg->iLeafPgno), aPg, n=
Pg);
++    assert_nc( nNewPg>4 || fts5GetU16(aPg)=3D=3D0 );
++    fts5DataWrite(p, FTS5_SEGMENT_ROWID(iSegid,pSeg->iLeafPgno), aPg, n=
NewPg);
+   }
+   sqlite3_free(aIdx);
+ }
diff --git a/meta/recipes-support/sqlite/sqlite3_3.45.3.bb b/meta/recipes=
-support/sqlite/sqlite3_3.45.3.bb
index e7c5bcdac4..1ff7c4f2ee 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.45.3.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.45.3.bb
@@ -11,6 +11,9 @@ SRC_URI =3D "http://www.sqlite.org/2024/sqlite-autoconf=
-${SQLITE_PV}.tar.gz \
            file://CVE-2025-70873.patch \
            file://CVE-2026-11822_CVE-2026-11824.patch \
            file://CVE-2026-119373.patch \
+           file://CVE-2026-119374-pre1.patch \
+           file://CVE-2026-119374-pre2.patch \
+           file://CVE-2026-119374.patch \
 "
 SRC_URI[sha256sum] =3D "b2809ca53124c19c60f42bf627736eae011afdcc205bb482=
70a5ee9a38191531"
=20
--=20
2.55.0


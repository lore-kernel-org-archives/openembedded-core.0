Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3976.1796795595151279971
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:53:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=fCnkhQjn;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=v7/wSYjV;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a2595d026e-bdb32a1c-c61b-4426-81ae-bd00d1ac910b-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796795597;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=aQQAFFVfrrMXRRwZf5CGt9cvkuIQrd9/Ed7KR+T6gbQ=;
	b=fCnkhQjnOaha9SsjWBTz25UsAQJG7ZNOJPS4mGDKOMbrdYGfXrHl5nXInDB8d51F
	hZ627oXo4n6TUO2QxtOR6zJB/1YFB1YR5xCLONyIZL/pez4fwAFuUqItIk4X64eRBDS
	l5lR9LY1V4hGTbT2mlIS6EPkYHY8XhahBaAx4GlM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796795597;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=aQQAFFVfrrMXRRwZf5CGt9cvkuIQrd9/Ed7KR+T6gbQ=;
	b=v7/wSYjVaeMoHxs2sKEvVfCZuzjC8JWBQnn7ZFSuROK81ZJb3ebtSSk2APmUS8DE
	LEvjkLkUOfpKuwUutohZMQQfr+6GxRYKOCDBPf/y/Bg92wXmMZ98Jj4KwtlRsB6f+pH
	fVsZVHs15Z3n0a37jLoqWFmflT6W9WY7UjB93zlw=
Content-Type: multipart/mixed; boundary="===============9044109448916509188=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Marta Rybczynska <marta.rybczynska@ygreky.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-uritools: upgrading to 7.0.3 SUCCEEDED
Message-ID: <010101a2595d026e-bdb32a1c-c61b-4426-81ae-bd00d1ac910b-000000@us-west-2.amazonses.com>
Date: Wed, 9 Dec 2026 05:53:17 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:53:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252330

--===============9044109448916509188==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-uritools* to *7.0.3* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-uritools-upgrade-7.0.0-7.0.3.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 16a44c06645c9ea554296e6c50b644509ea92458 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 9 Dec 2026 05:18:12 +0000
Subject: [PATCH] python3-uritools: upgrade 7.0.0 -> 7.0.3

v7.0.3 (2026-12-08)
===================

- Restrict ``querysep`` in ``uricompose()`` to the reserved characters
  allowed in a query, except ``=``.

- Handle empty query names without values in ``uricompose()``.
- Various test improvements.

v7.0.2 (2026-12-06)
===================

- Raise ``TypeError`` instead of leaking ``AttributeError`` on a wrong
  type in ``uridecode()``, ``uridefrag()``, ``urijoin()`` and
  ``SplitResult.getquerylist()``.

- Encode ``=`` in query parameter names in ``uricompose()``.
- Various type stub, documentation, code and test improvements.
- Update build environment.

v7.0.1 (2026-11-19)
===================

- Remove percent-encoded dot-segments in ``SplitResult.getpath()``.
- Minor performance improvements.
- Update build environment.

- Add URI classification methods and functions.
  objects from ``SplitResult.gethost()`` instead.
- Add ``SplitResult.getquerylist()`` and
  ``SplitResult.getquerydict()``.
---
 .../{python3-uritools_7.0.0.bb => python3-uritools_7.0.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-uritools_7.0.0.bb => python3-uritools_7.0.3.bb} (79%)

diff --git a/meta/recipes-devtools/python/python3-uritools_7.0.0.bb b/meta/recipes-devtools/python/python3-uritools_7.0.3.bb
similarity index 79%
rename from meta/recipes-devtools/python/python3-uritools_7.0.0.bb
rename to meta/recipes-devtools/python/python3-uritools_7.0.3.bb
index a19949c721..e32d126230 100644
--- a/meta/recipes-devtools/python/python3-uritools_7.0.0.bb
+++ b/meta/recipes-devtools/python/python3-uritools_7.0.3.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/tkem/uritools/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=079933dfba36eb60b5e3512ca0ab61ae"
 
-SRC_URI[sha256sum] = "110b773e3f8fbaebcdcbe1377d04e418b1985adf69deeca4ed569f3e328cbf48"
+SRC_URI[sha256sum] = "4b3583376a3c050028ff618130f6d9aa5a4a53326a0642c9c1dad851dd82bfb4"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-- 
2.47.1


--===============9044109448916509188==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PKGSIZE changed from 58857 to 69157 (+18%)
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info -> /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PKGSIZE changed from 76377 to 84199 (+10%)
Changes to packages/x86-64-v3-poky-linux/python3-uritools (sysroot):
  /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info moved to /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info

--===============9044109448916509188==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-uritools: SRC_URI changed from "https://files.pythonhosted.org/packages/source/u/uritools/uritools-7.0.0.tar.gz" to "https://files.pythonhosted.org/packages/source/u/uritools/uritools-7.0.3.tar.gz"
packages/x86-64-v3-poky-linux/python3-uritools: PV changed from "7.0.0" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools: PKGV changed from 7.0.0 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dbg: PV changed from "7.0.0" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dbg: PKGV changed from 7.0.0 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dev: PV changed from "7.0.0" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-dev: PKGV changed from 7.0.0 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-doc: PV changed from "7.0.0" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-doc: PKGV changed from 7.0.0 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-locale: PV changed from "7.0.0" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-locale: PKGV changed from 7.0.0 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PKGSIZE changed from 58857 to 69157 (+18%)
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PV changed from "7.0.0" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-ptest: PKGV changed from 7.0.0 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-src: PV changed from "7.0.0" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-src: PKGV changed from 7.0.0 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-staticdev: PV changed from "7.0.0" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools-staticdev: PKGV changed from 7.0.0 [default] to 7.0.3 [default]
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PKGSIZE changed from 76377 to 84199 (+10%)
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: FILELIST: directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info -> /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PV changed from "7.0.0" to "7.0.3"
packages/x86-64-v3-poky-linux/python3-uritools/python3-uritools: PKGV changed from 7.0.0 [default] to 7.0.3 [default]
Changes to packages/x86-64-v3-poky-linux/python3-uritools (sysroot):
  /usr/lib/python3.15/site-packages/uritools-7.0.0.dist-info moved to /usr/lib/python3.15/site-packages/uritools-7.0.3.dist-info

--===============9044109448916509188==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-uritools-changelog.txt"

v7.0.3 (2026-12-08)
===================

- Restrict ``querysep`` in ``uricompose()`` to the reserved characters
  allowed in a query, except ``=``.

- Handle empty query names without values in ``uricompose()``.
- Various test improvements.

v7.0.2 (2026-12-06)
===================

- Raise ``TypeError`` instead of leaking ``AttributeError`` on a wrong
  type in ``uridecode()``, ``uridefrag()``, ``urijoin()`` and
  ``SplitResult.getquerylist()``.

- Encode ``=`` in query parameter names in ``uricompose()``.
- Various type stub, documentation, code and test improvements.
- Update build environment.

v7.0.1 (2026-11-19)
===================

- Remove percent-encoded dot-segments in ``SplitResult.getpath()``.
- Minor performance improvements.
- Update build environment.

- Add URI classification methods and functions.
  objects from ``SplitResult.gethost()`` instead.
- Add ``SplitResult.getquerylist()`` and
  ``SplitResult.getquerydict()``.

--===============9044109448916509188==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-uritools-upgrade-7.0.0-7.0.3.patch"

RnJvbSAxNmE0NGMwNjY0NWM5ZWE1NTQyOTZlNmM1MGI2NDQ1MDllYTkyNDU4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgOSBEZWMgMjAyNiAwNToxODoxMiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtdXJpdG9vbHM6IHVwZ3JhZGUgNy4wLjAgLT4gNy4wLjMKCnY3LjAuMyAoMjAyNi0xMi0w
OCkKPT09PT09PT09PT09PT09PT09PQoKLSBSZXN0cmljdCBgYHF1ZXJ5c2VwYGAgaW4gYGB1cmlj
b21wb3NlKClgYCB0byB0aGUgcmVzZXJ2ZWQgY2hhcmFjdGVycwogIGFsbG93ZWQgaW4gYSBxdWVy
eSwgZXhjZXB0IGBgPWBgLgoKLSBIYW5kbGUgZW1wdHkgcXVlcnkgbmFtZXMgd2l0aG91dCB2YWx1
ZXMgaW4gYGB1cmljb21wb3NlKClgYC4KLSBWYXJpb3VzIHRlc3QgaW1wcm92ZW1lbnRzLgoKdjcu
MC4yICgyMDI2LTEyLTA2KQo9PT09PT09PT09PT09PT09PT09CgotIFJhaXNlIGBgVHlwZUVycm9y
YGAgaW5zdGVhZCBvZiBsZWFraW5nIGBgQXR0cmlidXRlRXJyb3JgYCBvbiBhIHdyb25nCiAgdHlw
ZSBpbiBgYHVyaWRlY29kZSgpYGAsIGBgdXJpZGVmcmFnKClgYCwgYGB1cmlqb2luKClgYCBhbmQK
ICBgYFNwbGl0UmVzdWx0LmdldHF1ZXJ5bGlzdCgpYGAuCgotIEVuY29kZSBgYD1gYCBpbiBxdWVy
eSBwYXJhbWV0ZXIgbmFtZXMgaW4gYGB1cmljb21wb3NlKClgYC4KLSBWYXJpb3VzIHR5cGUgc3R1
YiwgZG9jdW1lbnRhdGlvbiwgY29kZSBhbmQgdGVzdCBpbXByb3ZlbWVudHMuCi0gVXBkYXRlIGJ1
aWxkIGVudmlyb25tZW50LgoKdjcuMC4xICgyMDI2LTExLTE5KQo9PT09PT09PT09PT09PT09PT09
CgotIFJlbW92ZSBwZXJjZW50LWVuY29kZWQgZG90LXNlZ21lbnRzIGluIGBgU3BsaXRSZXN1bHQu
Z2V0cGF0aCgpYGAuCi0gTWlub3IgcGVyZm9ybWFuY2UgaW1wcm92ZW1lbnRzLgotIFVwZGF0ZSBi
dWlsZCBlbnZpcm9ubWVudC4KCi0gQWRkIFVSSSBjbGFzc2lmaWNhdGlvbiBtZXRob2RzIGFuZCBm
dW5jdGlvbnMuCiAgb2JqZWN0cyBmcm9tIGBgU3BsaXRSZXN1bHQuZ2V0aG9zdCgpYGAgaW5zdGVh
ZC4KLSBBZGQgYGBTcGxpdFJlc3VsdC5nZXRxdWVyeWxpc3QoKWBgIGFuZAogIGBgU3BsaXRSZXN1
bHQuZ2V0cXVlcnlkaWN0KClgYC4KLS0tCiAuLi4ve3B5dGhvbjMtdXJpdG9vbHNfNy4wLjAuYmIg
PT4gcHl0aG9uMy11cml0b29sc183LjAuMy5iYn0gICAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3tweXRob24zLXVyaXRvb2xzXzcuMC4wLmJiID0+IHB5dGhvbjMtdXJpdG9vbHNf
Ny4wLjMuYmJ9ICg3OSUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhv
bi9weXRob24zLXVyaXRvb2xzXzcuMC4wLmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhv
bi9weXRob24zLXVyaXRvb2xzXzcuMC4zLmJiCnNpbWlsYXJpdHkgaW5kZXggNzklCnJlbmFtZSBm
cm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11cml0b29sc183LjAuMC5i
YgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXVyaXRvb2xz
XzcuMC4zLmJiCmluZGV4IGExOTk0OWM3MjEuLmUzMmQxMjYyMzAgMTAwNjQ0Ci0tLSBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11cml0b29sc183LjAuMC5iYgorKysgYi9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXJpdG9vbHNfNy4wLjMuYmIKQEAg
LTQsNyArNCw3IEBAIEhPTUVQQUdFID0gImh0dHBzOi8vZ2l0aHViLmNvbS90a2VtL3VyaXRvb2xz
LyIKIExJQ0VOU0UgPSAiTUlUIgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTtt
ZDU9MDc5OTMzZGZiYTM2ZWI2MGI1ZTM1MTJjYTBhYjYxYWUiCiAKLVNSQ19VUklbc2hhMjU2c3Vt
XSA9ICIxMTBiNzczZTNmOGZiYWViY2RjYmUxMzc3ZDA0ZTQxOGIxOTg1YWRmNjlkZWVjYTRlZDU2
OWYzZTMyOGNiZjQ4IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjRiMzU4MzM3NmEzYzA1MDAyOGZm
NjE4MTMwZjZkOWFhNWE0YTUzMzI2YTA2NDJjOWMxZGFkODUxZGQ4MmJmYjQiCiAKIGluaGVyaXQg
cHlwaSBweXRob25fc2V0dXB0b29sc19idWlsZF9tZXRhIHB0ZXN0LXB5dGhvbi1weXRlc3QKIAot
LSAKMi40Ny4xCgo=

--===============9044109448916509188==--

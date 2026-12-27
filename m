Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8576.1798348657972488603
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 21:17:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=PNMvCaSB;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=1NEerepy;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a2b5eed204-682136ad-c22b-491d-b17e-a20a070e4e0e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798348657;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=xWcw1eDHZX+qiOQRE0OabVTzptLK37QjTnywu2MecHk=;
	b=PNMvCaSBKH+c+N5o6ExvQ4VvrzZK9azZDVGoEB0VLF2IeyoRerLEZcbTAp74wp0a
	vxQOKmhP9ifxQBWaEuA6Tmic9OESTq3Ac24/pES62Ztbl6uItkS8yq9z0FpklvFV2Ra
	v4A6V4XhRlOpVX372OfoXCVlLsecdicMo6gsyjj0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798348657;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=xWcw1eDHZX+qiOQRE0OabVTzptLK37QjTnywu2MecHk=;
	b=1NEerepyUjXYwxU84Q/2V8SUlCw8CU73ranSAgjzIcMpOrYt7Lnxu1laEbUsRvQk
	pKDj/gm2tjqvMMHUS1Ol4V5dJuCSvosoQD53i5jCy9z7fDUPDA/Q5mtCSSmW+2aP5zd
	i6bVp3x0kwfVON/W8/sYPeGQshs8jZbbe1U/7kXA=
Content-Type: multipart/mixed; boundary="===============0829649849014737080=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Joshua Watt <JPEWhacker@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pycryptodome: upgrading to 4.8.1 SUCCEEDED
Message-ID: <010101a2b5eed204-682136ad-c22b-491d-b17e-a20a070e4e0e-000000@us-west-2.amazonses.com>
Date: Sun, 27 Dec 2026 05:17:37 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.27-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 05:17:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253697

--===============0829649849014737080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pycryptodome* to *4.8.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pycryptodome-upgrade-4.7.0-4.8.1.patch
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
From ac918b829f757323ed07e46a7503055f0b28a90e Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sun, 27 Dec 2026 05:17:30 +0000
Subject: [PATCH] python3-pycryptodome: upgrade 4.7.0 -> 4.8.1

4.8.1 (26 December 2026)

New features
------------

Resolved issues
---------------

4.8.0 (13 December 2026)

New features
------------

Resolved issues
---------------
---
 ...hon3-pycryptodome_4.7.0.bb => python3-pycryptodome_4.8.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pycryptodome_4.7.0.bb => python3-pycryptodome_4.8.1.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb b/meta/recipes-devtools/python/python3-pycryptodome_4.8.1.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb
rename to meta/recipes-devtools/python/python3-pycryptodome_4.8.1.bb
index c5692f42dd..77f01b889e 100644
--- a/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb
+++ b/meta/recipes-devtools/python/python3-pycryptodome_4.8.1.bb
@@ -31,6 +31,6 @@ FILES:${PN}-tests = " \
 BBCLASSEXTEND = "native nativesdk"
 inherit python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "64bca4827d2cd3aa068645da98195797283b0ff5a1a4171576539bb537ccda55"
+SRC_URI[sha256sum] = "693d42605003de166ce91f4b0eaf1d952a20e32f0c1f723e73913cc9b9410d3d"
 
 CVE_PRODUCT = "pycryptodome:pycryptodome"
-- 
2.47.1


--===============0829649849014737080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pycryptodome-changelog.txt"

4.8.1 (26 December 2026)

New features
------------

Resolved issues
---------------

4.8.0 (13 December 2026)

New features
------------

Resolved issues
---------------

--===============0829649849014737080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-tests: FILELIST: added "/usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/__pycache__/test_Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/__pycache__/test_Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/test_Ascon.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/__pycache__/test_composite.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/test_Ascon.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_export_openssh.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_import_Hybrid.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_import_Hybrid.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/test_composite.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_export_openssh.py"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses/src/mlkem-native -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.1.dist-info/licenses/src/mlkem-native, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses/src/mldsa-native -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.1.dist-info/licenses/src/mldsa-native, added "/usr/lib/python3.15/site-packages/Crypto/Hash/_ascon.abi3-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Crypto/Cipher/Ascon.py /usr/lib/python3.15/site-packages/Crypto/Signature/composit
 e.py /usr/lib/python3.15/site-packages/Crypto/Hash/AsconHash256.py /usr/lib/python3.15/site-packages/Crypto/Signature/__pycache__/composite.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconHash256.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/AsconCXOF128.py /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconCXOF128.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconXOF128.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Cipher/_raw_ascon.abi3-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Crypto/Hash/AsconXOF128.py /usr/lib/python3.15/site-packages/Crypto/Cipher/__pycache__/Ascon.cpython-315.pyc"
Changes to packages/x86-64-v3-poky-linux/python3-pycryptodome (sysroot):
  /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info moved to /usr/lib/python3.15/site-packages/pycryptodome-4.8.1.dist-info
  /usr/lib/python3.15/site-packages/Crypto/Cipher/Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/Cipher/__pycache__/Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Cipher/_raw_ascon.abi3-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/_ascon.abi3-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconCXOF128.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconHash256.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconXOF128.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconCXOF128.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconHash256.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconXOF128.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/__pycache__/test_Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/test_Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/__pycache__/test_Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/test_Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_export_openssh.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_import_Hybrid.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_export_openssh.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_import_Hybrid.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/__pycache__/test_composite.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/test_composite.py was added
  /usr/lib/python3.15/site-packages/Crypto/Signature/composite.py was added
  /usr/lib/python3.15/site-packages/Crypto/Signature/__pycache__/composite.cpython-315.pyc was added

--===============0829649849014737080==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pycryptodome-upgrade-4.7.0-4.8.1.patch"

RnJvbSBhYzkxOGI4MjlmNzU3MzIzZWQwN2U0NmE3NTAzMDU1ZjBiMjhhOTBlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFN1biwgMjcgRGVjIDIwMjYgMDU6MTc6MzAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXB5Y3J5cHRvZG9tZTogdXBncmFkZSA0LjcuMCAtPiA0LjguMQoKNC44LjEgKDI2IERl
Y2VtYmVyIDIwMjYpCgpOZXcgZmVhdHVyZXMKLS0tLS0tLS0tLS0tCgpSZXNvbHZlZCBpc3N1ZXMK
LS0tLS0tLS0tLS0tLS0tCgo0LjguMCAoMTMgRGVjZW1iZXIgMjAyNikKCk5ldyBmZWF0dXJlcwot
LS0tLS0tLS0tLS0KClJlc29sdmVkIGlzc3VlcwotLS0tLS0tLS0tLS0tLS0KLS0tCiAuLi5ob24z
LXB5Y3J5cHRvZG9tZV80LjcuMC5iYiA9PiBweXRob24zLXB5Y3J5cHRvZG9tZV80LjguMS5iYn0g
fCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJl
bmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLXB5Y3J5cHRvZG9tZV80
LjcuMC5iYiA9PiBweXRob24zLXB5Y3J5cHRvZG9tZV80LjguMS5iYn0gKDkxJSkKCmRpZmYgLS1n
aXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9kb21lXzQu
Ny4wLmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y3J5cHRvZG9t
ZV80LjguMS5iYgpzaW1pbGFyaXR5IGluZGV4IDkxJQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9kb21lXzQuNy4wLmJiCnJlbmFtZSB0byBt
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9kb21lXzQuOC4xLmJi
CmluZGV4IGM1NjkyZjQyZGQuLjc3ZjAxYjg4OWUgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1k
ZXZ0b29scy9weXRob24vcHl0aG9uMy1weWNyeXB0b2RvbWVfNC43LjAuYmIKKysrIGIvbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y3J5cHRvZG9tZV80LjguMS5iYgpAQCAt
MzEsNiArMzEsNiBAQCBGSUxFUzoke1BOfS10ZXN0cyA9ICIgXAogQkJDTEFTU0VYVEVORCA9ICJu
YXRpdmUgbmF0aXZlc2RrIgogaW5oZXJpdCBweXRob25fc2V0dXB0b29sc19idWlsZF9tZXRhCiAK
LVNSQ19VUklbc2hhMjU2c3VtXSA9ICI2NGJjYTQ4MjdkMmNkM2FhMDY4NjQ1ZGE5ODE5NTc5NzI4
M2IwZmY1YTFhNDE3MTU3NjUzOWJiNTM3Y2NkYTU1IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjY5
M2Q0MjYwNTAwM2RlMTY2Y2U5MWY0YjBlYWYxZDk1MmEyMGUzMmYwYzFmNzIzZTczOTEzY2M5Yjk0
MTBkM2QiCiAKIENWRV9QUk9EVUNUID0gInB5Y3J5cHRvZG9tZTpweWNyeXB0b2RvbWUiCi0tIAoy
LjQ3LjEKCg==

--===============0829649849014737080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pycryptodome: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/pycryptodome/pycryptodome-4.7.0.tar.gz" to "https://files.pythonhosted.org/packages/source/p/pycryptodome/pycryptodome-4.8.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-pycryptodome: PKGV changed from 4.7.0 [default] to 4.8.1 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome: PV changed from "4.7.0" to "4.8.1"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dbg: PKGSIZE changed from 5672000 to 5739184 (+1%)
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dbg: PKGV changed from 4.7.0 [default] to 4.8.1 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dbg: FILELIST: added "/usr/lib/python3.15/site-packages/Crypto/Cipher/.debug/_raw_ascon.abi3-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Crypto/Hash/.debug/_ascon.abi3-x86_64-linux-gnu.so"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dbg: PV changed from "4.7.0" to "4.8.1"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dev: PKGV changed from 4.7.0 [default] to 4.8.1 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dev: PV changed from "4.7.0" to "4.8.1"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-doc: PKGV changed from 4.7.0 [default] to 4.8.1 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-doc: PV changed from "4.7.0" to "4.8.1"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-locale: PKGV changed from 4.7.0 [default] to 4.8.1 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-locale: PV changed from "4.7.0" to "4.8.1"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-src: PKGSIZE changed from 1550553 to 1571599 (+1%)
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-src: PKGV changed from 4.7.0 [default] to 4.8.1 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-src: FILELIST: directory renamed /usr/src/debug/python3-pycryptodome/4.7.0/src/mlkem-native/src/fips202 -> /usr/src/debug/python3-pycryptodome/4.8.1/src/mlkem-native/src/fips202, directory renamed /usr/src/debug/python3-pycryptodome/4.7.0/src/mlkem-native/src -> /usr/src/debug/python3-pycryptodome/4.8.1/src/mlkem-native/src, directory renamed /usr/src/debug/python3-pycryptodome/4.7.0/src/mldsa-native/src -> /usr/src/debug/python3-pycryptodome/4.8.1/src/mldsa-native/src, directory renamed /usr/src/debug/python3-pycryptodome/4.7.0/src/mldsa-native/src/fips202 -> /usr/src/debug/python3-pycryptodome/4.8.1/src/mldsa-native/src/fips202, removed "/usr/src/debug/python3-pycryptodome/4.7.0/src/blake2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/blowfish_eks.c /usr/src/debug/python3-pycryptodome/4.7.0/src/aegis_simd.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ed25519.h /usr/src/debug/python3-pycryptodome/4.7.0/src/e
 c_nat_bmi2_adx.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ed25519.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_div.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_rows.c /usr/src/debug/python3-pycryptodome/4.7.0/src/cpuid.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_ct.h /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_prime.c /usr/src/debug/python3-pycryptodome/4.7.0/src/poly1305.c /usr/src/debug/python3-pycryptodome/4.7.0/src/salsa20_core.h /usr/src/debug/python3-pycryptodome/4.7.0/src/AES.c /usr/src/debug/python3-pycryptodome/4.7.0/src/DES.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_special.h /usr/src/debug/python3-pycryptodome/4.7.0/src/keccak.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_ctr.c /usr/src/debug/python3-pycryptodome/4.7.0/src/blake2b.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_nat.h /usr/src/debug/python3-pycryptodome/4.7.0/src/keccak_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mldsa_fips202.h /usr/src/debug
 /python3-pycryptodome/4.7.0/src/mlkem_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_nat.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mldsa_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_ofb.c /usr/src/debug/python3-pycryptodome/4.7.0/src/DES3.c /usr/src/debug/python3-pycryptodome/4.7.0/src/sha256_x8_avx2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_bmi2_adx.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mod25519.c /usr/src/debug/python3-pycryptodome/4.7.0/src/blowfish.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_mod.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_cfb.c /usr/src/debug/python3-pycryptodome/4.7.0/src/block_common.c /usr/src/debug/python3-pycryptodome/4.7.0/src/argon2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/des_tables.h /usr/src/debug/python3-pycryptodome/4.7.0/src/cast5.c /usr/src/debug/python3-pycryptodome/4.7.0/src/strxor.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_ecb.c /usr/src/debug/python3-pycryp
 todome/4.7.0/src/raw_ocb.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA256.c /usr/src/debug/python3-pycryptodome/4.7.0/src/siphash.h /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_common.c /usr/src/debug/python3-pycryptodome/4.7.0/src/common.h /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_common.h /usr/src/debug/python3-pycryptodome/4.7.0/src/endianess.h /usr/src/debug/python3-pycryptodome/4.7.0/src/hash_SHA2_template.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_nat_module.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ARC2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat.h /usr/src/debug/python3-pycryptodome/4.7.0/src/nat.c /usr/src/debug/python3-pycryptodome/4.7.0/src/slhdsa.c /usr/src/debug/python3-pycryptodome/4.7.0/src/curve448.h /usr/src/debug/python3-pycryptodome/4.7.0/src/curve25519.h /usr/src/debug/python3-pycryptodome/4.7.0/src/ghash_portable.c /usr/src/debug/python3-pycryptodome/4.7.0/src/curve25519.c /usr/src/debug/python3-pycryptodome/4.7.0/src/curve
 448.c /usr/src/debug/python3-pycryptodome/4.7.0/src/k12_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ed448.h /usr/src/debug/python3-pycryptodome/4.7.0/src/ed25519_table.h /usr/src/debug/python3-pycryptodome/4.7.0/src/slhdsa_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ed448.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mlkem.c /usr/src/debug/python3-pycryptodome/4.7.0/src/Salsa20_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mlkem_fips202.h /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA384.c /usr/src/debug/python3-pycryptodome/4.7.0/src/slhdsa_shani.c /usr/src/debug/python3-pycryptodome/4.7.0/src/argon2_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/hash_SHA2_compress_shani.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_field.h /usr/src/debug/python3-pycryptodome/4.7.0/src/Salsa20.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_xts.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA512.c /usr/src/debug/python3-pycryptodom
 e/4.7.0/src/pq_fips202.h /usr/src/debug/python3-pycryptodome/4.7.0/src/MD4.c /usr/src/debug/python3-pycryptodome/4.7.0/src/aegis_aesni.c /usr/src/debug/python3-pycryptodome/4.7.0/src/AESNI.c /usr/src/debug/python3-pycryptodome/4.7.0/src/MD2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/k12.c /usr/src/debug/python3-pycryptodome/4.7.0/src/scrypt.c /usr/src/debug/python3-pycryptodome/4.7.0/src/chacha20.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mldsa.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_cbc.c /usr/src/debug/python3-pycryptodome/4.7.0/src/keccak_x4_avx2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/blowfish_init.c /usr/src/debug/python3-pycryptodome/4.7.0/src/pkcs1_decode.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA224.c /usr/src/debug/python3-pycryptodome/4.7.0/src/aegis.h /usr/src/debug/python3-pycryptodome/4.7.0/src/ghash_clmul.c /usr/src/debug/python3-pycryptodome/4.7.0/src/aegis.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA256_shani.c /usr/src/d
 ebug/python3-pycryptodome/4.7.0/src/SHA224_shani.c /usr/src/debug/python3-pycryptodome/4.7.0/src/RIPEMD160.c /usr/src/debug/python3-pycryptodome/4.7.0/src/block_base.h /usr/src/debug/python3-pycryptodome/4.7.0/src/CAST.c /usr/src/debug/python3-pycryptodome/4.7.0/src/chacha20_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/aegis_portable.c /usr/src/debug/python3-pycryptodome/4.7.0/src/MD5.c /usr/src/debug/python3-pycryptodome/4.7.0/src/blake2s.c /usr/src/debug/python3-pycryptodome/4.7.0/src/hash_SHA2_compress_portable.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA1.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_gcd.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ARC4.c /usr/src/debug/python3-pycryptodome/4.7.0/src/base64.c", added "/usr/src/debug/python3-pycryptodome/4.8.1/src/siphash.h /usr/src/debug/python3-pycryptodome/4.8.1/src/aegis.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ec_nat_bmi2_adx.c /usr/src/debug/python3-pycryptodome/4.8.1/src/blowfish_init.c 
 /usr/src/debug/python3-pycryptodome/4.8.1/src/aegis.h /usr/src/debug/python3-pycryptodome/4.8.1/src/aegis_portable.c /usr/src/debug/python3-pycryptodome/4.8.1/src/hash_SHA2_compress_portable.c /usr/src/debug/python3-pycryptodome/4.8.1/src/SHA1.c /usr/src/debug/python3-pycryptodome/4.8.1/src/endianess.h /usr/src/debug/python3-pycryptodome/4.8.1/src/ec_special.h /usr/src/debug/python3-pycryptodome/4.8.1/src/argon2_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/poly1305.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ed25519.h /usr/src/debug/python3-pycryptodome/4.8.1/src/mldsa_fips202.h /usr/src/debug/python3-pycryptodome/4.8.1/src/mod25519.c /usr/src/debug/python3-pycryptodome/4.8.1/src/nat_prime.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ed25519.c /usr/src/debug/python3-pycryptodome/4.8.1/src/base64.c /usr/src/debug/python3-pycryptodome/4.8.1/src/blowfish.c /usr/src/debug/python3-pycryptodome/4.8.1/src/nat_ct.h /usr/src/debug/python3-pycryptodome/4.8.1/src/block_comm
 on.c /usr/src/debug/python3-pycryptodome/4.8.1/src/nat_bmi2_adx.c /usr/src/debug/python3-pycryptodome/4.8.1/src/nat_gcd.c /usr/src/debug/python3-pycryptodome/4.8.1/src/hash_SHA2_template.c /usr/src/debug/python3-pycryptodome/4.8.1/src/blowfish_eks.c /usr/src/debug/python3-pycryptodome/4.8.1/src/mldsa.c /usr/src/debug/python3-pycryptodome/4.8.1/src/des_tables.h /usr/src/debug/python3-pycryptodome/4.8.1/src/raw_ocb.c /usr/src/debug/python3-pycryptodome/4.8.1/src/sha256_x8_avx2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/raw_cfb.c /usr/src/debug/python3-pycryptodome/4.8.1/src/aegis_aesni.c /usr/src/debug/python3-pycryptodome/4.8.1/src/SHA256.c /usr/src/debug/python3-pycryptodome/4.8.1/src/Salsa20.c /usr/src/debug/python3-pycryptodome/4.8.1/src/keccak.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ec_common.h /usr/src/debug/python3-pycryptodome/4.8.1/src/ec_common.c /usr/src/debug/python3-pycryptodome/4.8.1/src/mlkem_fips202.h /usr/src/debug/python3-pycryptodome/4.8.1/src/ascon_aea
 d.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ascon_hash.c /usr/src/debug/python3-pycryptodome/4.8.1/src/salsa20_core.h /usr/src/debug/python3-pycryptodome/4.8.1/src/ARC2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/nat_div.c /usr/src/debug/python3-pycryptodome/4.8.1/src/block_base.h /usr/src/debug/python3-pycryptodome/4.8.1/src/AES.c /usr/src/debug/python3-pycryptodome/4.8.1/src/SHA224_shani.c /usr/src/debug/python3-pycryptodome/4.8.1/src/SHA256_shani.c /usr/src/debug/python3-pycryptodome/4.8.1/src/cast5.c /usr/src/debug/python3-pycryptodome/4.8.1/src/raw_ofb.c /usr/src/debug/python3-pycryptodome/4.8.1/src/argon2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/common.h /usr/src/debug/python3-pycryptodome/4.8.1/src/mldsa_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ec_nat.h /usr/src/debug/python3-pycryptodome/4.8.1/src/ec_nat.c /usr/src/debug/python3-pycryptodome/4.8.1/src/pq_fips202.h /usr/src/debug/python3-pycryptodome/4.8.1/src/slhdsa_avx2_bmi2.c /usr/src/debu
 g/python3-pycryptodome/4.8.1/src/pkcs1_decode.c /usr/src/debug/python3-pycryptodome/4.8.1/src/MD5.c /usr/src/debug/python3-pycryptodome/4.8.1/src/nat_mod.c /usr/src/debug/python3-pycryptodome/4.8.1/src/DES3.c /usr/src/debug/python3-pycryptodome/4.8.1/src/cpuid.c /usr/src/debug/python3-pycryptodome/4.8.1/src/mlkem.c /usr/src/debug/python3-pycryptodome/4.8.1/src/keccak_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/mlkem_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/chacha20_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/slhdsa_shani.c /usr/src/debug/python3-pycryptodome/4.8.1/src/blake2b.c /usr/src/debug/python3-pycryptodome/4.8.1/src/AESNI.c /usr/src/debug/python3-pycryptodome/4.8.1/src/SHA384.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ec_field.h /usr/src/debug/python3-pycryptodome/4.8.1/src/strxor.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ghash_clmul.c /usr/src/debug/python3-pycryptodome/4.8.1/src/CAST.c /usr/src/debug/python3-pycryptodo
 me/4.8.1/src/SHA224.c /usr/src/debug/python3-pycryptodome/4.8.1/src/Salsa20_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/keccak_x4_avx2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/blake2s.c /usr/src/debug/python3-pycryptodome/4.8.1/src/raw_cbc.c /usr/src/debug/python3-pycryptodome/4.8.1/src/SHA512.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ed25519_table.h /usr/src/debug/python3-pycryptodome/4.8.1/src/ec_nat_module.c /usr/src/debug/python3-pycryptodome/4.8.1/src/k12_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ascon.h /usr/src/debug/python3-pycryptodome/4.8.1/src/hash_SHA2_compress_shani.c /usr/src/debug/python3-pycryptodome/4.8.1/src/MD2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/k12.c /usr/src/debug/python3-pycryptodome/4.8.1/src/MD4.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ARC4.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ghash_portable.c /usr/src/debug/python3-pycryptodome/4.8.1/src/aegis_simd.c /usr/src/debug/python3-pycryptodome
 /4.8.1/src/curve448.c /usr/src/debug/python3-pycryptodome/4.8.1/src/curve448.h /usr/src/debug/python3-pycryptodome/4.8.1/src/ed448.c /usr/src/debug/python3-pycryptodome/4.8.1/src/raw_ecb.c /usr/src/debug/python3-pycryptodome/4.8.1/src/ed448.h /usr/src/debug/python3-pycryptodome/4.8.1/src/RIPEMD160.c /usr/src/debug/python3-pycryptodome/4.8.1/src/curve25519.c /usr/src/debug/python3-pycryptodome/4.8.1/src/curve25519.h /usr/src/debug/python3-pycryptodome/4.8.1/src/nat_rows.c /usr/src/debug/python3-pycryptodome/4.8.1/src/nat.h /usr/src/debug/python3-pycryptodome/4.8.1/src/blake2.c /usr/src/debug/python3-pycryptodome/4.8.1/src/chacha20.c /usr/src/debug/python3-pycryptodome/4.8.1/src/nat.c /usr/src/debug/python3-pycryptodome/4.8.1/src/scrypt.c /usr/src/debug/python3-pycryptodome/4.8.1/src/raw_ctr.c /usr/src/debug/python3-pycryptodome/4.8.1/src/slhdsa.c /usr/src/debug/python3-pycryptodome/4.8.1/src/DES.c /usr/src/debug/python3-pycryptodome/4.8.1/src/raw_xts.c"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-src: PV changed from "4.7.0" to "4.8.1"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-staticdev: PKGV changed from 4.7.0 [default] to 4.8.1 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-staticdev: PV changed from "4.7.0" to "4.8.1"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-tests: PKGSIZE changed from 4673667 to 5116560 (+9%)
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-tests: PKGV changed from 4.7.0 [default] to 4.8.1 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-tests: FILELIST: added "/usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/__pycache__/test_composite.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/test_Ascon.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/__pycache__/test_Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_import_Hybrid.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_import_Hybrid.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/test_composite.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_export_openssh.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/__pycache__/test_Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_export_openssh.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/test_Ascon.py"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-tests: PV changed from "4.7.0" to "4.8.1"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome: PKGSIZE changed from 5103704 to 5401224 (+6%)
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome: PKGV changed from 4.7.0 [default] to 4.8.1 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses/src/mldsa-native -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.1.dist-info/licenses/src/mldsa-native, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses/src/mlkem-native -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.1.dist-info/licenses/src/mlkem-native, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.1.dist-info, added "/usr/lib/python3.15/site-packages/Crypto/Hash/AsconHash256.py /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconXOF128.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Signa
 ture/__pycache__/composite.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/_ascon.abi3-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Crypto/Signature/composite.py /usr/lib/python3.15/site-packages/Crypto/Hash/AsconXOF128.py /usr/lib/python3.15/site-packages/Crypto/Cipher/_raw_ascon.abi3-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Crypto/Cipher/Ascon.py /usr/lib/python3.15/site-packages/Crypto/Hash/AsconCXOF128.py /usr/lib/python3.15/site-packages/Crypto/Cipher/__pycache__/Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconHash256.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconCXOF128.cpython-315.pyc"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome: PV changed from "4.7.0" to "4.8.1"
Changes to packages/x86-64-v3-poky-linux/python3-pycryptodome (sysroot):
  /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info moved to /usr/lib/python3.15/site-packages/pycryptodome-4.8.1.dist-info
  /usr/lib/python3.15/site-packages/Crypto/Cipher/Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/Cipher/__pycache__/Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Cipher/_raw_ascon.abi3-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/_ascon.abi3-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconCXOF128.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconHash256.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconXOF128.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconCXOF128.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconHash256.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconXOF128.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/__pycache__/test_Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/test_Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/__pycache__/test_Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/test_Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_export_openssh.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_import_Hybrid.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_export_openssh.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_import_Hybrid.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/__pycache__/test_composite.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/test_composite.py was added
  /usr/lib/python3.15/site-packages/Crypto/Signature/composite.py was added
  /usr/lib/python3.15/site-packages/Crypto/Signature/__pycache__/composite.cpython-315.pyc was added

--===============0829649849014737080==--

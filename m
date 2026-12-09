Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4039.1796795601237641190
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:53:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=RlOpwttu;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Qplr2O/0;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a2595d0dca-e942cff8-1c83-4784-843c-24dc064ddeef-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796795600;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=JZice4OdvvkWhCmTPrA3z33u3NmLBvKCe1hGe1bOzoY=;
	b=RlOpwttuK3mtey1E7C7fbYPZaDGEsfnmzMHXbd58NBtZAxJpw8/TsW8UAXX2s/ID
	1LYCOFODOI6M9v+ztpAanpj+NTb+t/I4a2ll0D2M3DeScj1YSczvo83fi3aooGaOKJ9
	J6/2x/IoFTEYVQnEZsHN9WLBkyV+YvVpOQyIIziM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796795600;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=JZice4OdvvkWhCmTPrA3z33u3NmLBvKCe1hGe1bOzoY=;
	b=Qplr2O/0ju+H0bscgMwIzICjfehnEXY+KE/EAs8t7GwN9cqvLPnlVlu7xnwrvGYQ
	nto5NIbxWw1ys6WStjbZvdS4TsgdfKlhq+3VbdU9db0dNGC0WUcGbGzH64w9Ndg/7dZ
	3ZvSOtTQHxq6hJwZxGTxiO1cJm9W6h5bO2xN+QQ0=
Content-Type: multipart/mixed; boundary="===============8015126742152423888=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libksba: upgrading to 1.9.2 SUCCEEDED
Message-ID: <010101a2595d0dca-e942cff8-1c83-4784-843c-24dc064ddeef-000000@us-west-2.amazonses.com>
Date: Wed, 9 Dec 2026 05:53:20 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:53:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252338

--===============8015126742152423888==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libksba* to *1.9.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libksba-upgrade-1.8.1-1.9.2.patch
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
From 0422359d5cab80fc513195d84bce0d88bb5924ae Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 9 Dec 2026 05:53:11 +0000
Subject: [PATCH] libksba: upgrade 1.8.1 -> 1.9.2

Release 1.9.2.
Reject CRLs with an empty revokedCertificates sequence.
Propagate an error of _ksba_asntime_to_iso correctly.
Fix possible _ksba_asntime_to_iso out-of-bounds read.
Fix _ksba_asntime_to_iso for GeneralizedTime.
Release 1.9.1.
w32: Fix debug format strings.  Fix typo in libksba.def.
Release 1.9.0.
Add support to create a composite ML-KEM certificate.
Add a sample certificate for Composite ML-KEM.
Add flags to Ed25519 and Curve25519 public keys.
Fix append_ucs2_value.
Support writing composite ML-KEM enrypted data.
Make the new DN parser usable for non-standalone DNs.
Improve the DN parser.
New function ksba_parser_get_tag.
Minor code refactoring for the DN parser.
Fix getting composite ML-KEM keyinfo.
Fix an assertion failure in parsing an OCSP response.
New function ksba_cms_verbosity.
New API ksba_cms_get_recp_ident and support composite ML-KEM.
Add new helper functions and replace some code.
New set of public functions to parse DER data.
Allow ML-DSA CMS signature creation.
Add support ML-DSA as specified by RFC-9881.
Fix _ksba_asn_expand_tree with cache table.
Fix cleanup with release_ocsp_extensions.
Fix attribute to string for UCS4 and UCS2.
Fix attribute to string OOB for UCS2 and UCS4.
Fix attribute to string for UCS2 and UCS4 for a space at the end.
Fix attribute to string for escaping a space at the end.
build: Use @FGREP@ by configure for ksba-config.
---
 .../libksba/libksba/ksba-add-pkgconfig-support.patch            | 2 +-
 .../libksba/{libksba_1.8.1.bb => libksba_1.9.2.bb}              | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-support/libksba/{libksba_1.8.1.bb => libksba_1.9.2.bb} (95%)

diff --git a/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch b/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
index 1ba19e5c75..67c864c101 100644
--- a/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
+++ b/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
@@ -1,4 +1,4 @@
-From 1d1feec71e364aba1fe9e2608f422e8970bd9e9e Mon Sep 17 00:00:00 2001
+From 96ffe612adf8a4c632a9bf83b33db9a5b938b4f4 Mon Sep 17 00:00:00 2001
 From: Chen Qi <Qi.Chen@windriver.com>
 Date: Mon, 3 Dec 2012 18:17:31 +0800
 Subject: [PATCH] libksba: add pkgconfig support
diff --git a/meta/recipes-support/libksba/libksba_1.8.1.bb b/meta/recipes-support/libksba/libksba_1.9.2.bb
similarity index 95%
rename from meta/recipes-support/libksba/libksba_1.8.1.bb
rename to meta/recipes-support/libksba/libksba_1.9.2.bb
index ce08fe4426..bf5084be95 100644
--- a/meta/recipes-support/libksba/libksba_1.8.1.bb
+++ b/meta/recipes-support/libksba/libksba_1.9.2.bb
@@ -28,7 +28,7 @@ SRC_URI = "${GNUPG_MIRROR}/${BPN}/${BPN}-${PV}.tar.bz2 \
            file://run-ptest \
            "
 
-SRC_URI[sha256sum] = "c2f84393011827219ae117131dba8e7684c2bed0961eed11b0642c2acba440b5"
+SRC_URI[sha256sum] = "c7e7cf0fa8c556bcd80758bf2dc842bc023fd07461ea684789029db4252c1122"
 
 do_configure:prepend () {
 	# Else these could be used in preference to those in aclocal-copy
-- 
2.47.1


--===============8015126742152423888==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libksba/libksba-dev: PKGSIZE changed from 34015 to 37672 (+11%)
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: FILELIST: added "/usr/lib/libksba/ptest/tests/samples/mldsa65-rfc9881.crt /usr/lib/libksba/ptest/tests/samples/mlkem768-np256.crt /usr/lib/libksba/ptest/tests/samples/mlkem768-np256.pkcs8 /usr/lib/libksba/ptest/tests/samples/mldsa87-rfc9881.crt"
packages/x86-64-v3-poky-linux/libksba/libksba: FILELIST: removed "/usr/lib/libksba.so.8.16.1", added "/usr/lib/libksba.so.8.17.2"
Changes to packages/x86-64-v3-poky-linux/libksba (sysroot):
  /usr/lib/libksba.so.8 changed symlink target from libksba.so.8.16.1 to libksba.so.8.17.2
  /usr/lib/libksba.so changed symlink target from libksba.so.8.16.1 to libksba.so.8.17.2
  /usr/lib/libksba.so.8.16.1 moved to /usr/lib/libksba.so.8.17.2

--===============8015126742152423888==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libksba: SRC_URI changed from "https://www.gnupg.org/ftp/gcrypt/libksba/libksba-1.8.1.tar.bz2 file://ksba-add-pkgconfig-support.patch file://run-ptest" to "https://www.gnupg.org/ftp/gcrypt/libksba/libksba-1.9.2.tar.bz2 file://ksba-add-pkgconfig-support.patch file://run-ptest"
packages/x86-64-v3-poky-linux/libksba: PKGV changed from 1.8.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba: PV changed from "1.8.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: PKGV changed from 1.8.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: PKGSIZE changed from 1461472 to 1575584 (+8%)
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: PV changed from "1.8.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: FILELIST: removed "/usr/lib/.debug/libksba.so.8.16.1", added "/usr/lib/.debug/libksba.so.8.17.2"
packages/x86-64-v3-poky-linux/libksba/libksba-dev: PKGV changed from 1.8.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-dev: PKGSIZE changed from 34015 to 37672 (+11%)
packages/x86-64-v3-poky-linux/libksba/libksba-dev: PV changed from "1.8.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-doc: PKGV changed from 1.8.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-doc: PKGSIZE changed from 86622 to 87121 (+1%)
packages/x86-64-v3-poky-linux/libksba/libksba-doc: PV changed from "1.8.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-locale: PKGV changed from 1.8.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-locale: PV changed from "1.8.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: PKGV changed from 1.8.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: PKGSIZE changed from 225155 to 247488 (+10%)
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: PV changed from "1.8.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: FILELIST: added "/usr/lib/libksba/ptest/tests/samples/mldsa65-rfc9881.crt /usr/lib/libksba/ptest/tests/samples/mldsa87-rfc9881.crt /usr/lib/libksba/ptest/tests/samples/mlkem768-np256.pkcs8 /usr/lib/libksba/ptest/tests/samples/mlkem768-np256.crt"
packages/x86-64-v3-poky-linux/libksba/libksba-src: PKGV changed from 1.8.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-src: PKGSIZE changed from 1013977 to 1092909 (+8%)
packages/x86-64-v3-poky-linux/libksba/libksba-src: PV changed from "1.8.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba-src: FILELIST: directory renamed /usr/src/debug/libksba/1.8.1/tests -> /usr/src/debug/libksba/1.9.2/tests, removed "/usr/src/debug/libksba/1.8.1/src/keyinfo.h /usr/src/debug/libksba/1.8.1/src/certreq.h /usr/src/debug/libksba/1.8.1/src/convert.h /usr/src/debug/libksba/1.8.1/src/ksba.h /usr/src/debug/libksba/1.8.1/src/ber-decoder.h /usr/src/debug/libksba/1.8.1/src/certreq.c /usr/src/debug/libksba/1.8.1/src/der-encoder.h /usr/src/debug/libksba/1.8.1/src/keyinfo.c /usr/src/debug/libksba/1.8.1/src/reader.h /usr/src/debug/libksba/1.8.1/src/ber-decoder.c /usr/src/debug/libksba/1.8.1/src/der-encoder.c /usr/src/debug/libksba/1.8.1/src/reader.c /usr/src/debug/libksba/1.8.1/src/version.c /usr/src/debug/libksba/1.8.1/src/asn1-func.h /usr/src/debug/libksba/1.8.1/src/writer.c /usr/src/debug/libksba/1.8.1/src/util.h /usr/src/debug/libksba/1.8.1/src/util.c /usr/src/debug/libksba/1.8.1/src/asn1-func.c /usr/src/debug/libksba/1.8.1/src/writer.h /usr/src/deb
 ug/libksba/1.8.1/src/dn.c /usr/src/debug/libksba/1.8.1/src/asn1-tables.c /usr/src/debug/libksba/1.8.1/src/stringbuf.h /usr/src/debug/libksba/1.8.1/src/asn1-func2.c /usr/src/debug/libksba/1.8.1/src/time.c /usr/src/debug/libksba/1.8.1/src/cms-parser.c /usr/src/debug/libksba/1.8.1/src/crl.h /usr/src/debug/libksba/1.8.1/src/name.c /usr/src/debug/libksba/1.8.1/src/asn1-parse.c /usr/src/debug/libksba/1.8.1/src/asn1-constants.h /usr/src/debug/libksba/1.8.1/src/crl.c /usr/src/debug/libksba/1.8.1/src/sexp-parse.h /usr/src/debug/libksba/1.8.1/src/visibility.c /usr/src/debug/libksba/1.8.1/src/der-builder.h /usr/src/debug/libksba/1.8.1/src/cms.h /usr/src/debug/libksba/1.8.1/src/ber-help.c /usr/src/debug/libksba/1.8.1/src/oid.c /usr/src/debug/libksba/1.8.1/src/ber-help.h /usr/src/debug/libksba/1.8.1/src/cms.c /usr/src/debug/libksba/1.8.1/src/der-builder.c /usr/src/debug/libksba/1.8.1/src/ocsp.h /usr/src/debug/libksba/1.8.1/src/cert.c /usr/src/debug/libksba/1.8.1/src/ocsp.c /usr/src/debug/libksba
 /1.8.1/src/cert.h", added "/usr/src/debug/libksba/1.9.2/src/ksba.h /usr/src/debug/libksba/1.9.2/src/certreq.h /usr/src/debug/libksba/1.9.2/src/convert.h /usr/src/debug/libksba/1.9.2/src/keyinfo.h /usr/src/debug/libksba/1.9.2/src/ber-decoder.h /usr/src/debug/libksba/1.9.2/src/certreq.c /usr/src/debug/libksba/1.9.2/src/der-encoder.h /usr/src/debug/libksba/1.9.2/src/keyinfo.c /usr/src/debug/libksba/1.9.2/src/reader.h /usr/src/debug/libksba/1.9.2/src/ber-decoder.c /usr/src/debug/libksba/1.9.2/src/der-encoder.c /usr/src/debug/libksba/1.9.2/src/reader.c /usr/src/debug/libksba/1.9.2/src/version.c /usr/src/debug/libksba/1.9.2/src/asn1-func.h /usr/src/debug/libksba/1.9.2/src/writer.c /usr/src/debug/libksba/1.9.2/src/util.h /usr/src/debug/libksba/1.9.2/src/util.c /usr/src/debug/libksba/1.9.2/src/asn1-func.c /usr/src/debug/libksba/1.9.2/src/der-builder.h /usr/src/debug/libksba/1.9.2/src/dn.c /usr/src/debug/libksba/1.9.2/src/asn1-tables.c /usr/src/debug/libksba/1.9.2/src/stringbuf.h /usr/src/de
 bug/libksba/1.9.2/src/asn1-func2.c /usr/src/debug/libksba/1.9.2/src/time.c /usr/src/debug/libksba/1.9.2/src/cms-parser.c /usr/src/debug/libksba/1.9.2/src/crl.h /usr/src/debug/libksba/1.9.2/src/der-parser.c /usr/src/debug/libksba/1.9.2/src/name.c /usr/src/debug/libksba/1.9.2/src/asn1-parse.c /usr/src/debug/libksba/1.9.2/src/asn1-constants.h /usr/src/debug/libksba/1.9.2/src/crl.c /usr/src/debug/libksba/1.9.2/src/der-parser.h /usr/src/debug/libksba/1.9.2/src/sexp-parse.h /usr/src/debug/libksba/1.9.2/src/visibility.c /usr/src/debug/libksba/1.9.2/src/writer.h /usr/src/debug/libksba/1.9.2/src/cms.h /usr/src/debug/libksba/1.9.2/src/ber-help.c /usr/src/debug/libksba/1.9.2/src/oid.c /usr/src/debug/libksba/1.9.2/src/ber-help.h /usr/src/debug/libksba/1.9.2/src/cms.c /usr/src/debug/libksba/1.9.2/src/der-builder.c /usr/src/debug/libksba/1.9.2/src/ocsp.h /usr/src/debug/libksba/1.9.2/src/cert.c /usr/src/debug/libksba/1.9.2/src/ocsp.c /usr/src/debug/libksba/1.9.2/src/cert.h"
packages/x86-64-v3-poky-linux/libksba/libksba-staticdev: PKGV changed from 1.8.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-staticdev: PV changed from "1.8.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba: PKGV changed from 1.8.1 [default] to 1.9.2 [default]
packages/x86-64-v3-poky-linux/libksba/libksba: PKGSIZE changed from 317529 to 346201 (+9%)
packages/x86-64-v3-poky-linux/libksba/libksba: PV changed from "1.8.1" to "1.9.2"
packages/x86-64-v3-poky-linux/libksba/libksba: FILELIST: removed "/usr/lib/libksba.so.8.16.1", added "/usr/lib/libksba.so.8.17.2"
Changes to packages/x86-64-v3-poky-linux/libksba (sysroot):
  /usr/lib/libksba.so.8 changed symlink target from libksba.so.8.16.1 to libksba.so.8.17.2
  /usr/lib/libksba.so changed symlink target from libksba.so.8.16.1 to libksba.so.8.17.2
  /usr/lib/libksba.so.8.16.1 moved to /usr/lib/libksba.so.8.17.2

--===============8015126742152423888==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libksba-upgrade-1.8.1-1.9.2.patch"

RnJvbSAwNDIyMzU5ZDVjYWI4MGZjNTEzMTk1ZDg0YmNlMGQ4OGJiNTkyNGFlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgOSBEZWMgMjAyNiAwNTo1MzoxMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YmtzYmE6IHVwZ3JhZGUgMS44LjEgLT4gMS45LjIKClJlbGVhc2UgMS45LjIuClJlamVjdCBDUkxz
IHdpdGggYW4gZW1wdHkgcmV2b2tlZENlcnRpZmljYXRlcyBzZXF1ZW5jZS4KUHJvcGFnYXRlIGFu
IGVycm9yIG9mIF9rc2JhX2FzbnRpbWVfdG9faXNvIGNvcnJlY3RseS4KRml4IHBvc3NpYmxlIF9r
c2JhX2FzbnRpbWVfdG9faXNvIG91dC1vZi1ib3VuZHMgcmVhZC4KRml4IF9rc2JhX2FzbnRpbWVf
dG9faXNvIGZvciBHZW5lcmFsaXplZFRpbWUuClJlbGVhc2UgMS45LjEuCnczMjogRml4IGRlYnVn
IGZvcm1hdCBzdHJpbmdzLiAgRml4IHR5cG8gaW4gbGlia3NiYS5kZWYuClJlbGVhc2UgMS45LjAu
CkFkZCBzdXBwb3J0IHRvIGNyZWF0ZSBhIGNvbXBvc2l0ZSBNTC1LRU0gY2VydGlmaWNhdGUuCkFk
ZCBhIHNhbXBsZSBjZXJ0aWZpY2F0ZSBmb3IgQ29tcG9zaXRlIE1MLUtFTS4KQWRkIGZsYWdzIHRv
IEVkMjU1MTkgYW5kIEN1cnZlMjU1MTkgcHVibGljIGtleXMuCkZpeCBhcHBlbmRfdWNzMl92YWx1
ZS4KU3VwcG9ydCB3cml0aW5nIGNvbXBvc2l0ZSBNTC1LRU0gZW5yeXB0ZWQgZGF0YS4KTWFrZSB0
aGUgbmV3IEROIHBhcnNlciB1c2FibGUgZm9yIG5vbi1zdGFuZGFsb25lIEROcy4KSW1wcm92ZSB0
aGUgRE4gcGFyc2VyLgpOZXcgZnVuY3Rpb24ga3NiYV9wYXJzZXJfZ2V0X3RhZy4KTWlub3IgY29k
ZSByZWZhY3RvcmluZyBmb3IgdGhlIEROIHBhcnNlci4KRml4IGdldHRpbmcgY29tcG9zaXRlIE1M
LUtFTSBrZXlpbmZvLgpGaXggYW4gYXNzZXJ0aW9uIGZhaWx1cmUgaW4gcGFyc2luZyBhbiBPQ1NQ
IHJlc3BvbnNlLgpOZXcgZnVuY3Rpb24ga3NiYV9jbXNfdmVyYm9zaXR5LgpOZXcgQVBJIGtzYmFf
Y21zX2dldF9yZWNwX2lkZW50IGFuZCBzdXBwb3J0IGNvbXBvc2l0ZSBNTC1LRU0uCkFkZCBuZXcg
aGVscGVyIGZ1bmN0aW9ucyBhbmQgcmVwbGFjZSBzb21lIGNvZGUuCk5ldyBzZXQgb2YgcHVibGlj
IGZ1bmN0aW9ucyB0byBwYXJzZSBERVIgZGF0YS4KQWxsb3cgTUwtRFNBIENNUyBzaWduYXR1cmUg
Y3JlYXRpb24uCkFkZCBzdXBwb3J0IE1MLURTQSBhcyBzcGVjaWZpZWQgYnkgUkZDLTk4ODEuCkZp
eCBfa3NiYV9hc25fZXhwYW5kX3RyZWUgd2l0aCBjYWNoZSB0YWJsZS4KRml4IGNsZWFudXAgd2l0
aCByZWxlYXNlX29jc3BfZXh0ZW5zaW9ucy4KRml4IGF0dHJpYnV0ZSB0byBzdHJpbmcgZm9yIFVD
UzQgYW5kIFVDUzIuCkZpeCBhdHRyaWJ1dGUgdG8gc3RyaW5nIE9PQiBmb3IgVUNTMiBhbmQgVUNT
NC4KRml4IGF0dHJpYnV0ZSB0byBzdHJpbmcgZm9yIFVDUzIgYW5kIFVDUzQgZm9yIGEgc3BhY2Ug
YXQgdGhlIGVuZC4KRml4IGF0dHJpYnV0ZSB0byBzdHJpbmcgZm9yIGVzY2FwaW5nIGEgc3BhY2Ug
YXQgdGhlIGVuZC4KYnVpbGQ6IFVzZSBARkdSRVBAIGJ5IGNvbmZpZ3VyZSBmb3Iga3NiYS1jb25m
aWcuCi0tLQogLi4uL2xpYmtzYmEvbGlia3NiYS9rc2JhLWFkZC1wa2djb25maWctc3VwcG9ydC5w
YXRjaCAgICAgICAgICAgIHwgMiArLQogLi4uL2xpYmtzYmEve2xpYmtzYmFfMS44LjEuYmIgPT4g
bGlia3NiYV8xLjkuMi5iYn0gICAgICAgICAgICAgIHwgMiArLQogMiBmaWxlcyBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLXN1cHBv
cnQvbGlia3NiYS97bGlia3NiYV8xLjguMS5iYiA9PiBsaWJrc2JhXzEuOS4yLmJifSAoOTUlKQoK
ZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtzYmEvbGlia3NiYS9rc2JhLWFk
ZC1wa2djb25maWctc3VwcG9ydC5wYXRjaCBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtzYmEv
bGlia3NiYS9rc2JhLWFkZC1wa2djb25maWctc3VwcG9ydC5wYXRjaAppbmRleCAxYmExOWU1Yzc1
Li42N2M4NjRjMTAxIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJrc2JhL2xp
YmtzYmEva3NiYS1hZGQtcGtnY29uZmlnLXN1cHBvcnQucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVz
LXN1cHBvcnQvbGlia3NiYS9saWJrc2JhL2tzYmEtYWRkLXBrZ2NvbmZpZy1zdXBwb3J0LnBhdGNo
CkBAIC0xLDQgKzEsNCBAQAotRnJvbSAxZDFmZWVjNzFlMzY0YWJhMWZlOWUyNjA4ZjQyMmU4OTcw
YmQ5ZTllIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA5NmZmZTYxMmFkZjhhNGM2MzJh
OWJmODNiMzNkYjlhNWI5MzhiNGY0IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogQ2hl
biBRaSA8UWkuQ2hlbkB3aW5kcml2ZXIuY29tPgogRGF0ZTogTW9uLCAzIERlYyAyMDEyIDE4OjE3
OjMxICswODAwCiBTdWJqZWN0OiBbUEFUQ0hdIGxpYmtzYmE6IGFkZCBwa2djb25maWcgc3VwcG9y
dApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlia3NiYS9saWJrc2JhXzEuOC4x
LmJiIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlia3NiYS9saWJrc2JhXzEuOS4yLmJiCnNpbWls
YXJpdHkgaW5kZXggOTUlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtzYmEv
bGlia3NiYV8xLjguMS5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlia3NiYS9s
aWJrc2JhXzEuOS4yLmJiCmluZGV4IGNlMDhmZTQ0MjYuLmJmNTA4NGJlOTUgMTAwNjQ0Ci0tLSBh
L21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtzYmEvbGlia3NiYV8xLjguMS5iYgorKysgYi9tZXRh
L3JlY2lwZXMtc3VwcG9ydC9saWJrc2JhL2xpYmtzYmFfMS45LjIuYmIKQEAgLTI4LDcgKzI4LDcg
QEAgU1JDX1VSSSA9ICIke0dOVVBHX01JUlJPUn0vJHtCUE59LyR7QlBOfS0ke1BWfS50YXIuYnoy
IFwKICAgICAgICAgICAgZmlsZTovL3J1bi1wdGVzdCBcCiAgICAgICAgICAgICIKIAotU1JDX1VS
SVtzaGEyNTZzdW1dID0gImMyZjg0MzkzMDExODI3MjE5YWUxMTcxMzFkYmE4ZTc2ODRjMmJlZDA5
NjFlZWQxMWIwNjQyYzJhY2JhNDQwYjUiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiYzdlN2NmMGZh
OGM1NTZiY2Q4MDc1OGJmMmRjODQyYmMwMjNmZDA3NDYxZWE2ODQ3ODkwMjlkYjQyNTJjMTEyMiIK
IAogZG9fY29uZmlndXJlOnByZXBlbmQgKCkgewogCSMgRWxzZSB0aGVzZSBjb3VsZCBiZSB1c2Vk
IGluIHByZWZlcmVuY2UgdG8gdGhvc2UgaW4gYWNsb2NhbC1jb3B5Ci0tIAoyLjQ3LjEKCg==

--===============8015126742152423888==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libksba-changelog.txt"

Release 1.9.2.
Reject CRLs with an empty revokedCertificates sequence.
Propagate an error of _ksba_asntime_to_iso correctly.
Fix possible _ksba_asntime_to_iso out-of-bounds read.
Fix _ksba_asntime_to_iso for GeneralizedTime.
Release 1.9.1.
w32: Fix debug format strings.  Fix typo in libksba.def.
Release 1.9.0.
Add support to create a composite ML-KEM certificate.
Add a sample certificate for Composite ML-KEM.
Add flags to Ed25519 and Curve25519 public keys.
Fix append_ucs2_value.
Support writing composite ML-KEM enrypted data.
Make the new DN parser usable for non-standalone DNs.
Improve the DN parser.
New function ksba_parser_get_tag.
Minor code refactoring for the DN parser.
Fix getting composite ML-KEM keyinfo.
Fix an assertion failure in parsing an OCSP response.
New function ksba_cms_verbosity.
New API ksba_cms_get_recp_ident and support composite ML-KEM.
Add new helper functions and replace some code.
New set of public functions to parse DER data.
Allow ML-DSA CMS signature creation.
Add support ML-DSA as specified by RFC-9881.
Fix _ksba_asn_expand_tree with cache table.
Fix cleanup with release_ocsp_extensions.
Fix attribute to string for UCS4 and UCS2.
Fix attribute to string OOB for UCS2 and UCS4.
Fix attribute to string for UCS2 and UCS4 for a space at the end.
Fix attribute to string for escaping a space at the end.
build: Use @FGREP@ by configure for ksba-config.

--===============8015126742152423888==--

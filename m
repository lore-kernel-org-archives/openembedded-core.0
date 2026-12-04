Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3057.1796407240232137063
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=eVHJts0v;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=PezC0n7u;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a242376277-29dfb7bf-4f79-44e4-91e0-e6f86e9445e0-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407255;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=XYKkUfwvDYsAbVUiBzbv3wvRxQYDFDsOO3gUsHB2T2o=;
	b=eVHJts0vUDZF4Y9pSkET9w4GBZSe/OCDFbB7oADfg37KNXqP3/4KaSxbOJ3ryyoK
	BFCWxvR7N/oGTbsY5hhm7OWX+30TttPSm0Iez6UHk2KKkAXCrZa0H/edcWJVoCE+gVC
	sBXu5U2iaTxUoC4ISv+OxtmO6pEi3C71zUR8mGY0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407255;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=XYKkUfwvDYsAbVUiBzbv3wvRxQYDFDsOO3gUsHB2T2o=;
	b=PezC0n7u6z2zUlxZZm9ayxuJtDmM+z3y+xpaByhxdyULBSZuv4foOc9fUnpr53og
	cMoiR2PZl6jlhwVi7YUenv4ghPM0iNvWaW8ub0torEwEAB0lRp1qu5FCwYDnSWhi491
	jC8qrK8PO+09Y7yQiu8pU4f+A/2Witm40X54fHow=
Content-Type: multipart/mixed; boundary="===============8145371140299797283=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libksba: upgrading to 1.9.1 SUCCEEDED
Message-ID: <010101a242376277-29dfb7bf-4f79-44e4-91e0-e6f86e9445e0-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:55 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252086

--===============8145371140299797283==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libksba* to *1.9.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libksba-upgrade-1.8.1-1.9.1.patch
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
From 3b49b0873e62726ffc832a0d4e076189d809414d Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 17:57:02 +0000
Subject: [PATCH] libksba: upgrade 1.8.1 -> 1.9.1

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
 .../libksba/{libksba_1.8.1.bb => libksba_1.9.1.bb}              | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-support/libksba/{libksba_1.8.1.bb => libksba_1.9.1.bb} (95%)

diff --git a/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch b/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
index 1ba19e5c75..2cd8effe76 100644
--- a/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
+++ b/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
@@ -1,4 +1,4 @@
-From 1d1feec71e364aba1fe9e2608f422e8970bd9e9e Mon Sep 17 00:00:00 2001
+From 68044b8c19b4ce165d832f4cba2303e2206b01a9 Mon Sep 17 00:00:00 2001
 From: Chen Qi <Qi.Chen@windriver.com>
 Date: Mon, 3 Dec 2012 18:17:31 +0800
 Subject: [PATCH] libksba: add pkgconfig support
diff --git a/meta/recipes-support/libksba/libksba_1.8.1.bb b/meta/recipes-support/libksba/libksba_1.9.1.bb
similarity index 95%
rename from meta/recipes-support/libksba/libksba_1.8.1.bb
rename to meta/recipes-support/libksba/libksba_1.9.1.bb
index ce08fe4426..0b8610efd1 100644
--- a/meta/recipes-support/libksba/libksba_1.8.1.bb
+++ b/meta/recipes-support/libksba/libksba_1.9.1.bb
@@ -28,7 +28,7 @@ SRC_URI = "${GNUPG_MIRROR}/${BPN}/${BPN}-${PV}.tar.bz2 \
            file://run-ptest \
            "
 
-SRC_URI[sha256sum] = "c2f84393011827219ae117131dba8e7684c2bed0961eed11b0642c2acba440b5"
+SRC_URI[sha256sum] = "9afdd398b4a076735e1e7fd29c7f6e7670b6c382aee2d3a55aa937b283f43e5b"
 
 do_configure:prepend () {
 	# Else these could be used in preference to those in aclocal-copy
-- 
2.47.1


--===============8145371140299797283==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libksba-upgrade-1.8.1-1.9.1.patch"

RnJvbSAzYjQ5YjA4NzNlNjI3MjZmZmM4MzJhMGQ0ZTA3NjE4OWQ4MDk0MTRkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNzo1NzowMiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YmtzYmE6IHVwZ3JhZGUgMS44LjEgLT4gMS45LjEKClJlbGVhc2UgMS45LjEuCnczMjogRml4IGRl
YnVnIGZvcm1hdCBzdHJpbmdzLiAgRml4IHR5cG8gaW4gbGlia3NiYS5kZWYuClJlbGVhc2UgMS45
LjAuCkFkZCBzdXBwb3J0IHRvIGNyZWF0ZSBhIGNvbXBvc2l0ZSBNTC1LRU0gY2VydGlmaWNhdGUu
CkFkZCBhIHNhbXBsZSBjZXJ0aWZpY2F0ZSBmb3IgQ29tcG9zaXRlIE1MLUtFTS4KQWRkIGZsYWdz
IHRvIEVkMjU1MTkgYW5kIEN1cnZlMjU1MTkgcHVibGljIGtleXMuCkZpeCBhcHBlbmRfdWNzMl92
YWx1ZS4KU3VwcG9ydCB3cml0aW5nIGNvbXBvc2l0ZSBNTC1LRU0gZW5yeXB0ZWQgZGF0YS4KTWFr
ZSB0aGUgbmV3IEROIHBhcnNlciB1c2FibGUgZm9yIG5vbi1zdGFuZGFsb25lIEROcy4KSW1wcm92
ZSB0aGUgRE4gcGFyc2VyLgpOZXcgZnVuY3Rpb24ga3NiYV9wYXJzZXJfZ2V0X3RhZy4KTWlub3Ig
Y29kZSByZWZhY3RvcmluZyBmb3IgdGhlIEROIHBhcnNlci4KRml4IGdldHRpbmcgY29tcG9zaXRl
IE1MLUtFTSBrZXlpbmZvLgpGaXggYW4gYXNzZXJ0aW9uIGZhaWx1cmUgaW4gcGFyc2luZyBhbiBP
Q1NQIHJlc3BvbnNlLgpOZXcgZnVuY3Rpb24ga3NiYV9jbXNfdmVyYm9zaXR5LgpOZXcgQVBJIGtz
YmFfY21zX2dldF9yZWNwX2lkZW50IGFuZCBzdXBwb3J0IGNvbXBvc2l0ZSBNTC1LRU0uCkFkZCBu
ZXcgaGVscGVyIGZ1bmN0aW9ucyBhbmQgcmVwbGFjZSBzb21lIGNvZGUuCk5ldyBzZXQgb2YgcHVi
bGljIGZ1bmN0aW9ucyB0byBwYXJzZSBERVIgZGF0YS4KQWxsb3cgTUwtRFNBIENNUyBzaWduYXR1
cmUgY3JlYXRpb24uCkFkZCBzdXBwb3J0IE1MLURTQSBhcyBzcGVjaWZpZWQgYnkgUkZDLTk4ODEu
CkZpeCBfa3NiYV9hc25fZXhwYW5kX3RyZWUgd2l0aCBjYWNoZSB0YWJsZS4KRml4IGNsZWFudXAg
d2l0aCByZWxlYXNlX29jc3BfZXh0ZW5zaW9ucy4KRml4IGF0dHJpYnV0ZSB0byBzdHJpbmcgZm9y
IFVDUzQgYW5kIFVDUzIuCkZpeCBhdHRyaWJ1dGUgdG8gc3RyaW5nIE9PQiBmb3IgVUNTMiBhbmQg
VUNTNC4KRml4IGF0dHJpYnV0ZSB0byBzdHJpbmcgZm9yIFVDUzIgYW5kIFVDUzQgZm9yIGEgc3Bh
Y2UgYXQgdGhlIGVuZC4KRml4IGF0dHJpYnV0ZSB0byBzdHJpbmcgZm9yIGVzY2FwaW5nIGEgc3Bh
Y2UgYXQgdGhlIGVuZC4KYnVpbGQ6IFVzZSBARkdSRVBAIGJ5IGNvbmZpZ3VyZSBmb3Iga3NiYS1j
b25maWcuCi0tLQogLi4uL2xpYmtzYmEvbGlia3NiYS9rc2JhLWFkZC1wa2djb25maWctc3VwcG9y
dC5wYXRjaCAgICAgICAgICAgIHwgMiArLQogLi4uL2xpYmtzYmEve2xpYmtzYmFfMS44LjEuYmIg
PT4gbGlia3NiYV8xLjkuMS5iYn0gICAgICAgICAgICAgIHwgMiArLQogMiBmaWxlcyBjaGFuZ2Vk
LCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLXN1
cHBvcnQvbGlia3NiYS97bGlia3NiYV8xLjguMS5iYiA9PiBsaWJrc2JhXzEuOS4xLmJifSAoOTUl
KQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtzYmEvbGlia3NiYS9rc2Jh
LWFkZC1wa2djb25maWctc3VwcG9ydC5wYXRjaCBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtz
YmEvbGlia3NiYS9rc2JhLWFkZC1wa2djb25maWctc3VwcG9ydC5wYXRjaAppbmRleCAxYmExOWU1
Yzc1Li4yY2Q4ZWZmZTc2IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJrc2Jh
L2xpYmtzYmEva3NiYS1hZGQtcGtnY29uZmlnLXN1cHBvcnQucGF0Y2gKKysrIGIvbWV0YS9yZWNp
cGVzLXN1cHBvcnQvbGlia3NiYS9saWJrc2JhL2tzYmEtYWRkLXBrZ2NvbmZpZy1zdXBwb3J0LnBh
dGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSAxZDFmZWVjNzFlMzY0YWJhMWZlOWUyNjA4ZjQyMmU4
OTcwYmQ5ZTllIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA2ODA0NGI4YzE5YjRjZTE2
NWQ4MzJmNGNiYTIzMDNlMjIwNmIwMWE5IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTog
Q2hlbiBRaSA8UWkuQ2hlbkB3aW5kcml2ZXIuY29tPgogRGF0ZTogTW9uLCAzIERlYyAyMDEyIDE4
OjE3OjMxICswODAwCiBTdWJqZWN0OiBbUEFUQ0hdIGxpYmtzYmE6IGFkZCBwa2djb25maWcgc3Vw
cG9ydApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlia3NiYS9saWJrc2JhXzEu
OC4xLmJiIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlia3NiYS9saWJrc2JhXzEuOS4xLmJiCnNp
bWlsYXJpdHkgaW5kZXggOTUlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtz
YmEvbGlia3NiYV8xLjguMS5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlia3Ni
YS9saWJrc2JhXzEuOS4xLmJiCmluZGV4IGNlMDhmZTQ0MjYuLjBiODYxMGVmZDEgMTAwNjQ0Ci0t
LSBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmtzYmEvbGlia3NiYV8xLjguMS5iYgorKysgYi9t
ZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJrc2JhL2xpYmtzYmFfMS45LjEuYmIKQEAgLTI4LDcgKzI4
LDcgQEAgU1JDX1VSSSA9ICIke0dOVVBHX01JUlJPUn0vJHtCUE59LyR7QlBOfS0ke1BWfS50YXIu
YnoyIFwKICAgICAgICAgICAgZmlsZTovL3J1bi1wdGVzdCBcCiAgICAgICAgICAgICIKIAotU1JD
X1VSSVtzaGEyNTZzdW1dID0gImMyZjg0MzkzMDExODI3MjE5YWUxMTcxMzFkYmE4ZTc2ODRjMmJl
ZDA5NjFlZWQxMWIwNjQyYzJhY2JhNDQwYjUiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiOWFmZGQz
OThiNGEwNzY3MzVlMWU3ZmQyOWM3ZjZlNzY3MGI2YzM4MmFlZTJkM2E1NWFhOTM3YjI4M2Y0M2U1
YiIKIAogZG9fY29uZmlndXJlOnByZXBlbmQgKCkgewogCSMgRWxzZSB0aGVzZSBjb3VsZCBiZSB1
c2VkIGluIHByZWZlcmVuY2UgdG8gdGhvc2UgaW4gYWNsb2NhbC1jb3B5Ci0tIAoyLjQ3LjEKCg==

--===============8145371140299797283==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libksba-changelog.txt"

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

--===============8145371140299797283==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libksba: PV changed from "1.8.1" to "1.9.1"
packages/x86-64-v3-poky-linux/libksba: PKGV changed from 1.8.1 [default] to 1.9.1 [default]
packages/x86-64-v3-poky-linux/libksba: SRC_URI changed from "https://www.gnupg.org/ftp/gcrypt/libksba/libksba-1.8.1.tar.bz2 file://ksba-add-pkgconfig-support.patch file://run-ptest" to "https://www.gnupg.org/ftp/gcrypt/libksba/libksba-1.9.1.tar.bz2 file://ksba-add-pkgconfig-support.patch file://run-ptest"
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: PV changed from "1.8.1" to "1.9.1"
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: PKGSIZE changed from 1461472 to 1575648 (+8%)
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: FILELIST: removed "/usr/lib/.debug/libksba.so.8.16.1", added "/usr/lib/.debug/libksba.so.8.17.1"
packages/x86-64-v3-poky-linux/libksba/libksba-dbg: PKGV changed from 1.8.1 [default] to 1.9.1 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-dev: PV changed from "1.8.1" to "1.9.1"
packages/x86-64-v3-poky-linux/libksba/libksba-dev: PKGSIZE changed from 34015 to 37672 (+11%)
packages/x86-64-v3-poky-linux/libksba/libksba-dev: PKGV changed from 1.8.1 [default] to 1.9.1 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-doc: PV changed from "1.8.1" to "1.9.1"
packages/x86-64-v3-poky-linux/libksba/libksba-doc: PKGSIZE changed from 86622 to 87121 (+1%)
packages/x86-64-v3-poky-linux/libksba/libksba-doc: PKGV changed from 1.8.1 [default] to 1.9.1 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-locale: PV changed from "1.8.1" to "1.9.1"
packages/x86-64-v3-poky-linux/libksba/libksba-locale: PKGV changed from 1.8.1 [default] to 1.9.1 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: PV changed from "1.8.1" to "1.9.1"
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: PKGSIZE changed from 225155 to 247488 (+10%)
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: FILELIST: added "/usr/lib/libksba/ptest/tests/samples/mldsa65-rfc9881.crt /usr/lib/libksba/ptest/tests/samples/mlkem768-np256.pkcs8 /usr/lib/libksba/ptest/tests/samples/mldsa87-rfc9881.crt /usr/lib/libksba/ptest/tests/samples/mlkem768-np256.crt"
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: PKGV changed from 1.8.1 [default] to 1.9.1 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-src: PV changed from "1.8.1" to "1.9.1"
packages/x86-64-v3-poky-linux/libksba/libksba-src: PKGSIZE changed from 1013977 to 1092593 (+8%)
packages/x86-64-v3-poky-linux/libksba/libksba-src: FILELIST: directory renamed /usr/src/debug/libksba/1.8.1/tests -> /usr/src/debug/libksba/1.9.1/tests, removed "/usr/src/debug/libksba/1.8.1/src/asn1-parse.c /usr/src/debug/libksba/1.8.1/src/sexp-parse.h /usr/src/debug/libksba/1.8.1/src/asn1-func.c /usr/src/debug/libksba/1.8.1/src/ksba.h /usr/src/debug/libksba/1.8.1/src/cert.c /usr/src/debug/libksba/1.8.1/src/time.c /usr/src/debug/libksba/1.8.1/src/asn1-func.h /usr/src/debug/libksba/1.8.1/src/cert.h /usr/src/debug/libksba/1.8.1/src/asn1-constants.h /usr/src/debug/libksba/1.8.1/src/asn1-tables.c /usr/src/debug/libksba/1.8.1/src/name.c /usr/src/debug/libksba/1.8.1/src/dn.c /usr/src/debug/libksba/1.8.1/src/reader.h /usr/src/debug/libksba/1.8.1/src/cms-parser.c /usr/src/debug/libksba/1.8.1/src/der-builder.h /usr/src/debug/libksba/1.8.1/src/writer.h /usr/src/debug/libksba/1.8.1/src/stringbuf.h /usr/src/debug/libksba/1.8.1/src/cms.h /usr/src/debug/libksba/1.8.1/src/der-builder.c /usr/src/de
 bug/libksba/1.8.1/src/ocsp.c /usr/src/debug/libksba/1.8.1/src/reader.c /usr/src/debug/libksba/1.8.1/src/writer.c /usr/src/debug/libksba/1.8.1/src/cms.c /usr/src/debug/libksba/1.8.1/src/ocsp.h /usr/src/debug/libksba/1.8.1/src/certreq.h /usr/src/debug/libksba/1.8.1/src/convert.h /usr/src/debug/libksba/1.8.1/src/ber-decoder.c /usr/src/debug/libksba/1.8.1/src/ber-help.h /usr/src/debug/libksba/1.8.1/src/der-encoder.c /usr/src/debug/libksba/1.8.1/src/ber-decoder.h /usr/src/debug/libksba/1.8.1/src/ber-help.c /usr/src/debug/libksba/1.8.1/src/der-encoder.h /usr/src/debug/libksba/1.8.1/src/visibility.c /usr/src/debug/libksba/1.8.1/src/crl.h /usr/src/debug/libksba/1.8.1/src/util.h /usr/src/debug/libksba/1.8.1/src/util.c /usr/src/debug/libksba/1.8.1/src/asn1-func2.c /usr/src/debug/libksba/1.8.1/src/crl.c /usr/src/debug/libksba/1.8.1/src/oid.c /usr/src/debug/libksba/1.8.1/src/certreq.c /usr/src/debug/libksba/1.8.1/src/keyinfo.c /usr/src/debug/libksba/1.8.1/src/version.c /usr/src/debug/libksba/1.
 8.1/src/keyinfo.h", added "/usr/src/debug/libksba/1.9.1/src/asn1-parse.c /usr/src/debug/libksba/1.9.1/src/sexp-parse.h /usr/src/debug/libksba/1.9.1/src/asn1-func.c /usr/src/debug/libksba/1.9.1/src/ksba.h /usr/src/debug/libksba/1.9.1/src/cert.c /usr/src/debug/libksba/1.9.1/src/time.c /usr/src/debug/libksba/1.9.1/src/asn1-func.h /usr/src/debug/libksba/1.9.1/src/cert.h /usr/src/debug/libksba/1.9.1/src/asn1-constants.h /usr/src/debug/libksba/1.9.1/src/asn1-tables.c /usr/src/debug/libksba/1.9.1/src/name.c /usr/src/debug/libksba/1.9.1/src/dn.c /usr/src/debug/libksba/1.9.1/src/writer.h /usr/src/debug/libksba/1.9.1/src/reader.h /usr/src/debug/libksba/1.9.1/src/cms-parser.c /usr/src/debug/libksba/1.9.1/src/der-builder.h /usr/src/debug/libksba/1.9.1/src/der-parser.c /usr/src/debug/libksba/1.9.1/src/stringbuf.h /usr/src/debug/libksba/1.9.1/src/cms.h /usr/src/debug/libksba/1.9.1/src/der-builder.c /usr/src/debug/libksba/1.9.1/src/der-parser.h /usr/src/debug/libksba/1.9.1/src/ocsp.c /usr/src/debu
 g/libksba/1.9.1/src/reader.c /usr/src/debug/libksba/1.9.1/src/cms.c /usr/src/debug/libksba/1.9.1/src/ocsp.h /usr/src/debug/libksba/1.9.1/src/writer.c /usr/src/debug/libksba/1.9.1/src/ber-decoder.c /usr/src/debug/libksba/1.9.1/src/ber-help.h /usr/src/debug/libksba/1.9.1/src/der-encoder.c /usr/src/debug/libksba/1.9.1/src/ber-decoder.h /usr/src/debug/libksba/1.9.1/src/ber-help.c /usr/src/debug/libksba/1.9.1/src/der-encoder.h /usr/src/debug/libksba/1.9.1/src/visibility.c /usr/src/debug/libksba/1.9.1/src/crl.h /usr/src/debug/libksba/1.9.1/src/certreq.h /usr/src/debug/libksba/1.9.1/src/util.h /usr/src/debug/libksba/1.9.1/src/convert.h /usr/src/debug/libksba/1.9.1/src/util.c /usr/src/debug/libksba/1.9.1/src/asn1-func2.c /usr/src/debug/libksba/1.9.1/src/crl.c /usr/src/debug/libksba/1.9.1/src/oid.c /usr/src/debug/libksba/1.9.1/src/certreq.c /usr/src/debug/libksba/1.9.1/src/keyinfo.c /usr/src/debug/libksba/1.9.1/src/version.c /usr/src/debug/libksba/1.9.1/src/keyinfo.h"
packages/x86-64-v3-poky-linux/libksba/libksba-src: PKGV changed from 1.8.1 [default] to 1.9.1 [default]
packages/x86-64-v3-poky-linux/libksba/libksba-staticdev: PV changed from "1.8.1" to "1.9.1"
packages/x86-64-v3-poky-linux/libksba/libksba-staticdev: PKGV changed from 1.8.1 [default] to 1.9.1 [default]
packages/x86-64-v3-poky-linux/libksba/libksba: PV changed from "1.8.1" to "1.9.1"
packages/x86-64-v3-poky-linux/libksba/libksba: PKGSIZE changed from 317529 to 346201 (+9%)
packages/x86-64-v3-poky-linux/libksba/libksba: FILELIST: removed "/usr/lib/libksba.so.8.16.1", added "/usr/lib/libksba.so.8.17.1"
packages/x86-64-v3-poky-linux/libksba/libksba: PKGV changed from 1.8.1 [default] to 1.9.1 [default]
Changes to packages/x86-64-v3-poky-linux/libksba (sysroot):
  /usr/lib/libksba.so.8 changed symlink target from libksba.so.8.16.1 to libksba.so.8.17.1
  /usr/lib/libksba.so changed symlink target from libksba.so.8.16.1 to libksba.so.8.17.1
  /usr/lib/libksba.so.8.16.1 moved to /usr/lib/libksba.so.8.17.1

--===============8145371140299797283==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libksba/libksba-dev: PKGSIZE changed from 34015 to 37672 (+11%)
packages/x86-64-v3-poky-linux/libksba/libksba-ptest: FILELIST: added "/usr/lib/libksba/ptest/tests/samples/mldsa87-rfc9881.crt /usr/lib/libksba/ptest/tests/samples/mldsa65-rfc9881.crt /usr/lib/libksba/ptest/tests/samples/mlkem768-np256.pkcs8 /usr/lib/libksba/ptest/tests/samples/mlkem768-np256.crt"
packages/x86-64-v3-poky-linux/libksba/libksba: FILELIST: removed "/usr/lib/libksba.so.8.16.1", added "/usr/lib/libksba.so.8.17.1"
Changes to packages/x86-64-v3-poky-linux/libksba (sysroot):
  /usr/lib/libksba.so.8 changed symlink target from libksba.so.8.16.1 to libksba.so.8.17.1
  /usr/lib/libksba.so changed symlink target from libksba.so.8.16.1 to libksba.so.8.17.1
  /usr/lib/libksba.so.8.16.1 moved to /usr/lib/libksba.so.8.17.1

--===============8145371140299797283==--

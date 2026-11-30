Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26303.1796015804949942922
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 21:16:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=NDWzcfXC;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=4pZQoZh+;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a22ae24e49-4df83510-4189-4647-91af-a3db18c0b807-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796015804;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=2G8z69x2JlMm9wbucRyF/gjpUFN3YoosjuhQm2oIzrc=;
	b=NDWzcfXCg1p/yOA5cJ525p+FQrPtgMY9dEHSSe3r7DqUHD+6S0t95Hw7F3892zrv
	B5vLtL5hbVCPa2G2gkfnUZew5rziiwfrLPOpx++qJkoENRTRq5vZ8k5/NgQ0O1RL/mM
	/lMBsmHi9Ufq8e9Z2PnjUr6Jp5LLDuDrkDB8higo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796015804;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=2G8z69x2JlMm9wbucRyF/gjpUFN3YoosjuhQm2oIzrc=;
	b=4pZQoZh+PmNIk20riRs03rKL636i+QYy7gM/YNdH+tN//oPZqJu0Nc60IrRk0F4+
	+A/SPqt6vKnaOuoGfXVBFA3K5iCOLEkr3CEM37Hq+H+Guaj4Y4UF92VF+i2glTjOyYq
	BNzf48mor7QnmIxcYClRsDF7IDd9D2EzFUTxtjcM=
Content-Type: multipart/mixed; boundary="===============8481736408090622472=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] which: upgrading to 2.26 SUCCEEDED
Message-ID: <010101a22ae24e49-4df83510-4189-4647-91af-a3db18c0b807-000000@us-west-2.amazonses.com>
Date: Mon, 30 Nov 2026 05:16:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.11.30-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 05:16:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251572

--===============8481736408090622472==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *which* to *2.26* has Succeeded.

Next steps:
    - apply the patch: git am 0001-which-upgrade-2.25-2.26.patch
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
From 297e26e4be67d0a936c862dde5b7fea6ae4d2456 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Mon, 30 Nov 2026 05:12:22 +0000
Subject: [PATCH] which: upgrade 2.25 -> 2.26

Version 2.25 --> 2.26
---
 .../0001-getopt-Fix-signature-of-getenv-function.patch          | 2 +-
 .../which/{which-2.25 => which-2.26}/meson.build                | 0
 meta/recipes-extended/which/{which_2.25.bb => which_2.26.bb}    | 2 +-
 3 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-extended/which/{which-2.25 => which-2.26}/0001-getopt-Fix-signature-of-getenv-function.patch (96%)
 rename meta/recipes-extended/which/{which-2.25 => which-2.26}/meson.build (100%)
 rename meta/recipes-extended/which/{which_2.25.bb => which_2.26.bb} (92%)

diff --git a/meta/recipes-extended/which/which-2.25/0001-getopt-Fix-signature-of-getenv-function.patch b/meta/recipes-extended/which/which-2.26/0001-getopt-Fix-signature-of-getenv-function.patch
similarity index 96%
rename from meta/recipes-extended/which/which-2.25/0001-getopt-Fix-signature-of-getenv-function.patch
rename to meta/recipes-extended/which/which-2.26/0001-getopt-Fix-signature-of-getenv-function.patch
index 457d11fb44..bca63e5ce6 100644
--- a/meta/recipes-extended/which/which-2.25/0001-getopt-Fix-signature-of-getenv-function.patch
+++ b/meta/recipes-extended/which/which-2.26/0001-getopt-Fix-signature-of-getenv-function.patch
@@ -1,4 +1,4 @@
-From 3b823f4fbd3135c27287621ee3c315ae5975382d Mon Sep 17 00:00:00 2001
+From 0bc3c93285be014d6c2c054f7c03b72e97dee5b7 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sat, 22 Mar 2025 17:56:19 -0700
 Subject: [PATCH] getopt: Fix signature of getenv function
diff --git a/meta/recipes-extended/which/which-2.25/meson.build b/meta/recipes-extended/which/which-2.26/meson.build
similarity index 100%
rename from meta/recipes-extended/which/which-2.25/meson.build
rename to meta/recipes-extended/which/which-2.26/meson.build
diff --git a/meta/recipes-extended/which/which_2.25.bb b/meta/recipes-extended/which/which_2.26.bb
similarity index 92%
rename from meta/recipes-extended/which/which_2.25.bb
rename to meta/recipes-extended/which/which_2.26.bb
index fff8e97cf2..35916c47f4 100644
--- a/meta/recipes-extended/which/which_2.25.bb
+++ b/meta/recipes-extended/which/which_2.26.bb
@@ -18,7 +18,7 @@ SRC_URI = "${GNU_MIRROR}/which/which-${PV}.tar.gz \
            file://0001-getopt-Fix-signature-of-getenv-function.patch \
            "
 
-SRC_URI[sha256sum] = "1cb83e4f702e60b8211ab5ec4c2afbab1b1dec80209456a7d2faf7584ed225ea"
+SRC_URI[sha256sum] = "758dc7d6fb44b9a2812a2884cacc6d19227dd3258d165357381a752cfa94f4b2"
 
 do_configure:prepend() {
        cp ${UNPACKDIR}/meson.build ${S}
-- 
2.47.1


--===============8481736408090622472==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="0001-which-upgrade-2.25-2.26.patch"

RnJvbSAyOTdlMjZlNGJlNjdkMGE5MzZjODYyZGRlNWI3ZmVhNmFlNGQyNDU2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IE1vbiwgMzAgTm92IDIwMjYgMDU6MTI6MjIgKzAwMDAKU3ViamVjdDogW1BBVENIXSB3
aGljaDogdXBncmFkZSAyLjI1IC0+IDIuMjYKClZlcnNpb24gMi4yNSAtLT4gMi4yNgotLS0KIC4u
Li8wMDAxLWdldG9wdC1GaXgtc2lnbmF0dXJlLW9mLWdldGVudi1mdW5jdGlvbi5wYXRjaCAgICAg
ICAgICB8IDIgKy0KIC4uLi93aGljaC97d2hpY2gtMi4yNSA9PiB3aGljaC0yLjI2fS9tZXNvbi5i
dWlsZCAgICAgICAgICAgICAgICB8IDAKIG1ldGEvcmVjaXBlcy1leHRlbmRlZC93aGljaC97d2hp
Y2hfMi4yNS5iYiA9PiB3aGljaF8yLjI2LmJifSAgICB8IDIgKy0KIDMgZmlsZXMgY2hhbmdlZCwg
MiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1leHRl
bmRlZC93aGljaC97d2hpY2gtMi4yNSA9PiB3aGljaC0yLjI2fS8wMDAxLWdldG9wdC1GaXgtc2ln
bmF0dXJlLW9mLWdldGVudi1mdW5jdGlvbi5wYXRjaCAoOTYlKQogcmVuYW1lIG1ldGEvcmVjaXBl
cy1leHRlbmRlZC93aGljaC97d2hpY2gtMi4yNSA9PiB3aGljaC0yLjI2fS9tZXNvbi5idWlsZCAo
MTAwJSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvd2hpY2gve3doaWNoXzIuMjUuYmIg
PT4gd2hpY2hfMi4yNi5iYn0gKDkyJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5k
ZWQvd2hpY2gvd2hpY2gtMi4yNS8wMDAxLWdldG9wdC1GaXgtc2lnbmF0dXJlLW9mLWdldGVudi1m
dW5jdGlvbi5wYXRjaCBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC93aGljaC93aGljaC0yLjI2LzAw
MDEtZ2V0b3B0LUZpeC1zaWduYXR1cmUtb2YtZ2V0ZW52LWZ1bmN0aW9uLnBhdGNoCnNpbWlsYXJp
dHkgaW5kZXggOTYlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1leHRlbmRlZC93aGljaC93aGlj
aC0yLjI1LzAwMDEtZ2V0b3B0LUZpeC1zaWduYXR1cmUtb2YtZ2V0ZW52LWZ1bmN0aW9uLnBhdGNo
CnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvd2hpY2gvd2hpY2gtMi4yNi8wMDAxLWdl
dG9wdC1GaXgtc2lnbmF0dXJlLW9mLWdldGVudi1mdW5jdGlvbi5wYXRjaAppbmRleCA0NTdkMTFm
YjQ0Li5iY2E2M2U1Y2U2IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvd2hpY2gv
d2hpY2gtMi4yNS8wMDAxLWdldG9wdC1GaXgtc2lnbmF0dXJlLW9mLWdldGVudi1mdW5jdGlvbi5w
YXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvd2hpY2gvd2hpY2gtMi4yNi8wMDAxLWdl
dG9wdC1GaXgtc2lnbmF0dXJlLW9mLWdldGVudi1mdW5jdGlvbi5wYXRjaApAQCAtMSw0ICsxLDQg
QEAKLUZyb20gM2I4MjNmNGZiZDMxMzVjMjcyODc2MjFlZTNjMzE1YWU1OTc1MzgyZCBNb24gU2Vw
IDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gMGJjM2M5MzI4NWJlMDE0ZDZjMmMwNTRmN2MwM2I3MmU5
N2RlZTViNyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEtoZW0gUmFqIDxyYWoua2hl
bUBnbWFpbC5jb20+CiBEYXRlOiBTYXQsIDIyIE1hciAyMDI1IDE3OjU2OjE5IC0wNzAwCiBTdWJq
ZWN0OiBbUEFUQ0hdIGdldG9wdDogRml4IHNpZ25hdHVyZSBvZiBnZXRlbnYgZnVuY3Rpb24KZGlm
ZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1leHRlbmRlZC93aGljaC93aGljaC0yLjI1L21lc29uLmJ1
aWxkIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3doaWNoL3doaWNoLTIuMjYvbWVzb24uYnVpbGQK
c2ltaWxhcml0eSBpbmRleCAxMDAlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1leHRlbmRlZC93
aGljaC93aGljaC0yLjI1L21lc29uLmJ1aWxkCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZXh0ZW5k
ZWQvd2hpY2gvd2hpY2gtMi4yNi9tZXNvbi5idWlsZApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVz
LWV4dGVuZGVkL3doaWNoL3doaWNoXzIuMjUuYmIgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvd2hp
Y2gvd2hpY2hfMi4yNi5iYgpzaW1pbGFyaXR5IGluZGV4IDkyJQpyZW5hbWUgZnJvbSBtZXRhL3Jl
Y2lwZXMtZXh0ZW5kZWQvd2hpY2gvd2hpY2hfMi4yNS5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVz
LWV4dGVuZGVkL3doaWNoL3doaWNoXzIuMjYuYmIKaW5kZXggZmZmOGU5N2NmMi4uMzU5MTZjNDdm
NCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3doaWNoL3doaWNoXzIuMjUuYmIK
KysrIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3doaWNoL3doaWNoXzIuMjYuYmIKQEAgLTE4LDcg
KzE4LDcgQEAgU1JDX1VSSSA9ICIke0dOVV9NSVJST1J9L3doaWNoL3doaWNoLSR7UFZ9LnRhci5n
eiBcCiAgICAgICAgICAgIGZpbGU6Ly8wMDAxLWdldG9wdC1GaXgtc2lnbmF0dXJlLW9mLWdldGVu
di1mdW5jdGlvbi5wYXRjaCBcCiAgICAgICAgICAgICIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0g
IjFjYjgzZTRmNzAyZTYwYjgyMTFhYjVlYzRjMmFmYmFiMWIxZGVjODAyMDk0NTZhN2QyZmFmNzU4
NGVkMjI1ZWEiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiNzU4ZGM3ZDZmYjQ0YjlhMjgxMmEyODg0
Y2FjYzZkMTkyMjdkZDMyNThkMTY1MzU3MzgxYTc1MmNmYTk0ZjRiMiIKIAogZG9fY29uZmlndXJl
OnByZXBlbmQoKSB7CiAgICAgICAgY3AgJHtVTlBBQ0tESVJ9L21lc29uLmJ1aWxkICR7U30KLS0g
CjIuNDcuMQoK

--===============8481736408090622472==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="which-changelog.txt"

Version 2.25 --> 2.26

--===============8481736408090622472==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/which: SRC_URI changed from "https://ftpmirror.gnu.org//which/which-2.25.tar.gz file://meson.build file://0001-getopt-Fix-signature-of-getenv-function.patch" to "https://ftpmirror.gnu.org//which/which-2.26.tar.gz file://meson.build file://0001-getopt-Fix-signature-of-getenv-function.patch"
packages/x86-64-v3-poky-linux/which: PV changed from "2.25" to "2.26"
packages/x86-64-v3-poky-linux/which: PKGV changed from 2.25 [default] to 2.26 [default]
packages/x86-64-v3-poky-linux/which/which-dbg: PKGSIZE changed from 75808 to 75848 (+0%)
packages/x86-64-v3-poky-linux/which/which-dbg: PV changed from "2.25" to "2.26"
packages/x86-64-v3-poky-linux/which/which-dbg: PKGV changed from 2.25 [default] to 2.26 [default]
packages/x86-64-v3-poky-linux/which/which-dev: PV changed from "2.25" to "2.26"
packages/x86-64-v3-poky-linux/which/which-dev: PKGV changed from 2.25 [default] to 2.26 [default]
packages/x86-64-v3-poky-linux/which/which-doc: PV changed from "2.25" to "2.26"
packages/x86-64-v3-poky-linux/which/which-doc: PKGV changed from 2.25 [default] to 2.26 [default]
packages/x86-64-v3-poky-linux/which/which-locale: PV changed from "2.25" to "2.26"
packages/x86-64-v3-poky-linux/which/which-locale: PKGV changed from 2.25 [default] to 2.26 [default]
packages/x86-64-v3-poky-linux/which/which-src: FILELIST: directory renamed /usr/src/debug/which/2.25 -> /usr/src/debug/which/2.26
packages/x86-64-v3-poky-linux/which/which-src: PKGSIZE changed from 59018 to 59212 (+0%)
packages/x86-64-v3-poky-linux/which/which-src: PV changed from "2.25" to "2.26"
packages/x86-64-v3-poky-linux/which/which-src: PKGV changed from 2.25 [default] to 2.26 [default]
packages/x86-64-v3-poky-linux/which/which-staticdev: PV changed from "2.25" to "2.26"
packages/x86-64-v3-poky-linux/which/which-staticdev: PKGV changed from 2.25 [default] to 2.26 [default]
packages/x86-64-v3-poky-linux/which/which: PV changed from "2.25" to "2.26"
packages/x86-64-v3-poky-linux/which/which: PKGV changed from 2.25 [default] to 2.26 [default]

--===============8481736408090622472==--

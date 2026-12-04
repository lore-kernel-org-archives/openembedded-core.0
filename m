Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3059.1796407240711017781
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=YFjB1p/9;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Ux+owhxe;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a2423748ad-b907e8c6-1f89-4060-ae70-35646e54d0c3-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407249;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=SHR/X6/fXCGk+SVGHIj5Fm7gk+/A5yNpbr40H01OJyc=;
	b=YFjB1p/9USxhQVqURjsrkOv9XdGywvJI1G2eSPsZWC053X4ojPpIv9S4Rp3mAqdp
	4M0SvcmO/oQOlOiZ5xc1H3Qu4omjFl5xiIetQcindjGP+JnS7Pwmmg3QqeUm3Nr3Tnp
	kw7V1gvjy7VE2fDZwkBN9osjQgTsShhjc0a4vz5w=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407249;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=SHR/X6/fXCGk+SVGHIj5Fm7gk+/A5yNpbr40H01OJyc=;
	b=Ux+owhxeakml4hxAKBOlvukRSUC4i634iD0zsoxaYf3Ttou9vODxWEzxn97d0SQO
	4CdVqjPzrnUHXL8hpTfJ612s6FlI477nPAvwmerHVsud2ctUQ1B4gnWxw5a7b6XuBdt
	ZmO0P3wfjaYqxoh+a2NXxS8u/sT5Zfi8XHiAXfKY=
Content-Type: multipart/mixed; boundary="===============6079424535577593785=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-vcs-versioning: upgrading to 2.6.0 SUCCEEDED
Message-ID: <010101a2423748ad-b907e8c6-1f89-4060-ae70-35646e54d0c3-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:49 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252060

--===============6079424535577593785==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-vcs-versioning* to *2.6.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-vcs-versioning-upgrade-2.5.0-2.6.0.patch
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
From 1aea64be02c6303501b1c54b9e584b8abdc73aa4 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:02:31 +0000
Subject: [PATCH] python3-vcs-versioning: upgrade 2.5.0 -> 2.6.0

## 2.6.0 (2026-10-06)
### Added

- Add the `towncrier-fragments-zerover` version scheme: like `towncrier-
  fragments`, but while the last tag is `0.x`, `breaking` and `removal`
  fragments bump the minor version and only a `major` fragment proposes `1.0.0`.
  ([#1556]( ))
---
 ...-vcs-versioning_2.5.0.bb => python3-vcs-versioning_2.6.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-vcs-versioning_2.5.0.bb => python3-vcs-versioning_2.6.0.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-vcs-versioning_2.5.0.bb b/meta/recipes-devtools/python/python3-vcs-versioning_2.6.0.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-vcs-versioning_2.5.0.bb
rename to meta/recipes-devtools/python/python3-vcs-versioning_2.6.0.bb
index a55597dbe4..d21498ca5f 100644
--- a/meta/recipes-devtools/python/python3-vcs-versioning_2.5.0.bb
+++ b/meta/recipes-devtools/python/python3-vcs-versioning_2.6.0.bb
@@ -5,7 +5,7 @@ library that can be used independently of setuptools."
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=c9b06ad2ebd7e2e82d34b3caf353e7d5"
 
-SRC_URI[sha256sum] = "956a796e31f80fe714d219d6d1df15a6bf247d10f6d851bf4b98279d0a42da55"
+SRC_URI[sha256sum] = "22e9159288e2d8bca2fa6f6c31c34c9c66aec157f60e9e526f5d160d2516d60f"
 
 SRC_URI += "\
     file://run-ptest \
-- 
2.47.1


--===============6079424535577593785==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="python3-vcs-versioning-changelog.txt"

## 2.6.0 (2026-10-06)
### Added

- Add the `towncrier-fragments-zerover` version scheme: like `towncrier-
  fragments`, but while the last tag is `0.x`, `breaking` and `removal`
  fragments bump the minor version and only a `major` fragment proposes `1.0.0`.
  ([#1556]( ))

--===============6079424535577593785==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-vcs-versioning-upgrade-2.5.0-2.6.0.patch"

RnJvbSAxYWVhNjRiZTAyYzYzMDM1MDFiMWM1NGI5ZTU4NGI4YWJkYzczYWE0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNTowMjozMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtdmNzLXZlcnNpb25pbmc6IHVwZ3JhZGUgMi41LjAgLT4gMi42LjAKCiMjIDIuNi4wICgy
MDI2LTEwLTA2KQojIyMgQWRkZWQKCi0gQWRkIHRoZSBgdG93bmNyaWVyLWZyYWdtZW50cy16ZXJv
dmVyYCB2ZXJzaW9uIHNjaGVtZTogbGlrZSBgdG93bmNyaWVyLQogIGZyYWdtZW50c2AsIGJ1dCB3
aGlsZSB0aGUgbGFzdCB0YWcgaXMgYDAueGAsIGBicmVha2luZ2AgYW5kIGByZW1vdmFsYAogIGZy
YWdtZW50cyBidW1wIHRoZSBtaW5vciB2ZXJzaW9uIGFuZCBvbmx5IGEgYG1ham9yYCBmcmFnbWVu
dCBwcm9wb3NlcyBgMS4wLjBgLgogIChbIzE1NTZdKCApKQotLS0KIC4uLi12Y3MtdmVyc2lvbmlu
Z18yLjUuMC5iYiA9PiBweXRob24zLXZjcy12ZXJzaW9uaW5nXzIuNi4wLmJifSB8IDIgKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtdmNzLXZlcnNpb25pbmdfMi41LjAuYmIg
PT4gcHl0aG9uMy12Y3MtdmVyc2lvbmluZ18yLjYuMC5iYn0gKDkxJSkKCmRpZmYgLS1naXQgYS9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdmNzLXZlcnNpb25pbmdfMi41LjAu
YmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdmNzLXZlcnNpb25pbmdf
Mi42LjAuYmIKc2ltaWxhcml0eSBpbmRleCA5MSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3B5dGhvbi9weXRob24zLXZjcy12ZXJzaW9uaW5nXzIuNS4wLmJiCnJlbmFtZSB0byBt
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdmNzLXZlcnNpb25pbmdfMi42LjAu
YmIKaW5kZXggYTU1NTk3ZGJlNC4uZDIxNDk4Y2E1ZiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLXZjcy12ZXJzaW9uaW5nXzIuNS4wLmJiCisrKyBiL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy12Y3MtdmVyc2lvbmluZ18yLjYuMC5i
YgpAQCAtNSw3ICs1LDcgQEAgbGlicmFyeSB0aGF0IGNhbiBiZSB1c2VkIGluZGVwZW5kZW50bHkg
b2Ygc2V0dXB0b29scy4iCiBMSUNFTlNFID0gIk1JVCIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmls
ZTovL0xJQ0VOU0UudHh0O21kNT1jOWIwNmFkMmViZDdlMmU4MmQzNGIzY2FmMzUzZTdkNSIKIAot
U1JDX1VSSVtzaGEyNTZzdW1dID0gIjk1NmE3OTZlMzFmODBmZTcxNGQyMTlkNmQxZGYxNWE2YmYy
NDdkMTBmNmQ4NTFiZjRiOTgyNzlkMGE0MmRhNTUiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiMjJl
OTE1OTI4OGUyZDhiY2EyZmE2ZjZjMzFjMzRjOWM2NmFlYzE1N2Y2MGU5ZTUyNmY1ZDE2MGQyNTE2
ZDYwZiIKIAogU1JDX1VSSSArPSAiXAogICAgIGZpbGU6Ly9ydW4tcHRlc3QgXAotLSAKMi40Ny4x
Cgo=

--===============6079424535577593785==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-vcs-versioning: SRC_URI changed from "https://files.pythonhosted.org/packages/source/v/vcs_versioning/vcs_versioning-2.5.0.tar.gz file://run-ptest" to "https://files.pythonhosted.org/packages/source/v/vcs_versioning/vcs_versioning-2.6.0.tar.gz file://run-ptest"
packages/x86-64-v3-poky-linux/python3-vcs-versioning: PKGV changed from 2.5.0 [default] to 2.6.0 [default]
packages/x86-64-v3-poky-linux/python3-vcs-versioning: PV changed from "2.5.0" to "2.6.0"
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-dbg: PV changed from "2.5.0" to "2.6.0"
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-dbg: PKGV changed from 2.5.0 [default] to 2.6.0 [default]
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-dev: PV changed from "2.5.0" to "2.6.0"
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-dev: PKGV changed from 2.5.0 [default] to 2.6.0 [default]
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-doc: PV changed from "2.5.0" to "2.6.0"
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-doc: PKGV changed from 2.5.0 [default] to 2.6.0 [default]
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-locale: PV changed from "2.5.0" to "2.6.0"
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-locale: PKGV changed from 2.5.0 [default] to 2.6.0 [default]
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-ptest: PKGSIZE changed from 311194 to 313414 (+1%)
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-ptest: PV changed from "2.5.0" to "2.6.0"
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-ptest: PKGV changed from 2.5.0 [default] to 2.6.0 [default]
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-src: PV changed from "2.5.0" to "2.6.0"
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-src: PKGV changed from 2.5.0 [default] to 2.6.0 [default]
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-staticdev: PV changed from "2.5.0" to "2.6.0"
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning-staticdev: PKGV changed from 2.5.0 [default] to 2.6.0 [default]
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning: PKGSIZE changed from 847195 to 850673 (+0%)
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning: FILELIST: directory renamed /usr/lib/python3.15/site-packages/vcs_versioning-2.5.0.dist-info -> /usr/lib/python3.15/site-packages/vcs_versioning-2.6.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/vcs_versioning-2.5.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/vcs_versioning-2.6.0.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning: PV changed from "2.5.0" to "2.6.0"
packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning: PKGV changed from 2.5.0 [default] to 2.6.0 [default]
Changes to packages/x86-64-v3-poky-linux/python3-vcs-versioning (sysroot):
  /usr/lib/python3.15/site-packages/vcs_versioning-2.5.0.dist-info moved to /usr/lib/python3.15/site-packages/vcs_versioning-2.6.0.dist-info
Changes to packages/x86_64-linux/python3-tomlkit-native (sysroot):
  /usr/lib/python3.15/site-packages/tomlkit-0.15.3.dist-info moved to /usr/lib/python3.15/site-packages/tomlkit-0.15.2.dist-info
Changes to packages/x86_64-linux/python3-vcs-versioning-native (sysroot):
  /usr/lib/python3.15/site-packages/vcs_versioning-2.5.0.dist-info moved to /usr/lib/python3.15/site-packages/vcs_versioning-2.6.0.dist-info

--===============6079424535577593785==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-vcs-versioning/python3-vcs-versioning: FILELIST: directory renamed /usr/lib/python3.15/site-packages/vcs_versioning-2.5.0.dist-info -> /usr/lib/python3.15/site-packages/vcs_versioning-2.6.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/vcs_versioning-2.5.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/vcs_versioning-2.6.0.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-vcs-versioning (sysroot):
  /usr/lib/python3.15/site-packages/vcs_versioning-2.5.0.dist-info moved to /usr/lib/python3.15/site-packages/vcs_versioning-2.6.0.dist-info
Changes to packages/x86_64-linux/python3-tomlkit-native (sysroot):
  /usr/lib/python3.15/site-packages/tomlkit-0.15.3.dist-info moved to /usr/lib/python3.15/site-packages/tomlkit-0.15.2.dist-info
Changes to packages/x86_64-linux/python3-vcs-versioning-native (sysroot):
  /usr/lib/python3.15/site-packages/vcs_versioning-2.5.0.dist-info moved to /usr/lib/python3.15/site-packages/vcs_versioning-2.6.0.dist-info

--===============6079424535577593785==--

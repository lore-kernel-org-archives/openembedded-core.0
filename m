Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10144.1798607928081046603
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:18:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=RWh61tYd;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=ssSgQCRz;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a2c562f784-0d43a93b-5a08-46ff-8980-f2a17e368734-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798607927;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=aFn5phO+ow0VFIKA09Xu/rvvARyMd8YSg+Q0EJVSRZQ=;
	b=RWh61tYdaSx0Xp9s2M6sMXFQ6aY0Wuhr9zJ7RDSfHZPD6amVR7QHIgcW37R0qrAg
	EKc91D0575LEqNTUi0W8auhRWaqAr+KkqSdbM+HgySYLuQeKSdoLXh5dJm0ofQr74lE
	UJoeV7r7UJp4b84meMCMnqypL3efDPyHY6zSe2F4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798607927;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=aFn5phO+ow0VFIKA09Xu/rvvARyMd8YSg+Q0EJVSRZQ=;
	b=ssSgQCRzVGwyEjmu/qHycJiBusy2F6wnEGQ2Rba2a4s9ZiZmVDiCvB+yUDsDDzEB
	ZmtewDNmcdp9+y1Oj64MTmpJ7Z+qkgxsA2InRd5ntMJkuHllQ84P0MV45lr5O9HPR1K
	C5lgUIsSmUNwt83fuNHsubIVPmWeWTmMsV+8sZLU=
Content-Type: multipart/mixed; boundary="===============8657866151123133559=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libatomic-ops: upgrading to 7.10.2 SUCCEEDED
Message-ID: <010101a2c562f784-0d43a93b-5a08-46ff-8980-f2a17e368734-000000@us-west-2.amazonses.com>
Date: Wed, 30 Dec 2026 05:18:47 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.30-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:18:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253807

--===============8657866151123133559==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libatomic-ops* to *7.10.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libatomic-ops-upgrade-7.10.0-7.10.2.patch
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
From 02e1d7000995a487c4167481ad4c387d91f48dba Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 30 Dec 2026 05:17:10 +0000
Subject: [PATCH] libatomic-ops: upgrade 7.10.0 -> 7.10.2

== [7.10.2] 2026-12-29 ==
== [7.8.6] 2026-12-29 ==
== [7.6.18] 2026-12-29 ==
== [7.4.22] 2026-12-28 ==
== [7.2m] 2026-12-28 ==
---
 .../{libatomic-ops_7.10.0.bb => libatomic-ops_7.10.2.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libatomic-ops/{libatomic-ops_7.10.0.bb => libatomic-ops_7.10.2.bb} (92%)

diff --git a/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.0.bb b/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.2.bb
similarity index 92%
rename from meta/recipes-support/libatomic-ops/libatomic-ops_7.10.0.bb
rename to meta/recipes-support/libatomic-ops/libatomic-ops_7.10.2.bb
index 48523da248..dd5c8fdf6a 100644
--- a/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.0.bb
+++ b/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.2.bb
@@ -13,7 +13,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/libatomic_ops-${PV}.tar.gz \
            "
 GITHUB_BASE_URI = "https://github.com/bdwgc/libatomic_ops/releases"
 
-SRC_URI[sha256sum] = "0db3ebff755db170f65e74a64ec4511812e9ee3185c232eeffeacd274190dfb0"
+SRC_URI[sha256sum] = "f42f07e6ebe9ae10d36ba234bfa233c9f8d46f54b0298956ee373b42baaac6e8"
 
 CVE_PRODUCT = "libatomic_ops"
 
-- 
2.47.1


--===============8657866151123133559==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libatomic-ops: SRC_URI changed from "https://github.com/bdwgc/libatomic_ops/releases/download/v7.10.0/libatomic_ops-7.10.0.tar.gz file://run-ptest" to "https://github.com/bdwgc/libatomic_ops/releases/download/v7.10.2/libatomic_ops-7.10.2.tar.gz file://run-ptest"
packages/x86-64-v3-poky-linux/libatomic-ops: PV changed from "7.10.0" to "7.10.2"
packages/x86-64-v3-poky-linux/libatomic-ops: PKGV changed from 7.10.0 [default] to 7.10.2 [default]
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-dbg: PV changed from "7.10.0" to "7.10.2"
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-dbg: PKGSIZE changed from 1188008 to 1189640 (+0%)
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-dbg: PKGV changed from 7.10.0 [default] to 7.10.2 [default]
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-dev: PV changed from "7.10.0" to "7.10.2"
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-dev: PKGSIZE changed from 687878 to 688828 (+0%)
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-dev: PKGV changed from 7.10.0 [default] to 7.10.2 [default]
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-doc: PV changed from "7.10.0" to "7.10.2"
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-doc: PKGSIZE changed from 91121 to 93129 (+2%)
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-doc: PKGV changed from 7.10.0 [default] to 7.10.2 [default]
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-locale: PV changed from "7.10.0" to "7.10.2"
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-locale: PKGV changed from 7.10.0 [default] to 7.10.2 [default]
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-ptest: PV changed from "7.10.0" to "7.10.2"
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-ptest: PKGV changed from 7.10.0 [default] to 7.10.2 [default]
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-src: FILELIST: directory renamed /usr/src/debug/libatomic-ops/7.10.0/src/atomic_ops/sysdeps -> /usr/src/debug/libatomic-ops/7.10.2/src/atomic_ops/sysdeps, directory renamed /usr/src/debug/libatomic-ops/7.10.0/src -> /usr/src/debug/libatomic-ops/7.10.2/src, directory renamed /usr/src/debug/libatomic-ops/7.10.0/src/atomic_ops/sysdeps/gcc -> /usr/src/debug/libatomic-ops/7.10.2/src/atomic_ops/sysdeps/gcc, directory renamed /usr/src/debug/libatomic-ops/7.10.0/tests -> /usr/src/debug/libatomic-ops/7.10.2/tests, directory renamed /usr/src/debug/libatomic-ops/7.10.0/src/atomic_ops -> /usr/src/debug/libatomic-ops/7.10.2/src/atomic_ops
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-src: PV changed from "7.10.0" to "7.10.2"
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-src: PKGSIZE changed from 654765 to 657393 (+0%)
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-src: PKGV changed from 7.10.0 [default] to 7.10.2 [default]
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-staticdev: PV changed from "7.10.0" to "7.10.2"
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-staticdev: PKGSIZE changed from 42082 to 42074 (-0%)
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops-staticdev: PKGV changed from 7.10.0 [default] to 7.10.2 [default]
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops: PV changed from "7.10.0" to "7.10.2"
packages/x86-64-v3-poky-linux/libatomic-ops/libatomic-ops: PKGV changed from 7.10.0 [default] to 7.10.2 [default]

--===============8657866151123133559==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libatomic-ops-upgrade-7.10.0-7.10.2.patch"

RnJvbSAwMmUxZDcwMDA5OTVhNDg3YzQxNjc0ODFhZDRjMzg3ZDkxZjQ4ZGJhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMzAgRGVjIDIwMjYgMDU6MTc6MTAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJhdG9taWMtb3BzOiB1cGdyYWRlIDcuMTAuMCAtPiA3LjEwLjIKCj09IFs3LjEwLjJdIDIwMjYt
MTItMjkgPT0KPT0gWzcuOC42XSAyMDI2LTEyLTI5ID09Cj09IFs3LjYuMThdIDIwMjYtMTItMjkg
PT0KPT0gWzcuNC4yMl0gMjAyNi0xMi0yOCA9PQo9PSBbNy4ybV0gMjAyNi0xMi0yOCA9PQotLS0K
IC4uLi97bGliYXRvbWljLW9wc183LjEwLjAuYmIgPT4gbGliYXRvbWljLW9wc183LjEwLjIuYmJ9
ICAgICAgICB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlv
bigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmF0b21pYy1vcHMve2xpYmF0b21p
Yy1vcHNfNy4xMC4wLmJiID0+IGxpYmF0b21pYy1vcHNfNy4xMC4yLmJifSAoOTIlKQoKZGlmZiAt
LWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmF0b21pYy1vcHMvbGliYXRvbWljLW9wc183
LjEwLjAuYmIgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJhdG9taWMtb3BzL2xpYmF0b21pYy1v
cHNfNy4xMC4yLmJiCnNpbWlsYXJpdHkgaW5kZXggOTIlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBl
cy1zdXBwb3J0L2xpYmF0b21pYy1vcHMvbGliYXRvbWljLW9wc183LjEwLjAuYmIKcmVuYW1lIHRv
IG1ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmF0b21pYy1vcHMvbGliYXRvbWljLW9wc183LjEwLjIu
YmIKaW5kZXggNDg1MjNkYTI0OC4uZGQ1YzhmZGY2YSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVz
LXN1cHBvcnQvbGliYXRvbWljLW9wcy9saWJhdG9taWMtb3BzXzcuMTAuMC5iYgorKysgYi9tZXRh
L3JlY2lwZXMtc3VwcG9ydC9saWJhdG9taWMtb3BzL2xpYmF0b21pYy1vcHNfNy4xMC4yLmJiCkBA
IC0xMyw3ICsxMyw3IEBAIFNSQ19VUkkgPSAiJHtHSVRIVUJfQkFTRV9VUkl9L2Rvd25sb2FkL3Yk
e1BWfS9saWJhdG9taWNfb3BzLSR7UFZ9LnRhci5neiBcCiAgICAgICAgICAgICIKIEdJVEhVQl9C
QVNFX1VSSSA9ICJodHRwczovL2dpdGh1Yi5jb20vYmR3Z2MvbGliYXRvbWljX29wcy9yZWxlYXNl
cyIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjBkYjNlYmZmNzU1ZGIxNzBmNjVlNzRhNjRlYzQ1
MTE4MTJlOWVlMzE4NWMyMzJlZWZmZWFjZDI3NDE5MGRmYjAiCitTUkNfVVJJW3NoYTI1NnN1bV0g
PSAiZjQyZjA3ZTZlYmU5YWUxMGQzNmJhMjM0YmZhMjMzYzlmOGQ0NmY1NGIwMjk4OTU2ZWUzNzNi
NDJiYWFhYzZlOCIKIAogQ1ZFX1BST0RVQ1QgPSAibGliYXRvbWljX29wcyIKIAotLSAKMi40Ny4x
Cgo=

--===============8657866151123133559==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libatomic-ops-changelog.txt"

== [7.10.2] 2026-12-29 ==
== [7.8.6] 2026-12-29 ==
== [7.6.18] 2026-12-29 ==
== [7.4.22] 2026-12-28 ==
== [7.2m] 2026-12-28 ==

--===============8657866151123133559==--

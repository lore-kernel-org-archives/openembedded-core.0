Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3056.1796407240229528101
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=UZjiZuqE;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=B1Bq9Vq1;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a242373c4e-50a6d8f4-fd50-4740-89e4-18d7e8b6c9c6-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407246;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=LAAjgTr+W21PnjdGp8Ju11K5bxwpJsz2jWny1sSNYH4=;
	b=UZjiZuqEM9GnEqxg4bbrwFCb/pmmawT5t1uFXYuG4ZIlV7y70xvun+Q4HWL9OLl7
	jOF+9BELiqO1SpL3mz+28L8H3y6kfLwO/dlummr5Taqb7Oq1Ka5azZhuM787DhGWFtm
	k4Z3M4pPjU3MGFmicwKwub/lPcqNmyIX/bYmm5J4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407246;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=LAAjgTr+W21PnjdGp8Ju11K5bxwpJsz2jWny1sSNYH4=;
	b=B1Bq9Vq1EqmCj0pvp5BeGaDKRt26QQOmPol9j1oGycj0Xnx3v8KkWOF3u0yNk1Va
	BOmCrN6BlYy9PJoEAVYS8Ts+2YMwu3sonNV5M0dXOI5fn2KTCpAKd+chVdh38nd2i0m
	Z4iBKgJTa1YqwqC4ecuVYd2aJwl8dnV2oDN4+HvQ=
Content-Type: multipart/mixed; boundary="===============7968438530569182394=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pycairo: upgrading to 1.29.2 SUCCEEDED
Message-ID: <010101a242373c4e-50a6d8f4-fd50-4740-89e4-18d7e8b6c9c6-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:45 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252049

--===============7968438530569182394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pycairo* to *1.29.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pycairo-upgrade-1.29.1-1.29.2.patch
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
From 57b7eedeca4036dd0db50b8c91f28ab1ab480f42 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 14:26:10 +0000
Subject: [PATCH] python3-pycairo: upgrade 1.29.1 -> 1.29.2

.. _v1.29.2:

1.29.2 - 2026-10-04
-------------------
---
 .../{python3-pycairo_1.29.1.bb => python3-pycairo_1.29.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pycairo_1.29.1.bb => python3-pycairo_1.29.2.bb} (90%)

diff --git a/meta/recipes-devtools/python/python3-pycairo_1.29.1.bb b/meta/recipes-devtools/python/python3-pycairo_1.29.2.bb
similarity index 90%
rename from meta/recipes-devtools/python/python3-pycairo_1.29.1.bb
rename to meta/recipes-devtools/python/python3-pycairo_1.29.2.bb
index b70d1f177d..28c0ab0d7a 100644
--- a/meta/recipes-devtools/python/python3-pycairo_1.29.1.bb
+++ b/meta/recipes-devtools/python/python3-pycairo_1.29.2.bb
@@ -13,7 +13,7 @@ DEPENDS = "cairo python3"
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/pycairo-${PV}.tar.gz"
 GITHUB_BASE_URI = "https://github.com/pygobject/pycairo/releases/"
 
-SRC_URI[sha256sum] = "4fbd26b4af24c9787d84cf5448e34eb8dca064b732479aaecd03109520eebd5f"
+SRC_URI[sha256sum] = "3e69fff74fe64f5ba2dfa31f67c6bdf26413342574047437d2ac520d35e9a489"
 
 S = "${UNPACKDIR}/pycairo-${PV}"
 
-- 
2.47.1


--===============7968438530569182394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pycairo: SRC_URI changed from "https://github.com/pygobject/pycairo/releases//download/v1.29.1/pycairo-1.29.1.tar.gz" to "https://github.com/pygobject/pycairo/releases//download/v1.29.2/pycairo-1.29.2.tar.gz"
packages/x86-64-v3-poky-linux/python3-pycairo: PKGV changed from 1.29.1 [default] to 1.29.2 [default]
packages/x86-64-v3-poky-linux/python3-pycairo: PV changed from "1.29.1" to "1.29.2"
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-dbg: PKGV changed from 1.29.1 [default] to 1.29.2 [default]
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-dbg: PV changed from "1.29.1" to "1.29.2"
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-dev: PKGV changed from 1.29.1 [default] to 1.29.2 [default]
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-dev: PV changed from "1.29.1" to "1.29.2"
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-doc: PKGV changed from 1.29.1 [default] to 1.29.2 [default]
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-doc: PV changed from "1.29.1" to "1.29.2"
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-locale: PKGV changed from 1.29.1 [default] to 1.29.2 [default]
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-locale: PV changed from "1.29.1" to "1.29.2"
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-src: FILELIST: directory renamed /usr/src/debug/python3-pycairo/1.29.1/cairo -> /usr/src/debug/python3-pycairo/1.29.2/cairo
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-src: PKGV changed from 1.29.1 [default] to 1.29.2 [default]
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-src: PV changed from "1.29.1" to "1.29.2"
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-staticdev: PKGV changed from 1.29.1 [default] to 1.29.2 [default]
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo-staticdev: PV changed from "1.29.1" to "1.29.2"
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pycairo-1.29.1.dist-info -> /usr/lib/python3.15/site-packages/pycairo-1.29.2.dist-info
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo: PKGV changed from 1.29.1 [default] to 1.29.2 [default]
packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo: PV changed from "1.29.1" to "1.29.2"
Changes to packages/x86-64-v3-poky-linux/python3-pycairo (sysroot):
  /usr/lib/python3.15/site-packages/pycairo-1.29.1.dist-info moved to /usr/lib/python3.15/site-packages/pycairo-1.29.2.dist-info

--===============7968438530569182394==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pycairo-upgrade-1.29.1-1.29.2.patch"

RnJvbSA1N2I3ZWVkZWNhNDAzNmRkMGRiNTBiOGM5MWYyOGFiMWFiNDgwZjQyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNDoyNjoxMCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtcHljYWlybzogdXBncmFkZSAxLjI5LjEgLT4gMS4yOS4yCgouLiBfdjEuMjkuMjoKCjEu
MjkuMiAtIDIwMjYtMTAtMDQKLS0tLS0tLS0tLS0tLS0tLS0tLQotLS0KIC4uLi97cHl0aG9uMy1w
eWNhaXJvXzEuMjkuMS5iYiA9PiBweXRob24zLXB5Y2Fpcm9fMS4yOS4yLmJifSAgICB8IDIgKy0K
IDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtcHljYWlyb18xLjI5LjEuYmIgPT4g
cHl0aG9uMy1weWNhaXJvXzEuMjkuMi5iYn0gKDkwJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljYWlyb18xLjI5LjEuYmIgYi9tZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljYWlyb18xLjI5LjIuYmIKc2ltaWxhcml0eSBp
bmRleCA5MCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LXB5Y2Fpcm9fMS4yOS4xLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMtcHljYWlyb18xLjI5LjIuYmIKaW5kZXggYjcwZDFmMTc3ZC4uMjhjMGFiMGQ3YSAx
MDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y2Fpcm9f
MS4yOS4xLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weWNh
aXJvXzEuMjkuMi5iYgpAQCAtMTMsNyArMTMsNyBAQCBERVBFTkRTID0gImNhaXJvIHB5dGhvbjMi
CiBTUkNfVVJJID0gIiR7R0lUSFVCX0JBU0VfVVJJfS9kb3dubG9hZC92JHtQVn0vcHljYWlyby0k
e1BWfS50YXIuZ3oiCiBHSVRIVUJfQkFTRV9VUkkgPSAiaHR0cHM6Ly9naXRodWIuY29tL3B5Z29i
amVjdC9weWNhaXJvL3JlbGVhc2VzLyIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjRmYmQyNmI0
YWYyNGM5Nzg3ZDg0Y2Y1NDQ4ZTM0ZWI4ZGNhMDY0YjczMjQ3OWFhZWNkMDMxMDk1MjBlZWJkNWYi
CitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiM2U2OWZmZjc0ZmU2NGY1YmEyZGZhMzFmNjdjNmJkZjI2
NDEzMzQyNTc0MDQ3NDM3ZDJhYzUyMGQzNWU5YTQ4OSIKIAogUyA9ICIke1VOUEFDS0RJUn0vcHlj
YWlyby0ke1BWfSIKIAotLSAKMi40Ny4xCgo=

--===============7968438530569182394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pycairo/python3-pycairo: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pycairo-1.29.1.dist-info -> /usr/lib/python3.15/site-packages/pycairo-1.29.2.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-pycairo (sysroot):
  /usr/lib/python3.15/site-packages/pycairo-1.29.1.dist-info moved to /usr/lib/python3.15/site-packages/pycairo-1.29.2.dist-info

--===============7968438530569182394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pycairo-changelog.txt"

.. _v1.29.2:

1.29.2 - 2026-10-04
-------------------

--===============7968438530569182394==--

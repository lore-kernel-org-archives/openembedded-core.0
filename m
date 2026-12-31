Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29978.1798694804848439652
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:26:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=uzurn+Ye;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=F58uiEuM;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a2ca9099b1-f5c74aa2-1144-43d6-916c-b7e0a8daf99e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798694804;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=GqukCJ8DH/TXGPadrgXB6QNAqZ7R+EI3UdYq4oV3eyU=;
	b=uzurn+Ye5MBOQG5x5wkxu5HvEAWK0zTRIg04Kzp2YjgNMiOYr3e1LnlgDTjIQPox
	n/YLTR/lM8fYzOGmyF2ya3WOxTW7M9n2ChLtb5kcCtITcq6IV503Hw+f5+uj/K8az/l
	x6IAYXy3h4zpHJlQeUuMYeXqJevnnNVmmDeOybAw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798694804;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=GqukCJ8DH/TXGPadrgXB6QNAqZ7R+EI3UdYq4oV3eyU=;
	b=F58uiEuM5kjesqEJHsoRk37rDNryTSTUeJbnarE3H5YKShafTZ0o7XZI9ypLFb1c
	AABPFTSzD8tlYa0p8n7vn6MgHBGUEdcn9HNstKLT9O5vvycE3Eos5o0x4n5QHDggXz2
	DUHIvuTK8+KKgwvoqVHmTYoBp+34P/YgAk0t3xHs=
Content-Type: multipart/mixed; boundary="===============7806670905021488543=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] flex: upgrading to 2.7.28 FAILED
Message-ID: <010101a2ca9099b1-f5c74aa2-1144-43d6-916c-b7e0a8daf99e-000000@us-west-2.amazonses.com>
Date: Thu, 31 Dec 2026 05:26:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.31-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 05:26:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253871

--===============7806670905021488543==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *flex* to *2.7.28* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-flex-upgrade-2.7.18-2.7.28.patch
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
From 26772b12eb92eee603ba3eb064ac42975258cd5f Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 31 Dec 2026 05:17:25 +0000
Subject: [PATCH] flex: upgrade 2.7.18 -> 2.7.28

ghcr.io/westes/flex-
ci@sha256:e2d30a57e33df2da43239e492861a4b18d4ca9650a2358d89d122829e98f986f.Built
on 2026-12-28 by the Build CI image workflow, from commit
6d167a56cd93a9573205cc3e4bd83d708040d7b0.  Run:
https://github.com/westes/flex/actions/runs/52265405473 Base:
ubuntu:22.04, pinned at

sha256:e0f80c829509ef4df9e76bd8944eb7b8ec25cbb379b112a7f9448b2c77a77c9b.Added to
it: GNU gettext 1.0, libtool 2.6.2, and flex 2.6.5, which a
git checkout needs to build its scanner.  The Ubuntu packages are
the latest ones on the build date.

[github/codeql-action/init](https://github.com/github/codeql-action),
[github/codeql-action/analyze](https://github.com/github/codeql-action) and
[actions/upload-pages-artifact](https://github.com/actions/upload-pages-
artifact).Updates `github/codeql-action/init` from 4.39.6 to 4.39.7 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/819595899d1cfe1cc86996
00736abce75d59edb3...536ab0cf61cdc964bbc218ac93b5274e7c297b2c)Updates
`github/codeql-action/analyze` from 4.39.6 to 4.39.7 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/819595899d1cfe1cc86996
00736abce75d59edb3...536ab0cf61cdc964bbc218ac93b5274e7c297b2c)Updates
`actions/upload-pages-artifact` from 5.0.0 to 5.0.1 - [Release
notes](https://github.com/actions/upload-pages-artifact/releases) -

[Commits](https://github.com/actions/upload-pages-artifact/compare/fc324d3547104
276b827a68afc52ff2a11cc49c9...184611a949513b20f61dfa428290541c8711cfdf)---
updated-dependencies: - dependency-name: github/codeql-action/init   dependency-
version: 4.39.7   dependency-type: direct:production   update-type: version-
update:semver-patch   dependency-group: github-actions - dependency-name:
github/codeql-action/analyze   dependency-version: 4.39.7   dependency-type:
direct:production   update-type: version-update:semver-patch   dependency-group:
github-actions - dependency-name: actions/upload-pages-artifact   dependency-
version: 5.0.1   dependency-type: direct:production   update-type: version-
update:semver-patch   dependency-group: github-actions ...  Signed-off-by:
dependabot[bot] <support@github.com>

ghcr.io/westes/flex-
ci@sha256:053403987681b7ed996ffd670481753d05a0407d8f29e60c9b0ea0c9ecb7b604.Built
on 2026-12-21 by the Build CI image workflow, from commit
dff82724c44a51c4ea8f274124eadb0f5da2b24e.  Run:
https://github.com/westes/flex/actions/runs/50827641978 Base:
ubuntu:22.04, pinned at

sha256:e0f80c829509ef4df9e76bd8944eb7b8ec25cbb379b112a7f9448b2c77a77c9b.Added to
it: GNU gettext 1.0, libtool 2.6.2, and flex 2.6.5, which a
git checkout needs to build its scanner.  The Ubuntu packages are
the latest ones on the build date.

ghcr.io/westes/flex-
ci@sha256:0e9e00f6a43ab9c2d079341f657d3386c088e90d3ab0446ebb3aaa60fbef9c34.Built
on 2026-12-21 by the Build CI image workflow, from commit
acc82319f4df3ddea53e7356ff913a13fd80ad97.  Run:
https://github.com/westes/flex/actions/runs/50814520869 Base:
ubuntu:22.04, pinned at

sha256:e0f80c829509ef4df9e76bd8944eb7b8ec25cbb379b112a7f9448b2c77a77c9b.Added to
it: GNU gettext 1.0, libtool 2.6.2, and flex 2.6.5, which a
git checkout needs to build its scanner.  The Ubuntu packages are
the latest ones on the build date.

ghcr.io/westes/flex-
ci@sha256:3cf1467aa3680633c29119a5727cdd42d9f232d7a84c37d10cbcb0df90fa6924.Built
on 2026-12-21 by the Build CI image workflow, from commit
d8d7b0e3d93c50b07820d47c9191089b296d2edf.  Run:
https://github.com/westes/flex/actions/runs/50789536341 Base:
ubuntu:22.04, pinned at

sha256:e0f80c829509ef4df9e76bd8944eb7b8ec25cbb379b112a7f9448b2c77a77c9b.Added to
it: GNU gettext 1.0, libtool 2.6.2, and flex 2.6.5, which a
git checkout needs to build its scanner.  The Ubuntu packages are
the latest ones on the build date.

ghcr.io/westes/flex-
ci@sha256:e7d136e2de403d6967537c97d2bd456c890f830d7f9500439d130aa2d4eec038.

[github/codeql-action/analyze](https://github.com/github/codeql-action).Updates
`github/codeql-action/init` from 4.39.5 to 4.39.6 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/915412ff23e8b7659517e6
07487dbeae018f2934...819595899d1cfe1cc8699600736abce75d59edb3)Updates
`github/codeql-action/analyze` from 4.39.5 to 4.39.6 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/915412ff23e8b7659517e6
07487dbeae018f2934...819595899d1cfe1cc8699600736abce75d59edb3)--- updated-
dependencies: - dependency-name: github/codeql-action/init   dependency-versi

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 ..._compat.nc-skip-the-test-when-the-C-compiler-cann.patch | 7 ++-----
 .../flex/{flex_2.7.18.bb => flex_2.7.28.bb}                | 2 +-
 2 files changed, 3 insertions(+), 6 deletions(-)
 rename meta/recipes-devtools/flex/{flex_2.7.18.bb => flex_2.7.28.bb} (97%)

diff --git a/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch b/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
index b4f0ffe213..3228935298 100644
--- a/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
+++ b/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
@@ -1,4 +1,4 @@
-From f24fd4fe4e5fd9011b1aa9d7d2e6560d39487a07 Mon Sep 17 00:00:00 2001
+From 9507cbca7541d5f92f73b40f7a03f78f000cf8f7 Mon Sep 17 00:00:00 2001
 From: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
 Date: Mon, 30 Nov 2026 20:03:41 +0000
 Subject: [PATCH] names_compat.nc: skip the test when the C compiler cannot
@@ -18,7 +18,7 @@ Signed-off-by: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
  1 file changed, 6 insertions(+)
 
 diff --git a/tests/names_compat.nc b/tests/names_compat.nc
-index 0693548..6bdaf0f 100644
+index b4b2f67..28314f9 100644
 --- a/tests/names_compat.nc
 +++ b/tests/names_compat.nc
 @@ -27,6 +27,12 @@ esac
@@ -34,6 +34,3 @@ index 0693548..6bdaf0f 100644
  cat > "$work/own_type.l" <<'EOT'
  %top{
  struct yyguts_t;
--- 
-2.54.0
-
diff --git a/meta/recipes-devtools/flex/flex_2.7.18.bb b/meta/recipes-devtools/flex/flex_2.7.28.bb
similarity index 97%
rename from meta/recipes-devtools/flex/flex_2.7.18.bb
rename to meta/recipes-devtools/flex/flex_2.7.28.bb
index f863fe9ef2..b4248182c8 100644
--- a/meta/recipes-devtools/flex/flex_2.7.18.bb
+++ b/meta/recipes-devtools/flex/flex_2.7.28.bb
@@ -17,7 +17,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/flex-${PV}.tar.gz \
            file://0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch \
            "
 
-SRC_URI[sha256sum] = "c4c3c44ba8b8688b5004224a4667ba86a5a896b513ed67559bc63f474e58f261"
+SRC_URI[sha256sum] = "9e50e2b0180a73633dfce3762d6dfb4e3a7cda2381871dac51ac3849569a1b85"
 
 GITHUB_BASE_URI = "https://github.com/westes/flex/releases"
 
-- 
2.47.1


--===============7806670905021488543==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="flex-changelog.txt"

ghcr.io/westes/flex-
ci@sha256:e2d30a57e33df2da43239e492861a4b18d4ca9650a2358d89d122829e98f986f.Built
on 2026-12-28 by the Build CI image workflow, from commit
6d167a56cd93a9573205cc3e4bd83d708040d7b0.  Run:
https://github.com/westes/flex/actions/runs/52265405473 Base:
ubuntu:22.04, pinned at

sha256:e0f80c829509ef4df9e76bd8944eb7b8ec25cbb379b112a7f9448b2c77a77c9b.Added to
it: GNU gettext 1.0, libtool 2.6.2, and flex 2.6.5, which a
git checkout needs to build its scanner.  The Ubuntu packages are
the latest ones on the build date.

[github/codeql-action/init](https://github.com/github/codeql-action),
[github/codeql-action/analyze](https://github.com/github/codeql-action) and
[actions/upload-pages-artifact](https://github.com/actions/upload-pages-
artifact).Updates `github/codeql-action/init` from 4.39.6 to 4.39.7 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/819595899d1cfe1cc86996
00736abce75d59edb3...536ab0cf61cdc964bbc218ac93b5274e7c297b2c)Updates
`github/codeql-action/analyze` from 4.39.6 to 4.39.7 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/819595899d1cfe1cc86996
00736abce75d59edb3...536ab0cf61cdc964bbc218ac93b5274e7c297b2c)Updates
`actions/upload-pages-artifact` from 5.0.0 to 5.0.1 - [Release
notes](https://github.com/actions/upload-pages-artifact/releases) -

[Commits](https://github.com/actions/upload-pages-artifact/compare/fc324d3547104
276b827a68afc52ff2a11cc49c9...184611a949513b20f61dfa428290541c8711cfdf)---
updated-dependencies: - dependency-name: github/codeql-action/init   dependency-
version: 4.39.7   dependency-type: direct:production   update-type: version-
update:semver-patch   dependency-group: github-actions - dependency-name:
github/codeql-action/analyze   dependency-version: 4.39.7   dependency-type:
direct:production   update-type: version-update:semver-patch   dependency-group:
github-actions - dependency-name: actions/upload-pages-artifact   dependency-
version: 5.0.1   dependency-type: direct:production   update-type: version-
update:semver-patch   dependency-group: github-actions ...  Signed-off-by:
dependabot[bot] <support@github.com>

ghcr.io/westes/flex-
ci@sha256:053403987681b7ed996ffd670481753d05a0407d8f29e60c9b0ea0c9ecb7b604.Built
on 2026-12-21 by the Build CI image workflow, from commit
dff82724c44a51c4ea8f274124eadb0f5da2b24e.  Run:
https://github.com/westes/flex/actions/runs/50827641978 Base:
ubuntu:22.04, pinned at

sha256:e0f80c829509ef4df9e76bd8944eb7b8ec25cbb379b112a7f9448b2c77a77c9b.Added to
it: GNU gettext 1.0, libtool 2.6.2, and flex 2.6.5, which a
git checkout needs to build its scanner.  The Ubuntu packages are
the latest ones on the build date.

ghcr.io/westes/flex-
ci@sha256:0e9e00f6a43ab9c2d079341f657d3386c088e90d3ab0446ebb3aaa60fbef9c34.Built
on 2026-12-21 by the Build CI image workflow, from commit
acc82319f4df3ddea53e7356ff913a13fd80ad97.  Run:
https://github.com/westes/flex/actions/runs/50814520869 Base:
ubuntu:22.04, pinned at

sha256:e0f80c829509ef4df9e76bd8944eb7b8ec25cbb379b112a7f9448b2c77a77c9b.Added to
it: GNU gettext 1.0, libtool 2.6.2, and flex 2.6.5, which a
git checkout needs to build its scanner.  The Ubuntu packages are
the latest ones on the build date.

ghcr.io/westes/flex-
ci@sha256:3cf1467aa3680633c29119a5727cdd42d9f232d7a84c37d10cbcb0df90fa6924.Built
on 2026-12-21 by the Build CI image workflow, from commit
d8d7b0e3d93c50b07820d47c9191089b296d2edf.  Run:
https://github.com/westes/flex/actions/runs/50789536341 Base:
ubuntu:22.04, pinned at

sha256:e0f80c829509ef4df9e76bd8944eb7b8ec25cbb379b112a7f9448b2c77a77c9b.Added to
it: GNU gettext 1.0, libtool 2.6.2, and flex 2.6.5, which a
git checkout needs to build its scanner.  The Ubuntu packages are
the latest ones on the build date.

ghcr.io/westes/flex-
ci@sha256:e7d136e2de403d6967537c97d2bd456c890f830d7f9500439d130aa2d4eec038.

[github/codeql-action/analyze](https://github.com/github/codeql-action).Updates
`github/codeql-action/init` from 4.39.5 to 4.39.6 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/915412ff23e8b7659517e6
07487dbeae018f2934...819595899d1cfe1cc8699600736abce75d59edb3)Updates
`github/codeql-action/analyze` from 4.39.5 to 4.39.6 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/915412ff23e8b7659517e6
07487dbeae018f2934...819595899d1cfe1cc8699600736abce75d59edb3)--- updated-
dependencies: - dependency-name: github/codeql-action/init   dependency-version:
4.39.6   dependency-type: direct:production   update-type: version-
update:semver-patch   dependency-group: github-actions - dependency-name:
github/codeql-action/analyze   dependency-version: 4.39.6   dependency-type:
direct:production   update-type: version-update:semver-patch   dependency-group:
github-actions ...  Signed-off-by: dependabot[bot] <support@github.com>

ghcr.io/westes/flex-
ci@sha256:b3022b4a0631c728fc76172fc92b515d831d7b53a954b6dde6217791bf272fb7.

--===============7806670905021488543==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-flex-upgrade-2.7.18-2.7.28.patch"

RnJvbSAyNjc3MmIxMmViOTJlZWU2MDNiYTNlYjA2NGFjNDI5NzUyNThjZDVmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMzEgRGVjIDIwMjYgMDU6MTc6MjUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBm
bGV4OiB1cGdyYWRlIDIuNy4xOCAtPiAyLjcuMjgKCmdoY3IuaW8vd2VzdGVzL2ZsZXgtCmNpQHNo
YTI1NjplMmQzMGE1N2UzM2RmMmRhNDMyMzllNDkyODYxYTRiMThkNGNhOTY1MGEyMzU4ZDg5ZDEy
MjgyOWU5OGY5ODZmLkJ1aWx0Cm9uIDIwMjYtMTItMjggYnkgdGhlIEJ1aWxkIENJIGltYWdlIHdv
cmtmbG93LCBmcm9tIGNvbW1pdAo2ZDE2N2E1NmNkOTNhOTU3MzIwNWNjM2U0YmQ4M2Q3MDgwNDBk
N2IwLiAgUnVuOgpodHRwczovL2dpdGh1Yi5jb20vd2VzdGVzL2ZsZXgvYWN0aW9ucy9ydW5zLzUy
MjY1NDA1NDczIEJhc2U6CnVidW50dToyMi4wNCwgcGlubmVkIGF0CgpzaGEyNTY6ZTBmODBjODI5
NTA5ZWY0ZGY5ZTc2YmQ4OTQ0ZWI3YjhlYzI1Y2JiMzc5YjExMmE3Zjk0NDhiMmM3N2E3N2M5Yi5B
ZGRlZCB0bwppdDogR05VIGdldHRleHQgMS4wLCBsaWJ0b29sIDIuNi4yLCBhbmQgZmxleCAyLjYu
NSwgd2hpY2ggYQpnaXQgY2hlY2tvdXQgbmVlZHMgdG8gYnVpbGQgaXRzIHNjYW5uZXIuICBUaGUg
VWJ1bnR1IHBhY2thZ2VzIGFyZQp0aGUgbGF0ZXN0IG9uZXMgb24gdGhlIGJ1aWxkIGRhdGUuCgpb
Z2l0aHViL2NvZGVxbC1hY3Rpb24vaW5pdF0oaHR0cHM6Ly9naXRodWIuY29tL2dpdGh1Yi9jb2Rl
cWwtYWN0aW9uKSwKW2dpdGh1Yi9jb2RlcWwtYWN0aW9uL2FuYWx5emVdKGh0dHBzOi8vZ2l0aHVi
LmNvbS9naXRodWIvY29kZXFsLWFjdGlvbikgYW5kClthY3Rpb25zL3VwbG9hZC1wYWdlcy1hcnRp
ZmFjdF0oaHR0cHM6Ly9naXRodWIuY29tL2FjdGlvbnMvdXBsb2FkLXBhZ2VzLQphcnRpZmFjdCku
VXBkYXRlcyBgZ2l0aHViL2NvZGVxbC1hY3Rpb24vaW5pdGAgZnJvbSA0LjM5LjYgdG8gNC4zOS43
IC0gW1JlbGVhc2UKbm90ZXNdKGh0dHBzOi8vZ2l0aHViLmNvbS9naXRodWIvY29kZXFsLWFjdGlv
bi9yZWxlYXNlcykgLQoKW0NoYW5nZWxvZ10oaHR0cHM6Ly9naXRodWIuY29tL2dpdGh1Yi9jb2Rl
cWwtYWN0aW9uL2Jsb2IvbWFpbi9DSEFOR0VMT0cubWQpLQoKW0NvbW1pdHNdKGh0dHBzOi8vZ2l0
aHViLmNvbS9naXRodWIvY29kZXFsLWFjdGlvbi9jb21wYXJlLzgxOTU5NTg5OWQxY2ZlMWNjODY5
OTYKMDA3MzZhYmNlNzVkNTllZGIzLi4uNTM2YWIwY2Y2MWNkYzk2NGJiYzIxOGFjOTNiNTI3NGU3
YzI5N2IyYylVcGRhdGVzCmBnaXRodWIvY29kZXFsLWFjdGlvbi9hbmFseXplYCBmcm9tIDQuMzku
NiB0byA0LjM5LjcgLSBbUmVsZWFzZQpub3Rlc10oaHR0cHM6Ly9naXRodWIuY29tL2dpdGh1Yi9j
b2RlcWwtYWN0aW9uL3JlbGVhc2VzKSAtCgpbQ2hhbmdlbG9nXShodHRwczovL2dpdGh1Yi5jb20v
Z2l0aHViL2NvZGVxbC1hY3Rpb24vYmxvYi9tYWluL0NIQU5HRUxPRy5tZCktCgpbQ29tbWl0c10o
aHR0cHM6Ly9naXRodWIuY29tL2dpdGh1Yi9jb2RlcWwtYWN0aW9uL2NvbXBhcmUvODE5NTk1ODk5
ZDFjZmUxY2M4Njk5NgowMDczNmFiY2U3NWQ1OWVkYjMuLi41MzZhYjBjZjYxY2RjOTY0YmJjMjE4
YWM5M2I1Mjc0ZTdjMjk3YjJjKVVwZGF0ZXMKYGFjdGlvbnMvdXBsb2FkLXBhZ2VzLWFydGlmYWN0
YCBmcm9tIDUuMC4wIHRvIDUuMC4xIC0gW1JlbGVhc2UKbm90ZXNdKGh0dHBzOi8vZ2l0aHViLmNv
bS9hY3Rpb25zL3VwbG9hZC1wYWdlcy1hcnRpZmFjdC9yZWxlYXNlcykgLQoKW0NvbW1pdHNdKGh0
dHBzOi8vZ2l0aHViLmNvbS9hY3Rpb25zL3VwbG9hZC1wYWdlcy1hcnRpZmFjdC9jb21wYXJlL2Zj
MzI0ZDM1NDcxMDQKMjc2YjgyN2E2OGFmYzUyZmYyYTExY2M0OWM5Li4uMTg0NjExYTk0OTUxM2Iy
MGY2MWRmYTQyODI5MDU0MWM4NzExY2ZkZiktLS0KdXBkYXRlZC1kZXBlbmRlbmNpZXM6IC0gZGVw
ZW5kZW5jeS1uYW1lOiBnaXRodWIvY29kZXFsLWFjdGlvbi9pbml0ICAgZGVwZW5kZW5jeS0KdmVy
c2lvbjogNC4zOS43ICAgZGVwZW5kZW5jeS10eXBlOiBkaXJlY3Q6cHJvZHVjdGlvbiAgIHVwZGF0
ZS10eXBlOiB2ZXJzaW9uLQp1cGRhdGU6c2VtdmVyLXBhdGNoICAgZGVwZW5kZW5jeS1ncm91cDog
Z2l0aHViLWFjdGlvbnMgLSBkZXBlbmRlbmN5LW5hbWU6CmdpdGh1Yi9jb2RlcWwtYWN0aW9uL2Fu
YWx5emUgICBkZXBlbmRlbmN5LXZlcnNpb246IDQuMzkuNyAgIGRlcGVuZGVuY3ktdHlwZToKZGly
ZWN0OnByb2R1Y3Rpb24gICB1cGRhdGUtdHlwZTogdmVyc2lvbi11cGRhdGU6c2VtdmVyLXBhdGNo
ICAgZGVwZW5kZW5jeS1ncm91cDoKZ2l0aHViLWFjdGlvbnMgLSBkZXBlbmRlbmN5LW5hbWU6IGFj
dGlvbnMvdXBsb2FkLXBhZ2VzLWFydGlmYWN0ICAgZGVwZW5kZW5jeS0KdmVyc2lvbjogNS4wLjEg
ICBkZXBlbmRlbmN5LXR5cGU6IGRpcmVjdDpwcm9kdWN0aW9uICAgdXBkYXRlLXR5cGU6IHZlcnNp
b24tCnVwZGF0ZTpzZW12ZXItcGF0Y2ggICBkZXBlbmRlbmN5LWdyb3VwOiBnaXRodWItYWN0aW9u
cyAuLi4gIFNpZ25lZC1vZmYtYnk6CmRlcGVuZGFib3RbYm90XSA8c3VwcG9ydEBnaXRodWIuY29t
PgoKZ2hjci5pby93ZXN0ZXMvZmxleC0KY2lAc2hhMjU2OjA1MzQwMzk4NzY4MWI3ZWQ5OTZmZmQ2
NzA0ODE3NTNkMDVhMDQwN2Q4ZjI5ZTYwYzliMGVhMGM5ZWNiN2I2MDQuQnVpbHQKb24gMjAyNi0x
Mi0yMSBieSB0aGUgQnVpbGQgQ0kgaW1hZ2Ugd29ya2Zsb3csIGZyb20gY29tbWl0CmRmZjgyNzI0
YzQ0YTUxYzRlYThmMjc0MTI0ZWFkYjBmNWRhMmIyNGUuICBSdW46Cmh0dHBzOi8vZ2l0aHViLmNv
bS93ZXN0ZXMvZmxleC9hY3Rpb25zL3J1bnMvNTA4Mjc2NDE5NzggQmFzZToKdWJ1bnR1OjIyLjA0
LCBwaW5uZWQgYXQKCnNoYTI1NjplMGY4MGM4Mjk1MDllZjRkZjllNzZiZDg5NDRlYjdiOGVjMjVj
YmIzNzliMTEyYTdmOTQ0OGIyYzc3YTc3YzliLkFkZGVkIHRvCml0OiBHTlUgZ2V0dGV4dCAxLjAs
IGxpYnRvb2wgMi42LjIsIGFuZCBmbGV4IDIuNi41LCB3aGljaCBhCmdpdCBjaGVja291dCBuZWVk
cyB0byBidWlsZCBpdHMgc2Nhbm5lci4gIFRoZSBVYnVudHUgcGFja2FnZXMgYXJlCnRoZSBsYXRl
c3Qgb25lcyBvbiB0aGUgYnVpbGQgZGF0ZS4KCmdoY3IuaW8vd2VzdGVzL2ZsZXgtCmNpQHNoYTI1
NjowZTllMDBmNmE0M2FiOWMyZDA3OTM0MWY2NTdkMzM4NmMwODhlOTBkM2FiMDQ0NmViYjNhYWE2
MGZiZWY5YzM0LkJ1aWx0Cm9uIDIwMjYtMTItMjEgYnkgdGhlIEJ1aWxkIENJIGltYWdlIHdvcmtm
bG93LCBmcm9tIGNvbW1pdAphY2M4MjMxOWY0ZGYzZGRlYTUzZTczNTZmZjkxM2ExM2ZkODBhZDk3
LiAgUnVuOgpodHRwczovL2dpdGh1Yi5jb20vd2VzdGVzL2ZsZXgvYWN0aW9ucy9ydW5zLzUwODE0
NTIwODY5IEJhc2U6CnVidW50dToyMi4wNCwgcGlubmVkIGF0CgpzaGEyNTY6ZTBmODBjODI5NTA5
ZWY0ZGY5ZTc2YmQ4OTQ0ZWI3YjhlYzI1Y2JiMzc5YjExMmE3Zjk0NDhiMmM3N2E3N2M5Yi5BZGRl
ZCB0bwppdDogR05VIGdldHRleHQgMS4wLCBsaWJ0b29sIDIuNi4yLCBhbmQgZmxleCAyLjYuNSwg
d2hpY2ggYQpnaXQgY2hlY2tvdXQgbmVlZHMgdG8gYnVpbGQgaXRzIHNjYW5uZXIuICBUaGUgVWJ1
bnR1IHBhY2thZ2VzIGFyZQp0aGUgbGF0ZXN0IG9uZXMgb24gdGhlIGJ1aWxkIGRhdGUuCgpnaGNy
LmlvL3dlc3Rlcy9mbGV4LQpjaUBzaGEyNTY6M2NmMTQ2N2FhMzY4MDYzM2MyOTExOWE1NzI3Y2Rk
NDJkOWYyMzJkN2E4NGMzN2QxMGNiY2IwZGY5MGZhNjkyNC5CdWlsdApvbiAyMDI2LTEyLTIxIGJ5
IHRoZSBCdWlsZCBDSSBpbWFnZSB3b3JrZmxvdywgZnJvbSBjb21taXQKZDhkN2IwZTNkOTNjNTBi
MDc4MjBkNDdjOTE5MTA4OWIyOTZkMmVkZi4gIFJ1bjoKaHR0cHM6Ly9naXRodWIuY29tL3dlc3Rl
cy9mbGV4L2FjdGlvbnMvcnVucy81MDc4OTUzNjM0MSBCYXNlOgp1YnVudHU6MjIuMDQsIHBpbm5l
ZCBhdAoKc2hhMjU2OmUwZjgwYzgyOTUwOWVmNGRmOWU3NmJkODk0NGViN2I4ZWMyNWNiYjM3OWIx
MTJhN2Y5NDQ4YjJjNzdhNzdjOWIuQWRkZWQgdG8KaXQ6IEdOVSBnZXR0ZXh0IDEuMCwgbGlidG9v
bCAyLjYuMiwgYW5kIGZsZXggMi42LjUsIHdoaWNoIGEKZ2l0IGNoZWNrb3V0IG5lZWRzIHRvIGJ1
aWxkIGl0cyBzY2FubmVyLiAgVGhlIFVidW50dSBwYWNrYWdlcyBhcmUKdGhlIGxhdGVzdCBvbmVz
IG9uIHRoZSBidWlsZCBkYXRlLgoKZ2hjci5pby93ZXN0ZXMvZmxleC0KY2lAc2hhMjU2OmU3ZDEz
NmUyZGU0MDNkNjk2NzUzN2M5N2QyYmQ0NTZjODkwZjgzMGQ3Zjk1MDA0MzlkMTMwYWEyZDRlZWMw
MzguCgpbZ2l0aHViL2NvZGVxbC1hY3Rpb24vYW5hbHl6ZV0oaHR0cHM6Ly9naXRodWIuY29tL2dp
dGh1Yi9jb2RlcWwtYWN0aW9uKS5VcGRhdGVzCmBnaXRodWIvY29kZXFsLWFjdGlvbi9pbml0YCBm
cm9tIDQuMzkuNSB0byA0LjM5LjYgLSBbUmVsZWFzZQpub3Rlc10oaHR0cHM6Ly9naXRodWIuY29t
L2dpdGh1Yi9jb2RlcWwtYWN0aW9uL3JlbGVhc2VzKSAtCgpbQ2hhbmdlbG9nXShodHRwczovL2dp
dGh1Yi5jb20vZ2l0aHViL2NvZGVxbC1hY3Rpb24vYmxvYi9tYWluL0NIQU5HRUxPRy5tZCktCgpb
Q29tbWl0c10oaHR0cHM6Ly9naXRodWIuY29tL2dpdGh1Yi9jb2RlcWwtYWN0aW9uL2NvbXBhcmUv
OTE1NDEyZmYyM2U4Yjc2NTk1MTdlNgowNzQ4N2RiZWFlMDE4ZjI5MzQuLi44MTk1OTU4OTlkMWNm
ZTFjYzg2OTk2MDA3MzZhYmNlNzVkNTllZGIzKVVwZGF0ZXMKYGdpdGh1Yi9jb2RlcWwtYWN0aW9u
L2FuYWx5emVgIGZyb20gNC4zOS41IHRvIDQuMzkuNiAtIFtSZWxlYXNlCm5vdGVzXShodHRwczov
L2dpdGh1Yi5jb20vZ2l0aHViL2NvZGVxbC1hY3Rpb24vcmVsZWFzZXMpIC0KCltDaGFuZ2Vsb2dd
KGh0dHBzOi8vZ2l0aHViLmNvbS9naXRodWIvY29kZXFsLWFjdGlvbi9ibG9iL21haW4vQ0hBTkdF
TE9HLm1kKS0KCltDb21taXRzXShodHRwczovL2dpdGh1Yi5jb20vZ2l0aHViL2NvZGVxbC1hY3Rp
b24vY29tcGFyZS85MTU0MTJmZjIzZThiNzY1OTUxN2U2CjA3NDg3ZGJlYWUwMThmMjkzNC4uLjgx
OTU5NTg5OWQxY2ZlMWNjODY5OTYwMDczNmFiY2U3NWQ1OWVkYjMpLS0tIHVwZGF0ZWQtCmRlcGVu
ZGVuY2llczogLSBkZXBlbmRlbmN5LW5hbWU6IGdpdGh1Yi9jb2RlcWwtYWN0aW9uL2luaXQgICBk
ZXBlbmRlbmN5LXZlcnNpCgpbQ2hhbmdlbG9nIHRydW5jYXRlZCBhcyBpdCBleGNlZWRzIDUwMDAg
Y2hhcmFjdGVyczsKdGhlIGZ1bGwgY2hhbmdlbG9nIGNhbiBiZSBmb3VuZCBpbiBhbiBhdHRhY2ht
ZW50IHRvIHRoZSBBVUggZW1haWxdCi0tLQogLi4uX2NvbXBhdC5uYy1za2lwLXRoZS10ZXN0LXdo
ZW4tdGhlLUMtY29tcGlsZXItY2Fubi5wYXRjaCB8IDcgKystLS0tLQogLi4uL2ZsZXgve2ZsZXhf
Mi43LjE4LmJiID0+IGZsZXhfMi43LjI4LmJifSAgICAgICAgICAgICAgICB8IDIgKy0KIDIgZmls
ZXMgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEv
cmVjaXBlcy1kZXZ0b29scy9mbGV4L3tmbGV4XzIuNy4xOC5iYiA9PiBmbGV4XzIuNy4yOC5iYn0g
KDk3JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmxleC9mbGV4LzAwMDEt
bmFtZXNfY29tcGF0Lm5jLXNraXAtdGhlLXRlc3Qtd2hlbi10aGUtQy1jb21waWxlci1jYW5uLnBh
dGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2ZsZXgvZmxleC8wMDAxLW5hbWVzX2NvbXBhdC5u
Yy1za2lwLXRoZS10ZXN0LXdoZW4tdGhlLUMtY29tcGlsZXItY2Fubi5wYXRjaAppbmRleCBiNGYw
ZmZlMjEzLi4zMjI4OTM1Mjk4IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmxl
eC9mbGV4LzAwMDEtbmFtZXNfY29tcGF0Lm5jLXNraXAtdGhlLXRlc3Qtd2hlbi10aGUtQy1jb21w
aWxlci1jYW5uLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mbGV4L2ZsZXgvMDAw
MS1uYW1lc19jb21wYXQubmMtc2tpcC10aGUtdGVzdC13aGVuLXRoZS1DLWNvbXBpbGVyLWNhbm4u
cGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIGYyNGZkNGZlNGU1ZmQ5MDExYjFhYTlkN2QyZTY1
NjBkMzk0ODdhMDcgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDk1MDdjYmNhNzU0MWQ1
ZjkyZjczYjQwZjdhMDNmNzhmMDAwY2Y4ZjcgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9t
OiBWZW5rYXRhc2FpbmF0aCBSYXZpa2FudGkgPHZlbmthdGFzYWluYXRoLnJhdmlrYW50aUB3aW5k
cml2ZXIuY29tPgogRGF0ZTogTW9uLCAzMCBOb3YgMjAyNiAyMDowMzo0MSArMDAwMAogU3ViamVj
dDogW1BBVENIXSBuYW1lc19jb21wYXQubmM6IHNraXAgdGhlIHRlc3Qgd2hlbiB0aGUgQyBjb21w
aWxlciBjYW5ub3QKQEAgLTE4LDcgKzE4LDcgQEAgU2lnbmVkLW9mZi1ieTogVmVua2F0YXNhaW5h
dGggUmF2aWthbnRpIDx2ZW5rYXRhc2FpbmF0aC5yYXZpa2FudGlAd2luZHJpdmVyLmNvbT4KICAx
IGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspCiAKIGRpZmYgLS1naXQgYS90ZXN0cy9uYW1l
c19jb21wYXQubmMgYi90ZXN0cy9uYW1lc19jb21wYXQubmMKLWluZGV4IDA2OTM1NDguLjZiZGFm
MGYgMTAwNjQ0CitpbmRleCBiNGIyZjY3Li4yODMxNGY5IDEwMDY0NAogLS0tIGEvdGVzdHMvbmFt
ZXNfY29tcGF0Lm5jCiArKysgYi90ZXN0cy9uYW1lc19jb21wYXQubmMKIEBAIC0yNyw2ICsyNywx
MiBAQCBlc2FjCkBAIC0zNCw2ICszNCwzIEBAIGluZGV4IDA2OTM1NDguLjZiZGFmMGYgMTAwNjQ0
CiAgY2F0ID4gIiR3b3JrL293bl90eXBlLmwiIDw8J0VPVCcKICAldG9wewogIHN0cnVjdCB5eWd1
dHNfdDsKLS0tIAotMi41NC4wCi0KZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9m
bGV4L2ZsZXhfMi43LjE4LmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2ZsZXgvZmxleF8yLjcu
MjguYmIKc2ltaWxhcml0eSBpbmRleCA5NyUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRv
b2xzL2ZsZXgvZmxleF8yLjcuMTguYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9m
bGV4L2ZsZXhfMi43LjI4LmJiCmluZGV4IGY4NjNmZTllZjIuLmI0MjQ4MTgyYzggMTAwNjQ0Ci0t
LSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mbGV4L2ZsZXhfMi43LjE4LmJiCisrKyBiL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9mbGV4L2ZsZXhfMi43LjI4LmJiCkBAIC0xNyw3ICsxNyw3IEBAIFNS
Q19VUkkgPSAiJHtHSVRIVUJfQkFTRV9VUkl9L2Rvd25sb2FkL3Yke1BWfS9mbGV4LSR7UFZ9LnRh
ci5neiBcCiAgICAgICAgICAgIGZpbGU6Ly8wMDAxLW5hbWVzX2NvbXBhdC5uYy1za2lwLXRoZS10
ZXN0LXdoZW4tdGhlLUMtY29tcGlsZXItY2Fubi5wYXRjaCBcCiAgICAgICAgICAgICIKIAotU1JD
X1VSSVtzaGEyNTZzdW1dID0gImM0YzNjNDRiYThiODY4OGI1MDA0MjI0YTQ2NjdiYTg2YTVhODk2
YjUxM2VkNjc1NTliYzYzZjQ3NGU1OGYyNjEiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiOWU1MGUy
YjAxODBhNzM2MzNkZmNlMzc2MmQ2ZGZiNGUzYTdjZGEyMzgxODcxZGFjNTFhYzM4NDk1NjlhMWI4
NSIKIAogR0lUSFVCX0JBU0VfVVJJID0gImh0dHBzOi8vZ2l0aHViLmNvbS93ZXN0ZXMvZmxleC9y
ZWxlYXNlcyIKIAotLSAKMi40Ny4xCgo=

--===============7806670905021488543==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2018 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the qemux86_64 sysroot...done.
Removing 1 recipes from the x86-64-v3 sysroot...done.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-d84f700f340b10da635f06bc29265bccdbb0dec0"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:d84f700f340b10da635f06bc29265bccdbb0dec0"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 437 Local 228 Mirrors 0 Missed 209 Current 201 (52% match, 67% complete)
done.
Removing 37 stale sstate objects for arch qemux86_64...done.
Removing 70 stale sstate objects for arch x86-64-v3...done.
Removing 14 stale sstate objects for arch x86_64...done.
NOTE: Executing Tasks
NOTE: Running setscene task 291 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 315 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc-locale_2.44.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 330 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 337 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 339 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/cross-localedef-native_2.44.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 342 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 345 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 346 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 354 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/diffutils/diffutils_3.12.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 365 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 373 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 374 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 384 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 385 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 387 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 391 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl-cross/perlcross_1.6.5.bb:do_populate_sysroot_setscene)
NOTE: recipe glibc-locale-2.44+git-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe cross-localedef-native-2.44+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bash-5.3-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe sed-4.10-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe perl-5.44.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe diffutils-3.12-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe perlcross-native-1.6.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe glibc-locale-2.44+git-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 397 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4_1.4.21.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe bash-5.3-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 398 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe sed-4.10-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe make-4.4.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe diffutils-3.12-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 402 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe psmisc-23.7-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 406 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 410 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 411 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libcap-2.78-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 413 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 419 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 426 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 428 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 429 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 430 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.21.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 433 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 434 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe cross-localedef-native-2.44+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 436 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/cross-localedef-native_2.44.bb:do_recipe_qa_setscene)
NOTE: recipe m4-1.4.21-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe perl-5.44.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gawk-5.4.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe sed-4.10-r0: task do_recipe_qa_setscene: Started
NOTE: recipe cross-localedef-native-2.44+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-4.21.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe m4-1.4.21-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 437 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 440 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/diffutils/diffutils_3.12.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 443 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe perlcross-native-1.6.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 446 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 448 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_recipe_qa_setscene)
NOTE: recipe sed-4.10-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 449 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_recipe_qa_setscene)
NOTE: recipe cross-localedef-native-2.44+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 453 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe gawk-5.4.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 454 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe coreutils-9.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 455 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 457 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 462 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 463 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 464 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_populate_sysroot_setscene)
NOTE: recipe shadow-4.21.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 466 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 470 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 471 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe diffutils-3.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe readline-8.3-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe diffutils-3.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 473 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 475 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 479 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe bash-completion-2.19.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 480 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 481 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl-cross/perlcross_1.6.5.bb:do_recipe_qa_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 483 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_recipe_qa_setscene)
NOTE: recipe psmisc-23.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 489 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 490 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.21.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 492 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_recipe_qa_setscene)
NOTE: recipe glib-2.0-native-1_2.90.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 494 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 495 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 497 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 499 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 501 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 503 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe perlcross-native-1.6.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-4.21.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxcrypt-4.5.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 504 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_recipe_qa_setscene)
NOTE: recipe qemu-native-11.1.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 505 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 508 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 512 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe perlcross-native-1.6.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 515 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe shadow-4.21.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 517 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe attr-2.6.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 521 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/perl-generators-native_1.16.bb:do_populate_sysroot_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 524 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gperf/gperf_3.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 525 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 528 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libxcrypt-4.5.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 529 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 530 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 533 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 534 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 535 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe qemu-native-11.1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe glib-2.0-native-1_2.90.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 536 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe perl-generators-native-1.16-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 537 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 538 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gperf-native-3.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe glibc-2.44+git-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 540 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libmpc-native-1.4.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gawk-native-5.4.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 541 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe rpm-native-1_6.1.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 543 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rsync/rsync_3.5.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 544 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 546 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 547 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_populate_sysroot_setscene)
NOTE: recipe perl-generators-native-1.16-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe glibc-2.44+git-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 549 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 550 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_recipe_qa_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 551 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/gettext/gettext_1.0.bb:do_populate_sysroot_setscene)
NOTE: recipe rpm-native-1_6.1.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 554 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 556 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/perl-generators-native_1.16.bb:do_recipe_qa_setscene)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gperf-native-3.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libmpc-native-1.4.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 557 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/unifdef/unifdef_2.12.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 558 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxcrypt-4.5.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe elfutils-native-0.197-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 559 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe rsync-native-3.5.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe perl-generators-native-1.16-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gawk-native-5.4.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libpcre2-native-10.49-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 560 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 563 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 566 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gperf/gperf_3.3.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libxcrypt-4.5.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe elfutils-native-0.197-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 567 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 569 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 570 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe gettext-native-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gnutls-native-3.8.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe glib-2.0-native-1_2.90.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe perl-generators-native-1.16-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe unifdef-native-2.12-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 16 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_recipe_qa)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 574 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_recipe_qa_setscene)
NOTE: recipe mpfr-native-4.2.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gnutls-native-3.8.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe rsync-native-3.5.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe glib-2.0-native-1_2.90.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 576 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rsync/rsync_3.5.2.bb:do_recipe_qa_setscene)
NOTE: recipe gperf-native-3.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 57 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_fetch)
NOTE: Running task 64 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-source_16.2.bb:do_fetch)
NOTE: recipe gtk-doc-native-1.37.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libmpc-native-1.4.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-native-10.49-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 578 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_recipe_qa_setscene)
NOTE: recipe p11-kit-native-0.26.6-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe bison-native-3.8.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gawk-native-5.4.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_recipe_qa_setscene: Started
NOTE: Running noexec task 87 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_fetch)
NOTE: Running noexec task 95 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_fetch)
NOTE: Running task 97 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_fetch)
NOTE: recipe unifdef-native-2.12-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gperf-native-3.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 580 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/unifdef/unifdef_2.12.bb:do_recipe_qa_setscene)
NOTE: recipe libmpc-native-1.4.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running noexec task 107 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_fetch)
NOTE: recipe gcc-source-16.2.0-16.2.0-r0: task do_fetch: Started
NOTE: Running task 110 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_fetch)
NOTE: recipe p11-kit-native-0.26.6-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe flex-native-2.7.28-r0: task do_recipe_qa: Started
NOTE: recipe mpfr-native-4.2.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running noexec task 115 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_fetch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_fetch: Started
NOTE: Running setscene task 582 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_recipe_qa_setscene)
NOTE: recipe bison-native-3.8.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running task 117 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_fetch)
NOTE: Running task 122 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_fetch)
NOTE: recipe gawk-native-5.4.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 583 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_recipe_qa_setscene)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 124 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_fetch)
NOTE: recipe rsync-native-3.5.2-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 151 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb:do_fetch)
NOTE: recipe gtk-doc-native-1.37.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 584 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/meson/meson_1.12.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libpcre2-native-10.49-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_fetch: Started
NOTE: recipe glibc-2.44+git-r0: task do_fetch: Started
NOTE: recipe unifdef-native-2.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe rsync-native-3.5.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 586 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libxslt/libxslt_1.1.45.bb:do_populate_sysroot_setscene)
NOTE: recipe libxcrypt-4.5.2-r0: task do_fetch: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_fetch: Started
NOTE: recipe glibc-2.44+git-r0: task do_fetch: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_fetch: Succeeded
NOTE: recipe gettext-native-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 588 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/gettext/gettext_1.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 589 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb:do_recipe_qa_setscene)
NOTE: Running task 155 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_unpack)
NOTE: recipe libpcre2-native-10.49-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe mpfr-native-4.2.2-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 156 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_unpack)
NOTE: recipe bison-native-3.8.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_fetch: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_fetch: Succeeded
NOTE: recipe unifdef-native-2.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 157 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_unpack)
NOTE: Running task 168 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_fetch)
NOTE: recipe p11-kit-native-0.26.6-r0: task do_fetch: Started
NOTE: recipe meson-native-1.12.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_fetch: Succeeded
NOTE: recipe mpfr-native-4.2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 169 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_unpack)
NOTE: recipe bison-native-3.8.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 174 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_fetch)
NOTE: Running task 176 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_fetch)
NOTE: recipe libtool-cross-2.6.2-r0: task do_unpack: Started
NOTE: recipe flex-native-2.7.28-r0: task do_recipe_qa: Succeeded
NOTE: Running task 177 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_fetch)
NOTE: recipe glibc-2.44+git-r0: task do_unpack: Started
NOTE: recipe libxslt-native-1.1.45-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_unpack: Started
NOTE: recipe gettext-native-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gtk-doc-native-1.37.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gnutls-native-3.8.14-r0: task do_fetch: Started
NOTE: recipe gettext-native-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gtk-doc-native-1.37.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_fetch: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_unpack: Started
NOTE: recipe bison-native-3.8.2-r0: task do_fetch: Started
NOTE: Running task 185 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_fetch)
NOTE: Running task 188 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_fetch)
NOTE: recipe libtool-cross-2.6.2-r0: task do_unpack: Succeeded
NOTE: recipe flex-native-2.7.28-r0: task do_fetch: Started
NOTE: Running task 191 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.1.bb:do_fetch)
NOTE: recipe libxslt-native-1.1.45-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe flex-native-2.7.28-r0: task do_fetch: Succeeded
NOTE: Running setscene task 591 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_populate_sysroot_setscene)
NOTE: recipe meson-native-1.12.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 592 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libxslt/libxslt_1.1.45.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 594 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-setuptools_84.2.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_fetch: Succeeded
NOTE: Running setscene task 595 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/ninja/ninja_1.13.2.bb:do_populate_sysroot_setscene)
NOTE: recipe bison-native-3.8.2-r0: task do_fetch: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_fetch: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_unpack: Succeeded
NOTE: Running setscene task 596 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/meson/meson_1.12.1.bb:do_recipe_qa_setscene)
NOTE: Running task 192 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_unpack)
NOTE: recipe gnutls-native-3.8.14-r0: task do_fetch: Succeeded
NOTE: Running task 193 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_unpack)
NOTE: recipe elfutils-native-0.197-r0: task do_fetch: Started
NOTE: recipe rpm-native-1_6.1.1-r0: task do_fetch: Started
NOTE: recipe ninja-native-1.13.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxml2-native-2.15.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxslt-native-1.1.45-r0: task do_recipe_qa_setscene: Started
NOTE: recipe meson-native-1.12.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe flex-native-2.7.28-r0: task do_unpack: Started
NOTE: recipe bison-native-3.8.2-r0: task do_unpack: Started
NOTE: recipe libxslt-native-1.1.45-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 199 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_unpack)
NOTE: recipe meson-native-1.12.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 203 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_unpack)
NOTE: recipe elfutils-native-0.197-r0: task do_fetch: Succeeded
NOTE: Running task 205 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_fetch)
NOTE: recipe ninja-native-1.13.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 598 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/ninja/ninja_1.13.2.bb:do_recipe_qa_setscene)
NOTE: recipe flex-native-2.7.28-r0: task do_unpack: Succeeded
NOTE: recipe libxml2-native-2.15.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 599 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/re2c/re2c_4.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 601 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 602 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-build_1.6.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libxcrypt-4.5.2-r0: task do_fetch: Succeeded
NOTE: Running setscene task 603 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_recipe_qa_setscene)
NOTE: recipe attr-2.6.0-r0: task do_fetch: Started
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_unpack: Started
NOTE: recipe gnutls-native-3.8.14-r0: task do_unpack: Started
NOTE: recipe ninja-native-1.13.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_fetch: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_fetch: Succeeded
NOTE: recipe re2c-native-4.6-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 605 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-setuptools_84.2.1.bb:do_recipe_qa_setscene)
NOTE: Running task 206 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_unpack)
NOTE: recipe pkgconf-native-3.0.11-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe ninja-native-1.13.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-build-native-1.6.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 226 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_unpack)
NOTE: recipe libxml2-native-2.15.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bison-native-3.8.2-r0: task do_unpack: Succeeded
NOTE: Running task 227 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_unpack)
NOTE: recipe libxcrypt-4.5.2-r0: task do_unpack: Started
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_unpack: Started
NOTE: recipe libxml2-native-2.15.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 234 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_fetch)
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_unpack: Succeeded
NOTE: Running task 239 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_fetch)
NOTE: recipe python3-build-native-1.6.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe pkgconf-native-3.0.11-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 606 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_populate_sysroot_setscene)
NOTE: recipe attr-2.6.0-r0: task do_unpack: Started
NOTE: Running setscene task 608 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyproject-hooks_1.3.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 609 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-build_1.6.1.bb:do_recipe_qa_setscene)
NOTE: recipe re2c-native-4.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 611 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb:do_recipe_qa_setscene)
NOTE: recipe attr-2.6.0-r0: task do_unpack: Succeeded
NOTE: recipe qemu-native-11.1.4-r0: task do_fetch: Started
NOTE: Running setscene task 612 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/automake/automake_1.20.bb:do_populate_sysroot_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_fetch: Started
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-build-native-1.6.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-packaging-native-26.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe pkgconf-native-3.0.11-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_fetch: Succeeded
NOTE: Running setscene task 614 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/re2c/re2c_4.6.bb:do_recipe_qa_setscene)
NOTE: recipe automake-native-1.20-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-build-native-1.6.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 248 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb:do_write_config)
NOTE: recipe pkgconf-native-3.0.11-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 253 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_create_recipe_spdx)
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 616 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyproject-hooks_1.3.3.bb:do_recipe_qa_setscene)
NOTE: recipe python3-packaging-native-26.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 617 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-installer_1.1.0.bb:do_populate_sysroot_setscene)
NOTE: recipe re2c-native-4.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe automake-native-1.20-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 618 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/autoconf/autoconf_2.73.bb:do_populate_sysroot_setscene)
NOTE: recipe p11-kit-native-0.26.6-r0: task do_write_config: Started
NOTE: recipe re2c-native-4.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 621 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_recipe_qa_setscene)
NOTE: recipe flex-native-2.7.28-r0: task do_create_recipe_spdx: Started
NOTE: recipe p11-kit-native-0.26.6-r0: task do_write_config: Succeeded
NOTE: recipe python3-installer-native-1.1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 622 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/automake/automake_1.20.bb:do_recipe_qa_setscene)
NOTE: recipe autoconf-native-2.73-r1: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 263 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_unpack)
NOTE: recipe python3-packaging-native-26.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe automake-native-1.20-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-installer-native-1.1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 623 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-flit-core_4.2.0.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-packaging-native-26.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 625 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-installer_1.1.0.bb:do_recipe_qa_setscene)
NOTE: recipe gcc-source-16.2.0-16.2.0-r0: task do_fetch: Succeeded
NOTE: recipe autoconf-native-2.73-r1: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 626 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4-native_1.4.21.bb:do_populate_sysroot_setscene)
NOTE: recipe automake-native-1.20-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 628 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/autoconf/autoconf_2.73.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_unpack: Started
NOTE: Running task 267 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-source_16.2.bb:do_unpack)
NOTE: recipe gnutls-native-3.8.14-r0: task do_unpack: Succeeded
NOTE: Running task 277 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_write_config)
NOTE: recipe libxcrypt-4.5.2-r0: task do_unpack: Succeeded
NOTE: Running task 283 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_unpack: Succeeded
NOTE: recipe p11-kit-native-0.26.6-r0: task do_fetch: Succeeded
NOTE: Running task 288 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_fetch)
NOTE: recipe python3-flit-core-native-4.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 289 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb:do_unpack)
NOTE: recipe m4-native-1.4.21-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-source-16.2.0-16.2.0-r0: task do_unpack: Started
NOTE: recipe python3-installer-native-1.1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_unpack: Succeeded
NOTE: recipe autoconf-native-2.73-r1: task do_recipe_qa_setscene: Started
NOTE: Running task 291 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_fetch)
NOTE: recipe libpam-1.7.4-r0: task do_write_config: Started
NOTE: recipe acl-2.4.0-r0: task do_fetch: Started
NOTE: recipe python3-installer-native-1.1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_fetch: Started
NOTE: Running task 299 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_fetch)
NOTE: recipe acl-2.4.0-r0: task do_fetch: Succeeded
NOTE: recipe autoconf-native-2.73-r1: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_write_config: Succeeded
NOTE: Running task 303 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_unpack)
NOTE: Running task 310 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_fetch)
NOTE: recipe python3-flit-core-native-4.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 312 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_fetch)
NOTE: Running setscene task 630 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-flit-core_4.2.0.bb:do_recipe_qa_setscene)
NOTE: recipe m4-native-1.4.21-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_fetch: Succeeded
NOTE: recipe p11-kit-native-0.26.6-r0: task do_unpack: Started
NOTE: Running setscene task 632 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gnu-config/gnu-config_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 633 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4-native_1.4.21.bb:do_recipe_qa_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_fetch: Started
NOTE: recipe flex-native-2.7.28-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libcap-2.78-r0: task do_fetch: Started
NOTE: Running task 313 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_create_recipe_spdx)
NOTE: recipe mpfr-4.2.2-r0: task do_fetch: Succeeded
NOTE: Running task 314 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_unpack)
NOTE: recipe linux-libc-headers-7.2-r0: task do_fetch: Succeeded
NOTE: recipe libcap-2.78-r0: task do_fetch: Succeeded
NOTE: recipe zlib-1.4-r0: task do_fetch: Started
NOTE: Running task 315 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_unpack)
NOTE: Running task 316 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_unpack)
NOTE: recipe acl-2.4.0-r0: task do_unpack: Started
NOTE: recipe m4-native-1.4.21-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_fetch: Started
NOTE: recipe gnu-config-native-20260629+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-flit-core-native-4.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_fetch: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_unpack: Succeeded
NOTE: Running task 317 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_unpack)
NOTE: Running task 318 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_unpack)
NOTE: recipe m4-native-1.4.21-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_unpack: Started
NOTE: Running task 329 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_fetch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_unpack: Started
NOTE: recipe bison-native-3.8.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe mpfr-4.2.2-r0: task do_unpack: Started
NOTE: recipe python3-flit-core-native-4.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 333 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_fetch)
NOTE: recipe libcap-2.78-r0: task do_unpack: Started
NOTE: recipe zlib-1.4-r0: task do_unpack: Started
NOTE: recipe gnu-config-native-20260629+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 635 of 638 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gnu-config/gnu-config_git.bb:do_recipe_qa_setscene)
NOTE: recipe gdbm-1.26-r0: task do_fetch: Started
NOTE: recipe zlib-1.4-r0: task do_unpack: Succeeded
NOTE: recipe libcap-2.78-r0: task do_unpack: Succeeded
NOTE: Running setscene task 636 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/quilt/quilt-native_0.69.bb:do_populate_sysroot_setscene)
NOTE: Running task 342 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_fetch)
NOTE: recipe bzip2-1.0.8-r0: task do_fetch: Started
NOTE: recipe gdbm-1.26-r0: task do_fetch: Succeeded
NOTE: Running task 343 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_unpack)
NOTE: recipe mpfr-4.2.2-r0: task do_unpack: Succeeded
NOTE: Running task 345 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_fetch)
NOTE: recipe gnu-config-native-20260629+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe quilt-native-0.69-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bash-5.3-r0: task do_fetch: Started
NOTE: recipe gmp-6.3.0-r0: task do_unpack: Succeeded
NOTE: recipe gnu-config-native-20260629+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_unpack: Started
NOTE: Running task 350 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_recipe_qa)
NOTE: Running task 352 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_fetch)
NOTE: recipe readline-8.3-r0: task do_fetch: Started
NOTE: recipe gdbm-1.26-r0: task do_unpack: Succeeded
NOTE: Running task 355 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4_1.4.21.bb:do_fetch)
NOTE: recipe quilt-native-0.69-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 638 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/quilt/quilt-native_0.69.bb:do_recipe_qa_setscene)
NOTE: recipe readline-8.3-r0: task do_fetch: Succeeded
NOTE: Running task 356 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.2.bb:do_fetch)
NOTE: recipe base-passwd-3.6.8-r0: task do_fetch: Started
NOTE: recipe flex-2.7.28-r0: task do_recipe_qa: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_fetch: Succeeded
NOTE: recipe bash-5.3-r0: task do_fetch: Succeeded
NOTE: Running task 358 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_unpack)
NOTE: Running task 359 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_unpack)
NOTE: recipe m4-1.4.21-r0: task do_fetch: Started
NOTE: recipe quilt-native-0.69-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gawk-5.4.2-r0: task do_fetch: Started
NOTE: recipe bison-native-3.8.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe quilt-native-0.69-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 360 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx)
NOTE: Setscene tasks completed
NOTE: recipe m4-1.4.21-r0: task do_fetch: Succeeded
NOTE: recipe readline-8.3-r0: task do_unpack: Started
NOTE: recipe bash-5.3-r0: task do_unpack: Started
NOTE: Running task 426 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_patch)
NOTE: Running task 440 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_patch)
NOTE: recipe gawk-5.4.2-r0: task do_fetch: Succeeded
NOTE: Running task 441 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_prepare_recipe_sysroot)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe readline-8.3-r0: task do_unpack: Succeeded
NOTE: recipe bison-native-3.8.2-r0: task do_patch: Started
NOTE: recipe flex-native-2.7.28-r0: task do_patch: Started
NOTE: Running task 701 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_patch)
NOTE: recipe flex-native-2.7.28-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_fetch: Succeeded
NOTE: Running task 720 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_patch)
NOTE: recipe libtool-cross-2.6.2-r0: task do_patch: Started
NOTE: recipe flex-native-2.7.28-r0: task do_patch: Succeeded
NOTE: recipe flex-2.7.28-r0: task do_recipe_qa: Succeeded
NOTE: Running task 721 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_deploy_source_date_epoch)
NOTE: Running task 724 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_patch)
NOTE: recipe libxcrypt-4.5.2-r0: task do_patch: Started
NOTE: recipe bash-5.3-r0: task do_unpack: Succeeded
NOTE: Running task 746 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_patch)
NOTE: recipe flex-native-2.7.28-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 749 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_patch)
NOTE: recipe flex-native-2.7.28-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_patch: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_patch: Succeeded
NOTE: recipe bison-native-3.8.2-r0: task do_patch: Succeeded
NOTE: Running task 755 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_unpack)
NOTE: Running task 793 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_patch)
NOTE: recipe gnutls-native-3.8.14-r0: task do_patch: Started
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_patch: Started
NOTE: recipe libxcrypt-4.5.2-r0: task do_patch: Succeeded
NOTE: Running task 796 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_patch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_patch: Succeeded
NOTE: Running task 833 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_unpack)
NOTE: Running task 835 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_patch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_patch: Started
NOTE: recipe elfutils-native-0.197-r0: task do_unpack: Started
NOTE: recipe attr-2.6.0-r0: task do_patch: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_unpack: Started
NOTE: recipe libpam-1.7.4-r0: task do_patch: Started
NOTE: recipe gnutls-native-3.8.14-r0: task do_patch: Succeeded
NOTE: Running task 889 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_create_recipe_spdx)
NOTE: recipe opkg-utils-0.7.0-r0: task do_patch: Succeeded
NOTE: Running task 891 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_patch)
NOTE: recipe attr-2.6.0-r0: task do_patch: Succeeded
NOTE: Running task 893 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_patch)
NOTE: recipe libpam-1.7.4-r0: task do_patch: Succeeded
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_create_recipe_spdx: Started
NOTE: Running task 895 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_patch)
NOTE: recipe bzip2-1.0.8-r0: task do_fetch: Succeeded
NOTE: Running task 899 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_patch)
NOTE: recipe libtool-cross-2.6.2-r0: task do_patch: Succeeded
NOTE: recipe flex-native-2.7.28-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 902 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_patch)
NOTE: recipe acl-2.4.0-r0: task do_patch: Started
NOTE: Running task 903 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_configure)
NOTE: recipe gmp-6.3.0-r0: task do_patch: Started
NOTE: recipe mpfr-4.2.2-r0: task do_patch: Started
NOTE: recipe p11-kit-native-0.26.6-r0: task do_unpack: Succeeded
NOTE: recipe libcap-2.78-r0: task do_patch: Started
NOTE: Running task 904 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb:do_patch)
NOTE: recipe zlib-1.4-r0: task do_patch: Started
NOTE: recipe acl-2.4.0-r0: task do_patch: Succeeded
NOTE: recipe flex-native-2.7.28-r0: task do_configure: Started
NOTE: Running task 912 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_unpack)
NOTE: recipe mpfr-4.2.2-r0: task do_patch: Succeeded
NOTE: Running task 914 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_patch)
NOTE: recipe libcap-2.78-r0: task do_patch: Succeeded
NOTE: Running task 918 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_fetch)
NOTE: recipe p11-kit-native-0.26.6-r0: task do_patch: Started
NOTE: recipe zlib-1.4-r0: task do_patch: Succeeded
NOTE: Running task 920 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_patch)
NOTE: recipe bzip2-1.0.8-r0: task do_unpack: Started
NOTE: recipe p11-kit-native-0.26.6-r0: task do_patch: Succeeded
NOTE: Running task 924 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_patch)
NOTE: recipe gdbm-1.26-r0: task do_patch: Started
NOTE: recipe flex-2.7.28-r0: task do_fetch: Started
NOTE: recipe flex-2.7.28-r0: task do_fetch: Succeeded
NOTE: recipe bash-5.3-r0: task do_patch: Started
NOTE: Running task 926 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_fetch)
NOTE: recipe readline-8.3-r0: task do_patch: Started
NOTE: recipe gdbm-1.26-r0: task do_patch: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_patch: Succeeded
NOTE: Running task 928 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_unpack)
NOTE: Running task 930 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_unpack)
NOTE: recipe coreutils-9.12-r0: task do_fetch: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 931 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_create_recipe_spdx)
NOTE: recipe flex-2.7.28-r0: task do_unpack: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_unpack: Started
NOTE: recipe coreutils-9.12-r0: task do_fetch: Succeeded
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_create_recipe_spdx: Started
NOTE: Running task 932 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4_1.4.21.bb:do_unpack)
NOTE: recipe base-passwd-3.6.8-r0: task do_unpack: Succeeded
NOTE: Running task 933 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_patch)
NOTE: recipe flex-2.7.28-r0: task do_unpack: Succeeded
NOTE: Running task 934 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_patch)
NOTE: recipe m4-1.4.21-r0: task do_unpack: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_patch: Started
NOTE: recipe readline-8.3-r0: task do_patch: Succeeded
NOTE: Running task 935 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.2.bb:do_unpack)
NOTE: recipe flex-2.7.28-r0: task do_patch: Started
NOTE: recipe bash-5.3-r0: task do_patch: Succeeded
NOTE: Running task 937 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_fetch)
NOTE: recipe gawk-5.4.2-r0: task do_unpack: Started
NOTE: recipe bzip2-1.0.8-r0: task do_unpack: Succeeded
NOTE: Running task 938 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_patch)
NOTE: recipe bash-completion-2.19.0-r0: task do_fetch: Started
NOTE: recipe m4-1.4.21-r0: task do_unpack: Succeeded
NOTE: Running task 939 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4_1.4.21.bb:do_patch)
NOTE: recipe bash-completion-2.19.0-r0: task do_fetch: Succeeded
NOTE: Running task 945 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.21.1.bb:do_fetch)
NOTE: recipe flex-2.7.28-r0: task do_patch: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_patch: Started
NOTE: Running task 946 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: recipe m4-1.4.21-r0: task do_patch: Started
NOTE: recipe shadow-4.21.1-r0: task do_fetch: Started
NOTE: recipe elfutils-native-0.197-r0: task do_unpack: Succeeded
NOTE: Running task 947 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running task 948 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx)
NOTE: Running task 949 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_unpack)
NOTE: recipe shadow-4.21.1-r0: task do_fetch: Succeeded
NOTE: Running task 955 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_unpack)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe elfutils-native-0.197-r0: task do_patch: Started
NOTE: recipe coreutils-9.12-r0: task do_unpack: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_unpack: Started
NOTE: recipe bzip2-1.0.8-r0: task do_patch: Succeeded
NOTE: recipe gawk-5.4.2-r0: task do_unpack: Succeeded
NOTE: Running task 959 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_deploy_source_date_epoch)
NOTE: Running task 960 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.2.bb:do_patch)
NOTE: recipe flex-2.7.28-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe gawk-5.4.2-r0: task do_patch: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_unpack: Succeeded
NOTE: Running task 961 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_patch)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe m4-1.4.21-r0: task do_patch: Succeeded
NOTE: Running task 962 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.21.1.bb:do_unpack)
NOTE: Running task 963 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_create_recipe_spdx)
NOTE: recipe bash-completion-2.19.0-r0: task do_patch: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_patch: Succeeded
NOTE: Running task 964 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: recipe shadow-4.21.1-r0: task do_unpack: Started
NOTE: recipe glibc-2.44+git-r0: task do_create_recipe_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_patch: Succeeded
NOTE: Running task 970 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_fetch)
NOTE: recipe flex-2.7.28-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running task 971 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_fetch)
NOTE: Running task 972 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe gawk-5.4.2-r0: task do_patch: Succeeded
NOTE: Running task 974 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_fetch)
NOTE: recipe elfutils-native-0.197-r0: task do_patch: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_fetch: Started
NOTE: Running task 981 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_fetch)
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe libcap-ng-1.0-r0: task do_fetch: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_fetch: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_fetch: Succeeded
NOTE: Running task 982 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_fetch)
NOTE: recipe util-linux-2.42.4-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: recipe glibc-2.44+git-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 983 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_fetch)
NOTE: recipe coreutils-9.12-r0: task do_unpack: Succeeded
NOTE: Running task 984 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx)
NOTE: Running task 985 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_patch)
NOTE: recipe perl-5.44.0-r0: task do_fetch: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_fetch: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_fetch: Succeeded
NOTE: Running task 986 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_fetch)
NOTE: Running task 987 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/diffutils/diffutils_3.12.bb:do_fetch)
NOTE: recipe sed-4.10-r0: task do_fetch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe coreutils-9.12-r0: task do_patch: Started
NOTE: recipe diffutils-3.12-r0: task do_fetch: Started
NOTE: recipe psmisc-23.7-r0: task do_fetch: Started
NOTE: recipe sed-4.10-r0: task do_fetch: Succeeded
NOTE: Running task 1001 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_fetch)
NOTE: recipe diffutils-3.12-r0: task do_fetch: Succeeded
NOTE: Running task 1004 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_fetch)
NOTE: recipe shadow-sysroot-4.6-r0: task do_fetch: Started
NOTE: recipe libcap-ng-1.0-r0: task do_fetch: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_fetch: Succeeded
NOTE: Running task 1005 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_fetch)
NOTE: Running task 1007 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_unpack)
NOTE: recipe perl-5.44.0-r0: task do_fetch: Succeeded
NOTE: Running task 1008 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_unpack)
NOTE: recipe make-4.4.1-r0: task do_fetch: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_fetch: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_unpack: Started
NOTE: recipe make-4.4.1-r0: task do_fetch: Succeeded
NOTE: Running task 1009 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_unpack)
NOTE: recipe libcap-ng-1.0-r0: task do_unpack: Started
NOTE: recipe coreutils-9.12-r0: task do_patch: Succeeded
NOTE: Running task 1011 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_unpack)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_unpack: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_unpack: Succeeded
NOTE: Running task 1012 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_patch)
NOTE: recipe util-linux-2.42.4-r0: task do_unpack: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_patch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1013 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx)
NOTE: recipe shadow-4.21.1-r0: task do_unpack: Succeeded
NOTE: Running task 1014 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.21.1.bb:do_patch)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_fetch: Succeeded
NOTE: Running task 1015 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_unpack)
NOTE: recipe shadow-4.21.1-r0: task do_patch: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_patch: Succeeded
NOTE: Running task 1016 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_unpack)
NOTE: recipe perl-5.44.0-r0: task do_unpack: Started
NOTE: recipe sed-4.10-r0: task do_unpack: Started
NOTE: recipe shadow-4.21.1-r0: task do_patch: Succeeded
NOTE: Running task 1017 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/diffutils/diffutils_3.12.bb:do_unpack)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1018 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx)
NOTE: recipe diffutils-3.12-r0: task do_unpack: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe sed-4.10-r0: task do_unpack: Succeeded
NOTE: Running task 1019 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_patch)
NOTE: recipe libcap-ng-1.0-r0: task do_unpack: Succeeded
NOTE: Running task 1020 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_patch)
NOTE: recipe psmisc-23.7-r0: task do_fetch: Succeeded
NOTE: Running task 1021 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_unpack)
NOTE: recipe sed-4.10-r0: task do_patch: Started
NOTE: recipe libcap-ng-1.0-r0: task do_patch: Started
NOTE: recipe diffutils-3.12-r0: task do_unpack: Succeeded
NOTE: Running task 1022 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/diffutils/diffutils_3.12.bb:do_patch)
NOTE: recipe psmisc-23.7-r0: task do_unpack: Started
NOTE: recipe sed-4.10-r0: task do_patch: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_patch: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1027 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1028 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_unpack)
NOTE: Running task 1029 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_unpack)
NOTE: recipe diffutils-3.12-r0: task do_patch: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_unpack: Succeeded
NOTE: Running task 1030 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_unpack)
NOTE: recipe make-4.4.1-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1031 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_unpack: Succeeded
NOTE: Running task 1032 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_patch)
NOTE: recipe ptest-runner-2.5.1-r0: task do_unpack: Started
NOTE: recipe make-4.4.1-r0: task do_unpack: Succeeded
NOTE: Running task 1034 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe util-linux-2.42.4-r0: task do_unpack: Succeeded
NOTE: Running task 1035 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_patch)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_patch: Started
NOTE: Running task 1036 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe diffutils-3.12-r0: task do_patch: Succeeded
NOTE: Running task 1037 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe util-linux-2.42.4-r0: task do_patch: Started
NOTE: recipe make-4.4.1-r0: task do_patch: Started
NOTE: recipe glibc-2.44+git-r0: task do_unpack: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_patch: Succeeded
NOTE: Running task 1038 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: Running task 1059 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx)
NOTE: Running task 1060 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe perl-5.44.0-r0: task do_unpack: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe glibc-2.44+git-r0: task do_patch: Started
NOTE: recipe make-4.4.1-r0: task do_patch: Succeeded
NOTE: recipe psmisc-23.7-r0: task do_unpack: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_patch: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_patch: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_unpack: Succeeded
NOTE: Running task 1061 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_patch)
NOTE: Running task 1062 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_patch)
NOTE: Running task 1063 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_patch)
NOTE: Running task 1094 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_create_recipe_spdx)
NOTE: Running task 1110 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx)
NOTE: Running task 1111 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx)
NOTE: Running task 1114 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_patch: Started
NOTE: recipe perl-5.44.0-r0: task do_patch: Started
NOTE: recipe libxcrypt-4.5.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx: Started
NOTE: recipe psmisc-23.7-r0: task do_patch: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_patch: Succeeded
NOTE: Running task 1116 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_create_recipe_spdx)
NOTE: recipe psmisc-23.7-r0: task do_patch: Succeeded
NOTE: Running task 1120 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_create_recipe_spdx)
NOTE: recipe qemu-native-11.1.4-r0: task do_create_recipe_spdx: Started
NOTE: recipe gmp-6.3.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libxcrypt-4.5.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe glibc-2.44+git-r0: task do_patch: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1122 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx)
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1125 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_create_recipe_spdx)
NOTE: Running task 1130 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_create_recipe_spdx)
NOTE: Running task 1131 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_create_recipe_spdx)
NOTE: Running task 1132 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx: Started
NOTE: Running task 1133 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_create_recipe_spdx)
NOTE: recipe make-4.4.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe flex-2.7.28-r0: task do_create_recipe_spdx: Started
NOTE: recipe readline-8.3-r0: task do_create_recipe_spdx: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1134 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_recipe_spdx)
NOTE: recipe gmp-6.3.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1135 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_create_recipe_spdx)
NOTE: recipe bash-5.3-r0: task do_create_recipe_spdx: Started
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx: Started
NOTE: recipe mpfr-4.2.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1136 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4_1.4.21.bb:do_create_recipe_spdx)
NOTE: recipe flex-2.7.28-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe readline-8.3-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1137 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_populate_lic)
NOTE: recipe make-4.4.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe bash-5.3-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe m4-1.4.21-r0: task do_create_recipe_spdx: Started
NOTE: recipe mpfr-4.2.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe flex-2.7.28-r0: task do_populate_lic: Started
NOTE: Running task 1138 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.2.bb:do_create_recipe_spdx)
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1139 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.21.1.bb:do_create_recipe_spdx)
NOTE: recipe gawk-5.4.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe perl-5.44.0-r0: task do_patch: Succeeded
NOTE: recipe shadow-4.21.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe flex-2.7.28-r0: task do_populate_lic: Succeeded
NOTE: recipe m4-1.4.21-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe gawk-5.4.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe shadow-4.21.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1141 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_recipe_spdx)
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe qemu-native-11.1.4-r0: task do_unpack: Succeeded
NOTE: Running task 1142 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_patch)
NOTE: recipe qemu-native-11.1.4-r0: task do_patch: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_patch: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_fetch: Succeeded
NOTE: Running task 1144 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_unpack)
NOTE: recipe ncurses-6.6-r0: task do_unpack: Started
NOTE: recipe ncurses-6.6-r0: task do_unpack: Succeeded
NOTE: Running task 1145 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_patch)
NOTE: recipe ncurses-6.6-r0: task do_patch: Started
NOTE: recipe gcc-source-16.2.0-16.2.0-r0: task do_unpack: Succeeded
NOTE: Running task 1146 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-source_16.2.bb:do_patch)
NOTE: recipe gcc-source-16.2.0-16.2.0-r0: task do_patch: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_unpack: Succeeded
NOTE: Running task 1147 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_patch)
NOTE: recipe ncurses-6.6-r0: task do_patch: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_patch: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_patch: Succeeded
NOTE: recipe rpm-native-1_6.1.1-r0: task do_fetch: Succeeded
NOTE: Running task 1150 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.1.bb:do_unpack)
NOTE: recipe rpm-native-1_6.1.1-r0: task do_unpack: Started
NOTE: recipe flex-native-2.7.28-r0: task do_configure: Succeeded
NOTE: Running task 1151 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_compile)
NOTE: recipe flex-native-2.7.28-r0: task do_compile: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_unpack: Succeeded
NOTE: Running task 1152 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_patch)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_patch: Started
NOTE: recipe rpm-native-1_6.1.1-r0: task do_unpack: Succeeded
NOTE: Running task 1153 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.1.bb:do_patch)
NOTE: recipe rpm-native-1_6.1.1-r0: task do_patch: Started
NOTE: recipe gcc-source-16.2.0-16.2.0-r0: task do_patch: Succeeded
NOTE: Running task 1155 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-source_16.2.bb:do_preconfigure)
NOTE: recipe gcc-source-16.2.0-16.2.0-r0: task do_preconfigure: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_patch: Succeeded
NOTE: recipe rpm-native-1_6.1.1-r0: task do_patch: Succeeded
NOTE: Running task 1161 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.1.bb:do_generate_toolchain_file)
NOTE: recipe rpm-native-1_6.1.1-r0: task do_generate_toolchain_file: Started
NOTE: recipe gcc-source-16.2.0-16.2.0-r0: task do_preconfigure: Succeeded
NOTE: recipe rpm-native-1_6.1.1-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe flex-native-2.7.28-r0: task do_compile: Succeeded
NOTE: Running task 1163 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_install)
NOTE: recipe flex-native-2.7.28-r0: task do_install: Started
NOTE: recipe flex-native-2.7.28-r0: task do_install: Succeeded
NOTE: Running task 1164 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_populate_sysroot)
NOTE: recipe flex-native-2.7.28-r0: task do_populate_sysroot: Started
NOTE: recipe flex-native-2.7.28-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1165 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1166 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_create_spdx)
NOTE: recipe bison-native-3.8.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe flex-native-2.7.28-r0: task do_create_spdx: Started
NOTE: recipe bison-native-3.8.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1167 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_configure)
NOTE: recipe flex-native-2.7.28-r0: task do_create_spdx: Succeeded
NOTE: recipe bison-native-3.8.2-r0: task do_configure: Started
NOTE: recipe bison-native-3.8.2-r0: task do_configure: Succeeded
NOTE: Running task 1168 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_compile)
NOTE: recipe bison-native-3.8.2-r0: task do_compile: Started
NOTE: recipe bison-native-3.8.2-r0: task do_compile: Succeeded
NOTE: Running task 1169 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_install)
NOTE: recipe bison-native-3.8.2-r0: task do_install: Started
NOTE: recipe bison-native-3.8.2-r0: task do_install: Succeeded
NOTE: Running task 1170 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_populate_sysroot)
NOTE: recipe bison-native-3.8.2-r0: task do_populate_sysroot: Started
NOTE: recipe bison-native-3.8.2-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1171 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1172 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1173 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1174 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1175 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/bison/bison_3.8.2.bb:do_create_spdx)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe bison-native-3.8.2-r0: task do_create_spdx: Started
NOTE: Running noexec task 1176 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_configure)
NOTE: Running noexec task 1177 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_compile)
NOTE: Running task 1178 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_install)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1179 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_configure)
NOTE: recipe linux-libc-headers-7.2-r0: task do_install: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_configure: Started
NOTE: recipe bison-native-3.8.2-r0: task do_create_spdx: Succeeded
NOTE: recipe qemu-native-11.1.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1180 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_configure)
NOTE: recipe libtasn1-native-4.21.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1181 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_configure)
NOTE: recipe qemu-native-11.1.4-r0: task do_configure: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_configure: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_install: Succeeded
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_configure: Succeeded
NOTE: Running task 1182 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_compile)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_compile: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_configure: Succeeded
NOTE: Running task 1183 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_compile)
NOTE: recipe qemu-native-11.1.4-r0: task do_compile: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_configure: Succeeded
NOTE: Running task 1184 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_compile)
NOTE: recipe libtasn1-native-4.21.0-r0: task do_compile: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_compile: Succeeded
NOTE: Running task 1185 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_install)
NOTE: recipe libtasn1-native-4.21.0-r0: task do_install: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_install: Succeeded
NOTE: Running task 1186 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_populate_sysroot)
NOTE: recipe libtasn1-native-4.21.0-r0: task do_populate_sysroot: Started
NOTE: recipe libtasn1-native-4.21.0-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1187 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb:do_prepare_recipe_sysroot)
NOTE: recipe p11-kit-native-0.26.6-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe p11-kit-native-0.26.6-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1188 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb:do_configure)
NOTE: recipe p11-kit-native-0.26.6-r0: task do_configure: Started
NOTE: recipe p11-kit-native-0.26.6-r0: task do_configure: Succeeded
NOTE: Running task 1189 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb:do_compile)
NOTE: recipe p11-kit-native-0.26.6-r0: task do_compile: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_compile: Succeeded
NOTE: Running task 1190 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_install)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_install: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_install: Succeeded
NOTE: Running task 1191 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_populate_sysroot)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_populate_sysroot: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1192 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot)
NOTE: Running task 1193 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_create_spdx)
NOTE: Running task 1194 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_create_spdx: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_create_spdx: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 00cb1f3960eb40e5f04bb1ec60b8321694eb4010a1ea8949360ee6865920ae4a
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot unihash changed to cc4cc33ce213f9799074e307f5b04f0a897ba03885c66b055f623e621511f001
NOTE: Setscene tasks completed
NOTE: Running task 1195 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1196 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_configure)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_configure: Started
NOTE: recipe p11-kit-native-0.26.6-r0: task do_compile: Succeeded
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_configure: Succeeded
NOTE: Running task 1197 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb:do_install)
NOTE: Running task 1198 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_compile)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_compile: Started
NOTE: recipe p11-kit-native-0.26.6-r0: task do_install: Started
NOTE: recipe p11-kit-native-0.26.6-r0: task do_install: Succeeded
NOTE: Running task 1199 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb:do_populate_sysroot)
NOTE: recipe p11-kit-native-0.26.6-r0: task do_populate_sysroot: Started
NOTE: recipe p11-kit-native-0.26.6-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1200 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe gnutls-native-3.8.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gnutls-native-3.8.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1201 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_configure)
NOTE: recipe gnutls-native-3.8.14-r0: task do_configure: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_compile: Succeeded
NOTE: Running task 1202 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_install)
NOTE: recipe qemu-native-11.1.4-r0: task do_install: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_install: Succeeded
NOTE: Running task 1203 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_populate_sysroot)
NOTE: recipe qemu-native-11.1.4-r0: task do_populate_sysroot: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1204 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb:do_create_spdx)
NOTE: recipe qemu-native-11.1.4-r0: task do_create_spdx: Started
NOTE: recipe qemu-native-11.1.4-r0: task do_create_spdx: Succeeded
NOTE: recipe gnutls-native-3.8.14-r0: task do_configure: Succeeded
NOTE: Running task 1205 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_compile)
NOTE: recipe gnutls-native-3.8.14-r0: task do_compile: Started
NOTE: recipe gnutls-native-3.8.14-r0: task do_compile: Succeeded
NOTE: Running task 1206 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_install)
NOTE: recipe gnutls-native-3.8.14-r0: task do_install: Started
NOTE: recipe gnutls-native-3.8.14-r0: task do_install: Succeeded
NOTE: Running task 1207 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_populate_sysroot)
NOTE: recipe gnutls-native-3.8.14-r0: task do_populate_sysroot: Started
NOTE: recipe gnutls-native-3.8.14-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1208 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_prepare_recipe_sysroot)
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1209 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_configure)
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_configure: Started
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_configure: Succeeded
NOTE: Running task 1210 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_compile)
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_compile: Started
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_compile: Succeeded
NOTE: Running task 1211 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_install)
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_install: Started
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_install: Succeeded
NOTE: Running task 1212 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_populate_sysroot)
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_populate_sysroot: Started
NOTE: recipe libmicrohttpd-native-1.0.11-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1213 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_prepare_recipe_sysroot)
NOTE: recipe elfutils-native-0.197-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe elfutils-native-0.197-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1214 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_configure)
NOTE: recipe elfutils-native-0.197-r0: task do_configure: Started
NOTE: recipe elfutils-native-0.197-r0: task do_configure: Succeeded
NOTE: Running task 1215 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_compile)
NOTE: recipe elfutils-native-0.197-r0: task do_compile: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_compile: Succeeded
NOTE: Running task 1216 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_gcc_stash_builddir)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_gcc_stash_builddir: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_gcc_stash_builddir: Succeeded
NOTE: Running task 1217 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_install)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_install: Started
NOTE: recipe elfutils-native-0.197-r0: task do_compile: Succeeded
NOTE: Running task 1218 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_install)
NOTE: recipe elfutils-native-0.197-r0: task do_install: Started
NOTE: recipe elfutils-native-0.197-r0: task do_install: Succeeded
NOTE: Running task 1219 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_populate_sysroot)
NOTE: recipe elfutils-native-0.197-r0: task do_populate_sysroot: Started
NOTE: recipe elfutils-native-0.197-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1220 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe rpm-native-1_6.1.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe rpm-native-1_6.1.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1221 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.1.bb:do_configure)
NOTE: recipe rpm-native-1_6.1.1-r0: task do_configure: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_install: Succeeded
NOTE: Running task 1222 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_populate_sysroot)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1223 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe rpm-native-1_6.1.1-r0: task do_configure: Succeeded
NOTE: Running task 1224 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.1.bb:do_compile)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1225 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_configure)
NOTE: recipe rpm-native-1_6.1.1-r0: task do_compile: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_configure: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_configure: Succeeded
NOTE: Running task 1226 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_compile)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_compile: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_compile: Succeeded
NOTE: Running task 1227 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_install)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_install: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_install: Succeeded
NOTE: Running task 1228 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_multilib_install)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_multilib_install: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_multilib_install: Succeeded
NOTE: Running task 1229 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_extra_symlinks)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_extra_symlinks: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_extra_symlinks: Succeeded
NOTE: Running task 1230 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_populate_sysroot)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_populate_sysroot: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_populate_sysroot unihash changed to ded9fdecf11083014b0cfcd96f802a739ae6ba0be0db507940535a52679ea193
NOTE: Setscene tasks completed
NOTE: Running task 1231 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_prepare_recipe_sysroot)
NOTE: recipe glibc-2.44+git-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe glibc-2.44+git-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1232 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_configure)
NOTE: recipe glibc-2.44+git-r0: task do_configure: Started
NOTE: recipe rpm-native-1_6.1.1-r0: task do_compile: Succeeded
NOTE: Running task 1233 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.1.bb:do_install)
NOTE: recipe rpm-native-1_6.1.1-r0: task do_install: Started
NOTE: recipe rpm-native-1_6.1.1-r0: task do_install: Succeeded
NOTE: recipe glibc-2.44+git-r0: task do_configure: Succeeded
NOTE: Running task 1234 of 1596 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/rpm_6.1.1.bb:do_populate_sysroot)
NOTE: Running task 1235 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_compile)
NOTE: recipe glibc-2.44+git-r0: task do_compile: Started
NOTE: recipe rpm-native-1_6.1.1-r0: task do_populate_sysroot: Started
NOTE: recipe rpm-native-1_6.1.1-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1236 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_package)
NOTE: Running task 1237 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe linux-libc-headers-7.2-r0: task do_package: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package unihash changed to bc9c46cae65ce5633f0f133b01f6fd92098a9c88695de1aaeed238f62695e76b
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata became valid
NOTE: Running setscene task 637 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 638 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe linux-libc-headers-7.2-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_package unihash changed to 339a4ce9b061ef752a214ff6296cfa92293c4b28f9000c5b40203a36346be04e
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata became valid
NOTE: Running setscene task 630 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1241 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx: Succeeded
NOTE: Running task 1242 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_create_spdx)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_create_spdx: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_create_spdx: Succeeded
NOTE: Running task 1243 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx: Succeeded
NOTE: recipe glibc-2.44+git-r0: task do_compile: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1244 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_install)
NOTE: recipe glibc-2.44+git-r0: task do_install: Started
NOTE: recipe glibc-2.44+git-r0: task do_install: Succeeded
NOTE: Running task 1245 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_stash_locale)
NOTE: recipe glibc-2.44+git-r0: task do_stash_locale: Started
NOTE: recipe glibc-2.44+git-r0: task do_stash_locale: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_stash_locale unihash changed to 1e04d5179f0e5915e9582d026b55e3eab570039df03e5b1bba74b2d708239296
NOTE: Setscene tasks completed
NOTE: Running task 1246 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_populate_sysroot)
NOTE: Running task 1247 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_package)
NOTE: recipe glibc-2.44+git-r0: task do_populate_sysroot: Started
NOTE: recipe glibc-2.44+git-r0: task do_package: Started
NOTE: recipe glibc-2.44+git-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_populate_sysroot unihash changed to a63beb96a5faa01406f626fea3184c814cc8353089e16407ccafe1c6192a6357
NOTE: Setscene tasks completed
NOTE: Running task 1248 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe libgcc-16.2.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libgcc-16.2.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1249 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_configure)
NOTE: recipe libgcc-16.2.0-r0: task do_configure: Started
NOTE: recipe libgcc-16.2.0-r0: task do_configure: Succeeded
NOTE: Running task 1250 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_compile)
NOTE: recipe libgcc-16.2.0-r0: task do_compile: Started
NOTE: recipe libgcc-16.2.0-r0: task do_compile: Succeeded
NOTE: Running task 1251 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_install)
NOTE: recipe libgcc-16.2.0-r0: task do_install: Started
NOTE: recipe libgcc-16.2.0-r0: task do_install: Succeeded
NOTE: Running task 1252 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_multilib_install)
NOTE: recipe libgcc-16.2.0-r0: task do_multilib_install: Started
NOTE: recipe libgcc-16.2.0-r0: task do_multilib_install: Succeeded
NOTE: Running task 1253 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_extra_symlinks)
NOTE: recipe libgcc-16.2.0-r0: task do_extra_symlinks: Started
NOTE: recipe libgcc-16.2.0-r0: task do_extra_symlinks: Succeeded
NOTE: Running task 1254 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot unihash changed to 687f9099ad34d28342f1736a63b1604373daf05f16a91ec3b7709a7325a18698
NOTE: Setscene tasks completed
NOTE: Running task 1255 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1256 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_configure)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_configure: Started
NOTE: recipe glibc-2.44+git-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_package unihash changed to feed004dd94504c49c12d3c3d4766946738f971366ed7f14d24cf3169477600a
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_packagedata became valid
NOTE: Running setscene task 638 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_packagedata_setscene)
NOTE: recipe glibc-2.44+git-r0: task do_packagedata_setscene: Started
NOTE: recipe glibc-2.44+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1258 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_package)
NOTE: Running task 1259 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc_2.44.bb:do_create_spdx)
NOTE: recipe glibc-2.44+git-r0: task do_create_spdx: Started
NOTE: recipe libgcc-16.2.0-r0: task do_package: Started
NOTE: recipe libgcc-16.2.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_package unihash changed to 48cfde3fa3cd13cec5fbb1d3a73f64e4e883f933d2d4ad663b75cbd16ac87f63
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata became valid
NOTE: Running setscene task 628 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe glibc-2.44+git-r0: task do_create_spdx: Succeeded
NOTE: Running task 1261 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1262 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_compile)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_compile: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_compile: Succeeded
NOTE: Running task 1263 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_install)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_install: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_install: Succeeded
NOTE: Running task 1264 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot)
NOTE: Running task 1265 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_package)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_package: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot unihash changed to af7ee334ad81eca13ab4947ae061fe1cd45e7bbf2b0433978b77d54cc1ecabb4
NOTE: Setscene tasks completed
NOTE: Running task 1266 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1267 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1268 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1269 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1270 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc-locale_2.44.bb:do_prepare_recipe_sysroot)
NOTE: recipe libtool-cross-2.6.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe zlib-1.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe glibc-locale-2.44+git-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1271 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_configure)
NOTE: recipe zlib-1.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1272 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_configure)
NOTE: recipe glibc-locale-2.44+git-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1273 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_configure)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_configure: Started
NOTE: Running noexec task 1274 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc-locale_2.44.bb:do_configure)
NOTE: Running noexec task 1275 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc-locale_2.44.bb:do_compile)
NOTE: Running task 1276 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc-locale_2.44.bb:do_install)
NOTE: recipe opkg-utils-0.7.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe zlib-1.4-r0: task do_configure: Started
NOTE: Running task 1277 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_configure)
NOTE: recipe libtool-cross-2.6.2-r0: task do_configure: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_configure: Started
NOTE: recipe glibc-locale-2.44+git-r0: task do_install: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_configure: Succeeded
NOTE: Running task 1278 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_compile)
NOTE: recipe opkg-utils-0.7.0-r0: task do_compile: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_compile: Succeeded
NOTE: Running task 1279 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_install)
NOTE: recipe opkg-utils-0.7.0-r0: task do_install: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_install: Succeeded
NOTE: recipe zlib-1.4-r0: task do_configure: Succeeded
NOTE: Running task 1280 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_configure_ptest_base)
NOTE: Running task 1281 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot)
NOTE: recipe zlib-1.4-r0: task do_configure_ptest_base: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot: Started
NOTE: recipe zlib-1.4-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1282 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_compile)
NOTE: recipe zlib-1.4-r0: task do_compile: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot unihash changed to a41aae6b9564a9ee8c953939b8d3a457af829f765d665a4e55894fa3847136bf
NOTE: Setscene tasks completed
NOTE: recipe zlib-1.4-r0: task do_compile: Succeeded
NOTE: Running task 1283 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_compile_ptest_base)
NOTE: recipe zlib-1.4-r0: task do_compile_ptest_base: Started
NOTE: recipe zlib-1.4-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1284 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_install)
NOTE: recipe zlib-1.4-r0: task do_install: Started
NOTE: recipe zlib-1.4-r0: task do_install: Succeeded
NOTE: Running task 1285 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_install_ptest_base)
NOTE: recipe zlib-1.4-r0: task do_install_ptest_base: Started
NOTE: recipe zlib-1.4-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1286 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_configure: Succeeded
NOTE: Running task 1287 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_compile)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_compile: Started
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot unihash changed to de6ee3f0a09320cb2994b2aee8e470fc7b7e125606226fe3fb4608f0f4f31968
NOTE: Setscene tasks completed
NOTE: recipe glibc-locale-2.44+git-r0: task do_install: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_package unihash changed to eb90a418aa46d5015937dfb8d8151937d24ea02c2d3cdc12ed115545db0694ef
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata became valid
NOTE: Running setscene task 638 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1289 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_package)
NOTE: Running task 1290 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx)
NOTE: Running task 1291 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glibc/glibc-locale_2.44.bb:do_package)
NOTE: Running task 1292 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_package)
NOTE: recipe glibc-locale-2.44+git-r0: task do_package: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_package: Started
NOTE: recipe zlib-1.4-r0: task do_package: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_package unihash changed to be5f4ce98610f7393becad07ff9f1e5e846e6d3572319b200bbcd3196e742f70
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata became valid
NOTE: Running setscene task 638 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1294 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx: Started
NOTE: recipe zlib-1.4-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_package unihash changed to fd795fca60da3f465a3ac11cad1b130094786a1bb24c5748648e40c8e019817e
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata became valid
NOTE: Running setscene task 638 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx: Succeeded
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe libtool-cross-2.6.2-r0: task do_configure: Succeeded
NOTE: Running task 1296 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_compile)
NOTE: recipe libtool-cross-2.6.2-r0: task do_compile: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_compile: Succeeded
NOTE: Running task 1297 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_install)
NOTE: recipe libtool-cross-2.6.2-r0: task do_install: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_install: Succeeded
NOTE: Running task 1298 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot)
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot unihash changed to 1809d084c76485b01ae59eddb78082d255dd93a0bf9fd7c3806bc3d715b05177
NOTE: Setscene tasks completed
NOTE: Running task 1299 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1300 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1301 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1302 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1303 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1304 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1305 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1306 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1307 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4_1.4.21.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1308 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1309 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1310 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1311 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/diffutils/diffutils_3.12.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1312 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe libxcrypt-4.5.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe attr-2.6.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gmp-6.3.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe ncurses-6.6-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gdbm-1.26-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bzip2-1.0.8-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe flex-2.7.28-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe m4-1.4.21-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe sed-4.10-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe make-4.4.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe diffutils-3.12-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxcrypt-4.5.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1313 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_configure)
NOTE: recipe attr-2.6.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe bash-completion-2.19.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1314 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_configure)
NOTE: Running task 1315 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_configure)
NOTE: recipe bzip2-1.0.8-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe flex-2.7.28-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1316 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_configure)
NOTE: Running task 1317 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_configure)
NOTE: recipe m4-1.4.21-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1318 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_configure)
NOTE: Running task 1319 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_configure)
NOTE: recipe sed-4.10-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe diffutils-3.12-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1320 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4_1.4.21.bb:do_configure)
NOTE: Running task 1321 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_configure)
NOTE: Running task 1322 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_configure)
NOTE: recipe make-4.4.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1323 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_configure)
NOTE: Running task 1324 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_configure)
NOTE: Running task 1325 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/diffutils/diffutils_3.12.bb:do_configure)
NOTE: Running task 1326 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_configure)
NOTE: recipe libxcrypt-4.5.2-r0: task do_configure: Started
NOTE: recipe gmp-6.3.0-r0: task do_configure: Started
NOTE: recipe gdbm-1.26-r0: task do_configure: Started
NOTE: recipe ncurses-6.6-r0: task do_configure: Started
NOTE: recipe attr-2.6.0-r0: task do_configure: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_configure: Started
NOTE: recipe bzip2-1.0.8-r0: task do_configure: Started
NOTE: recipe m4-1.4.21-r0: task do_configure: Started
NOTE: recipe flex-2.7.28-r0: task do_configure: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_configure: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_configure: Started
NOTE: recipe sed-4.10-r0: task do_configure: Started
NOTE: recipe make-4.4.1-r0: task do_configure: Started
NOTE: recipe diffutils-3.12-r0: task do_configure: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_configure: Succeeded
NOTE: Running task 1327 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_compile)
NOTE: recipe bash-completion-2.19.0-r0: task do_compile: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_configure: Succeeded
NOTE: Running task 1328 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_compile)
NOTE: recipe base-passwd-3.6.8-r0: task do_compile: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_compile: Succeeded
NOTE: Running task 1329 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_install)
NOTE: recipe base-passwd-3.6.8-r0: task do_install: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_install: Succeeded
NOTE: Running task 1330 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_populate_sysroot)
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_compile: Succeeded
NOTE: Running task 1331 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_install)
NOTE: recipe bash-completion-2.19.0-r0: task do_install: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_populate_sysroot unihash changed to b33789525c756c61898f454570d20bc578f3a272ea68cc4f20588597e02fb21c
NOTE: Setscene tasks completed
NOTE: Running task 1332 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_package)
NOTE: recipe base-passwd-3.6.8-r0: task do_package: Started
NOTE: recipe bzip2-1.0.8-r0: task do_configure: Succeeded
NOTE: Running task 1333 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_configure_ptest_base)
NOTE: recipe bzip2-1.0.8-r0: task do_configure_ptest_base: Started
NOTE: recipe bzip2-1.0.8-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1334 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_compile)
NOTE: recipe bzip2-1.0.8-r0: task do_compile: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_package unihash changed to 446970c6ff171205e0611c8cc3c38640b648016690ae8498803672b0767c7dfd
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata became valid
NOTE: Running setscene task 638 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_compile: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: Running task 1335 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_compile_ptest_base)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_compile_ptest_base: Started
NOTE: Setscene tasks completed
NOTE: Running task 1337 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_prepare_recipe_sysroot)
NOTE: recipe bzip2-1.0.8-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1338 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_install)
NOTE: recipe shadow-sysroot-4.6-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bzip2-1.0.8-r0: task do_install: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1339 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_configure)
NOTE: recipe shadow-sysroot-4.6-r0: task do_configure: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_configure: Succeeded
NOTE: Running task 1340 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_compile)
NOTE: recipe shadow-sysroot-4.6-r0: task do_compile: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_compile: Succeeded
NOTE: Running task 1341 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_install)
NOTE: recipe bzip2-1.0.8-r0: task do_install: Succeeded
NOTE: Running task 1342 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_install_ptest_base)
NOTE: recipe shadow-sysroot-4.6-r0: task do_install: Started
NOTE: recipe bzip2-1.0.8-r0: task do_install_ptest_base: Started
NOTE: recipe attr-2.6.0-r0: task do_configure: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_install: Succeeded
NOTE: Running task 1343 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_configure_ptest_base)
NOTE: Running task 1344 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_populate_sysroot)
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot: Started
NOTE: recipe attr-2.6.0-r0: task do_configure_ptest_base: Started
NOTE: recipe attr-2.6.0-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1345 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_compile)
NOTE: recipe bzip2-1.0.8-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1346 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot)
NOTE: recipe attr-2.6.0-r0: task do_compile: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_populate_sysroot unihash changed to 921ec93471338b61929455e17feae83dd5e5c9204fe68aec5860b28e7379eccf
NOTE: Setscene tasks completed
NOTE: Running task 1347 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot unihash changed to 1e6cd9584c4ebf21d7ce8417fa6be8a32e72e64d4afc8b0dc0e11e1f170c88bf
NOTE: Setscene tasks completed
NOTE: Running task 1348 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_package)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx: Succeeded
NOTE: Running task 1349 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx)
NOTE: recipe bzip2-1.0.8-r0: task do_package: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx: Started
NOTE: recipe attr-2.6.0-r0: task do_compile: Succeeded
NOTE: Running task 1350 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_compile_ptest_base)
NOTE: recipe attr-2.6.0-r0: task do_compile_ptest_base: Started
NOTE: recipe attr-2.6.0-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1351 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_install)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx: Succeeded
NOTE: Running task 1352 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx)
NOTE: recipe attr-2.6.0-r0: task do_install: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_configure: Succeeded
NOTE: Running task 1353 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_configure_ptest_base)
NOTE: recipe gdbm-1.26-r0: task do_configure_ptest_base: Started
NOTE: recipe gdbm-1.26-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1354 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_compile)
NOTE: recipe attr-2.6.0-r0: task do_install: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_compile: Started
NOTE: Running task 1355 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_install_ptest_base)
NOTE: recipe attr-2.6.0-r0: task do_install_ptest_base: Started
NOTE: recipe attr-2.6.0-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1356 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_populate_sysroot)
NOTE: Running task 1357 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_package)
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot: Started
NOTE: recipe attr-2.6.0-r0: task do_package: Started
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_populate_sysroot unihash changed to fa7ec740ae74ca4919bc92437b9220562d6b5a2e3c97530e1f1dcb3e30e9f493
NOTE: recipe libxcrypt-4.5.2-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1358 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_configure_ptest_base)
NOTE: Running task 1359 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe libxcrypt-4.5.2-r0: task do_configure_ptest_base: Started
NOTE: recipe acl-2.4.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxcrypt-4.5.2-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1360 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_compile)
NOTE: recipe libxcrypt-4.5.2-r0: task do_compile: Started
NOTE: recipe acl-2.4.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1361 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_configure)
NOTE: recipe acl-2.4.0-r0: task do_configure: Started
NOTE: recipe make-4.4.1-r0: task do_configure: Succeeded
NOTE: Running task 1362 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_compile)
NOTE: recipe make-4.4.1-r0: task do_compile: Started
NOTE: recipe bzip2-1.0.8-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_package unihash changed to 1ed2790904e11cab2223189c05f1633c2fbd066f1f4e70f4f52e06f7fb36033d
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata became valid
NOTE: Running setscene task 638 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_compile: Succeeded
NOTE: Running task 1363 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_compile_ptest_base)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe gdbm-1.26-r0: task do_compile_ptest_base: Started
NOTE: recipe libxcrypt-4.5.2-r0: task do_compile: Succeeded
NOTE: Running task 1365 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_compile_ptest_base)
NOTE: recipe flex-2.7.28-r0: task do_configure: Succeeded
NOTE: Running task 1366 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_configure_ptest_base)
NOTE: recipe libxcrypt-4.5.2-r0: task do_compile_ptest_base: Started
NOTE: recipe flex-2.7.28-r0: task do_configure_ptest_base: Started
NOTE: recipe gdbm-1.26-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1367 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_install)
NOTE: recipe flex-2.7.28-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1368 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_compile)
NOTE: recipe bash-completion-2.19.0-r0: task do_install: Succeeded
NOTE: Running task 1369 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_populate_sysroot)
NOTE: Running task 1370 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package)
NOTE: recipe flex-2.7.28-r0: task do_compile: Started
NOTE: recipe gdbm-1.26-r0: task do_install: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_populate_sysroot: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_package: Started
NOTE: recipe make-4.4.1-r0: task do_compile: Succeeded
NOTE: Running task 1371 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_install)
NOTE: recipe attr-2.6.0-r0: task do_package: Succeeded
NOTE: recipe make-4.4.1-r0: task do_install: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_package unihash changed to 3c34653e0f97ffa33538a28ef39bdd972a4aa204346d1fea6639b159e21938dd
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata became valid
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_populate_sysroot unihash changed to 11b64fb4db7cece6aab7c29e6e0b49155c6e1c2c7066a5d3d5a243f49e6ff67a
NOTE: Running setscene task 636 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: Running task 1372 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-1.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1374 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx)
NOTE: recipe attr-2.6.0-r0: task do_create_spdx: Started
NOTE: recipe libcap-ng-1.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1375 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb:do_configure)
NOTE: recipe libcap-ng-1.0-r0: task do_configure: Started
NOTE: recipe libxcrypt-4.5.2-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1376 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_install)
NOTE: recipe libxcrypt-4.5.2-r0: task do_install: Started
NOTE: recipe gdbm-1.26-r0: task do_install: Succeeded
NOTE: Running task 1377 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_install_ptest_base)
NOTE: recipe attr-2.6.0-r0: task do_create_spdx: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_install_ptest_base: Started
NOTE: recipe make-4.4.1-r0: task do_install: Succeeded
NOTE: Running task 1378 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package)
NOTE: Running task 1379 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_populate_sysroot)
NOTE: recipe libxcrypt-4.5.2-r0: task do_install: Succeeded
NOTE: Running task 1380 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_install_ptest_base)
NOTE: recipe make-4.4.1-r0: task do_populate_sysroot: Started
NOTE: recipe make-4.4.1-r0: task do_package: Started
NOTE: recipe libxcrypt-4.5.2-r0: task do_install_ptest_base: Started
NOTE: recipe make-4.4.1-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_populate_sysroot unihash changed to c5ad4b8a87504022e4c134f5b828f497c7d12c258e46665c52be241739417153
NOTE: Setscene tasks completed
NOTE: recipe gdbm-1.26-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1381 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot)
NOTE: Running task 1382 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_package)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot: Started
NOTE: recipe gdbm-1.26-r0: task do_package: Started
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot unihash changed to 33fd7bb11f541d7bf02e17802dc9df69130c3095a21d83f70c276389b7f1a182
NOTE: Setscene tasks completed
NOTE: recipe bash-completion-2.19.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_package unihash changed to fe7a0c941f3496bb148e1890e02f367608bbcf75bc7e8fb8aa52b5de3118c27d
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_packagedata became valid
NOTE: Running setscene task 637 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb:do_packagedata_setscene)
NOTE: recipe bash-completion-2.19.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-completion-2.19.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe make-4.4.1-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package unihash changed to 05beca63652660d7d433ff9fafee0f3b4b055f56cacd662bc870f42d0804c145
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package_write_ipk became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package_write_deb became valid
NOTE: Running setscene task 620 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 631 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package_write_deb_setscene)
NOTE: recipe make-4.4.1-r0: task do_package_write_deb_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe make-4.4.1-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 638 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_packagedata_setscene)
NOTE: recipe make-4.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1385 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_create_spdx)
NOTE: Running task 1388 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package_write_rpm)
NOTE: Running task 1389 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package_qa)
NOTE: recipe make-4.4.1-r0: task do_create_spdx: Started
NOTE: recipe make-4.4.1-r0: task do_package_write_rpm: Started
NOTE: recipe make-4.4.1-r0: task do_package_qa: Started
NOTE: recipe libxcrypt-4.5.2-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1390 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_populate_sysroot)
NOTE: recipe libxcrypt-4.5.2-r0: task do_populate_sysroot: Started
NOTE: recipe make-4.4.1-r0: task do_package_qa: Succeeded
NOTE: recipe make-4.4.1-r0: task do_create_spdx: Succeeded
NOTE: recipe libxcrypt-4.5.2-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package_qa unihash changed to d2a01855f1ec7d73cca5338e870707d330ec4d8570d25a5e39162abc09225dea
NOTE: Running task 1391 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_package)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb:do_populate_sysroot unihash changed to 7df042f2ac5a00ce9da34344faf3eef61d058361e3554af81ed2acff10f93a87
NOTE: recipe libxcrypt-4.5.2-r0: task do_package: Started
NOTE: Running task 1392 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1393 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe make-4.4.1-r0: task do_package_write_rpm: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package_write_rpm unihash changed to a6287ffaf7663230c068b9150fe249d715b60fc14a11951872f261ee6f774c44
NOTE: recipe perl-5.44.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libpam-1.7.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe perl-5.44.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1394 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_configure)
NOTE: recipe perl-5.44.0-r0: task do_configure: Started
NOTE: recipe gdbm-1.26-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_package unihash changed to fdbcf9369ab32b0d536fa502b8006a7bfffa9e6a2365973bb8e7f9b8fa6a9df5
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata became valid
NOTE: recipe libpam-1.7.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running setscene task 636 of 638 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: Running task 1395 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_configure)
NOTE: recipe acl-2.4.0-r0: task do_configure: Succeeded
NOTE: Running task 1396 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_configure_ptest_base)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_configure: Started
NOTE: recipe acl-2.4.0-r0: task do_configure_ptest_base: Started
NOTE: recipe acl-2.4.0-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1397 of 1596 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_compile)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe acl-2.4.0-r0: task do_compile: Started
Log data follows:
| DEBUG: Executing shell function do_compile
| NOTE: make -j 16 -l 75 m4=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/bin/m4 M4=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/bin/m4 FLEX=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/bin/flex
| Making all in src
| make[1]: Entering directory '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build/src'
| make  all-am
| make[2]: Entering directory '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build/src'
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o buf.o ../../sources/flex-2.7.28/src/buf.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o ccl.o ../../sources/flex-2.7.28/src/ccl.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o dfa.o ../../sources/flex-2.7.28/src/dfa.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o ecs.o ../../sources/flex-2.7.28/src/ecs.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o filter.o ../../sources/flex-2.7.28/src/filter.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o gen.o ../../sources/flex-2.7.28/src/gen.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o main.o ../../sources/flex-2.7.28/src/main.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o misc.o ../../sources/flex-2.7.28/src/misc.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o nfa.o ../../sources/flex-2.7.28/src/nfa.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o options.o ../../sources/flex-2.7.28/src/options.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o parse.o ../../sources/flex-2.7.28/src/parse.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o regex.o ../../sources/flex-2.7.28/src/regex.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o scanflags.o ../../sources/flex-2.7.28/src/scanflags.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o scanopt.o ../../sources/flex-2.7.28/src/scanopt.c
| /bin/bash ../../sources/flex-2.7.28/src/mkskel.sh cpp ../../sources/flex-2.7.28/src /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/bin/m4 2.7.28 > cpp-flex.h.tmp
| /bin/bash ../../sources/flex-2.7.28/src/mkskel.sh c99 ../../sources/flex-2.7.28/src /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/bin/m4 2.7.28 > c99-flex.h.tmp
| /bin/bash ../../sources/flex-2.7.28/src/chkskel.sh c99-flex.h.tmp
| mv -f c99-flex.h.tmp c99-flex.h
| /bin/bash ../../sources/flex-2.7.28/src/chkskel.sh cpp-flex.h.tmp
| /bin/bash ../../sources/flex-2.7.28/src/mkskel.sh go ../../sources/flex-2.7.28/src /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/bin/m4 2.7.28 > go-flex.h.tmp
| mv -f cpp-flex.h.tmp cpp-flex.h
| sed -e 's/[\\"]/\\&/g' -e 's/.*/  "&",/' FlexLexer.h > flexlexer-flex.h.tmp
| mv -f flexlexer-flex.h.tmp flexlexer-flex.h
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o sym.o ../../sources/flex-2.7.28/src/sym.c
| /bin/bash ../../sources/flex-2.7.28/src/chkskel.sh go-flex.h.tmp
| mv -f go-flex.h.tmp go-flex.h
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o tables.o ../../sources/flex-2.7.28/src/tables.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o tables_shared.o ../../sources/flex-2.7.28/src/tables_shared.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o tblcmp.o ../../sources/flex-2.7.28/src/tblcmp.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o yylex.o ../../sources/flex-2.7.28/src/yylex.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-scan.o `test -f 'scan.c' || echo '../../sources/flex-2.7.28/src/'`scan.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-buf.o `test -f 'buf.c' || echo '../../sources/flex-2.7.28/src/'`buf.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-ccl.o `test -f 'ccl.c' || echo '../../sources/flex-2.7.28/src/'`ccl.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-dfa.o `test -f 'dfa.c' || echo '../../sources/flex-2.7.28/src/'`dfa.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-ecs.o `test -f 'ecs.c' || echo '../../sources/flex-2.7.28/src/'`ecs.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-filter.o `test -f 'filter.c' || echo '../../sources/flex-2.7.28/src/'`filter.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-gen.o `test -f 'gen.c' || echo '../../sources/flex-2.7.28/src/'`gen.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-main.o `test -f 'main.c' || echo '../../sources/flex-2.7.28/src/'`main.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-misc.o `test -f 'misc.c' || echo '../../sources/flex-2.7.28/src/'`misc.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-nfa.o `test -f 'nfa.c' || echo '../../sources/flex-2.7.28/src/'`nfa.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-options.o `test -f 'options.c' || echo '../../sources/flex-2.7.28/src/'`options.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-parse.o `test -f 'parse.c' || echo '../../sources/flex-2.7.28/src/'`parse.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-regex.o `test -f 'regex.c' || echo '../../sources/flex-2.7.28/src/'`regex.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-scanflags.o `test -f 'scanflags.c' || echo '../../sources/flex-2.7.28/src/'`scanflags.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-scanopt.o `test -f 'scanopt.c' || echo '../../sources/flex-2.7.28/src/'`scanopt.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-skeletons.o `test -f 'skeletons.c' || echo '../../sources/flex-2.7.28/src/'`skeletons.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-sym.o `test -f 'sym.c' || echo '../../sources/flex-2.7.28/src/'`sym.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-tables.o `test -f 'tables.c' || echo '../../sources/flex-2.7.28/src/'`tables.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-tables_shared.o `test -f 'tables_shared.c' || echo '../../sources/flex-2.7.28/src/'`tables_shared.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-tblcmp.o `test -f 'tblcmp.c' || echo '../../sources/flex-2.7.28/src/'`tblcmp.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o stage1flex-yylex.o `test -f 'yylex.c' || echo '../../sources/flex-2.7.28/src/'`yylex.c
| /bin/bash ../libtool  --tag=CC   --mode=compile x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o libmain.lo ../../sources
 /flex-2.7.28/src/libmain.c
| /bin/bash ../libtool  --tag=CC   --mode=compile x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o libyywrap.lo ../../sourc
 es/flex-2.7.28/src/libyywrap.c
| x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\"   -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -c -o skeletons.o ../../sources/flex-2.7.28/src/skeletons.c
| libtool: compile:  x86_64-poky-linux-gcc -m64 -march=x86-64-v3 -fstack-protector-strong -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src -DLOCALEDIR=\"/usr/share/locale\" -O2 -g -fcanon-prefix-map -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28 -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28 -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot= -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native= -pipe -c ../../sources/flex-2.7.28/src/libmain.c  -fPIC -DPIC -o .libs/libm
 ain.o
| libtool: compile:  x86_64-poky-linux-gcc -m64 -march=x86-64-v3 -fstack-protector-strong -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src -DLOCALEDIR=\"/usr/share/locale\" -O2 -g -fcanon-prefix-map -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28 -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28 -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot= -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native= -pipe -c ../../sources/flex-2.7.28/src/libyywrap.c  -fPIC -DPIC -o .libs/li
 byywrap.o
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o ../lib/stage1flex-malloc.o `test -f '../lib/malloc.c' || echo '../../sources/flex-2.7.28/src/'`../lib/malloc.c
| gcc  -std=gnu23 -DHAVE_CONFIG_H -I. -I../../sources/flex-2.7.28/src  -DLOCALEDIR=\"/usr/share/locale\" -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include  -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -DUSE_CONFIG_FOR_BUILD -c -o ../lib/stage1flex-realloc.o `test -f '../lib/realloc.c' || echo '../../sources/flex-2.7.28/src/'`../lib/realloc.c
| /bin/bash ../libtool  --tag=CC   --mode=link x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot  -O2 -g -fcanon-prefix-map  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot=  -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native=  -pipe -version-info 2:0:0 -Wl,-O1 -Wl,--hash-style=gnu -Wl,--as-needed -Wl,-z,relro,-z,now -o libfl.la -rpath /usr/lib libmain.
 lo libyywrap.lo  -lm
| libtool: link: x86_64-poky-linux-gcc  -m64 -march=x86-64-v3 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -shared  -fPIC -DPIC  .libs/libmain.o .libs/libyywrap.o   -Wl,--as-needed -lm  -m64 -march=x86-64-v3 -fstack-protector-strong -O2 -Wformat -Wformat-security -Werror=format-security --sysroot=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot -O2 -g -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/sources/flex-2.7.28=/usr/src/debug/flex/2.7.28 -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build=/usr/src/debug/flex/2.7.28 -ffile-prefix-map=/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot= -ffile-prefix-map
 =/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native= -Wl,-O1 -Wl,--hash-style=gnu -Wl,-z -Wl,relro -Wl,-z -Wl,now   -Wl,-soname -Wl,libfl.so.2 -o .libs/libfl.so.2.0.0
| libtool: link: (cd ".libs" && rm -f "libfl.so.2" && ln -s "libfl.so.2.0.0" "libfl.so.2")
| libtool: link: (cd ".libs" && rm -f "libfl.so" && ln -s "libfl.so.2.0.0" "libfl.so")
| libtool: link: ( cd ".libs" && rm -f "libfl.la" && ln -s "../libfl.la" "libfl.la" )
| /bin/bash ../libtool --tag=CC --mode=link gcc  -std=gnu23 -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -L/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/lib                         -L/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/lib                         -Wl,--enable-new-dtags                         -Wl,-rpath-link,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/lib                         -Wl,-rpath-link,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/lib                         -Wl,-rpath,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/lib                         -Wl,-rpath,/sr
 v/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/lib                         -Wl,-O1 -Wl,--allow-shlib-undefined -Wl,--dynamic-linker=/srv/pokybuild/yocto-worker/auh/build/build/tmp/sysroots-uninative/x86_64-linux/lib/ld-linux-x86-64.so.2 -pthread -o stage1flex stage1flex-scan.o stage1flex-buf.o stage1flex-ccl.o stage1flex-dfa.o stage1flex-ecs.o stage1flex-filter.o stage1flex-gen.o stage1flex-main.o stage1flex-misc.o stage1flex-nfa.o stage1flex-options.o stage1flex-parse.o stage1flex-regex.o stage1flex-scanflags.o stage1flex-scanopt.o stage1flex-skeletons.o stage1flex-sym.o stage1flex-tables.o stage1flex-tables_shared.o stage1flex-tblcmp.o stage1flex-yylex.o ../lib/stage1flex-malloc.o ../lib/stage1flex-realloc.o   -lm
| libtool: link: gcc -std=gnu23 -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/include -O2 -pipe -Wl,--enable-new-dtags -Wl,-rpath-link -Wl,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/lib -Wl,-rpath-link -Wl,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/lib -Wl,-rpath -Wl,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/lib -Wl,-rpath -Wl,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/lib -Wl,-O1 -Wl,--allow-shlib-undefined -Wl,--dynamic-linker=/srv/pokybuild/yocto-worker/auh/build/build/tmp/sysroots-uninative/x86_64-linux/lib/ld-linux-x86-64.so.2 -o stage1flex stage1flex-scan.o stage1flex-buf.o stage1flex-ccl.o stage1flex-dfa.o stage1flex-ecs.o stage1flex-filter
 .o stage1flex-gen.o stage1flex-main.o stage1flex-misc.o stage1flex-nfa.o stage1flex-options.o stage1flex-parse.o stage1flex-regex.o stage1flex-scanflags.o stage1flex-scanopt.o stage1flex-skeletons.o stage1flex-sym.o stage1flex-tables.o stage1flex-tables_shared.o stage1flex-tblcmp.o stage1flex-yylex.o ../lib/stage1flex-malloc.o ../lib/stage1flex-realloc.o  -L/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/usr/lib -L/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/recipe-sysroot-native/lib -lm -pthread
| ( cd ../../sources/flex-2.7.28/src && /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build/src/stage1flex \
|     -o scan.c -t scan.l ) >stage1scan.c || \
| { s=$?; rm -f stage1scan.c; exit $s; }
| scan.l:742: the repeat count 1 is too large
| make[2]: *** [Makefile:1694: stage1scan.c] Error 1
| make[2]: Leaving directory '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build/src'
| make[1]: *** [Makefile:619: all] Error 2
| make[1]: Leaving directory '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/build/src'
| make: *** [Makefile:576: all-recursive] Error 1
| ERROR: oe_runmake failed
| WARNING: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/temp/run.do_compile.1980188:175 exit 1 from 'exit 1'
| WARNING: Backtrace (BB generated script):
| 	#1: bbfatal_log, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/temp/run.do_compile.1980188, line 175
| 	#2: die, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/temp/run.do_compile.1980188, line 159
| 	#3: oe_runmake, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/temp/run.do_compile.1980188, line 154
| 	#4: autotools_do_compile, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/temp/run.do_compile.1980188, line 149
| 	#5: do_compile, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/temp/run.do_compile.1980188, line 144
| 	#6: main, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/temp/run.do_compile.1980188, line 188
NOTE: recipe flex-2.7.28-r0: task do_compile: Failed
NOTE: recipe acl-2.4.0-r0: task do_compile: Succeeded
NOTE: recipe libxcrypt-4.5.2-r0: task do_package: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_configure: Succeeded
NOTE: recipe libcap-ng-1.0-r0: task do_configure: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_configure: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_configure: Succeeded
NOTE: recipe sed-4.10-r0: task do_configure: Succeeded
NOTE: recipe diffutils-3.12-r0: task do_configure: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_configure: Succeeded
NOTE: recipe m4-1.4.21-r0: task do_configure: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_compile: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_configure: Succeeded
NOTE: recipe glibc-locale-2.44+git-r0: task do_package: Succeeded
NOTE: Tasks Summary: Attempted 1398 tasks of which 988 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261231050837.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261231050837.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_compile
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/temp/log.do_compile.1980188
Summary: There were 2 ERROR messages, returning a non-zero exit code.
ERROR: flex-2.7.28-r0 do_compile: oe_runmake failed
ERROR: flex-2.7.28-r0 do_compile: Execution of '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/temp/run.do_compile.1980188' failed with exit code 1
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.28/temp/log.do_compile.1980188
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.28.bb:do_compile) failed with exit code '1'

--===============7806670905021488543==--

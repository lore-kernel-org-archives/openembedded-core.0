Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14232.1798044369424712022
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=WEveMWD/;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Obj9LTWM;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a2a3cbc93c-91add0d2-65db-4a0e-9317-74f7318b9d55-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044371;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=aOej4X3RliweZdjDMPbj1gAxHGpDZoI4eKMANSSSeeY=;
	b=WEveMWD/xgnKtZlwjirb9+XSTo5D6g07ajpp8Nni10rcIBUBgHm/iPQ8F61Qo3Qd
	zeNJvHF4uKxuX37pPrtzRKa7oS3x6F0PdKep/X83j5TwwLonh8WG3M2uf0NJwsfjxbO
	6GFCBVmmqPXIfg7Vec9flspCVQ97G8O3Hwp3/5x4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044371;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=aOej4X3RliweZdjDMPbj1gAxHGpDZoI4eKMANSSSeeY=;
	b=Obj9LTWMDsr7NCuemCXR20Sd8IT7H5JJHYrCV4wopaGXZMyHErqwG2dj83PmNAM1
	ClLhEGFb4KpXl+lVv3CB40bHus29aA+NGUXTbVwAxY5oElBdz6HHxWjd7/D52pM0nn8
	wjjNVBg/PEtrMtioPPSHeZ48r7slzcKsd5TXJrz8=
Content-Type: multipart/mixed; boundary="===============8528080733736412045=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] flex: upgrading to 2.7.26 SUCCEEDED
Message-ID: <010101a2a3cbc93c-91add0d2-65db-4a0e-9317-74f7318b9d55-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:11 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253617

--===============8528080733736412045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *flex* to *2.7.26* has Succeeded.

Next steps:
    - apply the patch: git am 0001-flex-upgrade-2.7.18-2.7.26.patch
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
From b8f829b8f264ae6ef4eac89355150a991745fc77 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 23 Dec 2026 15:16:01 +0000
Subject: [PATCH] flex: upgrade 2.7.18 -> 2.7.26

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
---
 ..._compat.nc-skip-the-test-when-the-C-compiler-cann.patch | 7 ++-----
 .../flex/{flex_2.7.18.bb => flex_2.7.26.bb}                | 2 +-
 2 files changed, 3 insertions(+), 6 deletions(-)
 rename meta/recipes-devtools/flex/{flex_2.7.18.bb => flex_2.7.26.bb} (97%)

diff --git a/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch b/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
index b4f0ffe213..411cd5799c 100644
--- a/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
+++ b/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
@@ -1,4 +1,4 @@
-From f24fd4fe4e5fd9011b1aa9d7d2e6560d39487a07 Mon Sep 17 00:00:00 2001
+From 665853cb1c97a0d1dfb67cfabb66f8f49563730a Mon Sep 17 00:00:00 2001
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
diff --git a/meta/recipes-devtools/flex/flex_2.7.18.bb b/meta/recipes-devtools/flex/flex_2.7.26.bb
similarity index 97%
rename from meta/recipes-devtools/flex/flex_2.7.18.bb
rename to meta/recipes-devtools/flex/flex_2.7.26.bb
index f863fe9ef2..c81abf7790 100644
--- a/meta/recipes-devtools/flex/flex_2.7.18.bb
+++ b/meta/recipes-devtools/flex/flex_2.7.26.bb
@@ -17,7 +17,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/flex-${PV}.tar.gz \
            file://0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch \
            "
 
-SRC_URI[sha256sum] = "c4c3c44ba8b8688b5004224a4667ba86a5a896b513ed67559bc63f474e58f261"
+SRC_URI[sha256sum] = "418b74589bac73cfedf49730422a8ec6bc20f68ff564e9e65aa9a8873f18f0bc"
 
 GITHUB_BASE_URI = "https://github.com/westes/flex/releases"
 
-- 
2.47.1


--===============8528080733736412045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="flex-changelog.txt"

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

--===============8528080733736412045==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-flex-upgrade-2.7.18-2.7.26.patch"

RnJvbSBiOGY4MjliOGYyNjRhZTZlZjRlYWM4OTM1NTE1MGE5OTE3NDVmYzc3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTU6MTY6MDEgKzAwMDAKU3ViamVjdDogW1BBVENIXSBm
bGV4OiB1cGdyYWRlIDIuNy4xOCAtPiAyLjcuMjYKCmdoY3IuaW8vd2VzdGVzL2ZsZXgtCmNpQHNo
YTI1NjowNTM0MDM5ODc2ODFiN2VkOTk2ZmZkNjcwNDgxNzUzZDA1YTA0MDdkOGYyOWU2MGM5YjBl
YTBjOWVjYjdiNjA0LkJ1aWx0Cm9uIDIwMjYtMTItMjEgYnkgdGhlIEJ1aWxkIENJIGltYWdlIHdv
cmtmbG93LCBmcm9tIGNvbW1pdApkZmY4MjcyNGM0NGE1MWM0ZWE4ZjI3NDEyNGVhZGIwZjVkYTJi
MjRlLiAgUnVuOgpodHRwczovL2dpdGh1Yi5jb20vd2VzdGVzL2ZsZXgvYWN0aW9ucy9ydW5zLzUw
ODI3NjQxOTc4IEJhc2U6CnVidW50dToyMi4wNCwgcGlubmVkIGF0CgpzaGEyNTY6ZTBmODBjODI5
NTA5ZWY0ZGY5ZTc2YmQ4OTQ0ZWI3YjhlYzI1Y2JiMzc5YjExMmE3Zjk0NDhiMmM3N2E3N2M5Yi5B
ZGRlZCB0bwppdDogR05VIGdldHRleHQgMS4wLCBsaWJ0b29sIDIuNi4yLCBhbmQgZmxleCAyLjYu
NSwgd2hpY2ggYQpnaXQgY2hlY2tvdXQgbmVlZHMgdG8gYnVpbGQgaXRzIHNjYW5uZXIuICBUaGUg
VWJ1bnR1IHBhY2thZ2VzIGFyZQp0aGUgbGF0ZXN0IG9uZXMgb24gdGhlIGJ1aWxkIGRhdGUuCgpn
aGNyLmlvL3dlc3Rlcy9mbGV4LQpjaUBzaGEyNTY6MGU5ZTAwZjZhNDNhYjljMmQwNzkzNDFmNjU3
ZDMzODZjMDg4ZTkwZDNhYjA0NDZlYmIzYWFhNjBmYmVmOWMzNC5CdWlsdApvbiAyMDI2LTEyLTIx
IGJ5IHRoZSBCdWlsZCBDSSBpbWFnZSB3b3JrZmxvdywgZnJvbSBjb21taXQKYWNjODIzMTlmNGRm
M2RkZWE1M2U3MzU2ZmY5MTNhMTNmZDgwYWQ5Ny4gIFJ1bjoKaHR0cHM6Ly9naXRodWIuY29tL3dl
c3Rlcy9mbGV4L2FjdGlvbnMvcnVucy81MDgxNDUyMDg2OSBCYXNlOgp1YnVudHU6MjIuMDQsIHBp
bm5lZCBhdAoKc2hhMjU2OmUwZjgwYzgyOTUwOWVmNGRmOWU3NmJkODk0NGViN2I4ZWMyNWNiYjM3
OWIxMTJhN2Y5NDQ4YjJjNzdhNzdjOWIuQWRkZWQgdG8KaXQ6IEdOVSBnZXR0ZXh0IDEuMCwgbGli
dG9vbCAyLjYuMiwgYW5kIGZsZXggMi42LjUsIHdoaWNoIGEKZ2l0IGNoZWNrb3V0IG5lZWRzIHRv
IGJ1aWxkIGl0cyBzY2FubmVyLiAgVGhlIFVidW50dSBwYWNrYWdlcyBhcmUKdGhlIGxhdGVzdCBv
bmVzIG9uIHRoZSBidWlsZCBkYXRlLgoKZ2hjci5pby93ZXN0ZXMvZmxleC0KY2lAc2hhMjU2OjNj
ZjE0NjdhYTM2ODA2MzNjMjkxMTlhNTcyN2NkZDQyZDlmMjMyZDdhODRjMzdkMTBjYmNiMGRmOTBm
YTY5MjQuQnVpbHQKb24gMjAyNi0xMi0yMSBieSB0aGUgQnVpbGQgQ0kgaW1hZ2Ugd29ya2Zsb3cs
IGZyb20gY29tbWl0CmQ4ZDdiMGUzZDkzYzUwYjA3ODIwZDQ3YzkxOTEwODliMjk2ZDJlZGYuICBS
dW46Cmh0dHBzOi8vZ2l0aHViLmNvbS93ZXN0ZXMvZmxleC9hY3Rpb25zL3J1bnMvNTA3ODk1MzYz
NDEgQmFzZToKdWJ1bnR1OjIyLjA0LCBwaW5uZWQgYXQKCnNoYTI1NjplMGY4MGM4Mjk1MDllZjRk
ZjllNzZiZDg5NDRlYjdiOGVjMjVjYmIzNzliMTEyYTdmOTQ0OGIyYzc3YTc3YzliLkFkZGVkIHRv
Cml0OiBHTlUgZ2V0dGV4dCAxLjAsIGxpYnRvb2wgMi42LjIsIGFuZCBmbGV4IDIuNi41LCB3aGlj
aCBhCmdpdCBjaGVja291dCBuZWVkcyB0byBidWlsZCBpdHMgc2Nhbm5lci4gIFRoZSBVYnVudHUg
cGFja2FnZXMgYXJlCnRoZSBsYXRlc3Qgb25lcyBvbiB0aGUgYnVpbGQgZGF0ZS4KCmdoY3IuaW8v
d2VzdGVzL2ZsZXgtCmNpQHNoYTI1NjplN2QxMzZlMmRlNDAzZDY5Njc1MzdjOTdkMmJkNDU2Yzg5
MGY4MzBkN2Y5NTAwNDM5ZDEzMGFhMmQ0ZWVjMDM4LgoKW2dpdGh1Yi9jb2RlcWwtYWN0aW9uL2Fu
YWx5emVdKGh0dHBzOi8vZ2l0aHViLmNvbS9naXRodWIvY29kZXFsLWFjdGlvbikuVXBkYXRlcwpg
Z2l0aHViL2NvZGVxbC1hY3Rpb24vaW5pdGAgZnJvbSA0LjM5LjUgdG8gNC4zOS42IC0gW1JlbGVh
c2UKbm90ZXNdKGh0dHBzOi8vZ2l0aHViLmNvbS9naXRodWIvY29kZXFsLWFjdGlvbi9yZWxlYXNl
cykgLQoKW0NoYW5nZWxvZ10oaHR0cHM6Ly9naXRodWIuY29tL2dpdGh1Yi9jb2RlcWwtYWN0aW9u
L2Jsb2IvbWFpbi9DSEFOR0VMT0cubWQpLQoKW0NvbW1pdHNdKGh0dHBzOi8vZ2l0aHViLmNvbS9n
aXRodWIvY29kZXFsLWFjdGlvbi9jb21wYXJlLzkxNTQxMmZmMjNlOGI3NjU5NTE3ZTYKMDc0ODdk
YmVhZTAxOGYyOTM0Li4uODE5NTk1ODk5ZDFjZmUxY2M4Njk5NjAwNzM2YWJjZTc1ZDU5ZWRiMylV
cGRhdGVzCmBnaXRodWIvY29kZXFsLWFjdGlvbi9hbmFseXplYCBmcm9tIDQuMzkuNSB0byA0LjM5
LjYgLSBbUmVsZWFzZQpub3Rlc10oaHR0cHM6Ly9naXRodWIuY29tL2dpdGh1Yi9jb2RlcWwtYWN0
aW9uL3JlbGVhc2VzKSAtCgpbQ2hhbmdlbG9nXShodHRwczovL2dpdGh1Yi5jb20vZ2l0aHViL2Nv
ZGVxbC1hY3Rpb24vYmxvYi9tYWluL0NIQU5HRUxPRy5tZCktCgpbQ29tbWl0c10oaHR0cHM6Ly9n
aXRodWIuY29tL2dpdGh1Yi9jb2RlcWwtYWN0aW9uL2NvbXBhcmUvOTE1NDEyZmYyM2U4Yjc2NTk1
MTdlNgowNzQ4N2RiZWFlMDE4ZjI5MzQuLi44MTk1OTU4OTlkMWNmZTFjYzg2OTk2MDA3MzZhYmNl
NzVkNTllZGIzKS0tLSB1cGRhdGVkLQpkZXBlbmRlbmNpZXM6IC0gZGVwZW5kZW5jeS1uYW1lOiBn
aXRodWIvY29kZXFsLWFjdGlvbi9pbml0ICAgZGVwZW5kZW5jeS12ZXJzaW9uOgo0LjM5LjYgICBk
ZXBlbmRlbmN5LXR5cGU6IGRpcmVjdDpwcm9kdWN0aW9uICAgdXBkYXRlLXR5cGU6IHZlcnNpb24t
CnVwZGF0ZTpzZW12ZXItcGF0Y2ggICBkZXBlbmRlbmN5LWdyb3VwOiBnaXRodWItYWN0aW9ucyAt
IGRlcGVuZGVuY3ktbmFtZToKZ2l0aHViL2NvZGVxbC1hY3Rpb24vYW5hbHl6ZSAgIGRlcGVuZGVu
Y3ktdmVyc2lvbjogNC4zOS42ICAgZGVwZW5kZW5jeS10eXBlOgpkaXJlY3Q6cHJvZHVjdGlvbiAg
IHVwZGF0ZS10eXBlOiB2ZXJzaW9uLXVwZGF0ZTpzZW12ZXItcGF0Y2ggICBkZXBlbmRlbmN5LWdy
b3VwOgpnaXRodWItYWN0aW9ucyAuLi4gIFNpZ25lZC1vZmYtYnk6IGRlcGVuZGFib3RbYm90XSA8
c3VwcG9ydEBnaXRodWIuY29tPgoKZ2hjci5pby93ZXN0ZXMvZmxleC0KY2lAc2hhMjU2OmIzMDIy
YjRhMDYzMWM3MjhmYzc2MTcyZmM5MmI1MTVkODMxZDdiNTNhOTU0YjZkZGU2MjE3NzkxYmYyNzJm
YjcuCi0tLQogLi4uX2NvbXBhdC5uYy1za2lwLXRoZS10ZXN0LXdoZW4tdGhlLUMtY29tcGlsZXIt
Y2Fubi5wYXRjaCB8IDcgKystLS0tLQogLi4uL2ZsZXgve2ZsZXhfMi43LjE4LmJiID0+IGZsZXhf
Mi43LjI2LmJifSAgICAgICAgICAgICAgICB8IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMyBpbnNl
cnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9m
bGV4L3tmbGV4XzIuNy4xOC5iYiA9PiBmbGV4XzIuNy4yNi5iYn0gKDk3JSkKCmRpZmYgLS1naXQg
YS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmxleC9mbGV4LzAwMDEtbmFtZXNfY29tcGF0Lm5jLXNr
aXAtdGhlLXRlc3Qtd2hlbi10aGUtQy1jb21waWxlci1jYW5uLnBhdGNoIGIvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL2ZsZXgvZmxleC8wMDAxLW5hbWVzX2NvbXBhdC5uYy1za2lwLXRoZS10ZXN0LXdo
ZW4tdGhlLUMtY29tcGlsZXItY2Fubi5wYXRjaAppbmRleCBiNGYwZmZlMjEzLi40MTFjZDU3OTlj
IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmxleC9mbGV4LzAwMDEtbmFtZXNf
Y29tcGF0Lm5jLXNraXAtdGhlLXRlc3Qtd2hlbi10aGUtQy1jb21waWxlci1jYW5uLnBhdGNoCisr
KyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mbGV4L2ZsZXgvMDAwMS1uYW1lc19jb21wYXQubmMt
c2tpcC10aGUtdGVzdC13aGVuLXRoZS1DLWNvbXBpbGVyLWNhbm4ucGF0Y2gKQEAgLTEsNCArMSw0
IEBACi1Gcm9tIGYyNGZkNGZlNGU1ZmQ5MDExYjFhYTlkN2QyZTY1NjBkMzk0ODdhMDcgTW9uIFNl
cCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDY2NTg1M2NiMWM5N2EwZDFkZmI2N2NmYWJiNjZmOGY0
OTU2MzczMGEgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBWZW5rYXRhc2FpbmF0aCBS
YXZpa2FudGkgPHZlbmthdGFzYWluYXRoLnJhdmlrYW50aUB3aW5kcml2ZXIuY29tPgogRGF0ZTog
TW9uLCAzMCBOb3YgMjAyNiAyMDowMzo0MSArMDAwMAogU3ViamVjdDogW1BBVENIXSBuYW1lc19j
b21wYXQubmM6IHNraXAgdGhlIHRlc3Qgd2hlbiB0aGUgQyBjb21waWxlciBjYW5ub3QKQEAgLTE4
LDcgKzE4LDcgQEAgU2lnbmVkLW9mZi1ieTogVmVua2F0YXNhaW5hdGggUmF2aWthbnRpIDx2ZW5r
YXRhc2FpbmF0aC5yYXZpa2FudGlAd2luZHJpdmVyLmNvbT4KICAxIGZpbGUgY2hhbmdlZCwgNiBp
bnNlcnRpb25zKCspCiAKIGRpZmYgLS1naXQgYS90ZXN0cy9uYW1lc19jb21wYXQubmMgYi90ZXN0
cy9uYW1lc19jb21wYXQubmMKLWluZGV4IDA2OTM1NDguLjZiZGFmMGYgMTAwNjQ0CitpbmRleCBi
NGIyZjY3Li4yODMxNGY5IDEwMDY0NAogLS0tIGEvdGVzdHMvbmFtZXNfY29tcGF0Lm5jCiArKysg
Yi90ZXN0cy9uYW1lc19jb21wYXQubmMKIEBAIC0yNyw2ICsyNywxMiBAQCBlc2FjCkBAIC0zNCw2
ICszNCwzIEBAIGluZGV4IDA2OTM1NDguLjZiZGFmMGYgMTAwNjQ0CiAgY2F0ID4gIiR3b3JrL293
bl90eXBlLmwiIDw8J0VPVCcKICAldG9wewogIHN0cnVjdCB5eWd1dHNfdDsKLS0tIAotMi41NC4w
Ci0KZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mbGV4L2ZsZXhfMi43LjE4LmJi
IGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2ZsZXgvZmxleF8yLjcuMjYuYmIKc2ltaWxhcml0eSBp
bmRleCA5NyUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL2ZsZXgvZmxleF8yLjcu
MTguYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9mbGV4L2ZsZXhfMi43LjI2LmJi
CmluZGV4IGY4NjNmZTllZjIuLmM4MWFiZjc3OTAgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1k
ZXZ0b29scy9mbGV4L2ZsZXhfMi43LjE4LmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9m
bGV4L2ZsZXhfMi43LjI2LmJiCkBAIC0xNyw3ICsxNyw3IEBAIFNSQ19VUkkgPSAiJHtHSVRIVUJf
QkFTRV9VUkl9L2Rvd25sb2FkL3Yke1BWfS9mbGV4LSR7UFZ9LnRhci5neiBcCiAgICAgICAgICAg
IGZpbGU6Ly8wMDAxLW5hbWVzX2NvbXBhdC5uYy1za2lwLXRoZS10ZXN0LXdoZW4tdGhlLUMtY29t
cGlsZXItY2Fubi5wYXRjaCBcCiAgICAgICAgICAgICIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0g
ImM0YzNjNDRiYThiODY4OGI1MDA0MjI0YTQ2NjdiYTg2YTVhODk2YjUxM2VkNjc1NTliYzYzZjQ3
NGU1OGYyNjEiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiNDE4Yjc0NTg5YmFjNzNjZmVkZjQ5NzMw
NDIyYThlYzZiYzIwZjY4ZmY1NjRlOWU2NWFhOWE4ODczZjE4ZjBiYyIKIAogR0lUSFVCX0JBU0Vf
VVJJID0gImh0dHBzOi8vZ2l0aHViLmNvbS93ZXN0ZXMvZmxleC9yZWxlYXNlcyIKIAotLSAKMi40
Ny4xCgo=

--===============8528080733736412045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/flex/flex-dbg: PKGSIZE changed from 15337008 to 17515672 (+14%)
packages/x86-64-v3-poky-linux/flex/flex-ptest: FILELIST: added "/usr/lib/flex/ptest/yyextra_value.txt /usr/lib/flex/ptest/yyterminate_c99.c /usr/lib/flex/ptest/realloc_failure_c99.o /usr/lib/flex/ptest/realloc_failure_c99.l /usr/lib/flex/ptest/yyterminate_c99.o /usr/lib/flex/ptest/buffer_size /usr/lib/flex/ptest/realloc_failure_c99.c /usr/lib/flex/ptest/yyterminate_c99.l /usr/lib/flex/ptest/yyreject_implicit_r /usr/lib/flex/ptest/start_stack_top.l /usr/lib/flex/ptest/cxx_yyinput_eof.ll /usr/lib/flex/ptest/start_stack_top.o /usr/lib/flex/ptest/restart_empty_string.l /usr/lib/flex/ptest/restart_empty_string.o /usr/lib/flex/ptest/yyinput_eof_c99.c /usr/lib/flex/ptest/yyinput_eof_c99.l /usr/lib/flex/ptest/yyinput_eof_c99.o /usr/lib/flex/ptest/start_stack_top.c /usr/lib/flex/ptest/yyterminate_c99 /usr/lib/flex/ptest/restart_empty_string.c /usr/lib/flex/ptest/restart_string_reject_c99.c /usr/lib/flex/ptest/realloc_failure_c99 /usr/lib/flex/ptest/restart_string_reject_c99.o /usr/lib/flex/pt
 est/restart_string_reject_c99.l /usr/lib/flex/ptest/noyypanic_reentrant.c /usr/lib/flex/ptest/noyypanic_cxx.ll /usr/lib/flex/ptest/noyypanic_reentrant.o /usr/lib/flex/ptest/noyypanic_reentrant.l /usr/lib/flex/ptest/restart_null /usr/lib/flex/ptest/start_stack_top_cxx.ll /usr/lib/flex/ptest/restart_string_reject /usr/lib/flex/ptest/recursive_definition.rd /usr/lib/flex/ptest/noyypanic.l /usr/lib/flex/ptest/noyypanic.o /usr/lib/flex/ptest/noyypanic.c /usr/lib/flex/ptest/noyypanic_reentrant /usr/lib/flex/ptest/bufsize_const_c99.c /usr/lib/flex/ptest/buffer_size_c99.o /usr/lib/flex/ptest/buffer_size_c99.l /usr/lib/flex/ptest/buffer_size_c99.c /usr/lib/flex/ptest/bufsize_const_c99.l /usr/lib/flex/ptest/bufsize_const_c99.o /usr/lib/flex/ptest/no_cxx_stub.c /usr/lib/flex/ptest/start_stack_top_cxx.cc /usr/lib/flex/ptest/start_stack_top /usr/lib/flex/ptest/noyypanic_cxx.o /usr/lib/flex/ptest/restart_null.c /usr/lib/flex/ptest/restart_null.l /usr/lib/flex/ptest/buffer_size_c99 /usr/lib/flex/p
 test/restart_null.o /usr/lib/flex/ptest/noyypanic /usr/lib/flex/ptest/line_filename.lf /usr/lib/flex/ptest/yyextra_value_r /usr/lib/flex/ptest/start_stack_top_c99.c /usr/lib/flex/ptest/start_stack_top_c99.l /usr/lib/flex/ptest/start_stack_top_c99.o /usr/lib/flex/ptest/start_stack_top_cxx.o /usr/lib/flex/ptest/realloc_failure.c /usr/lib/flex/ptest/realloc_failure.o /usr/lib/flex/ptest/realloc_failure.l /usr/lib/flex/ptest/yyreject_implicit_nr /usr/lib/flex/ptest/option_value.ov /usr/lib/flex/ptest/cxx_yyinput_eof.cc /usr/lib/flex/ptest/yyextra_value_c99.c /usr/lib/flex/ptest/yyinput_eof_r.c /usr/lib/flex/ptest/yyreject_implicit_c99.o /usr/lib/flex/ptest/yyreject_implicit_c99.l /usr/lib/flex/ptest/yyreject_implicit_c99.c /usr/lib/flex/ptest/yyextra_value_c99.o /usr/lib/flex/ptest/yyinput_eof_r.l /usr/lib/flex/ptest/yyextra_value_c99.l /usr/lib/flex/ptest/yyinput_eof_r.o /usr/lib/flex/ptest/restart_string_reject.o /usr/lib/flex/ptest/start_stack_top_reentrant.l /usr/lib/flex/ptest/star
 t_stack_top_reentrant.o /usr/lib/flex/ptest/restart_string_reject.l /usr/lib/flex/ptest/restart_string_reject.c /usr/lib/flex/ptest/start_stack_top_reentrant.c /usr/lib/flex/ptest/start_stack_top_cxx /usr/lib/flex/ptest/outfile_delete.od /usr/lib/flex/ptest/buffer_size_cxx.cc /usr/lib/flex/ptest/restart_empty_string_c99.l /usr/lib/flex/ptest/restart_empty_string_c99.o /usr/lib/flex/ptest/cxx_yyinput_eof /usr/lib/flex/ptest/restart_null_c99.l /usr/lib/flex/ptest/restart_null_c99.o /usr/lib/flex/ptest/restart_null_c99.c /usr/lib/flex/ptest/restart_empty_string_c99.c /usr/lib/flex/ptest/restart_null_c99 /usr/lib/flex/ptest/start_stack_top_reentrant /usr/lib/flex/ptest/yywrap_declaration.ywd /usr/lib/flex/ptest/buffer_size_r.c /usr/lib/flex/ptest/restart_null_r.c /usr/lib/flex/ptest/buffer_size_r.o /usr/lib/flex/ptest/restart_null_r.l /usr/lib/flex/ptest/restart_null_r.o /usr/lib/flex/ptest/buffer_size_cxx.o /usr/lib/flex/ptest/buffer_size_r.l /usr/lib/flex/ptest/buffer_size_cxx.ll /usr
 /lib/flex/ptest/yyinput_eof_r /usr/lib/flex/ptest/noyypanic_cxx /usr/lib/flex/ptest/buffer_size_cxx /usr/lib/flex/ptest/noyypanic_cxx.cc /usr/lib/flex/ptest/yyinput_eof.c /usr/lib/flex/ptest/realloc_failure /usr/lib/flex/ptest/restart_string_reject_c99 /usr/lib/flex/ptest/yyinput_eof.o /usr/lib/flex/ptest/yyinput_eof.l /usr/lib/flex/ptest/restart_null_r /usr/lib/flex/ptest/start_stack_top_c99 /usr/lib/flex/ptest/buffer_size.l /usr/lib/flex/ptest/buffer_size.o /usr/lib/flex/ptest/yyextra_value_r.c /usr/lib/flex/ptest/yyreject_implicit_nr.c /usr/lib/flex/ptest/yyreject_implicit_nr.l /usr/lib/flex/ptest/yyreject_implicit_nr.o /usr/lib/flex/ptest/restart_empty_string /usr/lib/flex/ptest/cxx_yyinput_eof.o /usr/lib/flex/ptest/yyextra_value_r.o /usr/lib/flex/ptest/buffer_size.c /usr/lib/flex/ptest/yyextra_value_r.l /usr/lib/flex/ptest/yyreject_implicit_c99 /usr/lib/flex/ptest/buffer_size_r /usr/lib/flex/ptest/yyinput_eof_c99 /usr/lib/flex/ptest/yyreject_implicit_r.c /usr/lib/flex/ptest/buf
 size_const_c99 /usr/lib/flex/ptest/yyreject_implicit_r.o /usr/lib/flex/ptest/yyreject_implicit_r.l /usr/lib/flex/ptest/yyinput_eof /usr/lib/flex/ptest/yyreject_implicit.txt /usr/lib/flex/ptest/restart_empty_string_c99 /usr/lib/flex/ptest/yyextra_value_c99"
packages/x86-64-v3-poky-linux/flex/flex-ptest: PKGSIZE changed from 47788590 to 54454441 (+14%)
packages/x86-64-v3-poky-linux/flex/flex-src: PKGSIZE changed from 20715442 to 23328443 (+13%)

--===============8528080733736412045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/flex/flex-dbg: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-dbg: FILELIST: added "/usr/lib/flex/ptest/.debug/yyextra_value_c99 /usr/lib/flex/ptest/.debug/buffer_size_r /usr/lib/flex/ptest/.debug/yyextra_value_r /usr/lib/flex/ptest/.debug/restart_null_c99 /usr/lib/flex/ptest/.debug/restart_string_reject /usr/lib/flex/ptest/.debug/restart_null /usr/lib/flex/ptest/.debug/bufsize_const_c99 /usr/lib/flex/ptest/.debug/yyinput_eof_r /usr/lib/flex/ptest/.debug/restart_empty_string_c99 /usr/lib/flex/ptest/.debug/start_stack_top_cxx /usr/lib/flex/ptest/.debug/yyreject_implicit_nr /usr/lib/flex/ptest/.debug/yyinput_eof_c99 /usr/lib/flex/ptest/.debug/restart_string_reject_c99 /usr/lib/flex/ptest/.debug/buffer_size_cxx /usr/lib/flex/ptest/.debug/buffer_size /usr/lib/flex/ptest/.debug/restart_null_r /usr/lib/flex/ptest/.debug/yyreject_implicit_r /usr/lib/flex/ptest/.debug/realloc_failure_c99 /usr/lib/flex/ptest/.debug/noyypanic_cxx /usr/lib/flex/ptest/.debug/restart_empty_string /usr/lib/flex/ptest/.debug/yyreject_im
 plicit_c99 /usr/lib/flex/ptest/.debug/start_stack_top /usr/lib/flex/ptest/.debug/yyterminate_c99 /usr/lib/flex/ptest/.debug/start_stack_top_reentrant /usr/lib/flex/ptest/.debug/yyinput_eof /usr/lib/flex/ptest/.debug/start_stack_top_c99 /usr/lib/flex/ptest/.debug/realloc_failure /usr/lib/flex/ptest/.debug/buffer_size_c99 /usr/lib/flex/ptest/.debug/cxx_yyinput_eof /usr/lib/flex/ptest/.debug/noyypanic_reentrant /usr/lib/flex/ptest/.debug/noyypanic"
packages/x86-64-v3-poky-linux/flex/flex-dbg: PKGSIZE changed from 15337008 to 17515672 (+14%)
packages/x86-64-v3-poky-linux/flex/flex-dbg: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-dev: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-dev: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-doc: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-doc: PKGSIZE changed from 506931 to 517805 (+2%)
packages/x86-64-v3-poky-linux/flex/flex-doc: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-libfl: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-libfl: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-bg: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-bg: PKGSIZE changed from 27092 to 27239 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-bg: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-ca: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ca: PKGSIZE changed from 19323 to 19431 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ca: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-da: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-da: PKGSIZE changed from 18183 to 18287 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-da: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-de: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-de: PKGSIZE changed from 19176 to 20591 (+7%)
packages/x86-64-v3-poky-linux/flex/flex-locale-de: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-en+boldquot: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-en+boldquot: PKGSIZE changed from 19079 to 19421 (+2%)
packages/x86-64-v3-poky-linux/flex/flex-locale-en+boldquot: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-en+quot: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-en+quot: PKGSIZE changed from 18915 to 19249 (+2%)
packages/x86-64-v3-poky-linux/flex/flex-locale-en+quot: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-eo: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-eo: PKGSIZE changed from 18025 to 18127 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-eo: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-es: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-es: PKGSIZE changed from 19270 to 19375 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-es: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-fi: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-fi: PKGSIZE changed from 18997 to 19097 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-fi: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-fr: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-fr: PKGSIZE changed from 21339 to 21449 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-fr: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-ga: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ga: PKGSIZE changed from 19179 to 19278 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ga: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-hr: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-hr: PKGSIZE changed from 18516 to 18619 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-hr: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-ka: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ka: PKGSIZE changed from 5040 to 5225 (+4%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ka: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-ko: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ko: PKGSIZE changed from 19484 to 19584 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ko: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-lv: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-lv: PKGSIZE changed from 20131 to 20230 (+0%)
packages/x86-64-v3-poky-linux/flex/flex-locale-lv: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-nl: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-nl: PKGSIZE changed from 19979 to 20082 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-nl: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-pl: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-pl: PKGSIZE changed from 20265 to 20373 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-pl: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-pt-br: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-pt-br: PKGSIZE changed from 20368 to 20472 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-pt-br: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-pt: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-pt: PKGSIZE changed from 20068 to 20174 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-pt: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-ro: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ro: PKGSIZE changed from 21269 to 21383 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ro: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-ru: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ru: PKGSIZE changed from 24488 to 24624 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ru: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-sr: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-sr: PKGSIZE changed from 22953 to 23083 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-sr: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-sv: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-sv: PKGSIZE changed from 19766 to 19872 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-sv: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-tr: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-tr: PKGSIZE changed from 18677 to 18783 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-tr: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-uk: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-uk: PKGSIZE changed from 26195 to 26325 (+0%)
packages/x86-64-v3-poky-linux/flex/flex-locale-uk: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-vi: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-vi: PKGSIZE changed from 19978 to 20089 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-vi: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-cn: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-cn: PKGSIZE changed from 17348 to 17441 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-cn: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-tw: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-tw: PKGSIZE changed from 17503 to 17596 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-tw: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-ptest: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-ptest: FILELIST: added "/usr/lib/flex/ptest/bufsize_const_c99 /usr/lib/flex/ptest/cxx_yyinput_eof.ll /usr/lib/flex/ptest/noyypanic_cxx.ll /usr/lib/flex/ptest/cxx_yyinput_eof /usr/lib/flex/ptest/recursive_definition.rd /usr/lib/flex/ptest/buffer_size_c99.l /usr/lib/flex/ptest/buffer_size_c99.o /usr/lib/flex/ptest/restart_null_r /usr/lib/flex/ptest/yyextra_value_c99 /usr/lib/flex/ptest/buffer_size_c99.c /usr/lib/flex/ptest/yyterminate_c99 /usr/lib/flex/ptest/yyreject_implicit_r /usr/lib/flex/ptest/restart_null_r.c /usr/lib/flex/ptest/restart_null_r.o /usr/lib/flex/ptest/restart_null_r.l /usr/lib/flex/ptest/no_cxx_stub.c /usr/lib/flex/ptest/option_value.ov /usr/lib/flex/ptest/restart_empty_string.o /usr/lib/flex/ptest/bufsize_const_c99.c /usr/lib/flex/ptest/start_stack_top.o /usr/lib/flex/ptest/restart_empty_string.l /usr/lib/flex/ptest/yywrap_declaration.ywd /usr/lib/flex/ptest/restart_string_reject_c99 /usr/lib/flex/ptest/start_stack_top.l /usr/
 lib/flex/ptest/restart_empty_string.c /usr/lib/flex/ptest/bufsize_const_c99.o /usr/lib/flex/ptest/start_stack_top.c /usr/lib/flex/ptest/bufsize_const_c99.l /usr/lib/flex/ptest/restart_empty_string_c99.o /usr/lib/flex/ptest/restart_empty_string_c99.l /usr/lib/flex/ptest/restart_empty_string_c99.c /usr/lib/flex/ptest/line_filename.lf /usr/lib/flex/ptest/yyinput_eof_r /usr/lib/flex/ptest/yyextra_value.txt /usr/lib/flex/ptest/noyypanic_cxx /usr/lib/flex/ptest/restart_null.c /usr/lib/flex/ptest/yyinput_eof.c /usr/lib/flex/ptest/yyinput_eof.l /usr/lib/flex/ptest/yyreject_implicit_c99 /usr/lib/flex/ptest/restart_null.o /usr/lib/flex/ptest/yyinput_eof.o /usr/lib/flex/ptest/restart_null.l /usr/lib/flex/ptest/start_stack_top_cxx /usr/lib/flex/ptest/buffer_size_cxx /usr/lib/flex/ptest/buffer_size_r.c /usr/lib/flex/ptest/buffer_size_r.l /usr/lib/flex/ptest/buffer_size_r.o /usr/lib/flex/ptest/yyreject_implicit_nr /usr/lib/flex/ptest/restart_null /usr/lib/flex/ptest/yyreject_implicit_r.c /usr/lib
 /flex/ptest/yyextra_value_r.c /usr/lib/flex/ptest/yyreject_implicit_r.l /usr/lib/flex/ptest/yyextra_value_r.l /usr/lib/flex/ptest/yyreject_implicit_r.o /usr/lib/flex/ptest/yyinput_eof /usr/lib/flex/ptest/yyextra_value_r.o /usr/lib/flex/ptest/noyypanic_reentrant.c /usr/lib/flex/ptest/start_stack_top_reentrant /usr/lib/flex/ptest/yyreject_implicit.txt /usr/lib/flex/ptest/restart_null_c99 /usr/lib/flex/ptest/noyypanic.o /usr/lib/flex/ptest/noyypanic.l /usr/lib/flex/ptest/noyypanic.c /usr/lib/flex/ptest/buffer_size_cxx.o /usr/lib/flex/ptest/outfile_delete.od /usr/lib/flex/ptest/restart_empty_string_c99 /usr/lib/flex/ptest/noyypanic_reentrant.l /usr/lib/flex/ptest/noyypanic_reentrant.o /usr/lib/flex/ptest/buffer_size.o /usr/lib/flex/ptest/buffer_size.l /usr/lib/flex/ptest/restart_null_c99.o /usr/lib/flex/ptest/restart_null_c99.l /usr/lib/flex/ptest/restart_null_c99.c /usr/lib/flex/ptest/buffer_size.c /usr/lib/flex/ptest/start_stack_top_c99 /usr/lib/flex/ptest/buffer_size_r /usr/lib/flex/
 ptest/noyypanic /usr/lib/flex/ptest/realloc_failure.c /usr/lib/flex/ptest/realloc_failure.l /usr/lib/flex/ptest/realloc_failure.o /usr/lib/flex/ptest/buffer_size_cxx.cc /usr/lib/flex/ptest/realloc_failure_c99.l /usr/lib/flex/ptest/realloc_failure_c99.o /usr/lib/flex/ptest/yyreject_implicit_nr.c /usr/lib/flex/ptest/yyreject_implicit_nr.o /usr/lib/flex/ptest/yyreject_implicit_nr.l /usr/lib/flex/ptest/realloc_failure_c99.c /usr/lib/flex/ptest/yyterminate_c99.c /usr/lib/flex/ptest/realloc_failure_c99 /usr/lib/flex/ptest/restart_string_reject.l /usr/lib/flex/ptest/restart_string_reject.o /usr/lib/flex/ptest/restart_string_reject_c99.c /usr/lib/flex/ptest/restart_string_reject_c99.l /usr/lib/flex/ptest/restart_string_reject.c /usr/lib/flex/ptest/restart_string_reject_c99.o /usr/lib/flex/ptest/restart_string_reject /usr/lib/flex/ptest/yyterminate_c99.l /usr/lib/flex/ptest/yyterminate_c99.o /usr/lib/flex/ptest/yyextra_value_c99.c /usr/lib/flex/ptest/yyinput_eof_c99 /usr/lib/flex/ptest/yyrej
 ect_implicit_c99.l /usr/lib/flex/ptest/yyreject_implicit_c99.o /usr/lib/flex/ptest/yyreject_implicit_c99.c /usr/lib/flex/ptest/yyextra_value_c99.l /usr/lib/flex/ptest/yyextra_value_c99.o /usr/lib/flex/ptest/start_stack_top /usr/lib/flex/ptest/realloc_failure /usr/lib/flex/ptest/noyypanic_cxx.o /usr/lib/flex/ptest/buffer_size_c99 /usr/lib/flex/ptest/noyypanic_reentrant /usr/lib/flex/ptest/start_stack_top_reentrant.o /usr/lib/flex/ptest/start_stack_top_reentrant.l /usr/lib/flex/ptest/start_stack_top_reentrant.c /usr/lib/flex/ptest/start_stack_top_cxx.ll /usr/lib/flex/ptest/cxx_yyinput_eof.o /usr/lib/flex/ptest/yyinput_eof_r.c /usr/lib/flex/ptest/yyinput_eof_c99.c /usr/lib/flex/ptest/noyypanic_cxx.cc /usr/lib/flex/ptest/yyinput_eof_c99.o /usr/lib/flex/ptest/yyinput_eof_c99.l /usr/lib/flex/ptest/yyinput_eof_r.o /usr/lib/flex/ptest/yyinput_eof_r.l /usr/lib/flex/ptest/restart_empty_string /usr/lib/flex/ptest/cxx_yyinput_eof.cc /usr/lib/flex/ptest/buffer_size /usr/lib/flex/ptest/yyextra_va
 lue_r /usr/lib/flex/ptest/start_stack_top_c99.c /usr/lib/flex/ptest/start_stack_top_c99.o /usr/lib/flex/ptest/start_stack_top_c99.l /usr/lib/flex/ptest/start_stack_top_cxx.o /usr/lib/flex/ptest/buffer_size_cxx.ll /usr/lib/flex/ptest/start_stack_top_cxx.cc"
packages/x86-64-v3-poky-linux/flex/flex-ptest: PKGSIZE changed from 47788590 to 54454441 (+14%)
packages/x86-64-v3-poky-linux/flex/flex-ptest: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-src: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-src: FILELIST: directory renamed /usr/src/debug/flex/2.7.18/src -> /usr/src/debug/flex/2.7.26/src, removed "/usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Cem.ser.c /usr/src/debug/flex/2.7.18/tests/yymorearrayrefill_c99.c /usr/src/debug/flex/2.7.18/tests/flex_debug_prefix_nr_scanner.c /usr/src/debug/flex/2.7.18/tests/array_nr.c /usr/src/debug/flex/2.7.18/tests/yyless_r.c /usr/src/debug/flex/2.7.18/tests/yymore_r.c /usr/src/debug/flex/2.7.18/tests/preposix_r.c /usr/src/debug/flex/2.7.18/tests/no_input_unput_r.c /usr/src/debug/flex/2.7.18/tests/fast_nul.c /usr/src/debug/flex/2.7.18/tests/legacy_hooks.c /usr/src/debug/flex/2.7.18/tests/string_nr.c /usr/src/debug/flex/2.7.18/tests/scan_length_c99.c /usr/src/debug/flex/2.7.18/tests/noyyread.c /usr/src/debug/flex/2.7.18/tests/start_stack_underflow.c /usr/src/debug/flex/2.7.18/tests/batch_nul_c99.c /usr/src/debug/flex/2.7.18/tests/tables_fload_bad.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr
 -Caef.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Caem.opt.c /usr/src/debug/flex/2.7.18/tests/yymorearraybol_nr.c /usr/src/debug/flex/2.7.18/tests/batch_nul.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Caef.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Caem.opt.c /usr/src/debug/flex/2.7.18/tests/basic_c99.c /usr/src/debug/flex/2.7.18/tests/cxx_legacy_members.cc /usr/src/debug/flex/2.7.18/tests/buffer_typedef_legacy.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-CaexF.ser.c /usr/src/debug/flex/2.7.18/tests/yyinput_buffer_c99.c /usr/src/debug/flex/2.7.18/tests/long_call_c99.c /usr/src/debug/flex/2.7.18/tests/extended_c99.c /usr/src/debug/flex/2.7.18/tests/yymorearrayrefill_r.c /usr/src/debug/flex/2.7.18/tests/include_by_push.direct.c /usr/src/debug/flex/2.7.18/tests/cxx_basic.cc /usr/src/debug/flex/2.7.18/tests/debug_nr.c /usr/src/debug/flex/2.7.18/tests/lineno_r.c /usr/src/debug/flex/2.7.18/tests/rescan_r.direct.c /usr/src/debug/flex/2.7.18/tests/
 tableopts_ser_r-CaexF.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-CaexF.ver.c /usr/src/debug/flex/2.7.18/tests/yylessbol0_nr.c /usr/src/debug/flex/2.7.18/tests/cxx_c_buffer_state_cpp.cc /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Cf.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Cm.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Cm.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Ca.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Ce.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Cm.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Ca.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Ce.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Cf.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Ca.opt.c /usr/src/debug/flex/2.7.18/tests/preposix_c99.c /usr/src/debug/flex/2.7.18/tests/vartrailing_r.c /usr/src/debug/flex/2.7.18/tests/lineno_nr.c /usr/src/debug/flex/2.7.18/tests/vartrailing_c99.c /usr/src/debug/fl
 ex/2.7.18/tests/yymoreunput_c99.c /usr/src/debug/flex/2.7.18/tests/quoteincomment_c99.c /usr/src/debug/flex/2.7.18/tests/yyunput_r.c /usr/src/debug/flex/2.7.18/tests/yylessbol0_r.c /usr/src/debug/flex/2.7.18/tests/defaultrule_nr.c /usr/src/debug/flex/2.7.18/tests/cxx_yydecl_yyclass.cc /usr/src/debug/flex/2.7.18/tests/cxx_c_buffer_state_c.cc /usr/src/debug/flex/2.7.18/tests/prefix_c99.c /usr/src/debug/flex/2.7.18/tests/quoteincomment_r.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_r_1.h /usr/src/debug/flex/2.7.18/tests/yytext_input_c99.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_r_1.c /usr/src/debug/flex/2.7.18/tests/scan_length.h /usr/src/debug/flex/2.7.18/tests/unput_input.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-CaexF.ver.c /usr/src/debug/flex/2.7.18/tests/cxx_c_buffer_state_flex_first.cc /usr/src/debug/flex/2.7.18/tests/no_backing_up.c /usr/src/debug/flex/2.7.18/tests/bison_yylloc_parser.y /usr/src/debug/flex/2.7.18/tests/bison_yylval_parser.y /usr/src
 /debug/flex/2.7.18/tests/user_input_r.c /usr/src/debug/flex/2.7.18/tests/bison_yylloc_parser.c /usr/src/debug/flex/2.7.18/tests/bison_yylval_parser.c /usr/src/debug/flex/2.7.18/tests/defaultrule_r.c /usr/src/debug/flex/2.7.18/tests/bison_yylloc_parser.h /usr/src/debug/flex/2.7.18/tests/bison_yylval_parser.h /usr/src/debug/flex/2.7.18/tests/yymorearrayless_nr.c /usr/src/debug/flex/2.7.18/tests/string_r.c /usr/src/debug/flex/2.7.18/tests/defaultrule_c99.c /usr/src/debug/flex/2.7.18/tests/line_directives.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_r_2.h /usr/src/debug/flex/2.7.18/tests/multiple_scanners_r_2.c /usr/src/debug/flex/2.7.18/tests/cxx_c_buffer_state_main.cc /usr/src/debug/flex/2.7.18/tests/rescan_nr.direct.c /usr/src/debug/flex/2.7.18/tests/yyless_nr.c /usr/src/debug/flex/2.7.18/tests/yymore_nr.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Caef.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Caem.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-C
 aef.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Caem.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Cf.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-CaexF.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Caef.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Caem.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Caef.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Caem.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Ca.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Ce.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Cf.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Cm.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Ca.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Ce.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Cf.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Cm.ser.c /usr/src/debug/flex/2.7.18/tests/full_8bit.c /usr/src/debug/flex/2.7.18/tests/debug_r.
 c /usr/src/debug/flex/2.7.18/tests/at_bol_fast.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Caef.ser.c /usr/src/debug/flex/2.7.18/tests/posix_c99.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Caem.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Caef.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Caem.ver.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitchafter_r.c /usr/src/debug/flex/2.7.18/tests/bison_nr_main.c /usr/src/debug/flex/2.7.18/tests/yylessbol_r.c /usr/src/debug/flex/2.7.18/tests/quotes.c /usr/src/debug/flex/2.7.18/tests/tables_verify_bad.c /usr/src/debug/flex/2.7.18/tests/cxx_multiple_scanners_1.cc /usr/src/debug/flex/2.7.18/tests/cxx_multiple_scanners_2.cc /usr/src/debug/flex/2.7.18/tests/cxx_nodefault.cc /usr/src/debug/flex/2.7.18/tests/yymorearrayswitch_nr.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitch_r.c /usr/src/debug/flex/2.7.18/tests/reject_nr.c /usr/src/debug/flex/2.7.18/tests/fast_nul_tables.c /usr/src/debug/flex/2.7.18/test
 s/yymorearrayless_r.c /usr/src/debug/flex/2.7.18/tests/yymorearrayless_c99.c /usr/src/debug/flex/2.7.18/tests/yylessbol_nr.c /usr/src/debug/flex/2.7.18/tests/extended_r.c /usr/src/debug/flex/2.7.18/tests/yymorearraybol_c99.c /usr/src/debug/flex/2.7.18/tests/noyyread_cxx.cc /usr/src/debug/flex/2.7.18/tests/yytext_input.c /usr/src/debug/flex/2.7.18/tests/mem_c99.c /usr/src/debug/flex/2.7.18/tests/input_yyless.c /usr/src/debug/flex/2.7.18/tests/array_c99.c /usr/src/debug/flex/2.7.18/tests/reject_c99.c /usr/src/debug/flex/2.7.18/tests/extended_nr.c /usr/src/debug/flex/2.7.18/tests/vartrailing_nr.c /usr/src/debug/flex/2.7.18/tests/start_stack_underflow_c99.c /usr/src/debug/flex/2.7.18/tests/at_bol_member.c /usr/src/debug/flex/2.7.18/tests/yyterminate.c /usr/src/debug/flex/2.7.18/tests/alloc_extra_c99.c /usr/src/debug/flex/2.7.18/tests/declared_yyinput.c /usr/src/debug/flex/2.7.18/tests/declared_yyunput.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitchafter_c99.c /usr/src/debug/flex/2.
 7.18/tests/header_r_scanner.h /usr/src/debug/flex/2.7.18/tests/header_nr_scanner.c /usr/src/debug/flex/2.7.18/tests/flexname_nr.c /usr/src/debug/flex/2.7.18/tests/header_nr_scanner.h /usr/src/debug/flex/2.7.18/tests/fixedtrailing_c99.c /usr/src/debug/flex/2.7.18/tests/header_r_scanner.c /usr/src/debug/flex/2.7.18/tests/header_nr_main.c /usr/src/debug/flex/2.7.18/tests/lineno_generated.l /usr/src/debug/flex/2.7.18/tests/lineno_generated.c /usr/src/debug/flex/2.7.18/tests/top.h /usr/src/debug/flex/2.7.18/tests/fixedtrailing_r.c /usr/src/debug/flex/2.7.18/tests/buf_size_section1.c /usr/src/debug/flex/2.7.18/tests/input_yyless_c99.c /usr/src/debug/flex/2.7.18/tests/yylessbol0_c99.c /usr/src/debug/flex/2.7.18/tests/top.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitch_c99.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_nr_1.h /usr/src/debug/flex/2.7.18/tests/multiple_scanners_nr_2.h /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Cam.ser.c /usr/src/debug/flex/2.7.18/tests/tableo
 pts_opt_r-Cem.opt.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_nr_1.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_nr_2.c /usr/src/debug/flex/2.7.18/tests/basic_r.c /usr/src/debug/flex/2.7.18/tests/bol_c99.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_r_main.c /usr/src/debug/flex/2.7.18/tests/cxx_yywrap.cc /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-CaexF.ser.c /usr/src/debug/flex/2.7.18/tests/legacy_defines_nr.c /usr/src/debug/flex/2.7.18/tests/yyless_c99.c /usr/src/debug/flex/2.7.18/tests/yymore_c99.c /usr/src/debug/flex/2.7.18/tests/cxx_multiple_scanners_main.cc /usr/src/debug/flex/2.7.18/tests/header_r_main.c /usr/src/debug/flex/2.7.18/tests/cxx_c_buffer_state_c.h /usr/src/debug/flex/2.7.18/tests/yylessbol_c99.c /usr/src/debug/flex/2.7.18/tests/posixlycorrect_nr.c /usr/src/debug/flex/2.7.18/tests/ccl_nr.c /usr/src/debug/flex/2.7.18/tests/ccl_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-CxF.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_
 c99-Cae.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Cam.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Cem.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-CxF.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Cae.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Cam.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Cem.ser.c /usr/src/debug/flex/2.7.18/tests/bol_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Ce.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Cf.opt.c /usr/src/debug/flex/2.7.18/tests/posix_nr.c /usr/src/debug/flex/2.7.18/tests/prefix_r.c /usr/src/debug/flex/2.7.18/tests/state_buf_push.direct.c /usr/src/debug/flex/2.7.18/tests/yywrap_r.i3.c /usr/src/debug/flex/2.7.18/tests/yyextra_nr.c /usr/src/debug/flex/2.7.18/tests/yyunput_nr.c /usr/src/debug/flex/2.7.18/tests/tableopts_nr.c /usr/src/debug/flex/2.7.18/tests/prefix_nr.c /usr/src/debug/flex/2.7.18/tests/yy_break.c /usr/src/debug/flex/2.7.18/tests/tabl
 eopts_opt_c99-Ca.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Ce.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Cf.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Cm.opt.c /usr/src/debug/flex/2.7.18/tests/yymorearray_r.c /usr/src/debug/flex/2.7.18/tests/mem_r.c /usr/src/debug/flex/2.7.18/tests/declared_yyinput_r.c /usr/src/debug/flex/2.7.18/tests/ccl_c99.c /usr/src/debug/flex/2.7.18/tests/yymorearray_nr.c /usr/src/debug/flex/2.7.18/tests/lineno_c99.c /usr/src/debug/flex/2.7.18/tests/tables_bad.h /usr/src/debug/flex/2.7.18/tests/quoteincomment_nr.c /usr/src/debug/flex/2.7.18/tests/yyinput_buffer.c /usr/src/debug/flex/2.7.18/tests/bol_nr.c /usr/src/debug/flex/2.7.18/tests/tableopts_r.c /usr/src/debug/flex/2.7.18/tests/bison_nr_parser.y /usr/src/debug/flex/2.7.18/tests/bison_nr_parser.c /usr/src/debug/flex/2.7.18/tests/large_tables.c /usr/src/debug/flex/2.7.18/tests/yymorearray_c99.c /usr/src/debug/flex/2.7.18/tests/bison_nr_parser.h /usr/src/debug/flex/2
 .7.18/tests/fixedtrailing_nr.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-CaexF.ver.c /usr/src/debug/flex/2.7.18/tests/bison_nr_scanner.h /usr/src/debug/flex/2.7.18/tests/bison_nr_scanner.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-CaexF.opt.c /usr/src/debug/flex/2.7.18/tests/yymorearraybol_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_c99.c /usr/src/debug/flex/2.7.18/tests/yyterminate_cxx.cc /usr/src/debug/flex/2.7.18/tests/cxx_restart.cc /usr/src/debug/flex/2.7.18/tests/top_main.c /usr/src/debug/flex/2.7.18/tests/noyyread_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Cm.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Cm.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Ca.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Ca.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-CaexF.opt.c /usr/src/debug/flex/2.7.18/tests/scan_length.direct.c /usr/src/debug/flex/2.7.18/tests/yymoreunput_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-
 Cm.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Ce.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Ce.ser.c /usr/src/debug/flex/2.7.18/tests/flex_debug_prefix_nr_main.c /usr/src/debug/flex/2.7.18/tests/preposix_nr.c /usr/src/debug/flex/2.7.18/tests/posix_r.c /usr/src/debug/flex/2.7.18/tests/pthread.c /usr/src/debug/flex/2.7.18/tests/bison_yylloc_main.c /usr/src/debug/flex/2.7.18/tests/bison_yylval_main.c /usr/src/debug/flex/2.7.18/tests/debug_c99.c /usr/src/debug/flex/2.7.18/tests/cxx_yy_input.cc /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Cae.opt.c /usr/src/debug/flex/2.7.18/tests/cxx_reject.cc /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Cam.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Cem.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-CxF.opt.c /usr/src/debug/flex/2.7.18/tests/string_c99.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Ca.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-CxF.ser.c /usr/src/debug/flex/2.7.18/
 tests/tableopts_ver_nr-Cae.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Cam.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Cem.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-CxF.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Cae.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Cf.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Cf.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Ce.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Cam.ser.c /usr/src/debug/flex/2.7.18/tests/echo_override_r.c /usr/src/debug/flex/2.7.18/tests/cxx_buffer_stack.cc /usr/src/debug/flex/2.7.18/tests/flexname_r.c /usr/src/debug/flex/2.7.18/tests/mem_nr.c /usr/src/debug/flex/2.7.18/tests/flexname_c99.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Cem.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-CxF.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Cae.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Cam.ver.c /usr/src/debug
 /flex/2.7.18/tests/tableopts_ver_r-CxF.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Cae.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Cam.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-CxF.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Cae.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Cem.ver.c /usr/src/debug/flex/2.7.18/tests/yyextra_c99.c /usr/src/debug/flex/2.7.18/tests/yyunput_c99.c /usr/src/debug/flex/2.7.18/tests/basic_nr.c /usr/src/debug/flex/2.7.18/tests/reject_r.c /usr/src/debug/flex/2.7.18/tests/cxx_buffer_typedef_legacy.cc /usr/src/debug/flex/2.7.18/tests/multiple_scanners_nr_main.c /usr/src/debug/flex/2.7.18/tests/alloc_extra_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Caef.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Caem.ver.c /usr/src/debug/flex/2.7.18/tests/cxx_yyunput_member.cc /usr/src/debug/flex/2.7.18/tests/yymoreunput_nr.c /usr/src/debug/flex/2.7.18/tests/yymorearrayrefill_nr.c /usr/src/debug/fle
 x/2.7.18/tests/eof_continued.c /usr/src/debug/flex/2.7.18/tests/lexcompat_nr.c /usr/src/debug/flex/2.7.18/tests/bison_yylloc_scanner.c /usr/src/debug/flex/2.7.18/tests/bison_yylval_scanner.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitchafter_nr.c /usr/src/debug/flex/2.7.18/tests/bison_yylloc_scanner.h /usr/src/debug/flex/2.7.18/tests/bison_yylval_scanner.h /usr/src/debug/flex/2.7.18/tests/include_by_reentrant.direct.c /usr/src/debug/flex/2.7.18/tests/include_by_buffer.direct.c /usr/src/debug/flex/2.7.18/tests/array_r.c /usr/src/debug/flex/2.7.18/tests/flex_debug_nr_scanner.c /usr/src/debug/flex/2.7.18/tests/flex_debug_nr_main.c /usr/src/debug/flex/2.7.18/tests/user_yy_functions.c /usr/src/debug/flex/2.7.18/tests/fatal_error_name.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Cae.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Cam.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Cem.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-CxF.opt.c", added
  "/usr/src/debug/flex/2.7.26/tests/bison_nr_parser.h /usr/src/debug/flex/2.7.26/tests/yymorearray_c99.c /usr/src/debug/flex/2.7.26/tests/bison_nr_parser.c /usr/src/debug/flex/2.7.26/tests/defaultrule_c99.c /usr/src/debug/flex/2.7.26/tests/line_directives.c /usr/src/debug/flex/2.7.26/tests/bison_nr_parser.y /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-Ca.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-Ce.ser.c /usr/src/debug/flex/2.7.26/tests/string_r.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-Cf.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-Cm.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_c99-Ca.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_c99-Ce.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_c99-Cf.ver.c /usr/src/debug/flex/2.7.26/tests/posixlycorrect_nr.c /usr/src/debug/flex/2.7.26/tests/yylessbol0_nr.c /usr/src/debug/flex/2.7.26/tests/start_stack_underflow.c /usr/src/debug/flex/2.7.26/tests/multiple_scanners_nr_main.c /usr/
 src/debug/flex/2.7.26/tests/array_c99.c /usr/src/debug/flex/2.7.26/tests/bol_nr.c /usr/src/debug/flex/2.7.26/tests/yymorearrayswitch_r.c /usr/src/debug/flex/2.7.26/tests/multiple_scanners_r_2.h /usr/src/debug/flex/2.7.26/tests/echo_override_r.c /usr/src/debug/flex/2.7.26/tests/multiple_scanners_r_2.c /usr/src/debug/flex/2.7.26/tests/fixedtrailing_nr.c /usr/src/debug/flex/2.7.26/tests/yyterminate_c99.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-CaexF.opt.c /usr/src/debug/flex/2.7.26/tests/start_stack_underflow_c99.c /usr/src/debug/flex/2.7.26/tests/yytext_input_c99.c /usr/src/debug/flex/2.7.26/tests/bison_nr_scanner.h /usr/src/debug/flex/2.7.26/tests/yylessbol0_r.c /usr/src/debug/flex/2.7.26/tests/yyterminate_cxx.cc /usr/src/debug/flex/2.7.26/tests/buf_size_section1.c /usr/src/debug/flex/2.7.26/tests/header_nr_main.c /usr/src/debug/flex/2.7.26/tests/bison_nr_scanner.c /usr/src/debug/flex/2.7.26/tests/yymorearraybol_r.c /usr/src/debug/flex/2.7.26/tests/cxx_yy_input.cc /usr/src
 /debug/flex/2.7.26/tests/fast_nul.c /usr/src/debug/flex/2.7.26/tests/noyyread.c /usr/src/debug/flex/2.7.26/tests/legacy_defines_nr.c /usr/src/debug/flex/2.7.26/tests/yyterminate.c /usr/src/debug/flex/2.7.26/tests/scan_length.h /usr/src/debug/flex/2.7.26/tests/mem_c99.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_c99-Cm.ver.c /usr/src/debug/flex/2.7.26/tests/yyextra_value_r.c /usr/src/debug/flex/2.7.26/tests/include_by_push.direct.c /usr/src/debug/flex/2.7.26/tests/yymorearraybol_nr.c /usr/src/debug/flex/2.7.26/tests/basic_c99.c /usr/src/debug/flex/2.7.26/tests/mem_nr.c /usr/src/debug/flex/2.7.26/tests/yyless_c99.c /usr/src/debug/flex/2.7.26/tests/yymore_c99.c /usr/src/debug/flex/2.7.26/tests/defaultrule_nr.c /usr/src/debug/flex/2.7.26/tests/yymorearray_nr.c /usr/src/debug/flex/2.7.26/tests/noyypanic_reentrant.c /usr/src/debug/flex/2.7.26/tests/extended_r.c /usr/src/debug/flex/2.7.26/tests/yymoreunput_c99.c /usr/src/debug/flex/2.7.26/tests/flex_debug_prefix_nr_main.c /usr/src/debu
 g/flex/2.7.26/tests/start_stack_top_cxx.cc /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-Caef.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-Caem.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-Caef.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-Ce.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-Cf.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-Cm.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-Caem.ser.c /usr/src/debug/flex/2.7.26/tests/start_stack_top_c99.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-Ca.opt.c /usr/src/debug/flex/2.7.26/tests/yyunput_r.c /usr/src/debug/flex/2.7.26/tests/flex_debug_nr_main.c /usr/src/debug/flex/2.7.26/tests/bufsize_const_c99.c /usr/src/debug/flex/2.7.26/tests/yyextra_value_c99.c /usr/src/debug/flex/2.7.26/tests/yymorearrayswitchafter_c99.c /usr/src/debug/flex/2.7.26/tests/yyinput_eof_r.c /usr/src/debug/flex/2.7.26/tests/yyinput_buffer_c99.c /usr/src/debug/flex/2.7.26/tests/noyypanic.c 
 /usr/src/debug/flex/2.7.26/tests/vartrailing_c99.c /usr/src/debug/flex/2.7.26/tests/restart_null_c99.c /usr/src/debug/flex/2.7.26/tests/fatal_error_name.c /usr/src/debug/flex/2.7.26/tests/noyyread_cxx.cc /usr/src/debug/flex/2.7.26/tests/tableopts_ver_r-CaexF.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_r-CaexF.ser.c /usr/src/debug/flex/2.7.26/tests/restart_null_r.c /usr/src/debug/flex/2.7.26/tests/user_yy_functions.c /usr/src/debug/flex/2.7.26/tests/start_stack_top.c /usr/src/debug/flex/2.7.26/tests/alloc_extra_c99.c /usr/src/debug/flex/2.7.26/tests/bol_r.c /usr/src/debug/flex/2.7.26/tests/tables_verify_bad.c /usr/src/debug/flex/2.7.26/tests/prefix_c99.c /usr/src/debug/flex/2.7.26/tests/restart_empty_string.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_r-Cae.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_r-Cam.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_r-Cem.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_r-CxF.ver.c /usr/src/debug/flex/2.7.26/tests/t
 ableopts_ser_r-Cam.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_r-Cem.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_r-CxF.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_r-Cae.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_r-Cae.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_r-Cam.opt.c /usr/src/debug/flex/2.7.26/tests/extended_nr.c /usr/src/debug/flex/2.7.26/tests/realloc_failure_c99.c /usr/src/debug/flex/2.7.26/tests/yymoreunput_r.c /usr/src/debug/flex/2.7.26/tests/fixedtrailing_r.c /usr/src/debug/flex/2.7.26/tests/include_by_buffer.direct.c /usr/src/debug/flex/2.7.26/tests/lineno_nr.c /usr/src/debug/flex/2.7.26/tests/yymorearrayless_c99.c /usr/src/debug/flex/2.7.26/tests/yymorearrayswitch_nr.c /usr/src/debug/flex/2.7.26/tests/lexcompat_nr.c /usr/src/debug/flex/2.7.26/tests/yylessbol_r.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-Caef.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-Caem.opt.c /usr/src/debug/flex/2.7.26/tests/tableop
 ts_opt_nr-Caef.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_nr-Caem.opt.c /usr/src/debug/flex/2.7.26/tests/at_bol_member.c /usr/src/debug/flex/2.7.26/tests/header_nr_scanner.h /usr/src/debug/flex/2.7.26/tests/header_nr_scanner.c /usr/src/debug/flex/2.7.26/tests/ccl_c99.c /usr/src/debug/flex/2.7.26/tests/rescan_nr.direct.c /usr/src/debug/flex/2.7.26/tests/cxx_yyunput_member.cc /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-CaexF.ver.c /usr/src/debug/flex/2.7.26/tests/yyinput_eof.c /usr/src/debug/flex/2.7.26/tests/rescan_r.direct.c /usr/src/debug/flex/2.7.26/tests/yyreject_implicit_c99.c /usr/src/debug/flex/2.7.26/tests/vartrailing_nr.c /usr/src/debug/flex/2.7.26/tests/posix_nr.c /usr/src/debug/flex/2.7.26/tests/prefix_r.c /usr/src/debug/flex/2.7.26/tests/cxx_c_buffer_state_flex_first.cc /usr/src/debug/flex/2.7.26/tests/posix_c99.c /usr/src/debug/flex/2.7.26/tests/string_c99.c /usr/src/debug/flex/2.7.26/tests/unput_input.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_nr-C
 aexF.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_r-Caef.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_r-Caem.opt.c /usr/src/debug/flex/2.7.26/tests/declared_yyinput_r.c /usr/src/debug/flex/2.7.26/tests/defaultrule_r.c /usr/src/debug/flex/2.7.26/tests/yymorearrayrefill_c99.c /usr/src/debug/flex/2.7.26/tests/multiple_scanners_nr_1.c /usr/src/debug/flex/2.7.26/tests/multiple_scanners_nr_2.c /usr/src/debug/flex/2.7.26/tests/yyextra_c99.c /usr/src/debug/flex/2.7.26/tests/yyunput_c99.c /usr/src/debug/flex/2.7.26/tests/eof_continued.c /usr/src/debug/flex/2.7.26/tests/multiple_scanners_nr_1.h /usr/src/debug/flex/2.7.26/tests/multiple_scanners_nr_2.h /usr/src/debug/flex/2.7.26/tests/tableopts_ver_c99-CaexF.ver.c /usr/src/debug/flex/2.7.26/tests/bison_yylloc_scanner.c /usr/src/debug/flex/2.7.26/tests/bison_yylval_scanner.c /usr/src/debug/flex/2.7.26/tests/extended_c99.c /usr/src/debug/flex/2.7.26/tests/bison_yylloc_scanner.h /usr/src/debug/flex/2.7.26/tests/bison_yylval_scanne
 r.h /usr/src/debug/flex/2.7.26/tests/vartrailing_r.c /usr/src/debug/flex/2.7.26/tests/debug_r.c /usr/src/debug/flex/2.7.26/tests/full_8bit.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_r-Caef.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_r-Caem.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_r-Caef.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_r-Caem.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_nr-Cm.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-Ca.ser.c /usr/src/debug/flex/2.7.26/tests/yyreject_implicit_r.c /usr/src/debug/flex/2.7.26/tests/realloc_failure.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_r-CaexF.opt.c /usr/src/debug/flex/2.7.26/tests/yytext_input.c /usr/src/debug/flex/2.7.26/tests/yymorearrayswitch_c99.c /usr/src/debug/flex/2.7.26/tests/reject_c99.c /usr/src/debug/flex/2.7.26/tests/batch_nul.c /usr/src/debug/flex/2.7.26/tests/bison_nr_main.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_r-Cem.opt.c /usr/src/debug/flex/2.7.26/
 tests/tableopts_opt_r-CxF.opt.c /usr/src/debug/flex/2.7.26/tests/large_tables.c /usr/src/debug/flex/2.7.26/tests/flex_debug_nr_scanner.c /usr/src/debug/flex/2.7.26/tests/cxx_c_buffer_state_cpp.cc /usr/src/debug/flex/2.7.26/tests/noyyread_r.c /usr/src/debug/flex/2.7.26/tests/scan_length_c99.c /usr/src/debug/flex/2.7.26/tests/restart_empty_string_c99.c /usr/src/debug/flex/2.7.26/tests/cxx_yywrap.cc /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-CxF.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-Cae.ver.c /usr/src/debug/flex/2.7.26/tests/start_stack_top_reentrant.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-Cae.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-Cam.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-Cem.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-Cam.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-Cem.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-CxF.ver.c /usr/src/debug/flex/2.7.26/tests/cxx_multiple_scanners_m
 ain.cc /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-CaexF.ser.c /usr/src/debug/flex/2.7.26/tests/reject_nr.c /usr/src/debug/flex/2.7.26/tests/multiple_scanners_r_1.h /usr/src/debug/flex/2.7.26/tests/multiple_scanners_r_1.c /usr/src/debug/flex/2.7.26/tests/yyextra_nr.c /usr/src/debug/flex/2.7.26/tests/yyunput_nr.c /usr/src/debug/flex/2.7.26/tests/top.c /usr/src/debug/flex/2.7.26/tests/top.h /usr/src/debug/flex/2.7.26/tests/cxx_buffer_typedef_legacy.cc /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-Ce.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-Cf.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-Cm.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-Ca.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-Ce.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-Cf.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_nr-Cm.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_nr-Ca.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_nr-Ce.opt.c /usr/
 src/debug/flex/2.7.26/tests/tableopts_opt_nr-Cf.opt.c /usr/src/debug/flex/2.7.26/tests/ccl_r.c /usr/src/debug/flex/2.7.26/tests/multiple_scanners_r_main.c /usr/src/debug/flex/2.7.26/tests/user_input_r.c /usr/src/debug/flex/2.7.26/tests/noyypanic_cxx.cc /usr/src/debug/flex/2.7.26/tests/preposix_c99.c /usr/src/debug/flex/2.7.26/tests/restart_null.c /usr/src/debug/flex/2.7.26/tests/array_r.c /usr/src/debug/flex/2.7.26/tests/yyinput_buffer.c /usr/src/debug/flex/2.7.26/tests/bison_yylloc_parser.c /usr/src/debug/flex/2.7.26/tests/bison_yylval_parser.c /usr/src/debug/flex/2.7.26/tests/bison_yylloc_parser.h /usr/src/debug/flex/2.7.26/tests/bison_yylval_parser.h /usr/src/debug/flex/2.7.26/tests/alloc_extra_r.c /usr/src/debug/flex/2.7.26/tests/basic_nr.c /usr/src/debug/flex/2.7.26/tests/reject_r.c /usr/src/debug/flex/2.7.26/tests/quoteincomment_nr.c /usr/src/debug/flex/2.7.26/tests/bison_yylloc_parser.y /usr/src/debug/flex/2.7.26/tests/bison_yylval_parser.y /usr/src/debug/flex/2.7.26/tests/qu
 otes.c /usr/src/debug/flex/2.7.26/tests/flex_debug_prefix_nr_scanner.c /usr/src/debug/flex/2.7.26/tests/yymorearrayswitchafter_r.c /usr/src/debug/flex/2.7.26/tests/cxx_c_buffer_state_c.h /usr/src/debug/flex/2.7.26/tests/buffer_size.c /usr/src/debug/flex/2.7.26/tests/yymorearrayrefill_nr.c /usr/src/debug/flex/2.7.26/tests/cxx_c_buffer_state_main.cc /usr/src/debug/flex/2.7.26/tests/scan_length.direct.c /usr/src/debug/flex/2.7.26/tests/quoteincomment_c99.c /usr/src/debug/flex/2.7.26/tests/string_nr.c /usr/src/debug/flex/2.7.26/tests/tables_bad.h /usr/src/debug/flex/2.7.26/tests/cxx_yyinput_eof.cc /usr/src/debug/flex/2.7.26/tests/cxx_legacy_members.cc /usr/src/debug/flex/2.7.26/tests/yymorearrayswitchafter_nr.c /usr/src/debug/flex/2.7.26/tests/yy_break.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-Caef.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-Caem.ser.c /usr/src/debug/flex/2.7.26/tests/input_yyless_c99.c /usr/src/debug/flex/2.7.26/tests/preposix_nr.c /usr/src/debu
 g/flex/2.7.26/tests/basic_r.c /usr/src/debug/flex/2.7.26/tests/bol_c99.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-Cae.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-Cam.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-Cem.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_c99-CxF.opt.c /usr/src/debug/flex/2.7.26/tests/array_nr.c /usr/src/debug/flex/2.7.26/tests/yyless_r.c /usr/src/debug/flex/2.7.26/tests/yymore_r.c /usr/src/debug/flex/2.7.26/tests/yyinput_eof_c99.c /usr/src/debug/flex/2.7.26/tests/buffer_size_cxx.cc /usr/src/debug/flex/2.7.26/tests/legacy_hooks.c /usr/src/debug/flex/2.7.26/tests/include_by_reentrant.direct.c /usr/src/debug/flex/2.7.26/tests/tables_fload_bad.c /usr/src/debug/flex/2.7.26/tests/lineno_c99.c /usr/src/debug/flex/2.7.26/tests/header_r_main.c /usr/src/debug/flex/2.7.26/tests/yymorearrayless_nr.c /usr/src/debug/flex/2.7.26/tests/yylessbol0_c99.c /usr/src/debug/flex/2.7.26/tests/input_yyless.c /usr/src/debug/flex/2.7.26/tests/to
 p_main.c /usr/src/debug/flex/2.7.26/tests/bison_yylloc_main.c /usr/src/debug/flex/2.7.26/tests/bison_yylval_main.c /usr/src/debug/flex/2.7.26/tests/prefix_nr.c /usr/src/debug/flex/2.7.26/tests/yyreject_implicit_nr.c /usr/src/debug/flex/2.7.26/tests/yywrap_r.i3.c /usr/src/debug/flex/2.7.26/tests/header_r_scanner.h /usr/src/debug/flex/2.7.26/tests/header_r_scanner.c /usr/src/debug/flex/2.7.26/tests/long_call_c99.c /usr/src/debug/flex/2.7.26/tests/fixedtrailing_c99.c /usr/src/debug/flex/2.7.26/tests/yylessbol_c99.c /usr/src/debug/flex/2.7.26/tests/restart_string_reject.c /usr/src/debug/flex/2.7.26/tests/buffer_typedef_legacy.c /usr/src/debug/flex/2.7.26/tests/cxx_restart.cc /usr/src/debug/flex/2.7.26/tests/lineno_generated.l /usr/src/debug/flex/2.7.26/tests/cxx_multiple_scanners_1.cc /usr/src/debug/flex/2.7.26/tests/cxx_multiple_scanners_2.cc /usr/src/debug/flex/2.7.26/tests/declared_yyinput.c /usr/src/debug/flex/2.7.26/tests/declared_yyunput.c /usr/src/debug/flex/2.7.26/tests/lineno_g
 enerated.c /usr/src/debug/flex/2.7.26/tests/yymorearrayless_r.c /usr/src/debug/flex/2.7.26/tests/buffer_size_c99.c /usr/src/debug/flex/2.7.26/tests/cxx_yydecl_yyclass.cc /usr/src/debug/flex/2.7.26/tests/flexname_c99.c /usr/src/debug/flex/2.7.26/tests/lineno_r.c /usr/src/debug/flex/2.7.26/tests/debug_nr.c /usr/src/debug/flex/2.7.26/tests/tableopts_c99.c /usr/src/debug/flex/2.7.26/tests/mem_r.c /usr/src/debug/flex/2.7.26/tests/debug_c99.c /usr/src/debug/flex/2.7.26/tests/ccl_nr.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_c99-CxF.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-Cae.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-Cam.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-Cem.ser.c /usr/src/debug/flex/2.7.26/tests/no_backing_up.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_c99-CxF.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_c99-Cae.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_c99-Cam.ver.c /usr/src/debug/flex/2.7.26/tests/table
 opts_ver_c99-Cem.ver.c /usr/src/debug/flex/2.7.26/tests/flexname_nr.c /usr/src/debug/flex/2.7.26/tests/tableopts_nr.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_r-Ca.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_r-Ce.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_r-Cf.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_r-Cm.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_r-Ca.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_r-Ce.ser.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_r-Cf.ser.c /usr/src/debug/flex/2.7.26/tests/cxx_reject.cc /usr/src/debug/flex/2.7.26/tests/tableopts_ver_c99-Caef.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_c99-Caem.ver.c /usr/src/debug/flex/2.7.26/tests/yymorearray_r.c /usr/src/debug/flex/2.7.26/tests/flexname_r.c /usr/src/debug/flex/2.7.26/tests/tableopts_r.c /usr/src/debug/flex/2.7.26/tests/batch_nul_c99.c /usr/src/debug/flex/2.7.26/tests/yyless_nr.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_r-Cm.ser.c /usr/src
 /debug/flex/2.7.26/tests/tableopts_ver_r-Ca.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_r-Ce.ver.c /usr/src/debug/flex/2.7.26/tests/cxx_buffer_stack.cc /usr/src/debug/flex/2.7.26/tests/quoteincomment_r.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_r-Cf.ver.c /usr/src/debug/flex/2.7.26/tests/tableopts_ver_r-Cm.ver.c /usr/src/debug/flex/2.7.26/tests/yymore_nr.c /usr/src/debug/flex/2.7.26/tests/buffer_size_r.c /usr/src/debug/flex/2.7.26/tests/state_buf_push.direct.c /usr/src/debug/flex/2.7.26/tests/yymoreunput_nr.c /usr/src/debug/flex/2.7.26/tests/preposix_r.c /usr/src/debug/flex/2.7.26/tests/cxx_c_buffer_state_c.cc /usr/src/debug/flex/2.7.26/tests/yylessbol_nr.c /usr/src/debug/flex/2.7.26/tests/restart_string_reject_c99.c /usr/src/debug/flex/2.7.26/tests/yymorearraybol_c99.c /usr/src/debug/flex/2.7.26/tests/cxx_nodefault.cc /usr/src/debug/flex/2.7.26/tests/no_input_unput_r.c /usr/src/debug/flex/2.7.26/tests/fast_nul_tables.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_n
 r-Cae.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_nr-Cam.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_nr-Cem.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_opt_nr-CxF.opt.c /usr/src/debug/flex/2.7.26/tests/tableopts_ser_nr-CaexF.ser.c /usr/src/debug/flex/2.7.26/tests/yymorearrayrefill_r.c /usr/src/debug/flex/2.7.26/tests/posix_r.c /usr/src/debug/flex/2.7.26/tests/pthread.c /usr/src/debug/flex/2.7.26/tests/at_bol_fast.c /usr/src/debug/flex/2.7.26/tests/cxx_basic.cc"
packages/x86-64-v3-poky-linux/flex/flex-src: PKGSIZE changed from 20715442 to 23328443 (+13%)
packages/x86-64-v3-poky-linux/flex/flex-src: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex-staticdev: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex-staticdev: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex/flex: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex/flex: PKGSIZE changed from 777964 to 796540 (+2%)
packages/x86-64-v3-poky-linux/flex/flex: PV changed from "2.7.18" to "2.7.26"
packages/x86-64-v3-poky-linux/flex: PKGV changed from 2.7.18 [default] to 2.7.26 [default]
packages/x86-64-v3-poky-linux/flex: SRC_URI changed from "https://github.com/westes/flex/releases/download/v2.7.18/flex-2.7.18.tar.gz file://run-ptest file://0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch" to "https://github.com/westes/flex/releases/download/v2.7.26/flex-2.7.26.tar.gz file://run-ptest file://0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch"
packages/x86-64-v3-poky-linux/flex: PV changed from "2.7.18" to "2.7.26"

--===============8528080733736412045==--

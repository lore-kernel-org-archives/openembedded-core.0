Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.44512.1797831101414748814
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 21:31:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=W/4sNgyI;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=QJffrmh0;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a2971588b9-73fc8a21-76ea-469d-b0a3-6dacd5a36ddd-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797831100;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=H+4iWpyLT35X3ZqVAvIzu3MZD6R9m+OTd0U5ujmRDac=;
	b=W/4sNgyIS05sLAqC2xp6DEKCTx8kgfqq2ZOvOG5RdUAyitx9+sAfww1CMbBIophS
	disjpMYXVMyQaMCp4EM7UyIeL1HJGt7DPI0g5noj6gWXiNT9h07xaGeFaZOoOz3cqkD
	O9AM+qHJ+T/8PUL+IZqjSDX6Jz+E8q0gzGa3Phs0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797831100;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=H+4iWpyLT35X3ZqVAvIzu3MZD6R9m+OTd0U5ujmRDac=;
	b=QJffrmh0ncV3nXVxcBBFP0sRqAyBbSTgKjkhcN8n1zB4/uWvtgobmpNNSzvFwaT7
	op9SRPMqYR+21flluvy7R/YmAzRjA4/YxW9k0xRw3OYhfraVTu5Hexx47D2JnYCjOXu
	KSnR3Z9UuiJs5ZC0cml5zLokOE46+u6HVMuvQd3Q=
Content-Type: multipart/mixed; boundary="===============8427997862469640904=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] meson: upgrading to 1.13.0 SUCCEEDED
Message-ID: <010101a2971588b9-73fc8a21-76ea-469d-b0a3-6dacd5a36ddd-000000@us-west-2.amazonses.com>
Date: Mon, 21 Dec 2026 05:31:40 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.21-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 05:31:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253426

--===============8427997862469640904==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *meson* to *1.13.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-meson-upgrade-1.12.1-1.13.0.patch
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
From d0b208d4978f2946e0600635851b74effdc6f489 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Mon, 21 Dec 2026 05:24:26 +0000
Subject: [PATCH] meson: upgrade 1.12.1 -> 1.13.0

---
 .../0001-Make-CPU-family-warnings-fatal.patch |  8 ++---
 ...pport-building-allarch-recipes-again.patch |  4 +--
 ...se_env-when-merging-EnvironmentVaria.patch | 36 -------------------
 .../{meson_1.12.1.bb => meson_1.13.0.bb}      |  3 +-
 4 files changed, 7 insertions(+), 44 deletions(-)
 delete mode 100644 meta/recipes-devtools/meson/meson/0003-utils-keep-can_use_env-when-merging-EnvironmentVaria.patch
 rename meta/recipes-devtools/meson/{meson_1.12.1.bb => meson_1.13.0.bb} (96%)

diff --git a/meta/recipes-devtools/meson/meson/0001-Make-CPU-family-warnings-fatal.patch b/meta/recipes-devtools/meson/meson/0001-Make-CPU-family-warnings-fatal.patch
index dfee24e003..a4118c1293 100644
--- a/meta/recipes-devtools/meson/meson/0001-Make-CPU-family-warnings-fatal.patch
+++ b/meta/recipes-devtools/meson/meson/0001-Make-CPU-family-warnings-fatal.patch
@@ -1,4 +1,4 @@
-From 2aa6ab3379281038eae915b0e6e1855ed0707b31 Mon Sep 17 00:00:00 2001
+From 4215b0b805b648253626f64a055ce80ccca4ac7c Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Tue, 3 Jul 2018 13:59:09 +0100
 Subject: [PATCH] Make CPU family warnings fatal
@@ -10,10 +10,10 @@ Signed-off-by: Ross Burton <ross.burton@intel.com>
  1 file changed, 3 insertions(+), 5 deletions(-)
 
 diff --git a/mesonbuild/envconfig.py b/mesonbuild/envconfig.py
-index 65d0823..07433f0 100644
+index c81d0ed..da46468 100644
 --- a/mesonbuild/envconfig.py
 +++ b/mesonbuild/envconfig.py
-@@ -293,8 +293,8 @@ class MachineInfo(HoldableObject):
+@@ -321,8 +321,8 @@ class MachineInfo(HoldableObject):
                  'but is missing {}.'.format(minimum_literal - set(literal)))
  
          cpu_family = literal['cpu_family']
@@ -24,7 +24,7 @@ index 65d0823..07433f0 100644
  
          endian = literal['endian']
          if endian not in ('little', 'big'):
-@@ -656,9 +656,7 @@ def detect_cpu_family(compilers: CompilerDict) -> str:
+@@ -708,9 +708,7 @@ def detect_cpu_family(compilers: CompilerDict) -> str:
              trial = 'mips'
  
      if trial not in known_cpu_families:
diff --git a/meta/recipes-devtools/meson/meson/0002-Support-building-allarch-recipes-again.patch b/meta/recipes-devtools/meson/meson/0002-Support-building-allarch-recipes-again.patch
index 6bb0c91fd5..cd19de9fbc 100644
--- a/meta/recipes-devtools/meson/meson/0002-Support-building-allarch-recipes-again.patch
+++ b/meta/recipes-devtools/meson/meson/0002-Support-building-allarch-recipes-again.patch
@@ -1,4 +1,4 @@
-From 88cef14eb829f7ad5c869695d3ea079ffeccc839 Mon Sep 17 00:00:00 2001
+From 7565644e182d098088e20ced63791a8c04fd4de5 Mon Sep 17 00:00:00 2001
 From: Peter Kjellerstedt <pkj@axis.com>
 Date: Thu, 26 Jul 2018 16:32:49 +0200
 Subject: [PATCH] Support building allarch recipes again
@@ -12,7 +12,7 @@ Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
  1 file changed, 1 insertion(+)
 
 diff --git a/mesonbuild/envconfig.py b/mesonbuild/envconfig.py
-index 07433f0..d818427 100644
+index da46468..dcf23d4 100644
 --- a/mesonbuild/envconfig.py
 +++ b/mesonbuild/envconfig.py
 @@ -37,6 +37,7 @@ if T.TYPE_CHECKING:
diff --git a/meta/recipes-devtools/meson/meson/0003-utils-keep-can_use_env-when-merging-EnvironmentVaria.patch b/meta/recipes-devtools/meson/meson/0003-utils-keep-can_use_env-when-merging-EnvironmentVaria.patch
deleted file mode 100644
index 62df13652e..0000000000
--- a/meta/recipes-devtools/meson/meson/0003-utils-keep-can_use_env-when-merging-EnvironmentVaria.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From c6199341bcd47239d56df5df05971ba237d39d90 Mon Sep 17 00:00:00 2001
-From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
-Date: Wed, 25 Nov 2026 18:43:12 +0000
-Subject: [PATCH] utils: keep can_use_env when merging EnvironmentVariables
-
-merge() didn't carry over can_use_env, so an env using append() or
-prepend() lost the existing value when merged, e.g. in
-gnome.generate_gir().
-
-Fixes #16382
-
-Backport Notes: The unit test added to unittests/internaltests.py upstream
-is dropped, as it does not apply to 1.12.1 and the unit tests are not run
-as part of the meson recipe.
-
-Upstream-Status: Submitted [https://github.com/mesonbuild/meson/pull/16383]
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- mesonbuild/utils/core.py | 4 ++++
- 1 file changed, 4 insertions(+)
-
-diff --git a/mesonbuild/utils/core.py b/mesonbuild/utils/core.py
-index 3b212e2d1..90a85c779 100644
---- a/mesonbuild/utils/core.py
-+++ b/mesonbuild/utils/core.py
-@@ -95,6 +95,10 @@ class EnvironmentVariables(HoldableObject):
-         return self.varnames
- 
-     def merge(self, other: EnvironmentVariables) -> None:
-+        # append() and prepend() depend on the value inherited at runtime, so
-+        # the merged object can't use the env shortcut either.
-+        if not other.can_use_env:
-+            self.can_use_env = False
-         for method, name, values, separator in other.envvars:
-             self.varnames.add(name)
-             self.envvars.append((method, name, values, separator))
diff --git a/meta/recipes-devtools/meson/meson_1.12.1.bb b/meta/recipes-devtools/meson/meson_1.13.0.bb
similarity index 96%
rename from meta/recipes-devtools/meson/meson_1.12.1.bb
rename to meta/recipes-devtools/meson/meson_1.13.0.bb
index 74a32252ea..af005f2df4 100644
--- a/meta/recipes-devtools/meson/meson_1.12.1.bb
+++ b/meta/recipes-devtools/meson/meson_1.13.0.bb
@@ -13,9 +13,8 @@ SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/meson-${PV}.tar.gz \
            file://meson-wrapper \
            file://0001-Make-CPU-family-warnings-fatal.patch \
            file://0002-Support-building-allarch-recipes-again.patch \
-           file://0003-utils-keep-can_use_env-when-merging-EnvironmentVaria.patch \
            "
-SRC_URI[sha256sum] = "ab0a6ca09f8ef70c564c8241fb5a23957886a0b53fb58412b5e07eaf07dba743"
+SRC_URI[sha256sum] = "9c689a80a73bd51d98868f463f3554a64e4def838a609c2bfd223f048b0c2d02"
 UPSTREAM_CHECK_REGEX = "(?P<pver>\d+(\.\d+)+)$"
 
 inherit python_setuptools_build_meta github-releases
-- 
2.47.1


--===============8427997862469640904==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libpam/libpam-dbg: PKGSIZE changed from 2235448 to 2235144 (-0%)
packages/x86-64-v3-poky-linux/meson: PV changed from "1.12.1" to "1.13.0"
packages/x86-64-v3-poky-linux/meson: SRC_URI changed from "https://github.com/mesonbuild/meson/releases//download/1.12.1/meson-1.12.1.tar.gz file://meson-setup.py file://meson-wrapper file://0001-Make-CPU-family-warnings-fatal.patch file://0002-Support-building-allarch-recipes-again.patch file://0003-utils-keep-can_use_env-when-merging-EnvironmentVaria.patch" to "https://github.com/mesonbuild/meson/releases//download/1.13.0/meson-1.13.0.tar.gz file://meson-setup.py file://meson-wrapper file://0001-Make-CPU-family-warnings-fatal.patch file://0002-Support-building-allarch-recipes-again.patch"
packages/x86-64-v3-poky-linux/meson: PKGV changed from 1.12.1 [default] to 1.13.0 [default]
packages/x86-64-v3-poky-linux/meson/meson-dbg: PV changed from "1.12.1" to "1.13.0"
packages/x86-64-v3-poky-linux/meson/meson-dbg: PKGV changed from 1.12.1 [default] to 1.13.0 [default]
packages/x86-64-v3-poky-linux/meson/meson-dev: PV changed from "1.12.1" to "1.13.0"
packages/x86-64-v3-poky-linux/meson/meson-dev: PKGV changed from 1.12.1 [default] to 1.13.0 [default]
packages/x86-64-v3-poky-linux/meson/meson-doc: PKGSIZE changed from 13261 to 13260 (-0%)
packages/x86-64-v3-poky-linux/meson/meson-doc: PV changed from "1.12.1" to "1.13.0"
packages/x86-64-v3-poky-linux/meson/meson-doc: PKGV changed from 1.12.1 [default] to 1.13.0 [default]
packages/x86-64-v3-poky-linux/meson/meson-locale: PV changed from "1.12.1" to "1.13.0"
packages/x86-64-v3-poky-linux/meson/meson-locale: PKGV changed from 1.12.1 [default] to 1.13.0 [default]
packages/x86-64-v3-poky-linux/meson/meson-src: PV changed from "1.12.1" to "1.13.0"
packages/x86-64-v3-poky-linux/meson/meson-src: PKGV changed from 1.12.1 [default] to 1.13.0 [default]
packages/x86-64-v3-poky-linux/meson/meson-staticdev: PV changed from "1.12.1" to "1.13.0"
packages/x86-64-v3-poky-linux/meson/meson-staticdev: PKGV changed from 1.12.1 [default] to 1.13.0 [default]
packages/x86-64-v3-poky-linux/meson/meson: PKGSIZE changed from 10852773 to 11149524 (+3%)
packages/x86-64-v3-poky-linux/meson/meson: PV changed from "1.12.1" to "1.13.0"
packages/x86-64-v3-poky-linux/meson/meson: FILELIST: directory renamed /usr/lib/python3.15/site-packages/meson-1.12.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/meson-1.13.0.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/meson-1.12.1.dist-info -> /usr/lib/python3.15/site-packages/meson-1.13.0.dist-info, added "/usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/__pycache__/qcc.cpython-315.pyc /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/sdcc.py /usr/lib/python3.15/site-packages/mesonbuild/backend/rspfile.py /usr/lib/python3.15/site-packages/mesonbuild/meson_pickle.py /usr/lib/python3.15/site-packages/mesonbuild/__pycache__/meson_pickle.cpython-315.pyc /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/qcc.py /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/__pycache__/sdcc.cpython-315.pyc /usr/lib/python3.15/site-packages/mesonbuild/backend/__pycache__/rspfile.cpython-315.pyc"
packages/x86-64-v3-poky-linux/meson/meson: PKGV changed from 1.12.1 [default] to 1.13.0 [default]
Changes to packages/x86-64-v3-poky-linux/meson (sysroot):
  /usr/lib/python3.15/site-packages/meson-1.12.1.dist-info moved to /usr/lib/python3.15/site-packages/meson-1.13.0.dist-info
  /usr/lib/python3.15/site-packages/mesonbuild/backend/__pycache__/rspfile.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/mesonbuild/backend/rspfile.py was added
  /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/__pycache__/qcc.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/__pycache__/sdcc.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/qcc.py was added
  /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/sdcc.py was added
  /usr/lib/python3.15/site-packages/mesonbuild/meson_pickle.py was added
  /usr/lib/python3.15/site-packages/mesonbuild/__pycache__/meson_pickle.cpython-315.pyc was added
Changes to packages/x86_64-linux/elfutils-native (sysroot):
  /usr/bin/eu-stackprof was added

--===============8427997862469640904==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/meson/meson: FILELIST: directory renamed /usr/lib/python3.15/site-packages/meson-1.12.1.dist-info/licenses -> /usr/lib/python3.15/site-packages/meson-1.13.0.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/meson-1.12.1.dist-info -> /usr/lib/python3.15/site-packages/meson-1.13.0.dist-info, added "/usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/__pycache__/qcc.cpython-315.pyc /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/sdcc.py /usr/lib/python3.15/site-packages/mesonbuild/backend/rspfile.py /usr/lib/python3.15/site-packages/mesonbuild/__pycache__/meson_pickle.cpython-315.pyc /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/__pycache__/sdcc.cpython-315.pyc /usr/lib/python3.15/site-packages/mesonbuild/backend/__pycache__/rspfile.cpython-315.pyc /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/qcc.py /usr/lib/python3.15/site-packages/mesonbuild/meson_pickle.py"
Changes to packages/x86-64-v3-poky-linux/meson (sysroot):
  /usr/lib/python3.15/site-packages/meson-1.12.1.dist-info moved to /usr/lib/python3.15/site-packages/meson-1.13.0.dist-info
  /usr/lib/python3.15/site-packages/mesonbuild/backend/__pycache__/rspfile.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/mesonbuild/backend/rspfile.py was added
  /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/__pycache__/qcc.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/__pycache__/sdcc.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/qcc.py was added
  /usr/lib/python3.15/site-packages/mesonbuild/compilers/mixins/sdcc.py was added
  /usr/lib/python3.15/site-packages/mesonbuild/meson_pickle.py was added
  /usr/lib/python3.15/site-packages/mesonbuild/__pycache__/meson_pickle.cpython-315.pyc was added
Changes to packages/x86_64-linux/elfutils-native (sysroot):
  /usr/bin/eu-stackprof was added

--===============8427997862469640904==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-meson-upgrade-1.12.1-1.13.0.patch"

RnJvbSBkMGIyMDhkNDk3OGYyOTQ2ZTA2MDA2MzU4NTFiNzRlZmZkYzZmNDg5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IE1vbiwgMjEgRGVjIDIwMjYgMDU6MjQ6MjYgKzAwMDAKU3ViamVjdDogW1BBVENIXSBt
ZXNvbjogdXBncmFkZSAxLjEyLjEgLT4gMS4xMy4wCgotLS0KIC4uLi8wMDAxLU1ha2UtQ1BVLWZh
bWlseS13YXJuaW5ncy1mYXRhbC5wYXRjaCB8ICA4ICsrLS0tCiAuLi5wcG9ydC1idWlsZGluZy1h
bGxhcmNoLXJlY2lwZXMtYWdhaW4ucGF0Y2ggfCAgNCArLS0KIC4uLnNlX2Vudi13aGVuLW1lcmdp
bmctRW52aXJvbm1lbnRWYXJpYS5wYXRjaCB8IDM2IC0tLS0tLS0tLS0tLS0tLS0tLS0KIC4uLi97
bWVzb25fMS4xMi4xLmJiID0+IG1lc29uXzEuMTMuMC5iYn0gICAgICB8ICAzICstCiA0IGZpbGVz
IGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgNDQgZGVsZXRpb25zKC0pCiBkZWxldGUgbW9kZSAx
MDA2NDQgbWV0YS9yZWNpcGVzLWRldnRvb2xzL21lc29uL21lc29uLzAwMDMtdXRpbHMta2VlcC1j
YW5fdXNlX2Vudi13aGVuLW1lcmdpbmctRW52aXJvbm1lbnRWYXJpYS5wYXRjaAogcmVuYW1lIG1l
dGEvcmVjaXBlcy1kZXZ0b29scy9tZXNvbi97bWVzb25fMS4xMi4xLmJiID0+IG1lc29uXzEuMTMu
MC5iYn0gKDk2JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvbWVzb24vbWVz
b24vMDAwMS1NYWtlLUNQVS1mYW1pbHktd2FybmluZ3MtZmF0YWwucGF0Y2ggYi9tZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvbWVzb24vbWVzb24vMDAwMS1NYWtlLUNQVS1mYW1pbHktd2FybmluZ3MtZmF0
YWwucGF0Y2gKaW5kZXggZGZlZTI0ZTAwMy4uYTQxMThjMTI5MyAxMDA2NDQKLS0tIGEvbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL21lc29uL21lc29uLzAwMDEtTWFrZS1DUFUtZmFtaWx5LXdhcm5pbmdz
LWZhdGFsLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9tZXNvbi9tZXNvbi8wMDAx
LU1ha2UtQ1BVLWZhbWlseS13YXJuaW5ncy1mYXRhbC5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZy
b20gMmFhNmFiMzM3OTI4MTAzOGVhZTkxNWIwZTZlMTg1NWVkMDcwN2IzMSBNb24gU2VwIDE3IDAw
OjAwOjAwIDIwMDEKK0Zyb20gNDIxNWIwYjgwNWI2NDgyNTM2MjZmNjRhMDU1Y2U4MGNjY2E0YWM3
YyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFJvc3MgQnVydG9uIDxyb3NzLmJ1cnRv
bkBpbnRlbC5jb20+CiBEYXRlOiBUdWUsIDMgSnVsIDIwMTggMTM6NTk6MDkgKzAxMDAKIFN1Ympl
Y3Q6IFtQQVRDSF0gTWFrZSBDUFUgZmFtaWx5IHdhcm5pbmdzIGZhdGFsCkBAIC0xMCwxMCArMTAs
MTAgQEAgU2lnbmVkLW9mZi1ieTogUm9zcyBCdXJ0b24gPHJvc3MuYnVydG9uQGludGVsLmNvbT4K
ICAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQogCiBkaWZm
IC0tZ2l0IGEvbWVzb25idWlsZC9lbnZjb25maWcucHkgYi9tZXNvbmJ1aWxkL2VudmNvbmZpZy5w
eQotaW5kZXggNjVkMDgyMy4uMDc0MzNmMCAxMDA2NDQKK2luZGV4IGM4MWQwZWQuLmRhNDY0Njgg
MTAwNjQ0CiAtLS0gYS9tZXNvbmJ1aWxkL2VudmNvbmZpZy5weQogKysrIGIvbWVzb25idWlsZC9l
bnZjb25maWcucHkKLUBAIC0yOTMsOCArMjkzLDggQEAgY2xhc3MgTWFjaGluZUluZm8oSG9sZGFi
bGVPYmplY3QpOgorQEAgLTMyMSw4ICszMjEsOCBAQCBjbGFzcyBNYWNoaW5lSW5mbyhIb2xkYWJs
ZU9iamVjdCk6CiAgICAgICAgICAgICAgICAgICdidXQgaXMgbWlzc2luZyB7fS4nLmZvcm1hdCht
aW5pbXVtX2xpdGVyYWwgLSBzZXQobGl0ZXJhbCkpKQogIAogICAgICAgICAgY3B1X2ZhbWlseSA9
IGxpdGVyYWxbJ2NwdV9mYW1pbHknXQpAQCAtMjQsNyArMjQsNyBAQCBpbmRleCA2NWQwODIzLi4w
NzQzM2YwIDEwMDY0NAogIAogICAgICAgICAgZW5kaWFuID0gbGl0ZXJhbFsnZW5kaWFuJ10KICAg
ICAgICAgIGlmIGVuZGlhbiBub3QgaW4gKCdsaXR0bGUnLCAnYmlnJyk6Ci1AQCAtNjU2LDkgKzY1
Niw3IEBAIGRlZiBkZXRlY3RfY3B1X2ZhbWlseShjb21waWxlcnM6IENvbXBpbGVyRGljdCkgLT4g
c3RyOgorQEAgLTcwOCw5ICs3MDgsNyBAQCBkZWYgZGV0ZWN0X2NwdV9mYW1pbHkoY29tcGlsZXJz
OiBDb21waWxlckRpY3QpIC0+IHN0cjoKICAgICAgICAgICAgICB0cmlhbCA9ICdtaXBzJwogIAog
ICAgICBpZiB0cmlhbCBub3QgaW4ga25vd25fY3B1X2ZhbWlsaWVzOgpkaWZmIC0tZ2l0IGEvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL21lc29uL21lc29uLzAwMDItU3VwcG9ydC1idWlsZGluZy1hbGxh
cmNoLXJlY2lwZXMtYWdhaW4ucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvbWVzb24vbWVz
b24vMDAwMi1TdXBwb3J0LWJ1aWxkaW5nLWFsbGFyY2gtcmVjaXBlcy1hZ2Fpbi5wYXRjaAppbmRl
eCA2YmIwYzkxZmQ1Li5jZDE5ZGU5ZmJjIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9v
bHMvbWVzb24vbWVzb24vMDAwMi1TdXBwb3J0LWJ1aWxkaW5nLWFsbGFyY2gtcmVjaXBlcy1hZ2Fp
bi5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvbWVzb24vbWVzb24vMDAwMi1TdXBw
b3J0LWJ1aWxkaW5nLWFsbGFyY2gtcmVjaXBlcy1hZ2Fpbi5wYXRjaApAQCAtMSw0ICsxLDQgQEAK
LUZyb20gODhjZWYxNGViODI5ZjdhZDVjODY5Njk1ZDNlYTA3OWZmZWNjYzgzOSBNb24gU2VwIDE3
IDAwOjAwOjAwIDIwMDEKK0Zyb20gNzU2NTY0NGUxODJkMDk4MDg4ZTIwY2VkNjM3OTFhOGMwNGZk
NGRlNSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFBldGVyIEtqZWxsZXJzdGVkdCA8
cGtqQGF4aXMuY29tPgogRGF0ZTogVGh1LCAyNiBKdWwgMjAxOCAxNjozMjo0OSArMDIwMAogU3Vi
amVjdDogW1BBVENIXSBTdXBwb3J0IGJ1aWxkaW5nIGFsbGFyY2ggcmVjaXBlcyBhZ2FpbgpAQCAt
MTIsNyArMTIsNyBAQCBTaWduZWQtb2ZmLWJ5OiBQZXRlciBLamVsbGVyc3RlZHQgPHBldGVyLmtq
ZWxsZXJzdGVkdEBheGlzLmNvbT4KICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKIAog
ZGlmZiAtLWdpdCBhL21lc29uYnVpbGQvZW52Y29uZmlnLnB5IGIvbWVzb25idWlsZC9lbnZjb25m
aWcucHkKLWluZGV4IDA3NDMzZjAuLmQ4MTg0MjcgMTAwNjQ0CitpbmRleCBkYTQ2NDY4Li5kY2Yy
M2Q0IDEwMDY0NAogLS0tIGEvbWVzb25idWlsZC9lbnZjb25maWcucHkKICsrKyBiL21lc29uYnVp
bGQvZW52Y29uZmlnLnB5CiBAQCAtMzcsNiArMzcsNyBAQCBpZiBULlRZUEVfQ0hFQ0tJTkc6CmRp
ZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvbWVzb24vbWVzb24vMDAwMy11dGlscy1r
ZWVwLWNhbl91c2VfZW52LXdoZW4tbWVyZ2luZy1FbnZpcm9ubWVudFZhcmlhLnBhdGNoIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL21lc29uL21lc29uLzAwMDMtdXRpbHMta2VlcC1jYW5fdXNlX2Vu
di13aGVuLW1lcmdpbmctRW52aXJvbm1lbnRWYXJpYS5wYXRjaApkZWxldGVkIGZpbGUgbW9kZSAx
MDA2NDQKaW5kZXggNjJkZjEzNjUyZS4uMDAwMDAwMDAwMAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvbWVzb24vbWVzb24vMDAwMy11dGlscy1rZWVwLWNhbl91c2VfZW52LXdoZW4tbWVyZ2lu
Zy1FbnZpcm9ubWVudFZhcmlhLnBhdGNoCisrKyAvZGV2L251bGwKQEAgLTEsMzYgKzAsMCBAQAot
RnJvbSBjNjE5OTM0MWJjZDQ3MjM5ZDU2ZGY1ZGYwNTk3MWJhMjM3ZDM5ZDkwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQotRnJvbTogSmFpcGF1bCBDaGVlcm5hbSA8amFpcGF1bC5jaGVlcm5hbUBl
c3QudGVjaD4KLURhdGU6IFdlZCwgMjUgTm92IDIwMjYgMTg6NDM6MTIgKzAwMDAKLVN1YmplY3Q6
IFtQQVRDSF0gdXRpbHM6IGtlZXAgY2FuX3VzZV9lbnYgd2hlbiBtZXJnaW5nIEVudmlyb25tZW50
VmFyaWFibGVzCi0KLW1lcmdlKCkgZGlkbid0IGNhcnJ5IG92ZXIgY2FuX3VzZV9lbnYsIHNvIGFu
IGVudiB1c2luZyBhcHBlbmQoKSBvcgotcHJlcGVuZCgpIGxvc3QgdGhlIGV4aXN0aW5nIHZhbHVl
IHdoZW4gbWVyZ2VkLCBlLmcuIGluCi1nbm9tZS5nZW5lcmF0ZV9naXIoKS4KLQotRml4ZXMgIzE2
MzgyCi0KLUJhY2twb3J0IE5vdGVzOiBUaGUgdW5pdCB0ZXN0IGFkZGVkIHRvIHVuaXR0ZXN0cy9p
bnRlcm5hbHRlc3RzLnB5IHVwc3RyZWFtCi1pcyBkcm9wcGVkLCBhcyBpdCBkb2VzIG5vdCBhcHBs
eSB0byAxLjEyLjEgYW5kIHRoZSB1bml0IHRlc3RzIGFyZSBub3QgcnVuCi1hcyBwYXJ0IG9mIHRo
ZSBtZXNvbiByZWNpcGUuCi0KLVVwc3RyZWFtLVN0YXR1czogU3VibWl0dGVkIFtodHRwczovL2dp
dGh1Yi5jb20vbWVzb25idWlsZC9tZXNvbi9wdWxsLzE2MzgzXQotU2lnbmVkLW9mZi1ieTogSmFp
cGF1bCBDaGVlcm5hbSA8amFpcGF1bC5jaGVlcm5hbUBlc3QudGVjaD4KLS0tLQotIG1lc29uYnVp
bGQvdXRpbHMvY29yZS5weSB8IDQgKysrKwotIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMo
KykKLQotZGlmZiAtLWdpdCBhL21lc29uYnVpbGQvdXRpbHMvY29yZS5weSBiL21lc29uYnVpbGQv
dXRpbHMvY29yZS5weQotaW5kZXggM2IyMTJlMmQxLi45MGE4NWM3NzkgMTAwNjQ0Ci0tLS0gYS9t
ZXNvbmJ1aWxkL3V0aWxzL2NvcmUucHkKLSsrKyBiL21lc29uYnVpbGQvdXRpbHMvY29yZS5weQot
QEAgLTk1LDYgKzk1LDEwIEBAIGNsYXNzIEVudmlyb25tZW50VmFyaWFibGVzKEhvbGRhYmxlT2Jq
ZWN0KToKLSAgICAgICAgIHJldHVybiBzZWxmLnZhcm5hbWVzCi0gCi0gICAgIGRlZiBtZXJnZShz
ZWxmLCBvdGhlcjogRW52aXJvbm1lbnRWYXJpYWJsZXMpIC0+IE5vbmU6Ci0rICAgICAgICAjIGFw
cGVuZCgpIGFuZCBwcmVwZW5kKCkgZGVwZW5kIG9uIHRoZSB2YWx1ZSBpbmhlcml0ZWQgYXQgcnVu
dGltZSwgc28KLSsgICAgICAgICMgdGhlIG1lcmdlZCBvYmplY3QgY2FuJ3QgdXNlIHRoZSBlbnYg
c2hvcnRjdXQgZWl0aGVyLgotKyAgICAgICAgaWYgbm90IG90aGVyLmNhbl91c2VfZW52OgotKyAg
ICAgICAgICAgIHNlbGYuY2FuX3VzZV9lbnYgPSBGYWxzZQotICAgICAgICAgZm9yIG1ldGhvZCwg
bmFtZSwgdmFsdWVzLCBzZXBhcmF0b3IgaW4gb3RoZXIuZW52dmFyczoKLSAgICAgICAgICAgICBz
ZWxmLnZhcm5hbWVzLmFkZChuYW1lKQotICAgICAgICAgICAgIHNlbGYuZW52dmFycy5hcHBlbmQo
KG1ldGhvZCwgbmFtZSwgdmFsdWVzLCBzZXBhcmF0b3IpKQpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL21lc29uL21lc29uXzEuMTIuMS5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29s
cy9tZXNvbi9tZXNvbl8xLjEzLjAuYmIKc2ltaWxhcml0eSBpbmRleCA5NiUKcmVuYW1lIGZyb20g
bWV0YS9yZWNpcGVzLWRldnRvb2xzL21lc29uL21lc29uXzEuMTIuMS5iYgpyZW5hbWUgdG8gbWV0
YS9yZWNpcGVzLWRldnRvb2xzL21lc29uL21lc29uXzEuMTMuMC5iYgppbmRleCA3NGEzMjI1MmVh
Li5hZjAwNWYyZGY0IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvbWVzb24vbWVz
b25fMS4xMi4xLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9tZXNvbi9tZXNvbl8xLjEz
LjAuYmIKQEAgLTEzLDkgKzEzLDggQEAgU1JDX1VSSSA9ICIke0dJVEhVQl9CQVNFX1VSSX0vZG93
bmxvYWQvJHtQVn0vbWVzb24tJHtQVn0udGFyLmd6IFwKICAgICAgICAgICAgZmlsZTovL21lc29u
LXdyYXBwZXIgXAogICAgICAgICAgICBmaWxlOi8vMDAwMS1NYWtlLUNQVS1mYW1pbHktd2Fybmlu
Z3MtZmF0YWwucGF0Y2ggXAogICAgICAgICAgICBmaWxlOi8vMDAwMi1TdXBwb3J0LWJ1aWxkaW5n
LWFsbGFyY2gtcmVjaXBlcy1hZ2Fpbi5wYXRjaCBcCi0gICAgICAgICAgIGZpbGU6Ly8wMDAzLXV0
aWxzLWtlZXAtY2FuX3VzZV9lbnYtd2hlbi1tZXJnaW5nLUVudmlyb25tZW50VmFyaWEucGF0Y2gg
XAogICAgICAgICAgICAiCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiYWIwYTZjYTA5ZjhlZjcwYzU2
NGM4MjQxZmI1YTIzOTU3ODg2YTBiNTNmYjU4NDEyYjVlMDdlYWYwN2RiYTc0MyIKK1NSQ19VUklb
c2hhMjU2c3VtXSA9ICI5YzY4OWE4MGE3M2JkNTFkOTg4NjhmNDYzZjM1NTRhNjRlNGRlZjgzOGE2
MDljMmJmZDIyM2YwNDhiMGMyZDAyIgogVVBTVFJFQU1fQ0hFQ0tfUkVHRVggPSAiKD9QPHB2ZXI+
XGQrKFwuXGQrKSspJCIKIAogaW5oZXJpdCBweXRob25fc2V0dXB0b29sc19idWlsZF9tZXRhIGdp
dGh1Yi1yZWxlYXNlcwotLSAKMi40Ny4xCgo=

--===============8427997862469640904==--

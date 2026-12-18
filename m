Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5354.1797574409320283780
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 22:13:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=TkGpT8rj;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Syzq7y8c;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a287c8b87f-4b5c623b-6ec4-4bc3-9707-e30b9b0d23d1-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797574408;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=HKW15eO/5Im02PJAMWfQek2BJ2ADQ0BOlg+z6o8NhPc=;
	b=TkGpT8rj4UUncs+LvuFdV5nrc11zPZkJTFbUKuXUUtOotqw/JeoEk/nlsZ5lFSRn
	9MLcGnmTCZTdxu2/+qAIujZaF+mEAoscY8G85g7MNv6c/hO2K88Pkr3Oxxm/nNwNn3x
	9T/8vlKNN95/8oHBYnBs2+iai2esEksWKywI60F0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797574408;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=HKW15eO/5Im02PJAMWfQek2BJ2ADQ0BOlg+z6o8NhPc=;
	b=Syzq7y8cAekzoUTHSHI7Z74YCAfrvm6OjKzMSrSO84Vi02jtUnHMTtVgjpzYa+38
	6QoEQncxGIAjZPOAzGXV5gPeFGJD20I5PFwxiT+j4OMASup8frjBLbkU91nDXbQGibY
	IgKoyB19sEO9LxFCYXCSWrydPHatEx5+4CeU5Z5c=
Content-Type: multipart/mixed; boundary="===============1014432798818159652=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-sphinx-rtd-theme: upgrading to 3.1.1 SUCCEEDED
Message-ID: <010101a287c8b87f-4b5c623b-6ec4-4bc3-9707-e30b9b0d23d1-000000@us-west-2.amazonses.com>
Date: Fri, 18 Dec 2026 06:13:28 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.18-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 06:13:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253255

--===============1014432798818159652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-sphinx-rtd-theme* to *3.1.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-sphinx-rtd-theme-upgrade-3.1.0-3.1.1.patch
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
From 5af3551f3dafeed72e5fcab48aafb961bf970126 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 18 Dec 2026 05:59:24 +0000
Subject: [PATCH] python3-sphinx-rtd-theme: upgrade 3.1.0 -> 3.1.1

---
 ...inx-rtd-theme_3.1.0.bb => python3-sphinx-rtd-theme_3.1.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-sphinx-rtd-theme_3.1.0.bb => python3-sphinx-rtd-theme_3.1.1.bb} (87%)

diff --git a/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.0.bb b/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb
similarity index 87%
rename from meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.0.bb
rename to meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb
index 4afe6d2dfc..7d86e592fd 100644
--- a/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.0.bb
+++ b/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb
@@ -12,7 +12,7 @@ RDEPENDS:${PN} += " \
     python3-sphinxcontrib-jquery \
 "
 
-SRC_URI[sha256sum] = "b44276f2c276e909239a4f6c955aa667aaafeb78597923b1c60babc76db78e4c"
+SRC_URI[sha256sum] = "a075b2114163d74050edb00c8b693d8ef29090ec0c3766ae729283520c4eb777"
 
 inherit setuptools3 pypi
 
-- 
2.47.1


--===============1014432798818159652==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-sphinx-rtd-theme-upgrade-3.1.0-3.1.1.patch"

RnJvbSA1YWYzNTUxZjNkYWZlZWQ3MmU1ZmNhYjQ4YWFmYjk2MWJmOTcwMTI2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTggRGVjIDIwMjYgMDU6NTk6MjQgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXNwaGlueC1ydGQtdGhlbWU6IHVwZ3JhZGUgMy4xLjAgLT4gMy4xLjEKCi0tLQogLi4u
aW54LXJ0ZC10aGVtZV8zLjEuMC5iYiA9PiBweXRob24zLXNwaGlueC1ydGQtdGhlbWVfMy4xLjEu
YmJ9IHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0p
CiByZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy1zcGhpbngtcnRk
LXRoZW1lXzMuMS4wLmJiID0+IHB5dGhvbjMtc3BoaW54LXJ0ZC10aGVtZV8zLjEuMS5iYn0gKDg3
JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtc3Bo
aW54LXJ0ZC10aGVtZV8zLjEuMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0
aG9uMy1zcGhpbngtcnRkLXRoZW1lXzMuMS4xLmJiCnNpbWlsYXJpdHkgaW5kZXggODclCnJlbmFt
ZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1zcGhpbngtcnRkLXRo
ZW1lXzMuMS4wLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhv
bjMtc3BoaW54LXJ0ZC10aGVtZV8zLjEuMS5iYgppbmRleCA0YWZlNmQyZGZjLi43ZDg2ZTU5MmZk
IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtc3BoaW54
LXJ0ZC10aGVtZV8zLjEuMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMtc3BoaW54LXJ0ZC10aGVtZV8zLjEuMS5iYgpAQCAtMTIsNyArMTIsNyBAQCBSREVQRU5E
Uzoke1BOfSArPSAiIFwKICAgICBweXRob24zLXNwaGlueGNvbnRyaWItanF1ZXJ5IFwKICIKIAot
U1JDX1VSSVtzaGEyNTZzdW1dID0gImI0NDI3NmYyYzI3NmU5MDkyMzlhNGY2Yzk1NWFhNjY3YWFh
ZmViNzg1OTc5MjNiMWM2MGJhYmM3NmRiNzhlNGMiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiYTA3
NWIyMTE0MTYzZDc0MDUwZWRiMDBjOGI2OTNkOGVmMjkwOTBlYzBjMzc2NmFlNzI5MjgzNTIwYzRl
Yjc3NyIKIAogaW5oZXJpdCBzZXR1cHRvb2xzMyBweXBpCiAKLS0gCjIuNDcuMQoK

--===============1014432798818159652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme: FILELIST: directory renamed /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.0.dist-info -> /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.1.dist-info/licenses, removed "/usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.ttf /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.ttf /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.woff2 /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.ttf /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.woff2 /usr/lib/python3.15/site-packages/s
 phinx_rtd_theme/static/fonts/Lato/lato-italic.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.woff2 /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.woff2 /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.ttf /usr/lib/python3.15/site-packages/sphinx_
 rtd_theme/static/fonts/Lato/lato-regular.ttf /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.woff2 /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.woff2 /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.ttf"
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme: PKGSIZE changed from 9957023 to 3609752 (-64%)
Changes to packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme (sysroot):
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.0.dist-info moved to /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.1.dist-info
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.woff2 was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.woff2 was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.woff2 was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.woff2 was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.woff2 was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.woff2 was removed

--===============1014432798818159652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2017 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-a21f328ad01d7976c211bd3995dbd2d4f30b2b94"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:a21f328ad01d7976c211bd3995dbd2d4f30b2b94"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 522 Local 432 Mirrors 0 Missed 90 Current 299 (82% match, 89% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 300 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 324 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_populate_lic_setscene)
NOTE: Running setscene task 353 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_qa_setscene)
NOTE: Running setscene task 402 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 403 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 416 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 427 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pygments_2.21.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 446 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 454 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 467 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 468 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_create_spdx_setscene)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_populate_lic_setscene: Started
NOTE: recipe python3-pygments-2.21.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-packaging-26.4-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-docutils-0.23.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_populate_lic_setscene: Succeeded
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-docutils-0.23.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-jinja2-3.1.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-3.15.3-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe python3-pygments-2.21.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-packaging-26.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-3.15.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 500 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 501 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 502 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 503 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 504 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 505 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 506 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 507 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 508 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 509 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_spdx_setscene)
NOTE: Running setscene task 510 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: Running setscene task 511 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 512 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 513 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running task 918 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_recipe_qa)
NOTE: Running task 920 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_fetch)
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running task 954 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_recipe_qa)
NOTE: Running task 958 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_recipe_qa)
NOTE: Running task 959 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_recipe_qa)
NOTE: recipe python3-3.15.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 514 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 515 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 516 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 517 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 518 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 519 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 520 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-babel-2.19.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_fetch: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_recipe_qa: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_recipe_qa: Started
NOTE: recipe libffi-3.8.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_fetch: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 521 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 522 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-3.15.3-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 523 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 524 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 525 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 526 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 527 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 975 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_unpack)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1037 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_recipe_qa)
NOTE: Running task 1038 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_recipe_qa)
NOTE: Running task 1039 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_recipe_qa)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_unpack: Started
NOTE: Running task 1040 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_recipe_qa)
NOTE: recipe python3-babel-2.19.0-r0: task do_recipe_qa: Succeeded
NOTE: recipe python3-sphinx-9.2.0-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1041 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_fetch)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1042 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_fetch)
NOTE: recipe python3-jinja2-3.1.6-r0: task do_unpack: Succeeded
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1043 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_fetch)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 528 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_packagedata_setscene)
NOTE: Running setscene task 529 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 530 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 531 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_packagedata_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 532 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 533 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 534 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 535 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-locales_git.bb:do_packagedata_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 536 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_fetch: Started
NOTE: recipe python3-babel-2.19.0-r0: task do_fetch: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_fetch: Started
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_fetch: Succeeded
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 537 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_fetch: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 538 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe python3-babel-2.19.0-r0: task do_fetch: Succeeded
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_recipe_qa: Succeeded
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1044 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_unpack)
NOTE: Running task 1045 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_patch)
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 1046 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_unpack)
NOTE: Running setscene task 542 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 543 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 551 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running task 1047 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_fetch)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 1048 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_unpack)
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 554 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 561 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_packagedata_setscene)
NOTE: recipe python3-babel-2.19.0-r0: task do_unpack: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_patch: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_fetch: Started
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1054 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_recipe_qa)
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_fetch: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_unpack: Succeeded
NOTE: Running task 1060 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_recipe_qa)
NOTE: Running task 1061 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_unpack)
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 571 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: recipe python3-sphinx-9.2.0-r0: task do_unpack: Started
NOTE: Running task 1070 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_patch)
NOTE: Running task 1073 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_recipe_qa)
NOTE: recipe python3-3.15.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 578 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 579 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 580 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_recipe_qa_setscene)
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 581 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-imagesize-2.0.1-r0: task do_recipe_qa: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_unpack: Started
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_unpack: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_patch: Started
NOTE: recipe libffi-3.8.3-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 582 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-jinja2-3.1.6-r0: task do_patch: Succeeded
NOTE: Running setscene task 583 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 585 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 586 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 588 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 590 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 592 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_patch: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 593 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 594 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-babel-2.19.0-r0: task do_unpack: Succeeded
NOTE: Running setscene task 596 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-sphinx-9.2.0-r0: task do_unpack: Succeeded
NOTE: Running setscene task 600 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 603 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-imagesize-2.0.1-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 605 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_packagedata_setscene)
NOTE: Running setscene task 608 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_packagedata_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_recipe_qa: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 609 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_packagedata_setscene)
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 610 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_packagedata_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 614 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 617 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-legacy-error.bb:do_packagedata_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 618 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 619 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_packagedata_setscene)
NOTE: Running setscene task 626 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_packagedata_setscene)
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 630 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 631 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: Running setscene task 634 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_recipe_qa_setscene)
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 635 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 636 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 640 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 641 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Started
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 648 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 656 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1119 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_patch)
NOTE: Running task 1124 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_patch)
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 664 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_recipe_qa_setscene)
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 666 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/curl/curl_8.24.0.bb:do_packagedata_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 669 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_packagedata_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 672 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_packagedata_setscene)
NOTE: Running setscene task 679 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 680 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_patch: Started
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 683 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 684 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: recipe python3-babel-2.19.0-r0: task do_patch: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 685 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 686 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe curl-8.24.0-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1167 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_patch)
NOTE: Running task 1168 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_deploy_source_date_epoch)
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Started
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 689 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: Running task 1178 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_patch: Succeeded
NOTE: Running task 1180 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_deploy_source_date_epoch)
NOTE: recipe curl-8.24.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-sphinx-9.2.0-r0: task do_patch: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 692 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 693 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_packagedata_setscene)
NOTE: recipe python3-jinja2-3.1.6-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 696 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpsl/libpsl_0.23.3.bb:do_packagedata_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: Running setscene task 698 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 699 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 700 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 701 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_packagedata_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 703 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 704 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 705 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_populate_sysroot_setscene)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 707 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 708 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-babel-2.19.0-r0: task do_patch: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 711 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_patch: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 712 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 714 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 716 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 721 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_packagedata_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 724 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 728 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 733 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libidn/libidn2_2.3.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 738 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_packagedata_setscene)
NOTE: recipe python3-jinja2-3.1.6-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_deploy_source_date_epoch unihash changed to b00df4ec36e9347bd5071873e11de4c4be0934a325480d4193443606bf8a2dd2
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 742 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 743 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 749 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_recipe_qa_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 751 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_recipe_qa_setscene)
NOTE: Running task 1223 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_deploy_source_date_epoch)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1224 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 1225 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_deploy_source_date_epoch)
NOTE: Running setscene task 753 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 1228 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Started
NOTE: recipe libseccomp-2.6.2-r0: task do_packagedata_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1243 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_check_backend)
NOTE: Running task 1255 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_recipe_qa)
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-babel-2.19.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1261 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_recipe_qa)
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libseccomp-2.6.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running setscene task 764 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_check_backend: Started
NOTE: recipe python3-requests-2.34.2-r0: task do_recipe_qa: Started
NOTE: Running task 1297 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: Running setscene task 766 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 767 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: Running task 1305 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_recipe_qa)
NOTE: Running task 1310 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_fetch)
NOTE: Running task 1311 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_fetch)
NOTE: Running task 1312 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_fetch)
NOTE: Running task 1313 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_fetch)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_check_backend: Succeeded
NOTE: Running task 1314 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_fetch)
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 772 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libunistring/libunistring_1.5.bb:do_packagedata_setscene)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_recipe_qa: Started
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-alabaster-1.0.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_fetch: Started
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_fetch: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_fetch: Started
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_fetch: Started
NOTE: recipe python3-docutils-0.23.1-r0: task do_fetch: Started
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_fetch: Succeeded
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_fetch: Succeeded
NOTE: recipe python3-docutils-0.23.1-r0: task do_fetch: Succeeded
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_fetch: Succeeded
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_fetch: Succeeded
NOTE: Running task 1320 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_fetch)
NOTE: Running task 1321 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_fetch)
NOTE: Running task 1322 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_fetch)
NOTE: Running task 1323 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_fetch)
NOTE: Running task 1349 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1356 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_unpack)
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1357 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_unpack)
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: Running task 1359 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_unpack)
NOTE: recipe python3-sphinx-9.2.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 780 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1360 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_unpack)
NOTE: Running setscene task 785 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 786 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_fetch: Started
NOTE: recipe python3-imagesize-2.0.1-r0: task do_fetch: Started
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_fetch: Started
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 1371 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_fetch)
NOTE: recipe python3-requests-2.34.2-r0: task do_recipe_qa: Succeeded
NOTE: recipe python3-babel-2.19.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_fetch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_fetch: Succeeded
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_fetch: Succeeded
NOTE: Running task 1372 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_fetch)
NOTE: Running task 1373 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_unpack)
NOTE: Running task 1374 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe python3-alabaster-1.0.0-r0: task do_recipe_qa: Succeeded
NOTE: recipe python3-imagesize-2.0.1-r0: task do_fetch: Succeeded
NOTE: Running task 1375 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_fetch)
NOTE: Running task 1376 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_unpack)
NOTE: Running task 1377 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_unpack)
NOTE: Running task 1378 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_unpack)
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_unpack: Started
NOTE: Running task 1379 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_unpack)
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_unpack: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_unpack: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_unpack: Succeeded
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_unpack: Succeeded
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_unpack: Succeeded
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_unpack: Started
NOTE: Running task 1385 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_patch)
NOTE: Running task 1386 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_patch)
NOTE: Running task 1387 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_patch)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_fetch: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_unpack: Succeeded
NOTE: Running task 1388 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_patch)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_fetch: Succeeded
NOTE: recipe python3-requests-2.34.2-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe python3-docutils-0.23.1-r0: task do_unpack: Started
NOTE: Running task 1389 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_unpack)
NOTE: recipe python3-alabaster-1.0.0-r0: task do_fetch: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_unpack: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_unpack: Started
NOTE: recipe python3-imagesize-2.0.1-r0: task do_unpack: Started
NOTE: recipe python3-requests-2.34.2-r0: task do_fetch: Succeeded
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_unpack: Started
NOTE: Running task 1403 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_unpack)
NOTE: recipe python3-alabaster-1.0.0-r0: task do_fetch: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_unpack: Succeeded
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_unpack: Succeeded
NOTE: Running task 1436 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_unpack)
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_unpack: Succeeded
NOTE: Running task 1454 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_patch)
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_patch: Started
NOTE: Running task 1455 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_patch)
NOTE: Running task 1458 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_create_recipe_spdx)
NOTE: recipe python3-imagesize-2.0.1-r0: task do_unpack: Succeeded
NOTE: Running task 1459 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_patch)
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_patch: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_patch: Started
NOTE: Running task 1460 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: Running task 1461 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_patch: Started
NOTE: recipe python3-docutils-0.23.1-r0: task do_unpack: Succeeded
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_unpack: Started
NOTE: Running task 1462 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_patch)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_unpack: Succeeded
NOTE: recipe python3-requests-2.34.2-r0: task do_unpack: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1463 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_patch)
NOTE: Running setscene task 790 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe python3-alabaster-1.0.0-r0: task do_unpack: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_patch: Started
NOTE: recipe python3-requests-2.34.2-r0: task do_unpack: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_patch: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-alabaster-1.0.0-r0: task do_unpack: Succeeded
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_patch: Started
NOTE: Running task 1464 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_patch)
NOTE: recipe python3-imagesize-2.0.1-r0: task do_patch: Started
NOTE: Running task 1465 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_patch: Succeeded
NOTE: Running task 1466 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_deploy_source_date_epoch)
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_patch: Succeeded
NOTE: Running task 1467 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_deploy_source_date_epoch)
NOTE: recipe python3-docutils-0.23.1-r0: task do_patch: Started
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_patch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: Running task 1468 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_deploy_source_date_epoch)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_patch: Started
NOTE: Running task 1469 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-requests-2.34.2-r0: task do_patch: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_patch: Succeeded
NOTE: recipe python3-alabaster-1.0.0-r0: task do_patch: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_patch: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_patch: Succeeded
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_patch: Succeeded
NOTE: recipe python3-imagesize-2.0.1-r0: task do_patch: Succeeded
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_patch: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-requests-2.34.2-r0: task do_patch: Succeeded
NOTE: recipe python3-alabaster-1.0.0-r0: task do_patch: Succeeded
NOTE: recipe python3-docutils-0.23.1-r0: task do_patch: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running setscene task 791 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 792 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 795 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: Running task 1470 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1471 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 1472 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1473 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 1474 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1475 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_deploy_source_date_epoch)
NOTE: Running task 1476 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1477 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 1478 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1479 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_create_recipe_spdx)
NOTE: Running task 1480 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_create_recipe_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-docutils-0.23.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-imagesize-2.0.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-requests-2.34.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-alabaster-1.0.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 797 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 798 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 799 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 800 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 801 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_deploy_source_date_epoch unihash changed to fdb9b07c1244688f986521c21ed1405463bd180e91b823f7f39cb9a8512996e2
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-imagesize-2.0.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-docutils-0.23.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-sphinx-9.2.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_deploy_source_date_epoch unihash changed to 1d6be98da34df3f703563452cf8dfdb2421b6d8673996145cf72405d7d6a513c
NOTE: recipe python3-requests-2.34.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-alabaster-1.0.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1485 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 807 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 808 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 811 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 814 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 817 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 819 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 821 of 821 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1862 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1863 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1893 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1894 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1895 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1964 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1965 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1966 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1967 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1968 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-jinja2-3.1.6-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 1969 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1970 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-babel-2.19.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 1971 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 1972 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1973 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-docutils-0.23.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-imagesize-2.0.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-requests-2.34.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1974 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_configure)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-sphinx-9.2.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1975 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_configure)
NOTE: Running task 1976 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_configure)
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-docutils-0.23.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-babel-2.19.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1977 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_configure)
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1978 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1979 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_configure)
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1981 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1992 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_configure)
NOTE: recipe python3-imagesize-2.0.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-requests-2.34.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-jinja2-3.1.6-r0: task do_configure: Started
NOTE: Running task 1993 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_configure)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1994 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_configure)
NOTE: recipe python3-sphinx-9.2.0-r0: task do_configure: Started
NOTE: Running task 1995 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_configure)
NOTE: Running task 1996 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_configure)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_configure: Started
NOTE: Running task 1997 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_configure)
NOTE: Running task 1998 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_configure)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_configure: Started
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: Running task 1999 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_configure)
NOTE: recipe python3-babel-2.19.0-r0: task do_configure: Started
NOTE: recipe python3-alabaster-1.0.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_configure: Started
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_configure: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_configure: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_configure: Succeeded
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_configure: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_configure: Succeeded
NOTE: Running task 2000 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_configure_ptest_base)
NOTE: recipe python3-docutils-0.23.1-r0: task do_configure: Started
NOTE: Running task 2001 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_compile)
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_configure: Started
NOTE: recipe python3-imagesize-2.0.1-r0: task do_configure: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_configure: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_configure: Started
NOTE: Running task 2002 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_compile)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_configure: Succeeded
NOTE: Running task 2003 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_compile)
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_configure: Succeeded
NOTE: recipe python3-babel-2.19.0-r0: task do_configure: Succeeded
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_configure: Succeeded
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_configure: Succeeded
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_configure: Succeeded
NOTE: Running task 2004 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_configure_ptest_base)
NOTE: recipe python3-jinja2-3.1.6-r0: task do_configure_ptest_base: Started
NOTE: recipe python3-docutils-0.23.1-r0: task do_configure: Succeeded
NOTE: Running task 2005 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_configure)
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_configure: Succeeded
NOTE: recipe python3-sphinx-9.2.0-r0: task do_compile: Started
NOTE: Running task 2006 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_configure)
NOTE: recipe python3-imagesize-2.0.1-r0: task do_configure: Succeeded
NOTE: Running task 2012 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_compile)
NOTE: Running task 2013 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_compile)
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_configure: Succeeded
NOTE: recipe python3-jinja2-3.1.6-r0: task do_configure_ptest_base: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_compile: Started
NOTE: Running task 2014 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_compile)
NOTE: Running task 2015 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_compile)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_compile: Started
NOTE: Running task 2016 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_compile)
NOTE: Running task 2017 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_compile)
NOTE: Running task 2018 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_compile)
NOTE: recipe python3-babel-2.19.0-r0: task do_configure_ptest_base: Started
NOTE: recipe python3-requests-2.34.2-r0: task do_configure: Started
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_configure: Started
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_compile: Started
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_compile: Started
NOTE: recipe python3-babel-2.19.0-r0: task do_configure_ptest_base: Succeeded
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_compile: Started
NOTE: Running task 2019 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_compile)
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_compile: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_compile: Started
NOTE: recipe python3-docutils-0.23.1-r0: task do_compile: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_compile: Started
NOTE: recipe python3-requests-2.34.2-r0: task do_configure: Succeeded
NOTE: Running task 2020 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_compile)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_configure: Succeeded
NOTE: recipe python3-babel-2.19.0-r0: task do_compile: Started
NOTE: Running task 2021 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_compile)
NOTE: recipe python3-alabaster-1.0.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-imagesize-2.0.1-r0: task do_compile: Started
NOTE: Running task 2022 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_configure)
NOTE: Running task 2023 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_configure)
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_compile: Started
NOTE: recipe python3-alabaster-1.0.0-r0: task do_configure: Started
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_configure: Started
NOTE: recipe python3-alabaster-1.0.0-r0: task do_configure: Succeeded
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_configure: Succeeded
NOTE: Running task 2024 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_compile)
NOTE: Running task 2025 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_compile)
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: recipe python3-requests-2.34.2-r0: task do_compile: Started
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_compile: Started
NOTE: Running task 2026 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_compile)
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_compile: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_compile: Succeeded
NOTE: Running task 2027 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_install)
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_compile: Succeeded
NOTE: Running task 2029 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_compile)
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_compile: Succeeded
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_compile: Succeeded
NOTE: Running task 2039 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_install)
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_compile: Succeeded
NOTE: recipe python3-jinja2-3.1.6-r0: task do_compile: Succeeded
NOTE: Running task 2041 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_install)
NOTE: Running task 2042 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_compile_ptest_base)
NOTE: Running task 2043 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_install)
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_compile: Succeeded
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_install: Started
NOTE: Running task 2044 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_install)
NOTE: recipe python3-alabaster-1.0.0-r0: task do_compile: Started
NOTE: recipe python3-docutils-0.23.1-r0: task do_compile: Succeeded
NOTE: Running task 2045 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_install)
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_install: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_install: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_install: Started
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_install: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2046 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_install)
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_compile: Succeeded
NOTE: recipe python3-docutils-0.23.1-r0: task do_install: Started
NOTE: Running task 2047 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_install)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_compile: Succeeded
NOTE: Running task 2048 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_install)
NOTE: recipe python3-jinja2-3.1.6-r0: task do_install: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_install: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_compile: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_install: Started
NOTE: Running task 2049 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_install)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_install: Succeeded
NOTE: Running task 2050 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_package)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_compile: Succeeded
NOTE: Running task 2051 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_install)
NOTE: recipe python3-sphinx-9.2.0-r0: task do_install: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_install: Succeeded
NOTE: Running task 2052 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_install)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_package: Started
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_install: Succeeded
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_install: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_install: Started
NOTE: Running task 2056 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_install: Succeeded
NOTE: Running task 2067 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_package)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_install: Started
NOTE: Running task 2069 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_package)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_package: Started
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_package: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_install: Succeeded
NOTE: recipe python3-jinja2-3.1.6-r0: task do_install: Succeeded
NOTE: Running task 2070 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_package)
NOTE: recipe python3-imagesize-2.0.1-r0: task do_compile: Succeeded
NOTE: Running task 2071 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_install_ptest_base)
NOTE: Running task 2072 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_install)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_install: Succeeded
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_package: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Running task 2073 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_package)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to ff2f3a31469fe7e3dfb263cf1242c09603fc78e7fc47e09b8bfcc03a7455ecb7
NOTE: Running task 2074 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_package)
NOTE: recipe python3-jinja2-3.1.6-r0: task do_install_ptest_base: Started
NOTE: recipe python3-alabaster-1.0.0-r0: task do_compile: Succeeded
NOTE: recipe python3-imagesize-2.0.1-r0: task do_install: Started
NOTE: Running task 2075 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_install)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_package: Started
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_package: Started
NOTE: recipe python3-jinja2-3.1.6-r0: task do_install_ptest_base: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_install: Succeeded
NOTE: recipe python3-alabaster-1.0.0-r0: task do_install: Started
NOTE: Running task 2076 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_package)
NOTE: Running task 2077 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_package)
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_compile: Succeeded
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_install: Succeeded
NOTE: Running task 2078 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_install)
NOTE: recipe python3-requests-2.34.2-r0: task do_compile: Succeeded
NOTE: Running task 2079 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_package)
NOTE: Running task 2080 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_install)
NOTE: recipe python3-docutils-0.23.1-r0: task do_install: Succeeded
NOTE: recipe python3-jinja2-3.1.6-r0: task do_package: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_package: Started
NOTE: Running task 2081 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_package)
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_install: Started
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_package: Started
NOTE: recipe python3-requests-2.34.2-r0: task do_install: Started
NOTE: recipe python3-docutils-0.23.1-r0: task do_package: Started
NOTE: recipe python3-imagesize-2.0.1-r0: task do_install: Succeeded
NOTE: Running task 2082 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_package)
NOTE: recipe python3-alabaster-1.0.0-r0: task do_install: Succeeded
NOTE: recipe python3-imagesize-2.0.1-r0: task do_package: Started
NOTE: Running task 2083 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_package)
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_package: Started
NOTE: recipe python3-requests-2.34.2-r0: task do_install: Succeeded
NOTE: Running task 2084 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_package)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_package: Succeeded
NOTE: Running task 2085 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_packagedata)
NOTE: recipe python3-requests-2.34.2-r0: task do_package: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_packagedata: Started
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_install: Succeeded
NOTE: recipe python3-babel-2.19.0-r0: task do_compile: Succeeded
NOTE: Running task 2086 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_package)
NOTE: Running task 2087 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_compile_ptest_base)
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_package: Started
NOTE: recipe python3-babel-2.19.0-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-babel-2.19.0-r0: task do_compile_ptest_base: Succeeded
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_package: Succeeded
NOTE: Running task 2088 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_install)
NOTE: Running task 2090 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_package)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_packagedata: Succeeded
NOTE: recipe python3-babel-2.19.0-r0: task do_install: Started
NOTE: recipe python3-alabaster-1.0.0-r0: task do_package: Started
NOTE: Running task 2099 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb:do_packagedata)
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_packagedata: Started
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_package: Succeeded
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_package: Succeeded
NOTE: Running task 2100 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-serializinghtml_2.0.0.bb:do_packagedata)
NOTE: recipe python3-sphinx-9.2.0-r0: task do_install: Succeeded
NOTE: Running task 2101 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-devhelp_2.0.0.bb:do_packagedata)
NOTE: Running task 2102 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_package)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_package: Succeeded
NOTE: Running task 2103 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_packagedata)
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_packagedata: Started
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_packagedata: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_package: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_packagedata: Started
NOTE: recipe python3-roman-numerals-4.1.0-r0: task do_packagedata: Succeeded
NOTE: Running task 2112 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_populate_sysroot)
NOTE: recipe python3-imagesize-2.0.1-r0: task do_package: Succeeded
NOTE: recipe python3-jinja2-3.1.6-r0: task do_package: Succeeded
NOTE: Running task 2113 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb:do_packagedata)
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_package: Succeeded
NOTE: Running task 2114 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb:do_packagedata)
NOTE: Running task 2115 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jsmath_2.0.0.bb:do_packagedata)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_populate_sysroot: Started
NOTE: recipe python3-imagesize-2.0.1-r0: task do_packagedata: Started
NOTE: recipe python3-sphinxcontrib-serializinghtml-2.0.0-r0: task do_packagedata: Succeeded
NOTE: recipe python3-jinja2-3.1.6-r0: task do_packagedata: Started
NOTE: recipe python3-sphinxcontrib-devhelp-2.0.0-r0: task do_packagedata: Succeeded
NOTE: Running task 2116 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_populate_sysroot)
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_packagedata: Started
NOTE: Running task 2117 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_populate_sysroot)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_packagedata: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_package: Succeeded
NOTE: Running task 2118 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_package_write_ipk)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_populate_sysroot: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_package: Succeeded
NOTE: recipe python3-sphinx-9.2.0-r0: task do_populate_sysroot: Started
NOTE: Running task 2119 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-applehelp_2.0.0.bb:do_packagedata)
NOTE: Running task 2120 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-htmlhelp_2.1.0.bb:do_packagedata)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_package_write_ipk: Started
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_packagedata: Started
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_packagedata: Started
NOTE: recipe python3-imagesize-2.0.1-r0: task do_packagedata: Succeeded
NOTE: recipe python3-sphinxcontrib-jsmath-2.0.0-r0: task do_packagedata: Succeeded
NOTE: recipe python3-requests-2.34.2-r0: task do_package: Succeeded
NOTE: Running task 2121 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_package_write_deb)
NOTE: Running task 2122 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_package_write_rpm)
NOTE: recipe python3-jinja2-3.1.6-r0: task do_packagedata: Succeeded
NOTE: Running task 2123 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-requests_2.34.2.bb:do_packagedata)
NOTE: Running task 2124 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_package_qa)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2125 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_create_spdx)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_package_write_deb: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_package_write_rpm: Started
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_package: Succeeded
NOTE: recipe python3-requests-2.34.2-r0: task do_packagedata: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_package_qa: Started
NOTE: Running task 2126 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-qthelp_2.0.0.bb:do_packagedata)
NOTE: recipe python3-sphinxcontrib-htmlhelp-2.1.0-r0: task do_packagedata: Succeeded
NOTE: recipe python3-sphinxcontrib-applehelp-2.0.0-r0: task do_packagedata: Succeeded
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_populate_sysroot: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_create_spdx: Started
NOTE: Running task 2131 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinxcontrib-jquery_4.1.bb:do_create_spdx)
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_package: Succeeded
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_packagedata: Started
NOTE: Running task 2132 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb:do_packagedata)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_create_spdx: Started
NOTE: recipe python3-alabaster-1.0.0-r0: task do_package: Succeeded
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_packagedata: Started
NOTE: Running task 2133 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-alabaster_1.0.0.bb:do_packagedata)
NOTE: recipe python3-requests-2.34.2-r0: task do_packagedata: Succeeded
NOTE: recipe python3-docutils-0.23.1-r0: task do_package: Succeeded
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_package_write_ipk: Succeeded
NOTE: Running task 2134 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_packagedata)
NOTE: recipe python3-sphinx-9.2.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe python3-alabaster-1.0.0-r0: task do_packagedata: Started
NOTE: recipe python3-sphinxcontrib-qthelp-2.0.0-r0: task do_packagedata: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_create_spdx: Succeeded
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_package_qa: Succeeded
NOTE: recipe python3-docutils-0.23.1-r0: task do_packagedata: Started
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_create_spdx: Succeeded
NOTE: recipe python3-snowballstemmer-3.2.1-r0: task do_packagedata: Succeeded
NOTE: recipe python3-babel-2.19.0-r0: task do_install: Succeeded
NOTE: Running task 2135 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_install_ptest_base)
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_package_write_deb: Succeeded
NOTE: recipe python3-sphinxcontrib-jquery-4.1-r0: task do_package_write_rpm: Succeeded
NOTE: recipe python3-alabaster-1.0.0-r0: task do_packagedata: Succeeded
NOTE: recipe python3-babel-2.19.0-r0: task do_install_ptest_base: Started
NOTE: recipe python3-babel-2.19.0-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2136 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_package)
NOTE: recipe python3-babel-2.19.0-r0: task do_package: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_package: Succeeded
NOTE: Running task 2137 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_packagedata)
NOTE: recipe python3-sphinx-9.2.0-r0: task do_packagedata: Started
NOTE: recipe python3-sphinx-9.2.0-r0: task do_packagedata: Succeeded
NOTE: Running task 2138 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx_9.2.0.bb:do_create_spdx)
NOTE: Running task 2139 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_package_write_ipk)
NOTE: Running task 2140 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_package_write_deb)
NOTE: Running task 2141 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_package_write_rpm)
NOTE: Running task 2142 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_package_qa)
NOTE: recipe python3-sphinx-9.2.0-r0: task do_create_spdx: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_package_write_ipk: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_package_write_deb: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_package_write_rpm: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_package_qa: Started
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_package_qa: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_package_write_ipk: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_package_write_rpm: Succeeded
NOTE: recipe python3-sphinx-9.2.0-r0: task do_create_spdx: Succeeded
NOTE: Running task 2143 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-sphinx-rtd-theme_3.1.1.bb:do_create_package_spdx)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_create_package_spdx: Started
NOTE: recipe python3-babel-2.19.0-r0: task do_package: Succeeded
NOTE: Running task 2144 of 2149 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-babel_2.19.0.bb:do_packagedata)
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_package_write_deb: Succeeded
NOTE: recipe python3-babel-2.19.0-r0: task do_packagedata: Started
NOTE: recipe python3-babel-2.19.0-r0: task do_packagedata: Succeeded
NOTE: recipe python3-sphinx-rtd-theme-3.1.1-r0: task do_create_package_spdx: Succeeded
NOTE: recipe python3-docutils-0.23.1-r0: task do_packagedata: Failed
NOTE: Tasks Summary: Attempted 2144 tasks of which 1926 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261218055904.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261218055904.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/python3-docutils/0.23.1/temp/log.do_packagedata.3706686
Summary: There were 8 ERROR messages, returning a non-zero exit code.
ERROR: python3-docutils-0.23.1-r0 do_packagedata: QA Issue: Package version for package python3-docutils-src went backwards which would break package feeds (from 0:0.23.2-r0 to 0:0.23.1-r0) [version-going-backwards]
ERROR: python3-docutils-0.23.1-r0 do_packagedata: QA Issue: Package version for package python3-docutils-dbg went backwards which would break package feeds (from 0:0.23.2-r0 to 0:0.23.1-r0) [version-going-backwards]
ERROR: python3-docutils-0.23.1-r0 do_packagedata: QA Issue: Package version for package python3-docutils-staticdev went backwards which would break package feeds (from 0:0.23.2-r0 to 0:0.23.1-r0) [version-going-backwards]
ERROR: python3-docutils-0.23.1-r0 do_packagedata: QA Issue: Package version for package python3-docutils-dev went backwards which would break package feeds (from 0:0.23.2-r0 to 0:0.23.1-r0) [version-going-backwards]
ERROR: python3-docutils-0.23.1-r0 do_packagedata: QA Issue: Package version for package python3-docutils-doc went backwards which would break package feeds (from 0:0.23.2-r0 to 0:0.23.1-r0) [version-going-backwards]
ERROR: python3-docutils-0.23.1-r0 do_packagedata: QA Issue: Package version for package python3-docutils-locale went backwards which would break package feeds (from 0:0.23.2-r0 to 0:0.23.1-r0) [version-going-backwards]
ERROR: python3-docutils-0.23.1-r0 do_packagedata: QA Issue: Package version for package python3-docutils went backwards which would break package feeds (from 0:0.23.2-r0 to 0:0.23.1-r0) [version-going-backwards]
ERROR: python3-docutils-0.23.1-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/python3-docutils/0.23.1/temp/log.do_packagedata.3706686
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-docutils_0.23.1.bb:do_packagedata) failed with exit code '1'

--===============1014432798818159652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme: SRC_URI changed from "https://files.pythonhosted.org/packages/source/s/sphinx_rtd_theme/sphinx_rtd_theme-3.1.0.tar.gz" to "https://files.pythonhosted.org/packages/source/s/sphinx_rtd_theme/sphinx_rtd_theme-3.1.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme: PKGV changed from 3.1.0 [default] to 3.1.1 [default]
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme: PV changed from "3.1.0" to "3.1.1"
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-dbg: PKGV changed from 3.1.0 [default] to 3.1.1 [default]
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-dbg: PV changed from "3.1.0" to "3.1.1"
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-dev: PKGV changed from 3.1.0 [default] to 3.1.1 [default]
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-dev: PV changed from "3.1.0" to "3.1.1"
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-doc: PKGV changed from 3.1.0 [default] to 3.1.1 [default]
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-doc: PV changed from "3.1.0" to "3.1.1"
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-locale: PKGV changed from 3.1.0 [default] to 3.1.1 [default]
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-locale: PV changed from "3.1.0" to "3.1.1"
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-src: PKGV changed from 3.1.0 [default] to 3.1.1 [default]
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-src: PV changed from "3.1.0" to "3.1.1"
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-staticdev: PKGV changed from 3.1.0 [default] to 3.1.1 [default]
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme-staticdev: PV changed from "3.1.0" to "3.1.1"
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme: PKGSIZE changed from 9957023 to 3609752 (-64%)
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme: FILELIST: directory renamed /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.0.dist-info -> /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.1.dist-info/licenses, removed "/usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.woff2 /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.woff2 /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.woff2 /us
 r/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.woff2 /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.woff2 /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.ttf /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.ttf /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.woff2 /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.ttf /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.ttf /usr/l
 ib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.ttf /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.woff /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.ttf /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.eot /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.eot"
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme: PKGV changed from 3.1.0 [default] to 3.1.1 [default]
packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme/python3-sphinx-rtd-theme: PV changed from "3.1.0" to "3.1.1"
Changes to packages/x86-64-v3-poky-linux/python3-sphinx-rtd-theme (sysroot):
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.0.dist-info moved to /usr/lib/python3.15/site-packages/sphinx_rtd_theme-3.1.1.dist-info
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bolditalic.woff2 was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-bold.woff2 was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-italic.woff2 was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/Lato/lato-regular.woff2 was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-bold.woff2 was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.eot was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.ttf was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.woff was removed
  /usr/lib/python3.15/site-packages/sphinx_rtd_theme/static/fonts/RobotoSlab/roboto-slab-v7-regular.woff2 was removed

--===============1014432798818159652==--

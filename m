Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2360.1796365642632868149
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:27:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=YGGxE0KK;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=01D+Sws2;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a23fbc68a9-4c41942b-73b1-4ea9-ac31-cbefe65cedbd-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796365642;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=vkGetOv4DSBarKguNUEs6kpycBAOBLn5pYPcp2H34fQ=;
	b=YGGxE0KKZ2X54okKAs+tpZ8LFkyXO3QUtmZKiM+NLxRZpy1BOK3cHzV8zKevRkCk
	8FwvfTvxUuE2kWSeX8iQcGGmygClfVJ5RlPaYLkpoMZbaoubHCciMHJOHedcmXXurh9
	jcJXNQHYGpb3C1a5Hr2jNYhZXpF0x1B2LRPiLD/E=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796365642;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=vkGetOv4DSBarKguNUEs6kpycBAOBLn5pYPcp2H34fQ=;
	b=01D+Sws26676TaSdxmgVouEmfn7MAffWTFThmVdQtsReApC8QiYEJTGrIIXRTe+L
	fGl8ZpnViwaPk/Rh5SB9RwnjSHzJwlz0OPOAj3isnjIIqFcA42z4fLXnf8MQtNG7nYQ
	RlHnqeXzoj77oj0XFyy6RtTe0f6PFRFQ0jtcqfPc=
Content-Type: multipart/mixed; boundary="===============8885839474155520940=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-unittest-automake-output: upgrading to 0.5 FAILED
Message-ID: <010101a23fbc68a9-4c41942b-73b1-4ea9-ac31-cbefe65cedbd-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 06:27:21 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:27:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251928

--===============8885839474155520940==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-unittest-automake-output* to *0.5* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-python3-unittest-automake-output-upgrade-0.4-0.5.patch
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
From d92ce51d35f076f98a56884013d38309ddc2c39f Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 05:34:03 +0000
Subject: [PATCH] python3-unittest-automake-output: upgrade 0.4 -> 0.5

Version 0.5
CI: remove Python 3.10, add 3.15
pyproject.toml: raise flit-core dependency to <5
tests: handle new dict comparison output in pytest 9.2.0
pytest: use hookimpl(trylast=True) instead of mark.trylast
Rewrite the PyTest plugin
---
 ...ke-output_0.4.bb => python3-unittest-automake-output_0.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-unittest-automake-output_0.4.bb => python3-unittest-automake-output_0.5.bb} (92%)

diff --git a/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb b/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb
similarity index 92%
rename from meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb
rename to meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb
index f16cda97c3..ab469adbd6 100644
--- a/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb
+++ b/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb
@@ -8,7 +8,7 @@ SRC_URI = "git://gitlab.com/rossburton/python-unittest-automake-output;protocol=
            file://0002-pyproject.toml-allow-building-with-flit_core-4.patch \
            "
 
-SRCREV = "4d64324a8910ad28b3157f902c35f19fcb479bc0"
+SRCREV = "b04271fdc536fb0fdc8000769123dbddbd9a76cf"
 
 inherit python_flit_core
 
-- 
2.47.1


--===============8885839474155520940==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="python3-unittest-automake-output-changelog.txt"

Version 0.5
CI: remove Python 3.10, add 3.15
pyproject.toml: raise flit-core dependency to <5
tests: handle new dict comparison output in pytest 9.2.0
pytest: use hookimpl(trylast=True) instead of mark.trylast
Rewrite the PyTest plugin

--===============8885839474155520940==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-unittest-automake-output-upgrade-0.4-0.5.patch"

RnJvbSBkOTJjZTUxZDM1ZjA3NmY5OGE1Njg4NDAxM2QzODMwOWRkYzJjMzlmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAwNTozNDowMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtdW5pdHRlc3QtYXV0b21ha2Utb3V0cHV0OiB1cGdyYWRlIDAuNCAtPiAwLjUKClZlcnNp
b24gMC41CkNJOiByZW1vdmUgUHl0aG9uIDMuMTAsIGFkZCAzLjE1CnB5cHJvamVjdC50b21sOiBy
YWlzZSBmbGl0LWNvcmUgZGVwZW5kZW5jeSB0byA8NQp0ZXN0czogaGFuZGxlIG5ldyBkaWN0IGNv
bXBhcmlzb24gb3V0cHV0IGluIHB5dGVzdCA5LjIuMApweXRlc3Q6IHVzZSBob29raW1wbCh0cnls
YXN0PVRydWUpIGluc3RlYWQgb2YgbWFyay50cnlsYXN0ClJld3JpdGUgdGhlIFB5VGVzdCBwbHVn
aW4KLS0tCiAuLi5rZS1vdXRwdXRfMC40LmJiID0+IHB5dGhvbjMtdW5pdHRlc3QtYXV0b21ha2Ut
b3V0cHV0XzAuNS5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEg
ZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24z
LXVuaXR0ZXN0LWF1dG9tYWtlLW91dHB1dF8wLjQuYmIgPT4gcHl0aG9uMy11bml0dGVzdC1hdXRv
bWFrZS1vdXRwdXRfMC41LmJifSAoOTIlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0
b29scy9weXRob24vcHl0aG9uMy11bml0dGVzdC1hdXRvbWFrZS1vdXRwdXRfMC40LmJiIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXVuaXR0ZXN0LWF1dG9tYWtlLW91dHB1
dF8wLjUuYmIKc2ltaWxhcml0eSBpbmRleCA5MiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3B5dGhvbi9weXRob24zLXVuaXR0ZXN0LWF1dG9tYWtlLW91dHB1dF8wLjQuYmIKcmVu
YW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11bml0dGVzdC1hdXRv
bWFrZS1vdXRwdXRfMC41LmJiCmluZGV4IGYxNmNkYTk3YzMuLmFiNDY5YWRiZDYgMTAwNjQ0Ci0t
LSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11bml0dGVzdC1hdXRvbWFr
ZS1vdXRwdXRfMC40LmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My11bml0dGVzdC1hdXRvbWFrZS1vdXRwdXRfMC41LmJiCkBAIC04LDcgKzgsNyBAQCBTUkNfVVJJ
ID0gImdpdDovL2dpdGxhYi5jb20vcm9zc2J1cnRvbi9weXRob24tdW5pdHRlc3QtYXV0b21ha2Ut
b3V0cHV0O3Byb3RvY29sPQogICAgICAgICAgICBmaWxlOi8vMDAwMi1weXByb2plY3QudG9tbC1h
bGxvdy1idWlsZGluZy13aXRoLWZsaXRfY29yZS00LnBhdGNoIFwKICAgICAgICAgICAgIgogCi1T
UkNSRVYgPSAiNGQ2NDMyNGE4OTEwYWQyOGIzMTU3ZjkwMmMzNWYxOWZjYjQ3OWJjMCIKK1NSQ1JF
ViA9ICJiMDQyNzFmZGM1MzZmYjBmZGM4MDAwNzY5MTIzZGJkZGJkOWE3NmNmIgogCiBpbmhlcml0
IHB5dGhvbl9mbGl0X2NvcmUKIAotLSAKMi40Ny4xCgo=

--===============8885839474155520940==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the qemux86_64 sysroot...done.
Removing 1 recipes from the x86-64-v3 sysroot...done.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-bfe2dff1bf200989d314b63afeee24afa35d905f"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:bfe2dff1bf200989d314b63afeee24afa35d905f"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 242 Local 228 Mirrors 0 Missed 14 Current 447 (94% match, 97% complete)
done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 1413 of 1786 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_recipe_qa)
NOTE: Running task 1763 of 1786 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_create_recipe_spdx)
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_recipe_qa: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_recipe_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_recipe_qa unihash changed to 7aa8a24131497aaa16b86b2ef105197154d23302c490e9604acc5f52e683399f
NOTE: Setscene tasks completed
NOTE: Running task 1768 of 1786 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_fetch)
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_fetch: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_fetch: Succeeded
NOTE: Running task 1769 of 1786 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_unpack)
NOTE: Running task 1770 of 1786 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_unpack: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_unpack: Succeeded
NOTE: Running task 1771 of 1786 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_patch)
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_patch: Started
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_patch: Failed
NOTE: Tasks Summary: Attempted 1771 tasks of which 1765 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204053351.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204053351.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_patch
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-unittest-automake-output/0.5/temp/log.do_patch.2278894
Summary: There was 1 ERROR message, returning a non-zero exit code.
ERROR: python3-unittest-automake-output-0.5-r0 do_patch: Applying patch '/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output/0001-pytest-use-hookimpl-trylast-True-instead-of-mark.try.patch' on target directory '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-unittest-automake-output/0.5/sources/python3-unittest-automake-output-0.5'
CmdError('quilt --quiltrc /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-unittest-automake-output/0.5/recipe-sysroot-native/etc/quiltrc push', 1, 'stdout: Applying patch 0001-pytest-use-hookimpl-trylast-True-instead-of-mark.try.patch
patching file src/putao/pytest.py
Hunk #1 FAILED at 17.
1 out of 1 hunk FAILED -- rejects in file src/putao/pytest.py
Patch 0001-pytest-use-hookimpl-trylast-True-instead-of-mark.try.patch can be reverse-applied

stderr: ')
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-unittest-automake-output/0.5/temp/log.do_patch.2278894
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_patch) failed with exit code '1'

--===============8885839474155520940==--

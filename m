Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29193.1797055140106310448
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 21:59:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=U8fcyhiM;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=4a0Ta9Iq;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a268d55933-3f385dd9-9750-4c00-8b1d-130261b772e3-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797055142;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=Vuj9ilZM4129jgOuptBcYzBl6DcwDFddZmZuX2jtmsw=;
	b=U8fcyhiM5NUFYVjHoo8jY9OOoIE9T2Msip6U6jJaEhzCxlYC3ZpR7SaE/xmUMlWz
	scYfCgKditp/MMO9IexT3/m7v3BFjy8oAB0SKMGiaLnlmR6Nv5cHMBvwS8Dd6/bpjU5
	ozxlcS+3jaSdvTVWKkpZ/o2X2AAO6RCsiQKSJvGA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797055142;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=Vuj9ilZM4129jgOuptBcYzBl6DcwDFddZmZuX2jtmsw=;
	b=4a0Ta9IqwTsEXOQxBYxoBI8EYY16s/PmTCto2+WB80m2CRGdoFDitRmZHEC+sRAK
	Z5zpw6l2FCPwp8QlibKwcwxzUPr1qIn2zbPKCbDS9d8GisH/g7IBBREU51ZJoTs6MgB
	Oy1fJ5aURyqzekpx2IiS3eYQRPsGZMwUkk+hk2/Y=
Content-Type: multipart/mixed; boundary="===============7833776067766816116=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] boost-build-native: upgrading to 1.93.0 FAILED
Message-ID: <010101a268d55933-3f385dd9-9750-4c00-8b1d-130261b772e3-000000@us-west-2.amazonses.com>
Date: Sat, 12 Dec 2026 05:59:02 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.12-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 05:59:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252687

--===============7833776067766816116==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *boost-build-native* to *1.93.0* has Failed (devtool error).

Detailed error information:

Running 'devtool upgrade' for recipe boost-build-native failed.
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-beeb3de6b439827fbf74e8636a4dac4879818214"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:beeb3de6b439827fbf74e8636a4dac4879818214"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 0 Local 0 Mirrors 0 Missed 0 Current 0 (0% match, 0% complete)
done.
NOTE: No setscene tasks
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 3 tasks of which 0 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Rebasing devtool onto 257f09ad9c3b1b8f2c69d36088f1d9fd35ab748c
WARNING: Command 'git rebase 257f09ad9c3b1b8f2c69d36088f1d9fd35ab748c' failed:
Auto-merging src/tools/python.jam
CONFLICT (content): Merge conflict in src/tools/python.jam

You will need to resolve conflicts in order to complete the upgrade.
INFO: Using source tree as build directory since that would be the default for this recipe
INFO: Upgraded source extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/sources/boost-build-native
INFO: New recipe is /srv/pokybuild/yocto-worker/auh/build/build/workspace/recipes/boost-build-native/boost-build-native_1.93.0.bb
INFO: Changelog extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/boost-build-native.txt
INFO: Changelog metadata written to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/boost-build-native.json



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============7833776067766816116==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="boost-build-native-changelog.txt"

Merge remote-tracking branch 'bfgroup.b2/release' into develop
Notes for icx-cl change.
Apply Intel compiler new convention
Prefer llvm-ar next to the compiler when AR is configured
Move the not-critical intel-linux cxx out of the core CI set.
Add no-container intel-linux toolset CI testing.
Add change note for PR #627.
Silence a build warning from an expected ls failure
Disable qemu-arch tests for now.
Fix `-ipo` handling for intel-linux oneAPI compile failing for linking.
Merge remote-tracking branch 'bfgroup.b2/release' into develop
Fix incorrectly adding `-m64` or `-m32` for all architectures with clang
toolset. Not all architectures support the variation of address model and clang
no longer ignores the option if not compatible.
Add more to release notes for 5.6.0.
Fix parsing of Windows archive files larger than 2GiB.
Add alpha to the architecture feature
Fix null pointer dereference in make1c() when parents is null
Add python-numpy-include feature
[feature] Autodetect <target-os> from compiler triplet
[fix] clang-linux - generate Windows import libraries when linking shared
libraries
Forward <linkflags> from using msvc toolset options to the linker
Use getexecpath() on OpenBSD to detect the executable path
Avoid warnings about debug sym turning off optimization default.
Fix search for clang-win assembler
Fix obsolete `-ip` option for intel-linux toolset. Replaced with `-ipo`.
Specify the intel-linux variant for bootstrap to work,.
Add Intel oneAPI, icpx, toolset testing.
Some cleanups of the b2 build.
Merge remote-tracking branch 'origin/version/5.5.3'
Fix using ccache with clang-linux toolset
Exclude iphone and appletv from rpath-os fallback rule
Fix stdinfo module name.
Merge remote-tracking branch 'origin/feature/ecostd-instrospect'
Do not link pthread for Android on Python config
Merge remote-tracking branch 'origin/version/5.5.2'
Fix early exit of group tasks.
Fix use of obsolete/deprecated `-single_module` option in darwin/mscOS tooling.
Remove obsolete/extraneous/unsupported files.
Initial/minimal support for EcoStd std-info.
Pick llvm ar when using clang when possible
Use nfs share for freebsd to hopefully get back the results.
Add freebsd portable package.build.
Start 5.6.0

--===============7833776067766816116==--

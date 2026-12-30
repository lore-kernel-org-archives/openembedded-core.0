Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10143.1798607927802877886
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 21:18:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=cr+4Dvaa;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=p98uO3Jd;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a2c562f6c6-81cc2101-d095-4022-96f9-7599b37baf19-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798607927;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=omRjZhXouqhPcuSV8T2E8hrOZE0YtFxeJEciClZf8RQ=;
	b=cr+4DvaaNuzjS1qCVDH9I/UEk8rVDbPMsE7S+kNNjo7T/niCBJ29csuuHgMBg9kK
	yhRJdkPK5PpL6qOuluLcxkJaKfqeRFY/8lMHwIuPMf6xNhipv2K4xTWKKA5WZ9wdhxG
	oEZ58GqBZBFLg0xWNOg0t4INcW8x6t3MTbJZXaT4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798607927;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=omRjZhXouqhPcuSV8T2E8hrOZE0YtFxeJEciClZf8RQ=;
	b=p98uO3JdJvYVeMCZqvIHhwidaPnlBArCfdpkyog5tQ3BJ37s7KsUwg6NBdqj+3nv
	I+uYOdOuGVdZkfYRxcWmnHgkp3dM3mNmzLmayoc67s4YgRzQKKMA9WwJg6IaSknQA+N
	ssaUmajVBol5j+r/NR3JoERGPL104VAnKlXHvRgM=
Content-Type: multipart/mixed; boundary="===============8568954426476379600=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] pkgconf: upgrading to 3.0.12 FAILED
Message-ID: <010101a2c562f6c6-81cc2101-d095-4022-96f9-7599b37baf19-000000@us-west-2.amazonses.com>
Date: Wed, 30 Dec 2026 05:18:46 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.30-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 05:18:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253805

--===============8568954426476379600==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *pkgconf* to *3.0.12* has Failed (devtool error).

Detailed error information:

The following devtool command failed:  upgrade pkgconf -V 3.0.12
NOTE: Reconnecting to bitbake server...
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2018 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the x86_64 sysroot...done.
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
Sstate summary: Wanted 22 Local 22 Mirrors 0 Missed 0 Current 8 (100% match, 100% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 103 tasks of which 100 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 0 seconds
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 965 .bb files complete (0 cached, 965 parsed). 2019 targets, 42 skipped, 0 masked, 0 errors.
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
Sstate summary: Wanted 1 Local 0 Mirrors 0 Missed 1 Current 0 (0% match, 0% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 3 tasks of which 0 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 0 seconds
Adding changed files:   0% |                                   | ETA:  --:--:--
INFO: Creating workspace layer in /srv/pokybuild/yocto-worker/auh/build/build/workspace
INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Fetching https://distfiles.ariadne.space/pkgconf/pkgconf-3.0.12.tar.xz...
ERROR: Execution of 'git add -f -A "t/basic/utf8-pkg-config-path.test" "t/lexer/argv-adjacent-quotes.test" "t/lexer/argv-continuation.test" "t/lexer/argv-empty-quotes.test" "t/lexer/argv-escaped-space.test" "t/lexer/argv-many-empty-arguments.test" "t/lexer/argv-quoted-continuation.test" "t/lexer/argv-quoted-glob.test" "t/lexer/argv-single-quoted-space.test" "t/lexer/argv-trailing-backslash.test" "t/lexer/argv-unterminated-double-quote.test" "t/lexer/argv-whitespace.test" "t/lexer/define-prefix-spaces.test" "t/lexer/fragment-adjacent-expansions.test" "t/lexer/fragment-doubled-dollars.test" "t/lexer/fragment-escaped-dollars.test" "t/lexer/fragment-escaped-spaces.test" "t/lexer/fragment-greedy-and-list.test" "t/lexer/fragment-long-single-quoted-dollars.test" "t/lexer/fragment-nested-path.test" "t/lexer/fragment-nested-quotes.test" "t/lexer/fragment-quoted-expansion.test" "t/lexer/fragment-single-quotes.test" "t/lexer/fragment-trailing-backslash.test" "t/lexer/fragment-unterminated-doubl
 e-quote.test" "t/lexer/fragment-unterminated-single-quote.test" "t/lexer/pcfiledir-flags.test" "t/parser/fragment-linker-options.test" "t/parser/fragment-rpath.test" "t/parser/quoted-pcfiledir.test" "tests/api/test-getopt.c" "tests/api/test-iter.c" "tests/lexer/argv-continuation.pc" "tests/lexer/argv.pc" "tests/lexer/fragment-adjacent-expansions.pc" "tests/lexer/fragment-doubled-dollars.pc" "tests/lexer/fragment-escaped-dollars.pc" "tests/lexer/fragment-escaped-spaces.pc" "tests/lexer/fragment-greedy-and-list.pc" "tests/lexer/fragment-long-single-quoted-dollars.pc" "tests/lexer/fragment-nested-path.pc" "tests/lexer/fragment-nested-quotes.pc" "tests/lexer/fragment-quoted-expansion.pc" "tests/lexer/fragment-trailing-backslash.pc" "tests/lexer/fragment-unterminated-double-quote.pc" "tests/lexer/fragment-unterminated-single-quote.pc" "tests/lib1/fragment-linker-options.pc" "tests/lib1/fragment-rpath.pc" "tests/lib1/fragment-single-quotes.pc" "tests/lib1/pcfiledir-flags.pc" "tests/lib1/q
 uoted-pcfiledir.pc" ""tests/lib1/t\303\253\360\237\230\213st/lib/pkgconfig/utf8.pc"" "Makefile.am" "Makefile.in" "NEWS" "cli/spdxtool/core.c" "cli/spdxtool/serialize.c" "cli/spdxtool/serialize.h" "cli/spdxtool/software.c" "configure" "configure.ac" "libpkgconf/argvsplit.c" "libpkgconf/fragment.c" "libpkgconf/libpkgconf.h" "libpkgconf/tuple.c" "ltmain.sh" "m4/libtool.m4" "m4/ltoptions.m4" "m4/ltsugar.m4" "m4/ltversion.m4" "m4/lt~obsolete.m4" "man/pc.5" "meson.build" "pkg.m4" "pkgconf.manifest.in" "tests/api/test-util.c" "tests/lib1/fragment-quoting-5.pc" "tests/lib1/fragment-quoting.pc" "tests/test-runner.c"' failed with exit code 128:
fatal: pathspec 'tests/lib1/t303253360237230213st/lib/pkgconfig/utf8.pc' did not match any files



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============8568954426476379600==--

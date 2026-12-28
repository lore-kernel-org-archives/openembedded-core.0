Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25057.1798435349053594737
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 21:22:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=FyVl6oRY;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=ufpesPpk;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a2bb199f4f-e428f135-d99a-4e88-b8fa-dd710bed2be9-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798435348;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=PBNpruMJYA61eaaA8TZC9mrBqv71S9WaR03h5shsJBM=;
	b=FyVl6oRYoUkCYsUlWm+owzyphFIjn6VB+xAQxpo6Hgd4/pyZ8Sl2kRd6fomvbbUd
	TQWXyGVxC0pZ41VXHSlIoDrTO8ANmwnziB/FJ+cpwh0ICHZ1fCYskn40wDwOhJ6g8Wb
	+ZlySKH/1KvAJ83wOwGS4zQ+++ZPCNi/8zF7LzH4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798435348;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=PBNpruMJYA61eaaA8TZC9mrBqv71S9WaR03h5shsJBM=;
	b=ufpesPpkIv6/psPDtth8iscEfvyk0IEr4ZjDs1tD2Rq6OxkWciBSQDXr76Ax2ToS
	hldmWHKt01HAHZtjr46l9Pj/mHlm5nQutj6/KCeYC2ZZ/dEockzHHz2bjXvGFeWaT5w
	Vb0JlyyDaFNKZHb0RLM2+tUQlhRxqUnm9KGyuqEM=
Content-Type: multipart/mixed; boundary="===============7274262008150155254=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] mtools: upgrading to 4.0.51 FAILED
Message-ID: <010101a2bb199f4f-e428f135-d99a-4e88-b8fa-dd710bed2be9-000000@us-west-2.amazonses.com>
Date: Mon, 28 Dec 2026 05:22:28 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.28-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 05:22:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253728

--===============7274262008150155254==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *mtools* to *4.0.51* has Failed (devtool error).

Detailed error information:

Running 'devtool upgrade' for recipe mtools failed.
NOTE: Reconnecting to bitbake server...
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2018 targets, 42 skipped, 0 masked, 0 errors.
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
Sstate summary: Wanted 11 Local 11 Mirrors 0 Missed 0 Current 22 (100% match, 100% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 113 tasks of which 110 didn't need to be rerun and all succeeded.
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
Sstate summary: Wanted 10 Local 9 Mirrors 0 Missed 1 Current 18 (90% match, 96% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 93 tasks of which 90 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 0 seconds
Adding changed files:   0% |                                   | ETA:  --:--:--
Adding changed files:   0% |                                   | ETA:  --:--:--
Adding changed files: 100% |####################################| Time: 0:00:00
INFO: Creating workspace layer in /srv/pokybuild/yocto-worker/auh/build/build/workspace
INFO: Extracting current version source...
INFO: SRC_URI contains some conditional appends/prepends - will create branches to represent these
INFO: Extracting upgraded version source...
INFO: Fetching https://ftpmirror.gnu.org//mtools/mtools-4.0.51.tar.bz2...
INFO: Rebasing devtool onto 1dbb8fc3fba0bc7ddc163129d5548a4d691984d2
INFO: Rebasing devtool-override-class-native onto 1dbb8fc3fba0bc7ddc163129d5548a4d691984d2
WARNING: Command 'git rebase 1dbb8fc3fba0bc7ddc163129d5548a4d691984d2' failed:
Auto-merging config.c
CONFLICT (content): Merge conflict in config.c

You will need to resolve conflicts in order to complete the upgrade.
INFO: Upgraded source extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/sources/mtools
INFO: New recipe is /srv/pokybuild/yocto-worker/auh/build/build/workspace/recipes/mtools/mtools_4.0.51.bb
INFO: Changelog extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/mtools.txt
INFO: Changelog metadata written to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/mtools.json



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============7274262008150155254==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="mtools-changelog.txt"

mtools (4.0.51) stable; urgency=low
 -- Alain Knaff <alain@knaff.lu>  Sun, 27 Dec 2026 19:16:54 +0100

--===============7274262008150155254==--

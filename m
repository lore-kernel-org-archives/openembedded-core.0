Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3176.1796407238320736170
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=e0GqxqJg;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Pn583Ulw;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a242375f3d-ef1d429f-3343-4a33-bb6f-9564b0119a74-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407254;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=D9IOk6903J7edbigwECHs6Ggaa/dcTdyZiKjuO9so68=;
	b=e0GqxqJgbU/5TmyVJ1Z6bkouTosQ03AKbyghL79SolD5bXreZrp6yXRzBAADlU4P
	mOTrbNNfXisadC5AL7LnzELC5BIft2Xli3UBz5wbx8FxG5Izqw612jnp3kGLHheZ3BB
	ai/oTWlN9xoYmu3IrHtRlP3ejwRrO5cj5zHVQ9zI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407254;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=D9IOk6903J7edbigwECHs6Ggaa/dcTdyZiKjuO9so68=;
	b=Pn583UlwoAyeqfLK2EYACr60+sDgw2AKTQU8fFS6+lxsUywec+FT6NuVS0DNqf2L
	ynh8Pamxizb9G+NtknDAlE/4RdvDD8Oz01iaFyL/wK8L7yHRK7luy6lcJAirj3tTQMh
	d5XZfvM7l+SV2g+0rG2m4Z8WczSNJautHYWWIXtY=
Content-Type: multipart/mixed; boundary="===============3675677818097702956=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Anders Heimer <anders.heimer@est.tech>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] ca-certificates: upgrading to 20261130 FAILED
Message-ID: <010101a242375f3d-ef1d429f-3343-4a33-bb6f-9564b0119a74-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:54 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252082

--===============3675677818097702956==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *ca-certificates* to *20261130* has Failed (devtool error).

Detailed error information:

Running 'devtool upgrade' for recipe ca-certificates failed.
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the x86_64 sysroot...done.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-5a853835175f4074b393477a919ccc691f6a1d01"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:5a853835175f4074b393477a919ccc691f6a1d01"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 10 Local 10 Mirrors 0 Missed 0 Current 20 (100% match, 100% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 103 tasks of which 100 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 965 .bb files complete (0 cached, 965 parsed). 2022 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-5a853835175f4074b393477a919ccc691f6a1d01"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:5a853835175f4074b393477a919ccc691f6a1d01"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 1 Local 0 Mirrors 0 Missed 1 Current 0 (0% match, 0% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 3 tasks of which 0 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
Adding changed files:   0% |                                   | ETA:  --:--:--
Adding changed files:   0% |                                   | ETA:  --:--:--
Adding changed files: 100% |####################################| Time: 0:00:00
INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Fetching http://deb.debian.org/debian/pool/main/c/ca-certificates/ca-certificates_20261130.tar.xz...
INFO: Rebasing devtool onto 93483c8cfdf89de5089df62e72480e87e3c6a9fc
WARNING: Command 'git rebase 93483c8cfdf89de5089df62e72480e87e3c6a9fc' failed:
Auto-merging sbin/update-ca-certificates
CONFLICT (content): Merge conflict in sbin/update-ca-certificates

You will need to resolve conflicts in order to complete the upgrade.
INFO: Using source tree as build directory since that would be the default for this recipe
INFO: Upgraded source extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/sources/ca-certificates
INFO: New recipe is /srv/pokybuild/yocto-worker/auh/build/build/workspace/recipes/ca-certificates/ca-certificates_20261130.bb
INFO: Changelog extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/ca-certificates.txt
INFO: Changelog metadata written to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/ca-certificates.json



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============3675677818097702956==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="ca-certificates-changelog.txt"

ca-certificates (20261130) unstable; urgency=medium
  [ Andreas Beckmann ]
  [ Julien Cristau ]
 -- Julien Cristau <jcristau@debian.org>  Mon, 30 Nov 2026 12:24:49 +0100

--===============3675677818097702956==--

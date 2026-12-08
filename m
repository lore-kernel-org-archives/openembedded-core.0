Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6562.1796711198085658698
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:26:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=FxGQRZOO;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=paLK0E9b;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a254552a8a-e412d026-da41-4d26-a10d-0f139d02e683-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796711197;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=EoOJdgWWun8T/aRcOgu0Jvg0xiNqFOaLe9AFjixOEws=;
	b=FxGQRZOO6KD/jJV4U6R0Vs+tmhPQcLxi9d/pyz8S091Avcp+NzgHbXbVjzxwDKDY
	AvPhdqoKe89OymZI2C1gDVcIyf+8I/sX8ZauWls6gMdkirJdv1K4hehpb1w5qjTOb+0
	X/Rjb7rewdCSEgV+uuNlB1FE9Z96X4rwLK1jQSiY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796711197;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=EoOJdgWWun8T/aRcOgu0Jvg0xiNqFOaLe9AFjixOEws=;
	b=paLK0E9bff3db5qG5gpRswLcCxULxh8l05/588odG8UoR4pzLHDHWkkjUEp6yQ9J
	eUVToUCwx6R+/qApd3JQWNUHmku4hkRlxEuVih7l9I635K5HhCQKFZVk/nWCnNWwhYA
	UThwqPcG5TjIxILfF0BKLTrQ90pHYFyi3JOTwqAU=
Content-Type: multipart/mixed; boundary="===============6531284538370964313=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] vte: upgrading to 0.84.3 FAILED
Message-ID: <010101a254552a8a-e412d026-da41-4d26-a10d-0f139d02e683-000000@us-west-2.amazonses.com>
Date: Tue, 8 Dec 2026 06:26:37 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.08-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 06:26:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252236

--===============6531284538370964313==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *vte* to *0.84.3* has Failed (devtool error).

Detailed error information:

The following devtool command failed:  upgrade vte -V 0.84.3
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2020 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-80bc990d802ed598a89d898ff1c53bd52bbf6b75"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:80bc990d802ed598a89d898ff1c53bd52bbf6b75"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 10 Local 10 Mirrors 0 Missed 0 Current 20 (100% match, 100% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 103 tasks of which 100 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261208062615.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261208062615.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

INFO: Extracting current version source...
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/vte/0.84.1/devtooltmp-5anbqt_b/temp/log.do_patch.2582340
ERROR: Extracting source for vte failed


Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============6531284538370964313==--

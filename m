Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2152.1796365637092072240
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:27:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Cb6gqm1L;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Jqyq5FZN;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a23fbc5261-c02b7935-7711-42e1-bd05-25e67e3efc42-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796365636;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=VJHOhD0X+bhrD8IGKoHRr4zN9+Q9PjIq6ij+aSLkb20=;
	b=Cb6gqm1LQNlz+3qRRz4WazpStpjj74b34J31OGg0JJuZ5TMrMX36pa46jwl3RjXE
	s40wV28Tl5uUX6IAtLlVp5Ki0uapfC673xczbTkGW0pwygyiXeBE2JmBef8eP1e/Rxl
	0yqXwB0ru7vtQpq/fGdGxTs6QdfkVM50b9qBvG8g=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796365636;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=VJHOhD0X+bhrD8IGKoHRr4zN9+Q9PjIq6ij+aSLkb20=;
	b=Jqyq5FZN6AFVHoiZXjE4ZIO0aJ4cUMlyqMXIaprdPIWFKeMAppzqjlTQpFeT1UvL
	VlzlBluryB3IjN/0aZEDUPFb5FSBeqENb8Smg8MNb2NRRR9fHdj68Ez37Hsbv+imcsN
	7nD5pJXl3/tjSYuN/0fx0swshk9TA37MqRzuvSWo=
Content-Type: multipart/mixed; boundary="===============7939069258983487605=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Abinav Parupudi <abinav.parupudi@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] cdrtools-native: upgrading to 3.02a09 FAILED
Message-ID: <010101a23fbc5261-c02b7935-7711-42e1-bd05-25e67e3efc42-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 06:27:16 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:27:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251921

--===============7939069258983487605==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *cdrtools-native* to *3.02a09* has Failed (devtool error).

Detailed error information:

The following devtool command failed:  upgrade cdrtools-native -V 3.02a09
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-bb283561492cbdf093baac01226e204a2c5ed59e"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:bb283561492cbdf093baac01226e204a2c5ed59e"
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
DISTRO_VERSION       = "6.1.99+snapshot-bb283561492cbdf093baac01226e204a2c5ed59e"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:bb283561492cbdf093baac01226e204a2c5ed59e"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 1 Local 0 Mirrors 0 Missed 1 Current 0 (0% match, 0% complete)
done.
NOTE: Executing Tasks
WARNING: Failed to fetch URL https://downloads.sourceforge.net/project/cdrtools/cdrtools-3.02a09.tar.bz2, attempting MIRRORS if available
NOTE: Tasks Summary: Attempted 2 tasks of which 0 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204051736.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204051736.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Fetching https://downloads.sourceforge.net/project/cdrtools/cdrtools-3.02a09.tar.bz2...
ERROR: Fetcher failure: Fetch command ['wget', '--tries=2', '--timeout=100', '--output-document=/srv/pokybuild/yocto-worker/auh/build/build/downloads/cdrtools-3.02a09.tar.bz2.tmp', '--continue', '--directory-prefix=/srv/pokybuild/yocto-worker/auh/build/build/downloads', 'https://downloads.sourceforge.net/project/cdrtools/cdrtools-3.02a09.tar.bz2', '--progress=dot', '--verbose'] failed with exit code 8, see logfile for output
ERROR: Bitbake Fetcher Error: FetchError('Unable to fetch URL from any source.', 'https://downloads.sourceforge.net/project/cdrtools/cdrtools-3.02a09.tar.bz2')
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/recipetool-cdrmbzvy/work/temp/log.do_fetch.2032882
ERROR: Failed to fetch URL https://downloads.sourceforge.net/project/cdrtools/cdrtools-3.02a09.tar.bz2


Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============7939069258983487605==--

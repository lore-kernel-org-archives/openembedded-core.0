Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3059.1796407240711017781
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ZKT3aMhf;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=NsEcvRQ+;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a242372851-080e1713-630e-4c2d-8199-4436145dfcf9-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407240;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=UbrvSohweoNiiRbUOUJzMhhDT4Ti4VP91CzAJhb9TzQ=;
	b=ZKT3aMhfYAR3Ia6L4AGm3MSf+UpD8Sn0T6723lVYYuJ/w3xJL0+KMp6TDbK3TFSJ
	ZrF6ASZh2nzTcNSC+ZiqLdKKQwA4j9WSI9xkgGCx9fjer5tPp50Bs2lfuT+NEHPpITk
	6QyjuWwJjdEDpO2hANoXGe7qbuvzBgwmZsRWkEQE=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407240;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=UbrvSohweoNiiRbUOUJzMhhDT4Ti4VP91CzAJhb9TzQ=;
	b=NsEcvRQ+88pj0ZLGGKdyKHIfFTKBD4s7hkSJSTkyH6S5oWtw6fyp1SkFF/Au+Ttd
	KHu02HtTpe1m6Xi5Wj7TEn7sUMg8G7CtbO0SdnPrD3n3ZQneEDtuEkuOsuUJvIuXmB5
	wDeIN4wXFlwhVTBXvacMbkbzLAYgdt9HDjb6Bp7w=
Content-Type: multipart/mixed; boundary="===============5969710614939409790=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Abinav Parupudi <abinav.parupudi@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] cdrtools-native: upgrading to 3.02a09 FAILED
Message-ID: <010101a242372851-080e1713-630e-4c2d-8199-4436145dfcf9-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:40 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252031

--===============5969710614939409790==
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
DISTRO_VERSION       = "6.1.99+snapshot-87c9cfa528b9cc6eac8b9c9ec39fbfea56ccd51a"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:87c9cfa528b9cc6eac8b9c9ec39fbfea56ccd51a"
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
DISTRO_VERSION       = "6.1.99+snapshot-87c9cfa528b9cc6eac8b9c9ec39fbfea56ccd51a"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:87c9cfa528b9cc6eac8b9c9ec39fbfea56ccd51a"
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
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204132106.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204132106.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Fetching https://downloads.sourceforge.net/project/cdrtools/cdrtools-3.02a09.tar.bz2...
ERROR: Fetcher failure: Fetch command ['wget', '--tries=2', '--timeout=100', '--output-document=/srv/pokybuild/yocto-worker/auh/build/build/downloads/cdrtools-3.02a09.tar.bz2.tmp', '--continue', '--directory-prefix=/srv/pokybuild/yocto-worker/auh/build/build/downloads', 'https://downloads.sourceforge.net/project/cdrtools/cdrtools-3.02a09.tar.bz2', '--progress=dot', '--verbose'] failed with exit code 8, see logfile for output
ERROR: Bitbake Fetcher Error: FetchError('Unable to fetch URL from any source.', 'https://downloads.sourceforge.net/project/cdrtools/cdrtools-3.02a09.tar.bz2')
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/recipetool-ydrjr48o/work/temp/log.do_fetch.949607
ERROR: Failed to fetch URL https://downloads.sourceforge.net/project/cdrtools/cdrtools-3.02a09.tar.bz2


Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============5969710614939409790==--

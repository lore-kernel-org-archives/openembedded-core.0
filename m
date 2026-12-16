Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5379.1797404084318191122
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ut221w62;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=1u1q4u2p;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a27da1c5bc-c41c5f4f-f853-431f-9051-97467b2d437e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404083;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=Uz9NcHZMG/w8SoyE3sIMfqfGTtNB/CqX/RGa3myFn7M=;
	b=ut221w62ZiNV4gVb1LWGULr2EmfzeMSIyXvki20v4sYdt4+C0P4MCr98r5s2WHlH
	zVeI5M9DY+PdCF7rNRiJFfQn1oW2+5V1hOVS8g5HS8rNb08TgrG7dkaEty7TuVdFU18
	L108vocec4Dz9YR6hzZsFvxx6puhSy9vc0/dTOyY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404083;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=Uz9NcHZMG/w8SoyE3sIMfqfGTtNB/CqX/RGa3myFn7M=;
	b=1u1q4u2pkPqqyiV+AR+8NM/LprF0vc6+991fsFVbDDvoYSdS9S/nXm2OTGV9kp2r
	CA19tcYq9uCcO12AXuRFc4K7jz+P4ZJ5UnUUVSZI0lnhWAU+J+fjTXBjGQLGp2dvCXv
	3tgqmobd4/x45/dsdkIT7xoahvGrQEyAREc7TAEI=
Content-Type: multipart/mixed; boundary="===============6032656102073182937=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] vulkan-loader: upgrading to 1.4.370.0 FAILED
Message-ID: <010101a27da1c5bc-c41c5f4f-f853-431f-9051-97467b2d437e-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253051

--===============6032656102073182937==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *vulkan-loader* to *1.4.370.0* has Failed (devtool error).

Detailed error information:

The following devtool command failed:  upgrade vulkan-loader -V 1.4.370.0 -S 664d675319b3b59671709f9af46563ac65a51e6b
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2019 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-b0735a880a7824e861d52f82bd8178ab347cf55c"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:b0735a880a7824e861d52f82bd8178ab347cf55c"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 10 Local 10 Mirrors 0 Missed 0 Current 20 (100% match, 100% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 103 tasks of which 100 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

INFO: Extracting current version source...
INFO: Extracting upgraded version source...
ERROR: Revision 664d675319b3b59671709f9af46563ac65a51e6b was found on multiple branches: 
  stabilized_release_2026_11
  vulkan-sdk-1.4.370
Please provide the correct branch in the devtool command with "--srcbranch" or "-B" option.


Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============6032656102073182937==--

Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5476.1796105137074369578
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:05:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=VTXghVjE;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=INtVQynz;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a23035683e-e0bbad4f-e8c6-414b-9f80-ab926f675991-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796105136;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=DeQfRqvXftU1gEY2k96I3faIuGGUBEn9WjDYX2rexMg=;
	b=VTXghVjEkTk8NPnjEl7guRxFmyJof+keY8gDz7WDnDmSHiqnRDraxMqJeNSWQPqt
	Py7mpyWYzZGGorgX3RRLWgN+E9SBqk104M+walLXD39eDi3FIT89ufFaIkMoPwR+Uay
	TOasCBJlhXr7aUScnHlYBRZ6nfuQPBEdBSifyjkc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796105136;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=DeQfRqvXftU1gEY2k96I3faIuGGUBEn9WjDYX2rexMg=;
	b=INtVQynzt2Fqpdy4txfCEMs+xpNzg91DrWaqqg5WW7OJSNF/gxJvk3F/yvlugcfO
	eyd4IRzcGi6xPE/o9b7lK8d/gpWtiqDl2E8JWWodS3COE4ph+SzQ7V626/zZpXP4HGw
	tVFQa007M6aGsYd5lSE1D7hHvNzERsoqCFcJ4KGc=
Content-Type: multipart/mixed; boundary="===============2394067402562806864=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Anders Heimer <anders.heimer@est.tech>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] ca-certificates: upgrading to 20261130 FAILED
Message-ID: <010101a23035683e-e0bbad4f-e8c6-414b-9f80-ab926f675991-000000@us-west-2.amazonses.com>
Date: Tue, 1 Dec 2026 06:05:36 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 06:05:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251684

--===============2394067402562806864==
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
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2014 targets, 43 skipped, 0 masked, 0 errors.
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
DISTRO_VERSION       = "6.1.99+snapshot-0fbd7eb971959f6394ae3d564298abc29647ea00"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:0fbd7eb971959f6394ae3d564298abc29647ea00"
meta-yocto-bsp       
meta-poky            = "master:6ee74fbbe3a36dabb7f8f85ee10691eaf8aa3252"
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
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2015 targets, 43 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-0fbd7eb971959f6394ae3d564298abc29647ea00"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:0fbd7eb971959f6394ae3d564298abc29647ea00"
meta-yocto-bsp       
meta-poky            = "master:6ee74fbbe3a36dabb7f8f85ee10691eaf8aa3252"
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
INFO: Rebasing devtool onto 4b867fbec2817f05a5a0e8df8c85985211afbf5f
WARNING: Command 'git rebase 4b867fbec2817f05a5a0e8df8c85985211afbf5f' failed:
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
--===============2394067402562806864==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="ca-certificates-changelog.txt"

ca-certificates (20261130) unstable; urgency=medium
  [ Andreas Beckmann ]
  [ Julien Cristau ]
 -- Julien Cristau <jcristau@debian.org>  Mon, 30 Nov 2026 12:24:49 +0100

--===============2394067402562806864==--

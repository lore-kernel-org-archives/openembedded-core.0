Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5351.1798782557874277438
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 21:49:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=E1ZoqBj1;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=eQGWlsRQ;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a2cfcb9aad-0b7973cd-5915-4567-8766-ac20f38d9690-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798782557;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=PfdyxhMRi5bl6ARb3I/IdrzU1hWA4YAT4sYSLgWd4Kg=;
	b=E1ZoqBj1uaJco/5S2FLbjr/k+aPzW0BeKO42dermXu6IZeVqNGY9Zusg3IoMO2oq
	wYe2VvQF4aL1lkQ6xFVFKSU25tjFOtEgQuHlItbAYrjRwAlsfYqLLfNeHKGAEs3RVfl
	SN/uuxbJc7u0XhQNPionL/JEjqFSetMUIg5r2QG0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798782557;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=PfdyxhMRi5bl6ARb3I/IdrzU1hWA4YAT4sYSLgWd4Kg=;
	b=eQGWlsRQv5EDIo/Vmq1fSh+OTmPnjflidBkHHzWhlZpQLJF1LddCbbzEJyZjFJWO
	33Ua7GNZMukAgMB7oqPqjDWQbmVuVP5ZcbNoVoWeJZ0PxlaH8YgklCA/slu0+khrC1I
	Fz7zupigetd0voxfLg/ka9Pf2plyQOWWSFWOI/Gw=
Content-Type: multipart/mixed; boundary="===============9039053874680473874=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] cargo-c: upgrading to 0.10.29+cargo-0.102.0 FAILED
Message-ID: <010101a2cfcb9aad-0b7973cd-5915-4567-8766-ac20f38d9690-000000@us-west-2.amazonses.com>
Date: Fri, 1 Jan 2027 05:49:16 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 05:49:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253897

--===============9039053874680473874==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *cargo-c* to *0.10.29+cargo-0.102.0* has Failed (devtool error).

Detailed error information:

The following devtool command failed:  upgrade cargo-c -V 0.10.29+cargo-0.102.0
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
DISTRO_VERSION       = "6.1.99+snapshot-ad9f61515e64f95cf80501ec9dd8105fa22271e1"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:ad9f61515e64f95cf80501ec9dd8105fa22271e1"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 10 Local 10 Mirrors 0 Missed 0 Current 20 (100% match, 100% complete)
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
DISTRO_VERSION       = "6.1.99+snapshot-ad9f61515e64f95cf80501ec9dd8105fa22271e1"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:ad9f61515e64f95cf80501ec9dd8105fa22271e1"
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
Adding changed files:   0% |                                   | ETA:  --:--:--
Adding changed files:   0% |                                    | ETA:  0:00:28
Adding changed files:   0% |                                    | ETA:  0:00:20
Adding changed files:   1% |                                    | ETA:  0:00:17
Adding changed files:   1% |                                    | ETA:  0:00:16
Adding changed files:   2% |                                    | ETA:  0:00:15
Adding changed files:   2% |                                    | ETA:  0:00:15
Adding changed files:   2% |#                                   | ETA:  0:00:14
Adding changed files:   3% |#                                   | ETA:  0:00:14
Adding changed files:   3% |#                                   | ETA:  0:00:14
Adding changed files:   4% |#                                   | ETA:  0:00:13
Adding changed files:   4% |#                                   | ETA:  0:00:13
Adding changed files:   5% |#                                   | ETA:  0:00:13
Adding changed files:   5% |#                                   | ETA:  0:00:13
Adding changed files:   5% |##                                  | ETA:  0:00:13
Adding changed files:   6% |##                                  | ETA:  0:00:12
Adding changed files:   6% |##                                  | ETA:  0:00:12
Adding changed files:   7% |##                                  | ETA:  0:00:12
Adding changed files:   7% |##                                  | ETA:  0:00:12
Adding changed files:   8% |##                                  | ETA:  0:00:12
Adding changed files:   8% |###                                 | ETA:  0:00:12
Adding changed files:   8% |###                                 | ETA:  0:00:12
Adding changed files:   9% |###                                 | ETA:  0:00:12
Adding changed files:   9% |###                                 | ETA:  0:00:12
Adding changed files:  10% |###                                 | ETA:  0:00:12
Adding changed files:  10% |###                                 | ETA:  0:00:11
Adding changed files:  11% |###                                 | ETA:  0:00:11
Adding changed files:  11% |####                                | ETA:  0:00:11
Adding changed files:  11% |####                                | ETA:  0:00:11
Adding changed files:  12% |####                                | ETA:  0:00:11
Adding changed files:  12% |####                                | ETA:  0:00:11
Adding changed files:  13% |####                                | ETA:  0:00:11
Adding changed files:  13% |####                                | ETA:  0:00:11
Adding changed files:  13% |#####                               | ETA:  0:00:11
Adding changed files:  14% |#####                               | ETA:  0:00:11
Adding changed files:  14% |#####                               | ETA:  0:00:11
Adding changed files:  15% |#####                               | ETA:  0:00:11
Adding changed files:  15% |#####                               | ETA:  0:00:11
Adding changed files:  16% |#####                               | ETA:  0:00:10
Adding changed files:  16% |#####                               | ETA:  0:00:10
Adding changed files:  16% |######                              | ETA:  0:00:10
Adding changed files:  17% |######                              | ETA:  0:00:10
Adding changed files:  17% |######                              | ETA:  0:00:10
Adding changed files:  18% |######                              | ETA:  0:00:10
Adding changed files:  18% |######                              | ETA:  0:00:10
Adding changed files:  19% |######                              | ETA:  0:00:10
Adding changed files:  19% |#######                             | ETA:  0:00:10
Adding changed files:  19% |#######                             | ETA:  0:00:10
Adding changed files:  20% |#######                             | ETA:  0:00:10
Adding changed files:  20% |#######                             | ETA:  0:00:10
Adding changed files:  21% |#######                             | ETA:  0:00:10
Adding changed files:  21% |#######                             | ETA:  0:00:10
Adding changed files:  22% |#######                             | ETA:  0:00:09
Adding changed files:  22% |########                            | ETA:  0:00:09
Adding changed files:  22% |########                            | ETA:  0:00:09
Adding changed files:  23% |########                            | ETA:  0:00:09
Adding changed files:  23% |########                            | ETA:  0:00:09
Adding changed files:  24% |########                            | ETA:  0:00:09
Adding changed files:  24% |########                            | ETA:  0:00:09
Adding changed files:  24% |########                            | ETA:  0:00:09
Adding changed files:  25% |#########                           | ETA:  0:00:09
Adding changed files:  25% |#########                           | ETA:  0:00:09
Adding changed files:  26% |#########                           | ETA:  0:00:09
Adding changed files:  26% |#########                           | ETA:  0:00:09
Adding changed files:  27% |#########                           | ETA:  0:00:09
Adding changed files:  27% |#########                           | ETA:  0:00:09
Adding changed files:  27% |##########                          | ETA:  0:00:09
Adding changed files:  28% |##########                          | ETA:  0:00:09
Adding changed files:  28% |##########                          | ETA:  0:00:08
Adding changed files:  29% |##########                          | ETA:  0:00:08
Adding changed files:  29% |##########                          | ETA:  0:00:08
Adding changed files:  30% |##########                          | ETA:  0:00:08
Adding changed files:  30% |##########                          | ETA:  0:00:08
Adding changed files:  30% |###########                         | ETA:  0:00:08
Adding changed files:  31% |###########                         | ETA:  0:00:08
Adding changed files:  31% |###########                         | ETA:  0:00:08
Adding changed files:  32% |###########                         | ETA:  0:00:08
Adding changed files:  32% |###########                         | ETA:  0:00:08
Adding changed files:  33% |###########                         | ETA:  0:00:08
Adding changed files:  33% |############                        | ETA:  0:00:08
Adding changed files:  33% |############                        | ETA:  0:00:08
Adding changed files:  34% |############                        | ETA:  0:00:08
Adding changed files:  34% |############                        | ETA:  0:00:08
Adding changed files:  35% |############                        | ETA:  0:00:08
Adding changed files:  35% |############                        | ETA:  0:00:07
Adding changed files:  35% |############                        | ETA:  0:00:07
Adding changed files:  36% |#############                       | ETA:  0:00:07
Adding changed files:  36% |#############                       | ETA:  0:00:07
Adding changed files:  37% |#############                       | ETA:  0:00:07
Adding changed files:  37% |#############                       | ETA:  0:00:07
Adding changed files:  38% |#############                       | ETA:  0:00:07
Adding changed files:  38% |#############                       | ETA:  0:00:07
Adding changed files:  38% |##############                      | ETA:  0:00:07
Adding changed files:  39% |##############                      | ETA:  0:00:07
Adding changed files:  39% |##############                      | ETA:  0:00:07
Adding changed files:  40% |##############                      | ETA:  0:00:07
Adding changed files:  40% |##############                      | ETA:  0:00:07
Adding changed files:  41% |##############                      | ETA:  0:00:07
Adding changed files:  41% |##############                      | ETA:  0:00:07
Adding changed files:  41% |###############                     | ETA:  0:00:07
Adding changed files:  42% |###############                     | ETA:  0:00:07
Adding changed files:  42% |###############                     | ETA:  0:00:06
Adding changed files:  43% |###############                     | ETA:  0:00:06
Adding changed files:  43% |###############                     | ETA:  0:00:06
Adding changed files:  44% |###############                     | ETA:  0:00:06
Adding changed files:  44% |################                    | ETA:  0:00:06
Adding changed files:  44% |################                    | ETA:  0:00:06
Adding changed files:  45% |################                    | ETA:  0:00:06
Adding changed files:  45% |################                    | ETA:  0:00:06
Adding changed files:  46% |################                    | ETA:  0:00:06
Adding changed files:  46% |################                    | ETA:  0:00:06
Adding changed files:  47% |################                    | ETA:  0:00:06
Adding changed files:  47% |#################                   | ETA:  0:00:06
Adding changed files:  47% |#################                   | ETA:  0:00:06
Adding changed files:  48% |#################                   | ETA:  0:00:06
Adding changed files:  48% |#################                   | ETA:  0:00:06
Adding changed files:  49% |#################                   | ETA:  0:00:06
Adding changed files:  49% |#################                   | ETA:  0:00:06
Adding changed files:  49% |#################                   | ETA:  0:00:05
Adding changed files:  50% |##################                  | ETA:  0:00:05
Adding changed files:  50% |##################                  | ETA:  0:00:05
Adding changed files:  51% |##################                  | ETA:  0:00:05
Adding changed files:  51% |##################                  | ETA:  0:00:05
Adding changed files:  52% |##################                  | ETA:  0:00:05
Adding changed files:  52% |##################                  | ETA:  0:00:05
Adding changed files:  52% |###################                 | ETA:  0:00:05
Adding changed files:  53% |###################                 | ETA:  0:00:05
Adding changed files:  53% |###################                 | ETA:  0:00:05
Adding changed files:  54% |###################                 | ETA:  0:00:05
Adding changed files:  54% |###################                 | ETA:  0:00:05
Adding changed files:  55% |###################                 | ETA:  0:00:05
Adding changed files:  55% |###################                 | ETA:  0:00:05
Adding changed files:  55% |####################                | ETA:  0:00:05
Adding changed files:  56% |####################                | ETA:  0:00:05
Adding changed files:  56% |####################                | ETA:  0:00:05
Adding changed files:  57% |####################                | ETA:  0:00:05
Adding changed files:  57% |####################                | ETA:  0:00:05
Adding changed files:  58% |####################                | ETA:  0:00:04
Adding changed files:  58% |#####################               | ETA:  0:00:04
Adding changed files:  58% |#####################               | ETA:  0:00:04
Adding changed files:  59% |#####################               | ETA:  0:00:04
Adding changed files:  59% |#####################               | ETA:  0:00:04
Adding changed files:  60% |#####################               | ETA:  0:00:04
Adding changed files:  60% |#####################               | ETA:  0:00:04
Adding changed files:  60% |#####################               | ETA:  0:00:04
Adding changed files:  61% |######################              | ETA:  0:00:04
Adding changed files:  61% |######################              | ETA:  0:00:04
Adding changed files:  62% |######################              | ETA:  0:00:04
Adding changed files:  62% |######################              | ETA:  0:00:04
Adding changed files:  63% |######################              | ETA:  0:00:04
Adding changed files:  63% |######################              | ETA:  0:00:04
Adding changed files:  63% |#######################             | ETA:  0:00:04
Adding changed files:  64% |#######################             | ETA:  0:00:04
Adding changed files:  64% |#######################             | ETA:  0:00:04
Adding changed files:  65% |#######################             | ETA:  0:00:04
Adding changed files:  65% |#######################             | ETA:  0:00:03
Adding changed files:  66% |#######################             | ETA:  0:00:03
Adding changed files:  66% |#######################             | ETA:  0:00:03
Adding changed files:  66% |########################            | ETA:  0:00:03
Adding changed files:  67% |########################            | ETA:  0:00:03
Adding changed files:  67% |########################            | ETA:  0:00:03
Adding changed files:  68% |########################            | ETA:  0:00:03
Adding changed files:  68% |########################            | ETA:  0:00:03
Adding changed files:  69% |########################            | ETA:  0:00:03
Adding changed files:  69% |#########################           | ETA:  0:00:03
Adding changed files:  69% |#########################           | ETA:  0:00:03
Adding changed files:  70% |#########################           | ETA:  0:00:03
Adding changed files:  70% |#########################           | ETA:  0:00:03
Adding changed files:  71% |#########################           | ETA:  0:00:03
Adding changed files:  71% |#########################           | ETA:  0:00:03
Adding changed files:  71% |#########################           | ETA:  0:00:03
Adding changed files:  72% |##########################          | ETA:  0:00:03
Adding changed files:  72% |##########################          | ETA:  0:00:03
Adding changed files:  73% |##########################          | ETA:  0:00:03
Adding changed files:  73% |##########################          | ETA:  0:00:02
Adding changed files:  74% |##########################          | ETA:  0:00:02
Adding changed files:  74% |##########################          | ETA:  0:00:02
Adding changed files:  74% |##########################          | ETA:  0:00:02
Adding changed files:  75% |###########################         | ETA:  0:00:02
Adding changed files:  75% |###########################         | ETA:  0:00:02
Adding changed files:  76% |###########################         | ETA:  0:00:02
Adding changed files:  76% |###########################         | ETA:  0:00:02
Adding changed files:  77% |###########################         | ETA:  0:00:02
Adding changed files:  77% |###########################         | ETA:  0:00:02
Adding changed files:  77% |############################        | ETA:  0:00:02
Adding changed files:  78% |############################        | ETA:  0:00:02
Adding changed files:  78% |############################        | ETA:  0:00:02
Adding changed files:  79% |############################        | ETA:  0:00:02
Adding changed files:  79% |############################        | ETA:  0:00:02
Adding changed files:  80% |############################        | ETA:  0:00:02
Adding changed files:  80% |############################        | ETA:  0:00:02
Adding changed files:  80% |#############################       | ETA:  0:00:02
Adding changed files:  81% |#############################       | ETA:  0:00:02
Adding changed files:  81% |#############################       | ETA:  0:00:02
Adding changed files:  82% |#############################       | ETA:  0:00:01
Adding changed files:  82% |#############################       | ETA:  0:00:01
Adding changed files:  83% |#############################       | ETA:  0:00:01
Adding changed files:  83% |##############################      | ETA:  0:00:01
Adding changed files:  83% |##############################      | ETA:  0:00:01
Adding changed files:  84% |##############################      | ETA:  0:00:01
Adding changed files:  84% |##############################      | ETA:  0:00:01
Adding changed files:  85% |##############################      | ETA:  0:00:01
Adding changed files:  85% |##############################      | ETA:  0:00:01
Adding changed files:  85% |##############################      | ETA:  0:00:01
Adding changed files:  86% |###############################     | ETA:  0:00:01
Adding changed files:  86% |###############################     | ETA:  0:00:01
Adding changed files:  87% |###############################     | ETA:  0:00:01
Adding changed files:  87% |###############################     | ETA:  0:00:01
Adding changed files:  88% |###############################     | ETA:  0:00:01
Adding changed files:  88% |###############################     | ETA:  0:00:01
Adding changed files:  88% |################################    | ETA:  0:00:01
Adding changed files:  89% |################################    | ETA:  0:00:01
Adding changed files:  89% |################################    | ETA:  0:00:01
Adding changed files:  90% |################################    | ETA:  0:00:01
Adding changed files:  90% |################################    | ETA:  0:00:01
Adding changed files:  91% |################################    | ETA:  0:00:00
Adding changed files:  91% |################################    | ETA:  0:00:00
Adding changed files:  91% |#################################   | ETA:  0:00:00
Adding changed files:  92% |#################################   | ETA:  0:00:00
Adding changed files:  92% |#################################   | ETA:  0:00:00
Adding changed files:  93% |#################################   | ETA:  0:00:00
Adding changed files:  93% |#################################   | ETA:  0:00:00
Adding changed files:  94% |#################################   | ETA:  0:00:00
Adding changed files:  94% |#################################   | ETA:  0:00:00
Adding changed files:  94% |##################################  | ETA:  0:00:00
Adding changed files:  95% |##################################  | ETA:  0:00:00
Adding changed files:  95% |##################################  | ETA:  0:00:00
Adding changed files:  96% |##################################  | ETA:  0:00:00
Adding changed files:  96% |##################################  | ETA:  0:00:00
Adding changed files:  96% |##################################  | ETA:  0:00:00
Adding changed files:  97% |################################### | ETA:  0:00:00
Adding changed files:  97% |################################### | ETA:  0:00:00
Adding changed files:  98% |################################### | ETA:  0:00:00
Adding changed files:  98% |################################### | ETA:  0:00:00
Adding changed files:  99% |################################### | ETA:  0:00:00
Adding changed files:  99% |################################### | ETA:  0:00:00
Adding changed files:  99% |################################### | ETA:  0:00:00
Adding changed files: 100% |####################################| Time: 0:00:10

INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Fetching crate://crates.io/cargo-c/0.10.29+cargo-0.102.0;name=cargo-c...
INFO: Rebasing devtool onto 10710ec157944cae0deeba09ff1256bbf3189e66
WARNING: Command 'git rebase 10710ec157944cae0deeba09ff1256bbf3189e66' failed:
CONFLICT (modify/delete): bitbake/parking_lot_core-0.9.12/src/thread_parker/linux.rs deleted in HEAD and modified in e745aca3 (Use libc::SYS_futex_time64 on riscv32/musl).  Version e745aca3 (Use libc::SYS_futex_time64 on riscv32/musl) of bitbake/parking_lot_core-0.9.12/src/thread_parker/linux.rs left in tree.

ERROR: Execution of 'git checkout devtool' failed with exit code 1:
error: you need to resolve your current index first
bitbake/parking_lot_core-0.9.12/src/thread_parker/linux.rs: needs merge



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============9039053874680473874==--

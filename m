Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5191.1797574405672735596
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 22:13:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=QPpGK4c0;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=2BM5vg/d;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a287c8aa15-61ba427f-a6a3-4d47-94a9-04ba1c778d01-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797574404;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=p+6vBZLtWmUiUP8B2hBjZomVob6BAcyKtKPQzsOwa1w=;
	b=QPpGK4c0Ohblr1sOfFQXrRJy6tb28iIct8Bzzmq4eMge1VYaIG+euJOYOFVn1j9R
	g4L11FA8g+E4GuzURkWIqRaULubOioDh3BMDr8gLOCbPaGuYwRk1Xs+yQwfC8NP6ULM
	bhJeQADtIvSI4AJ8YaH3kEcSElYGUMU5aLMPH9/4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797574404;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=p+6vBZLtWmUiUP8B2hBjZomVob6BAcyKtKPQzsOwa1w=;
	b=2BM5vg/dEm3wQ7a/qMRB9ax4gunuFCAwXZ4MFD0ABqrDxf3saMLImqKzp8Bz9bB+
	6TAuxdfP5BRuWOpBDRTAMLErf6hX5EaiwQk+P2jtf+2dFyPUqEmjqz519y6MYMLaMyO
	yOfIKNWbemtP7HbmelM/UsZzUf05sOiykx89f+Ck=
Content-Type: multipart/mixed; boundary="===============0073581529195870545=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Richard Purdie <richard.purdie@linuxfoundation.org>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] qemu-native,qemu-system-native,qemu: upgrading to 11.2.0 FAILED
Message-ID: <010101a287c8aa15-61ba427f-a6a3-4d47-94a9-04ba1c778d01-000000@us-west-2.amazonses.com>
Date: Fri, 18 Dec 2026 06:13:24 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.18-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 06:13:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253250

--===============0073581529195870545==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *qemu-native,qemu-system-native,qemu* to *11.2.0* has Failed (devtool error).

Detailed error information:

Running 'devtool upgrade' for recipe qemu-native failed.
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 2018 entries from dependency cache.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-2351ed5c6d4cfc44f3501a3613f99a195bc13ebe"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:2351ed5c6d4cfc44f3501a3613f99a195bc13ebe"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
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
DISTRO_VERSION       = "6.1.99+snapshot-2351ed5c6d4cfc44f3501a3613f99a195bc13ebe"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:2351ed5c6d4cfc44f3501a3613f99a195bc13ebe"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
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
Adding changed files:   0% |                                    | ETA:  0:02:26
Adding changed files:   0% |                                    | ETA:  0:01:39
Adding changed files:   0% |                                    | ETA:  0:01:48
Adding changed files:   1% |                                    | ETA:  0:01:34
Adding changed files:   1% |                                    | ETA:  0:01:26
Adding changed files:   1% |                                    | ETA:  0:01:26
Adding changed files:   1% |                                    | ETA:  0:01:23
Adding changed files:   2% |                                    | ETA:  0:01:19
Adding changed files:   2% |                                    | ETA:  0:01:16
Adding changed files:   2% |                                    | ETA:  0:01:13
Adding changed files:   2% |#                                   | ETA:  0:01:11
Adding changed files:   3% |#                                   | ETA:  0:01:09
Adding changed files:   3% |#                                   | ETA:  0:01:07
Adding changed files:   3% |#                                   | ETA:  0:01:06
Adding changed files:   3% |#                                   | ETA:  0:01:05
Adding changed files:   4% |#                                   | ETA:  0:01:04
Adding changed files:   4% |#                                   | ETA:  0:01:22
Adding changed files:   4% |#                                   | ETA:  0:01:20
Adding changed files:   4% |#                                   | ETA:  0:01:18
Adding changed files:   5% |#                                   | ETA:  0:01:16
Adding changed files:   5% |#                                   | ETA:  0:01:15
Adding changed files:   5% |##                                  | ETA:  0:01:14
Adding changed files:   5% |##                                  | ETA:  0:01:13
Adding changed files:   6% |##                                  | ETA:  0:01:11
Adding changed files:   6% |##                                  | ETA:  0:01:10
Adding changed files:   6% |##                                  | ETA:  0:01:09
Adding changed files:   6% |##                                  | ETA:  0:01:08
Adding changed files:   7% |##                                  | ETA:  0:01:07
Adding changed files:   7% |##                                  | ETA:  0:01:06
Adding changed files:   7% |##                                  | ETA:  0:01:05
Adding changed files:   7% |##                                  | ETA:  0:01:05
Adding changed files:   8% |##                                  | ETA:  0:01:04
Adding changed files:   8% |###                                 | ETA:  0:01:03
Adding changed files:   8% |###                                 | ETA:  0:01:02
Adding changed files:   8% |###                                 | ETA:  0:01:02
Adding changed files:   9% |###                                 | ETA:  0:01:01
Adding changed files:   9% |###                                 | ETA:  0:01:01
Adding changed files:   9% |###                                 | ETA:  0:01:00
Adding changed files:   9% |###                                 | ETA:  0:01:00
Adding changed files:  10% |###                                 | ETA:  0:00:59
Adding changed files:  10% |###                                 | ETA:  0:00:59
Adding changed files:  10% |###                                 | ETA:  0:00:58
Adding changed files:  11% |###                                 | ETA:  0:00:58
Adding changed files:  11% |####                                | ETA:  0:00:57
Adding changed files:  11% |####                                | ETA:  0:00:57
Adding changed files:  11% |####                                | ETA:  0:00:56
Adding changed files:  12% |####                                | ETA:  0:00:56
Adding changed files:  12% |####                                | ETA:  0:00:56
Adding changed files:  12% |####                                | ETA:  0:00:55
Adding changed files:  12% |####                                | ETA:  0:00:55
Adding changed files:  13% |####                                | ETA:  0:00:54
Adding changed files:  13% |####                                | ETA:  0:00:54
Adding changed files:  13% |####                                | ETA:  0:00:54
Adding changed files:  13% |####                                | ETA:  0:00:54
Adding changed files:  14% |#####                               | ETA:  0:00:53
Adding changed files:  14% |#####                               | ETA:  0:00:53
Adding changed files:  14% |#####                               | ETA:  0:00:53
Adding changed files:  14% |#####                               | ETA:  0:00:53
Adding changed files:  15% |#####                               | ETA:  0:00:52
Adding changed files:  15% |#####                               | ETA:  0:00:52
Adding changed files:  15% |#####                               | ETA:  0:00:52
Adding changed files:  15% |#####                               | ETA:  0:00:51
Adding changed files:  16% |#####                               | ETA:  0:00:51
Adding changed files:  16% |#####                               | ETA:  0:00:51
Adding changed files:  16% |#####                               | ETA:  0:00:51
Adding changed files:  16% |######                              | ETA:  0:00:50
Adding changed files:  17% |######                              | ETA:  0:00:50
Adding changed files:  17% |######                              | ETA:  0:00:50
Adding changed files:  17% |######                              | ETA:  0:00:50
Adding changed files:  17% |######                              | ETA:  0:00:49
Adding changed files:  18% |######                              | ETA:  0:00:49
Adding changed files:  18% |######                              | ETA:  0:00:49
Adding changed files:  18% |######                              | ETA:  0:00:50
Adding changed files:  18% |######                              | ETA:  0:00:50
Adding changed files:  19% |######                              | ETA:  0:00:49
Adding changed files:  19% |#######                             | ETA:  0:00:49
Adding changed files:  19% |#######                             | ETA:  0:00:48
Adding changed files:  19% |#######                             | ETA:  0:00:48
Adding changed files:  20% |#######                             | ETA:  0:00:48
Adding changed files:  20% |#######                             | ETA:  0:00:47
Adding changed files:  20% |#######                             | ETA:  0:00:47
Adding changed files:  20% |#######                             | ETA:  0:00:47
Adding changed files:  21% |#######                             | ETA:  0:00:47
Adding changed files:  21% |#######                             | ETA:  0:00:46
Adding changed files:  21% |#######                             | ETA:  0:00:46
Adding changed files:  22% |#######                             | ETA:  0:00:46
Adding changed files:  22% |########                            | ETA:  0:00:46
Adding changed files:  22% |########                            | ETA:  0:00:46
Adding changed files:  22% |########                            | ETA:  0:00:46
Adding changed files:  23% |########                            | ETA:  0:00:46
Adding changed files:  23% |########                            | ETA:  0:00:45
Adding changed files:  23% |########                            | ETA:  0:00:45
Adding changed files:  23% |########                            | ETA:  0:00:45
Adding changed files:  24% |########                            | ETA:  0:00:45
Adding changed files:  24% |########                            | ETA:  0:00:44
Adding changed files:  24% |########                            | ETA:  0:00:44
Adding changed files:  24% |########                            | ETA:  0:00:44
Adding changed files:  25% |#########                           | ETA:  0:00:44
Adding changed files:  25% |#########                           | ETA:  0:00:43
Adding changed files:  25% |#########                           | ETA:  0:00:43
Adding changed files:  25% |#########                           | ETA:  0:00:43
Adding changed files:  26% |#########                           | ETA:  0:00:43
Adding changed files:  26% |#########                           | ETA:  0:00:43
Adding changed files:  26% |#########                           | ETA:  0:00:43
Adding changed files:  26% |#########                           | ETA:  0:00:43
Adding changed files:  27% |#########                           | ETA:  0:00:43
Adding changed files:  27% |#########                           | ETA:  0:00:42
Adding changed files:  27% |#########                           | ETA:  0:00:42
Adding changed files:  27% |##########                          | ETA:  0:00:42
Adding changed files:  28% |##########                          | ETA:  0:00:42
Adding changed files:  28% |##########                          | ETA:  0:00:42
Adding changed files:  28% |##########                          | ETA:  0:00:41
Adding changed files:  28% |##########                          | ETA:  0:00:41
Adding changed files:  29% |##########                          | ETA:  0:00:41
Adding changed files:  29% |##########                          | ETA:  0:00:41
Adding changed files:  29% |##########                          | ETA:  0:00:41
Adding changed files:  29% |##########                          | ETA:  0:00:40
Adding changed files:  30% |##########                          | ETA:  0:00:40
Adding changed files:  30% |##########                          | ETA:  0:00:40
Adding changed files:  30% |###########                         | ETA:  0:00:40
Adding changed files:  30% |###########                         | ETA:  0:00:40
Adding changed files:  31% |###########                         | ETA:  0:00:39
Adding changed files:  31% |###########                         | ETA:  0:00:39
Adding changed files:  31% |###########                         | ETA:  0:00:39
Adding changed files:  31% |###########                         | ETA:  0:00:39
Adding changed files:  32% |###########                         | ETA:  0:00:38
Adding changed files:  32% |###########                         | ETA:  0:00:38
Adding changed files:  32% |###########                         | ETA:  0:00:38
Adding changed files:  33% |###########                         | ETA:  0:00:38
Adding changed files:  33% |###########                         | ETA:  0:00:38
Adding changed files:  33% |############                        | ETA:  0:00:37
Adding changed files:  33% |############                        | ETA:  0:00:37
Adding changed files:  34% |############                        | ETA:  0:00:37
Adding changed files:  34% |############                        | ETA:  0:00:37
Adding changed files:  34% |############                        | ETA:  0:00:36
Adding changed files:  34% |############                        | ETA:  0:00:36
Adding changed files:  35% |############                        | ETA:  0:00:36
Adding changed files:  35% |############                        | ETA:  0:00:36
Adding changed files:  35% |############                        | ETA:  0:00:36
Adding changed files:  35% |############                        | ETA:  0:00:35
Adding changed files:  36% |############                        | ETA:  0:00:35
Adding changed files:  36% |#############                       | ETA:  0:00:35
Adding changed files:  36% |#############                       | ETA:  0:00:35
Adding changed files:  36% |#############                       | ETA:  0:00:35
Adding changed files:  37% |#############                       | ETA:  0:00:34
Adding changed files:  37% |#############                       | ETA:  0:00:34
Adding changed files:  37% |#############                       | ETA:  0:00:34
Adding changed files:  37% |#############                       | ETA:  0:00:34
Adding changed files:  38% |#############                       | ETA:  0:00:34
Adding changed files:  38% |#############                       | ETA:  0:00:33
Adding changed files:  38% |#############                       | ETA:  0:00:33
Adding changed files:  38% |##############                      | ETA:  0:00:33
Adding changed files:  39% |##############                      | ETA:  0:00:33
Adding changed files:  39% |##############                      | ETA:  0:00:33
Adding changed files:  39% |##############                      | ETA:  0:00:32
Adding changed files:  39% |##############                      | ETA:  0:00:32
Adding changed files:  40% |##############                      | ETA:  0:00:32
Adding changed files:  40% |##############                      | ETA:  0:00:32
Adding changed files:  40% |##############                      | ETA:  0:00:32
Adding changed files:  40% |##############                      | ETA:  0:00:32
Adding changed files:  41% |##############                      | ETA:  0:00:31
Adding changed files:  41% |##############                      | ETA:  0:00:31
Adding changed files:  41% |###############                     | ETA:  0:00:31
Adding changed files:  41% |###############                     | ETA:  0:00:31
Adding changed files:  42% |###############                     | ETA:  0:00:31
Adding changed files:  42% |###############                     | ETA:  0:00:30
Adding changed files:  42% |###############                     | ETA:  0:00:30
Adding changed files:  42% |###############                     | ETA:  0:00:30
Adding changed files:  43% |###############                     | ETA:  0:00:30
Adding changed files:  43% |###############                     | ETA:  0:00:30
Adding changed files:  43% |###############                     | ETA:  0:00:30
Adding changed files:  44% |###############                     | ETA:  0:00:29
Adding changed files:  44% |###############                     | ETA:  0:00:29
Adding changed files:  44% |################                    | ETA:  0:00:29
Adding changed files:  44% |################                    | ETA:  0:00:29
Adding changed files:  45% |################                    | ETA:  0:00:29
Adding changed files:  45% |################                    | ETA:  0:00:28
Adding changed files:  45% |################                    | ETA:  0:00:28
Adding changed files:  45% |################                    | ETA:  0:00:28
Adding changed files:  46% |################                    | ETA:  0:00:28
Adding changed files:  46% |################                    | ETA:  0:00:28
Adding changed files:  46% |################                    | ETA:  0:00:28
Adding changed files:  46% |################                    | ETA:  0:00:27
Adding changed files:  47% |################                    | ETA:  0:00:27
Adding changed files:  47% |#################                   | ETA:  0:00:27
Adding changed files:  47% |#################                   | ETA:  0:00:27
Adding changed files:  47% |#################                   | ETA:  0:00:27
Adding changed files:  48% |#################                   | ETA:  0:00:27
Adding changed files:  48% |#################                   | ETA:  0:00:26
Adding changed files:  48% |#################                   | ETA:  0:00:26
Adding changed files:  48% |#################                   | ETA:  0:00:26
Adding changed files:  49% |#################                   | ETA:  0:00:26
Adding changed files:  49% |#################                   | ETA:  0:00:26
Adding changed files:  49% |#################                   | ETA:  0:00:26
Adding changed files:  49% |#################                   | ETA:  0:00:25
Adding changed files:  50% |##################                  | ETA:  0:00:25
Adding changed files:  50% |##################                  | ETA:  0:00:25
Adding changed files:  50% |##################                  | ETA:  0:00:25
Adding changed files:  50% |##################                  | ETA:  0:00:25
Adding changed files:  51% |##################                  | ETA:  0:00:25
Adding changed files:  51% |##################                  | ETA:  0:00:24
Adding changed files:  51% |##################                  | ETA:  0:00:24
Adding changed files:  51% |##################                  | ETA:  0:00:24
Adding changed files:  52% |##################                  | ETA:  0:00:24
Adding changed files:  52% |##################                  | ETA:  0:00:24
Adding changed files:  52% |##################                  | ETA:  0:00:24
Adding changed files:  52% |###################                 | ETA:  0:00:24
Adding changed files:  53% |###################                 | ETA:  0:00:23
Adding changed files:  53% |###################                 | ETA:  0:00:23
Adding changed files:  53% |###################                 | ETA:  0:00:23
Adding changed files:  54% |###################                 | ETA:  0:00:23
Adding changed files:  54% |###################                 | ETA:  0:00:23
Adding changed files:  54% |###################                 | ETA:  0:00:23
Adding changed files:  54% |###################                 | ETA:  0:00:22
Adding changed files:  55% |###################                 | ETA:  0:00:22
Adding changed files:  55% |###################                 | ETA:  0:00:22
Adding changed files:  55% |###################                 | ETA:  0:00:22
Adding changed files:  55% |####################                | ETA:  0:00:22
Adding changed files:  56% |####################                | ETA:  0:00:22
Adding changed files:  56% |####################                | ETA:  0:00:22
Adding changed files:  56% |####################                | ETA:  0:00:21
Adding changed files:  56% |####################                | ETA:  0:00:21
Adding changed files:  57% |####################                | ETA:  0:00:21
Adding changed files:  57% |####################                | ETA:  0:00:21
Adding changed files:  57% |####################                | ETA:  0:00:21
Adding changed files:  57% |####################                | ETA:  0:00:21
Adding changed files:  58% |####################                | ETA:  0:00:20
Adding changed files:  58% |#####################               | ETA:  0:00:20
Adding changed files:  58% |#####################               | ETA:  0:00:20
Adding changed files:  58% |#####################               | ETA:  0:00:20
Adding changed files:  59% |#####################               | ETA:  0:00:20
Adding changed files:  59% |#####################               | ETA:  0:00:20
Adding changed files:  59% |#####################               | ETA:  0:00:20
Adding changed files:  59% |#####################               | ETA:  0:00:19
Adding changed files:  60% |#####################               | ETA:  0:00:19
Adding changed files:  60% |#####################               | ETA:  0:00:19
Adding changed files:  60% |#####################               | ETA:  0:00:19
Adding changed files:  60% |#####################               | ETA:  0:00:19
Adding changed files:  61% |######################              | ETA:  0:00:19
Adding changed files:  61% |######################              | ETA:  0:00:19
Adding changed files:  61% |######################              | ETA:  0:00:18
Adding changed files:  61% |######################              | ETA:  0:00:18
Adding changed files:  62% |######################              | ETA:  0:00:18
Adding changed files:  62% |######################              | ETA:  0:00:18
Adding changed files:  62% |######################              | ETA:  0:00:18
Adding changed files:  62% |######################              | ETA:  0:00:18
Adding changed files:  63% |######################              | ETA:  0:00:18
Adding changed files:  63% |######################              | ETA:  0:00:17
Adding changed files:  63% |######################              | ETA:  0:00:17
Adding changed files:  63% |#######################             | ETA:  0:00:17
Adding changed files:  64% |#######################             | ETA:  0:00:17
Adding changed files:  64% |#######################             | ETA:  0:00:17
Adding changed files:  64% |#######################             | ETA:  0:00:17
Adding changed files:  65% |#######################             | ETA:  0:00:17
Adding changed files:  65% |#######################             | ETA:  0:00:16
Adding changed files:  65% |#######################             | ETA:  0:00:16
Adding changed files:  65% |#######################             | ETA:  0:00:16
Adding changed files:  66% |#######################             | ETA:  0:00:16
Adding changed files:  66% |#######################             | ETA:  0:00:16
Adding changed files:  66% |#######################             | ETA:  0:00:16
Adding changed files:  66% |########################            | ETA:  0:00:16
Adding changed files:  67% |########################            | ETA:  0:00:15
Adding changed files:  67% |########################            | ETA:  0:00:15
Adding changed files:  67% |########################            | ETA:  0:00:15
Adding changed files:  67% |########################            | ETA:  0:00:15
Adding changed files:  68% |########################            | ETA:  0:00:15
Adding changed files:  68% |########################            | ETA:  0:00:15
Adding changed files:  68% |########################            | ETA:  0:00:15
Adding changed files:  68% |########################            | ETA:  0:00:15
Adding changed files:  69% |########################            | ETA:  0:00:14
Adding changed files:  69% |########################            | ETA:  0:00:14
Adding changed files:  69% |#########################           | ETA:  0:00:14
Adding changed files:  69% |#########################           | ETA:  0:00:14
Adding changed files:  70% |#########################           | ETA:  0:00:14
Adding changed files:  70% |#########################           | ETA:  0:00:14
Adding changed files:  70% |#########################           | ETA:  0:00:14
Adding changed files:  70% |#########################           | ETA:  0:00:13
Adding changed files:  71% |#########################           | ETA:  0:00:13
Adding changed files:  71% |#########################           | ETA:  0:00:13
Adding changed files:  71% |#########################           | ETA:  0:00:13
Adding changed files:  71% |#########################           | ETA:  0:00:13
Adding changed files:  72% |#########################           | ETA:  0:00:13
Adding changed files:  72% |##########################          | ETA:  0:00:13
Adding changed files:  72% |##########################          | ETA:  0:00:13
Adding changed files:  72% |##########################          | ETA:  0:00:12
Adding changed files:  73% |##########################          | ETA:  0:00:12
Adding changed files:  73% |##########################          | ETA:  0:00:12
Adding changed files:  73% |##########################          | ETA:  0:00:12
Adding changed files:  73% |##########################          | ETA:  0:00:12
Adding changed files:  74% |##########################          | ETA:  0:00:12
Adding changed files:  74% |##########################          | ETA:  0:00:12
Adding changed files:  74% |##########################          | ETA:  0:00:11
Adding changed files:  74% |##########################          | ETA:  0:00:11
Adding changed files:  75% |###########################         | ETA:  0:00:11
Adding changed files:  75% |###########################         | ETA:  0:00:11
Adding changed files:  75% |###########################         | ETA:  0:00:11
Adding changed files:  76% |###########################         | ETA:  0:00:11
Adding changed files:  76% |###########################         | ETA:  0:00:11
Adding changed files:  76% |###########################         | ETA:  0:00:11
Adding changed files:  76% |###########################         | ETA:  0:00:10
Adding changed files:  77% |###########################         | ETA:  0:00:10
Adding changed files:  77% |###########################         | ETA:  0:00:10
Adding changed files:  77% |###########################         | ETA:  0:00:10
Adding changed files:  77% |############################        | ETA:  0:00:10
Adding changed files:  78% |############################        | ETA:  0:00:10
Adding changed files:  78% |############################        | ETA:  0:00:10
Adding changed files:  78% |############################        | ETA:  0:00:10
Adding changed files:  78% |############################        | ETA:  0:00:09
Adding changed files:  79% |############################        | ETA:  0:00:09
Adding changed files:  79% |############################        | ETA:  0:00:09
Adding changed files:  79% |############################        | ETA:  0:00:09
Adding changed files:  79% |############################        | ETA:  0:00:09
Adding changed files:  80% |############################        | ETA:  0:00:09
Adding changed files:  80% |############################        | ETA:  0:00:09
Adding changed files:  80% |#############################       | ETA:  0:00:09
Adding changed files:  80% |#############################       | ETA:  0:00:08
Adding changed files:  81% |#############################       | ETA:  0:00:08
Adding changed files:  81% |#############################       | ETA:  0:00:08
Adding changed files:  81% |#############################       | ETA:  0:00:08
Adding changed files:  81% |#############################       | ETA:  0:00:08
Adding changed files:  82% |#############################       | ETA:  0:00:08
Adding changed files:  82% |#############################       | ETA:  0:00:08
Adding changed files:  82% |#############################       | ETA:  0:00:08
Adding changed files:  82% |#############################       | ETA:  0:00:07
Adding changed files:  83% |#############################       | ETA:  0:00:07
Adding changed files:  83% |##############################      | ETA:  0:00:07
Adding changed files:  83% |##############################      | ETA:  0:00:07
Adding changed files:  83% |##############################      | ETA:  0:00:07
Adding changed files:  84% |##############################      | ETA:  0:00:07
Adding changed files:  84% |##############################      | ETA:  0:00:07
Adding changed files:  84% |##############################      | ETA:  0:00:07
Adding changed files:  84% |##############################      | ETA:  0:00:06
Adding changed files:  85% |##############################      | ETA:  0:00:06
Adding changed files:  85% |##############################      | ETA:  0:00:06
Adding changed files:  85% |##############################      | ETA:  0:00:06
Adding changed files:  85% |##############################      | ETA:  0:00:06
Adding changed files:  86% |###############################     | ETA:  0:00:06
Adding changed files:  86% |###############################     | ETA:  0:00:06
Adding changed files:  86% |###############################     | ETA:  0:00:06
Adding changed files:  87% |###############################     | ETA:  0:00:06
Adding changed files:  87% |###############################     | ETA:  0:00:05
Adding changed files:  87% |###############################     | ETA:  0:00:05
Adding changed files:  87% |###############################     | ETA:  0:00:05
Adding changed files:  88% |###############################     | ETA:  0:00:05
Adding changed files:  88% |###############################     | ETA:  0:00:05
Adding changed files:  88% |###############################     | ETA:  0:00:05
Adding changed files:  88% |###############################     | ETA:  0:00:05
Adding changed files:  89% |################################    | ETA:  0:00:05
Adding changed files:  89% |################################    | ETA:  0:00:04
Adding changed files:  89% |################################    | ETA:  0:00:04
Adding changed files:  89% |################################    | ETA:  0:00:04
Adding changed files:  90% |################################    | ETA:  0:00:04
Adding changed files:  90% |################################    | ETA:  0:00:04
Adding changed files:  90% |################################    | ETA:  0:00:04
Adding changed files:  90% |################################    | ETA:  0:00:04
Adding changed files:  91% |################################    | ETA:  0:00:04
Adding changed files:  91% |################################    | ETA:  0:00:04
Adding changed files:  91% |################################    | ETA:  0:00:03
Adding changed files:  91% |#################################   | ETA:  0:00:03
Adding changed files:  92% |#################################   | ETA:  0:00:03
Adding changed files:  92% |#################################   | ETA:  0:00:03
Adding changed files:  92% |#################################   | ETA:  0:00:03
Adding changed files:  92% |#################################   | ETA:  0:00:03
Adding changed files:  93% |#################################   | ETA:  0:00:03
Adding changed files:  93% |#################################   | ETA:  0:00:03
Adding changed files:  93% |#################################   | ETA:  0:00:02
Adding changed files:  93% |#################################   | ETA:  0:00:02
Adding changed files:  94% |#################################   | ETA:  0:00:02
Adding changed files:  94% |#################################   | ETA:  0:00:02
Adding changed files:  94% |##################################  | ETA:  0:00:02
Adding changed files:  94% |##################################  | ETA:  0:00:02
Adding changed files:  95% |##################################  | ETA:  0:00:02
Adding changed files:  95% |##################################  | ETA:  0:00:02
Adding changed files:  95% |##################################  | ETA:  0:00:01
Adding changed files:  95% |##################################  | ETA:  0:00:01
Adding changed files:  96% |##################################  | ETA:  0:00:01
Adding changed files:  96% |##################################  | ETA:  0:00:01
Adding changed files:  96% |##################################  | ETA:  0:00:01
Adding changed files:  96% |##################################  | ETA:  0:00:01
Adding changed files:  97% |################################### | ETA:  0:00:01
Adding changed files:  97% |################################### | ETA:  0:00:01
Adding changed files:  97% |################################### | ETA:  0:00:01
Adding changed files:  98% |################################### | ETA:  0:00:00
Adding changed files:  98% |################################### | ETA:  0:00:00
Adding changed files:  98% |################################### | ETA:  0:00:00
Adding changed files:  98% |################################### | ETA:  0:00:00
Adding changed files:  99% |################################### | ETA:  0:00:00
Adding changed files:  99% |################################### | ETA:  0:00:00
Adding changed files:  99% |################################### | ETA:  0:00:00
Adding changed files:  99% |################################### | ETA:  0:00:00
Adding changed files: 100% |####################################| Time: 0:00:46
INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Fetching https://download.qemu.org/qemu-11.2.0.tar.xz...
INFO: Rebasing devtool onto ecf0d716301be1bc8fa3ca54714ef9dad9d8dbff
WARNING: Command 'git rebase ecf0d716301be1bc8fa3ca54714ef9dad9d8dbff' failed:
Auto-merging target/riscv/tcg/op_helper.c
CONFLICT (content): Merge conflict in target/riscv/tcg/op_helper.c

You will need to resolve conflicts in order to complete the upgrade.
INFO: Upgraded source extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/sources/qemu-native
INFO: New recipe is /srv/pokybuild/yocto-worker/auh/build/build/workspace/recipes/qemu-native/qemu-native_11.2.0.bb
INFO: Changelog extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/qemu-native.txt
INFO: Changelog metadata written to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/qemu-native.json



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============0073581529195870545==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="qemu-native-changelog.txt"

IyBNaWdyYXRpbmcgZnJvbSBNYmVkIFRMUyAyLnggdG8gTWJlZCBUTFMgMy4wCgpUaGlzIGd1aWRl
IGRldGFpbHMgdGhlIHN0ZXBzIHJlcXVpcmVkIHRvIG1pZ3JhdGUgZnJvbSBNYmVkIFRMUyB2ZXJz
aW9uIDIueCB0bwpNYmVkIFRMUyB2ZXJzaW9uIDMuMCBvciBncmVhdGVyLiBVbmxpa2Ugbm9ybWFs
IHJlbGVhc2VzLCBNYmVkIFRMUyAzLjAgYnJlYWtzCmNvbXBhdGliaWxpdHkgd2l0aCBwcmV2aW91
cyB2ZXJzaW9ucywgc28gdXNlcnMgKGFuZCBhbHQgaW1wbGVtZW50ZXJzKSBtaWdodApuZWVkIHRv
IGNoYW5nZSB0aGVpciBvd24gY29kZSBpbiBvcmRlciB0byBtYWtlIGl0IHdvcmsgd2l0aCBNYmVk
IFRMUyAzLjAuCgpIZXJlJ3MgdGhlIGxpc3Qgb2YgYnJlYWtpbmcgY2hhbmdlczsgZWFjaCBlbnRy
eSBzaG91bGQgaGVscCB5b3UgYW5zd2VyIHRoZXNlCnR3byBxdWVzdGlvbnM6ICgxKSBhbSBJIGFm
ZmVjdGVkPyAoMikgaWYgeWVzLCB3aGF0J3MgbXkgbWlncmF0aW9uIHBhdGg/CgpUaGUgY2hhbmdl
cyBhcmUgZGV0YWlsZWQgYmVsb3csIGFuZCBpbmNsdWRlOgoKLSBSZW1vdmFsIG9mIG1hbnkgaW5z
ZWN1cmUgb3Igb2Jzb2xldGUgZmVhdHVyZXMKLSBUaWR5aW5nIHVwIG9mIGNvbmZpZ3VyYXRpb24g
b3B0aW9ucyAoaW5jbHVkaW5nIHJlbW92aW5nIHNvbWUgbGVzcyB1c2VmdWwKICBvcHRpb25zKS4K
LSBDaGFuZ2luZyBmdW5jdGlvbiBzaWduYXR1cmVzLCBlLmcuIGFkZGluZyByZXR1cm4gY29kZXMs
IGFkZGluZyBleHRyYQogIHBhcmFtZXRlcnMsIG9yIG1ha2luZyBzb21lIGFyZ3VtZW50cyBjb25z
dC4KLSBSZW1vdmFsIG9mIGZ1bmN0aW9ucywgbWFjcm9zLCBhbmQgdHlwZXMgcHJldmlvdXNseSBt
YXJrZWQgYXMgZGVwcmVjYXRlZC4KCk11Y2ggb2YgdGhlIGluZm9ybWF0aW9uIG5lZWRlZCB0byBk
ZXRlcm1pbmUgYSBtaWdyYXRpb24gcGF0aCBjYW4gYmUgZm91bmQgaW4gdGhlCk1iZWQgVExTIDIu
eCBkb2N1bWVudGF0aW9uLgoKIyMgQWNjZXNzaW5nIHRoZSBNYmVkIFRMUyAyLnggZG9jdW1lbnRh
dGlvbgoKRm9yIGZlYXR1cmVzIHByZXZpb3VzbHkgbWFya2VkIGFzIGRlcHJlY2F0ZWQsIE1iZWQg
VExTIDIueCBkb2N1bWVudGF0aW9uIG1heQpleHBsYWluIGhvdyB0byB1cGdyYWRlLCBhbmQgc2hv
dWxkIGJlIHJlZmVycmVkIHRvIHdoZW4gbWlncmF0aW5nIGNvZGUuIFdoZXJlIGEKbWlncmF0aW9u
IHBhdGggaXMgbm90IHByb3ZpZGVkIGluIHByaW9yIGRvY3VtZW50YXRpb24sIGNoYW5nZXMgbWFk
ZSBhbmQgdGhlCnVwZ3JhZGUgc3RlcHMgcmVxdWlyZWQgd2lsbCBiZSBleHBsYWluZWQgbGF0ZXIg
aW4gdGhpcyBndWlkZS4KCkl0J3MgYmVzdCB0byB1c2UgdGhlIGxhdGVzdCB2ZXJzaW9uIG9mIE1i
ZWQgVExTIDIueCBmb3IgdGhpcyBwdXJwb3NlLCB3aGljaCBpcwp0aGUgMi4yOCBMVFMgcmVsZWFz
ZS4KU28gdG8gZ2VuZXJhdGUgdGhlIGRvY3VtZW50YXRpb24sIGNoZWNrb3V0IHRoZSBgbWJlZHRs
cy0yLjI4YCBicmFuY2ggYW5kIGZvbGxvdwp0aGUgaW5zdHJ1Y3Rpb25zIGluIHRoZSBbRG9jdW1l
bnRhdGlvbiBzZWN0aW9uIG9mIHRoZQpSRUFETUVdKGh0dHBzOi8vZ2l0aHViLmNvbS9NYmVkLQpU
TFMvbWJlZHRscy9ibG9iL21iZWR0bHMtMi4yOC9SRUFETUUubWQjZG9jdW1lbnRhdGlvbikuClRo
ZW4gYnJvd3NlIGBhcGlkb2MvZGVwcmVjYXRlZC5odG1sYCBmb3IgZ3VpZGFuY2Ugb24gdXBncmFk
aW5nIGRlcHJlY2F0ZWQgY29kZS4KCkZvciBzb21lIGRlcHJlY2F0ZWQgZnVuY3Rpb25zLCAyLngg
ZG9jdW1lbnRhdGlvbiB3aWxsIHN1Z2dlc3QgdXNpbmcgYSB2YXJpYW50CnN1ZmZpeGVkIHdpdGgg
YF9yZXRgLiBJbiBNYmVkIFRMUyAzLngsIHRoaXMgY2hhbmdlIG1heSBub3QgYmUgcmVxdWlyZWQs
IGFzIG1vc3QKb2YgdGhlc2UgdmFyaWFudHMgaGF2ZSBiZWVuIHJlbmFtZWQgd2l0aG91dCB0aGUg
c3VmZml4LiBUaGUgc2VjdGlvbgpbUmVuYW1lIG1iZWR0bHNfKl9yZXQuLi5dKCNyZW5hbWUtbWJl
ZHRsc19fcmV0LWNyeXB0b2dyYXBoeS1mdW5jdGlvbnMtd2hvc2UtCmRlcHJlY2F0ZWQtdmFyaWFu
dHMtaGF2ZS1iZWVuLXJlbW92ZWQpCmhhcyBmdXJ0aGVyIGRldGFpbCBvbiB3aGljaCBmdW5jdGlv
bnMgdGhpcyBhcHBsaWVzIHRvLgoKIyMgR2VuZXJhbCBjaGFuZ2VzCiMjIyBJbnRyb2R1Y2UgYSBs
ZXZlbCBvZiBpbmRpcmVjdGlvbiBhbmQgdmVyc2lvbmluZyBpbiB0aGUgY29uZmlnIGZpbGVzCmBj
b25maWcuaGAgd2FzIHNwbGl0IGludG8gYGJ1aWxkX2luZm8uaGAgYW5kIGBtYmVkdGxzX2NvbmZp
Zy5oYC4KQWxzbywgaWYgeW91IGhhdmUgYSBjdXN0b20gY29uZmlndXJhdGlvbiBmaWxlOgoKQSBj
b25maWcgZmlsZSB2ZXJzaW9uIHN5bWJvbCwgYE1CRURUTFNfQ09ORklHX1ZFUlNJT05gIHdhcyBp
bnRyb2R1Y2VkLgpEZWZpbmluZyBpdCB0byBhIHBhcnRpY3VsYXIgdmFsdWUgd2lsbCBlbnN1cmUg
dGhhdCBNYmVkIFRMUyBpbnRlcnByZXRzCnRoZSBjb25maWcgZmlsZSBpbiBhIHdheSB0aGF0J3Mg
Y29tcGF0aWJsZSB3aXRoIHRoZSBjb25maWcgZmlsZSBmb3JtYXQKdXNlZCBieSB0aGUgTWJlZCBU
TFMgcmVsZWFzZSB3aG9zZSBgTUJFRFRMU19WRVJTSU9OX05VTUJFUmAgaGFzIHRoZSBzYW1lCnZh
bHVlLgpUaGUgb25seSB2YWx1ZSBzdXBwb3J0ZWQgYnkgTWJlZCBUTFMgMy4wLjAgaXMgYDB4MDMw
MDAwMDBgLgoKIyMjIE1vc3Qgc3RydWN0dXJlIGZpZWxkcyBhcmUgbm93IHByaXZhdGUKCkRpcmVj
dCBhY2Nlc3MgdG8gZmllbGRzIG9mIHN0cnVjdHVyZXMgKGBzdHJ1Y3RgIHR5cGVzKSBkZWNsYXJl
ZCBpbiBwdWJsaWMKaGVhZGVycyBpcyBubyBsb25nZXIgc3VwcG9ydGVkLiBJbiBNYmVkIFRMUyAz
LCB0aGUgbGF5b3V0IG9mIHN0cnVjdHVyZXMgaXMgbm90CmNvbnNpZGVyZWQgcGFydCBvZiB0aGUg
c3RhYmxlIEFQSSwgYW5kIG1pbm9yIHZlcnNpb25zICgzLjEsIDMuMiwgZXRjLikgbWF5IGFkZCwK
cmVtb3ZlLCByZW5hbWUsIHJlb3JkZXIgb3IgY2hhbmdlIHRoZSB0eXBlIG9mIHN0cnVjdHVyZSBm
aWVsZHMuCgpUaGVyZSBpcyBhIHNtYWxsIG51bWJlciBvZiBleGNlcHRpb25zIHdoZXJlIHNvbWUg
ZmllbGRzIGFyZSBndWFyYW50ZWVkIHRvIHJlbWFpbgpzdGFibGUgdGhyb3VnaG91dCB0aGUgbGlm
ZXRpbWUgb2YgTWJlZCBUTFMgMy54LiBUaGVzZSBmaWVsZHMgYXJlIGV4cGxpY2l0bHkKZG9jdW1l
bnRlZCBhcyBwdWJsaWMuIFBsZWFzZSBub3RlIHRoYXQgZXZlbiBpZiBhbGwgdGhlIGZpZWxkcyBv
ZiBhIHN0cnVjdHVyZSBhcmUKcHVibGljLCBmdXR1cmUgdmVyc2lvbnMgbWF5IGFkZCBuZXcgZmll
bGRzLiBBbHNvLCBhcyBiZWZvcmUsIHNvbWUgcHVibGljIGZpZWxkcwpzaG91bGQgYmUgY29uc2lk
ZXJlZCByZWFkLW9ubHksIHNpbmNlIG1vZGlmeWluZyB0aGVtIG1heSBtYWtlIHRoZSBzdHJ1Y3R1
cmUKaW5jb25zaXN0ZW50OyBjaGVjayB0aGUgZG9jdW1lbnRhdGlvbiBpbiBlYWNoIGNhc2UuCgpB
dHRlbXB0aW5nIHRvIGFjY2VzcyBhIHByaXZhdGUgZmllbGQgZGlyZWN0bHkgd2lsbCByZXN1bHQg
aW4gYSBjb21waWxhdGlvbgplcnJvci4KCklmIHlvdSB3ZXJlIGFjY2Vzc2luZyBzdHJ1Y3R1cmUg
ZmllbGRzIGRpcmVjdGx5LCBhbmQgdGhlc2UgZmllbGRzIGFyZSBub3QKZG9jdW1lbnRlZCBhcyBw
dWJsaWMsIHlvdSBuZWVkIHRvIGNoYW5nZSB5b3VyIGNvZGUuIElmIGFuIGFjY2Vzc29yCihnZXR0
ZXIvc2V0dGVyKSBmdW5jdGlvbiBleGlzdHMsIHVzZSB0aGF0LiBEaXJlY3QgYWNjZXNzb3IgZnVu
Y3Rpb25zIGFyZSB1c3VhbGx5CmNhbGxlZCBgbWJlZHRsc188TU9EVUxFPl97Z2V0LHNldH1fPEZJ
RUxEPmAgb3IKYG1iZWR0bHNfPE1PRFVMRT5fPFNUUlVDVFVSRT5fe2dldCxzZXR9XzxGSUVMRD5g
LiBBY2Nlc3NvciBmdW5jdGlvbnMgdGhhdCBjaGFuZ2UKdGhlIGZvcm1hdCBtYXkgdXNlIGRpZmZl
cmVudCB2ZXJicywgZm9yIGV4YW1wbGUgYHJlYWRgL2B3cml0ZWAgZm9yIGZ1bmN0aW9ucwp0aGF0
IGltcG9ydC9leHBvcnQgZGF0YSBmcm9tL3RvIGEgdGV4dCBvciBieXRlIHN0cmluZy4KCklmIG5v
IGFjY2Vzc29yIGZ1bmN0aW9uIGV4aXN0cywgcGxlYXNlIG9wZW4gYW4gW2VuaGFuY2VtZW50IHJl
cXVlc3QgYWdhaW5zdCBNYmVkClRMU10oaHR0cHM6Ly9naXRodWIuY29tL01iZWQtVExTL21iZWR0
bHMvaXNzdWVzL25ldz90ZW1wbGF0ZT1mZWF0dXJlX3JlcXVlc3QubWQpCmFuZCBkZXNjcmliZSB5
b3VyIHVzZSBjYXNlLiBUaGUgTWJlZCBUTFMgZGV2ZWxvcG1lbnQgdGVhbSBpcyBhd2FyZSB0aGF0
IHNvbWUKdXNlZnVsIGFjY2Vzc29yIGZ1bmN0aW9ucyBhcmUgbWlzc2luZyBpbiB0aGUgMy4wIHJl
bGVhc2UsIGFuZCB3ZSBleHBlY3QgdG8gYWRkCnRoZW0gdG8gdGhlIGZpcnN0IG1pbm9yIHJlbGVh
c2UocykgKDMuMSwgZXRjLikuCgpBcyBhIGxhc3QgcmVzb3J0LCB5b3UgY2FuIGFjY2VzcyB0aGUg
ZmllbGQgYGZvb2Agb2YgYSBzdHJ1Y3R1cmUgYGJhcmAgYnkgd3JpdGluZwpgYmFyLk1CRURUTFNf
UFJJVkFURShmb28pYC4gTm90ZSB0aGF0IHlvdSBkbyBzbyBhdCB5b3VyIG93biByaXNrLCBzaW5j
ZSBzdWNoCmNvZGUgaXMgbGlrZWx5IHRvIGJyZWFrIGluIGEgZnV0dXJlIG1pbm9yIHZlcnNpb24g
b2YgTWJlZCBUTFMuIEluIHRoZSBNYmVkIFRMUwozLjYgTFRTIHRoaXMgd2lsbCB0ZW5kIHRvIGJl
IHNhZmVyIHRoYW4gaW4gYSBub3JtYWwgbWlub3IgcmVsZWFzZSBiZWNhdXNlIExUUwp2ZXJzaW9u
cyB0cnkgdG8gbWFpbnRhaW4gQUJJIHN0YWJpbGl0eS4KCiMjIyBNb3ZlIHBhcnQgb2YgdGltaW5n
IG1vZHVsZSBvdXQgb2YgdGhlIGxpYnJhcnkKClRoZSBjaGFuZ2UgYWZmZWN0cyB1c2VycyB3aG8g
dXNlIGFueSBvZiB0aGUgZm9sbG93aW5nIGZ1bmN0aW9uczoKYG1iZWR0bHNfdGltaW5nX3NlbGZf
dGVzdCgpYCwgYG1iZWR0bHNfaGFyZGNsb2NrX3BvbGwoKWAsCmBtYmVkdGxzX3RpbWluZ19oYXJk
Y2xvY2soKWAgYW5kIGBtYmVkdGxzX3NldF9hbGFybSgpYC4KCklmIHlvdSB3ZXJlIHJlbHlpbmcg
b24gdGhlc2UgZnVuY3Rpb25zLCB5b3UnbGwgbm93IG5lZWQgdG8gY2hhbmdlIHRvIHVzaW5nIHlv
dXIKcGxhdGZvcm0ncyBjb3JyZXNwb25kaW5nIGZ1bmN0aW9ucyBkaXJlY3RseS4KCiMjIyBEZXBy
ZWNhdGVkIG5ldC5oIGZpbGUgd2FzIHJlbW92ZWQKClRoZSBmaWxlIGBpbmNsdWRlL21iZWR0bHMv
bmV0LmhgIHdhcyByZW1vdmVkIGJlY2F1c2UgaXRzIG9ubHkgZnVuY3Rpb24gd2FzIHRvCmluY2x1
ZGUgYG1iZWR0bHMvbmV0X3NvY2tldHMuaGAgd2hpY2ggbm93IHNob3VsZCBiZSBpbmNsdWRlZCBk
aXJlY3RseS4KCiMjIyBSZW1vdmUgYE1CRURUTFNfQ0hFQ0tfUEFSQU1TYCBvcHRpb24KClRoaXMg
Y2hhbmdlIGRvZXMgbm90IGFmZmVjdCB1c2VycyB3aG8gdXNlIHRoZSBkZWZhdWx0IGNvbmZpZ3Vy
YXRpb247IGl0IG9ubHkKYWZmZWN0cyB1c2VycyB3aG8gZW5hYmxlZCB0aGF0IG9wdGlvbi4KClRo
ZSBvcHRpb24gYE1CRURUTFNfQ0hFQ0tfUEFSQU1TYCAoZGlzYWJsZWQgYnkgZGVmYXVsdCkgZW5h
YmxlZCBjZXJ0YWluIGtpbmRzCm9mIOKAnHBhcmFtZXRlciB2YWxpZGF0aW9u4oCdLiBJdCBjb3Zl
cmVkIHR3byBraW5kcyBvZiB2YWxpZGF0aW9uczoKCi0gSW4gc29tZSBmdW5jdGlvbnMgdGhhdCBy
ZXF1aXJlIGEgdmFsaWQgcG9pbnRlciwg4oCccGFyYW1ldGVyIHZhbGlkYXRpb27igJ0gY2hlY2tz
CnRoYXQgdGhlIHBvaW50ZXIgaXMgbm9uLW51bGwuIFdpdGggdGhlIGZlYXR1cmUgZGlzYWJsZWQs
IGEgbnVsbCBwb2ludGVyIGlzIG5vdAp0cmVhdGVkIGRpZmZlcmVudGx5IGZyb20gYW55IG90aGVy
IGludmFsaWQgcG9pbnRlciwgYW5kIHR5cGljYWxseSBsZWFkcyB0byBhCnJ1bnRpbWUgY3Jhc2gu
IDkwJSBvZiB0aGUgdXNlcyBvZiB0aGUgZmVhdHVyZSBhcmUgb2YgdGhpcyBraW5kLgotIEluIHNv
bWUgZnVuY3Rpb25zIHRoYXQgdGFrZSBhbiBlbnVtLWxpa2UgYXJndW1lbnQsIOKAnHBhcmFtZXRl
ciB2YWxpZGF0aW9u4oCdCmNoZWNrcyB0aGF0IHRoZSB2YWx1ZSBpcyBhIHZhbGlkIG9uZS4gV2l0
aCB0aGUgZmVhdHVyZSBkaXNhYmxlZCwgYW4gaW52YWxpZAp2YWx1ZSBjYXVzZXMgYSBzaWxlbnQg
ZGVmYXVsdCB0byBvbmUgb2YgdGhlIHZhbGlkIHZhbHVlcy4KClRoZSBkZWZhdWx0IHJlYWN0aW9u
IHRvIGEgZmFpbGVkIGNoZWNrIHdhcyB0byBjYWxsIGEgZnVuY3Rpb24KYG1iZWR0bHNfcGFyYW1f
ZmFpbGVkKClgIHdoaWNoIHRoZSBhcHBsaWNhdGlvbiBoYWQgdG8gcHJvdmlkZS4gSWYgdGhpcyBm
dW5jdGlvbgpyZXR1cm5lZCwgaXRzIGNhbGxlciByZXR1cm5lZCBhbiBlcnJvciBgTUJFRFRMU19F
UlJfeHh4X0JBRF9JTlBVVF9EQVRBYC4KClRoaXMgZmVhdHVyZSB3YXMgb25seSB1c2VkIGluIHNv
bWUgY2xhc3NpYyAobm9uLVBTQSkgY3J5cHRvZ3JhcGh5IG1vZHVsZXMuIEl0Cndhcwpub3QgdXNl
ZCBpbiBYLjUwOSwgVExTIG9yIGluIFBTQSBjcnlwdG8sIGFuZCBpdCB3YXMgbm90IGltcGxlbWVu
dGVkIGluIGFsbApjbGFzc2ljIGNyeXB0byBtb2R1bGVzLgoKVGhpcyBmZWF0dXJlIGhhcyBiZWVu
IHJlbW92ZWQuIFRoZSBsaWJyYXJ5IG5vIGxvbmdlciBjaGVja3MgZm9yIE5VTEwgcG9pbnRlcnM7
CmNoZWNrcyBmb3IgZW51bS1saWtlIGFyZ3VtZW50cyB3aWxsIGJlIGtlcHQgb3IgcmUtaW50cm9k
dWNlZCBvbiBhIGNhc2UtYnktY2FzZQpiYXNpcywgYnV0IHRoZWlyIHByZXNlbmNlIHdpbGwgbm8g
bG9uZ2VyIGJlIGRlcGVuZGVudCBvbiBhIGNvbXBpbGUtdGltZSBvcHRpb24uCgpWYWxpZGF0aW9u
IG9mIGVudW0tbGlrZSB2YWx1ZXMgaXMgc29tZXdoYXQgdXNlZnVsLCBidXQgbm90IGV4dHJlbWVs
eSBpbXBvcnRhbnQsCmJlY2F1c2UgdGhlIHBhcmFtZXRlcnMgY29uY2VybmVkIGFyZSB1c3VhbGx5
IGNvbnN0YW50cyBpbiBhcHBsaWNhdGlvbnMuCgpGb3IgbW9yZSBpbmZvcm1hdGlvbiBzZWUgaXNz
dWUgIzQzMTMuCiMjIyBSZW1vdmUgdGhlIGBNQkVEVExTX1RFU1RfTlVMTF9FTlRST1BZYCBjb25m
aWd1cmF0aW9uIG9wdGlvbgoKVGhpcyBkb2VzIG5vdCBhZmZlY3QgdXNlcnMgd2hvIHVzZSB0aGUg
ZGVmYXVsdCBgbWJlZHRsc19jb25maWcuaGAsIGFzIHRoaXMKb3B0aW9uIHdhcwphbHJlYWR5IG9m
ZiBieSBkZWZhdWx0LgoKSWYgeW91IHdlcmUgdXNpbmcgdGhlIGBNQkVEVExTX1RFU1RfTlVMTF9F
TlRST1BZYCBvcHRpb24gYW5kIHlvdXIgcGxhdGZvcm0KZG9lc24ndCBoYXZlIGFueSBlbnRyb3B5
IHNvdXJjZSwgeW91IHNob3VsZCB1c2UgYE1CRURUTFNfRU5UUk9QWV9OVl9TRUVEYAphbmQgbWFr
ZSBzdXJlIHlvdXIgZGV2aWNlIGlzIHByb3Zpc2lvbmVkIHdpdGggYSBzdHJvbmcgcmFuZG9tIHNl
ZWQuCkFsdGVybmF0aXZlbHksIGZvciB0ZXN0aW5nIHB1cnBvc2VzIG9ubHksIHlvdSBjYW4gY3Jl
YXRlIGFuZCByZWdpc3RlciBhIGZha2UKZW50cm9weSBmdW5jdGlvbi4KCiMjIyBSZW1vdmUgdGhl
IEhBVkVHRSBtb2R1bGUKClRoaXMgZG9lc24ndCBhZmZlY3QgcGVvcGxlIHVzaW5nIHRoZSBkZWZh
dWx0IGNvbmZpZ3VyYXRpb24gYXMgaXQgd2FzIGFscmVhZHkKZGlzYWJsZWQgYnkgZGVmYXVsdC4K
ClRoaXMgb25seSBhZmZlY3RzIHVzZXJzIHdobyBjYWxsZWQgdGhlIEhBVkVHRSBtb2R1bGVzIGRp
cmVjdGx5IChub3QKcmVjb21tZW5kZWQpLCBvciB1c2VycyB3aG8gdXNlZCBpdCB0aHJvdWdoIHRo
ZSBlbnRyb3B5IG1vZHVsZSBidXQgaGFkIGl0IGFzIHRoZQpvbmx5IHNvdXJjZSBvZiBlbnRyb3B5
LiBJZiB5b3UncmUgaW4gdGhhdCBjYXNlLCBwbGVhc2UgZGVjbGFyZSBPUyBvciBoYXJkd2FyZQpS
TkcgaW50ZXJmYWNlcyB3aXRoIGBtYmVkdGxzX2VudHJvcHlfYWRkX3NvdXJjZSgpYCBhbmQvb3Ig
dXNlIGFuIGVudHJvcHkgc2VlZApmaWxlIGNyZWF0ZWQgc2VjdXJlbHkgZHVyaW5nIGRldmljZSBw
cm92aXNpb25pbmcuIFNlZQo8aHR0cHM6Ly9tYmVkLXRscy5yZWFkdGhlZG9jcy5pby9lbi9sYXRl
c3Qva2IvaG93LXRvL2FkZC1lbnRyb3B5LXNvdXJjZXMtdG8tCmVudHJvcHktcG9vbD4gZm9yIG1v
cmUKaW5mb3JtYXRpb24uCgojIyMgUmVtb3ZlIGhlbHBlcnMgZm9yIHRoZSB0cmFuc2l0aW9uIGZy
b20gTWJlZCBUTFMgMS4zIHRvIE1iZWQgVExTIDIuMAoKVGhpcyBvbmx5IGFmZmVjdHMgcGVvcGxl
IHdobyd2ZSBiZWVuIHVzaW5nIE1iZWQgVExTIHNpbmNlIGJlZm9yZSB2ZXJzaW9uIDIuMAphbmQg
c3RpbGwgcmVsaWVkIG9uIGBjb21wYXQtMS4zLmhgIGluIHRoZWlyIGNvZGUuCgpQbGVhc2UgdXNl
IHRoZSBuZXcgbmFtZXMgZGlyZWN0bHkgaW4geW91ciBjb2RlOyBgc2NyaXB0cy9yZW5hbWUucGxg
IChmcm9tIGFueQpvZiB0aGUgMi54IHJlbGVhc2VzIOKAlCBubyBsb25nZXIgaW5jbHVkZWQgaW4g
My4wKSBtaWdodCBoZWxwIHlvdSBkbyB0aGF0LgoKIyMgTG93LWxldmVsIGNyeXB0bwoKUGxlYXNl
IGFsc28gcmVmZXIgdG8gdGhlIHNlY3Rpb24gW0hpZ2gtbGV2ZWwgY3J5cHRvXSgjaGlnaC1sZXZl
bC1jcnlwdG8pIGZvcgpjaGFuZ2VzIHRoYXQgY291bGQgc2l0IGluIGVpdGhlciBjYXRlZ29yeS4K
CiMjIyBEZXByZWNhdGVkIGZ1bmN0aW9ucyB3ZXJlIHJlbW92ZWQgZnJvbSBiaWdudW0KClRoZSBm
dW5jdGlvbiBgbWJlZHRsc19tcGlfaXNfcHJpbWUoKWAgd2FzIHJlbW92ZWQuIFBsZWFzZSB1c2UK
YG1iZWR0bHNfbXBpX2lzX3ByaW1lX2V4dCgpYCBpbnN0ZWFkIHdoaWNoIGFkZGl0aW9uYWxseSBh
bGxvd3Mgc3BlY2lmeWluZyB0aGUKbnVtYmVyIG9mIE1pbGxlci1SYWJpbiByb3VuZHMuCgojIyMg
RGVwcmVjYXRlZCBmdW5jdGlvbnMgd2VyZSByZW1vdmVkIGZyb20gRFJCR3MKClRoZSBmdW5jdGlv
bnMgYG1iZWR0bHNfY3RyX2RyYmdfdXBkYXRlX3JldCgpYCBhbmQKYG1iZWR0bHNfaG1hY19kcmJn
X3VwZGF0ZV9yZXQoKWAKd2VyZSByZW5hbWVkIHRvIHJlcGxhY2UgdGhlIGNvcnJlc3BvbmRpbmcg
ZnVuY3Rpb25zIHdpdGhvdXQgYF9yZXRgIGFwcGVuZGVkLgpQbGVhc2UgY2FsbAp0aGUgbmFtZSB3
aXRob3V0IGBfcmV0YCBhcHBlbmRlZCBhbmQgY2hlY2sgdGhlIHJldHVybiB2YWx1ZS4KCiMjIyBE
ZXByZWNhdGVkIGhleC1lbmNvZGVkIHByaW1lcyB3ZXJlIHJlbW92ZWQgZnJvbSBESE0KClRoZSBt
YWNyb3MgYE1CRURUTFNfREhNX1JGQzUxMTRfTU9EUF8yMDQ4X1BgLCBgTUJFRFRMU19ESE1fUkZD
NTExNF9NT0RQXzIwNDhfR2AsCmBNQkVEVExTX0RITV9SRkMzNTI2X01PRFBfMjA0OF9QYCwgYE1C
RURUTFNfREhNX1JGQzM1MjZfTU9EUF8yMDQ4X0dgLApgTUJFRFRMU19ESE1fUkZDMzUyNl9NT0RQ
XzMwNzJfUGAsIGBNQkVEVExTX0RITV9SRkMzNTI2X01PRFBfMzA3Ml9HYCwKYE1CRURUTFNfREhN
X1JGQzM1MjZfTU9EUF80MDk2X1AgYGFuZCBgTUJFRFRMU19ESE1fUkZDMzUyNl9NT0RQXzQwOTZf
R2Agd2VyZQpyZW1vdmVkLiBUaGUgcHJpbWVzIGZyb20gUkZDIDUxMTQgYXJlIGRlcHJlY2F0ZWQg
YmVjYXVzZSB0aGVpciBkZXJpdmF0aW9uIGlzIG5vdApkb2N1bWVudGVkIGFuZCB0aGVyZWZvcmUg
dGhlaXIgdXNhZ2UgY29uc3RpdHV0ZXMgYSBzZWN1cml0eSByaXNrOyB0aGV5IGFyZSBmdWxseQpy
ZW1vdmVkIGZyb20gdGhlIGxpYnJhcnkuIFBsZWFzZSB1c2UgcGFyYW1ldGVycyBmcm9tIFJGQyAz
NTI2IChzdGlsbCBpbiB0aGUKbGlicmFyeSwgb25seSBpbiBiaW5hcnkgZm9ybSkgb3IgUkZDIDc5
MTkgKGFsc28gYXZhaWxhYmxlIGluIHRoZSBsaWJyYXJ5KSBvcgpvdGhlciB0cnVzdGVkIHNvdXJj
ZXMgaW5zdGVhZC4KCiMjIyBEZXByZWNhdGVkIGZ1bmN0aW9ucyB3ZXJlIHJlbW92ZWQgZnJvbSBo
YXNoaW5nIG1vZHVsZXMKTW9kdWxlczogTUQ1LCBTSEExLCBTSEEyNTYsIFNIQTUxMiwgTUQuCgot
IFRoZSBmdW5jdGlvbnMgYG1iZWR0bHNfeHh4X3N0YXJ0c19yZXQoKWAsIGBtYmVkdGxzX3h4eF91
cGRhdGVfcmV0KClgLAogIGBtYmVkdGxzX3h4eF9maW5pc2hfcmV0KClgIGFuZCBgbWJlZHRsc194
eHhfcmV0KClgIHdlcmUgcmVuYW1lZCB0byByZXBsYWNlCiAgdGhlIGNvcnJlc3BvbmRpbmcgZnVu
Y3Rpb25zIHdpdGhvdXQgYF9yZXRgIGFwcGVuZGVkLiBQbGVhc2UgY2FsbCB0aGUgbmFtZQogIHdp
dGhvdXQgYF9yZXRgIGFwcGVuZGVkIGFuZCBjaGVjayB0aGUgcmV0dXJuIHZhbHVlLgotIFRoZSBm
dW5jdGlvbiBgbWJlZHRsc19tZF9pbml0X2N0eCgpYCB3YXMgcmVtb3ZlZDsgcGxlYXNlIHVzZQog
IGBtYmVkdGxzX21kX3NldHVwKClgIGluc3RlYWQuCi0gVGhlIGZ1bmN0aW9ucyBgbWJlZHRsc194
eHhfcHJvY2VzcygpYCB3ZXJlIHJlbW92ZWQuIFlvdSBub3JtYWxseSBkb24ndCBuZWVkCiAgdG8g
Y2FsbCB0aGF0IGZyb20gYXBwbGljYXRpb24gY29kZS4gSG93ZXZlciBpZiB5b3UgZG8gKG9yIGlm
IHlvdSB3YW50IHRvCiAgcHJvdmlkZSB5b3VyIG93biB2ZXJzaW9uIG9mIHRoYXQgZnVuY3Rpb24p
LCBwbGVhc2UgdXNlCiAgYG1iZWR0bHNfaW50ZXJuYWxfeHh4X3Byb2Nlc3MoKWAgaW5zdGVhZCwg
YW5kIGNoZWNrIHRoZSByZXR1cm4gdmFsdWUuCgojIyMgQ2hhbmdlIGBNQkVEVExTX0VDUF9GSVhF
RF9QT0lOVF9PUFRJTWAgYmVoYXZpb3IKClRoZSBvcHRpb24gYE1CRURUTFNfRUNQX0ZJWEVEX1BP
SU5UX09QVElNYCBub3cgaW5jcmVhc2VzIGNvZGUgc2l6ZSBhbmQgaXQgZG9lcwpub3QgaW5jcmVh
c2UgcGVhayBSQU0gdXNhZ2UgYW55bW9yZS4KCklmIHlvdSBhcmUgbGltaXRlZCBieSBjb2RlIHNp
emUsIHlvdSBjYW4gZGVmaW5lIGBNQkVEVExTX0VDUF9GSVhFRF9QT0lOVF9PUFRJTWAKdG8gYDBg
IGluIHlvdXIgY29uZmlnIGZpbGUuIFRoZSBpbXBhY3QgZGVwZW5kcyBvbiB0aGUgbnVtYmVyIGFu
ZCBzaXplIG9mCmVuYWJsZWQgY3VydmVzLiBGb3IgZXhhbXBsZSwgZm9yIFAtMjU2IHRoZSBkaWZm
ZXJlbmNlIGlzIDFLQjsgc2VlIHRoZQpkb2N1bWVudGF0aW9uCm9mIHRoaXMgb3B0aW9uIGZvciBk
ZXRhaWxzLgoKIyMjIFNlcGFyYXRlZCBgTUJFRFRMU19TSEEyMjRfQ2AgYW5kIGBNQkVEVExTX1NI
QTI1Nl9DYAoKVGhpcyBkb2VzIG5vdCBhZmZlY3QgdXNlcnMgd2hvIHVzZSB0aGUgZGVmYXVsdCBg
bWJlZHRsc19jb25maWcuaGAuCmBNQkVEVExTX1NIQTI1Nl9DYAp3YXMgZW5hYmxlZCBieSBkZWZh
dWx0LiBOb3cgYm90aCBgTUJFRFRMU19TSEEyNTZfQ2AgYW5kIGBNQkVEVExTX1NIQTIyNF9DYCBh
cmUKZW5hYmxlZC4KCklmIHlvdSB3ZXJlIHVzaW5nIGN1c3RvbSBjb25maWcgZmlsZSB3aXRoIGBN
QkVEVExTX1NIQTI1Nl9DYCBlbmFibGVkLCB0aGVuCnlvdSB3aWxsIG5lZWQgdG8gYWRkIGAjZGVm
aW5lIE1CRURUTFNfU0hBMjI0X0NgIG9wdGlvbiB0byB5b3VyIGNvbmZpZy4KQ3VycmVudCB2ZXJz
aW9uIG9mIHRoZSBsaWJyYXJ5IGRvZXMgbm90IHN1cHBvcnQgZW5hYmxpbmcgYE1CRURUTFNfU0hB
MjU2X0NgCndpdGhvdXQgYE1CRURUTFNfU0hBMjI0X0NgLgoKIyMjIFJlcGxhY2VkIGBNQkVEVExT
X1NIQTUxMl9OT19TSEEzODRgIHdpdGggYE1CRURUTFNfU0hBMzg0X0NgCgpUaGlzIGRvZXMgbm90
IGFmZmVjdCB1c2VycyB3aG8gdXNlIHRoZSBkZWZhdWx0IGBtYmVkdGxzX2NvbmZpZy5oYC4KYE1C
RURUTFNfU0hBNTEyX05PX1NIQTM4NGAgd2FzIGRpc2FibGVkIGJ5IGRlZmF1bHQsIG5vdyBgTUJF
RFRMU19TSEEzODRfQ2AgaXMKZW5hYmxlZCBieSBkZWZhdWx0LgoKSWYgeW91IHdlcmUgdXNpbmcg
YSBjb25maWcgZmlsZSB3aXRoIGJvdGggYE1CRURUTFNfU0hBNTEyX0NgIGFuZApNQkVEVExTX1NI
QTUxMl9OT19TSEEzODQsIHRoZW4ganVzdCByZW1vdmUgdGhlIGBNQkVEVExTX1NIQTUxMl9OT19T
SEEzODRgLgpJZiB5b3Ugd2VyZSB1c2luZyBhIGNvbmZpZyBmaWxlIHdpdGggYE1CRURUTFNfU0hB
NTEyX0NgIGFuZCB3aXRob3V0CmBNQkVEVExTX1NIQTUxMl9OT19TSEEzODRgIGFuZCB5b3UgbmVl
ZCB0aGUgU0hBLTM4NCBhbGdvcml0aG0sIHRoZW4gYWRkCmAjZGVmaW5lIE1CRURUTFNfU0hBMzg0
X0NgIHRvIHlvdXIgY29uZmlnIGZpbGUuCgojIyMgR0NNIG11bHRpcGFydCBpbnRlcmZhY2U6IGFw
cGxpY2F0aW9uIGNoYW5nZXMKClRoZSBHQ00gbW9kdWxlIG5vdyBzdXBwb3J0cyBhcmJpdHJhcnkg
Y2h1bmtlZCBpbnB1dCBpbiB0aGUgbXVsdGlwYXJ0IGludGVyZmFjZS4KVGhpcyBjaGFuZ2VzIHRo
ZSBpbnRlcmZhY2UgZm9yIGFwcGxpY2F0aW9ucyB1c2luZyB0aGUgR0NNIG1vZHVsZSBkaXJlY3Rs
eSBmb3IKbXVsdGlwYXJ0IG9wZXJhdGlvbnMuCkFwcGxpY2F0aW9ucyB1c2luZyBvbmUtc2hvdCBH
Q00gb3IgdXNpbmcgR0NNIHZpYSB0aGUgYG1iZWR0bHNfY2lwaGVyX3h4eGAgb3IKYHBzYV9hZWFk
X3h4eGAgaW50ZXJmYWNlcyBkbyBub3QgcmVxdWlyZSBhbnkgY2hhbmdlcy4KCiMjIyBHQ00gaW50
ZXJmYWNlIGNoYW5nZXM6IGltcGFjdCBmb3IgYWx0ZXJuYXRpdmUgaW1wbGVtZW50YXRpb25zCgpU
aGUgR0NNIG11bHRpcGFydCBpbnRlcmZhY2UgaGFzIGNoYW5nZWQgYXMgZGVzY3JpYmVkIGluIFvi
gJxHQ00gbXVsdGlwYXJ0CmludGVyZmFjZTogYXBwbGljYXRpb24gY2hhbmdlc+KAnV0oI2djbS1t
dWx0aXBhcnQtaW50ZXJmYWNlLWFwcGxpY2F0aW9uLWNoYW5nZXMpLgpUaGUgY29uc2VxdWVuY2Vz
IGZvciBhbiBhbHRlcm5hdGl2ZSBpbXBsZW1lbnRhdGlvbiBvZiBHQ00gKGBNQkVEVExTX0dDTV9B
TFRgKQphcmUgYXMgZm9sbG93czoKCiMjIyBUaGUgY29uZmlndXJhdGlvbiBvcHRpb24gYE1CRURU
TFNfRUNQX05PX0lOVEVSTkFMX1JOR2Agd2FzIHJlbW92ZWQKClRoaXMgZG9lc24ndCBhZmZlY3Qg
dXNlcnMgb2YgdGhlIGRlZmF1bHQgY29uZmlndXJhdGlvbjsgaXQgb25seSBhZmZlY3RzIHBlb3Bs
ZQp3aG8gd2VyZSBleHBsaWNpdGx5IHNldHRpbmcgdGhpcyBvcHRpb24uCgpUaGlzIHdhcyBhIHRy
YWRlLW9mZiBiZXR3ZWVuIGNvZGUgc2l6ZSBhbmQgY291bnRlcm1lYXN1cmVzOyBpdCBpcyBubyBs
b25nZXIKcmVsZXZhbnQgYXMgdGhlIGNvdW50ZXJtZWFzdXJlIGlzIG5vdyBhbHdheXMgb24gYXQg
bm8gY29zdCBpbiBjb2RlIHNpemUuCgojIyMgU0hBLTUxMiBhbmQgU0hBLTI1NiBvdXRwdXQgdHlw
ZSBjaGFuZ2UKClRoZSBvdXRwdXQgcGFyYW1ldGVyIG9mIGBtYmVkdGxzX3NoYTI1Nl9maW5pc2go
KWAsIGBtYmVkdGxzX3NoYTI1NigpYCwKYG1iZWR0bHNfc2hhNTEyX2ZpbmlzaCgpYCwgYG1iZWR0
bHNfc2hhNTEyKClgIG5vdyBoYXMgYSBwb2ludGVyIHR5cGUgcmF0aGVyIHRoYW4KYXJyYXkgdHlw
ZS4gVGhpcyBtYWtlcyBubyBkaWZmZXJlbmNlIGluIHRlcm1zIG9mIEMgc2VtYW50aWNzLCBidXQg
cmVtb3ZlcwpzcHVyaW91cyB3YXJuaW5ncyBpbiBzb21lIGNvbXBpbGVycyB3aGVuIG91dHB1dHRp
bmcgYSBTSEEtMzg0IGhhc2ggaW50byBhCjQ4LWJ5dGUgYnVmZmVyIG9yIGEgU0hBLTIyNCBoYXNo
IGludG8gYSAyOC1ieXRlIGJ1ZmZlci4KClRoaXMgbWFrZXMgbm8gZGlmZmVyZW5jZSB0byBhIHZh
c3QgbWFqb3JpdHkgb2YgYXBwbGljYXRpb25zLiBJZiB5b3VyIGNvZGUgdGFrZXMKYSBwb2ludGVy
IHRvIG9uZSBvZiB0aGVzZSBmdW5jdGlvbnMsIHlvdSBtYXkgbmVlZCB0byBjaGFuZ2UgdGhlIHR5
cGUgb2YgdGhlCnBvaW50ZXIuCgpBbHRlcm5hdGl2ZSBpbXBsZW1lbnRhdGlvbnMgb2YgdGhlIFNI
QTI1NiBhbmQgU0hBNTEyIG1vZHVsZXMgbXVzdCBhZGp1c3QgdGhlaXIKZnVuY3Rpb25zJyBwcm90
b3R5cGUgYWNjb3JkaW5nbHkuCgojIyMgRGVwcmVjYXRlZCBlcnJvciBjb2RlcyBmb3IgaGFyZHdh
cmUgZmFpbHVyZXMgd2VyZSByZW1vdmVkCgotIFRoZSBtYWNyb3MgYE1CRURUTFNfRVJSX3h4eF9G
RUFUVVJFX1VOQVZBSUxBQkxFYCBmcm9tIHZhcmlvdXMgY3J5cHRvIG1vZHVsZXMKICB3ZXJlIHJl
bW92ZWQ7IGBNQkVEVExTX0VSUl9QTEFURk9STV9GRUFUVVJFX1VOU1VQUE9SVEVEYCBpcyBub3cg
dXNlZAogIGluc3RlYWQuCi0gVGhlIG1hY3JvIGBNQkVEVExTX0VSUl9SU0FfVU5TVVBQT1JURURf
T1BFUkFUSU9OYCB3YXMgcmVtb3ZlZDsKICBgTUJFRFRMU19FUlJfUExBVEZPUk1fRkVBVFVSRV9V
TlNVUFBPUlRFRGAgaXMgbm93IHVzZWQgaW5zdGVhZC4KLSBUaGUgbWFjcm9zIGBNQkVEVExTX0VS
Ul94eHhfSFdfQUNDRUxfRkFJTEVEYCBmcm9tIHZhcmlvdXMgY3J5cHRvIG1vZHVsZXMKICB3ZXJl
IHJlbW92ZWQ7IGBNQkVEVExTX0VSUl9QTEFURk9STV9IV19BQ0NFTF9GQUlMRURgIGlzIG5vdyB1
c2VkIGluc3RlYWQuCgojIyMgRGVwcmVjYXRlZCBlcnJvciBjb2RlcyBmb3IgaW52YWxpZCBpbnB1
dCBkYXRhIHdlcmUgcmVtb3ZlZAoKLSBUaGUgbWFjcm9zIGBNQkVEVExTX0VSUl94eHhfSU5WQUxJ
RF9LRVlfTEVOR1RIYCBmcm9tIEFSSUEgYW5kIENhbWVsbGlhCiAgbW9kdWxlcyB3ZXJlIHJlbW92
ZWQ7IGBNQkVEVExTX0VSUl94eHhfQkFEX0lOUFVUX0RBVEFgIGlzIG5vdyB1c2VkIGluc3RlYWQu
CgojIyMgUmVtb3ZlIHRoZSBtb2RlIHBhcmFtZXRlciBmcm9tIFJTQSBmdW5jdGlvbnMKClRoaXMg
YWZmZWN0cyBhbGwgdXNlcnMgd2hvIHVzZSB0aGUgUlNBIGVuY3J5cHQsIGRlY3J5cHQsIHNpZ24g
YW5kCnZlcmlmeSBBUElzLgoKVGhlIFJTQSBtb2R1bGUgbm8gbG9uZ2VyIHN1cHBvcnRzIHByaXZh
dGUta2V5IG9wZXJhdGlvbnMgd2l0aCB0aGUgcHVibGljIGtleSBvcgp2aWNlIHZlcnNhLiBBcyBh
IGNvbnNlcXVlbmNlLCBSU0Egb3BlcmF0aW9uIGZ1bmN0aW9ucyBubyBsb25nZXIgaGF2ZSBhIG1v
ZGUKcGFyYW1ldGVyLiBJZiB5b3Ugd2VyZSBjYWxsaW5nIFJTQSBvcGVyYXRpb25zIHdpdGggdGhl
IG5vcm1hbCBtb2RlIChwdWJsaWMga2V5CmZvciB2ZXJpZmljYXRpb24gb3IgZW5jcnlwdGlvbiwg
cHJpdmF0ZSBrZXkgZm9yIHNpZ25hdHVyZSBvciBkZWNyeXB0aW9uKSwgcmVtb3ZlCnRoZSBgTUJF
RFRMU19SU0FfUFVCTElDYCBvciBgTUJFRFRMU19SU0FfUFJJVkFURWAgYXJndW1lbnQuIElmIHlv
dSB3ZXJlIGNhbGxpbmcKUlNBIG9wZXJhdGlvbnMgd2l0aCB0aGUgd3JvbmcgbW9kZSwgd2hpY2gg
cmFyZWx5IG1ha2VzIHNlbnNlIGZyb20gYSBzZWN1cml0eQpwZXJzcGVjdGl2ZSwgdGhpcyBpcyBu
byBsb25nZXIgc3VwcG9ydGVkLgoKIyMjIERlcHJlY2F0ZWQgZnVuY3Rpb25zIHdlcmUgcmVtb3Zl
ZCBmcm9tIEFFUwoKVGhlIGZ1bmN0aW9ucyBgbWJlZHRsc19hZXNfZW5jcnlwdCgpYCBhbmQgYG1i
ZWR0bHNfYWVzX2RlY3J5cHQoKWAgd2VyZQpyZW1vdmVkLgoKSWYgeW91J3JlIHNpbXBseSB1c2lu
ZyB0aGUgQUVTIG1vZHVsZSwgeW91IHNob3VsZCBiZSBjYWxsaW5nIHRoZSBoaWdoZXItbGV2ZWwK
ZnVuY3Rpb25zIGBtYmVkdGxzX2Flc19jcnlwdF94eHgoKWAuCgpJZiB5b3UncmUgcHJvdmlkaW5n
IGFuIGFsdGVybmF0aXZlIGltcGxlbWVudGF0aW9uIHVzaW5nCmBNQkVEVExTX0FFU19FTkNSWVBU
X0FMVGAgb3IgYE1CRURUTFNfQUVTX0RFQ1JZUFRfQUxUYCwgeW91IHNob3VsZCBiZQpyZXBsYWNp
bmcgdGhlIHJlbW92ZWQgZnVuY3Rpb25zIHdpdGggYG1iZWR0bHNfaW50ZXJuYWxfYWVzX2VuY3J5
cHQoKWAgYW5kCmBtYmVkdGxzX2ludGVybmFsX2Flc19kZWNyeXB0KClgIHJlc3BlY3RpdmVseS4K
CiMjIyBEZXByZWNhdGVkIGZ1bmN0aW9ucyB3ZXJlIHJlbW92ZWQgZnJvbSBFQ0RTQQoKVGhlIGZ1
bmN0aW9ucyBgbWJlZHRsc19lY2RzYV93cml0ZV9zaWduYXR1cmVfZGV0KClgIGFuZApgbWJlZHRs
c19lY2RzYV9zaWduX2RldCgpYCB3ZXJlIHJlbW92ZWQuIFRoZXkgd2VyZSBzdXBlcnNlZGVkIGJ5
CmBtYmVkdGxzX2VjZHNhX3dyaXRlX3NpZ25hdHVyZSgpYCBhbmQgYG1iZWR0bHNfZWNkc2Ffc2ln
bl9kZXRfZXh0KClgCnJlc3BlY3RpdmVseS4KCiMjIyBSZW5hbWUgYG1iZWR0bHNfKl9yZXQoKWAg
Y3J5cHRvZ3JhcGh5IGZ1bmN0aW9ucyB3aG9zZSBkZXByZWNhdGVkIHZhcmlhbnRzCmhhdmUgYmVl
biByZW1vdmVkCgpUaGlzIGNoYW5nZSBhZmZlY3RzIHVzZXJzIHdobyB3ZXJlIHVzaW5nIHRoZSBg
bWJlZHRsc18qX3JldCgpYCBjcnlwdG9ncmFwaHkKZnVuY3Rpb25zLgoKVGhvc2UgZnVuY3Rpb25z
IHdlcmUgY3JlYXRlZCBiYXNlZCBvbiBub3ctZGVwcmVjYXRlZCBmdW5jdGlvbnMgYWNjb3JkaW5n
IHRvIGEKcmVxdWlyZW1lbnQgdGhhdCBhIGZ1bmN0aW9uIG5lZWRzIHRvIHJldHVybiBhIHZhbHVl
LiBUaGlzIGNoYW5nZSBicmluZ3MgYmFjayB0aGUKb3JpZ2luYWwgbmFtZXMgb2YgdGhvc2UgZnVu
Y3Rpb25zLiBUaGUgcmVuYW1lZCBmdW5jdGlvbnMgYXJlOgoKfCBuYW1lIGJlZm9yZSB0aGlzIGNo
YW5nZSAgICAgICAgfCBhZnRlciB0aGUgY2hhbmdlICAgICAgICAgICB8CnwtLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLXwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tfAp8IGBtYmVk
dGxzX2N0cl9kcmJnX3VwZGF0ZV9yZXRgICB8IGBtYmVkdGxzX2N0cl9kcmJnX3VwZGF0ZWAgIHwK
fCBgbWJlZHRsc19obWFjX2RyYmdfdXBkYXRlX3JldGAgfCBgbWJlZHRsc19obWFjX2RyYmdfdXBk
YXRlYCB8CnwgYG1iZWR0bHNfbWQ1X3N0YXJ0c19yZXRgICAgICAgIHwgYG1iZWR0bHNfbWQ1X3N0
YXJ0c2AgICAgICAgfAp8IGBtYmVkdGxzX21kNV91cGRhdGVfcmV0YCAgICAgICB8IGBtYmVkdGxz
X21kNV91cGRhdGVgICAgICAgIHwKfCBgbWJlZHRsc19tZDVfZmluaXNoX3JldGAgICAgICAgfCBg
bWJlZHRsc19tZDVfZmluaXNoYCAgICAgICB8CnwgYG1iZWR0bHNfbWQ1X3JldGAgICAgICAgICAg
ICAgIHwgYG1iZWR0bHNfbWQ1YCAgICAgICAgICAgICAgfAp8IGBtYmVkdGxzX3JpcGVtZDE2MF9z
dGFydHNfcmV0YCB8IGBtYmVkdGxzX3JpcGVtZDE2MF9zdGFydHNgIHwKfCBgbWJlZHRsc19yaXBl
bWQxNjBfdXBkYXRlX3JldGAgfCBgbWJlZHRsc19yaXBlbWQxNjBfdXBkYXRlYCB8CnwgYG1iZWR0
bHNfcmlwZW1kMTYwX2ZpbmlzaF9yZXRgIHwgYG1iZWR0bHNfcmlwZW1kMTYwX2ZpbmlzaGAgfAp8
IGBtYmVkdGxzX3JpcGVtZDE2MF9yZXRgICAgICAgICB8IGBtYmVkdGxzX3JpcGVtZDE2MGAgICAg
ICAgIHwKfCBgbWJlZHRsc19zaGExX3N0YXJ0c19yZXRgICAgICAgfCBgbWJlZHRsc19zaGExX3N0
YXJ0c2AgICAgICB8CnwgYG1iZWR0bHNfc2hhMV91cGRhdGVfcmV0YCAgICAgIHwgYG1iZWR0bHNf
c2hhMV91cGRhdGVgICAgICAgfAp8IGBtYmVkdGxzX3NoYTFfZmluaXNoX3JldGAgICAgICB8IGBt
YmVkdGxzX3NoYTFfZmluaXNoYCAgICAgIHwKfCBgbWJlZHRsc19zaGExX3JldGAgICAgICAgICAg
ICAgfCBgbWJlZHRsc19zaGExYCAgICAgICAgICAgICB8CnwgYG1iZWR0bHNfc2hhMjU2X3N0YXJ0
c19yZXRgICAgIHwgYG1iZWR0bHNfc2hhMjU2X3N0YXJ0c2AgICAgfAp8IGBtYmVkdGxzX3NoYTI1
Nl91cGRhdGVfcmV0YCAgICB8IGBtYmVkdGxzX3NoYTI1Nl91cGRhdGVgICAgIHwKfCBgbWJlZHRs
c19zaGEyNTZfZmluaXNoX3JldGAgICAgfCBgbWJlZHRsc19zaGEyNTZfZmluaXNoYCAgICB8Cnwg
YG1iZWR0bHNfc2hhMjU2X3JldGAgICAgICAgICAgIHwgYG1iZWR0bHNfc2hhMjU2YCAgICAgICAg
ICAgfAp8IGBtYmVkdGxzX3NoYTUxMl9zdGFydHNfcmV0YCAgICB8IGBtYmVkdGxzX3NoYTUxMl9z
dGFydHNgICAgIHwKfCBgbWJlZHRsc19zaGE1MTJfdXBkYXRlX3JldGAgICAgfCBgbWJlZHRsc19z
aGE1MTJfdXBkYXRlYCAgICB8CnwgYG1iZWR0bHNfc2hhNTEyX2ZpbmlzaF9yZXRgICAgIHwgYG1i
ZWR0bHNfc2hhNTEyX2ZpbmlzaGAgICAgfAp8IGBtYmVkdGxzX3NoYTUxMl9yZXRgICAgICAgICAg
ICB8IGBtYmVkdGxzX3NoYTUxMmAgICAgICAgICAgIHwKClRvIG1pZ3JhdGUgdG8gdGhpcyBjaGFu
Z2UgdGhlIHVzZXIgY2FuIGtlZXAgdGhlIGAqX3JldGAgbmFtZXMgaW4gdGhlaXIgY29kZQphbmQg
aW5jbHVkZSB0aGUgYGNvbXBhdF8yLnguaGAgaGVhZGVyIGZpbGUgd2hpY2ggaG9sZHMgbWFjcm9z
IHdpdGggcHJvcGVyCnJlbmFtaW5nIG9yIHRvIHJlbmFtZSB0aG9zZSBmdW5jdGlvbnMgaW4gdGhl
aXIgY29kZSBhY2NvcmRpbmcgdG8gdGhlIGxpc3QgZnJvbQptZW50aW9uZWQgaGVhZGVyIGZpbGUu
CgojIyMgUmVtb3ZlIHRoZSBSTkcgcGFyYW1ldGVyIGZyb20gUlNBIHZlcmlmeSBmdW5jdGlvbnMK
ClJTQSB2ZXJpZmljYXRpb24gZnVuY3Rpb25zIGFsc28gbm8gbG9uZ2VyIHRha2UgcmFuZG9tIGdl
bmVyYXRvciBhcmd1bWVudHMgKHRoaXMKd2FzIG9ubHkgbmVlZGVkIHdoZW4gdXNpbmcgYSBwcml2
YXRlIGtleSkuIFRoaXMgYWZmZWN0cyBhbGwgYXBwbGljYXRpb25zIHVzaW5nCnRoZSBSU0EgdmVy
aWZ5IGZ1bmN0aW9ucy4KCiMjIyBSZW1vdmUgdGhlIHBhZGRpbmcgcGFyYW1ldGVycyBmcm9tIGBt
YmVkdGxzX3JzYV9pbml0KClgCgpUaGlzIGFmZmVjdHMgYWxsIHVzZXJzIHdobyB1c2UgdGhlIFJT
QSBlbmNyeXB0LCBkZWNyeXB0LCBzaWduIGFuZAp2ZXJpZnkgQVBJcy4KClRoZSBmdW5jdGlvbiBg
bWJlZHRsc19yc2FfaW5pdCgpYCBubyBsb25nZXIgc3VwcG9ydHMgc2VsZWN0aW5nIHRoZSBQS0NT
IzEgdjIuMQplbmNvZGluZyBhbmQgaXRzIGhhc2guIEl0IGp1c3Qgc2VsZWN0cyB0aGUgUEtDUyMx
IHYxLjUgZW5jb2RpbmcgYnkgZGVmYXVsdC4gSWYKeW91IHdlcmUgdXNpbmcgdGhlIFBLQ1MjMSB2
Mi4xIGVuY29kaW5nIHlvdSBub3cgbmVlZCwgc3Vic2VxdWVudGx5IHRvIHRoZSBjYWxsCnRvIGBt
YmVkdGxzX3JzYV9pbml0KClgLCB0byBjYWxsIGBtYmVkdGxzX3JzYV9zZXRfcGFkZGluZygpYCB0
byBzZXQgaXQuCgpUbyBjaG9vc2UgdGhlIHBhZGRpbmcgdHlwZSB3aGVuIGluaXRpYWxpemluZyBh
IGNvbnRleHQsIGluc3RlYWQgb2YKCmBgYEMKICAgIG1iZWR0bHNfcnNhX2luaXQoY3R4LCBwYWRk
aW5nLCBoYXNoX2lkKTsKYGBgCgp1c2UKCmBgYEMKICAgIG1iZWR0bHNfcnNhX2luaXQoY3R4KTsK
ICAgIG1iZWR0bHNfcnNhX3NldF9wYWRkaW5nKGN0eCwgcGFkZGluZywgaGFzaF9pZCk7CmBgYAoK
VG8gdXNlIFBLQ1MjMSB2MS41IHBhZGRpbmcsIGluc3RlYWQgb2YKCmBgYEMKICAgIG1iZWR0bHNf
cnNhX2luaXQoY3R4LCBNQkVEVExTX1JTQV9QS0NTX1YxNSwgPGlnbm9yZWQ+KTsKYGBgCgpqdXN0
IHVzZQoKYGBgQwogICAgbWJlZHRsc19yc2FfaW5pdChjdHgpOwpgYGAKCiMjIEhpZ2gtbGV2ZWwg
Y3J5cHRvCgpQbGVhc2UgYWxzbyByZWZlciB0byB0aGUgc2VjdGlvbiBbTG93LWxldmVsIGNyeXB0
b10oI2xvdy1sZXZlbC1jcnlwdG8pIGZvcgpjaGFuZ2VzIHRoYXQgY291bGQgc2l0IGluIGVpdGhl
ciBjYXRlZ29yeS4KCiMjIyBDYWxsaW5nIGBtYmVkdGxzX2NpcGhlcl9maW5pc2goKWAgaXMgbWFu
ZGF0b3J5IGZvciBhbGwgbXVsdGktcGFydCBvcGVyYXRpb25zCgpUaGlzIG9ubHkgYWZmZWN0cyBw
ZW9wbGUgd2hvIHVzZSB0aGUgY2lwaGVyIG1vZHVsZSB0byBwZXJmb3JtIEFFQUQgb3BlcmF0aW9u
cwp1c2luZyB0aGUgbXVsdGktcGFydCBBUEkuCgpQcmV2aW91c2x5LCB0aGUgZG9jdW1lbnRhdGlv
biBkaWRuJ3Qgc3RhdGUgZXhwbGljaXRseSBpZiBpdCB3YXMgT0sgdG8gY2FsbApgbWJlZHRsc19j
aXBoZXJfY2hlY2tfdGFnKClgIG9yIGBtYmVkdGxzX2NpcGhlcl93cml0ZV90YWcoKWAgZGlyZWN0
bHkgYWZ0ZXIKdGhlIGxhc3QgY2FsbCB0byBgbWJlZHRsc19jaXBoZXJfdXBkYXRlKClgIOKAlCB0
aGF0IGlzLCB3aXRob3V0IGNhbGxpbmcKYG1iZWR0bHNfY2lwaGVyX2ZpbmlzaCgpYCBpbi1iZXR3
ZWVuLiBJZiB5b3VyIGNvZGUgd2FzIG1pc3NpbmcgdGhhdCBjYWxsLApwbGVhc2UgYWRkIGl0IGFu
ZCBiZSBwcmVwYXJlZCB0byBnZXQgYXMgbXVjaCBhcyAxNSBieXRlcyBvZiBvdXRwdXQuCgpDdXJy
ZW50bHkgdGhlIG91dHB1dCBpcyBhbHdheXMgMCBieXRlcywgYnV0IGl0IG1heSBiZSBtb3JlIHdo
ZW4gYWx0ZXJuYXRpdmUKaW1wbGVtZW50YXRpb25zIG9mIHRoZSB1bmRlcmx5aW5nIHByaW1pdGl2
ZXMgYXJlIGluIHVzZSwgb3Igd2l0aCBmdXR1cmUKdmVyc2lvbnMgb2YgdGhlIGxpYnJhcnkuCgoj
IyMgUmVtb3ZlIE1EMiwgTUQ0LCBSQzQsIEJsb3dmaXNoIGFuZCBYVEVBIGFsZ29yaXRobXMKVGhp
cyBjaGFuZ2UgYWZmZWN0cyB1c2VycyBvZiB0aGUgTUQyLCBNRDQsIFJDNCwgQmxvd2Zpc2ggYW5k
IFhURUEgYWxnb3JpdGhtcy4KClRoZXkgYXJlIGFscmVhZHkgbmljaGUgb3Igb2Jzb2xldGUgYW5k
IG1vc3Qgb2YgdGhlbSBhcmUgd2VhayBvciBicm9rZW4uIEZvcgp0aG9zZSByZWFzb25zIHBvc3Np
YmxlIHVzZXJzIHNob3VsZCBjb25zaWRlciBzd2l0Y2hpbmcgdG8gbW9kZXJuIGFuZCBzYWZlCmFs
dGVybmF0aXZlcyB0byBiZSBmb3VuZCBpbiB0aGUgbGl0ZXJhdHVyZS4KCiMjIyBEZXByZWNhdGVk
IGZ1bmN0aW9ucyB3ZXJlIHJlbW92ZWQgZnJvbSBjaXBoZXIKClRoZSBmdW5jdGlvbnMgYG1iZWR0
bHNfY2lwaGVyX2F1dGhfZW5jcnlwdCgpYCBhbmQKYG1iZWR0bHNfY2lwaGVyX2F1dGhfZGVjcnlw
dCgpYCB3ZXJlIHJlbW92ZWQuIFRoZXkgd2VyZSBzdXBlcnNlZGVkIGJ5CmBtYmVkdGxzX2NpcGhl
cl9hdXRoX2VuY3J5cHRfZXh0KClgIGFuZCBgbWJlZHRsc19jaXBoZXJfYXV0aF9kZWNyeXB0X2V4
dCgpYApyZXNwZWN0aXZlbHkgd2hpY2ggYWRkaXRpb25hbGx5IHN1cHBvcnQga2V5IHdyYXBwaW5n
IGFsZ29yaXRobXMgc3VjaCBhcwpOSVNUX0tXLgoKIyMjIEV4dHJhIHBhcmFtZXRlciBmb3IgdGhl
IG91dHB1dCBidWZmZXIgc2l6ZQoKVGhlIGZvbGxvd2luZyBmdW5jdGlvbnMgbm93IHRha2UgYW4g
ZXh0cmEgcGFyYW1ldGVyIGluZGljYXRpbmcgdGhlIHNpemUgb2YgdGhlCm91dHB1dCBidWZmZXI6
CgpUaGUgcmVxdWlyZW1lbnRzIGZvciB0aGUgb3V0cHV0IGJ1ZmZlciBoYXZlIG5vdCBjaGFuZ2Vk
LCBidXQgcGFzc2luZyBhIGJ1ZmZlcgp0aGF0IGlzIHRvbyBzbWFsbCBub3cgcmVsaWFibHkgY2F1
c2VzIHRoZSBmdW5jdGlvbnMgdG8gcmV0dXJuIGFuIGVycm9yLCByYXRoZXIKdGhhbiBvdmVyZmxv
d2luZyB0aGUgYnVmZmVyLgoKIyMjIFNpZ25hdHVyZSBmdW5jdGlvbnMgbm93IHJlcXVpcmUgdGhl
IGhhc2ggbGVuZ3RoIHRvIG1hdGNoIHRoZSBleHBlY3RlZCB2YWx1ZQoKVGhpcyBhZmZlY3RzIHVz
ZXJzIG9mIHRoZSBQSyBBUEkgYXMgd2VsbCBhcyB1c2VycyBvZiB0aGUgbG93LWxldmVsIEFQSSBp
biB0aGUKUlNBIG1vZHVsZS4gVXNlcnMgb2YgdGhlIFBTQSBBUEkgb3Igb2YgdGhlIEVDRFNBIG1v
ZHVsZSBhcmUgdW5hZmZlY3RlZC4KCkFsbCB0aGUgZnVuY3Rpb25zIGluIHRoZSBSU0EgbW9kdWxl
IHRoYXQgYWNjZXB0IGEgYGhhc2hsZW5gIHBhcmFtZXRlciB1c2VkIHRvCmlnbm9yZSBpdCB1bmxl
c3MgdGhlIGBtZF9hbGdgIHBhcmFtZXRlciB3YXMgYE1CRURUTFNfTURfTk9ORWAsIGluZGljYXRp
bmcgcmF3CmRhdGEgd2FzIHNpZ25lZC4gVGhlIGBoYXNobGVuYCBwYXJhbWV0ZXIgaXMgbm93IGFs
d2F5cyB0aGUgc2l6ZSB0aGF0IGlzIHJlYWQKZnJvbSB0aGUgYGhhc2hgIGlucHV0IGJ1ZmZlci4g
VGhpcyBsZW5ndGggbXVzdCBiZSBlcXVhbCB0byB0aGUgb3V0cHV0IHNpemUgb2YKdGhlIGhhc2gg
YWxnb3JpdGhtIHVzZWQgd2hlbiBzaWduaW5nIGEgaGFzaC4gKFRoZSByZXF1aXJlbWVudHMgd2hl
biBzaWduaW5nCnJhdyBkYXRhIGFyZSB1bmNoYW5nZWQuKSBUaGlzIGFmZmVjdHMgdGhlIGZvbGxv
d2luZyBmdW5jdGlvbnM6CgpUaGUgc2lnbmF0dXJlIGZ1bmN0aW9ucyBpbiB0aGUgUEsgbW9kdWxl
IG5vIGxvbmdlciBhY2NlcHQgMCBhcyB0aGUgYGhhc2hfbGVuYApwYXJhbWV0ZXIuIFRoZSBgaGFz
aF9sZW5gIHBhcmFtZXRlciBpcyBub3cgYWx3YXlzIHRoZSBzaXplIHRoYXQgaXMgcmVhZCBmcm9t
IHRoZQpgaGFzaGAgaW5wdXQgYnVmZmVyLiBUaGlzIGFmZmVjdHMgdGhlIGZvbGxvd2luZyBmdW5j
dGlvbnM6CgpUaGUgbWlncmF0aW9uIHBhdGggaXMgdG8gcGFzcyB0aGUgY29ycmVjdCB2YWx1ZSB0
byB0aG9zZSBmdW5jdGlvbnMuCiMjIyBTb21lIGZ1bmN0aW9uIHBhcmFtZXRlcnMgd2VyZSBtYWRl
IGNvbnN0CgpWYXJpb3VzIGZ1bmN0aW9ucyBpbiB0aGUgUEsgYW5kIEFTTi4xIG1vZHVsZXMgaGFk
IGEgYGNvbnN0YCBxdWFsaWZpZXIgYWRkZWQgdG8Kc29tZSBvZiB0aGVpciBwYXJhbWV0ZXJzLgoK
VGhpcyBub3JtYWxseSBkb2Vzbid0IGFmZmVjdCB5b3VyIGNvZGUsIHVubGVzcyB5b3UgdXNlIHBv
aW50ZXJzIHRvIHJlZmVyZW5jZQp0aG9zZSBmdW5jdGlvbnMuIEluIHRoaXMgY2FzZSwgeW91J2xs
IG5lZWQgdG8gdXBkYXRlIHRoZSB0eXBlIG9mIHlvdXIgcG9pbnRlcnMKaW4gb3JkZXIgdG8gbWF0
Y2ggdGhlIG5ldyBzaWduYXR1cmUuCgojIyMgVGhlIFJORyBwYXJhbWV0ZXIgaXMgbm93IG1hbmRh
dG9yeSBmb3IgYWxsIGZ1bmN0aW9ucyB0aGF0IGFjY2VwdCBvbmUKClRoaXMgY2hhbmdlIGFmZmVj
dHMgYWxsIHVzZXJzIHdobyBjYWxsZWQgYSBmdW5jdGlvbiBhY2NlcHRpbmcgYSBgZl9ybmdgCnBh
cmFtZXRlciB3aXRoIGBOVUxMYCBhcyB0aGUgdmFsdWUgb2YgdGhpcyBhcmd1bWVudDsgdGhpcyBp
cyBubyBsb25nZXIKc3VwcG9ydGVkLgoKVGhlIGNoYW5nZWQgZnVuY3Rpb25zIGFyZTogdGhlIFgu
NTA5IENSVCBhbmQgQ1NSIHdyaXRpbmcgZnVuY3Rpb25zOyB0aGUgUEsgYW5kClJTQSBzaWduIGFu
ZCBkZWNyeXB0IGZ1bmN0aW9uczsgYG1iZWR0bHNfcnNhX3ByaXZhdGUoKWA7IHRoZSBmdW5jdGlv
bnMgaW4gREhNCmFuZCBFQ0RIIHRoYXQgY29tcHV0ZSB0aGUgc2hhcmVkIHNlY3JldDsgdGhlIHNj
YWxhciBtdWx0aXBsaWNhdGlvbiBmdW5jdGlvbnMgaW4KRUNQLgoKWW91IG5vdyBuZWVkIHRvIHBh
c3MgYSBwcm9wZXJseSBzZWVkZWQsIGNyeXB0b2dyYXBoaWNhbGx5IHNlY3VyZSBSTkcgdG8gYWxs
CmZ1bmN0aW9ucyB0aGF0IGFjY2VwdCBhIGBmX3JuZ2AgcGFyYW1ldGVyLiBJdCBpcyBvZiBjb3Vy
c2Ugc3RpbGwgcG9zc2libGUgdG8KcGFzcyBgTlVMTGAgYXMgdGhlIGNvbnRleHQgcG9pbnRlciBg
cF9ybmdgIGlmIHlvdXIgUk5HIGZ1bmN0aW9uIGRvZXNuJ3QgbmVlZCBhCmNvbnRleHQuCgpBbHRl
cm5hdGl2ZSBpbXBsZW1lbnRhdGlvbnMgb2YgYSBtb2R1bGUgKGVuYWJsZWQgd2l0aCB0aGUgYE1C
RURUTFNfbW9kdWxlX0FMVGAKY29uZmlndXJhdGlvbiBvcHRpb25zKSBtYXkgaGF2ZSB0aGVpciBv
d24gaW50ZXJuYWwgYW5kIGFyZSBmcmVlIHRvIGlnbm9yZSB0aGUKYGZfcm5nYCBhcmd1bWVudCBi
dXQgbXVzdCBhbGxvdyB1c2VycyB0byBwYXNzIG9uZSBhbnl3YXkuCgojIyMgU29tZSBmdW5jdGlv
bnMgZ2FpbmVkIGFuIFJORyBwYXJhbWV0ZXIKClRoaXMgYWZmZWN0cyB1c2VycyBvZiB0aGUgZm9s
bG93aW5nIGZ1bmN0aW9uczogYG1iZWR0bHNfZWNwX2NoZWNrX3B1Yl9wcml2KClgLApgbWJlZHRs
c19wa19jaGVja19wYWlyKClgLCBgbWJlZHRsc19wa19wYXJzZV9rZXkoKWAsIGFuZApgbWJlZHRs
c19wa19wYXJzZV9rZXlmaWxlKClgLgoKWW91IG5vdyBuZWVkIHRvIHBhc3MgYSBwcm9wZXJseSBz
ZWVkZWQsIGNyeXB0b2dyYXBoaWNhbGx5IHNlY3VyZSBSTkcgd2hlbgpjYWxsaW5nIHRoZXNlIGZ1
bmN0aW9ucy4gSXQgaXMgdXNlZCBmb3IgYmxpbmRpbmcsIGEgY291bnRlcm1lYXN1cmUgYWdhaW5z
dApzaWRlLWNoYW5uZWwgYXR0YWNrcy4KCiMjIFBTQQojIyMgRGVwcmVjYXRlZCBuYW1lcyBmb3Ig
UFNBIGNvbnN0YW50cyBhbmQgdHlwZXMgd2VyZSByZW1vdmVkCgpTb21lIGNvbnN0YW50cyBhbmQg
dHlwZXMgdGhhdCB3ZXJlIHByZXNlbnQgaW4gYmV0YSB2ZXJzaW9ucyBvZiB0aGUgUFNBIENyeXB0
bwpBUEkgd2VyZSByZW1vdmVkIGZyb20gdmVyc2lvbiAxLjAgb2Ygc3BlY2lmaWNhdGlvbi4gUGxl
YXNlIHN3aXRjaCB0byB0aGUgbmV3Cm5hbWVzIHByb3ZpZGVkIGJ5IHRoZSAxLjAgc3BlY2lmaWNh
dGlvbiBpbnN0ZWFkLgoKIyMgQ2hhbmdlcyB0aGF0IG9ubHkgYWZmZWN0IGFsdGVybmF0aXZlIGlt
cGxlbWVudGF0aW9ucwojIyMgSW50ZXJuYWwgLyBhbHQtZm9jdXNlZCBoZWFkZXJzIHdlcmUgbW92
ZWQgdG8gYSBwcml2YXRlIGxvY2F0aW9uCgpUaGlzIHNob3VsZG4ndCBhZmZlY3QgdXNlcnMgd2hv
IHRvb2sgY2FyZSBub3QgdG8gaW5jbHVkZSBoZWFkZXJzIHRoYXQKd2VyZSBkb2N1bWVudGVkIGFz
IGludGVybmFsLCBkZXNwaXRlIGJlaW5nIGluIHRoZSBwdWJsaWMgaW5jbHVkZSBkaXJlY3Rvcnku
CgpJZiB5b3UncmUgcHJvdmlkaW5nIGFsdCBpbXBsZW1lbnRhdGlvbnMgb2YgRUNQIG9yIFJTQSwg
eW91J2xsIG5lZWQgdG8gYWRkIG91cgpgbGlicmFyeWAgZGlyZWN0b3J5IHRvIHlvdXIgaW5jbHVk
ZSBwYXRoIHdoZW4gYnVpbGRpbmcgeW91ciBhbHQKaW1wbGVtZW50YXRpb25zLCBhbmQgbm90ZSB0
aGF0IGBlY3BfaW50ZXJuYWwuaGAgYW5kIGByc2FfaW50ZXJuYWwuaGAgaGF2ZSBiZWVuCnJlbmFt
ZWQgdG8gYGVjcF9pbnRlcm5hbF9hbHQuaGAgYW5kIGByc2FfYWx0X2hlbHBlcnMuaGAgcmVzcGVj
dGl2ZWx5LgoKSWYgeW91J3JlIGEgbGlicmFyeSB1c2VyIGFuZCB1c2VkIHRvIHJlbHkgb24gaGF2
aW5nIGFjY2VzcyB0byBhIHN0cnVjdHVyZSBvcgpmdW5jdGlvbiB0aGF0J3Mgbm93IGluIGEgcHJp
dmF0ZSBoZWFkZXIsIHBsZWFzZSByZWFjaCBvdXQgb24gdGhlIG1haWxpbmcgbGlzdAphbmQgZXhw
bGFpbiB5b3VyIG5lZWQ7IHdlJ2xsIGNvbnNpZGVyIGFkZGluZyBhIG5ldyBBUEkgaW4gYSBmdXR1
cmUgdmVyc2lvbi4KCiMjIyBDQ00gaW50ZXJmYWNlIGNoYW5nZXM6IGltcGFjdCBmb3IgYWx0ZXJu
YXRpdmUgaW1wbGVtZW50YXRpb25zCgpUaGUgQ0NNIGludGVyZmFjZSBoYXMgY2hhbmdlZCB3aXRo
IHRoZSBhZGRpdGlvbiBvZiBzdXBwb3J0IGZvcgptdWx0aS1wYXJ0IG9wZXJhdGlvbnMuIEZpdmUg
bmV3IEFQSSBmdW5jdGlvbnMgaGF2ZSBiZWVuIGRlZmluZWQ6CiBgbWJlZHRsc19jY21fc3RhcnRz
KClgLCBgbWJlZHRsc19jY21fc2V0X2xlbmd0aHMoKWAsCiBgbWJlZHRsc19jY21fdXBkYXRlX2Fk
KClgLCBgbWJlZHRsc19jY21fdXBkYXRlKClgIGFuZCBgbWJlZHRsc19jY21fZmluaXNoKClgLgpB
bHRlcm5hdGl2ZSBpbXBsZW1lbnRhdGlvbnMgb2YgQ0NNIChgTUJFRFRMU19DQ01fQUxUYCkgaGF2
ZSBub3cgdG8KaW1wbGVtZW50IHRob3NlIGFkZGl0aW9uYWwgZml2ZSBBUEkgZnVuY3Rpb25zLgoK
IyMgWC41MDkKIyMjIFJlbW92ZSB0aGUgY2VydHMgbW9kdWxlIGZyb20gdGhlIGxpYnJhcnkKClRo
aXMgc2hvdWxkIG5vdCBhZmZlY3QgcHJvZHVjdGlvbiB1c2Ugb2YgdGhlIGxpYnJhcnksIGFzIHRo
ZSBjZXJ0aWZpY2F0ZXMgYW5kCmtleXMgaW5jbHVkZWQgdGhlcmUgd2VyZSBuZXZlciBzdWl0YWJs
ZSBmb3IgcHJvZHVjdGlvbiB1c2UuCgpIb3dldmVyIGl0IG1pZ2h0IGFmZmVjdCB5b3UgaWYgeW91
IHJlbGllZCBvbiB0aGVtIGZvciB0ZXN0aW5nIHB1cnBvc2VzLiBJbgp0aGF0IGNhc2UsIHBsZWFz
ZSBlbWJlZCB5b3VyIG93biB0ZXN0IGNlcnRpZmljYXRlcyBpbiB5b3VyIHRlc3QgY29kZTsgbm93
IHRoYXQKYGNlcnRzLmNgIGlzIG91dCBvZiB0aGUgbGlicmFyeSB0aGVyZSBpcyBubyBsb25nZXIg
YW55IHN0YWJpbGl0eSBndWFyYW50ZWVkCmFuZCBpdCBtYXkgY2hhbmdlIGluIGluY29tcGF0aWJs
ZSB3YXlzIGF0IGFueSB0aW1lLgoKIyMjIENoYW5nZSB0aGUgQVBJIHRvIGFsbG93IGFkZGluZyBj
cml0aWNhbCBleHRlbnNpb25zIHRvIENTUnMKClRoaXMgYWZmZWN0cyBhcHBsaWNhdGlvbnMgdGhh
dCBjYWxsIHRoZSBgbWJlZHRsc194NTA5d3JpdGVfY3NyX3NldF9leHRlbnNpb25gCmZ1bmN0aW9u
LgoKVGhlIEFQSSBpcyBjaGFuZ2VkIHRvIGluY2x1ZGUgdGhlIHBhcmFtZXRlciBgY3JpdGljYWxg
IHdoaWNoIGVuYWJsZXMgbWFya2luZyBhbgpleHRlbnNpb24gaW5jbHVkZWQgaW4gYSBDU1IgYXMg
Y3JpdGljYWwuIFRvIGdldCB0aGUgcHJldmlvdXMgYmVoYXZpb3IgcGFzcyAwLgoKIyMjIFJlbW92
ZSB0aGUgY29uZmlnIG9wdGlvbiBgTUJFRFRMU19YNTA5X0FMTE9XX1VOU1VQUE9SVEVEX0NSSVRJ
Q0FMX0VYVEVOU0lPTmAKClRoaXMgY2hhbmdlIGRvZXMgbm90IGFmZmVjdCB1c2VycyBvZiB0aGUg
ZGVmYXVsdCBjb25maWd1cmF0aW9uOyBpdCBvbmx5IGFmZmVjdHMKdXNlcnMgd2hvIGVuYWJsZSB0
aGlzIG9wdGlvbi4KClRoZSBYLjUwOSBzdGFuZGFyZCBzYXlzIHRoYXQgaW1wbGVtZW50YXRpb25z
IG11c3QgcmVqZWN0IGNyaXRpY2FsIGV4dGVuc2lvbnMKdGhhdAp0aGV5IGRvbid0IHJlY29nbml6
ZSwgYW5kIHRoaXMgaXMgd2hhdCBNYmVkIFRMUyBkb2VzIGJ5IGRlZmF1bHQuIFRoaXMgb3B0aW9u
CmFsbG93ZWQgdG8gY29udGludWUgcGFyc2luZyB0aG9zZSBjZXJ0aWZpY2F0ZXMgYnV0IGRpZG4n
dCBwcm92aWRlIGEgY29udmVuaWVudAp3YXkgdG8gaGFuZGxlIHRob3NlIGV4dGVuc2lvbnMuCgpU
aGUgbWlncmF0aW9uIHBhdGggZnJvbSB0aGF0IG9wdGlvbiBpcyB0byB1c2UgdGhlCmBtYmVkdGxz
X3g1MDlfY3J0X3BhcnNlX2Rlcl93aXRoX2V4dF9jYigpYCBmdW5jdGlvbiB3aGljaCBpcyBmdW5j
dGlvbmFsbHkKZXF1aXZhbGVudCB0byBgbWJlZHRsc194NTA5X2NydF9wYXJzZV9kZXIoKWAsIGFu
ZC9vcgpgbWJlZHRsc194NTA5X2NydF9wYXJzZV9kZXJfbm9jb3B5KClgIGJ1dCBpdCBjYWxscyB0
aGUgY2FsbGJhY2sgd2l0aCBldmVyeQp1bnN1cHBvcnRlZCBjZXJ0aWZpY2F0ZSBleHRlbnNpb24g
YW5kIGFkZGl0aW9uYWxseSB0aGUgImNlcnRpZmljYXRlIHBvbGljaWVzIgpleHRlbnNpb24gaWYg
aXQgY29udGFpbnMgYW55IHVuc3VwcG9ydGVkIGNlcnRpZmljYXRlIHBvbGljaWVzLgoKIyMjIFJl
bW92ZSBgTUJFRFRMU19YNTA5X0NIRUNLXypfS0VZX1VTQUdFYCBvcHRpb25zIGZyb20gYG1iZWR0
bHNfY29uZmlnLmhgCgpUaGlzIGNoYW5nZSBhZmZlY3RzIHVzZXJzIHdobyBoYXZlIGNob3NlbiB0
aGUgY29uZmlndXJhdGlvbiBvcHRpb25zIHRvIGRpc2FibGUKdGhlCmxpYnJhcnkncyB2ZXJpZmlj
YXRpb24gb2YgdGhlIGBrZXlVc2FnZWAgYW5kIGBleHRlbmRlZEtleVVzYWdlYCBmaWVsZHMgb2Yg
WC41MDkKY2VydGlmaWNhdGVzLgoKVGhlIGBNQkVEVExTX1g1MDlfQ0hFQ0tfS0VZX1VTQUdFYCBh
bmQgYE1CRURUTFNfWDUwOV9DSEVDS19FWFRFTkRFRF9LRVlfVVNBR0VgCmNvbmZpZ3VyYXRpb24g
b3B0aW9ucyBhcmUgcmVtb3ZlZCBhbmQgdGhlIFguNTA5IGNvZGUgbm93IGJlaGF2ZXMgYXMgaWYg
dGhleSB3ZXJlCmFsd2F5cyBlbmFibGVkLiBJdCBpcyBjb25zZXF1ZW50bHkgbm90IHBvc3NpYmxl
IGFueW1vcmUgdG8gZGlzYWJsZSBhdCBjb21waWxlCnRpbWUgdGhlIHZlcmlmaWNhdGlvbiBvZiB0
aGUgYGtleVVzYWdlYCBhbmQgYGV4dGVuZGVkS2V5VXNhZ2VgIGZpZWxkcyBvZiBYLjUwOQpjZXJ0
aWZpY2F0ZXMuCgpUaGUgdmVyaWZpY2F0aW9uIG9mIHRoZSBga2V5VXNhZ2VgIGFuZCBgZXh0ZW5k
ZWRLZXlVc2FnZWAgZmllbGRzIGlzIGltcG9ydGFudCwKZGlzYWJsaW5nIGl0IGNhbiBjYXVzZSBz
ZWN1cml0eSBpc3N1ZXMgYW5kIGl0IGlzIHRodXMgbm90IHJlY29tbWVuZGVkLiBJZiB0aGUKdmVy
aWZpY2F0aW9uIGlzIGZvciBzb21lIHJlYXNvbiB1bmRlc2lyYWJsZSwgaXQgY2FuIHN0aWxsIGJl
IGRpc2FibGVkIGJ5IG1lYW5zCm9mIHRoZSB2ZXJpZmljYXRpb24gY2FsbGJhY2sgZnVuY3Rpb24g
cGFzc2VkIHRvIGBtYmVkdGxzX3g1MDlfY3J0X3ZlcmlmeSgpYCAoc2VlCnRoZSBkb2N1bWVudGF0
aW9uIG9mIHRoaXMgZnVuY3Rpb24gZm9yIG1vcmUgaW5mb3JtYXRpb24pLgoKIyMjIFJlbW92ZSB0
aGUgYE1CRURUTFNfWDUwOV9BTExPV19FWFRFTlNJT05TX05PTl9WM2Agb3B0aW9uCgpUaGlzIGNo
YW5nZSBkb2VzIG5vdCBhZmZlY3QgdXNlcnMgd2hvIHdlcmUgdXNpbmcgdGhlIGRlZmF1bHQgY29u
ZmlndXJhdGlvbiwgYXMKdGhpcyBvcHRpb24gd2FzIGFscmVhZHkgZGlzYWJsZWQgYnkgZGVmYXVs
dC4gQWxzbywgaXQgZG9lcyBub3QgYWZmZWN0IHVzZXJzIHdobwphcmUgd29ya2luZyB3aXRoIGN1
cnJlbnQgVjMgWC41MDkgY2VydGlmaWNhdGVzLgoKRXh0ZW5zaW9ucyB3ZXJlIGFkZGVkIGluIFYz
IG9mIHRoZSBYLjUwOSBzcGVjaWZpY2F0aW9uLCBzbyBwcmUtVjMgY2VydGlmaWNhdGVzCmNvbnRh
aW5pbmcgZXh0ZW5zaW9ucyB3ZXJlIG5ldmVyIGNvbXBsaWFudC4gTWJlZCBUTFMgbm93IHJlamVj
dHMgdGhlbSB3aXRoIGEKcGFyc2luZyBlcnJvciBpbiBhbGwgY29uZmlndXJhdGlvbnMsIGFzIGl0
IGRpZCBwcmV2aW91c2x5IGluIHRoZSBkZWZhdWx0CmNvbmZpZ3VyYXRpb24uCgpJZiB5b3UgYXJl
IHdvcmtpbmcgd2l0aCB0aGUgcHJlLVYzIGNlcnRpZmljYXRlcyB5b3UgbmVlZCB0byBzd2l0Y2gg
dG8gdGhlCmN1cnJlbnQgb25lcy4KCiMjIyBTdHJlbmd0aGVuIGRlZmF1bHQgYWxnb3JpdGhtIHNl
bGVjdGlvbiBmb3IgWC41MDkKClRoaXMgaXMgZGVzY3JpYmVkIGluIHRoZSBzZWN0aW9uIFtTdHJl
bmd0aGVuIGRlZmF1bHQgYWxnb3JpdGhtIHNlbGVjdGlvbiBmb3IKWC41MDkgYW5kIFRMU10oI3N0
cmVuZ3RoZW4tZGVmYXVsdC1hbGdvcml0aG0tc2VsZWN0aW9uLWZvci14LjUwOS1hbmQtdGxzKS4K
CiMjIyBSZW1vdmUgd3JhcHBlciBmb3IgbGlicGtjczExLWhlbHBlcgoKVGhpcyBkb2Vzbid0IGFm
ZmVjdCBwZW9wbGUgdXNpbmcgdGhlIGRlZmF1bHQgY29uZmlndXJhdGlvbiBhcyBpdCB3YXMgYWxy
ZWFkeQpkaXNhYmxlZCBieSBkZWZhdWx0LgoKSWYgeW91IHVzZWQgdG8gcmVseSBvbiB0aGlzIG1v
ZHVsZSBpbiBvcmRlciB0byBzdG9yZSB5b3VyIHByaXZhdGUga2V5cwpzZWN1cmVseSwgcGxlYXNl
IGhhdmUgYSBsb29rIGF0IHRoZSBrZXkgbWFuYWdlbWVudCBmYWNpbGl0aWVzIHByb3ZpZGVkIGJ5
IHRoZQpQU0EgY3J5cHRvIEFQSS4gSWYgeW91IGhhdmUgYSB1c2UgY2FzZSB0aGF0J3Mgbm90IGNv
dmVyZWQgeWV0IGJ5IHRoaXMgQVBJLApwbGVhc2UgcmVhY2ggb3V0IG9uIHRoZSBtYWlsaW5nIGxp
c3QuCgojIyBTU0wKIyMjIFJlbW92ZSBzdXBwb3J0IGZvciBUTFMgMS4wLCAxLjEgYW5kIERUTFMg
MS4wClRoaXMgY2hhbmdlIGFmZmVjdHMgdXNlcnMgb2YgdGhlIFRMUyAxLjAsIDEuMSBhbmQgRFRM
UyAxLjAgcHJvdG9jb2xzLgoKVGhlc2UgdmVyc2lvbnMgaGF2ZSBiZWVuIGRlcHJlY2F0ZWQgYnkg
UkZDIDg5OTYuCktlZXBpbmcgdGhlbSBpbiB0aGUgbGlicmFyeSBjcmVhdGVzIG9wcG9ydHVuaXRp
ZXMgZm9yIG1pc2NvbmZpZ3VyYXRpb24KYW5kIHBvc3NpYmx5IGRvd25ncmFkZSBhdHRhY2tzLiBN
b3JlIGdlbmVyYWxseSwgbW9yZSBjb2RlIG1lYW5zIGEgbGFyZ2VyIGF0dGFjawpzdXJmYWNlLCBl
dmVuIGlmIHRoZSBjb2RlIGlzIHN1cHBvc2VkbHkgbm90IHVzZWQuCgpUaGUgbWlncmF0aW9uIHBh
dGggaXMgdG8gYWRvcHQgdGhlIGxhdGVzdCB2ZXJzaW9ucyBvZiB0aGUgcHJvdG9jb2wuCgpBcyBh
IGNvbnNlcXVlbmNlIG9mIHJlbW92aW5nIFRMUyAxLjAsIHN1cHBvcnQgZm9yIENCQyByZWNvcmQg
c3BsaXR0aW5nIHdhcwphbHNvIHJlbW92ZWQsIGFzIGl0IHdhcyBhIHdvcmstYXJvdW5kIGZvciBh
IHdlYWtuZXNzIGluIHRoaXMgcGFydGljdWxhcgp2ZXJzaW9uLiBUaGVyZSBpcyBubyBtaWdyYXRp
b24gcGF0aCBzaW5jZSB0aGUgZmVhdHVyZSBpcyBubyBsb25nZXIgcmVsZXZhbnQuCgpBcyBhIGNv
bnNlcXVlbmNlIG9mIGN1cnJlbnRseSBzdXBwb3J0aW5nIG9ubHkgb25lIHZlcnNpb24gb2YgKEQp
VExTIChhbmQgaW4gdGhlCmZ1dHVyZSAxLjMgd2hpY2ggd2lsbCBoYXZlIGEgZGlmZmVyZW50IHZl
cnNpb24gbmVnb3RpYXRpb24gbWVjaGFuaXNtKSwgc3VwcG9ydApmb3IgZmFsbGJhY2sgU0NTViAo
UkZDIDc1MDcpIHdhcyBhbHNvIHJlbW92ZWQuIFRoZXJlIGlzIG5vIG1pZ3JhdGlvbiBwYXRoIGFz
Cml0J3Mgbm8gbG9uZ2VyIHVzZWZ1bCB3aXRoIFRMUyAxLjIgYW5kIGxhdGVyLgoKQXMgYSBjb25z
ZXF1ZW5jZSBvZiBjdXJyZW50bHkgc3VwcG9ydGluZyBvbmx5IG9uZSB2ZXJzaW9uIG9mIChEKVRM
UyAoYW5kIGluIHRoZQpmdXR1cmUgMS4zIHdoaWNoIHdpbGwgaGF2ZSBhIGRpZmZlcmVudCBjb25j
ZXB0IG9mIGNpcGhlcnN1aXRlcyksIHN1cHBvcnQgZm9yCmNvbmZpZ3VyaW5nIGNpcGhlcnN1aXRl
cyBzZXBhcmF0ZWx5IGZvciBlYWNoIHZlcnNpb24gdmlhCmBtYmVkdGxzX3NzbF9jb25mX2NpcGhl
cnN1aXRlc19mb3JfdmVyc2lvbigpYCB3YXMgcmVtb3ZlZC4gVXNlCmBtYmVkdGxzX3NzbF9jb25m
X2NpcGhlcnN1aXRlcygpYCB0byBjb25maWd1cmUgY2lwaGVyc3VpdGVzIHRvIHVzZSB3aXRoIChE
KVRMUwoxLjI7IGluIHRoZSBmdXR1cmUgYSBkaWZmZXJlbnQgQVBJIHdpbGwgYmUgYWRkZWQgZm9y
IChEKVRMUyAxLjMuCgojIyMgUmVtb3ZlIHN1cHBvcnQgZm9yIFNTTCAzLjAKClRoaXMgZG9lc24n
dCBhZmZlY3QgcGVvcGxlIHVzaW5nIHRoZSBkZWZhdWx0IGNvbmZpZ3VyYXRpb24gYXMgaXQgd2Fz
IGFscmVhZHkKZGlzYWJsZWQgYnkgZGVmYXVsdC4KClRoaXMgb25seSBhZmZlY3RzIFRMUyB1c2Vy
cyB3aG8gZXhwbGljaXRseSBlbmFibGVkIGBNQkVEVExTX1NTTF9QUk9UT19TU0wzYAphbmQgcmVs
aWVkIG9uIHRoYXQgdmVyc2lvbiBpbiBvcmRlciB0byBjb21tdW5pY2F0ZSB3aXRoIHBlZXJzIHRo
YXQgYXJlIG5vdCB1cAp0byBkYXRlLiBJZiBvbmUgb2YgeW91ciBwZWVycyBpcyBpbiB0aGF0IGNh
c2UsIHBsZWFzZSB0cnkgY29udGFjdGluZyB0aGVtIGFuZAplbmNvdXJhZ2luZyB0aGVtIHRvIHVw
Z3JhZGUgdGhlaXIgc29mdHdhcmUuCgojIyMgUmVtb3ZlIHN1cHBvcnQgZm9yIHBhcnNpbmcgU1NM
djIgQ2xpZW50SGVsbG8KClRoaXMgZG9lc24ndCBhZmZlY3QgcGVvcGxlIHVzaW5nIHRoZSBkZWZh
dWx0IGNvbmZpZ3VyYXRpb24gYXMgaXQgd2FzIGFscmVhZHkKZGlzYWJsZWQgYnkgZGVmYXVsdC4K
ClRoaXMgb25seSBhZmZlY3RzIFRMUyBzZXJ2ZXJzIHRoYXQgaGF2ZSBjbGllbnRzIHdobyBzZW5k
IGFuIFNTTHYyIENsaWVudEhlbGxvLgpUaGVzZSBkYXlzIGNsaWVudHMgYXJlIHZlcnkgdW5saWtl
bHkgdG8gZG8gdGhhdC4gSWYgeW91IGhhdmUgYSBjbGllbnQgdGhhdApkb2VzLCBwbGVhc2UgdHJ5
IGNvbnRhY3RpbmcgdGhlbSBhbmQgZW5jb3VyYWdpbmcgdGhlbSB0byB1cGdyYWRlIHRoZWlyCnNv
ZnR3YXJlLgoKIyMjIFJlbW92ZSBzdXBwb3J0IGZvciB0cnVuY2F0ZWQgSE1BQwoKVGhpcyBhZmZl
Y3RzIHVzZXJzIG9mIHRydW5jYXRlZCBITUFDLCB0aGF0IGlzLCB1c2VycyB3aG8gY2FsbGVkCmBt
YmVkdGxzX3NzbF9jb25mX3RydW5jYXRlZF9obWFjKCAuLi4sIE1CRURUTFNfU1NMX1RSVU5DX0hN
QUNfRU5BQkxFRClgLApyZWdhcmRsZXNzIG9mIHdoZXRoZXIgdGhlIHN0YW5kYXJkIHZlcnNpb24g
d2FzIHVzZWQgb3IgY29tcGF0aWJpbGl0eSB2ZXJzaW9uCihgTUJFRFRMU19TU0xfVFJVTkNBVEVE
X0hNQUNfQ09NUEFUYCkuCgpUaGUgcmVjb21tZW5kZWQgbWlncmF0aW9uIHBhdGggZm9yIHBlb3Bs
ZSB3aG8gd2FudCBtaW5pbWFsIG92ZXJoZWFkIGlzIHRvIHVzZSBhCkNDTS04IGNpcGhlcnN1aXRl
LgoKIyMjIFJlbW92ZSBzdXBwb3J0IGZvciBUTFMgcmVjb3JkLWxldmVsIGNvbXByZXNzaW9uCgpU
aGlzIGRvZXNuJ3QgYWZmZWN0IHBlb3BsZSB1c2luZyB0aGUgZGVmYXVsdCBjb25maWd1cmF0aW9u
IGFzIGl0IHdhcyBhbHJlYWR5CmRpc2FibGVkIGJ5IGRlZmF1bHQuCgpUaGlzIG9ubHkgYWZmZWN0
cyBUTFMgdXNlcnMgd2hvIGVuYWJsZWQgYE1CRURUTFNfWkxJQl9TVVBQT1JUYC4gVGhpcyB3aWxs
IG5vdApjYXVzZSBhbnkgZmFpbHVyZXMgaG93ZXZlciBpZiB5b3UgdXNlZCB0byBlbmFibGUgVExT
IHJlY29yZC1sZXZlbCBjb21wcmVzc2lvbgp5b3UgbWF5IGZpbmQgdGhhdCB5b3VyIGJhbmR3aWR0
aCB1c2FnZSBpbmNyZWFzZXMgd2l0aG91dCBjb21wcmVzc2lvbi4gVGhlcmUncwpubyBnZW5lcmFs
IHNvbHV0aW9uIHRvIHRoaXMgcHJvYmxlbTsgYXBwbGljYXRpb24gcHJvdG9jb2xzIG1pZ2h0IGhh
dmUgdGhlaXIKb3duIGNvbXByZXNzaW9uIG1lY2hhbmlzbXMgYW5kIGFyZSBpbiBhIGJldHRlciBw
b3NpdGlvbiB0aGFuIHRoZSBUTFMgc3RhY2sgdG8KYXZvaWQgdmFyaWFudHMgb2YgdGhlIENSSU1F
IGFuZCBCUkVBQ0ggYXR0YWNrcy4KCiMjIyBSZW1vdmUgc3VwcG9ydCBmb3IgVExTIFJDNC1iYXNl
ZCBjaXBoZXJzdWl0ZXMKClRoaXMgZG9lcyBub3QgYWZmZWN0IHBlb3BsZSB3aG8gdXNlZCB0aGUg
ZGVmYXVsdCBgbWJlZHRsc19jb25maWcuaGAgYW5kIHRoZQpkZWZhdWx0Cmxpc3Qgb2YgY2lwaGVy
c3VpdGVzLCBhcyBSQzQtYmFzZWQgY2lwaGVyc3VpdGVzIHdlcmUgYWxyZWFkeSBub3QgbmVnb3Rp
YXRlZCBpbgp0aGF0IGNhc2UuCgpQbGVhc2Ugc3dpdGNoIHRvIGFueSBvZiB0aGUgbW9kZXJuLCBy
ZWNvbW1lbmRlZCBjaXBoZXJzdWl0ZXMgKGJhc2VkIG9uCkFFUy1HQ00sIEFFUy1DQ00gb3IgQ2hh
Y2hhUG9seSBmb3IgZXhhbXBsZSkgYW5kIGlmIHlvdXIgcGVlciBkb2Vzbid0IHN1cHBvcnQKYW55
LCBlbmNvdXJhZ2UgdGhlbSB0byB1cGdyYWRlIHRoZWlyIHNvZnR3YXJlLgoKIyMjIFJlbW92ZSBz
dXBwb3J0IGZvciBUTFMgc2luZ2xlLURFUyBjaXBoZXJzdWl0ZXMKClRoaXMgZG9lc24ndCBhZmZl
Y3QgcGVvcGxlIHVzaW5nIHRoZSBkZWZhdWx0IGNvbmZpZ3VyYXRpb24gYXMgaXQgd2FzIGFscmVh
ZHkKZGlzYWJsZWQgYnkgZGVmYXVsdC4KClBsZWFzZSBzd2l0Y2ggdG8gYW55IG9mIHRoZSBtb2Rl
cm4sIHJlY29tbWVuZGVkIGNpcGhlcnN1aXRlcyAoYmFzZWQgb24KQUVTLUdDTSwgQUVTLUNDTSBv
ciBDaGFjaGFQb2x5IGZvciBleGFtcGxlKSBhbmQgaWYgeW91ciBwZWVyIGRvZXNuJ3Qgc3VwcG9y
dAphbnksIGVuY291cmFnZSB0aGVtIHRvIHVwZ3JhZGUgdGhlaXIgc29mdHdhcmUuCgojIyMgUmVt
b3ZlIHN1cHBvcnQgZm9yIFRMUyByZWNvcmQtbGV2ZWwgaGFyZHdhcmUgYWNjZWxlcmF0aW9uCgpU
aGlzIGRvZXNuJ3QgYWZmZWN0IHBlb3BsZSB1c2luZyB0aGUgZGVmYXVsdCBjb25maWd1cmF0aW9u
IGFzIGl0IHdhcyBhbHJlYWR5CmRpc2FibGVkIGJ5IGRlZmF1bHQuCgpUaGlzIGZlYXR1cmUgaGFk
IGJlZW4gYnJva2VuIGZvciBhIHdoaWxlIHNvIHdlIGRvdWJ0IGFueW9uZSBzdGlsbCB1c2VkIGl0
LgpIb3dldmVyIGlmIHlvdSBkaWQsIHBsZWFzZSByZWFjaCBvdXQgb24gdGhlIG1haWxpbmcgbGlz
dCBhbmQgbGV0IHVzIGtub3cgYWJvdXQKeW91ciB1c2UgY2FzZS4KCiMjIyBSZW1vdmUgY29uZmln
IG9wdGlvbiBgTUJFRFRMU19TU0xfREVGQVVMVF9USUNLRVRfTElGRVRJTUVgClRoaXMgZG9lc24n
dCBhZmZlY3QgcGVvcGxlIHVzaW5nIHRoZSBkZWZhdWx0IGNvbmZpZ3VyYXRpb24uCgpUaGlzIG9w
dGlvbiBoYXMgbm90IGhhZCBhbnkgZWZmZWN0IGZvciBhIGxvbmcgdGltZS4gUGxlYXNlIHVzZSB0
aGUgYGxpZmV0aW1lYApwYXJhbWV0ZXIgb2YgYG1iZWR0bHNfc3NsX3RpY2tldF9zZXR1cCgpYCBp
bnN0ZWFkLgoKIyMjIENvbWJpbmUgdGhlIGBNQkVEVExTX1NTTF9DSURfUEFERElOR19HUkFOVUxB
UklUWWAgYW5kCmBNQkVEVExTX1NTTF9UTFMxXzNfUEFERElOR19HUkFOVUxBUklUWWAgb3B0aW9u
cwoKVGhpcyBjaGFuZ2UgYWZmZWN0cyB1c2VycyB3aG8gbW9kaWZpZWQgdGhlIGRlZmF1bHQgYG1i
ZWR0bHNfY29uZmlnLmhgIHBhZGRpbmcKZ3JhbnVsYXJpdHkKc2V0dGluZ3MsIGkuZS4gZW5hYmxl
ZCBhdCBsZWFzdCBvbmUgb2YgdGhlIG9wdGlvbnMuCgpUaGUgYG1iZWR0bHNfY29uZmlnLmhgIG9w
dGlvbnMgYE1CRURUTFNfU1NMX0NJRF9QQURESU5HX0dSQU5VTEFSSVRZYCBhbmQKYE1CRURUTFNf
U1NMX1RMUzFfM19QQURESU5HX0dSQU5VTEFSSVRZYCB3ZXJlIGNvbWJpbmVkIGludG8gb25lIG9w
dGlvbiBiZWNhdXNlCnRoZXkgdXNlZCBleGFjdGx5IHRoZSBzYW1lIHBhZGRpbmcgbWVjaGFuaXNt
IGFuZCBoZW5jZSB0aGVpciByZXNwZWN0aXZlIHBhZGRpbmcKZ3JhbnVsYXJpdGllcyBjYW4gYmUg
dXNlZCBpbiBleGFjdGx5IHRoZSBzYW1lIHdheS4gVGhpcyBjaGFuZ2Ugc2ltcGxpZmllcyB0aGUK
Y29kZSBtYWludGVuYW5jZS4KClRoZSBuZXcgc2luZ2xlIG9wdGlvbiBgTUJFRFRMU19TU0xfQ0lE
X1RMUzFfM19QQURESU5HX0dSQU5VTEFSSVRZYCBjYW4gYmUgdXNlZApmb3IgYm90aCBEVExTLUNJ
RCBhbmQgVExTIDEuMy4KCiMjIyBUTFMgbm93IGZhdm9ycyBmYXN0ZXIgY3VydmVzIG92ZXIgbGFy
Z2VyIGN1cnZlcwoKVGhlIGRlZmF1bHQgcHJlZmVyZW5jZSBvcmRlciBmb3IgY3VydmVzIGluIFRM
UyBub3cgZmF2b3JzIHJlc291cmNlIHVzYWdlCihwZXJmb3JtYW5jZSBhbmQgbWVtb3J5IGNvbnN1
bXB0aW9uKSBvdmVyIHNpemUuIFRoZSBleGFjdCBvcmRlciBpcyB1bnNwZWNpZmllZAphbmQgbWF5
IGNoYW5nZSwgYnV0IGdlbmVyYWxseSB5b3UgY2FuIGV4cGVjdCAyNTYtYml0IGN1cnZlcyB0byBi
ZSBwcmVmZXJyZWQgb3ZlcgpsYXJnZXIgY3VydmVzLgoKSWYgeW91IHByZWZlciBhIGRpZmZlcmVu
dCBvcmRlciwgY2FsbCBgbWJlZHRsc19zc2xfY29uZl9ncm91cHMoKWAgd2hlbgpjb25maWd1cmlu
ZyBhIFRMUyBjb25uZWN0aW9uLgoKIyMjIFNTTCBrZXkgZXhwb3J0IGludGVyZmFjZSBjaGFuZ2UK
ClRoaXMgYWZmZWN0cyB1c2VycyBvZiB0aGUgU1NMIGtleSBleHBvcnQgQVBJczoKYGBgCiAgICBt
YmVkdGxzX3NzbF9jb25mX2V4cG9ydF9rZXlzX2NiKCkKICAgIG1iZWR0bHNfc3NsX2NvbmZfZXhw
b3J0X2tleXNfZXh0X2NiKCkKYGBgCgpUaG9zZSBBUElzIGhhdmUgYmVlbiByZW1vdmVkIGFuZCBy
ZXBsYWNlZCBieSB0aGUgbmV3IEFQSQpgbWJlZHRsc19zc2xfc2V0X2V4cG9ydF9rZXlzX2NiKClg
LiBUaGlzIEFQSSBkaWZmZXJzIGZyb20KdGhlIHByZXZpb3VzIGtleSBleHBvcnQgQVBJIGluIHRo
ZSBmb2xsb3dpbmcgd2F5czoKCi0gSXQgaXMgbm8gbG9uZ2VyIGJvdW5kIHRvIGFuIFNTTCBjb25m
aWd1cmF0aW9uLCBidXQgdG8gYW4KICBTU0wgY29udGV4dC4gVGhpcyBhbGxvd3MgdXNlcnMgdG8g
bW9yZSBlYXNpbHkgaWRlbnRpZnkgdGhlCiAgY29ubmVjdGlvbiBhbiBleHBvcnRlZCBrZXkgYmVs
b25ncyB0by4KLSBJdCBubyBsb25nZXIgZXhwb3J0cyByYXcga2V5cyBhbmQgSVYuCi0gQSBzZWNy
ZXQgdHlwZSBwYXJhbWV0ZXIgaGFzIGJlZW4gYWRkZWQgdG8gaWRlbnRpZnkgd2hpY2gga2V5CiAg
aXMgYmVpbmcgZXhwb3J0ZWQuIEZvciBUTFMgMS4yLCBvbmx5IHRoZSBtYXN0ZXIgc2VjcmV0IGlz
CiAgZXhwb3J0ZWQsIGJ1dCB1cGNvbWluZyBUTFMgMS4zIHN1cHBvcnQgd2lsbCBhZGQgb3RoZXIg
a2luZHMgb2Yga2V5cy4KLSBUaGUgY2FsbGJhY2sgbm93IHNwZWNpZmllcyBhIHZvaWQgcmV0dXJu
IHR5cGUsIHJhdGhlciB0aGFuCiAgcmV0dXJuaW5nIGFuIGVycm9yIGNvZGUuIEl0IGlzIHRoZSBy
ZXNwb25zaWJpbGl0eSBvZiB0aGUgYXBwbGljYXRpb24KICB0byBoYW5kbGUgZmFpbHVyZXMgaW4g
dGhlIGtleSBleHBvcnQgY2FsbGJhY2ssIGZvciBleGFtcGxlIGJ5CiAgc2h1dHRpbmcgZG93biB0
aGUgVExTIGNvbm5lY3Rpb24uCgpGb3IgdXNlcnMgd2hpY2ggZG8gbm90IHJlbHkgb24gcmF3IGtl
eXMgYW5kIElWLCBhZGp1c3RpbmcgdG8gdGhlIG5ldwpjYWxsYmFjayB0eXBlIHNob3VsZCBiZSBz
dHJhaWdodGZvcndhcmQg4oCUIHNlZSB0aGUgZXhhbXBsZSBwcm9ncmFtcwpgcHJvZ3JhbXMvc3Ns
L3NzbF9jbGllbnQyYCBhbmQgYHByb2dyYW1zL3NzbC9zc2xfc2VydmVyMmAgZm9yIGNhbGxiYWNr
cwpmb3IgTlNTS2V5bG9nLCBFQVAtVExTIGFuZCBEVExTLVNSVFAuCgpVc2VycyB3aGljaCByZXF1
aXJlIGFjY2VzcyB0byB0aGUgcmF3IGtleXMgdXNlZCB0byBzZWN1cmUgYXBwbGljYXRpb24KdHJh
ZmZpYyBtYXkgZGVyaXZlIHRob3NlIGJ5IGhhbmQgYmFzZWQgb24gdGhlIG1hc3RlciBzZWNyZXQg
YW5kIHRoZQpoYW5kc2hha2UgdHJhbnNjcmlwdCBoYXNoZXMgd2hpY2ggY2FuIGJlIG9idGFpbmVk
IGZyb20gdGhlIHJhdyBkYXRhCm9uIHRoZSB3aXJlLiBTdWNoIHVzZXJzIGFyZSBhbHNvIGVuY291
cmFnZWQgdG8gcmVhY2ggb3V0IHRvIHRoZQpNYmVkIFRMUyB0ZWFtIG9uIHRoZSBtYWlsaW5nIGxp
c3QsIHRvIGxldCB0aGUgdGVhbSBrbm93IGFib3V0IHRoZWlyCnVzZSBjYXNlLgoKIyMjIFJlbW92
ZSBNYXhpbXVtRnJhZ21lbnRMZW5ndGggKE1GTCkgcXVlcnkgQVBJCgpUaGlzIGFmZmVjdHMgdXNl
cnMgd2hpY2ggdXNlIHRoZSBNRkwgcXVlcnkgQVBJcwpgbWJlZHRsc19zc2xfZ2V0X3tpbnB1dCxv
dXRwdXR9X21heF9mcmFnX2xlbigpYCB0bwppbmZlciB1cHBlciBib3VuZHMgb24gdGhlIHBsYWlu
dGV4dCBzaXplIG9mIGluY29taW5nIGFuZApvdXRnb2luZyByZWNvcmQuCgpVc2VycyBzaG91bGQg
c3dpdGNoIHRvIGBtYmVkdGxzX3NzbF9nZXRfbWF4X3tpbixvdXR9X3JlY29yZF9wYXlsb2FkKClg
Cmluc3RlYWQsIHdoaWNoIGFsc28gcHJvdmlkZXMgc3VjaCB1cHBlciBib3VuZHMgYnV0IHRha2Vz
IG1vcmUgZmFjdG9ycwp0aGFuIGp1c3QgdGhlIE1GTCBjb25maWd1cmF0aW9uIGludG8gYWNjb3Vu
dC4KCiMjIyBSZWxheGVkIHNlbWFudGljcyBmb3IgUFNLIGNvbmZpZ3VyYXRpb24KClRoaXMgYWZm
ZWN0cyB1c2VycyB3aGljaCBjYWxsIHRoZSBQU0sgY29uZmlndXJhdGlvbiBBUElzCmBtYmVkdGxz
X3NzbF9jb25mX3BzaygpYCBhbmQgYG1iZWR0bHNfc3NsX2NvbmZfcHNrX29wYXF1ZSgpYAptdWx0
aXBsZSB0aW1lcyBvbiB0aGUgc2FtZSBTU0wgY29uZmlndXJhdGlvbi4KCkluIE1iZWQgVExTIDIu
eCwgdXNlcnMgd291bGQgb2JzZXJ2ZSBsYXRlciBjYWxscyBvdmVyd3JpdGluZwp0aGUgZWZmZWN0
IG9mIGVhcmxpZXIgY2FsbHMsIHdpdGggdGhlIHByZXZhaWxpbmcgUFNLIGJlaW5nCnRoZSBvbmUg
dGhhdCBoYXMgYmVlbiBjb25maWd1cmVkIGxhc3QuIEluIE1iZWQgVExTIDMuMCwKY2FsbGluZyBg
bWJlZHRsc19zc2xfY29uZl9wc2tbX29wYXF1ZV0oKWAgbXVsdGlwbGUgdGltZXMKd2lsbCByZXR1
cm4gYW4gZXJyb3IsIGxlYXZpbmcgdGhlIGZpcnN0IFBTSyBpbnRhY3QuCgpUbyBhY2hpZXZlIGVx
dWl2YWxlbnQgZnVuY3Rpb25hbGl0eSB3aGVuIG1pZ3JhdGluZyB0byBNYmVkIFRMUyAzLjAsCnVz
ZXJzIGNhbGxpbmcgYG1iZWR0bHNfc3NsX2NvbmZfcHNrW19vcGFxdWVdKClgIG11bHRpcGxlIHRp
bWVzIHNob3VsZApyZW1vdmUgYWxsIGJ1dCB0aGUgbGFzdCBjYWxsLCBzbyB0aGF0IG9ubHkgb25l
IGNhbGwgdG8gX2VpdGhlcl8KYG1iZWR0bHNfc3NsX2NvbmZfcHNrKClgIF9vcl8gYG1iZWR0bHNf
c3NsX2NvbmZfcHNrX29wYXF1ZSgpYApyZW1haW5zLgoKIyMjIFJlbW92ZSB0aGUgY29uZmlndXJh
dGlvbiB0byBlbmFibGUgd2VhayBjaXBoZXJzdWl0ZXMgaW4gU1NMIC8gVExTCgpUaGlzIGRvZXMg
bm90IGFmZmVjdCB1c2VycyB3aG8gdXNlIHRoZSBkZWZhdWx0IGBtYmVkdGxzX2NvbmZpZy5oYCwg
YXMgdGhpcwpvcHRpb24gd2FzCmFscmVhZHkgb2ZmIGJ5IGRlZmF1bHQuCgpJZiB5b3Ugd2VyZSB1
c2luZyBhIHdlYWsgY2lwaGVyLCBwbGVhc2Ugc3dpdGNoIHRvIGFueSBvZiB0aGUgbW9kZXJuLApy
ZWNvbW1lbmRlZCBjaXBoZXJzdWl0ZXMgKGJhc2VkIG9uIEFFUy1HQ00sIEFFUy1DQ00gb3IgQ2hh
Y2hhUG9seSBmb3IgZXhhbXBsZSkKYW5kIGlmIHlvdXIgcGVlciBkb2Vzbid0IHN1cHBvcnQgYW55
LCBlbmNvdXJhZ2UgdGhlbSB0byB1cGdyYWRlIHRoZWlyIHNvZnR3YXJlLgoKSWYgeW91IHdlcmUg
dXNpbmcgYSBjaXBoZXJzdWl0ZSB3aXRob3V0IGVuY3J5cHRpb24sIHlvdSBqdXN0IGhhdmUgdG8K
ZW5hYmxlIGBNQkVEVExTX0NJUEhFUl9OVUxMX0NJUEhFUmAgbm93LgoKIyMjIFJlbW92ZSB0aGUg
YE1CRURUTFNfU1NMX01BWF9DT05URU5UX0xFTmAgY29uZmlndXJhdGlvbiBvcHRpb24KClRoaXMg
YWZmZWN0cyB1c2VycyB3aG8gdXNlIHRoZSBgTUJFRFRMU19TU0xfTUFYX0NPTlRFTlRfTEVOYCBv
cHRpb24gdG8Kc2V0IHRoZSBtYXhpbXVtIGxlbmd0aCBvZiBpbmNvbWluZyBhbmQgb3V0Z29pbmcg
cGxhaW50ZXh0IGZyYWdtZW50cywKd2hpY2ggY2FuIHNhdmUgbWVtb3J5IGJ5IHJlZHVjaW5nIHRo
ZSBzaXplIG9mIHRoZSBUTFMgSS9PIGJ1ZmZlcnMuCgpUaGlzIG9wdGlvbiBpcyByZXBsYWNlZCBi
eSB0aGUgbW9yZSBmaW5lLWdyYWluZWQgb3B0aW9ucwpgTUJFRFRMU19TU0xfSU5fQ09OVEVOVF9M
RU5gIGFuZCBgTUJFRFRMU19TU0xfT1VUX0NPTlRFTlRfTEVOYCB0aGF0IHNldAp0aGUgbWF4aW11
bSBpbmNvbWluZyBhbmQgb3V0Z29pbmcgcGxhaW50ZXh0IGZyYWdtZW50IGxlbmd0aHMsIHJlc3Bl
Y3RpdmVseS4KCiMjIyBSZW1vdmUgdGhlIFNTTCBBUEkgYG1iZWR0bHNfc3NsX2dldF9zZXNzaW9u
X3BvaW50ZXIoKWAKVGhpcyBhZmZlY3RzIHR3byBjbGFzc2VzIG9mIHVzZXJzOgoKMS4gVXNlcnMg
d2hvIG1hbnVhbGx5IGluc3BlY3QgcGFydHMgb2YgdGhlIGN1cnJlbnQgc2Vzc2lvbiB0aHJvdWdo
CiAgIGRpcmVjdCBzdHJ1Y3R1cmUgZmllbGQgYWNjZXNzLgoKMi4gVXNlcnMgb2Ygc2Vzc2lvbiBy
ZXN1bXB0aW9uIHdobyBxdWVyeSB0aGUgY3VycmVudCBzZXNzaW9uCiAgIHZpYSBgbWJlZHRsc19z
c2xfZ2V0X3Nlc3Npb25fcG9pbnRlcigpYCBwcmlvciB0byBzYXZpbmcgb3IgZXhwb3J0aW5nCiAg
IGl0IHZpYSBgbWJlZHRsc19zc2xfc2Vzc2lvbl9jb3B5KClgIG9yIGBtYmVkdGxzX3NzbF9zZXNz
aW9uX3NhdmUoKWAsCiAgIHJlc3BlY3RpdmVseS4KCk1pZ3JhdGlvbiBwYXRoczoKCjEuIE1iZWQg
VExTIDMuMCBkb2VzIG5vdCBvZmZlciBhIG1pZ3JhdGlvbiBwYXRoIGZvciB0aGUgdXNlIGNhc2Ug
MTogTGlrZSBtYW55CiAgIG90aGVyIE1iZWQgVExTIHN0cnVjdHVyZXMsIHRoZSBzdHJ1Y3R1cmUg
b2YgYG1iZWR0bHNfc3NsX3Nlc3Npb25gIGlzIG5vCiAgIGxvbmdlciBwYXJ0IG9mIHRoZSBwdWJs
aWMgQVBJIGluIE1iZWQgVExTIDMuMCwgYW5kIGRpcmVjdCBzdHJ1Y3R1cmUgZmllbGQKICAgYWNj
ZXNzIGlzIG5vIGxvbmdlciBzdXBwb3J0ZWQuIFBsZWFzZSBzZWUgdGhlIFtzZWN0aW9uIG9uIHBy
aXZhdGUgc3RydWN0dXJlCiAgIGZpZWxkc10oI21vc3Qtc3RydWN0dXJlLWZpZWxkcy1hcmUtbm93
LXByaXZhdGUpIGZvciBtb3JlIGRldGFpbHMuCgoyLiBVc2VycyBzaG91bGQgcmVwbGFjZSBjYWxs
cyB0byBgbWJlZHRsc19zc2xfZ2V0X3Nlc3Npb25fcG9pbnRlcigpYCBieQogICBjYWxscyB0byBg
bWJlZHRsc19zc2xfZ2V0X3Nlc3Npb24oKWAgYXMgZGVtb25zdHJhdGVkIGluIHRoZSBleGFtcGxl
CiAgIHByb2dyYW0gYHByb2dyYW1zL3NzbC9zc2xfY2xpZW50Mi5jYC4KCiMjIyBSZW1vdmUgYE1C
RURUTFNfU1NMX0RUTFNfQkFETUFDX0xJTUlUYCBvcHRpb24KClRoaXMgY2hhbmdlIGRvZXMgbm90
IGFmZmVjdCB1c2VycyB3aG8gdXNlZCB0aGUgZGVmYXVsdCBgbWJlZHRsc19jb25maWcuaGAsIGFz
CnRoZSBvcHRpb24KYE1CRURUTFNfU1NMX0RUTFNfQkFETUFDX0xJTUlUYCB3YXMgYWxyZWFkeSBv
biBieSBkZWZhdWx0LgoKVGhpcyBvcHRpb24gd2FzIGEgdHJhZGUtb2ZmIGJldHdlZW4gZnVuY3Rp
b25hbGl0eSBhbmQgY29kZSBzaXplOiBpdCBhbGxvd2VkCnVzZXJzIHdobyBkaWRuJ3QgbmVlZCB0
aGF0IGZlYXR1cmUgdG8gYXZvaWQgcGF5aW5nIHRoZSBjb3N0IGluIGNvZGUgc2l6ZSwgYnkKZGlz
YWJsaW5nIGl0LgoKVGhpcyBvcHRpb24gaXMgbm8gbG9uZ2VyIHByZXNlbnQsIGJ1dCBpdHMgZnVu
Y3Rpb25hbGl0eSBpcyBub3cgYWx3YXlzIGVuYWJsZWQuCiMjIyBEZXByZWNhdGVkIGZ1bmN0aW9u
cyB3ZXJlIHJlbW92ZWQgZnJvbSBTU0wKClRoZSBmdW5jdGlvbiBgbWJlZHRsc19zc2xfY29uZl9k
aF9wYXJhbSgpYCB3YXMgcmVtb3ZlZC4gUGxlYXNlIHVzZQpgbWJlZHRsc19zc2xfY29uZl9kaF9w
YXJhbV9iaW4oKWAgb3IgYG1iZWR0bHNfc3NsX2NvbmZfZGhfcGFyYW1fY3R4KClgIGluc3RlYWQu
CgpUaGUgZnVuY3Rpb24gYG1iZWR0bHNfc3NsX2dldF9tYXhfZnJhZ19sZW4oKWAgd2FzIHJlbW92
ZWQuIFBsZWFzZSB1c2UKYG1iZWR0bHNfc3NsX2dldF9tYXhfb3V0X3JlY29yZF9wYXlsb2FkKClg
IGFuZApgbWJlZHRsc19zc2xfZ2V0X21heF9pbl9yZWNvcmRfcGF5bG9hZCgpYAppbnN0ZWFkLgoK
IyMjIFJlbW92ZSBgTUJFRFRMU19TU0xfUkVDT1JEX0NIRUNLSU5HYCBvcHRpb24gYW5kIGVuYWJs
ZSBpdHMgYWN0aW9uIGJ5IGRlZmF1bHQKClRoaXMgY2hhbmdlIGRvZXMgbm90IGFmZmVjdCB1c2Vy
cyB3aG8gdXNlIHRoZSBkZWZhdWx0IGBtYmVkdGxzX2NvbmZpZy5oYCwgYXMgdGhlCm9wdGlvbiBg
TUJFRFRMU19TU0xfUkVDT1JEX0NIRUNLSU5HYCB3YXMgYWxyZWFkeSBvbiBieSBkZWZhdWx0LgoK
VGhpcyBvcHRpb24gd2FzIGFkZGVkIG9ubHkgdG8gY29udHJvbCBjb21waWxhdGlvbiBvZiBvbmUg
ZnVuY3Rpb24sCiBgbWJlZHRsc19zc2xfY2hlY2tfcmVjb3JkKClgLCB3aGljaCBpcyBvbmx5IHVz
ZWZ1bCBpbiBzb21lIHNwZWNpZmljIGNhc2VzLCBzbwogaXQKd2FzIG1hZGUgb3B0aW9uYWwgdG8g
YWxsb3cgdXNlcnMgd2hvIGRvbid0IG5lZWQgaXQgdG8gc2F2ZSBzb21lIGNvZGUgc3BhY2UuCkhv
d2V2ZXIsIHRoZSBzYW1lIGVmZmVjdCBjYW4gYmUgYWNoaWV2ZWQgYnkgdXNpbmcgbGluay10aW1l
IGdhcmJhZ2UgY29sbGVjdGlvbi4KClVzZXJzIHdobyBjaGFuZ2VkIHRoZSBkZWZhdWx0IHNldHRp
bmcgb2YgdGhlIG9wdGlvbiBuZWVkIHRvIGNoYW5nZSB0aGUgY29uZmlnLwpidWlsZCBzeXN0ZW0g
dG8gcmVtb3ZlIHRoYXQgY2hhbmdlLgoKIyMjIFNlc3Npb24gQ2FjaGUgQVBJIENoYW5nZQoKVGhp
cyBhZmZlY3RzIHVzZXJzIHdobyB1c2UgYG1iZWR0bHNfc3NsX2NvbmZfc2Vzc2lvbl9jYWNoZSgp
YAp0byBjb25maWd1cmUgYSBjdXN0b20gc2Vzc2lvbiBjYWNoZSBpbXBsZW1lbnRhdGlvbiBkaWZm
ZXJlbnQKZnJvbSB0aGUgb25lIE1iZWQgVExTIGltcGxlbWVudHMgaW4gYGxpYnJhcnkvc3NsX2Nh
Y2hlLmNgLgoKVGhvc2UgdXNlcnMgd2lsbCBuZWVkIHRvIG1vZGlmeSB0aGUgQVBJIG9mIHRoZWly
IHNlc3Npb24gY2FjaGUKaW1wbGVtZW50YXRpb24gdG8gdGhhdCBvZiBhIGtleS12YWx1ZSBzdG9y
ZSB3aXRoIGtleXMgYmVpbmcKc2Vzc2lvbiBJRHMgYW5kIHZhbHVlcyBiZWluZyBpbnN0YW5jZXMg
b2YgYG1iZWR0bHNfc3NsX3Nlc3Npb25gOgoKYGBgQwp0eXBlZGVmIGludCBtYmVkdGxzX3NzbF9j
YWNoZV9nZXRfdCggdm9pZCAqZGF0YSwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHVuc2lnbmVkIGNoYXIgY29uc3QgKnNlc3Npb25faWQsCiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBzaXplX3Qgc2Vzc2lvbl9pZF9sZW4sCiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBtYmVkdGxzX3NzbF9zZXNzaW9uICpzZXNzaW9uICk7CnR5cGVk
ZWYgaW50IG1iZWR0bHNfc3NsX2NhY2hlX3NldF90KCB2b2lkICpkYXRhLAogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgY2hhciBjb25zdCAqc2Vzc2lvbl9pZCwK
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNpemVfdCBzZXNzaW9uX2lkX2xl
biwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNvbnN0IG1iZWR0bHNfc3Ns
X3Nlc3Npb24gKnNlc3Npb24gKTsKYGBgCgpTaW5jZSB0aGUgc3RydWN0dXJlIG9mIGBtYmVkdGxz
X3NzbF9zZXNzaW9uYCBpcyBubyBsb25nZXIgcHVibGljIGZyb20gMy4wCm9ud2FyZHMsIHBvcnRh
YmxlIHNlc3Npb24gY2FjaGUgaW1wbGVtZW50YXRpb25zIG11c3Qgbm90IGFjY2VzcyBmaWVsZHMg
b2YKYG1iZWR0bHNfc3NsX3Nlc3Npb25gLiBTZWUgdGhlIGNvcnJlc3BvbmRpbmcgbWlncmF0aW9u
IGd1aWRlLiBVc2VycyB0aGF0CmZpbmQgdGhlbXNlbHZlcyB1bmFibGUgdG8gbWlncmF0ZSB0aGVp
ciBzZXNzaW9uIGNhY2hlIGZ1bmN0aW9uYWxpdHkgd2l0aG91dAphY2Nlc3NpbmcgZmllbGRzIG9m
IGBtYmVkdGxzX3NzbF9zZXNzaW9uYCBzaG91bGQgZGVzY3JpYmUgdGhlaXIgdXNlIGNhc2UKb24g
dGhlIE1iZWQgVExTIG1haWxpbmcgbGlzdC4KCiMjIyBDaGFuZ2VzIGluIHRoZSBTU0wgZXJyb3Ig
Y29kZSBzcGFjZQpUaGlzIGFmZmVjdHMgdXNlcnMgbWFudWFsbHkgY2hlY2tpbmcgZm9yIHRoZSBm
b2xsb3dpbmcgZXJyb3IgY29kZXM6CgotIGBNQkVEVExTX0VSUl9TU0xfQ0VSVElGSUNBVEVfUkVR
VUlSRURgCi0gYE1CRURUTFNfRVJSX1NTTF9JTlZBTElEX1ZFUklGWV9IQVNIYAotIGBNQkVEVExT
X0VSUl9TU0xfQ0VSVElGSUNBVEVfVE9PX0xBUkdFYAotIGBNQkVEVExTX0VSUl9TU0xfTk9fQ0lQ
SEVSX0NIT1NFTmAKLSBgTUJFRFRMU19FUlJfU1NMX05PX1VTQUJMRV9DSVBIRVJTVUlURWAKLSBg
TUJFRFRMU19FUlJfU1NMX0JBRF9IU19YWFhgCgpNaWdyYXRpb24gcGF0aHM6Ci0gYE1CRURUTFNf
RVJSX1NTTF9DRVJUSUZJQ0FURV9UT09fTEFSR0VgIGhhcyBiZWVuIHJlbW92ZWQsIGFuZAogIGBN
QkVEVExTX0VSUl9TU0xfQlVGRkVSX1RPT19TTUFMTGAgaXMgcmV0dXJuZWQgaW5zdGVhZCBpZiB0
aGUgdXNlcidzIG93bgogIGNlcnRpZmljYXRlCiAgaXMgdG9vIGxhcmdlIHRvIGZpdCBpbnRvIHRo
ZSBvdXRwdXQgYnVmZmVycy4KCiAgVXNlcnMgc2hvdWxkIGNoZWNrIGZvciBgTUJFRFRMU19FUlJf
U1NMX0JVRkZFUl9UT09fU01BTExgIGluc3RlYWQsIGFuZAogIHBvdGVudGlhbGx5CiAgY29tcGFy
ZSB0aGUgc2l6ZSBvZiB0aGVpciBvd24gY2VydGlmaWNhdGUgYWdhaW5zdCB0aGUgY29uZmlndXJl
ZCBzaXplIG9mIHRoZQogIG91dHB1dCBidWZmZXIgdG8KICB1bmRlcnN0YW5kIGlmIHRoZSBlcnJv
ciBpcyBkdWUgdG8gYW4gb3Zlcmx5IGxhcmdlIGNlcnRpZmljYXRlLgoKLSBgTUJFRFRMU19FUlJf
U1NMX05PX0NJUEhFUl9DSE9TRU5gIGFuZCBgTUJFRFRMU19FUlJfU1NMX05PX1VTQUJMRV9DSVBI
RVJTVUlURWAKICBoYXZlIGJlZW4KICByZXBsYWNlZCBieSBgTUJFRFRMU19FUlJfU1NMX0hBTkRT
SEFLRV9GQUlMVVJFYC4KCi0gQWxsIGNvZGVzIG9mIHRoZSBmb3JtIGBNQkVEVExTX0VSUl9TU0xf
QkFEX0hTX1hYWGAgaGF2ZSBiZWVuIHJlcGxhY2VkIGJ5CiAgdmFyaW91cyBhbHRlcm5hdGl2ZXMs
IHdoaWNoIGdpdmUgbW9yZSBpbmZvcm1hdGlvbiBhYm91dCB0aGUgdHlwZSBvZiBlcnJvcgogIHJh
aXNlZC4KCiAgVXNlcnMgc2hvdWxkIGNoZWNrIGZvciB0aGUgbmV3bHkgaW50cm9kdWNlZCBnZW5l
cmljIGVycm9yIGNvZGVzCiAgYW5kIHRoZSBwcmUtZXhpc3RpbmcgZ2VuZXJpYyBlcnJvciBjb2Rl
cwogIGluc3RlYWQuCiMjIyBNb2RpZmllZCBzZW1hbnRpY3Mgb2YgYG1iZWR0bHNfc3NsX3tnZXQs
c2V0fV9zZXNzaW9uKClgCgpUaGlzIGFmZmVjdHMgdXNlcnMgd2hvIGNhbGwgYG1iZWR0bHNfc3Ns
X2dldF9zZXNzaW9uKClgIG9yCmBtYmVkdGxzX3NzbF9zZXRfc2Vzc2lvbigpYCBtdWx0aXBsZSB0
aW1lcyBvbiB0aGUgc2FtZSBTU0wgY29udGV4dApyZXByZXNlbnRpbmcgYW4gZXN0YWJsaXNoZWQg
VExTIDEuMiBjb25uZWN0aW9uLgpUaG9zZSB1c2VycyB3aWxsIG5vdyBvYnNlcnZlIHRoZSBzZWNv
bmQgY2FsbCB0byBmYWlsIHdpdGgKYE1CRURUTFNfRVJSX1NTTF9GRUFUVVJFX1VOQVZBSUxBQkxF
YC4KCk1pZ3JhdGlvbiBwYXRoOgotIEV4cG9ydGluZyB0aGUgc2FtZSBUTFMgMS4yIGNvbm5lY3Rp
b24gbXVsdGlwbGUgdGltZXMgdmlhCiAgYG1iZWR0bHNfc3NsX2dldF9zZXNzaW9uKClgIGxlYWRz
IHRvIG11bHRpcGxlIGNvcGllcyBvZgogIHRoZSBzYW1lIHNlc3Npb24uIFRoaXMgdXNlIG9mIGBt
YmVkdGxzX3NzbF9nZXRfc2Vzc2lvbigpYAogIGlzIGRpc2NvdXJhZ2VkLCBhbmQgdGhlIGZvbGxv
d2luZyBzaG91bGQgYmUgY29uc2lkZXJlZDoKCiMjIyBUdXJuIGBNQkVEVExTX1NTTF9TUlZfUkVT
UEVDVF9DTElFTlRfUFJFRkVSRU5DRWAgY29uZmlndXJhdGlvbiBvcHRpb24gaW50byBhCnJ1bnRp
bWUgb3B0aW9uCgpUaGlzIGNoYW5nZSBhZmZlY3RzIHVzZXJzIHdobyB3ZXJlIGVuYWJsaW5nCmBN
QkVEVExTX1NTTF9TUlZfUkVTUEVDVF9DTElFTlRfUFJFRkVSRU5DRWAKb3B0aW9uIGluIHRoZSBg
bWJlZHRsc19jb25maWcuaGAKClRoaXMgb3B0aW9uIGhhcyBiZWVuIHJlbW92ZWQgYW5kIGEgbmV3
IGZ1bmN0aW9uIHdpdGggc2ltaWxhciBmdW5jdGlvbmFsaXR5IGhhcwpiZWVuIGludHJvZHVjZWQg
aW50byB0aGUgU1NMIEFQSS4KClRoaXMgbmV3IGZ1bmN0aW9uIGBtYmVkdGxzX3NzbF9jb25mX3By
ZWZlcmVuY2Vfb3JkZXIoKWAgY2FuIGJlIHVzZWQgdG8KY2hhbmdlIHRoZSBwcmVmZXJyZWQgb3Jk
ZXIgb2YgY2lwaGVyc3VpdGVzIG9uIHRoZSBzZXJ2ZXIgdG8gdGhvc2UgdXNlZCBvbiB0aGUKY2xp
ZW50LAplLmcuOiBgbWJlZHRsc19zc2xfY29uZl9wcmVmZXJlbmNlX29yZGVyKHNzbF9jb25maWcs
Ck1CRURUTFNfU1NMX1NSVl9DSVBIRVJTVUlURV9PUkRFUl9DTElFTlQpYApoYXMgdGhlIHNhbWUg
ZWZmZWN0IGFzIGVuYWJsaW5nIHRoZSByZW1vdmVkIG9wdGlvbi4gVGhlIGRlZmF1bHQgc3RhdGUg
aXMgdG8gdXNlCnRoZSBzZXJ2ZXIgb3JkZXIgb2Ygc3VpdGVzLgoKIyMjIFN0cmVuZ3RoZW4gZGVm
YXVsdCBhbGdvcml0aG0gc2VsZWN0aW9uIGZvciBYLjUwOSBhbmQgVExTCgpUaGUgZGVmYXVsdCBY
LjUwOSB2ZXJpZmljYXRpb24gcHJvZmlsZSAoYG1iZWR0bHNfeDUwOV9jcnRfcHJvZmlsZV9kZWZh
dWx0YCkgYW5kCnRoZSBkZWZhdWx0IGN1cnZlIGFuZCBoYXNoIHNlbGVjdGlvbiBpbiBUTFMgaGF2
ZSBjaGFuZ2VkLiBUaGV5IGFyZSBub3cgYWxpZ25lZCwKZXhjZXB0IHRoYXQgdGhlIFguNTA5IHBy
b2ZpbGUgb25seSBsaXN0cyBjdXJ2ZXMgdGhhdCBzdXBwb3J0IHNpZ25hdHVyZQp2ZXJpZmljYXRp
b24uCgpIYXNoZXMgYW5kIGN1cnZlcyB3ZWFrZXIgdGhhbiAyNTUgYml0cyAoc2VjdXJpdHkgc3Ry
ZW5ndGggbGVzcyB0aGFuIDEyOCBiaXRzKQphcmUgbm8gbG9uZ2VyIGFjY2VwdGVkIGJ5IGRlZmF1
bHQuIFRoZSBmb2xsb3dpbmcgaGFzaGVzIGhhdmUgYmVlbiByZW1vdmVkOiBTSEEtMQooZm9ybWVy
bHkgb25seSBhY2NlcHRlZCBmb3Iga2V5IGV4Y2hhbmdlcyBidXQgbm90IGZvciBjZXJ0aWZpY2F0
ZSBzaWduYXR1cmVzKSwKU0hBLTIyNCAod2Vha2VyIGhhc2hlcyB3ZXJlIGFscmVhZHkgbm90IGFj
Y2VwdGVkKS4gVGhlIGZvbGxvd2luZyBjdXJ2ZXMgaGF2ZQpiZWVuIHJlbW92ZWQ6IHNlY3AxOTJy
MSwgc2VjcDIyNHIxLCBzZWNwMTkyazEsIHNlY3AyMjRrMS4KClRoZSBjb21waWxlLXRpbWUgb3B0
aW9ucyBgTUJFRFRMU19UTFNfREVGQVVMVF9BTExPV19TSEExX0lOX0NFUlRJRklDQVRFU2AgYW5k
CmBNQkVEVExTX1RMU19ERUZBVUxUX0FMTE9XX1NIQTFfSU5fS0VZX0VYQ0hBTkdFYCBhcmUgbm8g
bG9uZ2VyIGF2YWlsYWJsZS4KClRoZSBjdXJ2ZSBzZWNwMjU2azEgaGFzIGFsc28gYmVlbiByZW1v
dmVkIGZyb20gdGhlIGRlZmF1bHQgWC41MDkgYW5kIFRMUwpwcm9maWxlcy4gW1JGQwo4NDIyXSho
dHRwczovL2RhdGF0cmFja2VyLmlldGYub3JnL2RvYy9odG1sL3JmYzg0MjIjc2VjdGlvbi01LjEu
MSkgZGVwcmVjYXRlcyBpdAppbiBUTFMsIGFuZCBpdCBpcyB2ZXJ5IHJhcmVseSB1c2VkLCBhbHRo
b3VnaCBpdCBpcyBub3Qga25vd24gdG8gYmUgd2VhayBhdCB0aGUKdGltZSBvZiB3cml0aW5nLgoK
SWYgeW91IHN0aWxsIG5lZWQgdG8gYWNjZXB0IGNlcnRpZmljYXRlcyBzaWduZWQgd2l0aCBhbGdv
cml0aG1zIHRoYXQgaGF2ZSBiZWVuCnJlbW92ZWQgZnJvbSB0aGUgZGVmYXVsdCBwcm9maWxlLCBj
YWxsIGBtYmVkdGxzX3g1MDlfY3J0X3ZlcmlmeV93aXRoX3Byb2ZpbGVgCmluc3RlYWQgb2YgYG1i
ZWR0bHNfeDUwOV9jcnRfdmVyaWZ5YCBhbmQgcGFzcyBhIHByb2ZpbGUgdGhhdCBhbGxvd3MgdGhl
IGN1cnZlcwphbmQgaGFzaGVzIHlvdSB3YW50LiBGb3IgZXhhbXBsZSwgdG8gYWxsb3cgU0hBLTIy
NDoKYGBgQwptYmVkdGxzX3g1MDlfY3J0X3Byb2ZpbGUgbXlfcHJvZmlsZSA9IG1iZWR0bHNfeDUw
OV9jcnRfcHJvZmlsZV9kZWZhdWx0OwpteV9wcm9maWxlLmFsbG93ZWRfbWRzIHw9IE1CRURUTFNf
WDUwOV9JRF9GTEFHKCBNQkVEVExTX01EX1NIQTIyNCApOwpgYGAKCklmIHlvdSBzdGlsbCBuZWVk
IHRvIGFsbG93IGhhc2hlcyBhbmQgY3VydmVzIGluIFRMUyB0aGF0IGhhdmUgYmVlbiByZW1vdmVk
IGZyb20KdGhlIGRlZmF1bHQgY29uZmlndXJhdGlvbiwgY2FsbCBgbWJlZHRsc19zc2xfY29uZl9z
aWdfaGFzaGVzKClgIGFuZApgbWJlZHRsc19zc2xfY29uZl9ncm91cHMoKWAgd2l0aCB0aGUgZGVz
aXJlZCBsaXN0cy4KCiMjIyBSZW1vdmUgM0RFUyBjaXBoZXJzdWl0ZXMKClRoaXMgY2hhbmdlIGRv
ZXMgbm90IGFmZmVjdCB1c2VycyB1c2luZyBkZWZhdWx0IHNldHRpbmdzIGZvciAzREVTIGluCmBt
YmVkdGxzX2NvbmZpZy5oYApiZWNhdXNlIHRoZSAzREVTIGNpcGhlcnN1aXRlcyB3ZXJlIGRpc2Fi
bGVkIGJ5IHRoYXQuCgozREVTIGhhcyB3ZWFrbmVzc2VzL2xpbWl0YXRpb25zIGFuZCB0aGVyZSBh
cmUgYmV0dGVyIGFsdGVybmF0aXZlcywgYW5kIG1vcmUgYW5kCm1vcmUgc3RhbmRhcmQgYm9kaWVz
IGFyZSByZWNvbW1lbmRpbmcgYWdhaW5zdCBpdHMgdXNlIGluIFRMUy4KClRoZSBtaWdyYXRpb24g
cGF0aCBoZXJlIGlzIHRvIGNob3NlIGZyb20gdGhlIGFsdGVybmF0aXZlcyByZWNvbW1lbmRlZCBp
biB0aGUKbGl0ZXJhdHVyZSwgc3VjaCBhcyBBRVMuCg==

--===============0073581529195870545==--

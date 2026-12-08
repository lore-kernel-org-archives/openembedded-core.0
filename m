Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10429.1796729207442699017
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=jK3MTq8a;
 spf=pass (domain: est.tech, ip: 52.101.69.48, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GPyBdf2VpWP2SOL08W2z47dj4LGIkBjxXOk6UWnXxJetF+CQOKwwfrH2rkQ/3R80DT4jUUKG9OPYDZ9+3qxWm714tzAs0uAQeKc/dulr6Q+G133THtcUUHgcA7pFwqeGkEcenHJTY7DdGwX2oCE6U/18phLglbNOEkewpT+f5BfbjMmSHuxZmK88ABk2OdWHTFoivYNH2XGbJuom816JWx336WmBD+hepRqNnkmBs1Fa8Rjtyb21Rag9M5HW+5wJ2c/lq21oBb6+ZU2ugDhtIf3XzhgUF8eLQTgyGyPBtv2sk/AffbVj/YSs4gY80YYyTRLMeCsfySw1J8Ull7pE7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WCvfW74QplSWdDWer+rB5OYSTZuvKS5C7e2fGH7FC/0=;
 b=zL6aVmPF/0WChG1oMmQtLEl0fx9KPVNPwSSCdh63L0PPDw6A74yxgTZMfSplo0g5FlNjVAg1Wq6XWhlfe7lus+zm7szKoRYsqU+gFd3TvvBkXXTivEWdjV/wrfFByAbPRBxIxoBB1XkrHLryzVXZKkJe3JibI9Dy7oTEHYUWT+thsZjfpWPX6AskMC9Eg/bqC0i0B5XJqH/poNEExRDAxIKVMVXnoYM6Zw5I3VtMcsbtXkerhpVF+K7DUqghN8YITsd6ijKo8PtmMfKkIV9d94keWfjsqBNryqhsZCh+eab1cIK3BOBj1oZHD1x3/PNt4MPACS0E+dzCHPn+VOjjmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WCvfW74QplSWdDWer+rB5OYSTZuvKS5C7e2fGH7FC/0=;
 b=jK3MTq8anT2Iey0A7Ttm7U8+JwO0uff73afphzrpw5pUTNbyq0uBqsGt0qQn1AVXrTKEV+POlQJGlqcdYBsHGkPzxzZiJDF3E5nMj9Zcw+SrlKcEj3ijBS1aG77S33vWlxLqbbH1uP/YJ5jhy32ioYGU+1j0Ow8hCOLphAx47eJM6JFRlpiWfvK2kc9GvHVW5sBl8ZoJNUjAXlaT2fgnbURSy7wj/vdvucXmul/qUuPgBEz8JewnV4pfAqbhoMvzr28C4VHX7ZZE5MYWnQ+aJ3vrR45ndOVOQog4HE1w7U9c1gUJZ02MuFp4hn+UR4PaQYKzte5CVMSOMeL3dcMoFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS2P189MB2605.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:45 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:45 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 22/30] dnf: upgrade 5.4.8.0 -> 5.4.9.0
Date: Tue,  8 Dec 2026 12:25:52 +0100
Message-ID: <20261208112600.18869-23-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB9PR02CA0014.eurprd02.prod.outlook.com
 (2603:10a6:10:1d9::19) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS2P189MB2605:EE_
X-MS-PublicTrafficType: Email
client-request-id: 32df880c-13b3-4b6d-9a83-be760ca16000
request-id: be8c145d-96c1-424f-863d-08df551e2404
X-MS-Office365-Filtering-Correlation-Id: be8c145d-96c1-424f-863d-08df551e2404
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10067099003|261102123227099003|56012099006|261022075727099003|261022115727099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: PwOjAMqoUTqUMc0B+zZT8rh3wzoDcm1wAPc8+1vzA45m+Myc62ATjBhVRwE+qeG1jntOVuan2hnuV+Lp0VOAnzq+T0tDuyd4bEsZq07XnsN74Mc7zi+vSx+w0cypwsUGoMLX+C6SIWUhS0ppUIRa5FmKnKM+6WXiiSxV00zWN/JnWqEuOOEnOkYEUeduyxzDdplzDZR3pmYUxkLAnXmKG3DCn4XZZPV1rkDwNRFsI+cMfSDjPzMMwBOk8d0ariPR4pNFsnjXUjoS3ipNnyVc14fQZmDD94GeMgSS+l0huwDcoA4sfcVqAMZqhhDSpCHH6b9yaLmU/52V7pi0QH5ymIrttASZU6yh6lBl22Yfx3jdfckDG1bnUMA1qTLfyMG5lRfaW71dMnRG/8XKTcPeT8P2VCibU567VDVGB1IhCgHaR8gwmg9hGDWr0jZ27IADq0H6rk1Eyxxz7+44KuzHnreZNi2JZgWzDMwPZrvi3HqxygvwFMbOBiQtNLYZot3Rlekyfojg/bozHjrBZ12HJnaGSjJav97Kv8EdGhXwBFN04qFtvJjN4rKUQCawHncAYeu0pQ59+3kKfz3i6BPvhVOUJu2hqmE0t3UNmf6D7mPTu1C24sXN4SrnrNfVuUt4Kg2Nj5oQt3Ja7ucJoLiqVuXAgbR+Nu8vF8PocrGX22A=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261022115727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vedQq4c7ibxYR50XKg3tW5R1YWyc4AiKDEYCpOxqJpTGRlFb+JLdw5FZ7nVC?=
 =?us-ascii?Q?/Bnhn0tbqNhHbs+G42C9SqJ+Kpzg2HJAL0sGVo6efadNhi6nHK2jFrQJ+ADI?=
 =?us-ascii?Q?lXAEAohXQh3qq8abuhop5menlbjrg5v4hH5qfk+WpjVWIoNVoXWjnA60+s+h?=
 =?us-ascii?Q?j9RpV9GlX7Bde95FkG/Bc7CySiaaRhOFLfFgtCW3f2QHMmHmUL0jqBdjDEeO?=
 =?us-ascii?Q?MHP4fcGOr48cnAt6pu/E0BJFEGIehlomV1z7qeaaQWOBLhcdY6lVXMjLlgmz?=
 =?us-ascii?Q?sPoXyzIOIOXpbHQYMKEMEb1BdA3lH5fp15tFyPM4Fk2Rasizp27j3e6YARPC?=
 =?us-ascii?Q?iwtSYGet8nla3Yk/8hogkfjnx5EYkIBGl6Lf7INTEMzja7Vgn9e2g/2eollO?=
 =?us-ascii?Q?E5Q+U/P0vk+US871+W+tTFWtutX1etUf28OurkkI5TnKc7LrJxObkiM8mCup?=
 =?us-ascii?Q?J4vjx1IbK4vbc2bxTz372+96E/2tjxSeCGEMrtbYsxsvbj+HcEEoSCbUy79K?=
 =?us-ascii?Q?AaM9bcQSxY7i4TUes0N0lxSVuD+rFQbs9ABeBx2usOtYm6aah+P89qpj4I7k?=
 =?us-ascii?Q?oHnwL5WPVGvub7oRKPBfds67TEQJUuHPVc0qXA7vN9kN2AmPqtCvxmOkoTma?=
 =?us-ascii?Q?uL1g/GxP4eVNWYBEtk0CYO37Oa6jd0cXd2d2aNILOK6R/Q5NoLj9fFz1yh5q?=
 =?us-ascii?Q?LSNWlJcAdJYBDbY9De9Vu2LuVyhg0R8fdscUeQn0hFXnZXmmhEBUe7gAeXt+?=
 =?us-ascii?Q?hM7wMmegT6nzUJUkfURDvYvB6n+XQaOR/XBjWHbLaSYc57UX2PL395iEpc83?=
 =?us-ascii?Q?XNBfVNADTwLk8SZOFOo+7+YCfU68bY5hIW+eUjy9hzVOg1rwh5rfuuRODcOA?=
 =?us-ascii?Q?XagQglw/1HSnv5we4ARLg+Xod+KTGyUvHSak/O9x45+/WbZ0eKOX6umNtudE?=
 =?us-ascii?Q?WwEVES5EHy2eK1UbVJLJb75AFz0iZNGNkpiqiWhVdD1KF2OSfBT06UsXOGoz?=
 =?us-ascii?Q?reKRs51HxVewppLTp3oafR/8/CmKcVhKvom9H4/OCHBgmYdXFPbFsS7F+a4u?=
 =?us-ascii?Q?ijPytdbXA5TDv49D/eQFkWX3vYM3NAWykkTKHPyMytkOfLvZCAUKodZYKdko?=
 =?us-ascii?Q?v05IGkaeGqeuiC3N+ki3J0gaPPs+CK5rO+gjsMdkrorbv6wqxyIB6QTgKa3H?=
 =?us-ascii?Q?oJTQbtQ1anI3T0aMi6rxO3SAUcgheaFnNn4+vuCHtF0BsF5gAOV+DBPTx5sN?=
 =?us-ascii?Q?12SWxYco158JNK+RM6yP7k35dC7Tt1ra6ZApBv9oXZR2a/LAIvCdi1EeCIBC?=
 =?us-ascii?Q?/pKGJXy8QbSWpErg4B8zxCsGq5rt+PWs0H+jMJ6wwUOxlzg0Za1XmEfs0e+p?=
 =?us-ascii?Q?obm9+9yTouvDUzm0/xXtc1V2d4ZRwVjj7KZb8XEfoHI4SduvJbCUz313N3j4?=
 =?us-ascii?Q?/41Lw8PzVM6TUtj6SpMGUFUhIeuq+61RVWHvZ/7tSbjF+KDT0ddOeFWORIwo?=
 =?us-ascii?Q?mSAgsMzzmJqEDtqgs1JV7SEBpgm81KCdn+5AIrd2cVkVgM94pzgqOZT68P1Z?=
 =?us-ascii?Q?2tUBCfn9MAxn/P0bx4aRQexE2duuIlhdNNIYIYkg9hB4ZEzpNt+ByzDZm8+f?=
 =?us-ascii?Q?npq5dqgH6/0x3Wb0j0ys7lSneCaPyKKPPEokfMB/epSl8c0XbJYX4hHEum8O?=
 =?us-ascii?Q?qp9ZmrxMZA+26+vqGXCi4SNfQv+nER4faW8A9WL3SfXd3Q9e0gjEBfLHH33O?=
 =?us-ascii?Q?O0WKLBjwUQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: be8c145d-96c1-424f-863d-08df551e2404
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:45.3648
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oZN7/I7boCmGpcXzWd8tdB4BWchki5jx2X8+5reTUNL/0U3vzZEjomng2X8zx/bVOroQonCrP3U2/7PHnsxCnXdPbuzvTbNjHm2OGHQF7eE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2P189MB2605
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252281
Content-Type: text/plain; charset="utf-8"

ChangeLog: https://github.com/rpm-software-management/dnf5/releases/tag/5.4=
.9.0

Update translations from weblate
tests: Add localhost SAN to HTTPS test certificates
check-upgrade: Report packages that replace an installed package
Port dnf5daemon-server unit tests to behave integration suite
argument_parser: fix aliases of aliases
Bump libpkgmanifest dependency
dnf5daemon-server: Apply repo_ids option in rpm distro_sync
repo-gpgcheck.feature: test downloading and importing changed repo key
ci-dnf-stack: repo signing step: automatically answer yes to prompts
cmake: Don't hardcode /etc in bash completion fallback dir
repoquery --queryformat: interpret \t
dnf5daemon-server: Replace sleep-poll with condition variable
i18n: Mark all strings in "dnf clean" command
Move detect_arch to public libdnf5::rpm::detect_arch
MultiProgressBar: show/hide cursor only on operator<<
Fix build in Mageia 10
download: Add --together option to resolve packages in one goal
dnf5: Relicense cmdline_aliases.cpp to LGPL-2.1-or-later
dnfdaemon: authorize command-line package specifications
utils: add command-line package specification classifier
needs-restarting: Also create /run/reboot-required as needed
automatic: permit use of automatic.conf.d dropins
Add installonly-excludes.feature
installonlypkgs.feature: two installs and one automatic remove
limit_installonly_packages: don't automatically remove excluded packages
installonlypkgs.feature: protected packages work for installonly
Propagate rpm log messages not associated to callbacks when rpm ts fails

Drop 0001-Do-not-hardcode-etc-bash-completion-directory.patch
which is part of release now

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...rdcode-etc-bash-completion-directory.patch | 27 -------------------
 .../dnf/0002-cmake-set-CMP0190-to-OLD.patch   |  9 +++----
 ...0003-Do-not-hardcode-system_cachedir.patch |  7 ++---
 ...004-add-support-for-gcc-12-and-below.patch | 15 +++++------
 ...rm-arch-mapping-issues-for-qemuarmv5.patch | 19 +++++--------
 .../dnf/{dnf_5.4.8.0.bb =3D> dnf_5.4.9.0.bb}    | 16 +++++------
 6 files changed, 25 insertions(+), 68 deletions(-)
 delete mode 100644 meta/recipes-devtools/dnf/dnf/0001-Do-not-hardcode-etc-=
bash-completion-directory.patch
 rename meta/recipes-devtools/dnf/{dnf_5.4.8.0.bb =3D> dnf_5.4.9.0.bb} (92%=
)

diff --git a/meta/recipes-devtools/dnf/dnf/0001-Do-not-hardcode-etc-bash-co=
mpletion-directory.patch b/meta/recipes-devtools/dnf/dnf/0001-Do-not-hardco=
de-etc-bash-completion-directory.patch
deleted file mode 100644
index 9799b5121d8..00000000000
--- a/meta/recipes-devtools/dnf/dnf/0001-Do-not-hardcode-etc-bash-completio=
n-directory.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From d5083de53bb01834eaac134a62b836d5cc7843e9 Mon Sep 17 00:00:00 2001
-From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
-Date: Thu, 19 Nov 2026 13:07:24 +0000
-Subject: [PATCH] Do not hardcode /etc bash completion directory
-
-Same as dnf4's 0001-Do-not-hardcode-etc-and-systemd-unit-directories.patch=
,
-dropped in the dnf5 upgrade.
-
-Upstream-Status: Submitted [https://github.com/rpm-software-management/dnf=
5/issues/3067]
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- dnf5/CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/dnf5/CMakeLists.txt b/dnf5/CMakeLists.txt
-index 8fcf59cf..4b79938b 100644
---- a/dnf5/CMakeLists.txt
-+++ b/dnf5/CMakeLists.txt
-@@ -60,7 +60,7 @@ find_package(bash-completion)
- if(BASH_COMPLETION_FOUND)
-   message(STATUS "Using bash completion dir ${BASH_COMPLETION_COMPLETIONS=
DIR}")
- else()
--  set (BASH_COMPLETION_COMPLETIONSDIR "/etc/bash_completion.d")
-+  set (BASH_COMPLETION_COMPLETIONSDIR "${CMAKE_INSTALL_FULL_SYSCONFDIR}/b=
ash_completion.d")
-   message (STATUS "Using fallback bash completion dir ${BASH_COMPLETION_C=
OMPLETIONSDIR}")
- endif()
-=20
diff --git a/meta/recipes-devtools/dnf/dnf/0002-cmake-set-CMP0190-to-OLD.pa=
tch b/meta/recipes-devtools/dnf/dnf/0002-cmake-set-CMP0190-to-OLD.patch
index 1e8ccbf8894..f7469f4e86c 100644
--- a/meta/recipes-devtools/dnf/dnf/0002-cmake-set-CMP0190-to-OLD.patch
+++ b/meta/recipes-devtools/dnf/dnf/0002-cmake-set-CMP0190-to-OLD.patch
@@ -1,4 +1,4 @@
-From 86755bbc9a6596f58f0437823de0ef8a6209e4ab Mon Sep 17 00:00:00 2001
+From 909bab6de0ebab5466525e4987d8289de8364a3e Mon Sep 17 00:00:00 2001
 From: Adam Duskett <adam.duskett@amarulasolutions.com>
 Date: Thu, 15 Oct 2026 11:54:37 +0200
 Subject: [PATCH] cmake: set CMP0190 to OLD
@@ -23,7 +23,7 @@ Signed-off-by: Adam Duskett <adam.duskett@amarulasolution=
s.com>
  2 files changed, 2 insertions(+)
=20
 diff --git a/bindings/python3/CMakeLists.txt b/bindings/python3/CMakeLists=
.txt
-index cb93269..aa961d0 100644
+index cb932694..aa961d0f 100644
 --- a/bindings/python3/CMakeLists.txt
 +++ b/bindings/python3/CMakeLists.txt
 @@ -6,6 +6,7 @@ endif()
@@ -35,7 +35,7 @@ index cb93269..aa961d0 100644
  include_directories(${Python3_INCLUDE_DIRS})
 =20
 diff --git a/libdnf5-plugins/python_plugins_loader/CMakeLists.txt b/libdnf=
5-plugins/python_plugins_loader/CMakeLists.txt
-index 9ee2ffb..b8f908a 100644
+index 9ee2ffbd..b8f908a8 100644
 --- a/libdnf5-plugins/python_plugins_loader/CMakeLists.txt
 +++ b/libdnf5-plugins/python_plugins_loader/CMakeLists.txt
 @@ -6,6 +6,7 @@ if(NOT WITH_PYTHON_PLUGINS_LOADER)
@@ -46,6 +46,3 @@ index 9ee2ffb..b8f908a 100644
  find_package(Python3 REQUIRED COMPONENTS Interpreter Development)
  find_package(SWIG REQUIRED)
  include_directories(${Python3_INCLUDE_DIRS})
---=20
-2.56.0
-
diff --git a/meta/recipes-devtools/dnf/dnf/0003-Do-not-hardcode-system_cach=
edir.patch b/meta/recipes-devtools/dnf/dnf/0003-Do-not-hardcode-system_cach=
edir.patch
index 0055b2f72e0..cd2d4167eaf 100644
--- a/meta/recipes-devtools/dnf/dnf/0003-Do-not-hardcode-system_cachedir.pa=
tch
+++ b/meta/recipes-devtools/dnf/dnf/0003-Do-not-hardcode-system_cachedir.pa=
tch
@@ -1,4 +1,4 @@
-From 921f6357dcba131d11366ac11249e1a9b2649cd8 Mon Sep 17 00:00:00 2001
+From 8d0f96885f1cc4b6bf5e46ce322a0becadb14a96 Mon Sep 17 00:00:00 2001
 From: Adam Duskett <adam.duskett@amarulasolutions.com>
 Date: Thu, 15 Oct 2026 11:55:10 +0200
 Subject: [PATCH] Do not hardcode system_cachedir
@@ -19,7 +19,7 @@ Signed-off-by: Adam Duskett <adam.duskett@amarulasolution=
s.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
=20
 diff --git a/libdnf5/conf/config_main.cpp b/libdnf5/conf/config_main.cpp
-index 2d808ec..a169af4 100644
+index dfdf7f6a..1ff8b5c9 100644
 --- a/libdnf5/conf/config_main.cpp
 +++ b/libdnf5/conf/config_main.cpp
 @@ -244,7 +244,7 @@ class ConfigMain::Impl {
@@ -31,6 +31,3 @@ index 2d808ec..a169af4 100644
      OptionBool fastestmirror{false};
      OptionStringAppendList excludeenvs{std::vector<std::string>{}};
      OptionStringAppendList excludegroups{std::vector<std::string>{}};
---=20
-2.56.0
-
diff --git a/meta/recipes-devtools/dnf/dnf/0004-add-support-for-gcc-12-and-=
below.patch b/meta/recipes-devtools/dnf/dnf/0004-add-support-for-gcc-12-and=
-below.patch
index 1ef49e307a0..9c306c7c04b 100644
--- a/meta/recipes-devtools/dnf/dnf/0004-add-support-for-gcc-12-and-below.p=
atch
+++ b/meta/recipes-devtools/dnf/dnf/0004-add-support-for-gcc-12-and-below.p=
atch
@@ -1,4 +1,4 @@
-From 2305a8fcd6aec81676c684cb06b9d4a676af3bd3 Mon Sep 17 00:00:00 2001
+From 0e0a2dfdfacf78615ab5c0707295be61c5b22c3c Mon Sep 17 00:00:00 2001
 From: Adam Duskett <adam.duskett@amarulasolutions.com>
 Date: Thu, 15 Oct 2026 11:58:24 +0200
 Subject: [PATCH] add support for gcc 12 and below
@@ -26,7 +26,7 @@ Signed-off-by: Adam Duskett <adam.duskett@amarulasolution=
s.com>
  5 files changed, 31 insertions(+), 1 deletion(-)
=20
 diff --git a/libdnf5-cli/session.cpp b/libdnf5-cli/session.cpp
-index b2fa196..c5fc02f 100644
+index b2fa196c..c5fc02f7 100644
 --- a/libdnf5-cli/session.cpp
 +++ b/libdnf5-cli/session.cpp
 @@ -22,6 +22,7 @@
@@ -57,7 +57,7 @@ index b2fa196..c5fc02f 100644
                      throw libdnf5::cli::ArgumentParserError(
                          M_("Invalid date passed: \"{}\". Dates in \"YYYY-=
MM-DD\" format are expected"), value);
 diff --git a/libdnf5/CMakeLists.txt b/libdnf5/CMakeLists.txt
-index 359e39e..315a83b 100644
+index 359e39e5..315a83b2 100644
 --- a/libdnf5/CMakeLists.txt
 +++ b/libdnf5/CMakeLists.txt
 @@ -11,6 +11,9 @@ if (NOT WITH_MODULEMD)
@@ -84,7 +84,7 @@ index 359e39e..315a83b 100644
  target_link_libraries(libdnf5 PUBLIC stdc++)
 =20
 diff --git a/libdnf5/base/goal_elements.cpp b/libdnf5/base/goal_elements.c=
pp
-index e5d4a4b..757a6f2 100644
+index e5d4a4b2..757a6f2e 100644
 --- a/libdnf5/base/goal_elements.cpp
 +++ b/libdnf5/base/goal_elements.cpp
 @@ -17,7 +17,7 @@
@@ -97,7 +97,7 @@ index e5d4a4b..757a6f2 100644
 =20
  #include "libdnf5/common/exception.hpp"
 diff --git a/libdnf5/conf/config_main.cpp b/libdnf5/conf/config_main.cpp
-index a169af4..8f0c8fe 100644
+index 1ff8b5c9..90ae835f 100644
 --- a/libdnf5/conf/config_main.cpp
 +++ b/libdnf5/conf/config_main.cpp
 @@ -37,9 +37,17 @@
@@ -119,7 +119,7 @@ index a169af4..8f0c8fe 100644
 =20
  /// @brief Converts a friendly bandwidth option to bytes
 diff --git a/libdnf5/logger/memory_buffer_logger.cpp b/libdnf5/logger/memo=
ry_buffer_logger.cpp
-index 85bf707..89307e9 100644
+index 85bf707a..89307e99 100644
 --- a/libdnf5/logger/memory_buffer_logger.cpp
 +++ b/libdnf5/logger/memory_buffer_logger.cpp
 @@ -20,6 +20,7 @@
@@ -130,6 +130,3 @@ index 85bf707..89307e9 100644
 =20
  namespace libdnf5 {
 =20
---=20
-2.56.0
-
diff --git a/meta/recipes-devtools/dnf/dnf/0005-libdnf-fix-arm-arch-mapping=
-issues-for-qemuarmv5.patch b/meta/recipes-devtools/dnf/dnf/0005-libdnf-fix=
-arm-arch-mapping-issues-for-qemuarmv5.patch
index 4fed5ff2a12..b3919d2e8f8 100644
--- a/meta/recipes-devtools/dnf/dnf/0005-libdnf-fix-arm-arch-mapping-issues=
-for-qemuarmv5.patch
+++ b/meta/recipes-devtools/dnf/dnf/0005-libdnf-fix-arm-arch-mapping-issues=
-for-qemuarmv5.patch
@@ -1,4 +1,4 @@
-From 8580e30c9692548d7e3da88e03c08d985402fae2 Mon Sep 17 00:00:00 2001
+From ab7365e2903bebad4e7ae45a37a4f7bff7e23dde Mon Sep 17 00:00:00 2001
 From: Adam Duskett <adam.duskett@amarulasolutions.com>
 Date: Thu, 15 Oct 2026 11:58:49 +0200
 Subject: [PATCH] libdnf: fix arm arch mapping issues for qemuarmv5
@@ -12,18 +12,16 @@ it, we don't need it.
=20
 Upstream-Status: Inappropriate [oe-core specific]
 Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
-
-Rebased for 5.4.6.0
 Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>
 ---
- libdnf5/utils/system.cpp | 24 ------------------------
+ libdnf5/rpm/arch.cpp | 24 ------------------------
  1 file changed, 24 deletions(-)
=20
-diff --git a/libdnf5/utils/system.cpp b/libdnf5/utils/system.cpp
-index ecdc57e..35d8801 100644
---- a/libdnf5/utils/system.cpp
-+++ b/libdnf5/utils/system.cpp
-@@ -52,30 +52,6 @@ std::string detect_arch() {
+diff --git a/libdnf5/rpm/arch.cpp b/libdnf5/rpm/arch.cpp
+index fb7dc82f..7482b426 100644
+--- a/libdnf5/rpm/arch.cpp
++++ b/libdnf5/rpm/arch.cpp
+@@ -50,30 +50,6 @@ std::string detect_arch() {
          throw RuntimeError(M_("Failed to execute uname()"));
      }
 =20
@@ -54,6 +52,3 @@ index ecdc57e..35d8801 100644
      return un.machine;
  }
 =20
---=20
-2.56.0
-
diff --git a/meta/recipes-devtools/dnf/dnf_5.4.8.0.bb b/meta/recipes-devtoo=
ls/dnf/dnf_5.4.9.0.bb
similarity index 92%
rename from meta/recipes-devtools/dnf/dnf_5.4.8.0.bb
rename to meta/recipes-devtools/dnf/dnf_5.4.9.0.bb
index 9536552c3eb..38dac1a59f8 100644
--- a/meta/recipes-devtools/dnf/dnf_5.4.8.0.bb
+++ b/meta/recipes-devtools/dnf/dnf_5.4.9.0.bb
@@ -31,15 +31,13 @@ DEPENDS =3D "\
     util-linux \
 "
=20
-SRC_URI =3D "\
-    git://github.com/rpm-software-management/dnf5.git;protocol=3Dhttps;bra=
nch=3Dmain;tag=3D${PV} \
-    file://0002-cmake-set-CMP0190-to-OLD.patch \
-    file://0003-Do-not-hardcode-system_cachedir.patch \
-    file://0004-add-support-for-gcc-12-and-below.patch \
-    file://0005-libdnf-fix-arm-arch-mapping-issues-for-qemuarmv5.patch \
-    file://0001-Do-not-hardcode-etc-bash-completion-directory.patch \
-"
-SRCREV =3D "01329a46d840894d9fac207f06ed5bc37e752612"
+SRC_URI =3D "git://github.com/rpm-software-management/dnf5.git;protocol=3D=
https;branch=3Dmain;tag=3D${PV} \
+           file://0002-cmake-set-CMP0190-to-OLD.patch \
+           file://0003-Do-not-hardcode-system_cachedir.patch \
+           file://0004-add-support-for-gcc-12-and-below.patch \
+           file://0005-libdnf-fix-arm-arch-mapping-issues-for-qemuarmv5.pa=
tch \
+           "
+SRCREV =3D "d196cc836b83eb86b3b344f035df042a9d1100cd"
=20
 inherit bash-completion cmake gettext pkgconfig siteinfo systemd
 inherit_defer ${@bb.utils.contains('PACKAGECONFIG', 'python3', 'python3tar=
getconfig', '', d)}

Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.21])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33275.1796209424552935469
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 03:03:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=CjHkKlci;
 spf=pass (domain: est.tech, ip: 40.107.162.21, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f82IjkLb74Bbti/F2DJ7nC0wkfm5ZqTHdvogrs2zPvkoWyCUU36HAcGKYe+wyqKlXgmGXXud11Fx3LeMDp2ir/Fi1NZtWnY7NS9cPlqBHyDwc/Gp161VGdvnZJav4vmBymvWEG936yWsMKxUU7RIRmb/MAziW/kJMx5gBADN0vqkEV+CjZ8kR+97S/TTTszb+qmJQIWy2KRFyQGbwN+N3SjX5B2zk2z0KzgcwY7X03i4QtlkHP1bVV0P00sIBtP3jr31zbNRtJhodBYxt8zcPCT1ifXFmNWpjkCj63A6ljYMfzgAPMlQ+RAL8bT/pOlIEywqFnAUiA+Tr7o/Xq5f3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w0aSKsFjdu+xLw4opKoC2BaSl9ekLyFr7ch88P8Ex/4=;
 b=kEFDWRyKhmIif+T0vcZcga0LFR6OmG6VrQKHPVAEktceSAQL74xA7eV6S3gtaPc0Sl0x5T/rVZzAxL1DrnFSo7xhL75B/RsMh/+eod/w1xQuROhJznvr004q+A2VXBGxW9O1Sy8m/J7wTHJlRfJ1/+DsBFNCZ65AgMl3HNgxGRVaiuRxGHJJTzZ4CLGefNU8sS1+6uES8s/byynAZ61XSX6m/fziSpGMV8U3mkdmPSCZ+WWnm7GL0sbkkFyCuAak5BMTEEYfakFNYvHyhX8hvczLZ7h1xfWQEAV8rcbj+7cnNsgR87gK68R0fLi7EQ7S8E6cgnd5bS1OO7Q+h9qPvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w0aSKsFjdu+xLw4opKoC2BaSl9ekLyFr7ch88P8Ex/4=;
 b=CjHkKlciLQAHzQlx8MyxXF5eVEP9NfJcbKKoc06X+LZDvypJeKYRCM4EpGXzIRN7IeoUJIMhcnSPKa6ijDMVUoGlHQbusBaEUCsgFR1ojd/y6V625BvtMJ72yUH89S0d9/UIHGjmVcW7p/JJSZsoqkwLb6RCBCU6z/zyea8WuvwALPDyxedioztHdhVb1pkKZ/8RAvytMBigupXxMUi3DHEsT37Qm7CvhSTxfLl7z2bOjLHDeY0nmvajDPJmSK17AK7t8RwRZXxCxDs3Hayzv6ruKd7RNDMOq7dcd5uyRn0WTiHnJsuucXhukFreucaQYyzaBhHO8Uhb+CMG/GWp7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7PPF4745BC5FB.EURP189.PROD.OUTLOOK.COM (2603:10a6:20f:fff1::690) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 11:03:40 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:03:40 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/3] libpam: upgrade 1.7.3 -> 1.7.4
Date: Wed,  2 Dec 2026 12:03:35 +0100
Message-ID: <20261202110337.65021-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0207.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a5::14) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7PPF4745BC5FB:EE_
X-MS-Office365-Filtering-Correlation-Id: 37a09b78-0387-4a88-2bcf-08df5063eb7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|11063799006|56012099006|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|261021123027099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 79KD0vS8Hbe667NTFVSTaXmcI+9kZokMsLZsHArcsZ3Y99wmFsbZPQo/u5ObD3AfjaPIcOk+JDacBb9bXW41gKpO60oHTsr53QZ5spYFvseju3fbgiFGaOdEr+zfEEhP+aNYFevr6vRm2ze6TJNPjKFVxUUXHKYggLuSaD4f6rxOpd8LOLx6oD6R4NxcZCDrfaWn/kcgxCGLPLrPpPUS6n41IByEm92UQhe0Mhcq9xHHxkqobg1qURY+e1EgEkB2DY6rMc78a0lzMJrSW3oXnqkUvjjVBX9ryZx2oWNZQ0Hui0e/uxnT4zDtqNRbHlB02mfa1VNYTuGp4V/theffPNCvTMolCTCxK7a7AUpaL0zEUP9BcLPomnLZMSbV3oEMyHAe4+yQXjINRxNFanXvzFzjlY9Wbk5NEUQ+8yW9lxiPLpDT1WR9kHolQI7UNw3Ci910XeqoZBk8h7g8kXZIWt1e/yt9eqQLof8Smq0hswWR2Qc3epKJtksplV06q/va8EvHA9x7uuDEUXcHOliCagTh4QJ5L0QplcyLFDPzwVSunDtGFgHhM1q0TQgiCOlX+zWEFchGbNieeHCXjgECeJHxi3qafr1z5psDbpRAwbjXytH/t9W4aDclKbvSXj3M9Hy/AxqUqGjMm77MTI9eNsoaVNnGpZM1RvF3x5XnahY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(11063799006)(56012099006)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(261021123027099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eSXviViLonx+AdXbss0DecTat32FVHLq6PSdozqy6zpJCrau4o29WdcM1YdQ?=
 =?us-ascii?Q?ZGzChRrsfEfCsw59CGeYdIrWJGqxzXBFGCHgIYt6pdqxRbvDeIui8r8fiGLZ?=
 =?us-ascii?Q?XlTaGct0mZFXpX6bHx/oDwvlhJestJSpdrk6bofCf7/DPfpP3bK6N1wFmval?=
 =?us-ascii?Q?yDlLzLbsUjFSTGxjokjfFXIFV9Hkz+qc1bV0YROup1loOWMWswT55H/ewUVB?=
 =?us-ascii?Q?iUQwVLSLb7+YpG9dQdzOWzlBfW0W7Jyj9h728F4NY6b/a9NAobiDCLzBLlLV?=
 =?us-ascii?Q?7nLacuJ00Oa8qzX/FlAtzxVYdjjCWLCYfkOnAsSuScX5A7/KL5/V6qPhTk/E?=
 =?us-ascii?Q?qy124yIeoEsQthHIOrfQuyBUwqbuYrz15OLaV8BskQWvcIGZ8BTew8MlXxUY?=
 =?us-ascii?Q?d7yK2zW5V0sXQGO1FySy9L4zZu9OkMykT8uZ2i1lXJagmq4Htrgw9y+DobTr?=
 =?us-ascii?Q?dFjkSmxkFRGvBIESRUDdytC3hP3D2AH2r3OyegIRtOnM2cJEuAwAJUBoFmub?=
 =?us-ascii?Q?dAnQCNRTfctZCUQ2RhqOLSwEEAA5nk1szKo6wIrVBMqGEyGN1rTFEBbzdmyC?=
 =?us-ascii?Q?CVTHr+25Ryzo8Sp4HBkrMdHoSLnO6o/tzluqv8ibm+j8iUSmYcKNkorgtD0w?=
 =?us-ascii?Q?zESmxlCRi0dwOc30fTo9AU8GKpN0tRB9IRp9UwiO6xt1U0PJqyOmW1b0Lou7?=
 =?us-ascii?Q?4YfwdT3s5aDyKodLiNSvPtnLZyVDRbSjwTQAolpuZKVUNFTidTA54iy9kSXD?=
 =?us-ascii?Q?cAKXzZoQoswBWTVPPPJinG8P1YDMao2QPk1ntaCL7321A7QWCnC3fVZ2d9B6?=
 =?us-ascii?Q?oRF3TEM22kuVI4ITE5tD5XEZcoDhWNvDIr5Yd8Jad0EKsj6VohJil0QCBfW7?=
 =?us-ascii?Q?kRumb/K6AvfmgL5TdqgIdDOWhRvCeQI3t0LooOo1uYMyVqPmSAoGWcoBlisI?=
 =?us-ascii?Q?d0qBCrb/VL+bkyA95qgIhOMdZnY9/VX41GiHSw+m7eyXybJzDiDytmfTRdba?=
 =?us-ascii?Q?3O3Gtm6Ie0v09cg695yDdpsVcMT/UoQ3Ry042uQmn1ecAOO8gb5ta/R0joQG?=
 =?us-ascii?Q?eliMtd2bk1GbUAFhaQb9iZYSV/901T44oHMUr9FbatUSwaL0EGfv0azSgOeM?=
 =?us-ascii?Q?62ijXYdG7O3yFp75v9NmsbbSLkwTbIGL1PSsl1JpIt7Lv4JH5PQWo6BRIyq6?=
 =?us-ascii?Q?AfzjNaMPlDkDaUj33hpYAfa74PNbiMW6OhrhkJf0qGYQxjrH27R24LGiD+t5?=
 =?us-ascii?Q?FliUTF4OQTde4BUjqHV+9Rr7xySsBqVYqfaC8b7BmUJlVZvqDRb7jcqjqRwD?=
 =?us-ascii?Q?h4+zurrBM/5XNcmHUEUsQBGxbYOsqvg/w6VnQxlxaqVWRdXlYG7V13xArPVs?=
 =?us-ascii?Q?FnqJOqAaQoqC3tgduraOx77p2p2a9byb0egrF8m2PCtCdI73ZAX4cQtBXUS2?=
 =?us-ascii?Q?MaMjV3oE42hmrKPXiav6tEt/pzzKQ67xHicTR4ol9UQ9CLn9DU1PD4QbmjhV?=
 =?us-ascii?Q?7hNoWrP0S7iv3ksXKISCGHD7mBOc55EK1UVgs5LNz0oO/z2dKqZ2aK7ppLGk?=
 =?us-ascii?Q?6d1cQhpc4FUA1lgMZ9Oe0DtJZH09fvRdCPJoJT9U0VaB60bkuEk8zT5z0tvT?=
 =?us-ascii?Q?yue9UEOM0TLzT3V7rv5mbFdGKRZmMQX8ZQDP+Y6zb9moIadCvtlUtfMadjoT?=
 =?us-ascii?Q?sDxbJvUbhYNTGNd92VxWNNRJ2GywcuWhsZ9sYOinivoNbw1YrARrxjTvZmdP?=
 =?us-ascii?Q?yncVhkJXTiiPLoc1zrmOF+kpqPo13KY=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 37a09b78-0387-4a88-2bcf-08df5063eb7f
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:03:39.5306
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jq1QwLCw8W7jBh344rNvL7v93BN9hwq+1+HyMQTLaQu2rz9nNvWJTABvP+DU22whTcVTFgqlwW/xv9ibPb+OM6MQ09TqE7xGU0P4cTm9gV0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PPF4745BC5FB
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:03:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251812
Content-Type: text/plain; charset="utf-8"

ReleaseNotes: https://github.com/linux-pam/linux-pam/releases/tag/v1.7.4

Release 1.7.4
* build: default the runtime state directory to /run instead of /var/run
  for pam_faillock, pam_nologin, pam_sepermit, and pam_timestamp. Use
  -Drunstatedir=3D/var/run to retain the old paths. The default PAM debug
  log is now /run/pam-debug.log.
* build: derive the version from Git tags and preserve it in distribution
  tarballs. Generated man pages now include the version and release date.
* libpam: when using libeconf with no vendor directory configured, do not
  search for configuration files relative to the current working directory
  (CVE-2026-137898).
* libpam: detect at build time whether getlogin() can be trusted and disabl=
e
  it when the check cannot run. Override with -Dgetlogin=3Denabled or
  -Dgetlogin=3Ddisabled.
* libpam: added pam_modutil_user_in_group_nam_pat() for matching group
  membership against a shell-style pattern.
* libpam_misc: fixed binary response cleanup in misc_conv() and return
  PAM_CONV_ERR for NULL message or response pointers.
* libpamc: tightened agent ID and reply size validation and fixed
  PAM_BP_FILL when the caller's variable is named prompt.
* libpamc: fixed an out-of-bounds write when listing multiple agents.
* pam_access: match IPv4-mapped IPv6 addresses against corresponding IPv4
  rules and process the last configuration line even without a newline.
* pam_env: do not abort the session on an otherwise ignorable error on the
  last configuration line.
* pam_faillock: documented that the tally directory must not be writable
  by non-root users.
* pam_listfile: added item=3Dhome, comma-separated inline lists with list=
=3D,
  and shorthand arguments such as allow and user=3D.
* pam_listfile: ignore surrounding whitespace and comment lines in list
  files. File and inline entries now support shell-style glob patterns
  and ! negation. Exact matches take precedence over patterns; among
  matches of equal priority, the first entry wins.
* pam_listfile: handle list file read errors according to onerr=3D when no
  match has been determined, and treat an empty login shell as /bin/sh.
* pam_setquota: prefer an exact mount point match over a filesystem name
  match when resolving fs=3D.
* pam_timestamp: prevent malformed account names from directing timestamp
  operations outside the timestamp cache directory; pam_timestamp_check
  now accepts usernames with embedded dots, as the module does.
* pam_timestamp: fixed overflow when checking future timestamps with large
  timeouts, corrected timestamp age logging, and fixed a file descriptor
  leak on an error path when using logind.
* pam_umask: log and ignore invalid masks.
* pam_unix: accept bcrypt as an alias for blowfish, including in login.defs=
.
* pam_userdb: added key_only=3D<sep> to prevent ambiguous database keys by
  rejecting usernames containing the chosen separator. Bare key_only
  retains its legacy behavior. Changing the separator requires rebuilding
  the keys.
* Multiple minor bug fixes, build fixes, portability fixes,
  documentation improvements, and translation updates.

ptest results with DISTRO_FEATURE pam enabled:
PASS: tst-dlopen
PASS: tst-pam_acct_mgmt
PASS: tst-pam_authenticate
PASS: tst-pam_chauthtok
PASS: tst-pam_close_session
PASS: tst-pam_end
PASS: tst-pam_fail_delay
PASS: tst-pam_get_authtok
PASS: tst-pam_get_data
PASS: tst-pam_get_item
PASS: tst-pam_get_user
PASS: tst-pam_getenvlist
PASS: tst-pam_mkargv
PASS: tst-pam_modutil_ingroup
PASS: tst-pam_open_session
PASS: tst-pam_set_data
PASS: tst-pam_set_item
PASS: tst-pam_setcred
PASS: tst-pam_start
PASS: tst-pam_start_confdir
All 20 tests passed

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-extended/pam/{libpam_1.7.3.bb =3D> libpam_1.7.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/pam/{libpam_1.7.3.bb =3D> libpam_1.7.4.bb} (9=
8%)

diff --git a/meta/recipes-extended/pam/libpam_1.7.3.bb b/meta/recipes-exten=
ded/pam/libpam_1.7.4.bb
similarity index 98%
rename from meta/recipes-extended/pam/libpam_1.7.3.bb
rename to meta/recipes-extended/pam/libpam_1.7.4.bb
index 31e14a724a..e9d66edb4d 100644
--- a/meta/recipes-extended/pam/libpam_1.7.3.bb
+++ b/meta/recipes-extended/pam/libpam_1.7.4.bb
@@ -24,7 +24,7 @@ SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/Linux-PAM=
-${PV}.tar.xz \
            file://pam-volatiles.conf \
            "
=20
-SRC_URI[sha256sum] =3D "2ce4765fd49df6693771ef2941f81e33d8ee14b94a81a5c7b3=
69aa3b137b85a5"
+SRC_URI[sha256sum] =3D "c343f85891c6fbdd039599612a63144a4c6ebc1b74cad7cfd1=
e49315d67c0ab2"
=20
 DEPENDS =3D "bison-native flex-native libxml2-native virtual/crypt"
=20

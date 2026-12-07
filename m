Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.58])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13294.1796638866528957905
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 02:21:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=WuPN8VWs;
 spf=pass (domain: est.tech, ip: 52.101.69.58, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=phPv+BLdOgs8yuO2ZHoCwP1zpS2wc9Uuq03JlW+PC0tv2zAFM5v2zfXxm3NWz7MeLpnhJAFx9cyCe9KnMLf6IqBXmKzWFBbKtEyJ2EJ6eSEHlISlgEr2DeVdX1XPsU+3l85eoz4JDjsRWgXF+5Uf4ICuekEvyhp12+uOD4Iy1SJMGHB7AnGF3mCyFzYK9G0O6SIySMRQ4Hhp9qaEj6VK1tuZGYxNCNbggj8F3HUBiopxQgWweECDxfF/V5uAeI/4kwr+pXisg8pWwic/Du/ESqxjVPqV22C7+hAUXBpok1qYz1WO9gQQXE22+divssfoL13UPuuMT9HxT9AuCxjTAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hd8beU2JNlomyVTlzQzqXQhsK53CHs+k90dV8ESgv6k=;
 b=jG79AEbUW4mELfcKRr4xG3UgQOUG1x2HwCzxwrSr+7UDeSeNOiGtIur76cljrzwK1vOGV7tCzdMgEkn9kNW9H0P0gQRT6aUlUT6WvXQAW9Dxu4ImeUuU9mQqhHE/hBXRKk4PCiwogxSutjdUtAFC/8s2Mg8vKOYn9737DeJrv6IyAZL11OyTxyRipQmy6gsJF8vJ+/1+fuYYvk43wrgqZp94pxndRYNrhjFhOpgHEoN2jok+G7lhZ0L7y7h2xdvN1oeYcKcKrHx90Z2hUQaB1NFub77NwVfLnh0dwMM/t3fJ2LyWYmzW7knvtUjugURHAmh8/SriYyQXTp2MPTeUEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hd8beU2JNlomyVTlzQzqXQhsK53CHs+k90dV8ESgv6k=;
 b=WuPN8VWskir0xZmsHVrxD7y6pXHOBoeTFFRuzdt0c3Cv/NvfPULaSKz6K7F4XoUvbQQe3PPLSkqhWYkFm6+YDI28dUzD5Mw1GXTNxmY1dCV4DqVb3gzekmqgy56FvcNpPx8MZzFc7ChFdey1Z2gAaxdnEWQRIqoCgd6+N2cYcicBR5Zj19vBUmAKMUuqx5dJ0MSRu/wYz7/USh/5HQaGGvLPMkebh9MvmNQ4EP54Wbys7vBsgfghV8At2SCCF3td4DQ7BhTnDGnayb6DV4rzlNYavkU27ge4utZ9AzzaIyLnsQDTnfrC7IF4d6PwOEQ8q/UVtYepe+MuNpymWjEyYA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI0P189MB3192.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 10:21:01 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:21:01 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2] libpam: upgrade 1.7.3 -> 1.7.4
Date: Mon,  7 Dec 2026 11:20:59 +0100
Message-ID: <20261207102059.9130-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261202110337.65021-1-jaipaul.cheernam@est.tech>
References: <20261202110337.65021-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0121.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c6::9) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI0P189MB3192:EE_
X-MS-PublicTrafficType: Email
client-request-id: f49c3df4-a8ca-49ea-a802-46e7afa4f296
request-id: 30ddd349-b76e-4fa6-5a2c-08df544bcad4
X-MS-Office365-Filtering-Correlation-Id: 30ddd349-b76e-4fa6-5a2c-08df544bcad4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: k9viPavjLBsmXYx9jQdex7o1WPG6wa5zO43SoB8CuQkeerLESn0t+Z1dxuQBIyx3xc5n7Ssd8bGe9vG/wOSaOnfIe3z+EkpKrIsk2yoX9v/uWC2wrgpuDSRngKfQGizcjtB5ebG3o9PQCM40jZDJXm1Hnp2wU9L7fDknvJ/Fa+ysuZjCqTF76uvciSNh8QD4yrWqDgBHtonpJQ2BRtw5GI08IEM5q4WSyMV1zwKG5Ux+ys0Qlfw23pq2VWMoyFV5pKss5nZPHyZ2mwyRqGNqMQUsc95uJNYStGdFr34R/by/KRA0MFVX/NGIy2l5Y4VG+EjkUE+EmaJiynTuCUC/PzRr+yLCTBoEj/zMOfejkaIScOKZ/ysyWrIlaDHzNx1LvkY9I9uuV0tkWuZEbPT6DYlSq9WlThvllOES3/gqoeR/k3NgCtiRSoZCn8WC2xUdMAnnMbPLzkKO9eoNAVhUVtnQtF/UGOOQG4emPjlSkEVqYHx+y+vn1xzfRsHWzLuVN0M7ihmdzvRVBqhcUJSG1AtfaUKJXbqFq3VYhFrbcXJm1B6qnCGK742Uc8RVw8/KA32adxSOz8+jSHKKlgUrDGVFvw3vLuMbkj75W+c7pL0oVfoZsUMosfzXoQYQKwW87lBW895cgJsvU325F/ivsnDWwfk3dm1mt9q4349hhso=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ICXRwkey52yCL4KPz8h6OM5846ZKd16v5CbVrl1Xilt8s7NlzRJLsP1yqS2u?=
 =?us-ascii?Q?lfj3D0Rz9JUI2Of1sN/uJF3lEQoWnN6KTs73jjw4ndVYbcc46ZtYu4KwDtij?=
 =?us-ascii?Q?e84dyCsvqONREilMy2QTaRB/5rLEI3DCA7THDxQ92Aj2LiLFq4RNzqoaMbHe?=
 =?us-ascii?Q?pjWijSZU+1yGdfvRKnnKd/s6vudsr7YRwUyBQr1YZma5pVulpo/ffCWoZXvn?=
 =?us-ascii?Q?fOrklaiaW/iMjxyetCmRli2JRavkfYFcvDPlxc6npO1PeaExVmydkuLBNAR1?=
 =?us-ascii?Q?wDeABOxonsIfPgoNLV+vjcXyjuet9PEo62wAl/S2S83eqbMgP38oj6D0PA2l?=
 =?us-ascii?Q?cRo1KykHSuK5S1toYL5Hs5QBo4Vh4NgHmAYpn0Q70rYhXFXB1TdsUx6lhxd2?=
 =?us-ascii?Q?mVijlj15otxjTLdZWf8aE0gcWTlyGt5cI96R27jhwI7zaM7OjQsGS7J19BPK?=
 =?us-ascii?Q?zV7QWk3F1l59OzKr7QDxP8CipIUrUDqtzTvZJqXSbFSq73TUQbvClzN8kq42?=
 =?us-ascii?Q?tPsqbowC6hNlJo4JoWVc5HRq6u6gBt1B92YLlS7SLLABNYcD88k3u0ivKzmE?=
 =?us-ascii?Q?dSOnSFGKzWUiupPcNBEMZPT0iG1/ZVVVwZ+EmCrhmJL1Lisl7yFnwQkplWZb?=
 =?us-ascii?Q?soErAMxeiP1hWKmdgxHAu8SBh1LNqhvKW3wsHdma3VEd5nl8ClQKgTpqO4kK?=
 =?us-ascii?Q?KubQZqWhdK7uaguMXuVd/VU1944SANnVdm/riMvvyw3PytJIphPO94oQxcD9?=
 =?us-ascii?Q?LX9jwXYgRsL2xBgWFoxl7nSEbWss35aG00G5IsAeaM2ZpYu4rr/W51WD3uUp?=
 =?us-ascii?Q?mvuAqa8PLWaUjxeW9a1hrsZDES/nndlIaNY5v2e03O7VkA1uSOnMk5dvh+1m?=
 =?us-ascii?Q?iqQBQnjBh00VfxZ+lE3c0hsfPqvCGNLlh7887M+r6v4nqrb+t2iO2l2hFdu8?=
 =?us-ascii?Q?5XnfKjlRF6AVv45O7BryuHCFQd4PQUe8JFiA7kCn79azI4mJkXB1p/AK5j/C?=
 =?us-ascii?Q?t423jdt2HVCmV0kQaa5p6BgcONf4pSGZbnR8Zl+dCZHp5SexLHbplm/DqntA?=
 =?us-ascii?Q?/I1DQd4950TbQpNvoKrY+o5xZ2jtvzb69RfCNVoRz1I9On72pQZ06k+QM5fH?=
 =?us-ascii?Q?W/NNwzw9uaKPvs7/D3kspOAkZxiftViBKu9SqK91jLZNKKxYfAKuGWHZl0Hm?=
 =?us-ascii?Q?UWCRJU/6BElNvyTN1n+DrM+iNonUIAtL5fxtcfAPFO+3qjOuXP8gmpvXqZRk?=
 =?us-ascii?Q?cupu9OpBkpN1dqaMK0xNGvsXmN7UPddCTCFjDPxZdH8lS/gPMhYueKnAFHrZ?=
 =?us-ascii?Q?al/FkiOMmSD7v/6RgI91TJGqvajHFo03LkiI20tn8BWFLSLjbyVZEznASgEU?=
 =?us-ascii?Q?zmAKQdHRcNCqagQ4DWG/ifPEDbCj/8+Vy8aAqdisWDFozv+ZP8NYmAHhZqp9?=
 =?us-ascii?Q?e8s/8hmhottWIvyI2E6B8gDLMkxijK6G6t8IhbhhbcYL/GrPGApdWMJLikFE?=
 =?us-ascii?Q?/RqrsaO1v7MHQnX8NXHB0iembuS0sSvKv/zLLxqmy2vGZLiHUNkr4rMQqfU+?=
 =?us-ascii?Q?go4w71jCwiUgY5C7VEUdfXXzSkSnXl4U5gt/Kg676D0hsQb4VGBqnxbK8sDN?=
 =?us-ascii?Q?u59vrKfAEpeCOuBs5Ch7cUN8t11vHJSkqaEJCVUZBG4ujedj+z0W2RzcN/KH?=
 =?us-ascii?Q?vYDw+niLicwKRHPhKmC/rdOKYHlwug8CTsN3/zKc2hfCJW5anl6/13urxlex?=
 =?us-ascii?Q?/fyYe8Hk3GPd0PGA+paSG+Wy7Dr4az4=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 30ddd349-b76e-4fa6-5a2c-08df544bcad4
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:21:01.3910
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4f0mlY/rNoh0Einmengr7G0qdG/sbWKqkeeYAGaOU7s7+vPBVQ5c1gcg1920w6O2tIlU1eFG/Owb71GYASQwEBcobujQNG55rsN51xPP1DQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:21:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252184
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

- Add default runtime  state directory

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
Changes in v2:
- Add default runtime  state directory

 .../recipes-extended/pam/{libpam_1.7.3.bb =3D> libpam_1.7.4.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-extended/pam/{libpam_1.7.3.bb =3D> libpam_1.7.4.bb} (9=
7%)

diff --git a/meta/recipes-extended/pam/libpam_1.7.3.bb b/meta/recipes-exten=
ded/pam/libpam_1.7.4.bb
similarity index 97%
rename from meta/recipes-extended/pam/libpam_1.7.3.bb
rename to meta/recipes-extended/pam/libpam_1.7.4.bb
index 31e14a724ac..0826ff5acf3 100644
--- a/meta/recipes-extended/pam/libpam_1.7.3.bb
+++ b/meta/recipes-extended/pam/libpam_1.7.4.bb
@@ -24,11 +24,11 @@ SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/Linux-P=
AM-${PV}.tar.xz \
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
-EXTRA_OEMESON =3D "-Ddocs=3Ddisabled -Dsecuredir=3D${base_libdir}/security=
 -Dvendordir=3D${sysconfdir}"
+EXTRA_OEMESON =3D "-Ddocs=3Ddisabled -Dsecuredir=3D${base_libdir}/security=
 -Dvendordir=3D${sysconfdir} -Drunstatedir=3D${runtimedir}"
=20
 LDFLAGS +=3D "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-lld', ' -Wl,-=
-undefined-version', '', d)}"
=20

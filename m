Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7846.1797417407046240915
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 02:36:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=cxdwUA2v;
 spf=pass (domain: est.tech, ip: 52.101.66.48, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kj72a7tc/h59hse/U3oYEIVtv7VyR0TahhqIIBoZR9ucYSEZgG+nE70EV2dYb/+4m9g/bAqQ3EhNFZtoxwF3sYZTLvsZX8ElSyLSmePz4iUDnYnqwGpQZ/P+DaT0moQow4XIynH/rfdLPdJDbj4FyPPlEe5ZaR20wB2HpGXXnDnmyMtWiM/ztewsGmybJ6NNxbZgT7ts4x1miF7QAshz0SvC1He1WkigO3drjNnrySfC7rxn++8d13t6fxij5kXCeapOU1iH3AK8kr5+4lZ2KrUnciow3cAjZ9xbHwaTEFOBZ0SpOvopuWGD9AK++PIFNdyLQlL74U4FXAORe8ZnIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=68wgRmIqLXhxnlVv7YE8BJ9mangKeRDAM0MMB9HEKbc=;
 b=wacei6CrlYVJQ4ULlgMGvVi1B3cnQotxVHNOmEj4QrOrircb+aB/Fm3GEjtIEjFb9k1YxzDC28JSIgf0gH3vqGAv4hXh/fIP2707gufcnC38y6KqEa05+15KP4CD0pfKu9iRokqfXjGtt0T38rYm56HfDh2T06mlTs9jUW1tre5LKBm0TDmRbkR0OhGqzamOOIpwjRaJpGGqmHhJTo+WQMlPL1i1M09+CRDrFg1+GIJvhTG5hRgRH7dNGiAwB1GG1yF8Uk+Oe1gaylaSMleIHmzJ1Ol+OUcJd79hdM/NgyW/geGK3UatYPa30YfixCitJTG66JXVqshqpSkNPMmX+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=68wgRmIqLXhxnlVv7YE8BJ9mangKeRDAM0MMB9HEKbc=;
 b=cxdwUA2v8C29JAHp1DbDgycV149WyTyQbW2WqNTd3mNcX4F8/ebAFiBR4iy5fZ5IRm4nc85RCP5DjARPPrr0yNeC3Zs1aPA7nbXHEOAzjxwXOLKE2eVW8baFvGIeVhsQ0w817k5S4+XB+WkExD2A3tyKBhN5FkXDQ1UX8IEn+I9vZGKoeeRlGGcdKpWfP5KnxmrkAC3LZ+mvpOgTOwVZ2hoMnBfuWlCv7EuF2QYpyxyTfoi83H0bVcld50sw93bs2yip7mJNcxNkmYZ98YF7rqCdoxJI55BPplXQdiwtEkkY53sT2ad20xt5OAgBwww8h+ZZ3k8LmdAYAl278MT/0w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P18901MB0622.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec
 2026 10:36:41 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 10:36:41 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [wrynose][PATCH v4 3/3] systemd: Upgrade 259.5 -> 259.10
Date: Wed, 16 Dec 2026 11:36:33 +0100
Message-ID: <20261216103633.20201-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261216103633.20201-1-jaipaul.cheernam@est.tech>
References: <20261117115126.14374-1-jaipaul.cheernam@est.tech>
 <20261216103633.20201-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0338.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4::8) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P18901MB0622:EE_
X-MS-PublicTrafficType: Email
client-request-id: 79531bf6-94f1-414d-b946-84e6d8b0e752
request-id: f28dea0e-6631-486a-3e33-08df5b6078bf
X-MS-Office365-Filtering-Correlation-Id: f28dea0e-6631-486a-3e33-08df5b6078bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|5023799004|56012099006|4143699003|261009223027099003|261009221227099003|261009221727099003|261009223327099003|6133799003|3023799007|261009220027099003|18002099003|22082099003|260925021911599003|260925021311599003|261028144727099003|261022075727099003|261021121427099003|260925022911599003|261102123227099003|261026121527099003|261022105027099003|261021135927099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: g58p9EQjaeQ8eMudeHFA1Q5QyI6lTyUKfum6iAID/deRoi4pOm+VjngyjflcPy4MZJbIdwp1hHresgyVEM9VFcHtDA4TsRc58RyIkhpWqkf7SSHs8srgQFvnuJI0YgN4D1NNwChY/eMlmX9t6+8ciDps/QQVbAjh6TZaFJbJ8E1bFwDgkIJXvivY9dgD7Va11pbPeC+psEth6R8zVuEGzRFmc6Y5ypvyK6uzBAO/KRptFUJ+Rr1ME3RjyxummVC1qaheEpMFK70qzcWeuhkEkO3iWBFYz97t5Uxah/XMw518glCdP0+FpP2Zv0PxPtAlUwcWUYkKQsDqKZTPwH2wPFMGrNw6V4OKwyCmIqqJ0MfZU8zS/ORkL3hQo5PhIfgfmQg8Q8VWG2lh6ck/w6e1bJdSLhE5te1FkGiKn6vRNhnqJK6uRb2itESVY6E4SjDpxBGZtJj9kQA3c+Tn0OIcv5M+SFBT9c8MIhkhtia650rou7pc90jdrKvj1uPw7Oi5563I/Pnxvrb7OwkV358V8plf9fMCXtFyWbXkwiM0VN7qQuMVrlLhbR5og7AWJKolX0Zmq5qz/8T9IFiNAJNIP8812/9zcuUXYh4RJSPTZPoyAaX2bYrnIrZt4TzPmQ8tAGVNk4+jsS4pEOTRVoo27zNhet1UIy6VXMk14EotDPk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(5023799004)(56012099006)(4143699003)(261009223027099003)(261009221227099003)(261009221727099003)(261009223327099003)(6133799003)(3023799007)(261009220027099003)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(261028144727099003)(261022075727099003)(261021121427099003)(260925022911599003)(261102123227099003)(261026121527099003)(261022105027099003)(261021135927099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?J89dnmxoumubc+WDHbnKQKrS0cgy+HbwnwHjBNGrqg5TVi73I7Cj3ziisWuj?=
 =?us-ascii?Q?jYc1RPQwECzsqsBJ14YlEiiBumYk9TJc1zJEvkuYsKLeHOAN00iUE+INHMu6?=
 =?us-ascii?Q?ebcZUVMDlvlKhBOqPTEJMcpWpOJ1pgWn+w9uh00gzCHzg5EIUELAabcySBXl?=
 =?us-ascii?Q?cEncsW2wRaGNvszHRNABFAF2F2OlSD/2Aygcvodi1KGdBv1EdsleHYfhxUKB?=
 =?us-ascii?Q?OSm+fyegtppVDpDY2JnznpTfEi/LMW5nfqJGKJFZBypobwO11zcAYT9IJzJE?=
 =?us-ascii?Q?NbcnBEUMx8ZbCrdr4yefb14BfLcE/+BWvLWHLjHyQo75XsDoC4Yx1rlAY8Mw?=
 =?us-ascii?Q?nU9RvhRqm5Jja8nUxhCxabCIS1TYK6iahkj6zR2b/7zB7QC5OzqF99H+wuKD?=
 =?us-ascii?Q?SsLASKxPU1Ee2twcYxugNqVYK61oHhUcg8Gh5fpsqApiZ7A4UX8xroe4+SXf?=
 =?us-ascii?Q?yoRm3vi5khOEQl2g7/J/hAXiqb9TZtJjSXhtIBjpqVYqoyoApJtBVcBBHPPy?=
 =?us-ascii?Q?I+QTeKHvZVtCUQS8NR0i0rPtIyKQokxH1XMESEU2PGCvUY4h50s4VywHp85i?=
 =?us-ascii?Q?gZ9468Ar+/XQqwvEfZaPVmStE7y1XvCbVcomJavXCM5osIRwCt+lyoXzpEAs?=
 =?us-ascii?Q?YQPXEyDRV24InPOrMPmUm+Pf97Fi7tL1EG63W3TeLKBfGaO3dG+D8RVo8em8?=
 =?us-ascii?Q?ToyYFHQQJrP/XDONiwf7XAPZyDOoBWaziZUwRTp9SxHiUZW2lNMP5Cqyt4A2?=
 =?us-ascii?Q?BC4D9u9ioOrG0Th1sC0tcQ0axuZYw8a62ZeG3t3dQmt3iuYuu7gJ813w3Xrv?=
 =?us-ascii?Q?cGSajHsLH83sOQ//95eC5zlZc7uag7DWxdEZGJFxxMSXiUwaeU5lUgaxq1xV?=
 =?us-ascii?Q?6prIliU/IQioWHhVeWQy+Iv9/5GA+jxSSwUkwUNyL2LaTbcATIGd5tjMfZWP?=
 =?us-ascii?Q?Ep7dsiZqzNPgsfa7h/epoMDvSZJ/dBoCtemymbr8gfLYxpdRHMo+cgww0eSk?=
 =?us-ascii?Q?AEI5FS5XGz3TW+19iVTZAiis5tmA5JADPt1BtmBgVENtP9wqeUTd0AfG5Bzf?=
 =?us-ascii?Q?gOGQdSSVaf02p65GpFAz1ai3KF+ammq2aaHcwi+IUzJV98QOV7ffdIginWDf?=
 =?us-ascii?Q?Zj83iGVEXFAsu/3Njnh8OQV7KNDSsSxFadMlEINhMg95W3zIy60rWdQwyP8f?=
 =?us-ascii?Q?u0lhs/AYjDMVhPQBcoilaKJ8iyfrDxgpzT3NkfLad/OUGDhLoflriz91LyIm?=
 =?us-ascii?Q?UdR015eJiZvTKIE0s5ugbgIpJMfQ0zmE1s8QqaohT9Bpg2ZS52MKbzlMnHhV?=
 =?us-ascii?Q?ehZgo9v9SGBdFD1UtgjXvDxRp9KjOmj8/pg2zxP6sigVXJ8XSAFb7NTWSmdB?=
 =?us-ascii?Q?VFSKoO21K2PWhT0Y7pZ9ktfOncVDRX0O6itxgGOZ9lSrB8GAEsHKHwggqvcf?=
 =?us-ascii?Q?107tYKr4CviE3AArIo0nK++jC3EXgkjSvRo37IaQrfiiNrbpTix61Drh+a+3?=
 =?us-ascii?Q?T7hCMByB0jIAIMegzN3uGqfO05acCL4reO/VFeuup8NzYYl4bR/b/MpksNme?=
 =?us-ascii?Q?DbfWUFaMu4LR4KGdbL2zYGY7XfCpNpaguLQwjDO9Doi5jn0YW2lctSXh0BAd?=
 =?us-ascii?Q?V9gmv72A4T24lvKtwPPZuCxZWaqgKhJ4XLDs4oDAJTGU/+PXft08atX9C2WM?=
 =?us-ascii?Q?fxDR2M4qwRxGxZZd+ZJD8KDWz0LA6SsUEQpK2CypkQuFOapysvcXyZ4/YxLZ?=
 =?us-ascii?Q?R+6KK2EJ0A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f28dea0e-6631-486a-3e33-08df5b6078bf
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:36:41.2098
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xBQTXazITYOlSiIuxh5ppLsPrp1FKClTYcV0CIn3fh0ZZNT/NTsThOR1gxIfaqRWgedtGwUgw4a8GvL47XtQb54+ALAY3Vbq/m8chAIwYVg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P18901MB0622
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:36:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253080
Content-Type: text/plain; charset="utf-8"

* Stable v259 release uplift
* CompareLog: https://github.com/systemd/systemd/compare/v259.5...v259.10
* Drop below patches which are part of upstream
  0001-Revert-resolve-refuse-traffic-from-the-local-host-only.patch
  0004-tpm2-util-fix-PCR-bank-guessing-without-EFI.patch
* Also drop 0001-hwdb-strip-the-root-from-filenames-when-generating-h.patch=
:
  it was added for systemd-systemctl-native on 259.5, but the upstream fix
  (a9397de9d2) is already part of v259.8+, so it is redundant on 259.10.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...259.5.bb =3D> systemd-boot-native_259.10.bb} |  0
 ...d-boot_259.5.bb =3D> systemd-boot_259.10.bb} |  0
 ....bb =3D> systemd-systemctl-native_259.10.bb} |  2 -
 meta/recipes-core/systemd/systemd.inc         |  2 +-
 ...use-traffic-from-the-local-host-only.patch | 61 ------------------
 ...oot-from-filenames-when-generating-h.patch | 40 ------------
 ...il-fix-PCR-bank-guessing-without-EFI.patch | 62 -------------------
 .../{systemd_259.5.bb =3D> systemd_259.10.bb}   |  2 -
 8 files changed, 1 insertion(+), 168 deletions(-)
 rename meta/recipes-core/systemd/{systemd-boot-native_259.5.bb =3D> system=
d-boot-native_259.10.bb} (100%)
 rename meta/recipes-core/systemd/{systemd-boot_259.5.bb =3D> systemd-boot_=
259.10.bb} (100%)
 rename meta/recipes-core/systemd/{systemd-systemctl-native_259.5.bb =3D> s=
ystemd-systemctl-native_259.10.bb} (95%)
 delete mode 100644 meta/recipes-core/systemd/systemd/0001-Revert-resolve-r=
efuse-traffic-from-the-local-host-only.patch
 delete mode 100644 meta/recipes-core/systemd/systemd/0001-hwdb-strip-the-r=
oot-from-filenames-when-generating-h.patch
 delete mode 100644 meta/recipes-core/systemd/systemd/0004-tpm2-util-fix-PC=
R-bank-guessing-without-EFI.patch
 rename meta/recipes-core/systemd/{systemd_259.5.bb =3D> systemd_259.10.bb}=
 (99%)

diff --git a/meta/recipes-core/systemd/systemd-boot-native_259.5.bb b/meta/=
recipes-core/systemd/systemd-boot-native_259.10.bb
similarity index 100%
rename from meta/recipes-core/systemd/systemd-boot-native_259.5.bb
rename to meta/recipes-core/systemd/systemd-boot-native_259.10.bb
diff --git a/meta/recipes-core/systemd/systemd-boot_259.5.bb b/meta/recipes=
-core/systemd/systemd-boot_259.10.bb
similarity index 100%
rename from meta/recipes-core/systemd/systemd-boot_259.5.bb
rename to meta/recipes-core/systemd/systemd-boot_259.10.bb
diff --git a/meta/recipes-core/systemd/systemd-systemctl-native_259.5.bb b/=
meta/recipes-core/systemd/systemd-systemctl-native_259.10.bb
similarity index 95%
rename from meta/recipes-core/systemd/systemd-systemctl-native_259.5.bb
rename to meta/recipes-core/systemd/systemd-systemctl-native_259.10.bb
index 34f64e2eb9..e348966230 100644
--- a/meta/recipes-core/systemd/systemd-systemctl-native_259.5.bb
+++ b/meta/recipes-core/systemd/systemd-systemctl-native_259.10.bb
@@ -4,8 +4,6 @@ SUMMARY =3D "Systemctl executable from systemd"
=20
 require systemd.inc
=20
-SRC_URI +=3D "file://0001-hwdb-strip-the-root-from-filenames-when-generati=
ng-h.patch"
-
 DEPENDS =3D "gperf-native libcap-native util-linux-native python3-jinja2-n=
ative"
=20
 inherit pkgconfig meson native
diff --git a/meta/recipes-core/systemd/systemd.inc b/meta/recipes-core/syst=
emd/systemd.inc
index bbcacf9deb..ae3a034ef3 100644
--- a/meta/recipes-core/systemd/systemd.inc
+++ b/meta/recipes-core/systemd/systemd.inc
@@ -15,7 +15,7 @@ LICENSE:libsystemd =3D "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM =3D "file://LICENSE.GPL2;md5=3Dc09786363500a9acc29b147e6e=
72d2c6 \
                     file://LICENSE.LGPL2.1;md5=3Dbe0aaf4a380f73f7e00b420a0=
07368f2"
=20
-SRCREV =3D "b3d8fc43e9cb531d958c17ef2cd93b374bc14e8a"
+SRCREV =3D "cc6062f23cb595c172d9a007ed99d925852bfd60"
 SRCBRANCH =3D "v259-stable"
 SRC_URI =3D "git://github.com/systemd/systemd.git;protocol=3Dhttps;branch=
=3D${SRCBRANCH};tag=3Dv${PV}"
=20
diff --git a/meta/recipes-core/systemd/systemd/0001-Revert-resolve-refuse-t=
raffic-from-the-local-host-only.patch b/meta/recipes-core/systemd/systemd/0=
001-Revert-resolve-refuse-traffic-from-the-local-host-only.patch
deleted file mode 100644
index efdc2852f9..0000000000
--- a/meta/recipes-core/systemd/systemd/0001-Revert-resolve-refuse-traffic-=
from-the-local-host-only.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-From 658e5ac06f80ee2078b034f7cc483204d7f91c5e Mon Sep 17 00:00:00 2001
-From: Bret Comnes <bret@comnes.org>
-Date: Thu, 26 Mar 2026 05:59:09 +0000
-Subject: [PATCH] Revert "resolve: refuse traffic from the local host only =
for
- queries"
-
-This reverts commit 526f1594daec073269c3e70ee7914f6dd8740d5c.
-
-This revert is necessary because the change breaks mDNS hostname stability
-whenever a DNS-SD service calls UnregisterService. When a service
-unregisters (e.g. on process restart), manager_refresh_rrs() clears and
-re-adds all RRs in PROBING state, which sends a multicast announcement
-(QR=3D1). The kernel reflects this back to resolved's own socket. Because
-the local-address check was moved inside the query-only branch by the
-reverted commit, the reply path in on_mdns_packet() is now unguarded.
-The looped-back announcement matches the pending probe transaction and
-completes it with DNS_TRANSACTION_SUCCESS. Since the zone item is still
-in PROBING state (not ESTABLISHED), dns_zone_item_notify() sets
-we_lost=3Dtrue and calls dns_zone_item_conflict(), which invokes
-manager_next_hostname() and renames the hostname (e.g. foo.local to
-foo4.local). This happens reliably on every restart of any service using
-RegisterService/UnregisterService (homebridge, avahi-compat wrappers,
-etc.).
-
-The top-level local-address check in on_mdns_packet() suppresses all
-looped-back multicast traffic before the reply/query split. Restoring it
-there is consistent with the overall design: dns_scope_check_conflicts()
-already has its own manager_packet_from_local_address() guard and is
-unaffected.
-
-A more targeted long-term fix (e.g. guarding dns_transaction_process_reply=
()
-for mDNS, or avoiding unnecessary re-probing of already-established record=
s
-in manager_refresh_rrs()) can be pursued separately.
-
-Upstream-Status: Backport [https://github.com/systemd/systemd/commit/658e5=
ac06f80ee2078b034f7cc483204d7f91c5e]
-Signed-off-by: Peter Tatrai <peter.tatrai.ext@siemens.com>
----
- src/resolve/resolved-mdns.c | 16 ++++++++--------
- 1 file changed, 8 insertions(+), 8 deletions(-)
-
-diff --git a/src/resolve/resolved-mdns.c b/src/resolve/resolved-mdns.c
---- a/src/resolve/resolved-mdns.c
-+++ b/src/resolve/resolved-mdns.c
-@@ -415,0 +416,8 @@
-+        /* Refuse traffic from the local host, to avoid query loops. Howe=
ver, allow legacy mDNS
-+         * unicast queries through anyway (we never send those ourselves,=
 hence no risk).
-+         * i.e. check for the source port nr. */
-+        if (p->sender_port =3D=3D MDNS_PORT && manager_packet_from_local_=
address(m, p)) {
-+                log_debug("Got mDNS UDP packet from local host, ignoring.=
");
-+                return 0;
-+        }
-+
-@@ -532,8 +539,0 @@
--                /* Refuse traffic from the local host, to avoid query loo=
ps. However, allow legacy mDNS
--                 * unicast queries through anyway (we never send those ou=
rselves, hence no risk).
--                 * i.e. check for the source port nr. */
--                if (p->sender_port =3D=3D MDNS_PORT && manager_packet_fro=
m_local_address(m, p)) {
--                        log_debug("Got mDNS UDP packet from local host, i=
gnoring.");
--                        return 0;
--                }
--
diff --git a/meta/recipes-core/systemd/systemd/0001-hwdb-strip-the-root-fro=
m-filenames-when-generating-h.patch b/meta/recipes-core/systemd/systemd/000=
1-hwdb-strip-the-root-from-filenames-when-generating-h.patch
deleted file mode 100644
index f11199c553..0000000000
--- a/meta/recipes-core/systemd/systemd/0001-hwdb-strip-the-root-from-filen=
ames-when-generating-h.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From 0031715c560e8138cc320f017a0a2c7160b1f7fe Mon Sep 17 00:00:00 2001
-From: Ross Burton <ross.burton@arm.com>
-Date: Fri, 17 Jul 2026 17:25:31 +0100
-Subject: [PATCH] hwdb: strip the root from filenames when generating hwdb.=
bin
-
-The modern hwdb.bin format contains the filenames of the input data that
-makes up the database.  This is useful but in offline builds where
---root is used, the filenames are the full build paths including the
-specified root.  This introduces build paths and thus information
-leakage and non-reproducible data.
-
-Solve this by stripping the root prefix off the original path when
-passing to import_file.
-
-Upstream-Status: Backport [https://github.com/systemd/systemd/pull/43062]
-Signed-off-by: Ross Burton <ross.burton@arm.com>
----
- src/shared/hwdb-util.c | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/src/shared/hwdb-util.c b/src/shared/hwdb-util.c
-index b42681a289..5386b4e9f4 100644
---- a/src/shared/hwdb-util.c
-+++ b/src/shared/hwdb-util.c
-@@ -632,9 +632,11 @@ int hwdb_update(const char *root, const char *hwdb_bi=
n_dir, bool strict, bool co
-=20
-         FOREACH_ARRAY(i, files, n_files) {
-                 ConfFile *c =3D *i;
-+                char *path_in_root;
-=20
-                 log_debug("Reading file \"%s\" -> \"%s\"", c->original_pa=
th, c->resolved_path);
--                RET_GATHER(ret, import_file(trie, c->fd, c->original_path=
, file_priority++, compat));
-+                path_in_root =3D path_startswith_full(c->original_path, e=
mpty_to_root(root), PATH_STARTSWITH_RETURN_LEADING_SLASH);
-+                RET_GATHER(ret, import_file(trie, c->fd, path_in_root, fi=
le_priority++, compat));
-         }
-=20
-         strbuf_complete(trie->strings);
---=20
-2.43.0
-
diff --git a/meta/recipes-core/systemd/systemd/0004-tpm2-util-fix-PCR-bank-=
guessing-without-EFI.patch b/meta/recipes-core/systemd/systemd/0004-tpm2-ut=
il-fix-PCR-bank-guessing-without-EFI.patch
deleted file mode 100644
index c590b01cd3..0000000000
--- a/meta/recipes-core/systemd/systemd/0004-tpm2-util-fix-PCR-bank-guessin=
g-without-EFI.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-From 3cef11c710e95bb5f891181e9b2a6d8f174712c3 Mon Sep 17 00:00:00 2001
-From: Patrick Wicki <patrick.wicki@subset.ch>
-Date: Fri, 20 Mar 2026 15:56:56 +0100
-Subject: [PATCH] tpm2-util: fix PCR bank guessing without EFI
-
-Since 7643e4a89 efi_get_active_pcr_banks() is used to determine the
-active PCR banks. Without EFI support, this returns -EOPNOTSUPP. This in
-turns leads to cryptenroll and cryptsetup attach failures unless the PCR
-bank is explicitly set, i.e.
-
-$ systemd-cryptenroll $LUKS_PART --tpm2-device=3Dauto --tpm2-pcrs=3D'7'
-[...]
-Could not read pcr values: Operation not supported
-
-But it works fine with --tpm2-pcrs=3D'7:sha256'.
-
-Similarly, unsealing during cryptsetup attach also fails if the bank
-needs to be determined:
-
-Failed to unseal secret using TPM2: Operation not supported
-
-Catch the -EOPNOTSUPP and fallback to the guessing strategy.
-
-Upstream-Status: Backport [https://github.com/systemd/systemd/pull/41231]
-
-Signed-off-by: Patrick Wicki <patrick.wicki@siemens.com>
----
- src/shared/tpm2-util.c | 8 ++++----
- 1 file changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/src/shared/tpm2-util.c b/src/shared/tpm2-util.c
-index cf11b50695..c0590fe575 100644
---- a/src/shared/tpm2-util.c
-+++ b/src/shared/tpm2-util.c
-@@ -2702,11 +2702,11 @@ int tpm2_get_best_pcr_bank(
-         uint32_t efi_banks;
-         r =3D efi_get_active_pcr_banks(&efi_banks);
-         if (r < 0) {
--                if (r !=3D -ENOENT)
-+                if (!IN_SET(r, -ENOENT, -EOPNOTSUPP))
-                         return r;
-=20
-                 /* If variable is not set use guesswork below */
--                log_debug("Boot loader didn't set the LoaderTpm2ActivePcr=
Banks EFI variable, we have to guess the used PCR banks.");
-+                log_debug("Boot loader didn't set the LoaderTpm2ActivePcr=
Banks EFI variable or EFI support is unavailable, we have to guess the used=
 PCR banks.");
-         } else if (efi_banks =3D=3D UINT32_MAX)
-                 log_debug("Boot loader set the LoaderTpm2ActivePcrBanks E=
FI variable to indicate that the GetActivePcrBanks() API is not available i=
n the firmware. We have to guess the used PCR banks.");
-         else {
-@@ -2811,11 +2811,11 @@ int tpm2_get_good_pcr_banks(
-         uint32_t efi_banks;
-         r =3D efi_get_active_pcr_banks(&efi_banks);
-         if (r < 0) {
--                if (r !=3D -ENOENT)
-+                if (!IN_SET(r, -ENOENT, -EOPNOTSUPP))
-                         return r;
-=20
-                 /* If the variable is not set we have to guess via the co=
de below */
--                log_debug("Boot loader didn't set the LoaderTpm2ActivePcr=
Banks EFI variable, we have to guess the used PCR banks.");
-+                log_debug("Boot loader didn't set the LoaderTpm2ActivePcr=
Banks EFI variable or EFI support is unavailable, we have to guess the used=
 PCR banks.");
-         } else if (efi_banks =3D=3D UINT32_MAX)
-                 log_debug("Boot loader set the LoaderTpm2ActivePcrBanks E=
FI variable to indicate that the GetActivePcrBanks() API is not available i=
n the firmware. We have to guess the used PCR banks.");
-         else {
diff --git a/meta/recipes-core/systemd/systemd_259.5.bb b/meta/recipes-core=
/systemd/systemd_259.10.bb
similarity index 99%
rename from meta/recipes-core/systemd/systemd_259.5.bb
rename to meta/recipes-core/systemd/systemd_259.10.bb
index 32bf6dc40d..4992ece964 100644
--- a/meta/recipes-core/systemd/systemd_259.5.bb
+++ b/meta/recipes-core/systemd/systemd_259.10.bb
@@ -34,8 +34,6 @@ SRC_URI +=3D " \
            file://0003-Do-not-create-var-log-README.patch \
            file://0001-meson-use-libfido2_cflags-dependency.patch \
            file://0018-shared-fdset-add-detailed-debug-logging-to-fdset_ne=
w.patch \
-           file://0004-tpm2-util-fix-PCR-bank-guessing-without-EFI.patch \
-           file://0001-Revert-resolve-refuse-traffic-from-the-local-host-o=
nly.patch \
            "
=20
 PAM_PLUGINS =3D " \

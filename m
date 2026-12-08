Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.32])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10426.1796729204535420142
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ZKqhUbBB;
 spf=pass (domain: est.tech, ip: 52.101.66.32, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VPuF5d+gZYVVpHGGgbF4FSKJ8jIxk9ONuJdLE0nntvkRmiQKu1LwMSeyx5PzzR11bJg7V+5VGH82gmsLCGoXPjo3wzpO20Vnz91efmntovfiXaJtePd2YbfL3/jwTbDcEjlyZ/PtM+myBWmLC1CC+5wlpTjxbhlJLAWe5E4y2pR+IaBs5N+9iJh1IUX6KrhL/rj1GB65QaGtMmufnMVYWWoZ7dqchdWPYz31k7LvLMFbY5/SMEmaJS2ODOQMn4si6fLvk+s+i0b5FObH4ugo2qELHImZFKWPwAnhVCh8mktS1IqijH3alkf/U74zUn6CJGPIIl6f6z0gJeG8ie0xJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NMPRoLQT4/lEJ5SeEL+UPnfJiCXZXcB4q+jzSr4wN+8=;
 b=bSu0flyllyLXmwZ1OHqdy67VI1tLLANR8TvxsjKs5glVR5UgpwFvFRWA05IUtUKWHwjYQFugmpyg8GyKb5Pa7EN05gO6dUCC3PuTsfRm0Eu0+p9TxTvhQFrMbUJXil/PJ2r1E5F2m/ZfInbm6GNxKbk2TSEC7/o3v6+nPFWrLgYi5myATT431iN2MAzpMBiGOJcBnRHShXIwq30Oumo9FWiHfhJO9ul3tfyCPJLCdZY2LPeEttO6t5QljFeoDrc3kZJSyHsazxIEK507MdKe5QHApVW6/8iq+4io4C1ATqYh1uw+EbEhOff877Vepetvpa7b9+DfGWLRD7GzG6eGww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NMPRoLQT4/lEJ5SeEL+UPnfJiCXZXcB4q+jzSr4wN+8=;
 b=ZKqhUbBBVEe6lecg/PbClq1mcJu7TARG2/TKRZ/Rsx+DrQ6qS3cP/ABfnvAOHTagrEywboOoUJuC8FvYwtHlOmRlEwOclNAZb6QfBm5GKfk5g1MaC+LFT8aGGM7NZdEOOwULQwyXCGhy/AE7+a1nyof1Pm/KNlHFooYaaP0Qeb2MKRoapHb9Qx+d+b0ZEKbSeyQ/rB6q471Z0g6Y1USu0dgcA2qjDR+kC6eqkPTVdWldw1u6e+IPsiKhCmyjPHNkTk9nzO6x/N3HTQ36GUOx5ciGdBDTRW55Y1llbPP2SVnfXcDOFuucxdP6h3jl067xAutjhnfDsXEf1sfFnaAsTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by FRZP189MB2807.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:41 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:41 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 19/30] libubootenv: upgrade 0.3.7 -> 0.3.8
Date: Tue,  8 Dec 2026 12:25:49 +0100
Message-ID: <20261208112600.18869-20-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0003.eurprd04.prod.outlook.com
 (2603:10a6:10:3b::8) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|FRZP189MB2807:EE_
X-MS-PublicTrafficType: Email
client-request-id: bac9e403-a52d-4975-bfdc-9bf8772e38d6
request-id: 849bfd82-a828-4f40-4e9a-08df551e2092
X-MS-Office365-Filtering-Correlation-Id: 849bfd82-a828-4f40-4e9a-08df551e2092
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|3023799007|10067099003|56012099006|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: m1+/eSFt6FpoM/kzPIsnP54ofSq0LQMzLEUD8VvRHjhVot/+TiJRpGUNXPMlGAJIkuBlJObC2ySZ4necW7yhFKy/FSjZSM/6HQ+yB0oapc54+1XtCZgtvQeok8hsd2bcAPgG9Z0cjLbYAEmACxthF2gD5RddvkZn5PLqk9lQcF11vo5E27vkwe3K/DJdinmCCuif7v3KrgM3+lbJMTrzqTBKfSGUM2K2AuIfq5hLzyQdCjpi8vJpszViT59qUROZmQS2ZTtZKIQ0Uw5OM+2TbesDKlCFXH352TndJ+V+qmjXmEU3moU1jCC1WOnRF9wgH5vPhVGexiepikPwgKejH8DR54VBPBolX12s5GYdnVaYJuMpn+vBIFrE7A1qyy8h5MsqBHC2bt/xs/GPw/sqfQVlJP2ZwKyarWDmVmAW9bTniBcWoDMI9suPGI35obAOkTBXmt5L0rSdCKBAcoKKVTxQVTsl+fdbNuPRz02ceRsDOKPsXiXTHOvFxrZPOS+HxjknNllRUH/Es+4Cdat7CILGdFxmty7VzZEcFIzOVL215RdEKuAeLoLFIIPQu+mur7+3RQObiAfgDE1Jw8c7KvreFsEzIyPMj6K/OHE0ypJIBjJDqdQg5Td8s4GxFJSI7bl4gdQu6JhL3EtYy2t8Db48BS7UgXJpaYQS942+MpM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nWUVdZ6qikhGY/2s6ABBKbszT53K62N/SgkHSAGaClW1u5ynQg3po4rQT/Tt?=
 =?us-ascii?Q?Le3Yx5OVsYDWHtey+2cq7YIDfTGjKptD4ZpHaoQj/N3wOPVCdWaoZipvH53b?=
 =?us-ascii?Q?pq6Tpdl15CSfiYxSxdwS+kDUKglP4bnytHnvs2ilB8c8xe+b9ITPOANLtPsw?=
 =?us-ascii?Q?3Y0lZXxDe2T6tY1z81SncNJHE1gY7X03ufrzWFFJYZWPsvOTZTq0RxM8FzD3?=
 =?us-ascii?Q?W22P/gENBRBLWehv4XA2DD6YROHbzU8hMhpAJlB296FqoQvzWGMv+kXB7OW3?=
 =?us-ascii?Q?A+5VCKOlgKtRE0LTa8e2Rei5WcYZJKfqSdleYdlH3KHkt7guz0EXEQbnPZwi?=
 =?us-ascii?Q?d+8Cx5fCikUqUm7tf4VEbmMItrdxiij+reKqI1dCmPptpFMguZiRL33hcA/N?=
 =?us-ascii?Q?NX0tPsJuGhCbrlqLHY1Iyq1pIGSTy+cjf4FDIUvc4Xaf0dH8SugX84/S022I?=
 =?us-ascii?Q?2YpHFhmkU5lPsSUzNIFn2T18/YvWmJHqm+Fhk4Qs3WQzcWkp5VKpPlb8/+zA?=
 =?us-ascii?Q?77USGuK8wdtxpzk3hOgWNukGs2Qi2NTjR5amADyzosDLiZ+cgK/VxJ8KSDfl?=
 =?us-ascii?Q?Z8Zx/qGjd8BLaeAkYHu+HZ8809rr+2e7RBcb1rfBghMYG1rz67+w38I9c57u?=
 =?us-ascii?Q?1h1dScn6Flks1hO5PZ35mFN9Bq2RWnpdIhZ5JO7BmQJrFVioV8149o+vaH/P?=
 =?us-ascii?Q?QXUl1hODuTqdlctUpcgn2gQCi0FZOwLX3//IHQaMZsmfhFxRiDfq+QfKaZkx?=
 =?us-ascii?Q?/uJfjTwCuJuEAQA1NHfu/rc917sgbS76Ifrfx/WEKWzKHOel7OPayzUwKsAO?=
 =?us-ascii?Q?8RsCccmM82iBzEQCn/VLk0v/WH/1ScMvcGizJpEwv8hjKGymC7egh53uIHVA?=
 =?us-ascii?Q?Aov3W8/Qbswbe8peOJOiW5HwjdSrtVPuitNBWNusbx1qEsuM5npYuqwTSU1+?=
 =?us-ascii?Q?B0MiCYRN416Gq4sCCrNdnY21G8VjwTni0TGRGTr5F3Z/LJYyDhFmWDiD2FYi?=
 =?us-ascii?Q?/Z0MGIj4hSLMqDFT3KMezgoSNKAydFUe7au16qzyXbEF6oHuVVo8WOOG6kF7?=
 =?us-ascii?Q?BlLlGN2T1zuTj+FJV4qjGhERBQmK7uJcBS7ISY/yUtwORiW6bum+tJXamZCF?=
 =?us-ascii?Q?8tx5NotsCDRGrekEQqjEZh6Oajn/6CZDM5pNycMeCf+pM5y2gPc/0xfCrXcA?=
 =?us-ascii?Q?J9kOx4uz3ik5pAUEauP9uagP4+AzMthM01kw3ppDfSO9gItoegDPvRxF4LNb?=
 =?us-ascii?Q?Y3Y2GmkJ45KcHafDzEl/I2NMGdgxtEvLfwH7XK6ljnkvFAvQalOLQ3tnv1vM?=
 =?us-ascii?Q?KLrZnXCtso49FKOIODYAsgmRkzPn6DCuNilD3GIs9+m66NCV8TwdhKTXLWgV?=
 =?us-ascii?Q?yjWUuLbWUkwlS+JYuF4JsCG14lhURQU7M2DZ6t5fuebG3Lsv1RPQaZBe7YJM?=
 =?us-ascii?Q?hJkxXtyTLGkSBjl8JyItb7iyQy5sa/iwC/FkVf5cDSpvQCGNgf9ZGHW+LoW+?=
 =?us-ascii?Q?7uUttga/2F34NZyef5uRyOfCsX5RN4zPIjolUJa8IXww31J9YNtS0ujaULZC?=
 =?us-ascii?Q?H30+KIeU1qsbXNFch2jHYu6ITzQf5/vM1CHpPCTVXKe+iMYDaktwwzGpIR9j?=
 =?us-ascii?Q?n9/+3zcRIjDV97VN3JsEqYg9ban6zgxSVQlIclqaTjfBhSLLjv1F9KC7E+V8?=
 =?us-ascii?Q?snVqZ0ipcSRGAh5kCt30r4fLSa1d8F/KwHGOvqZwDR1hBB+p42G7fanYK0Bi?=
 =?us-ascii?Q?ObZiH14cOQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 849bfd82-a828-4f40-4e9a-08df551e2092
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:39.5161
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fZ4a9bvVeYg9I6lE/mrLl24swIMyj7K1/5lNPnk5k2elcUjra8hEHxaThMvZE7vzNalOgaWW1S4idVSx3rHxBjLRDcdA9nihCAkPRIH+mwg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRZP189MB2807
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252278
Content-Type: text/plain; charset="utf-8"

Prepare 0.3.8
change default location of lock file to /run/fw_printenv.lock
do not create lock file with access for others
Add ENODATA #define on FreeBSD

extended_config: Reject YAML configs with more than two devices
uboot_env: Handle snprintf() truncation case in .flags serialization
uboot_env: Reject too small configured environment sizes
uboot_env: Fix environment read bounds check on missing NUL terminator
uboot_env: Add comment for missing MAC / IP validation
uboot_env: Fix libuboot_validate_flags() boolean type validation
uboot_env: Reject empty strings in validate_int()
uboot_env: Handle environment cannot be locked
uboot_env: Add default FreeBSD lock file path
uboot_env: Fix Wswitch compiler warnings
extended_config: Remove unused STATE_NKEY
extended_config: Fix switch-case STATE_STOP indendation
libubootenv: fix UBI sysfs parsing

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../u-boot/{libubootenv_0.3.7.bb =3D> libubootenv_0.3.8.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-bsp/u-boot/{libubootenv_0.3.7.bb =3D> libubootenv_0.3.=
8.bb} (94%)

diff --git a/meta/recipes-bsp/u-boot/libubootenv_0.3.7.bb b/meta/recipes-bs=
p/u-boot/libubootenv_0.3.8.bb
similarity index 94%
rename from meta/recipes-bsp/u-boot/libubootenv_0.3.7.bb
rename to meta/recipes-bsp/u-boot/libubootenv_0.3.8.bb
index 854814139e9..f1a77d8f8c6 100644
--- a/meta/recipes-bsp/u-boot/libubootenv_0.3.7.bb
+++ b/meta/recipes-bsp/u-boot/libubootenv_0.3.8.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSES/LGPL-2.1-or-later.t=
xt;md5=3D4fbd65380cdd255951
 SECTION =3D "libs"
=20
 SRC_URI =3D "git://github.com/sbabic/libubootenv;protocol=3Dhttps;branch=
=3Dmaster;tag=3Dv${PV}"
-SRCREV =3D "1e3511ed77f794ee5decc0974d54c8e5af26f64c"
+SRCREV =3D "cee53dc417462b5ec20a328e55cd860aef70fd25"
=20
 inherit cmake lib_package
=20

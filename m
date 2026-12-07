Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.20])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15862.1796649801575298831
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 05:23:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=QhcnjJCd;
 spf=pass (domain: est.tech, ip: 52.101.72.20, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FMoIPla6qU+02ZKKCZ2ua2Er3JsAE4VCuGIjAuSYfNHAV6yVv7DBsw8EVz10M7gSz5dLvqCpNSo/2iH5IMlFzddN2o3evTXkMwoWDckKl0pQP31PPHPdmNZKRou3DGfu+2uYyZHM48k0W6vEu3a2o8qM8UMu3snfusa9gFYhZrtU0JWztvEeFmOymIp07/KpFbojikyxlvf3inwCwaO0jhdJBvk0r0dJAit0TFwjyuDhNwuovRIqKbZnrDE+YSGJJctnAB0L3ZC61R1S01oxNvILHjBNaiAYTR6b342pCTtrTQ028bHH84qOJlESO9LTAr11TSbG6cI2gWBz2wqIFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PABdLeXcxXeAVeABqR5DpE+sjYgaK2CqmQqwNBGeR+Y=;
 b=MFOo5JZEt9gjujx0Gb56DgIOLx9b0ngNGADRNVe5otXpJRIWkbRELaUNljWcy8vx5Z0WfQKJhAnViZN64VHIg2l4CSjPwvNXpbV7t3Xth8yZGzHp3LUvweoJxOqKA4bRTMGqn5WgmvDU2PNFEv+XSUMyXPmHTLJXdC+wyqUtx4dsk8d3ocqR/S2o+yBRTgvU4FNFK7xycKsbWgIsBSf+RQxD71MkPN14C9AqZk1SwlipUVtvIjiUJ97J06lwKFu0Q8o6H2nS1x7fSDwwI0wG4nvL641Ua5EZw5Z5IpzAaY/2mIB0XjKbYUQFRXHq7JjdzSbMp0S5LRbxfHGqbd+r0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PABdLeXcxXeAVeABqR5DpE+sjYgaK2CqmQqwNBGeR+Y=;
 b=QhcnjJCd+DrdYASpPpJn0eo5RlU2p0LkX0mOx1b1egHBETxn3J/zwIhUaAmNNhZjQRem4wsqLyXdf+J/xQiZXUYh7AL0EeTIv0BwyLoH7QGwIV9D//05FMGUvVRVJW0dDR6saGTZwmT+Oou4V3yXs4QqngbK1Ce3lprUUGAqhNjw1etaxhmaOCXMKPYc31ufnfvHFXlnIe98GiKMdRipVyL8QdtA/Xus3X/MfoDka8+cD9PKpLy8NH+uwKU2khkOumSrkCrF+fDaw61bEUlU+mpvDxY4OKv6kOl4QkF8klbkQpFoLbteiG2fqBqIW4NHHH49n6Cpp2EwF6aQXcGGew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2315.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 13:23:17 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:23:17 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 7/8] efivar: replace manpage patch with a make override
Date: Mon,  7 Dec 2026 14:23:00 +0100
Message-ID: <20261207132301.12424-8-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
References: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0517.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::20) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2315:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4428a864-453f-4116-a59b-9282a4809f00
request-id: d202264f-f2ac-4dfb-1f17-08df54653efd
X-MS-Office365-Filtering-Correlation-Id: d202264f-f2ac-4dfb-1f17-08df54653efd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|3023799007|18002099003|22082099003|260925021311599003|260925021911599003|56012099006|260925022911599003|261026121527099003|261026140227099003|261102130727099003|261102123227099003|10067099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: b2q1gVbBWSqK3e+da4yULZA4n0yVdPDFIecRyL3lGXyvstgcFYKGDCJQ4txcoifKuRefSt88rfjWFG4v3C3igt5QXQWKOXvBjJ8LoEWHGMXhsS3yGelTLYB9hEwRKIqtkAdGQ9az+15xSrhWFHSwrPaMyc6b/sON7Zgre0HVUM44LH7tl9RVpCOYfT8+09H4+CjqWTY8YoTU6+B4zNZdw+z13xGURpW1zZ5UiOYiK81c7PTBD0+36zLeAqBssnjILjRiJwVtXIa4adAuYT+x5MflkMHpPvTUd3Iss3fK9YBQZlrhBEiditKEmfT6C37c3s92r6cCOabBt0rkVg3Eb9ZWJs+MaEt3kvgpJ9gH+UuLmfhE2XusLznU7ib4uHv7ARFMLBP9tZ3OTgguxMjd3PKe7d/zz5UdXHmrc1jCBPFWC10NC29SrM87WUfYO+hAsvJhX0u7shTu1zpTC+mi1T2hFicyN/w8nvIBhSNf8ZM3pifUGqShn2bBvyX05luFkid9ymeJj487SljbdVp6/J2ju4rvUz5atoFiZ+JSshkyHfOOQOv2a19MuB483oQx9vHsAZ5ttExhASm5LEuIcz6UsqwgvjMGOHwHm2xLR7PgFMAwK4zZBCkmPNb9R1Tgmsxkt9qlQx6LGNOSt1MYkbS3JAPR9KYU0NpKylziGgs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(56012099006)(260925022911599003)(261026121527099003)(261026140227099003)(261102130727099003)(261102123227099003)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3GJcGiMGR3KVt++qVV4PIKCCwNY+DXtADMoWrg09MXL8mnx56kocZ5rl0xOD?=
 =?us-ascii?Q?eyJrxpXNkUVk8ZnYZqABaibmNeGxnymjJiZtFCE8JBTFYk71noeAdQu5nAsi?=
 =?us-ascii?Q?aNpNw9aBINwCfbL05z6Zpd+4RdlftZZaBckTCW3U/vpECh2uclfDKw7hQ7yG?=
 =?us-ascii?Q?v3qE/YkBaj1SN/H95DoWAKQ4bX/Gi/I8lcwpnFIBI9Joeim22M+8fVIxrm3Y?=
 =?us-ascii?Q?sRD5/ogQtp7BMb3wF5PS1j09wvwEVLt/wHwJWu7vuKiRS2Pf2CbkmTuDgLkc?=
 =?us-ascii?Q?jpI/iwNou3fHNOqt3UKJbO9hpoIZsD+rtCRHltVHZ++LommOmayhe0LskVLv?=
 =?us-ascii?Q?ka6KyS1f7BOx7omzES23DNfVpK5Bdgafd2QsYNhl+wLsd4gxGsOkCjCrBPfe?=
 =?us-ascii?Q?2x1hkDV5qi5keVwYzuT1NJyWEFgl5wgJLySEmD8OOBQOCWr0eXdHqPp4752R?=
 =?us-ascii?Q?hK07ZzN4lrZv6zfkxdAam7w29fV8G1WdA/D4Ss5DQk1xbWSdXNPv4RtazWZc?=
 =?us-ascii?Q?giqzQgTQKTb3JDdSM28a5eomAFofcetzErDKlvXdJWOxR0oAOiFcRJJbbmjA?=
 =?us-ascii?Q?OA+ngXjKjbfHZKZviqEImfteyETUs/qu9AuLAxcqffSSeq97Vnksg6p2bItU?=
 =?us-ascii?Q?/1PzzOYab9T4yo7tQ2tPApQsDSjAIzaQu3A5x2p7viADcUfrjdQG9tnkjmeZ?=
 =?us-ascii?Q?6fTq9iSWDnIafbOYKxQzvG9thKbFxy8LZGdXBlVLh09uTQyT/g85xtNdcfLJ?=
 =?us-ascii?Q?ALmTrC9HwEvbAMO4Zyqhu+r+NA9A37Hak09T/yxl5bla7K8kaEV7kdZWpsGw?=
 =?us-ascii?Q?g8DB6+jjTo3n3TmFpdDQ4wdNFhzcZ4wFv/dm1R+IKeTjT2wIYbhdeTsjrNHF?=
 =?us-ascii?Q?a44SHI+fkvlOf/kaY/NlIR0qnXMPWkCgIK7b+gAqHMNTnTwebPE7AsMrGrTK?=
 =?us-ascii?Q?FuY+ab5a2hMEFU3qqK0V2y73rQkEGeIJJQDgZZZVXLAd2PWeQIVT02f/JRGL?=
 =?us-ascii?Q?2KgidNjiFhbEQKwV+ZtnvlE+z41DKoHyZFmk7r2Numh3HgRLYogSI0mKp8Js?=
 =?us-ascii?Q?TwHClZA7YPthY1FbAvChPjilC29jE305QCF0/8pYP8qtS2c1kDU42FnasHbi?=
 =?us-ascii?Q?FB1f9U8wT6dlLmU0O65+pFbRCq90mJWEiHV4JrYBYZD0iAAY5AFqFhn50mow?=
 =?us-ascii?Q?qNUQikpFPkpebxNfIid9hNxix1/nUq5cx9phNT1ewqbTYxpWhCHAWcAXf/ai?=
 =?us-ascii?Q?yR0hPrxxR+1CrHi8LeL5VKV2933hU0hRLf635jfHhWttVt8alQC/T0Iplgtt?=
 =?us-ascii?Q?kJ0Cs0pAL4Vfrclxsg1Nqtr9v3pOpsxXUEQJv/tUfa4IucbxZ5DZMWeGZj/u?=
 =?us-ascii?Q?4A/CNyOn+mrwG+sbYib68IPZ1S5BTSLUfCmdkRmL+WzWnX9l1p6CrAX3d8aE?=
 =?us-ascii?Q?kv5BBnuNOdaT4pt5wu2PSFWlaz+tkqZmtt2zezMonVCP9364lMcU8fgAzyMp?=
 =?us-ascii?Q?w+cKE10reJMuQY6CAXeZ4fF4XDrz9SYUKMTQyVYWZJ0WU1WFtXU/mogWweQA?=
 =?us-ascii?Q?H1drwMsZELVC3WuGayjQmvdfaG0sDYQOlzh2NcGgg85slJ1p4UOpqzrpid1y?=
 =?us-ascii?Q?/9i/4rrbtSum4cv1vaYPslkEV/u+TIT5/MI+8QjTq9Poabay08Ga1/HTIQis?=
 =?us-ascii?Q?//MeJwQG+R8fc7QWkmNqweMu6ODQgp25IdHA4EYoB4B7qiJZR04yy4hQqWnz?=
 =?us-ascii?Q?03I20zYulRREmzxY15Kd7hBrOg7S1LE=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: d202264f-f2ac-4dfb-1f17-08df54653efd
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:23:13.6765
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 45QGpjKqhmCE5bzLdsdi/SfrrazTMn8f3B/y8et/5GR96NHubuqkZK9go/fv/J/EMex+IVsDwIK/W+H91PjWWZNubcJvUiwsWShNKQy7apk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2315
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 13:23:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252204
Content-Type: text/plain; charset="utf-8"

Set MAN1TARGETS from the recipe to skip efisecdb.1, which needs mandoc.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...1-docs-do-not-build-efisecdb-manpage.patch | 26 -------------------
 meta/recipes-bsp/efivar/efivar_39.bb          |  4 ++-
 2 files changed, 3 insertions(+), 27 deletions(-)
 delete mode 100644 meta/recipes-bsp/efivar/efivar/0001-docs-do-not-build-e=
fisecdb-manpage.patch

diff --git a/meta/recipes-bsp/efivar/efivar/0001-docs-do-not-build-efisecdb=
-manpage.patch b/meta/recipes-bsp/efivar/efivar/0001-docs-do-not-build-efis=
ecdb-manpage.patch
deleted file mode 100644
index cb30d3c430..0000000000
--- a/meta/recipes-bsp/efivar/efivar/0001-docs-do-not-build-efisecdb-manpag=
e.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From f39a1481a9e465387901d52b07ae56dedcc3838b Mon Sep 17 00:00:00 2001
-From: Alexander Kanavin <alex@linutronix.de>
-Date: Sun, 16 Jan 2022 18:25:33 +0100
-Subject: [PATCH] docs: do not build efisecdb manpage
-
-It requires mandoc, which oe-core does not have.
-
-Upstream-Status: Inappropriate [oe-core specific]
-Signed-off-by: Alexander Kanavin <alex@linutronix.de>
----
- docs/Makefile | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/docs/Makefile b/docs/Makefile
-index c9bf585..91a6078 100644
---- a/docs/Makefile
-+++ b/docs/Makefile
-@@ -5,7 +5,7 @@ include $(TOPDIR)/src/include/version.mk
- include $(TOPDIR)/src/include/rules.mk
- include $(TOPDIR)/src/include/defaults.mk
-=20
--MAN1TARGETS =3D efisecdb.1 \
-+MAN1TARGETS =3D \
- 	      efivar.1
-=20
- MAN3TARGETS =3D efi_append_variable.3 \
diff --git a/meta/recipes-bsp/efivar/efivar_39.bb b/meta/recipes-bsp/efivar=
/efivar_39.bb
index 7b087c135e..869f4af5e4 100644
--- a/meta/recipes-bsp/efivar/efivar_39.bb
+++ b/meta/recipes-bsp/efivar/efivar_39.bb
@@ -8,7 +8,6 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D6626bb1e20189cfa=
95f2c508ba286393"
 COMPATIBLE_HOST =3D "(i.86|x86_64|arm|aarch64|riscv64).*-linux"
=20
 SRC_URI =3D "git://github.com/rhinstaller/efivar.git;branch=3Dmain;protoco=
l=3Dhttps;tag=3D${PV} \
-           file://0001-docs-do-not-build-efisecdb-manpage.patch \
            file://0002-efivarfs-backport-patch-to-update-file-variable-sto=
re-on-SetVariableRT.patch \
            file://0003-fix-march-issue-for-ppc64le.patch \
            "
@@ -18,6 +17,9 @@ inherit pkgconfig
=20
 export CCLD_FOR_BUILD =3D "${BUILD_CCLD}"
=20
+# efisecdb.1 needs mandoc, which oe-core does not have
+EXTRA_OEMAKE +=3D "MAN1TARGETS=3Defivar.1"
+
 do_compile() {
     oe_runmake ERRORS=3D HOST_CFLAGS=3D"${BUILD_CFLAGS}" HOST_LDFLAGS=3D"$=
{BUILD_LDFLAGS}"
 }

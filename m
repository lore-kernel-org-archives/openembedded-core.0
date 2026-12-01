Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9279.1796127078219381863
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:11:18 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Clr5PmFP;
 spf=pass (domain: est.tech, ip: 52.101.69.22, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mHPLhQthhyZFJA5AAKiFjOrXKbX3MSc/US+DPzNnO3VH3JSI0USduQslo8j+/G0499FFthj4x+lJZJIpHy2hOTUmZYF7iVLHtUMRVhYDaVnfg5vYxTg9Zbyh4dGkgbZulEBl8rN1rpP9vNVBfuQZQCOQaDn7IG3QEYaATJ0kWeOvwqgXe94bbhjicNei9ilvIMeY1VAdRhdv7daSiC/IiKbpZH9tD7lkc2dJTNe2QvvOR5+MnqlxuZZt+Cc9M7XC48IniegT4xAKKheZHFZfE9IVVFvDoR8XNnEHewAIj8tNG+uSeIiJWCmBpfG8r/koupSdGeyIkW8JRdzetuNOFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yt5fvVjeNoXLQq0jSl99GweQUob9q8Sr+2dmHOeMgdE=;
 b=XnAoK3PQ4/yCrbz296rVhS6VIvlSUlk+zl7KhY26hnRbbFf6oQ72Q3RwQnKGkLtelQ+PReC6boy8GPgIPMvr+Y1UKP4QNhUeH2FGSd/j9OSfH2UcDUGw/zXjygrEdxHN6yFkhzVwg/HkrMzaxGNhDUjLTaM5RR74YjHS1uhVgGE91EnV7q5tajv3Zwuswom57scgIxuZpSS/thyb+f2yrX5ZfZpMCELZiVzgDEMmR24NxpaAGBM0wwFOy0oHenyuc/fl1wOd7GskQt82h404H3HnHUzfpHxJpvzMxC6mWTRG+1IyZInhte1apbMyJMj9+morJvm45bbHYIxCnziLhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yt5fvVjeNoXLQq0jSl99GweQUob9q8Sr+2dmHOeMgdE=;
 b=Clr5PmFPuw8fFEcPTo/xR0kj/VQwt45LjcoOLNTXuCzBeFMrO2pl0L74TQweyZgn0XC+M2+sasmgKdBlvuH6h5+dDzVcKO+cEjsBe+0H8OxY/1/GTKr3QbPUUWPzLkCm26pZ7SMMSphXNlrmIKuSfW5FkGGdLwCbVlujg+gEaQ44dgadYaeXscPIHeHcntHZedxLDGWtrrIWfYAuqQ+F98Jg++YHwCRdUWn1G++z7+o6uIvgaWvmnYo64ze8AEH1TwqdwglGKnphRnYg6gH6TKIE1mh7osHawRRh30V2lmomNxuwA7YeVUjji5iTSjK7wVQMsS5iZNVmJwzEjvUV4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P189MB2535.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:1c1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:11:13 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:11:12 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/7] dhcpcd: replace multilib man page patch with sed
Date: Tue,  1 Dec 2026 13:11:01 +0100
Message-ID: <20261201121106.51697-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
References: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0016.eurprd04.prod.outlook.com
 (2603:10a6:10:3b::21) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P189MB2535:EE_
X-MS-Office365-Filtering-Correlation-Id: f5055d30-2f7f-4b7b-c664-08df4fa4311b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|260925022911599003|260925021311599003|260925021911599003|56012099006|10067099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|11063799006|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: dVVgKIycRXoT2lIzg7g9FazYbA2Ngu6QMnKBycvHufGpsbo5UQ59AfWzQOqysOfgpxP3aW5SH6CdpO1CfvzaDmTFLvqqO/vM8IK2fMh1ne9im5ViIEvGKedufMPvaGYugIIicH1dBr4TJueDZYBmnr0/COX9ALjfC6SrgTkr3vzsbhCRK0v4dkxuEp39dh0jqmHm7OQNBbft0tZa/FchBEDS2gDV4awytFkvkef7ZeVLsYmgCMq+Et1VKWObuj/Mw7vFXJYFR+egqBWkk0pUXw5yM3A7yBnKfmmQC3jiPfVSH+Pgm1bHVUaPNNiKB0kDHZ5IxnfkxkjrfkfjIYFIr5zrhiYjHsZXidzEXBRhwYXsBon3dItb/C4WCLGHcGTMPbhvG0al3Y/Oydtz/moGkk3l9Uzt/+kwYhHxg0meTLMPSEF7MFCzk+huxjQpKuZqFcwqtyYGVegC+oCYyu37QsXYt5+Ix4f02CauTm6EF34Gk6AfA3nvUsh0E4F7cJ8XQkFTaj6Wsd9yZTx0QGrdw2F3j7XzdGukPFGVw5+EzSRJUgHo/JSinkkIDc6odI1dHckVIrw3DuRiWJOg2KShg90aIxn+j7cg6Uvt8Ap5XCox9zYv0LNNbP13g2P8vNXrNFjyvGB1x1K13NO8M/wkMDMdLffqyuMsGKo3ZoWGupE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GVJh3ZHnfma7/prZcdJ8s+fDKGcOu/mZlB0WQWocBDREHIA5F731RswOvvUe?=
 =?us-ascii?Q?o6IFD9QXcXN1NEfHd9lGVQwfsXTFoVDJK8hOX7Ifj8Jbf+HTNHoR1tq+JMLi?=
 =?us-ascii?Q?Zka5weABMEJuBc1jkmLLx5zfpKA+y8Ngln1OAqT0WNZCiqsZp8o91T3MV+bn?=
 =?us-ascii?Q?V7ZcNRLgpKx+Kme/RykXDm9WjCwwAWcSmhUt2S84EM0/kP94XZWrZ8EYiD8d?=
 =?us-ascii?Q?739auqse1rJ3C3SzLGCv5Cwf+hHEEDL+Ga6XWhFq0L0J79mAy/D7VqRheoJ2?=
 =?us-ascii?Q?0/3tb7Idlt/wlyqAZuWEGGEY2mOqcuEv6x8xg1O2goRlIAbUsjJFamKqXayD?=
 =?us-ascii?Q?YNfZ62v5WsQJaKUTEQDUrwIgK7CHJZxoZGYfX2pvCcgtS4UI/WW5uCfSJ0Da?=
 =?us-ascii?Q?ebQMODE/uiETIxY4BMR5jOkPdP3oxa7/HKeGCKQoiKDi5vkt9n//XaVO4JCe?=
 =?us-ascii?Q?LU6Y5fD/ZVGH3zBIo+wzLPapZVntppwEY7G/Zi+pxTpKMEUTvppInU8S9g2j?=
 =?us-ascii?Q?jpaCMLoFQscjdoNeGzhHVw8oajM6m5SLx6fEsp7PJAENZLjkU1eOopZMsRWu?=
 =?us-ascii?Q?XzKgx/7G4TjfTtsAuT1SFpynTe8+j1V24bFx5lWuqkS3webZdoeUT/wcDq4Y?=
 =?us-ascii?Q?2nwTmsBmnCWwWICUZyc+K1ZJyyz/lGopmvzbEscuYpPjFfL5OORLsDULb66K?=
 =?us-ascii?Q?gEOwJa4uZTPMAzXUhg+Mu1vLZZmqKndwEyPJqzd8QplF/eHt1/lCEW7RgKIp?=
 =?us-ascii?Q?gZqu3NF3F/wFux1EXZAoB55Tfg6W1ljcK6OQ3UsynCDMy13YLifM1bUzN3a9?=
 =?us-ascii?Q?l3/m3FGohPOO+nyJ1SozRkiWYo6PnXIf3DyCC9IhFsExZg00FramSu3m26M/?=
 =?us-ascii?Q?CwCZzrcnhtgKi3OZHMFGiQ784DlsfN+co436lRGdwG7Ts3Jqe9bxCQmncGrh?=
 =?us-ascii?Q?Cly/OVLyPinkltxIDpRWhXs+qBjKY+9lXxw8EbLblTUEs/OXOIhFoEl5cmIY?=
 =?us-ascii?Q?L/99B58JLo96ql8iXs8GOnfC1F8X/SThwZcoA5E2Hcno/x2S7b/rDdLFSTtx?=
 =?us-ascii?Q?JgFSC4TbumAiwQg4JyUHdlLNW2hjs2u5Qjpu5V8soULIrdCaZLL+cPgBD4jT?=
 =?us-ascii?Q?ByBAOlf6GPZtzR45mxD7gJO6zwfMvtnqSMeI9xPxZa09Lpr6hN3D6QcPgeH6?=
 =?us-ascii?Q?RB+tLVECZZf22G3j4uJmzUDoRv/UaxLCwb7tmOzRVgBfGV6Ch9eKC5LnjC/4?=
 =?us-ascii?Q?wKHiWck7EbLdhvmDkAjlGWdOMt5fZ8odL8G61SmURPBQKLiCZcNlW4oGGEvn?=
 =?us-ascii?Q?hMLQMpwhRLPhUKYBSCdKimDj7lFiqtIFQcVqqsk9tCy7b9WH0ewOXT3XhULH?=
 =?us-ascii?Q?SHh6UspN6/A/rIDRHYG1h+7ORIqvhupk8GsSSQ/pAx5P0fgOXt8UUOTBRHvw?=
 =?us-ascii?Q?up/GZjp33RIpiKWeWGRi99Kl4PKv3SBFBNRi8HxumCV3n/QHQA2BiAhN7sNp?=
 =?us-ascii?Q?2K4vCbt2AVIiqcGh7L1dFW8I1cLoNTjdPzWdaWx9Q7Y/rUJs1dP4kcFccsWA?=
 =?us-ascii?Q?bH5+fOPKZ2t2UG0XVgyNnN9D9xnlaBi2L+ASt/RkJO2JL7Pu2wANAt6VI2DL?=
 =?us-ascii?Q?Gdil3K37XR2HZovTQXUVgOYnDj8eVen64gAnnlVKzU6Z3ZdaP5GXCLFPsyY/?=
 =?us-ascii?Q?cnSYhBgIAlqrVMNgVc149LJ17k3uYNZZICmUn3aF0UiIrQuju1EOiJC8FPpU?=
 =?us-ascii?Q?wkMIUo3cVA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f5055d30-2f7f-4b7b-c664-08df4fa4311b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:11:12.8922
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: THbjtwgpg/YJoIhvP4/81nlKhipR62rb15xdR0O+jGure+vwoiJmuFvzOTs0fTBP9rBvfW0D4sngNeCyCB3yTEB+lbAKBJgtnT/jx5rWrYM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P189MB2535
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:11:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251714
Content-Type: text/plain; charset="utf-8"

dhcpcd.8 embeds ${libdir}, so the man page differs between multilib
variants and dhcpcd-doc conflicts with lib32-dhcpcd-doc.

Replace the patch with a sed in do_install that rewrites the path to
/usr/<libdir>. The installed man page is the same as with the patch.

Unlike a patch, a sed that stops matching fails silently, so a grep
check fails the build if any ${libdir} path is left in dhcpcd.8.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../dhcpcd/dhcpcd_10.5.3.bb                   |  8 +++-
 ...-conflict-error-when-enable-multilib.patch | 43 -------------------
 2 files changed, 7 insertions(+), 44 deletions(-)
 delete mode 100644 meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fi=
x-conflict-error-when-enable-multilib.patch

diff --git a/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb b/meta/recip=
es-connectivity/dhcpcd/dhcpcd_10.5.3.bb
index 7ff3bfd2fe..cbd63d38dd 100644
--- a/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb
+++ b/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb
@@ -14,7 +14,6 @@ SRC_URI =3D "git://github.com/NetworkConfiguration/dhcpcd=
;protocol=3Dhttps;branch=3Dma
            file://0001-20-resolv.conf-improve-the-sitation-of-working-with=
-.patch \
            file://dhcpcd.service \
            file://dhcpcd@.service \
-           file://0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.pa=
tch \
            "
=20
 SRCREV =3D "3d62ba74108e0c84d54c3c7b2b7d34ef7c86d321"
@@ -57,6 +56,13 @@ do_configure() {
 }
=20
 do_install:append () {
+    # avoid multilib conflict in dhcpcd.8
+    sed -i -e 's#^\.It Pa ${libdir}/dhcpcd/dev$#.It Pa /usr/<libdir>/dhcpc=
d/dev#' \
+        ${D}${mandir}/man8/dhcpcd.8
+    if grep -qF '${libdir}/' ${D}${mandir}/man8/dhcpcd.8; then
+        bbfatal "dhcpcd.8 still contains ${libdir}, update the sed above"
+    fi
+
     # install systemd unit files
     install -d ${D}${systemd_system_unitdir}
     install -m 0644 ${UNPACKDIR}/dhcpcd*.service ${D}${systemd_system_unit=
dir}
diff --git a/meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fix-confl=
ict-error-when-enable-multilib.patch b/meta/recipes-connectivity/dhcpcd/fil=
es/0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch
deleted file mode 100644
index 5ff772ff14..0000000000
--- a/meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fix-conflict-err=
or-when-enable-multilib.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From b5c1b4f2ecc0831c4ddb36dce09d86582e36a168 Mon Sep 17 00:00:00 2001
-From: Lei Maohui <leimaohui@fujitsu.com>
-Date: Fri, 10 Mar 2023 03:48:46 +0000
-Subject: [PATCH] dhcpcd.8: Fix conflict error when enable multilib.
-
-Error: Transaction test error:
- file /usr/share/man/man8/dhcpcd.8 conflicts between attempted
- installs of dhcpcd-doc-9.4.1-r0.cortexa57 and
- lib32-dhcpcd-doc-9.4.1-r0.armv7ahf_neon
-
-The differences between the two files are as follows:
-@@ -821,7 +821,7 @@
- If you always use the same options, put them here.
- .It Pa /usr/libexec/dhcpcd-run-hooks
- Bourne shell script that is run to configure or de-configure an interface=
.
--.It Pa /usr/lib64/dhcpcd/dev
-+.It Pa /usr/lib/dhcpcd/dev
- Linux
- .Pa /dev
- management modules.
-
-It is just a man file, there is no necessary to manage multiple
-versions.
-
-Upstream-Status: Inappropriate [oe specific]
-Signed-off-by: Lei Maohui <leimaohui@fujitsu.com>
----
- src/dhcpcd.8.in | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/dhcpcd.8.in b/src/dhcpcd.8.in
-index 26d37772..1b13dc4e 100644
---- a/src/dhcpcd.8.in
-+++ b/src/dhcpcd.8.in
-@@ -825,7 +825,7 @@ Configuration file for dhcpcd.
- If you always use the same options, put them here.
- .It Pa @SCRIPT@
- Bourne shell script that is run to configure or de-configure an interface=
.
--.It Pa @LIBDIR@/dhcpcd/dev
-+.It Pa /usr/<libdir>/dhcpcd/dev
- Linux
- .Pa /dev
- management modules.

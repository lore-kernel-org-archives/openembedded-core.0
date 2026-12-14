Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.19])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74254.1797252625934536547
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:50:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=vs1zUEE0;
 spf=pass (domain: est.tech, ip: 52.101.83.19, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b6jU/LGDYUoh4T8xVXF/ru9Cxe66if4HtJhWeMHiZ1RIg+ZNNnYSxBC+c6stF6YIrDnG2KkiH/QWt/zt/MIpPgZvON6NCqPsfGDFMqyAT3Uu/V/Ry1uE0J3yI5Q31bRXdZ9Qui6LKWJmpStn5TviIdq88L5Aem+plbMInSBSkDkrKAtg0tQfo026/6G+Vwh1mNQ0g4BBMmcif0xtQ75tXvrSC3f2uZhfUQMSpdkafWw6/+X5LL7zaxGM3tGFutQ0OaOn8uVDlCnRdEJKxxaLQf1YQkTOFepyQA7+BvqEdp71rYXv0ttVfe88V5bPx5jSDqZYmSf6XfGkPk/WaNfdVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dyKhDK3svFovhtJkfUcqDm3HOpz35tydxlJyhTtTBxQ=;
 b=J98FWh/gSbqs0QF4pkCk8wmKL3KbW4R7+3Vlxr6pSaKCBAvsBRtYCiRq+4IcRwAAuV04/6tY4YjufuQ2dLacpwNubH+KNzYDB4ikt11qntDCRPDo0dAIYPeOHSB02MvPMuHmghpp9fEHRe4xJrCrX+e44esmrP3gCIOw7BmdXetAXC5eRSHtUiGA7d1fdD1FtCgNbgGoB+hyHIuYcbsACxhn5ieXrvaKgqQmcm6v1TzukB5xgt9sY0B8wfSYBx6ibToIMS7Gx2P5s6NI9PG6PjefNTUadNjcDevEwQ8623xCUC5ymiRgosV7GGKNZdiV9USK20gcupBPHScXfxyPGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dyKhDK3svFovhtJkfUcqDm3HOpz35tydxlJyhTtTBxQ=;
 b=vs1zUEE09Th1TDoEWbFJm7Mu0IxdDpncHKz9hteTMny91UgyVJx843gTUxQxqwTHgeIhmDAJo/qOZ6qi4pnEImnSwmhkCrvoWFeu2f4a/gj+aPtKdZYIUzdA0Cz9ilT91FW8B10d2Ukwe+RIT86pROxYHw9STj9nVbLZUMaY5Alznka7nkSYGQqfr9HD4+CX9p3zxEqqsh8IQ5h8OVEw53Kip6EvO3hZf7tKrrR6/K5DGdZuym1m2Qf1S21iZDlyg4mhz4l3t+LtQlZHpUtwyH8UFZfdW+j45kmy/Aoi019e1glePxibkwHPSgMW4x6bSMmF1ClgcG8HyBV8kSqOLw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PA2P189MB2636.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:19 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:19 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 07/29] gstreamer1.0-plugins-bad: drop maybe-uninitialized warning patch
Date: Mon, 14 Dec 2026 13:48:57 +0100
Message-ID: <20261214124919.96271-8-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0046.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ac::20) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PA2P189MB2636:EE_
X-MS-PublicTrafficType: Email
client-request-id: 27e30985-8bb8-453a-92da-4edb825358d1
request-id: 67862783-27d1-475b-49ba-08df59e0b636
X-MS-Office365-Filtering-Correlation-Id: 67862783-27d1-475b-49ba-08df59e0b636
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|56012099006|22082099003|18002099003|12006099003|6133799003|10067099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 2KGZX5DcKRNhSepTgpLUQEwT/jSYU/bCg1jziVouq2npQbUNH6TPDu4aEfI9g3KcYreVs3iOTqn1p1CNCV5RPlz+uh+e42eyWlJYoBEkIfWi14EHAebrSTZOfjTIX3DPMZiy9dJpzV/T9bOdrCJX59R2+iLutzX71FciOXtEyRlgyI3W+a5ThcQnjxRxfRnb24+oVGJlWB5bHb6sp0Y5FT8V8Thml66tEg/tOjYBMh2pNwlakZaP5osqoTxO1tcby83v9pv/4+hVPi6wG+rIK/DPpXD+i8UCgAzl6J7jOnbx01v2h+n42F13E7XNS++baCcd8Y8OwQKpX6XXHrMRoT3+QlI/UTfByMHbbq4Z1J1FCX2kdvPAeb3XL3hcPO4higPagqpEEu51YTySRby39qIKFM+d7qKLPnZjj6qIDGjaxTNpZK1jHaGqPq4p+HGUK5Gq2C17J+ELP9TP6d2+gnv3KaF2KQkmrna2aT8dl1s2lRaxqR3yYsH4afQGdMp7khqzm4hCaUvo4RoEifysJCZUpMpGBJWZ1sBZa8eokRWjPARjXGyHytDPInSFYzNbU9c5NhvOqVW15W5V64l2VyiG1kwvUA1+nlaYEgp8z4I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(12006099003)(6133799003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?C7HP606SuXeoazVE4vBSuh6qQoDYGPOEMqRtygHafGj4FitC2lrn74JOBoTD?=
 =?us-ascii?Q?DB5lVi9oacDv4K+R9BMWRjU7xoElahulMMBB65fkebzmOctW7pz/tzT9zng8?=
 =?us-ascii?Q?ZD+mrd1bhhT6+1EY2Ry2a7htBNilVmaEftX+YBvXKs0OtbE+ZkKQFy/6G9y2?=
 =?us-ascii?Q?LAlNgLw0QVpHzymwxwbAa07J/udhcObyRROmys2zVM1Gp6J+tByKU2hhgLpH?=
 =?us-ascii?Q?vq7Q4P2ghTpNe9pj25IsMRhsgkVGaxwRq2k15BCuQ1z9oH/kHfZShgzB/B5c?=
 =?us-ascii?Q?AUgweoeuaNlJy8jYIKnkQuoM7z5XdZpUwFc1zT3ERf6QKwZpdw1P0rlVOwAI?=
 =?us-ascii?Q?k/arqIX0iMSYcWxBZh72MT/NAHfM9592ehhRjdIplltrejusFYS/G7hrHaBz?=
 =?us-ascii?Q?pu8dvA3bmn3CNDmvl4jsbY9OQPwRFBI3qwz6SnxRiThc2o/iIPVr46HnZ5Vw?=
 =?us-ascii?Q?MwFwipjrKavpI+5IfOtn62t0plKUo/L77wSzxRxKnv5qktu0fzXA1VztfGse?=
 =?us-ascii?Q?Hd1Ey6XSjWsCw92n9XujLM93NDt8DWUjzybb/ARhAGO0Qxy37QVhiiXi1Cze?=
 =?us-ascii?Q?O0Jcy3US+Gv1zTDEkEjvh+ptELbqUwcszIhpygDM0vvQvf7nrEbZ2216USrQ?=
 =?us-ascii?Q?xxr0eVMWOPoTxa8gUcA/W5Lo/nevNfaGSVYJcAkOK442O+XJmARhMdCk/PTb?=
 =?us-ascii?Q?Qm0y89+Xsp/dxvQfPGHh767cwhrDNSFPbcQaq/O+KU7qP/uw6CR88koZTXj9?=
 =?us-ascii?Q?ui+ZXnqJMxjHiOGjG67JhO9EVBJzMvgJ//sniIV8hyPCouv0ly0YZhF5ZedT?=
 =?us-ascii?Q?59XRCtWkugQvavnJS+88ylF4SJYubgNffXaxdtoqW0z8MelYOk48Sobb/s6S?=
 =?us-ascii?Q?LazsppvnQL3HlvqAKZsZiPVx5UQwGiDBP5caNIodMWyuQeSkNmquuKrqdeHH?=
 =?us-ascii?Q?9/5l0syqZbZ0Y6xerefI6rX5/MqXUGOYS9+UWyNNS74wiwfbE2mrRF3zcXoG?=
 =?us-ascii?Q?as9Dx0Xgpr565HhPnYq8+vtKZgGQB2p3NmSpS5XB0l9OqrL7K16HVXFOLw4g?=
 =?us-ascii?Q?8KRCK64NE9AeUqK+lNuNGMUCRHotih06BTKrqve5ZWGw7J5cT1TATNhvaT3z?=
 =?us-ascii?Q?Vz/qk9EUW1Gitf3FX5/uDRVYjYKVR3oWuuXRBfMS2eTNKlDCqp8DgCgDOkFS?=
 =?us-ascii?Q?L2HERA/a5lajQVd0o7v4PugDE5mLmx9vjMH8zxTpSiDeZYIJwVxRgbCft9bM?=
 =?us-ascii?Q?b4NNZC2LFOIF/Tpqr8ody594JZrTfcuPWO/anB6CuHZoy8gD+u3+o60EGnHE?=
 =?us-ascii?Q?wanlc+7KLYvdOlU4zOBdelkJt0efDYtegBxhnljrV94KQrXEX6ltJDFhLN/O?=
 =?us-ascii?Q?WM0kgCmR+QfzNlOocLcHpdbLBZwbSRjFcd3w7CsJoMfzUzXfSrNl+h4B6Cep?=
 =?us-ascii?Q?ze1ScQkaJxh5VP245obu0U/A+GX+kDFVwcQAA+zV7vZuKXaLj2rNf/fDj2uJ?=
 =?us-ascii?Q?Z0Hv88tUme3zMovzLpxZVl7j7GiWAFqWCejN8DtSztyz7WPJEllKhb/v3chf?=
 =?us-ascii?Q?L6Dfao9vFOUz1BkEeh3deiI1CoeGkkgZv6903H7fHW9YIBLmxGGiSmip5z/m?=
 =?us-ascii?Q?bfZhbdLiLbqsleVG/cZ0/HGn+qcuMgE93zdFz7JaB2ERogdQbWt3cmjOPHc7?=
 =?us-ascii?Q?JvcCunoyy/tzKrg2yHvOA/7x7CwqIsKkSNOzpDJm09ZP8wqFLaWdXpaky9/s?=
 =?us-ascii?Q?kb8m04sx8Q=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 67862783-27d1-475b-49ba-08df59e0b636
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:37.6385
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QXSA5+xD9lqbJbHxyU8ji60pgFNKbV1fbRwwHYWYXLoyosIzHWCwS55Msav/txxFDpRwvZxI5bA4bt/yDfHx2YjgioaJ0C2RfZ6NwG2WVqk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2P189MB2636
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:50:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252774
Content-Type: text/plain; charset="utf-8"

patch was originally added to silence warning reported by GCC 5 and 6 at -O=
s.
GCC 16.2 no longer reports it at -O2 or -Os, so patch can be dropped.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...ialized-warnings-when-compiling-with.patch | 25 -------------------
 .../gstreamer1.0-plugins-bad_1.28.9.bb        |  1 -
 2 files changed, 26 deletions(-)
 delete mode 100644 meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-=
bad/0001-fix-maybe-uninitialized-warnings-when-compiling-with.patch

diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad/000=
1-fix-maybe-uninitialized-warnings-when-compiling-with.patch b/meta/recipes=
-multimedia/gstreamer/gstreamer1.0-plugins-bad/0001-fix-maybe-uninitialized=
-warnings-when-compiling-with.patch
deleted file mode 100644
index 8d794995e97..00000000000
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad/0001-fix-m=
aybe-uninitialized-warnings-when-compiling-with.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 47361b23b7e1add34cd53993654c686b332768a4 Mon Sep 17 00:00:00 2001
-From: Andre McCurdy <armccurdy@gmail.com>
-Date: Tue, 26 Jan 2016 15:16:01 -0800
-Subject: [PATCH] fix maybe-uninitialized warnings when compiling with -Os
-
-Upstream-Status: Pending
-
-Signed-off-by: Andre McCurdy <armccurdy@gmail.com>
----
- gst-libs/gst/codecparsers/gstvc1parser.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/gst-libs/gst/codecparsers/gstvc1parser.c b/gst-libs/gst/codec=
parsers/gstvc1parser.c
-index 30f5818..764dca3 100644
---- a/gst-libs/gst/codecparsers/gstvc1parser.c
-+++ b/gst-libs/gst/codecparsers/gstvc1parser.c
-@@ -1746,7 +1746,7 @@ gst_vc1_parse_sequence_layer (const guint8 * data, g=
size size,
-     GstVC1SeqLayer * seqlayer)
- {
-   guint32 tmp;
--  guint8 tmp8;
-+  guint8 tmp8 =3D 0;
-   guint8 structA[8] =3D { 0, };
-   guint8 structB[12] =3D { 0, };
-   GstBitReader br;
diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_1.2=
8.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_1.28.9.=
bb
index 7b4873675d8..4734ffcfe1a 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-bad_1.28.9.bb
@@ -6,7 +6,6 @@ HOMEPAGE =3D "https://gstreamer.freedesktop.org/"
 BUGTRACKER =3D "https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-=
/issues"
=20
 SRC_URI =3D "https://gstreamer.freedesktop.org/src/gst-plugins-bad/gst-plu=
gins-bad-${PV}.tar.xz \
-           file://0001-fix-maybe-uninitialized-warnings-when-compiling-wit=
h.patch \
            file://0002-avoid-including-sys-poll.h-directly.patch \
            file://0004-opencv-resolve-missing-opencv-data-dir-in-yocto-bui=
l.patch \
            file://0005-wayland-handle-padded-buffers-in-wl_shm-buffer-crea=
t.patch \

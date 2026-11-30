Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.1])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31284.1796042326528370855
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 04:38:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=EaQQBtEU;
 spf=pass (domain: est.tech, ip: 40.107.159.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dG9FIlXHU/LntnJETLyDAMTq/FKk2aFcdJ8vzgRl7XC80leFj3DZw4hbD+FIOc+MHDGcfPZBOaCJV71Y/1VRD1iYURdyYrV+wABdP572eHOKAGlKn0USLBLYi+6PpO048Ip4NtddjgBMOHPT7t9BcjLbsrbT5JjlCaXarf7ROlqQxYNrDmdbLgfgrzFnr7A7+HgpQYnG+m12bejvhHSm0gApH/Yfy9OoLGLTkETo2Z/zgi8/zUMqXEPOvAsaRbyzW8a7/Ggzjq4mpn9PJQf92260SZmWJ+jLTumeV3rBt8gyiuCWFQ8c8QaX62o/4R/FPqCvSO6xEvyDoAWBglf1FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q0v+rowk/sEeHMbta2tt7nYpbQkKJLd84Kg5gqrRvVw=;
 b=yiubq8uJ0HiibGnfP1BB4VBiof/2xq57KtUQV4voqvhqutlwhylTDLwLmlBIuOYYiIj8M5KJKIw4eLzwMru7h5knlw5sX96AIP2y0ICXEKp7I4dxUzWxOdXKCgdbFRrLir0kvK6i7BCMFqpZhVy5LpFz4cwBC8kqwe4wnRO37GIbK9iusKa2GG0nyCKxv6Igsd2nkPzJqSDqwuUPjdKPoWlIqw2BINmQlSTpzQJx7VODQAAWj7BwGIpnftDQh3TxeuQIN11COqObsRBTNy6MGWQcKG7n5cbVAOFngn6FvMJUUwvqtvVSC2Nhea3vD6hK0slYKJe13QqymZFOvf/hqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q0v+rowk/sEeHMbta2tt7nYpbQkKJLd84Kg5gqrRvVw=;
 b=EaQQBtEUMzJ5D8oeJeLTolPhKjK9xy3d/DB1aVzzDzJbVNOrnMtlmb7tJ3ONmIKU63Nv6IlIC0ubT0WIP7wH/7BXrmyI+FLiLYqM+txdkfnlz40/gINUFzHR6SvTkzMLzxDb4Mwx7qGSCK4qTcfnlgp8rwaeoy6oNpX5u0sdCUYOvGZNiq2EF0MGhInsp2v2cbTVI+/CjC7LO2NWoLL5Q+nXXBupksiwFEiaTvTz4jR7J39JTWTJXRVaZceHG8Zno5J4Ooj4uGweMx0gIM328yTmafXrZhi7HHltHXHB6f+sfZLQyzIxgjTiQe20be/uKs4z8VJR6alkGIJcBC6qnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB8P189MB0809.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:122::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:38:42 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:38:42 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/5] fribidi: upgrade 1.0.17 -> 1.0.18
Date: Mon, 30 Nov 2026 13:38:34 +0100
Message-ID: <20261130123838.40497-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
References: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP195CA0029.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB8P189MB0809:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bae9be0-b6c9-4a35-2dae-08df4edede28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: mh7hpOm2v5fagIp3X76FUfCLCtDAE62gRlZy6nEg0CRFl1LWMWSStX7JlJLVZDqB1PmPPM0Qj1B98Gj7q5xzkv6nwARLB1wHEBXd3GICkjMqG3aguNKbvaXBNfqXcrzY8A91h7fdllZXGuT7ERgVRD9Y64+f8XSE0jk3AFj590lE4MrKhqXCQH+kwEhjiEDq6L5mZJA6XotXijlQQyapgDLK+X5P1LO3OEi67vvMXreE0GAkEfFAxSFhYiIIXRr+PCY74t1Fb7n94iO4FT/UU0l/Rdenr0SAgrRxtZP28qtvBHwGPaMp2oSea71LjMSPbSrwsipRGUZoa0gkS1FUsa0vqVUCeLxr6wNAm7IZCPzYpd0M5ViamU4i2hUwE56l7oN6cXYKVLPx2BT4MXJwr5JtgvpVzFb8N+Y6kwlcZy7SDvPCUEapy6Gu764uJZDazIStjr1Kvencmp9UbC5JCAiHRdVO1zx2sgHtxEr2b3wshy6RIVHMc4V8tyFweHDd+WHO+WoJxjPKw/d6UlvLGb4g10h65n12RrWS3eLfR5G+wIOs4UCPnZ/Veoe9dj5tXwBihbWs8hEzb+BAt3pXMbVim1EeHm2u7dEDLa6RpdN4Wuje8nyPknHXUc9CnMCecljBEbGdF53gIJC82ZepOkkjXQwIgDrOD8nEC2mFerg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3KsP+llX75t5H/AN6ayu2Qq04r3HZjpMecPGawx0uSpISlTiOjGJHa9uJau8?=
 =?us-ascii?Q?h7fUW+tpfax5u5UPXH20GapX4HKIjRgWNtzhZUurf/NvT78iFBobQo775tGy?=
 =?us-ascii?Q?5Yb5ahYup5AYQrlI8D0ldSIhUuYEs7HAu1hfZammznbj//u+NI/k97OUM8Yr?=
 =?us-ascii?Q?xxm6MMb0U+x4aNHDX5fGNMXPUsjf12n8Gjf6fKVjzGGjnr1mvSbqIpk4n/gt?=
 =?us-ascii?Q?oCZ6SrFnIhi0vgTx7DcWfroshdTTxPx8IDE5VQEE/GwWD2uKLp1owbwwDiCu?=
 =?us-ascii?Q?qjEniN6biURNuoq0JJXYulN67iYqnMdKW9aAJf4J6fNAEYkYpIPGccTRTfrV?=
 =?us-ascii?Q?y4aKxbNYBU7mxeuTTMKXC86UQqd6qcSSqbEVmRh7NW3iAW6vFZHR+0e2hKgy?=
 =?us-ascii?Q?zwhtmHSoT8zZUibinunKRlPufxignMlA7ZPUcfHeYT+3vR3rEmcwO9BHqNEN?=
 =?us-ascii?Q?VOJBP5AI/zc/AqWDj/866VKF+Ej1OyRwvRmr988rQkBTXEvDPRh86KnNo82c?=
 =?us-ascii?Q?NUDv8VeR9d0dSSF08QKLht7d4v7+JbR35g9mqY/Y+SDIHDKP8TQYGM0Kg9L1?=
 =?us-ascii?Q?FrmJVzTmSiGFniEQIjgqAPtf/BnoSV04+Wr2GOgle/dYzFaf2hx7C45BCOkZ?=
 =?us-ascii?Q?6xtJ3zjRUBciarxWSlZoXPjNM+bv/435L40mydRq10Q8Y/BCDrBwrI0379ua?=
 =?us-ascii?Q?dV/VgiM1ilCzle48CzClPYFJyuvz2DByuIy38By7B0/PWgLbROrjhXFsnSr2?=
 =?us-ascii?Q?uHNuFnmXenPHtMz9SeQrPeayAp//HPaIlJOlDd6CemIbTQCiXt0v2aZAnb3e?=
 =?us-ascii?Q?b2dkSiScaC8gvAJIPKoeAjwMtdXp3LiG9qG5TBMHUbHFCB4uB+9suV+M06jw?=
 =?us-ascii?Q?KQJA2gkGg1j0vqhKai4nbac0nAtoZ2UA0XR92Ryg8imn5AHXZbJGBBx0Bm65?=
 =?us-ascii?Q?pYMn0kPxM9O5E9tKfh4WpIs00tpDMAOnl+AQjoet5GlrPkZyKdpZCA0AN8cH?=
 =?us-ascii?Q?ucVcYqS9Yn0FEp8TpyEuRJI9Hd6hnbi2/M68Pl5zd3ZifR+I6m17DHXtv7OO?=
 =?us-ascii?Q?GfZoITfrvizdI2FYff41ISyTvoSvOnM1/oxtaBe/9QBfc99+n3RtWg3KabnK?=
 =?us-ascii?Q?6LQo/uQg8QVnuGgP5ubSLfUE6tJ720OX+zVyhRqNofpkZBzo8BGomCL85TrU?=
 =?us-ascii?Q?0ZKCkwSoBPs0kUbcMywskRCH+tMyJMptD8++adUYWLugF0gezwFYnQxH8LAI?=
 =?us-ascii?Q?l0ym/0MFcA3GHI9G0zxDjWxuS3aYpJg0/Qf+Go0XlVdYOvXhoyNi7nTddjMt?=
 =?us-ascii?Q?xMHH+clHDTql1S+x6b7Hk3gXaHVSTjIfZJa2oG8V33cTvkZrezRRhi5PjO7Z?=
 =?us-ascii?Q?5GzNnW/sFqUfJ/cmMtNouSwVieGAE6GsxbsyJuIZi1PmvyYnKx1xVwxlQl1D?=
 =?us-ascii?Q?mskRsFy5T13AJrrDn0kN4vkE4+yLs6EWTk/NxJ9kPUOWQX3MHRDM+3ZiggEy?=
 =?us-ascii?Q?mQKX2hKftZByFv7wwhhnyIeUffuuYQEBgn1uvdRa2sbiQ2doC0RrFzTh/9G5?=
 =?us-ascii?Q?ZN9oPZfx9okmVj+ztqWJqn6zlShoQOHkeXfjV2G4zdRAurViTiyYpbNzyJH8?=
 =?us-ascii?Q?RrcPoMGbovTrAQFh4RzfoYdR6Hpow9QhRVwQ2FMmp9IpQHSfEgdFciStmFDL?=
 =?us-ascii?Q?s2mvoE5RvkXLtFd68/6fuJh3sNl9Tb5I+Z5ffBdGbeC5eFjGq73+tF4y0c6r?=
 =?us-ascii?Q?E760F7gG2A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bae9be0-b6c9-4a35-2dae-08df4edede28
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:38:42.8323
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Syqf0hkJjkhS5lX0VTA05CI9R7T1doJb07FKEcXez9DI/VLADzEN3hS/PZmbVvl7HovEGfjowivEx8LYYH2b1+uUMhHE7/5s7aBEYtLL4sw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0809
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 12:38:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251591
Content-Type: text/plain; charset="utf-8"

ReleaseNotes: https://github.com/fribidi/fribidi/releases/tag/v1.0.18

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../fribidi/{fribidi_1.0.17.bb =3D> fribidi_1.0.18.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/fribidi/{fribidi_1.0.17.bb =3D> fribidi_1.0.18=
.bb} (89%)

diff --git a/meta/recipes-support/fribidi/fribidi_1.0.17.bb b/meta/recipes-=
support/fribidi/fribidi_1.0.18.bb
similarity index 89%
rename from meta/recipes-support/fribidi/fribidi_1.0.17.bb
rename to meta/recipes-support/fribidi/fribidi_1.0.18.bb
index 427f6dd760..02d5154627 100644
--- a/meta/recipes-support/fribidi/fribidi_1.0.17.bb
+++ b/meta/recipes-support/fribidi/fribidi_1.0.18.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D4bf661c1e3793e=
55c8d1051bc5e0ae21"
=20
 SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/${BP}.tar.xz \
            "
-SRC_URI[sha256sum] =3D "6949dcde27d41cebad1fd741fcafc36d55a1020d2d872d4a6e=
b3914caabbada2"
+SRC_URI[sha256sum] =3D "1de5e8073d035388b71d0b2d452b1da1f8caeea8a7702997b4=
01fe1b6250727f"
=20
 inherit meson lib_package pkgconfig github-releases
=20

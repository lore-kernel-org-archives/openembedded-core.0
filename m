Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.69])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33663.1796209430878976038
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 03:03:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=RTDLrlmf;
 spf=pass (domain: est.tech, ip: 52.101.65.69, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ptdDf4ZtSSr5g9BXgIgET5swcsJKx7eG4Y65VeStlaEXjVTNqtAwW4I8SjDE9S95a3TZYog0GXKfP9Ke3qKGc1SfR/rqyUZ5qdwf2AhRRfhmhZ+Rlf9St38Hrfr10jNh53cw5zjlixKdhZKQ16MDglXHa8G6NCEaYS/W0uXU7qCrzBK5H5D/cI1JLmATHh10sRDJNjKTEJYljJfo6BKa9nSIhMdtA41tRDlWR5yu50FVmCaEz9kZRWqV0cDMzkRGJJsOs0LX5vc96nd9WKeH3HBUY1iPLtWGZg2hM5b9Nr3Uq4v8FCBhoqSFwdWUoEY1LcYg131iJUFkPvYdZQnEtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BEZIG5f+HpN6B66Zc18ZdlFi1N3AAt8aDmOtMorODyc=;
 b=c/WQ3GI2o7gfZv66su+MAvlZekB7ncti1LQm/uSrsEqymFyJpve36bD8eMWqyxbB0vCFPuXTvuqXSHUvEkfIBcwzi3NoqwwG6ga+70b0R7jrDjbHzPOQPpuoew5+Y1XObFo6awM827Ec+MSwI6Xtc4c7LOiiz7M1LNjyu9ba4Qij4auZPeJ2sBna4CaAXN68BFhIVyvPTtWwfzBKO7a1bvNwn6RRAnAohem5SmHkU/gNd9ibp75qm9ajz3hONJEcteeKw8+0TQ8fGYCVv4Edr9/blOV3r8TTN4WnJhE7PWasNg56SHgWgDvteD55dUeq2H1GS9elOMdxrKtfRbRpTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BEZIG5f+HpN6B66Zc18ZdlFi1N3AAt8aDmOtMorODyc=;
 b=RTDLrlmf3fDmEwqfQ0RHPB4OQ5y6ZAgsiqLtmqQwjc8ExousLHMMObjCpMCBqSAeJW+R2gkvnSyQJA42rf3aVmVMMfby4kgYuhtnv22b4lPLHrMzcZXeUIYADcAdajoFLTVBYbsWPMPreeIVS0m71m/H92+U5zrEk1CXH5QvyT9qBcOTscprgVmvDARHixa1W8bEsy08cLiaAWTRtSdB5HTq5tpTBn8Da20JvdwznQODxAyXnr9Xj+JE47heW1aSbuVfuPCYsBhBCYbJTZLPjgbhKrVZgCh+Y11wP4j+ynqJLDZbv4vrEeIt1zPZQZAzN+51euW4/IB0zU4g4lt+JQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB9P189MB3140.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:5e7::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 11:03:43 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:03:43 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/3] wpa-supplicant: upgrade 2.12 -> 2.12.1
Date: Wed,  2 Dec 2026 12:03:37 +0100
Message-ID: <20261202110337.65021-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261202110337.65021-1-jaipaul.cheernam@est.tech>
References: <20261202110337.65021-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO3P265CA0030.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:387::12) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB9P189MB3140:EE_
X-MS-Office365-Filtering-Correlation-Id: 54a62b31-1f68-48ca-2d2f-08df5063ee01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|6133799003|12006099003|261009223027099003|18002099003|22082099003|56012099006|261022075727099003|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261021121427099003|10067099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 5WdYO8TeEmfEYCMHPFs3AoLYP4ImzkJxtzJQNv9+qKh1BpT+0UDPhSEp8JeKMvSlhZGoDBuNJU/S3av/d7qA+h2CgPLmotSxfd+bZ0oUlqgv0gM4diW4P2oyyJHkCTCgs+F2fxc/MVuFt7j7A8thR00Cip50E7aNSujGWqo0vPjtvX2mwAxrGHMOuBH0ZVV3z3x/6aPoerWZs5nrV/g86j0L2CMdHtGWc0QYdkRY5FKXYN18tXc6Hf1Kg9nLopLMWeeQGUShva8ygD9C5fyMrVyib/va2acA6a4P+KkAIwJdxktN7blfmGo4Dt7NWcemTnbYd4eGRnMqQUBWgSOS/NR2hg8IbhSc8RDAD9TGEbK9cjKJqSvqjay4hUjZ3zM9BtNfwUdIaYaKJfLcDM0RaRQeWg7ZoSuuWhpCm3w77hLmL0oA2Rnpzp0xVjVB0C4kxZtL2UgsJ2JBkQWyLqJHrlB1JZ8CAyzPDWeZ6UQqKX9R8lA462Gu/A20cWFRLjfoWTsfCXfd2y+uQtusO3UDAanM54+9x/kHzu5OhUCdSncN7IQcajZEcZHvRLNqJX2VKy4rhfxtOTJTUfmGQgqgUrdiSmo8BpOyekDMm89923nu82o9DbnAS8csuZ51OxU2
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(6133799003)(12006099003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022075727099003)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261021121427099003)(10067099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YVURuuj+4Tl6espsuVBKkVdciO9m1Y9LvemY3BZIjiBfC7VobxGdCw59KI7R?=
 =?us-ascii?Q?6GmFI9mchcL60JA4RlgLW3CwMlfIhqSK03bGKkQjWuTWvAU+8wSW6hxj6OtY?=
 =?us-ascii?Q?v8+yYR+Km617HZg5kqcsx1Qp/yO2MS7ilfEEuFAnvRVcZ7sPapRaET+ZhTXK?=
 =?us-ascii?Q?po4Lu2x++Ni33gdaSKBRbME1L3uDsFw+2Oop6g8zabgXucUfGccJNNSyUw6b?=
 =?us-ascii?Q?G4xDnN/ieorlz2Nq2qvHwB2ioIi/3o8JnDxWGNDzikNzyF3Gn1NQ8gyvts4R?=
 =?us-ascii?Q?zvSEp32XxZB8+6FmWcePwTzInAy2cFrTDP+Ult0pGWXlun/6IXJPOB8bCEFH?=
 =?us-ascii?Q?T1PxR3pyb9wTyDlNrjpoAUSXazGjAd1woM6PMteQ3i86m02opDVFZJbcT1jv?=
 =?us-ascii?Q?TZf+ftF/cn9G7riQzuvAJAHkiGybjloNguU8sSiUZyX4agouDC/yc5tQcShU?=
 =?us-ascii?Q?wweiFWgHQxFZ+dbzk4/KHh5bB4RdEijraogoHtY0SkLG8ln5YQVP2auQRv42?=
 =?us-ascii?Q?AK0+s/15dwaUEgD+DMoxc27D1pGSF/Vp7zGx4BkuJyU4pAmwJAHqRZeONlbk?=
 =?us-ascii?Q?Ch76XWzz/vkeVLZhwrpOBckuNolZub0l0/oCrM3E6i4ZFmEHEzKgUlA5nKxU?=
 =?us-ascii?Q?UPRsEcNVJ5TszC/zSx4vkRU/Xd/pvXQggE+8hoMsO+NxKDg2+SGLdR2Pz9GV?=
 =?us-ascii?Q?TvmwZiTPQ8uVJe2rkTvbaY35NhBc0LAeOUGFzyzjXm+uH03nF9oQsVKSM7A3?=
 =?us-ascii?Q?m5DLMKX+0Ske4uQinR/pIycT30SRNLXuod2HDz0agE9gCmPbMQ9kq0p/Gj83?=
 =?us-ascii?Q?S06wVSPd9Pbs2A9YX4Imsw3uX5mybhFcBswnGt2MlcXT01rU7IdTzTkDgHy/?=
 =?us-ascii?Q?OR2pTn2Kq2uTewxSgQMFBpL5/EZYWqcYUe2L7cI2CLaBYubP2m6axKeSYC9U?=
 =?us-ascii?Q?1GYeeczH6QroT7x65YVoVjQ4UOMGgiQkv1HvG97O+eauw4XpXsdDFGkHfyUN?=
 =?us-ascii?Q?IBItHOJSolVkdpyaG1KfP2r/lAA0pQ1+NfXVutpieLtaYHVAvniMgjULXfp1?=
 =?us-ascii?Q?7H9jihtumy38TGB4GbWE4Buua9AZrgQPKHxz9gHN4PUVGKqvnez+q+dDMoK3?=
 =?us-ascii?Q?2x1SwXAYjsb/U3yd8xIGwl7SvXYDvAXYhhFdXmdCZsyB6LFMFb4QBib7O9v+?=
 =?us-ascii?Q?vszMyH9WsWfX/ctbmCJo072BOEuXJsF9p2lD+FUp2PnZ+MqJnnxYOe/n0iE5?=
 =?us-ascii?Q?es3nqToZUtqtu46OqCCk2tix6gJPlQ+X5oYfIzyYxw8zhXhn6OPU+ezbM+sg?=
 =?us-ascii?Q?OTR/GghfeSMw0CzjjgMfdc+givLD3ZlRW+yA0jysTbUEkCxYpZrjWxM7esMR?=
 =?us-ascii?Q?OAtn0l00ts6EsvaRvUjrZRlWZIEwzrmwy2FW+PTSIPICnc++c/V6FDw4z+De?=
 =?us-ascii?Q?ojkvGXfwErNLw7xNZXDU46voV3Az/W2xfog4O31KCJPG93NJN0oDqZ9L8e14?=
 =?us-ascii?Q?lcTgVP7/DQloCU/TiSuaxtHlpsKanIagWj4EiChmtBGdk1a/RBOBP1DGH7mj?=
 =?us-ascii?Q?WdFT5r3xxXVuEmfeg2ttCIZYSatIIskwVZjlaVmRBq/hO4KtGzwWX/SRosqj?=
 =?us-ascii?Q?7ll8XBvMup8U5LsP/N+IsrI8oghXEUZkbhC0m9zOwZTrEyF6lszQepnLJELS?=
 =?us-ascii?Q?2dxJx0kvUtWthbvCE9lyxrIgaE/alIZ6/4qTl4OAHLtOjwG47PzfsVArCONL?=
 =?us-ascii?Q?g0Y5Lh7ylg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 54a62b31-1f68-48ca-2d2f-08df5063ee01
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:03:43.7443
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: isIwgrMIuApR/suuz8SVhQ6IWZKDn8/3pAkz7RCUCtNU2ikCAa/ngc7OGTrybocJpRrxMOfvx5tJ3Zn5jMBqzOZ+efLsICPLxBNESxr8mvw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P189MB3140
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:04:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251814
Content-Type: text/plain; charset="utf-8"

2026-12-02 - v2.12.1
	* fix issues in SAE processing that could result in process
	  termination or use of freed memory and double freeing a heap
	  allocation
	* fix beacon reporting to avoid cases that could result in an
	  infinite loop or unbounded memory consumption
	* EAP-TTLS: fix bounds checking for AVPs to avoid reading beyond the
	  end of a buffer, fix a potential double free on unexpected
	  EAP-Message AVPs
	* fix parsing of group keys in WNM sleep mode exit
	* restrict access and allowed locations for writing configuration
	  files (see the new -x command line argument); this applies to both
	  the main wpa_supplicant configuration file and EAP-FAST PAC file
	* fix processing of P2PS ASP service queries to avoid reading beyond
	  then end of a buffer
	* fix SAE-PK KEK derivation for groups 20 and 21
	* fix DPP PKEX processing to not read beyond the buffer
	* fix cases where an unexpected DPP message could result in process
	  termination in AP/P2P GO mode
	* use the newer wolfSSL API for EAP-FAST ticket handling
	* fix Wi-Fi Direct R2 use of PMKSA caches to avoid a sequence that
	  could result in accessing out-of-bounds memory
	* fix DPP-over-TCP cases that could result in using freed memory or
	  dereferencing a NULL pointer
	* fix a potential NULL pointer deferencing in PASN with unexpected
	  wrapped FILS data contents
	* fix Session-Identifier derivation for EAP-SAKE
	* various other security improvements and hardening, and general fixes

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../{wpa-supplicant_2.12.bb =3D> wpa-supplicant_2.12.1.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/wpa-supplicant/{wpa-supplicant_2.12.bb =
=3D> wpa-supplicant_2.12.1.bb} (98%)

diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.b=
b b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
similarity index 98%
rename from meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
rename to meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
index 516699df46..0692258a1c 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
@@ -15,7 +15,7 @@ SRC_URI =3D "http://w1.fi/releases/wpa_supplicant-${PV}.t=
ar.gz \
            file://wpa_supplicant.conf-sane \
            file://99_wpa_supplicant \
            "
-SRC_URI[sha256sum] =3D "08e23937e16d0155e55cab2b51f51fbe10d80a1aa91c4e1544=
2645059b737ef6"
+SRC_URI[sha256sum] =3D "0685fa6cdc89e22e0c90d94f6ae90b12c8f52dbfc41178d613=
36950e3c8d23da"
=20
 S =3D "${UNPACKDIR}/wpa_supplicant-${PV}"
=20

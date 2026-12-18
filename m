Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10554.1797600614348199418
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:30:14 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=B7zha7bK;
 spf=pass (domain: est.tech, ip: 52.101.70.49, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lk09/CG0kQwBhTB12v77oIqwTJM2tbCxSjecgwXA/nR78cRaU6HhVXeJlJWgXmJu9Rr7I+Ly21+zJXEwwQCVIPc30nvMalR/Aua/WpAwXtCEILtSSO4d0ozvFP5lwlCoqrywxE1KfJjvX/4BNU3nmQ8cm3NoFav+YA3tbJyqZVkL7Y+KsBI2AMsQ2g8jnaD6IjSvQV9iIRCVsUnMjBGSqoy+Np+4Wlfzffet1aXGssUS/GNcBS0e+HHYh787olr+SewhDKfreUbMlrMjmndOhUgccDSqoUrUXSNgbAjLu7bFXVhMhNbTqmKg7d8EVchJwxQecxK7/dwEEYYjJT2Zqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/DD24XwV7Q1+6IP+WS/Nv/jRkR0rjz1HCeGWFDyDi40=;
 b=ysiL9TM2i0eF92Upct01MjUvgawrTOrnp3dKYl13JN97eLVjqE2QxuWB2exIEbQp1Cv8TeTM4fJ/Y15YrCS2sQhPRsnO0+migiZVUJT4JgYY9wFo/oVJxmA+OP1OMG59vKxyFJtrFzPcv8VQRA8HrMWiVfP69oS1sqpV76tZRbmfKNq3aAWO09Joqj93JRYXDHQ2FN0aM9oWWEQyAMmOzQSsX38QDO4fnFMsyl08T7qnzVZupFN73TuBwcvHh83eTh4Wp43jmsUCOcF0kyyDL8X8ejhzPGhiefZneo8r/okXWFGwqOo5PvMvHS7/l+Lq8+VqhffI3AB3mT+mFCBsBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/DD24XwV7Q1+6IP+WS/Nv/jRkR0rjz1HCeGWFDyDi40=;
 b=B7zha7bKMo7wl8gWucPYV7Y+DfVris7+lPc3VU71qdTFbbJ/TtVScM7dwukJmFYAA6yU6EfZXoSEZqLgUajCZMm+a+JZMs/im63uMlLIDDKIe08tEgwKfKEwRtWxJCuhtml2p3T7Kw2u6s4zf0j6jbjnYG/lk8mmcz/I/+KaaaCnd+WE917wzD9BbZhLqAFdbgOwQBO0/ZRL6ZKoms5cK3KJQq+hUKlJ7MraSgEm3538UpnQuAnlgRKNbQlPBaUVNsJ1h162pqcvAGT1DRXvwHSTkOjIoQNB45yOgXA1ay+Y8IDDA6KcN7snQOxQ8fvf6076Za6MKt2Y892Gb9NxDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2227.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 13:30:09 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 13:30:09 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [wrynose][PATCH 1/2] apr-util: inherit upstream-stable-release-point
Date: Fri, 18 Dec 2026 14:30:05 +0100
Message-ID: <20261218133006.56253-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218133006.56253-1-jaipaul.cheernam@est.tech>
References: <20261218133006.56253-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO6P265CA0025.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ff::18) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2227:EE_
X-MS-PublicTrafficType: Email
client-request-id: c8178797-de95-47a5-860d-a5fbb33d5faa
request-id: 0bdad543-95e5-4100-68cc-08df5d0b098d
X-MS-Office365-Filtering-Correlation-Id: 0bdad543-95e5-4100-68cc-08df5d0b098d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: gM8I1L+lglGnfdjvf4L9RY4tTh6f6mijEkk+WGzWpIgYbYNCGcrtLio1hCmjF6G2KKxnYHeI2laWL4HdxMFtKghUp42UxopaAtMWA6ftpqsusXgYLjiezO3aTjulucowckmT7IxrwXYl9aX1+BKXOy46c/IowQDaXAXBo8jlRBC4RiD4LNibOPWBO7CbQNmY2etjZKCTDDy9yCF0Y6jtOo8ZCZOOXf3A6sYSkILkPsccsFrNovArf9ms/R5POc1cR3dS8zTHrCgWIkunVEVij8+rsGHh4/SIRmuo90Q8JfddG1Q1VdmanTItEAp1og2uTi5v6DmOkIVcOkNPCkNCvTZ0ptu2WCLMtkwVyCj8vQWedQT46PVcneupVPLNIUhPiZe3kP8qavfastZFWbopPpi8NonF2N7DgwTHJcyUKfRz1G6WcsH1eC04YLmfjnETQdHV2xLvVOXG9apji3SvxGZ2bv4QznzxmJ2J7ffdnDdERAWSKTtOR/EdIM2nKEq3MXnjYoc0EIDQyI23h0u4URPX8rZgM6dAe6DZgGAOVAp8TgkbwJZ3MwluLGlzpFiz+hiXcdXoeuQaH2KGPF+kvHGfRu3iHXJVpVixBx8nl0PS+j1VqLKOE+oFluV/n1L7OUQbxD4OUy7Lf+aey01ctGFLPOFg7imI9GKYq7/ltl0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FDktWXyxCRqw6lj0NJSFxhDEh2tSZX1x/hbdOMtQc5eyqBoEjNfVKjcWhv/O?=
 =?us-ascii?Q?PfVlq7aM7aJlenHe03Toxq7qpeKeo9aN8c3ayfY4qZshQp5F3RJNBhrPfdeG?=
 =?us-ascii?Q?8SJwj4CU/kRrjxz7D8eEYhQ+0Z/5FyAc02p28Cs7JpHwnC5tcPp/TUTu6FZe?=
 =?us-ascii?Q?E9smh+MOvUpOLWTbf+QY6E4SFM0cQE/3HhxcOlEYqd8/+CdS31Ug7jifOKEi?=
 =?us-ascii?Q?ypma6pmA8AVlWu7MIOXPiwjavX1+1uksOXtGUwMUSN4klG0/WmEVLhrcODhC?=
 =?us-ascii?Q?LTIP3ag5t9yJZyNxbv57TDQI6NhJwDCmGmRxBRAJBhwESsxE+oKVgJgzcwrc?=
 =?us-ascii?Q?uXajZ8wjoUpzkUGCIp7Ik9WyZELxINebMYRchn8iAQIjdYKhpYpweH0jdH/1?=
 =?us-ascii?Q?vw95qgaNtHf5vJpDd1Etv085mJBp5wIt4CNyhMSR74UYqciaKPw3oR+NEPI2?=
 =?us-ascii?Q?cfaT1yBb8TTbzUTiPfZFlXwJj7dhVXYj6pCMmb74jj2Bjl8Fh75+Bo0Az4w5?=
 =?us-ascii?Q?GU9MnpJnm78dizdPLoDT1drG2+E0R1waoxgZE7BBXxe/3Ow0pxEaoxKlMAlA?=
 =?us-ascii?Q?KqlCddI9Q9QoDSzI7z6LYJ4dSe/ghcemgEPZ6MYyfMZ5ccN0Eq6ba1isBC2x?=
 =?us-ascii?Q?dUy2p+8LVExqOglVwKvNE2Kyo7JTBbdgv+8hGQzRjm+S31DnO+JLSAQhzG42?=
 =?us-ascii?Q?EL9SSecFxl08ZkuCmBaHNLGFlePrnvnH++sFRP/ZuDap0AgWZBjIUPOqjW/D?=
 =?us-ascii?Q?163Lp27kwyzRQcskjuqftMVa4Xt5T3JvRWMaxDsowduArSoSpGTG/tLnDD3C?=
 =?us-ascii?Q?yvS3ID1hgSmJMhV9Atmup83XXoJ+yGnm09RRhQEpy0iaJQ7z/9K+ThKvwsqe?=
 =?us-ascii?Q?S4rywXlncEKHt5iBx0EaVH9miEB9/2KEqDRmEGfs3pAyEQeLRVbPmwXJDQBX?=
 =?us-ascii?Q?8QKqIXae6V3t+7m3o3YrT2f8rOWfkE2/1LZwd31e7WDZoDJv22d4q/vOrX3A?=
 =?us-ascii?Q?ZEXImdn0itZI/lzP+K/jZjBxAa6kuRbRWEVIrtxdbJTBHoW0ZqlWontxvrVy?=
 =?us-ascii?Q?gXLZ8538lFe3o43A1p4aEyGaW33Vxm73eaNtUHIKjrW+iM2rWQGqr6bunYdD?=
 =?us-ascii?Q?Hlqxt9p4zeyKNAVATFz2SLE70YiAesNPw1rjiXK5cLMis9C3303Lu4sAcIqa?=
 =?us-ascii?Q?Iq6LK5nktG2xHu9OCmZOGCO+iDx47qYT6NPaBFAcUHNzKajvmt2G6uVZedL5?=
 =?us-ascii?Q?gpdNUZkwWUfPUqi5+7QUA8z+MUH1EjBEImvBlOMMIzMgYEXr7a8gVDBPFx3I?=
 =?us-ascii?Q?dfpaiQiJg4CDZW9s/KcOeOx7K69dPTtiXgEI1YyhGXm+PiN8+ZZmLbr3suCl?=
 =?us-ascii?Q?hrchAnYNEZZAdlilSyUKi56Ess+6/f46W/EDC/j0NbUOF/4Aw9DDITucbYuZ?=
 =?us-ascii?Q?L03l3UW/4NYe2VLDSMcOYIh7Z8IJCuf94lyzmIJ9ZAshRx3hjAfnoD+qsYRs?=
 =?us-ascii?Q?4yIk2x3prgy9AzLAMBC9fGlRvcWJBQ7ABqjc8KN0/bA55O/yw3Kh0y5hYfst?=
 =?us-ascii?Q?ZHTF1K1m2tXRSqqA83yy0CttyPKKD+asxVudcy6cJpdKohvF5yi6ar9NjCWz?=
 =?us-ascii?Q?3cz0XsTCbGeoiJl9s/Bcg0a4/E2tFBu11gaEwIFnQxFGsUgO2HIWFrgUFKzs?=
 =?us-ascii?Q?TdEx6E3eL401QHxQKlDB0NUFxfl0PDCET814SRI7JNvBYE/oAmjGnKh6A2UD?=
 =?us-ascii?Q?iSxwt5r+/w=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bdad543-95e5-4100-68cc-08df5d0b098d
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:30:09.7706
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AiChKr/C58ks8qJ+sAwHXPs2kov7JL/zYtx0ygF/Mm6SDh4BXmO2nzQm9DPkMjhU2i/Zt89ReSZwAjNxDdM9BNCDPsBSNOxLXiwteRw+WP0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2227
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 13:30:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253304
Content-Type: text/plain; charset="utf-8"

apr-util only makes 1.6.x point releases, with security and build fixes.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/apr/apr-util_1.6.5.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-support/apr/apr-util_1.6.5.bb b/meta/recipes-supp=
ort/apr/apr-util_1.6.5.bb
index ba1e3359ff..b3692b4db4 100644
--- a/meta/recipes-support/apr/apr-util_1.6.5.bb
+++ b/meta/recipes-support/apr/apr-util_1.6.5.bb
@@ -22,7 +22,7 @@ EXTRA_OECONF =3D "--with-apr=3D${STAGING_BINDIR_CROSS}/ap=
r-1-config \
 		--without-sqlite2 \
 		--with-expat=3D${STAGING_DIR_HOST}${prefix}"
=20
-inherit autotools lib_package binconfig multilib_script
+inherit autotools lib_package binconfig multilib_script upstream-stable-re=
lease-point
=20
 MULTILIB_SCRIPTS =3D "${PN}-dev:${bindir}/apu-1-config"
=20

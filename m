Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75422.1797256228360762627
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 05:50:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=z/pSBKP6;
 spf=pass (domain: est.tech, ip: 52.101.69.23, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xTQdSXTq+CiEU3lVAnrkfsWJyy059bnt+q+VYokZBr4Dibl11OsFNwwQ+QCANE2aNnYq1s+fwP7RwXzig55Rt5JhJ/XrGbWBmz7KAeIb4D/u5fJSe1vS/tOkiOMn0e8mfmF8uJQ1sC5kIftUkd+bPyKz5KSyeLWZVcNWaXKApz8lJQUGUk8mV84UOPP957uWkXY67t1wTT9N9vnpFFU5DvTHXs0F47Ej+2okr0Qff/ENvedMz29URMYhtzPEmL3CEQWzAgmbQbfK4UUFGhnoU+4Icyuc8UhvZro+rVzWkI5NRWS++qsQ3q0TR7xdksuoBhwPgOjEyPOU27J5Za230w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fJPgG8xZWtTHFHvBBPFHBJBlg4+flDcpaXCI7AkC5Dk=;
 b=txuNLosZcVfaIqt1bVUKE/PjgWnZRW4ziLMKEokJBC2CX/ujg+J9u7UhxIPl5IMYNmuHW4SqabPIDGF316WpjVX03qmcIpFa6czjMnt+L1+2KZqec/BPy2bj7aNHPgNlyJ4pN+qPHvmBMOR48/SReuSfEbvyID5RfxsepoWOrRVXmb0sWBtHb0WJq7UT26GRC0skSqcVgFRE/ALu0sNZSD3Ggc3V2kx7whPKYuWmbZBvlAkZ1veigeD/eO4teDa571Jk8wfRa77KYe6KmZldhqNMbPw91PWcIZjI/63vITlrkjEhRFbINTfuvbkREhEJ42nDw+jawpqTERXq+OoraA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fJPgG8xZWtTHFHvBBPFHBJBlg4+flDcpaXCI7AkC5Dk=;
 b=z/pSBKP6aBkGB4lxfrOq+mAWL784+8KkUyke+M752YvgFbP/9RXQyqw/WEAHwtpTjNRZgBfZNj5owg3HwE64uauLYAonynrAwHHEqWxVk6A3wGwoS5A4BhjP2bpr9UOaq2TYQn9ycRj9G0fUyLJLAe4qbReqSdMI1iNVXpuvXjHQNEt0qe9qkFyMXA7+PSodkzBfUw0ilmCiOSH7c5nNohw3t+zMzZ7+jxWbQlNQBgtJ7XdjxuXFsT9yh/cFmxWip+wbaB/fwH62K69gx6ykIx63H1FcomDHvVwp+EsYnAPdKNsSe9WUpdZh7un/J0g7KdJPIWk7ONZ6oMTFfU2bXQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AM0P189MB0819.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 13:49:21 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:49:21 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Mon, 14 Dec 2026 14:48:37 +0100
Subject: [PATCH 1/6] kea: fix the sysvinit volatile directories
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261214-harden_kea-v1-1-a58c9f20f03e@est.tech>
References: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
In-Reply-To: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797256146; l=1067;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=5ukiecmKsi32CpZ+6nCA/gh4+27nfSB4e4d3PkGH7Rk=;
 b=o2U8dXy2xbNOC1uYG4c+Eti7xUX4WNCzeruAc90UvjsqzLIVP5+YJNvHHP96PCx8idl44Ja4z
 jskYNKGhpi4Cf+DIhtQnf3GDvL8WJ6i17nydPuzNp9e84IrRgLqFOhx
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO4P123CA0585.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:276::19) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AM0P189MB0819:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9816d39e-d1f6-43c4-a33f-8023c63186c5
request-id: 80d1dae3-e511-4ff5-d4d7-08df59e90e60
X-MS-Office365-Filtering-Correlation-Id: 80d1dae3-e511-4ff5-d4d7-08df59e90e60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|10070799003|1800799024|376014|18002099003|22082099003|10067099003|261022115727099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: jxz9YO3VaFGLzV5cYOSEwohN4B8mPIqbAU5wa4kT8xr3CUZA2nQbbhe727Nx8+Y84OtHZMYBaCYxdY5dHxp6YvxsafNK/tTg0v8az+vQpnS7kh8+zBc8EvXjNIQvjcut+ybRSBhX3D74JH737G9lB66gCrU5j/HFZSMJW7gCwzY15bXDOqmFbOXlMF+ZAZN+sWr6GO3eDrCzjmMRu0hgbpM8Z2A47m68a+c/yxVKXi/Nz6qm4K59CYuvOjrzme6aKq8TiDi/Z2ZFSUmHtjQOAUZev74XTGXKWH7/QfmAjEOVWu4bLNztaqUdnkRhnDzCfQPF7EgTYayNRKCTptRjPtsnKYNZySpLU3J0R2nGnWjDlX3KJB8u8ChNiiHOI98dRJFjyzKJTsrdCyP70mfLhW2Rl4fHNStsy24h4f2bKDKacC2AxWVpvuNzDFIA3FCehWwFh4b7O2hXg+Mx0horGD+r1ha40LqE6kctWKUCOmxLjHLjHbyqGFER0GrXmM577OP94ZBbIjBKLWYgOr6PTXuIgQN2d/WZXBNXzeLilVnzZxq8oRGPdknMzDDtFLk6sJfHYM/rTAjwD+DDzWQ8MQSqKPDxE3gWE5zbu4hcrRV/6QvcjFqYOCnj1gCT3EAmtQ1NwL+NesbHH1OI9T8yPxZLdSBg616CmILZ5xRxkuI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(10070799003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022115727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eZENwmqv5lFmF0Nq9CkM3npVhzsadYnxj26/vcwI6x8gKqrVelniiwdwubnT?=
 =?us-ascii?Q?+4UBrPBHcZ9GaixOpO88XBlrGGtm5ClV5LRyjjaHqssTdXxhvSAjKEDSgD1J?=
 =?us-ascii?Q?T5IST5JobOtVJpyJCNjshEenVlOnbydEdhH/evKDFryS3ppy8C/4qQGTAiSX?=
 =?us-ascii?Q?lo2TaltbnHUmFxHJ1niLaR1QG9SBg+NBdVWO4lB2twVNKFCmfWSJMdfa98Ik?=
 =?us-ascii?Q?qSYYVUIIcYZlRgBIKLgwrzFEMfP9CdGsJ28pBtvV0woBJZiymEcb5l2foPyE?=
 =?us-ascii?Q?1D2Yp80hp2BhMH9NIyRbPDxnZLNaEmTghfeCeJEQPvbG0z188srZM3BkdnNp?=
 =?us-ascii?Q?We9RQDv+H1K97E97q7i9s+CIflbEyb4HE9jbpqENiiUeUCj7O42pCBpF/4Wl?=
 =?us-ascii?Q?g4Iy/k1uDmEN/91udr85o2GTbF7zQAwFurdYm7OrCAPe4VImVzVUHidOOeky?=
 =?us-ascii?Q?rv4FjclCvcWYqaBznsYtKRFwelU+TPXAIxbb/nAlrtK7npL9ZlmAf3H+3HiK?=
 =?us-ascii?Q?WUVE4S3hiQhcj9z+zA3Sp6OR9C7dQBx2+HG90lFiOV4HW2RQ38DWe+2R3kyf?=
 =?us-ascii?Q?VLSZoAAoPFcMCVjell9rFjaOQmKIflcxDKiYlqd94TnARu0AgwO/np6RPtMd?=
 =?us-ascii?Q?Wg2JG59xJZE4leoLfTxLCGp09xdeoV+hMa0diDTSyRTk2uC1pnPGIwAnlblf?=
 =?us-ascii?Q?cVEP6+3BM9O7tPo7dHbgeBCd/Czlv3tRUom/XvdTsPiVX4H+YkCApheNQV5g?=
 =?us-ascii?Q?q6VRo/3GexlJpcrRbwCi45lgYzKTKkMPGgqq+HMisPdInxusa4s6hr5aXA1u?=
 =?us-ascii?Q?ZUUtp8wzvqRC5sVc6DY5gcaHukkOxLGI1/BxsnATWuND4qGtc9MJJn12DpAV?=
 =?us-ascii?Q?IcnfEtY7Gb++y3ECCPEGez+w5kDeGs0jbjWs4YYeATM2wp3wDFq0UgW/VSIL?=
 =?us-ascii?Q?w197PQj+myWred6yxOrZheK4JLf2NS5cUDChqdiezEtPDkVExhrLS8vvLnRF?=
 =?us-ascii?Q?o7iNesl7VUH5T0cPSCc5ukwSYF90segW7X38DymJgzYyXsPoccd6Urdzofm+?=
 =?us-ascii?Q?o+16xVAbNkQqO4WmRIjOuybzmfw0YSzYXe4oB0eGiPfFR7u+KRh8V9C28SSV?=
 =?us-ascii?Q?uO+QlyO+wfprOZaz20nkMIFTGPbb7RyJI+W1RQVaL6RCBpAwbA2gWblEbqux?=
 =?us-ascii?Q?6WfHCAOKit2fEEaV246X2g0sAt9u2Mak+qFW6NW1cm3/JGNWtU5Q1MN2EE7Z?=
 =?us-ascii?Q?E3HwomciU0nizgcnzGIedfzMCeympYYvI/w9VSf9n3R1SxItVjssu9i0Hwd5?=
 =?us-ascii?Q?U2cZPqpyuz4TsfZ/VISlJJYYxVL7YcG7Nlbwdneosck6IW3LBjyuK/lmMl9f?=
 =?us-ascii?Q?Fs8wiGOzlThLcBbBQqEKkKanjW7CWtEa3oEyAH1r88rBGj+VcFFAuAkaRYxj?=
 =?us-ascii?Q?7NYg5tvJWKpZucevj9jFtqJ+a4Mhjm+oJTd0hOv5DFq0juz8k2/CP94yM2f7?=
 =?us-ascii?Q?W8vV7vmcbPduJzP0he51pn3fvFBnP3g6kPGJokyoYZmdhzuBRCrWQYPCRgJY?=
 =?us-ascii?Q?mkYbrB/FpJ+t/aBhTq3ak0Ns/OXX8HhWE4ZTwNR3xIjt84wR6cCJ97OPycws?=
 =?us-ascii?Q?ob6eqrXu+vRtCrSrS9VmaC0X02bwEd+xUMYkwmBHlaiqnEAJ8dBYMz/bwIwD?=
 =?us-ascii?Q?AnXuuHWfUG8uUNB2Ey/Wc3rtMkukYu4Jlm/2G5N0wPkS7tV83fYHzshOxfUB?=
 =?us-ascii?Q?XWe8J03Rfy50d88nzGay+P9+MKrmsiFjXGFkzwckQW3/Sups5ytChDN67mZa?=
X-MS-Exchange-AntiSpam-MessageData-1: GaEvwI+/a0n2NQ==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 80d1dae3-e511-4ff5-d4d7-08df59e90e60
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:49:21.4222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SCaAhIMZ6JhePcXTjuQpKxQUrneHhENP7UbCz4I9XHBwgsc+qOyBy0hyOnGKrcIlMDnmgQ3yxGDxybzZ6tkNqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0P189MB0819
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 13:50:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252800

/var/lib/kea was created with mode 0644, which lacks the search
permission a directory needs and only works because the daemons run as
root. /var/log/kea was not created at all, as the recipe removes
${localstatedir} from the image, so the file loggers of the shipped
configurations, which write to /var/log/kea, had no directory to write
to.

Create both with mode 0750, like /var/run/kea.

AI-Generated: Uses Kiro CLI (Claude Opus 5.5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 meta/recipes-connectivity/kea/files/kea.volatiles | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-connectivity/kea/files/kea.volatiles b/meta/recip=
es-connectivity/kea/files/kea.volatiles
index d0350e38a6..3d8126234b 100644
--- a/meta/recipes-connectivity/kea/files/kea.volatiles
+++ b/meta/recipes-connectivity/kea/files/kea.volatiles
@@ -1,2 +1,3 @@
 d root root 0750 /var/run/kea none
-d root root 0644 /var/lib/kea none
+d root root 0750 /var/lib/kea none
+d root root 0750 /var/log/kea none

--=20
2.53.0


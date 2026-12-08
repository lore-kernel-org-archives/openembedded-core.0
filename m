Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10241.1796729185596351995
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:25 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=fSseIc0Y;
 spf=pass (domain: est.tech, ip: 40.107.130.13, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qjtBwUHfCe1e8hqC6k4qQ9pDNFcHWNh4ov5ebaqNHJYK78TS7o1oZjSxyJlXZ7srzYuI3nUU8bHKe2YCUoXc4AnTlEVTqbH1/wGjXByP4J9W3MjFGkRagnBn6vPv2qy5cIkzACaDzLtISBOCsWDjACDer0WCU3aZsyf9TQt+jJiO+eL6P/jjoFfbo8N4sCQUcivrUwUOZMT8CthCtBY9rbbRhTy8VtY7yIz3OLNNzlMQjeuCP971Xg5gxhPMgzLVQDSRdtiyG+mSicwfTSNIjm8v1o2U5ZxzQ+IyjrJE8VvfUGxZjKdV4HfDJG2coM+sTBIQOiO6krMqO3sezeWarg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LZxMNJlCo15IPj7BbKECeZsdgZLJjePBoUHkdksyLZo=;
 b=QrfGIWOZlC0CpNb/bWTZQPQttgX+t8/jgTo2R7gWMqWx+WfNQT8by20Jl9Jl9vzhhq7zntvzCNAbTS/rrwT2wcOJ6It/PDslRfVOIa3g+JFoxQ3JzEnENCeAxnQ7KXQLZAymzXf5JEMlyPTJ6yUHMbJn8Xw6bhOL/evgHiVvKI9pbN9yD8x0BBC//ZF5f2H5m9+sLMe+dkfb1+9cUTZLsl6gVrGEVlYUjdxiCIuiJVVuF4ggvAfUMFQjOs7kC2EmtvxFqXOiE5FI6Q3R1Y+NptRluAvSTxEE+dU22vMBTwM/GP7CBzgWK6jb/9DxAHf+lwiE+Nb8CF9qVPDwzWs4/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LZxMNJlCo15IPj7BbKECeZsdgZLJjePBoUHkdksyLZo=;
 b=fSseIc0YHHrn0gEenobk3Gu9xemS46E5EIcv8VWqznbtgkN7ZK25WQTB7h43JO5QIjQlkVaZSnzqm3HHR83FCPgT+VYRczv8QqVc+IkAQt2j9ZtERFNNqWas0v+ck0ypI5IID5+vB10k05SiW2PMRgYCT15qaRYT6+K1CeHFYJnDKyRu1oiZgALoCFInNgme7gzkVmY5yNBlM6h0wmIoKKrXGk8F7Lu4EY87LsCX1QVMDMWPgbCwvDnmW/iJ37MVXTdj0SBgt5JrRBFiwihCee6JZ76z/ZFwvLZk6oa01eqZOeIBFoXl6RHNgXG/j3A273MxHo5z8WvNs1jbS/NQLQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV2P189MB2405.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:21 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:21 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 09/30] hwdata: upgrade 0.413 -> 0.414
Date: Tue,  8 Dec 2026 12:25:39 +0100
Message-ID: <20261208112600.18869-10-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0340.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::13) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV2P189MB2405:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4aceb7d4-fdf6-431c-95b4-cd23cf5052a1
request-id: 7c6c9d29-fbe4-4958-047c-08df551e15fa
X-MS-Office365-Filtering-Correlation-Id: 7c6c9d29-fbe4-4958-047c-08df551e15fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|3023799007|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: gNDHvuGPMYZjFuCE3FmnORYnKnzs+xGlS4B5Lh0k8MKBldTn/xErXT+pVUrTVKiCh+jUmcCZa6giOOF5SpTnpBJJo+t5dS10bxGSUdZg1Dfiz62QDSPvBhDefDmyA5J3wwHchuypdx9+8FeK6L5swl4WtQu/or48er7natHaHwVPQdhUhN6uWIqk+TcoW38ALAQNj5myPSFAfEWDrt0DBMrOSa0d3UuRnq3QR+yxCl9BVTeZW+bgm+zhOZannDjQnM6oavy5ojjlNtWef8leaR9XjSW00XzIFSwET3rlaXwjFtbE6ZsF/323mMDyALA1Udhi+qN+Ax1HerWTWUaD68Wdd3R0lwi9fDz0eXy/ka68MPbP7+6DGDYMB7JmX32kPJwt1NFMsmWA7ZYXp0sMKD91lFuwUBV1CJ9S6vdiWuE5RSOpV4yNAvswgbgjsWzQK62+eWikYNp7ZxTCtI6ds9N0t12lsnZh9l1VBvncLSVQwZRiK8tUM2YrfUHwFefM1yXpRN/1UmH0mQKdT7x1LD0DVgeiYIaNv/1IREr7GqHD9OdIwP45WfXgIVHoU240vbdrQFYsMgrclRkpeZLEV9yRtbbkqS6kLnNYlANfBcfStsVnYuKm0rr/prv0MBpsgsA5dyuxgaEJxlzzZawZKj8jFFoPFCT7HtWoQh8IfoY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(3023799007)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pQeGM8aLYTSbTdL5MaN8/DUYj/gQX/rCSpI5TZ3NZGF8iA2zgMWp4+OtwAg2?=
 =?us-ascii?Q?xKzw+ORrwtNWfEpFYm0tEKs/JKcWfk0x7ZfFYjiwW/G6XAkoIXKohLOogKUv?=
 =?us-ascii?Q?a7caTAGNSNd+eFJowciQVr3d2BNC335MYn7p3y/TvaWaaOlK2aq7RPoDwlA/?=
 =?us-ascii?Q?RXvk9inmYEGBKT6RZodsWoWttkxH8uE2N2JRPK7WOZTxTFtVsegsT+rl6ps0?=
 =?us-ascii?Q?Nv4N8RLuGOSReBDlxAFxzHBF9yz/iWiBUGJ72Nrh+If1Rist8XtO+0yu7Mp5?=
 =?us-ascii?Q?TIL6JWDWkAsfVYQmTFqNCUJ2ca42s+oJ4SoAlbUhyRC6eojFgVF6S5/jhTTT?=
 =?us-ascii?Q?mmrgqENg2iVylAbJBZioJ+eqxK3J3EL0xyDNGmdyJRhlNFMTuM+kQWu+/mxA?=
 =?us-ascii?Q?DvRYDApEnOJqB1o1zgb6e+bCZkHU+Ue9EHj2hZvlRN85IbVoQnSMKGiU1Z2r?=
 =?us-ascii?Q?FqZuoltDvTC8zKxLpn7lbJgXBlnke2MGNUqLQn3saHHrk6PnAX520PPPEIIz?=
 =?us-ascii?Q?TjzbS5t2KNbupghcM8h5zmxnl5bNoZJ28MuDkLDNJsLnaEWtfPHnpIew3GkQ?=
 =?us-ascii?Q?aYedJ/fRh4UEQDOeBLOmBFKje+YWr64QuadHdw6vpDIAdBNP3YfJ2Um3/JeZ?=
 =?us-ascii?Q?DMclAI0GhoKWIg/2zLTPxiMOI/OD78s8E1TT4uMSMczS6aA4DjmwKMmi7gKw?=
 =?us-ascii?Q?QQqD0I+RTgl2zUMNIyYBi4pBsmXjigSuplAgoIep4tlu3fXczA1MeiZroPGB?=
 =?us-ascii?Q?8nl6v8W5ocCUsLYBSrsYzizLqgGW/4gIBXdmzI5dkBD7Rhv23Tx313/Dyz2W?=
 =?us-ascii?Q?c4/bR8RAhOWb0wn1Q6n9nyoCGHaOiVQDNffp4owmslSoj2jzKItU6JfPd/0e?=
 =?us-ascii?Q?EbfIqQW6ZV97BTsYa6akXVv2g+UOEGeYBH7SPbsasxI3ZA79grZkWf/cFweD?=
 =?us-ascii?Q?mgBtpxECe9yyno8BRWLW/UKpfefwY9Jl4ry79iO+dJIXKuvSxQSIbdHzYKDr?=
 =?us-ascii?Q?nTAzAPTGBBdyIhDAJh7/lOHsdK9PoYEjB7fxhgzo+UWIcOVaTNVYu09cJsNN?=
 =?us-ascii?Q?mhBHyZp2Yu05qtALLnjf1ZwxzEQ/lVfez1dnadC5Zu8erZ3xurGfK1JFZdYv?=
 =?us-ascii?Q?wJtgxebkPP5L68WB5uXG3/vFMJZPBUwMcZZWUXP4ou3bbfrFfj1ylElGQ4zY?=
 =?us-ascii?Q?Rvh+MnzODb/MebZSELLg5kq9B+mgompzRXBqKeWQ++Lkz2xDjPBG3f0ZBdBA?=
 =?us-ascii?Q?sRqpe1qPEtLAii7Aj9tnOlhdDdO/0CDzUtF8W5/+ArKznfG4kwwN1NNg1jxW?=
 =?us-ascii?Q?3HMTwxYLHmBoieb7qHG4SbRc17sulWuy7nTNMR2XsnsFCdqRbG8e2LFdfXea?=
 =?us-ascii?Q?yP+HvdLq7qs8ylrKHdk4dqhAxB95CxhhvSoXtz1qSPVMW9obnYUrTyRv5AT+?=
 =?us-ascii?Q?aLFpGhmQAJFg3fynFd2FTZVarqaD7yohbx5mj+nIVF9/qvPK43RqXe7/rsxT?=
 =?us-ascii?Q?1sQcRvCvFkzoXoH49YrhXBgut+lqAt+AeRxYseCvUOE29+vvaiwCs73/gWiu?=
 =?us-ascii?Q?KGlsLeUozdorJTquoXeHvrWIjtKcseqvfThOfUDWo8Wg1HAbvJnFHF200tY5?=
 =?us-ascii?Q?eeacNFPTomC5zv0DKzUZOUhi+4fCwqzUV2fVPTOxYIS4h3xcJnwrkg4q7vUe?=
 =?us-ascii?Q?OmUgZUq6p+jwXCTPvBkddLy8KFqAesYUXzfZ70rQtb+xWP5FX6rzp26lb/nH?=
 =?us-ascii?Q?xSAHoZy/Hg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c6c9d29-fbe4-4958-047c-08df551e15fa
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:21.7764
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3B1icTKtN9LTWzK2YAo15f0KJX9AGk96217FRrAg0O/7w6u89ESJeQCSOrqYr2AoMYvXjLUPULhmnXKr7xphriEWCic7FtopXccRjA55WD0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P189MB2405
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252267
Content-Type: text/plain; charset="utf-8"

Update pci, usb and vendor ids

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../recipes-support/hwdata/{hwdata_0.413.bb =3D> hwdata_0.414.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/hwdata/{hwdata_0.413.bb =3D> hwdata_0.414.bb} =
(93%)

diff --git a/meta/recipes-support/hwdata/hwdata_0.413.bb b/meta/recipes-sup=
port/hwdata/hwdata_0.414.bb
similarity index 93%
rename from meta/recipes-support/hwdata/hwdata_0.413.bb
rename to meta/recipes-support/hwdata/hwdata_0.414.bb
index cbda8816ddd..6e1786d0f77 100644
--- a/meta/recipes-support/hwdata/hwdata_0.413.bb
+++ b/meta/recipes-support/hwdata/hwdata_0.414.bb
@@ -8,7 +8,7 @@ LICENSE =3D "GPL-2.0-or-later OR X11"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D1556547711e8246992b999edd9445a5=
7"
=20
 SRC_URI =3D "git://github.com/vcrhonek/${BPN}.git;branch=3Dmaster;protocol=
=3Dhttps;tag=3Dv${PV}"
-SRCREV =3D "1cf7032160ad57e2eaad36c4f23eede1edd8203b"
+SRCREV =3D "bd71208464bc968670687bfd0fa1b70eaa833dae"
=20
 inherit allarch
=20

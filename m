Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16711.1797497682007723391
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 00:54:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=dsqY0wes;
 spf=pass (domain: est.tech, ip: 52.101.66.47, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OVQhP44RKlBGDk5G+pndbDaYKPS8NxOps8ZNmKKiEn+7JBCMjg9ipQv86qIs/nfwNcH3Du0bhrTUDjrbC7CFB49OzzmsMYoiiAAvsaSDSEFZL/bvtQoU0W0oukZ5VOSffLGW6/sUlOBz+JGZSm6/r8E1iq1jO7tQnYBYgZQEMOfqzfHFeY4Lj+iPhZIx9lErpwfF4ZWtOzMIH9yBDIjlR62ZHGimJXK3VVovch3GQsYUqjnk/+GdNDH9SOpAfwyFxmB1kcMcXC/YZJkTegHtC/ZjfZlcnn6pb2NPWlUDGjZsXVu5lfExHb9ebaou2zajth+L5kbEqCH2KSJcu01CDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+hWTa1bFLxOkqYjnRnrhy+dT0ld0MIkTDyVQFZxfmbo=;
 b=tixbo/TXo3+tCT7YRzheTsAfbWdVHwcLV8LI7ZolN2Gne4fJiw6qt4yEDb2Uxqa1Vm1Og3dM+oGOJmdHr5DgibxLMTo8HcexwjDQP6qwT518tQZfQMYRMU33HXkEEH/XqXlTGaC04D42W3Bdp4wOEyWAQMkBmJ+YGA/fpydKBKqzoqTi1/6FDKeSMJeyg3wYPnj8q7o2/+vzlPGkIZH3tUBNZwxHWhmpxw/K1cnGj2fRiYNqKX3cTX+ggDvccwzceMCWBK+1HmZXFfIB8y+AK9lkoxTaRYwDawJ0uTyyArBZVSHXZrV0fj0ITfpiF/kYW716piBfEvCg+E5gE1W59w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+hWTa1bFLxOkqYjnRnrhy+dT0ld0MIkTDyVQFZxfmbo=;
 b=dsqY0weswcdcimYC21oO6JSplcLwaVj2xEOqfCVL71oGYwc/qlGoKltlCsqkj0+iQZXl/oiH83gRFqgOuezamqp1ehq76XkuQVRDB0tyy5Y/IPyN6jv+GlCtwBm+2ogvpjFeZyXI357FrGlHS9bX6wBil8woMXjHsQqqfJIwQkYwThj5jILhGTgBf+WIYZzVWohYxaYdG+9rYr55QACKqdFwyBkSQdwoRMIZNfcn3yd/BQ3fX/J5P3us4Lnnrsx0Z/1zgd9hxydJ7Z/Gkx8G3/5wSWPPTZwdiuDsHOxctjkfNEbu44nhFypkHd29V7rArhhLMrMl+zIymB2ywWdySw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by PR3P189MB0858.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 08:54:38 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 08:54:38 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Thu, 17 Dec 2026 09:52:48 +0100
Subject: [PATCH v2 7/7] oe-selftest: Add kea user and group to static test
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261217-harden_kea-v2-7-fbce61f52134@est.tech>
References: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
In-Reply-To: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797497604; l=1014;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=LIhEUBLV9OzwHTZWz8i8kIRMjDvXxYmAaTOWWl8dzbM=;
 b=6vHf4a4RJNk9PtGv62lqjSkeHo9WUj6FdO4bTIJdUpFdYkk7mAwtZPsMg7eI7TlSE5/ja06ex
 laFC5Uy3MJTCOJD/w0BwzeLJS1iRgj8OCE/H/bSjeThtr3j+AUGOD5Y
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: DUZPR01CA0242.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::14) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|PR3P189MB0858:EE_
X-MS-PublicTrafficType: Email
client-request-id: e9eb47a8-71f5-4242-bf76-95964c260eff
request-id: ccbb0429-5b98-4318-a238-08df5c1b58cf
X-MS-Office365-Filtering-Correlation-Id: ccbb0429-5b98-4318-a238-08df5c1b58cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261009223027099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info: hROdoTmWNL4zhohPKDbMCKFT5Pmlr+R6708fbgc4oOGXWlpkQZU0FEjVQZOsfmlT+W2yFDFoqeSkwi+VMVBvnkywkeN7BSGuOQ59wLbY9JtcjymmVg2u6Mu83hMsr/1B8Sm4qnhmdTIvGFcI5UbvPQmstmaPsMWeT4d4RqQo/AkVg3ZYTbRtYD565ep1vSTQFaGc/oC8Jtu9I9MHXMG8YIJ735/A4gU0VkT/QPWVVbxp+a6oTVAXyYsiQ30Qi+QKhl98umUSrDq9pbYTTEhZ6DOsQQVHsLUl5Ek5pP5KwhiGSrfdxbSlUTTEwid5mZ0VVSSfGF7/tgod5lMfUaUAlcQisjLKlrrG2KDJUWfvrFeHWb2jBjaS/zDbfTIouXqUnP10nBWEwO1EJBEaeW8IXmaczyIu7RwKbuwTXD6ILobm8Sx3yygeatX9HkX2hd7m5z9dURshJGuQkQw19osm2lknqP5jIxHWO20RLY5PU6xsJjB/5ImmSsxvx2iQrHlb+mnPZaHnaa2Vf/9LdKd3RmGpiQaKalMjPF29QSEzvxWnBuVte1Tmpwtl1s/L3xvjdX4UvanTGMr+teL1UPaU42sm4jd+Qq46gmD2LhzePgzpUu4ZvSdrX1V38N+y2MDOmtKBaqrUTZmSP4PpFKZjUKa7EhM3135HbYBRjC9+wEQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TkJg5ZNqXvE/8RcZPCE/ctKM/F2Q3ccnrVwp3/jn4AJJo9zQp/R/adzCVge3?=
 =?us-ascii?Q?+oDV12lzoA5VOGV3nLCYaypDvNVKgziG+pAPwSfjFVOFjCpx/Ks/XeB06h8W?=
 =?us-ascii?Q?2IgPw9rYffKfLxJHmoXw2o0WNgqY+Z0XMgyIRK5RBYtzBNOEGup4DK11wky0?=
 =?us-ascii?Q?iBVTIciOwUmCteVK2Bid1JmWyhUWnxNaiyg9BRpTu48BcF1PFBMSXwMLvFqc?=
 =?us-ascii?Q?aF8udPU5D81xjTQz9bBmYqIRd2BIO2p8pFo+gOcMxppExBHrEmK7TwRFpwMN?=
 =?us-ascii?Q?SnPRFcYhbg+eyicFDPadKm4JWrQB82BkqeTnDmTFFTyXtBRD32AOoya3Rhao?=
 =?us-ascii?Q?kof42ALu/KTKNSlAVB40R5eqZqJ+z665MCyOH4CNSULVdQazYGamFWXTv04z?=
 =?us-ascii?Q?Hz1HajKliwA7+MbrHlz2LKGtsZr0ITpfjx6llepXpA5M2nr226brxfxDKvgv?=
 =?us-ascii?Q?H9Ox/uIts1C8bzLYml8Zmw3WohCDD0EYOLu/zdmKJu2qzA2e5wJUjadRwakk?=
 =?us-ascii?Q?fi1TKwzCiltOv8vTVrEu0Zfd8aLFC1C0tEBf8eWMAnTDvOWRiheNSJqJBLsA?=
 =?us-ascii?Q?brk9DkGBLvvYn8vfOxfOdw/3dIJBTg5lOvstEy65Z5zSy2iyvVEh4y/hVkpC?=
 =?us-ascii?Q?jqpyLRxDjSY2b/wz+MczCRoqzwGBRI2MEhdaMDUnMVvErDhUPkOZP2Ei/by1?=
 =?us-ascii?Q?b429XWTx+wx8TrdBARtM7f+PrPE4mBiQ7Za6pjlKfv3nkJ2badA/rAYvp+Wl?=
 =?us-ascii?Q?QuKanj4hftJfo2aTB2nOxswxxHK9FJx5BP45OhlC4h6SaM9aamYBmLSBQle3?=
 =?us-ascii?Q?kl/Zqg7Y7TCJ1iD9HrjMpJeyJQc6n2Y2CMq8Dda0eN/raJOdOg7u9vufqyd7?=
 =?us-ascii?Q?ssl7kf0kdEBOqxST1UKnFB1m3+i5Afd0DNyRWTsMtGhfDJGkVXhnF7PlQwQN?=
 =?us-ascii?Q?YLTXi0JZt8M0du+uQZyUPIflyFFUixSjzoujC71hOHgYVMIvhCsZcMZiKVDi?=
 =?us-ascii?Q?EW7nCuoe9RX7lDvNdq6bXXx5aA1drQTxfuBHrKV/Kcs4yHl9uUfPGVBBZdD3?=
 =?us-ascii?Q?69bV49SZvuHd/iEHu6yQlP0NXPtDQnhEdRhPxcoIFUampP+LROxQa+sj2V2a?=
 =?us-ascii?Q?1aJjl/Jghxmcf+W0fvLkwFrDrw4L1yDOj60T8rtSAFBKjKLLg+JFAfCuLSA7?=
 =?us-ascii?Q?0nCtMutj3oE6XDt6/DyCUBekPzhMiwj+G7m+X+sodSR/fG7/NB7cB7Ltvg5j?=
 =?us-ascii?Q?H2ssBWkKg4fsFam3PcEtEeiRN3z8l3gQOzKlE5mNweTRdYoSug/aBTe7X0X9?=
 =?us-ascii?Q?pV71+ECwFIN8AIYdZLEgKmqtMGB5u6ZGTY9djm7oNgD9F/q8IFdOhSScJ707?=
 =?us-ascii?Q?3kNG99LH/uHD2yCi1ialvBX1zSHp4PNgnyLAoDIkT7QVquxmKPXR0JVY40E9?=
 =?us-ascii?Q?V5iKJQ3ul69rreRMK6f/e5n5tfgj7Ln6N3y/XB/VeKQ7aox/IzfHFSJwMZew?=
 =?us-ascii?Q?/CxXW282QSWE8WaflSysg/WFu6Fei8UAKhAPnJN4G9ElMLsjthCsfLNK6OgW?=
 =?us-ascii?Q?irdLQgmt76T3r5Y9drl0lqExHBnAxS3oIg77thhW0dzaEY6zdufdf1IIIGbt?=
 =?us-ascii?Q?lhHlGVOsGuoPibIS8kFq6efnAfKM5XxZ7gEBBhnmVb2HmeQe+ONsskIMtZuz?=
 =?us-ascii?Q?ggrtcNyKBY80nS5GQpeWjNOHbRsfOXHD2Kz8Vrs1ahBgdb3rhs30Xy3qUFY8?=
 =?us-ascii?Q?dj5Ee8veng=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ccbb0429-5b98-4318-a238-08df5c1b58cf
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:54:23.4493
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FvmpTQ6OIG22Oq/XDf7fkhEo+Wo9D2TuzotE+RxcJqj880+BB1jEL3rzXO5gmuwIP2GeJFMyiowErZzGSjHh3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3P189MB0858
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 08:54:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253159

Add kea GID and UID to static-

Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 meta-selftest/files/static-group  | 1 +
 meta-selftest/files/static-passwd | 1 +
 2 files changed, 2 insertions(+)

diff --git a/meta-selftest/files/static-group b/meta-selftest/files/static-=
group
index ceced0cd03..4d269b2079 100644
--- a/meta-selftest/files/static-group
+++ b/meta-selftest/files/static-group
@@ -32,4 +32,5 @@ empower:x:533:
 cmake-example:x:534:
 meson-example:x:535:
 pipewire:x:536:
+kea:x:537:
 nogroup:x:65534:
diff --git a/meta-selftest/files/static-passwd b/meta-selftest/files/static=
-passwd
index 8f47794547..ea7042befc 100644
--- a/meta-selftest/files/static-passwd
+++ b/meta-selftest/files/static-passwd
@@ -22,3 +22,4 @@ xuser:x:530:530::/:/bin/nologin
 cmake-example:x:534:534::/var/lib/cmake-example:/bin/false
 meson-example:x:535:535::/var/lib/meson-example:/bin/false
 pipewire:x:536:536::/:/bin/nologin
+kea:x:537:537::/var/lib/kea:/bin/false

--=20
2.55.0


Received: from PNYPR01CU001.outbound.protection.outlook.com (PNYPR01CU001.outbound.protection.outlook.com [52.101.225.26])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3802.1796373690171132191
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 00:41:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=AFpWt7AO;
 spf=pass (domain: bmwtechworks.in, ip: 52.101.225.26, mailfrom: upstream_ip-jj@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L3Afa1kFtpyq5Q8hZPSic3fMXjrPbd6dxz+lkQ+EHS8zUVOJuWZhRVh/3id2DL1jHkdF2PChagUl1I8QQ1T84GahNi8KlgIPesjFVMJWhMrEpcOKH81KdqNxK/bQX2YUrJjtsX0CsyGxlKuEgrmjobD5hed0yiZ4kAVeBU1HEey8touR3FChDFfCYVNb8KEuEZOU01St+t8yFslvJlX6ja1XGIxFG2yZptZhz23QkIb/mnDCPoOJ3U3GKnEC2FBuLaDxIYL3ovmiw2tzqvL1/tg+Ix7cCf7F1lsNOP2Rx+tiIOSFvIc2yHdi5Vth+VbNvW82lKKRFZcvZbcwGwnopg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ir08BUYXBgq82eHDUzqB35Fa5jxM7ZaWomR3aSsC7wA=;
 b=ucV4RISP5Jsv5ZXQ84tQmAr/g9QrnrwZI0f3+7X7sLpI0ndGXeIshyOs5YfyYg0iguixoo0dru5ccNAGFqFkl8mLkWLhpZOYsv/ASFpk86PVjZcs+Wowk/Qt4Qxj7tbBTwd99gCeLXzVgOAnGPORgel67I7xCSYvvV8ldFbIJ6oK+nZps0qp6RZtUCRKKFyxMTI9IGP8HbKSCyc7o4aUu2KmPoucCNsfBcOQyDnC2G/Tmms3vYgriT43Z2FhpvQ60Mr6SJv4QIX55Aig/1bbgt5lFhUA7nSuJZroL4PN23NEpe9OtPLKNNM2nXn8ntaaQRO0CEWaCfP+YLH+B5GYKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ir08BUYXBgq82eHDUzqB35Fa5jxM7ZaWomR3aSsC7wA=;
 b=AFpWt7AO2u2QNZTbzVzZBOoiAC+wNcCOaLemjbwTa2vUV4r7B1+RWf7YE0D08T4f9eNsAMjfSzR6pwwLgjqxl+oXanPyVH1FOTxCYIbRVhjr6hdctGvOkUcGcBSiL0Vr0C1mX58fAR1X8ftYPqGG035qF0D0JSHO+zceAhvrExPlDJEmUaY4/EDlakMjULHtQv8AtYSiW796EJCLC3LOoM0mjsfTq3Ep156VSKuSzQ2QY08doB5wCfGVJgGWo7Arxw6Ld7VpW8osudb8sFKHhqA79EGrR28XgA1zbufI9T35smmrZUxMGZAqkZfWhmNaVpKxgmc/rmIG7cH3OjIEHQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:308::12)
 by PN4P287MB5348.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:2f7::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 08:26:40 +0000
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36]) by PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 08:26:40 +0000
From: Jackson James <UpStream_IP-JJ@bmwtechworks.in>
To: openembedded-core@lists.openembedded.org
CC: Jackson James <Jackson.James@bmwtechworks.in>
Subject: [scarthgap][PATCH] libinput: ignore CVE-2026-35093 and CVE-2026-35094
Date: Fri,  4 Dec 2026 13:58:31 +0530
Message-ID: <20261204082831.1387548-1-UpStream_IP-JJ@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: MA0PR01CA0009.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:80::20) To PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:308::12)
Return-Path: UpStream_IP-JJ@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN4P287MB5052:EE_|PN4P287MB5348:EE_
X-MS-Office365-Filtering-Correlation-Id: 60568353-e0ed-424f-0c2b-08df51e05261
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|23010399003|366016|11063799006|5023799004|261009223027099003|13003099007|55112099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|38350700014;
X-Microsoft-Antispam-Message-Info: 9SIafQdcBWV9fu+A5htQetwYplSYjFSMx17qmeuaDRqoCtNJE/F3MiyMOIpEKXOYVKh5ihCOTkCeG6dVfVvQidlnNdDmnc9U9spy4R3rT4eIC6KnUGO9tm1jeEJd4ka3uyiou9lGIowgG8N02hxUsOAkRYsS/Nvgf10B8b6W7ZfljXOfcr0IdCCIYSwdaQltB6RG5PR/ZpxqrvLTBnjLMVgtkHyup4RrWXk8VVGFtcViDOJru4fxl/fmrzl3SHAhPUN/HSOCRHHm4PxbIZ3WEz4pjVyL+GPrOpfN8Pup6w9AU9g+sMUBZqdCiNopDj4gPQNLXceAJMxEFIpPsscpmJ2kGn78V5DyOePC8WwCGigg96X9P4Lt3bZx1++p2P3U10y+8dQUaSklQniW9nSmX+6K/6JgkhQgfeKIb+m2iZQn0OxZJ2PL7Zv7cu4GsY/z71azG6/ZvD8ZEQGGfIDL/KWK++nZc7HhHmo5DGLrnEaXvcQv7pvJSeSMkTCxlBseS16hBI9ry24r0T6DstOZo6frKHWIhWqImw9LzIWgA4svwsNWs4b6ir56LmG8eJcpzQO+DbXVxUgdeRDxpPIodlhLD/Fif1fL8IVWu8FfUKTLy47mQT7E9GbZslfFyZ3sQPZoDHUxQtzXwJcqoCbT37lrV4fva6GpIgyUvI8L5/E=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN4P287MB5052.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(23010399003)(366016)(11063799006)(5023799004)(261009223027099003)(13003099007)(55112099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ae1nl+o4w2KpMwXs7qNkbpIBJid+sne44IuTKQrzTIAkYdOZwXs8nhQTZg6p?=
 =?us-ascii?Q?FxZ3z2XMafcAtk8nTGfbXRAhp1YG0gfm2XVs3p2LWp2Eu6KQ5d393IqPfjcW?=
 =?us-ascii?Q?3yEdV8EHMVcETG0zgRyV7qIBVHtKqA4/2pXP9S1mDa5hxTnrtJxFWEhQSxM3?=
 =?us-ascii?Q?+HWytewaiR/QeVRmnThY+1XP66ezpGPeBNXbvHkHkAOSHJo7HG/WhPEK8kHE?=
 =?us-ascii?Q?Bw2XI0LjVEBCd2pRXeo0rTQEKkZIg7gqjwlZgFo6de04JTezEWc/tt8v/JIW?=
 =?us-ascii?Q?555R29yAoiu3izwtLcmYlu0ip8xcb2CwGzVCqg8upBQx06gLgBL5MhusI/vJ?=
 =?us-ascii?Q?Hme2/q1a3ncC9rf8tq3k8vVq2MoJ+MWmcqCE1mxyUM56sYryZLRtrkbpMIKo?=
 =?us-ascii?Q?6xKw3SWUrfbpHoRw5w2ck5mjO1XcHS0lyaYjUza6bQDgp3JJCd1javSFmiDA?=
 =?us-ascii?Q?FcYNFKfq7/ncIoDuDHBIL0yVf/midOwOV1OKaI8xjbstDlCli277wB5j++bU?=
 =?us-ascii?Q?XN0GVAtcdEHnw4jY9+4PDQSEc8G4kcqCIJQAnkXHJvfXF4bfyG5Uy1DPh36O?=
 =?us-ascii?Q?R+qCJegJAjJUsuuLzB6KdmhR+dFqQnhpZdZ3AUR6bLTgKTFi4ArjC9XIQGPF?=
 =?us-ascii?Q?VENh4Yj0EiTqid32N6+jnjhXZ25YTTQwCIpKO7zG16ER7FszZBc+ZetVf9ZX?=
 =?us-ascii?Q?yrQFIta4rTTZSWm71jzovAk2lrSCRCiuwHB3jKfSVt3wLP/PyGbf99f8Px4f?=
 =?us-ascii?Q?r69QVPHQcy6MNaVs81ccsoXH1At897pYep9JGZC4KzTN7b3IbmsZq9S7n0YS?=
 =?us-ascii?Q?jz/6pvfidBjQ3XShPN9hCua12hAXm0VTikgddPAw3OB14UzvQnoEU712i2q8?=
 =?us-ascii?Q?cx2RRGZwQSjiog1pQ5S+3A7ZBospuhrnxBsYYGk7pHTZJb4fzbnVCryxIUnA?=
 =?us-ascii?Q?cIzD5Yo16AsT0lmW0JuT3oTqmmsQki5UXjDxZUxjoM+s9NNFjaGx0V84NhT5?=
 =?us-ascii?Q?u6/mfxKGKzH72/X8htkL7tECNW05DJwImLQfqYfogPyh7FNDt0Cw0UuYZvQK?=
 =?us-ascii?Q?JpTDar4gLl4nhR5ybZmHY9Llh2whAREnSHT8bivDo9IkzivwrNWqPwom4Xpn?=
 =?us-ascii?Q?KzpXTjhITXO3cjVdnFIvGVAYcqo0CAuCepe28Zz7DMJxSH0H7dKFVaW67SOG?=
 =?us-ascii?Q?HsBJkDO7pgbeEIkeGaQBDnk9EcEhwWe18ZaCqzwhnOSoacgQvOn5ZKzUo9Pf?=
 =?us-ascii?Q?MqU6wcBcPEEEpw/b9d5VIaBvxs3GATr/FjUX3CIMvOQ/Ocjam4/gHn/Iv2wl?=
 =?us-ascii?Q?6r4IXglRh59n/UaiME0KUXjxVmIDKBqxR9zTRwHrESrCeOb1lneZXpueDaOe?=
 =?us-ascii?Q?iqQRXZicwJQXxeD47Zw/dhpsBlBVSkJYdzXN9Xro2d1kP1lCNDR/YQbpMCRt?=
 =?us-ascii?Q?t/9OkKGvfPMklUM8t1PC+RvIpEtSXtZVMzoyK4z42X0a84soUxa79r4TbJAa?=
 =?us-ascii?Q?53rNlZs2uTgw8ZKXCxPURFMWpZ+1nOh2j7vtgxsiszJSlIKx5eHc3HEtQe0Z?=
 =?us-ascii?Q?3Xw/V5vIwrfhLUX9DIqJeNLGY9fb2y2DZ3xlPzZ5Qc9FKNs0uV0g/Pl6MBuS?=
 =?us-ascii?Q?45GO1HNK+V0p1i25OAUhoO535Bj/O8oP/auqPLu3MI6AG/ls4uN0HZuUP8oG?=
 =?us-ascii?Q?2fQUTGxQ5wlng0/xv5bM2Ggm6Npb9JSqO7PBWkIjkt/dzdo4fqASQKnNRlw7?=
 =?us-ascii?Q?IVx6DY6fRyfcXHF7wUvzmKH0s8PC+Mo=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: 60568353-e0ed-424f-0c2b-08df51e05261
X-MS-Exchange-CrossTenant-AuthSource: PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:26:40.7302
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 41A2I2zPzFpg38/IwyGSASZALnoUNhEKb+Pkyipu1c1k6uaArJ6xrsHJhlTnTs/3czCiN/HasBYPlTQjXkZl8oi5GtBG/IjbxPfW8KPhvDw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN4P287MB5348
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 08:44:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251945
Content-Type: text/plain; charset="utf-8"

From: Jackson James <Jackson.James@bmwtechworks.in>

Analysis:
- Both CVEs affect the libinput Lua plugin code. The vulnerable code
  was introduced in libinput 1.30.0 and is present only in 1.30.0 to
  1.30.2 and 1.31.0. [1]
- The recipe is at version 1.25.0, which does not contain the
  vulnerable code, so it is not affected.
- NVD lists CVE-2026-35093 as affecting libinput up to (excluding)
  1.30.3, and CVE-2026-35094 without any version range. Both wrongly
  match 1.25.0, which does not contain the vulnerable code.
- NVD has been notified by email (nvd@nist.gov, cpe_dictionary@nist.gov)
  to correct the affected version ranges.
- Hence ignore these CVEs for libinput using cpe-incorrect.

Reference:
[1] https://lore.freedesktop.org/wayland-devel/ac3BvFsDqg9DGmS5@quokka/
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-35093
[3] https://nvd.nist.gov/vuln/detail/CVE-2026-35094

Signed-off-by: Jackson James <Jackson.James@bmwtechworks.in>
---
 meta/recipes-graphics/wayland/libinput_1.25.0.bb | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta/recipes-graphics/wayland/libinput_1.25.0.bb b/meta/recipe=
s-graphics/wayland/libinput_1.25.0.bb
index 1a33d16f3a..348a8a6852 100644
--- a/meta/recipes-graphics/wayland/libinput_1.25.0.bb
+++ b/meta/recipes-graphics/wayland/libinput_1.25.0.bb
@@ -24,6 +24,10 @@ UPSTREAM_CHECK_REGEX =3D "libinput-(?P<pver>\d+\.\d+\.(?=
!9\d+)\d+)"
=20
 inherit meson pkgconfig lib_package ptest
=20
+# https://lore.freedesktop.org/wayland-devel/ac3BvFsDqg9DGmS5@quokka/
+CVE_STATUS[CVE-2026-35093] =3D "cpe-incorrect: Vulnerable code was introdu=
ced in libinput 1.30.0 and is not present in 1.25.0"
+CVE_STATUS[CVE-2026-35094] =3D "cpe-incorrect: Vulnerable code was introdu=
ced in libinput 1.30.0 and is not present in 1.25.0"
+
 # Patch out build directory, otherwise it leaks into ptest binary
 do_configure:append() {
     sed -i -e "s,${WORKDIR},,g" config.h
--=20
2.43.0


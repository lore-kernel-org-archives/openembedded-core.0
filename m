Received: from mx07-002baa02.pphosted.com (mx07-002baa02.pphosted.com [185.132.183.154])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7436.1796976442661118961
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 00:07:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmv.com header.s=gmvcom header.b=bkCJoYxg;
 dkim=pass header.i=@gmv0.onmicrosoft.com header.s=selector1-gmv0-onmicrosoft-com header.b=FYSrpvcR;
 spf=pass (domain: gmv.com, ip: 185.132.183.154, mailfrom: jareyes@gmv.com)
Received: from pps.filterd (m0205085.ppops.net [127.0.0.1])
	by mx08-002baa02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB3B8ZN1102452
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:36:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmv.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=gmvcom; bh=5W673sZBzgt/iGtNYPO2dlKWz
	7mF8Bd0zw5VTMxYwUI=; b=bkCJoYxgwvwLMYWHe4TBNTiGO8r5pmdiHjZ4c9ODJ
	cb9jGA3i6N86fqy68WZa82g2AtPSZm5BlGYuBpsOVW2C3f2nC+ZmlQS1UZc+FIgn
	a9wek6zCww0FsPZ5WsNKVQhqIk+URdT8E7jqkOnZkxE89XnsOY479xxoa6LvB/Qg
	+3GRvPfWtx7zkiLRq2tmUJee3wLzt6ka64Btf70UdRvEq/L0yEqKCOLp2rp9KEXl
	h71oklaQ7i30GhsOv4WIxp9AVXcYMec+aAFt7921+rI1dG2waAt+N/62g4zRQCtG
	5nmCtijGPklnJPEMMeFrRXkAG0PefFLLiWAhGt4q/uVWg==
Received: from as8pr04cu009.outbound.protection.outlook.com (mail-westeuropeazon11021116.outbound.protection.outlook.com [52.101.70.116])
	by mx08-002baa02.pphosted.com (PPS) with ESMTPS id 4jg9208a22-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:36:50 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UX+vABOUI60ySP3PaQTgKkh099Ut/3PI5JeRPtJ/jAo4y0X6V6JRfi7pi0UCadNPmHRyCM1SNqUhTANZ8ujVM6OTT0SvZioHjzJ4yQxWZ30Qh6bpapdCtwVQNSS5lTAA1pvNBDEFHT9+spl/lpKx7XOMWwoy3r9PMU4k9NqgnbrkhWkqXyembT0X5X9jjDM/nTUIH4g4Kw+7lIwo/21SexqyIqU3K8JvtBBREKZ9SmTU51lvFbT7TAmK7uShCjW0kq70sV6VUtqyPieFhLKfY6dxrHlvH8JbXoLd/6fn2cijXDYwpE0V3lDnjjUsOcdG8Y76EKHJvOH7M4tIkksAgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5W673sZBzgt/iGtNYPO2dlKWz7mF8Bd0zw5VTMxYwUI=;
 b=ullgBxESZeeLijcsiTZJTdlN2S3lD3LjVZQ6v4ybTq/jxpjgAqJpLyvkgKOXbogq04XJF7MFjQ1eA8j/AY4w9M5NZDX3eDI1oMlaRE731mmjsRGHkObER2JRWV2XR9h+9xcgPkk9iTcacsbnpQj6KWuCljExnteA+RwSkwdsn+2FaUnEAFj76PKCn+jHqhCu/x0b9UNCcvoEvqv3dxyP77MVRVRuwac4pUdl38WRy2i3D9xHDBeK4DLAUmPkX3D8jaDZ4x/3kpADuNvz3BK0zMZ327ukj2GDCUjz3/ribzonthCpWrUZSAiYf5vM6/MOwOiM2LqWCCK1zCJIcE+npA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=gmv.com; dmarc=pass action=none header.from=gmv.com; dkim=pass
 header.d=gmv.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmv0.onmicrosoft.com;
 s=selector1-gmv0-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5W673sZBzgt/iGtNYPO2dlKWz7mF8Bd0zw5VTMxYwUI=;
 b=FYSrpvcRXp8dK/i8a/rdvELkPYSdqYNX86rJamVHq9Ups/5hxpKL2mBT5HKgmr8cE8q78dhWVzejoU3lIs7060pZZxkhN1dzMkDxDwqsnIJ9aFTEcV2OxeWKr6nC1QFbjA7SEYtyXiMilpYhbJTdx6PPo+SeWoezD2ftRN4lx/U=
Received: from AM7PR07MB6754.eurprd07.prod.outlook.com (2603:10a6:20b:1b4::7)
 by ZR6PR07MB926437.eurprd07.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 07:36:48 +0000
Received: from AM7PR07MB6754.eurprd07.prod.outlook.com
 ([fe80::3d8c:776c:72bf:7107]) by AM7PR07MB6754.eurprd07.prod.outlook.com
 ([fe80::3d8c:776c:72bf:7107%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:36:47 +0000
From: Juan Alfonso Reyes Ajenjo <jareyes@gmv.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: [wrynose][PATCH] libinput: correct CVE IDs in backport headers
Thread-Topic: [wrynose][PATCH] libinput: correct CVE IDs in backport headers
Thread-Index: Ad2JQl/CF9gcfG3pR2auim056NomMA==
Date: Fri, 11 Dec 2026 07:36:47 +0000
Message-ID: <AM7PR07MB6754EF4FA67F65245A3142BCBA532@AM7PR07MB6754.eurprd07.prod.outlook.com>
Accept-Language: es-ES, en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=gmv.com;
x-ms-traffictypediagnostic: AM7PR07MB6754:EE_|ZR6PR07MB926437:EE_
x-ms-publictraffictype: Email
client-request-id: 19d507b9-5785-442f-ac9a-56e7166a3e93
request-id: 2f4ac1e5-e10b-4625-afd4-08df57598379
x-ms-office365-filtering-correlation-id: 2f4ac1e5-e10b-4625-afd4-08df57598379
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|19092799006|38070700021|10067099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|18002099003|13003099007|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info: NkkM1wUzo3E18LAySA9BSdTMu0XqN4Z20YaeI36agyNeqwsbc3Ge/Y/1QB0dbQYEZSxorB3SmbMBAgaSamS6mFO9isqrrgJ/w0dAEIt4hgdPFY1pqQFpXG7zw39f6vXwaqHYXjh3R6LiND2iXcttfS/QjXscRLGBso04vnTk8xEpy1kLgIBMk3ZcEGxYgsJHaJnocoq1iRmcsehYQh3anB3hKImNOxR8KFiLUVl972uYLmeLfDfmweUkvoCCRS6hue3M89pI4MzP/tUPCN0bskG4V0TgPFRvqRwX3FnkHqmU3Xt6wbJ3gpimcqnW7py5zYiYR5LTlQvkd/jMZazcku57iY4huoUxLXbwZsXEhEwsErxigwK4LzUdfGrQO0RfnM0UwvqsJCIGuSSZaup+BUAFBm+7h06RGiWld1U4AtYUi4CVNJBNlHqPW/SQuFlZue3RyD9P31dHWSPZmTNouDI7TCDsLx5JtfYSli3R8KTTI8nB5RRZg8P8ppmqgKKuvvMo7xbBqcOrSUfkUUFWS1LwETfnOPskNW7M6MkwkNxFzrZIBvYufZXR1YxI4jVzxEbpd/yYIKMdAGJ+XNB06bmvcloxK4FdxJ6MSfpuhtzwYxncq/zumeDNp502t30YjpjPoEGivtY17ARxTLzSMUC7qR8omr6UcVXvO8fD2YA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(19092799006)(38070700021)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(13003099007)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?moIv2EHqk5dNlD5Hw6hiuReQfpUMpG6ViDIk3lFT+h5vMXAEWnGeXlKzsIX8?=
 =?us-ascii?Q?542aT9UN6eT7wD2T5zd2i6LdAlapDdeOD/xTAbgspcC7b0jlX7h9qiORKvWD?=
 =?us-ascii?Q?rCxEHvGuJbt+fFx86nFlxPg1IbjoS4aeqEArRtCO2WXnMFoZqBYtM3DX4TS+?=
 =?us-ascii?Q?RG9KAijOUygmniloShuOFImkj5vvgPIgL8d1YiJHCeTM1tM7gMr6vLHDiBgN?=
 =?us-ascii?Q?Ws69CzUM21TosRHP4THaEXMAbq6MbwDmnEgq88qfYWEXFNNyaaCVExhhDVtm?=
 =?us-ascii?Q?H6Ccdj+8z63vvAp2Wy1Q6y5mJ90qM2+TGZ+qbwBEGRuNjWC68DHQQnB46Hd+?=
 =?us-ascii?Q?UfoFUzcDfJvBzuBlJMrspcUda3b6cxcLO4djG8oC7s1U4jGJv3KlV3caAnVk?=
 =?us-ascii?Q?7sQA1PNEf7mhnx9IItDqdRPdu3KA1MnR7JIo/Z27W/aCgcXO93dK1Tn6X4Z2?=
 =?us-ascii?Q?AHW8eb99GbM6wBx1RHLg7u4V4P79bA32hnFINSBl6LCY8FjkYeOHUSddXIrH?=
 =?us-ascii?Q?9zh/90um0CD88zv9adNKLZ1ekHRSeLp/XnBrdQZPo6Jp6x1se7WVRzMtQQE9?=
 =?us-ascii?Q?+ARzMFsM0ENBMD2G4KIHy1p9aeuTkol3xX4S5KNvgFMs9oocTv5hzk5+ISWf?=
 =?us-ascii?Q?7mWkkd/u8+2zq0+MBntB6dMysIUVQdRQckwl+06kHKytcUBBvRQsFXfuwpWc?=
 =?us-ascii?Q?ITK2P8LjzBQY6J81MIYNP9tHnAJBPFUt3V9S1HWtz6dc2uj62/SbnKLQHU/l?=
 =?us-ascii?Q?FPYxAdmuNM/LSpGh6z3+yZX06uGxQjDwwJqxZVJC08eIym7MYyLGTW+8Hp9A?=
 =?us-ascii?Q?K5pK2TKy8YgFEF1loblGMIzprhqPSn/aitPjxVe02AFLUhCqZNdNGQ5xAOpf?=
 =?us-ascii?Q?R1rtP2655VzxhhQZNlRudXIxvckV3CH91hujn47JnGoY6nv8auakPjAGD642?=
 =?us-ascii?Q?qik02SlL1cG4HWdE7ZT/8pdcqHesNxkcg/wu2dqQLSBUMW4NzG42lWKXQnkt?=
 =?us-ascii?Q?M6CKcAqR3wYu6giIVZs74Ll+tuZi+79XB7w1NUUv/jHbL/qsdkRFJJeCQIQM?=
 =?us-ascii?Q?PkR+fWZGOMHIbLcoGMxzCfSuXt+HEavPHFLl5DoUvQ2LgHQutf8u8d81RRX+?=
 =?us-ascii?Q?7Rz0KdftupvjgkwOwb3eJ8A104lDr47VwTKaoNj8CRkTD4LDI29J/x/YTt8r?=
 =?us-ascii?Q?2G2wJ4Qlp/7Pblv7wgxUvsNpU39POxQHmMDcHwUTjieaCodAKjHzN8WtvoTM?=
 =?us-ascii?Q?Pwag8u/dR4//TcVgYfHoUzyrJ+AkSWqgAUbV/nLEadX11CmmT/PPAyfIgyFa?=
 =?us-ascii?Q?+VpwtfhnY8ehm+lOnZU6d1ECSrpcz8G5CZjJCbh7/oIiVu8FQuBKntDKyimv?=
 =?us-ascii?Q?gREWcWwXWQv75jO8f3RqH8/mC+003CV4Se8dgE2/oKzA4fot4ZwxDFLITMz2?=
 =?us-ascii?Q?WRd6mAgSuej8RLMPeDYazFb2IZisf0367KYvY/XQF4tCnbFkBIKLx3KHx0JA?=
 =?us-ascii?Q?XFi+jrjO2/xNL6UNooqdrlxI6bdJ+0ctijoT6NKOuXgty5gejK0k93jjrOz4?=
 =?us-ascii?Q?AaGCEEGFruozCQhqKkTcFx56R2shynKeV0k/E/kn/Pd9nJQM69GwRBA9tbCF?=
 =?us-ascii?Q?Qp1xCa22jSwN3sJgwTqDNlQtLXeTQW6ZdoKa/Q69/nHh+qvKxGi1udrk1h3v?=
 =?us-ascii?Q?qcr8EL/I6qCXqFecNZ/EHAchohk=3D?=
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IPseMInxYoPh48JUIAwxhYNjNDVmdk9AwwU35n1KTALvDU4UAEgXn7KXrSZpE6RjxXkx7/u7YjDJYZMJO3k/RKNrCowjflP8sup5s43+FyK/E7r1ZZ0P8zYs08PI1jRAQBXzVU0yfPwY7MLesyosqKquJRaU4/Pjbk3CYtehk3R2uusjz8c+zKZBuRjh41VwjRIP4n8R9NY5yR7WgGuBOqup8Io39FlHUiGa00CJwz08NHXGdmQlztPxeb4REmZIq8ZipJo3P58F7EkTq+yqyS6AlwKLNDDRC90xqdDNVYTPDokoeaByan14Ain1+dRS27NF5wqq2mLsct4Kjm1/tg==
X-OriginatorOrg: gmv.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR07MB6754.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f4ac1e5-e10b-4625-afd4-08df57598379
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 07:36:47.9197
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a91f586d-1511-4f1f-988d-fd1461dd5916
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /fdcqa6LowLCtazV62+51lv39FnocW1wC4YgLCmD5JtY34/R8ma6aUTNSleFhBLU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR07MB926437
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfX5qinYvfam0LG
 /Accohu0sqenIN9VQ37cI6k+l67k8r9pIOdF6+ptPizQuS2v66e8EwABn+EjZHS31So7A2xOzM1
 yXfZdNNR59dnmSyXOsSRUFmdHzkphpSPZWP9JDnAesEJf+3DURar0OwRcoCLCsL6RjkH+w7Df1P
 H57CW7VXqDHJE75+8Vm3S3aYE9mNtf5rdgVew+R8NZH0LfyWC6fWRoSQq5DP5DxV5XbbSgUwfgS
 75H1QvomVLke4VQv9mkv8PjbBcb+YBbqXwUogzKkOE7qP+o8HPdRWkuxpFc+xubW/of3BDUXopp
 ue9O6zTi8HZqHBjqI/I4D66eTAIPRE9Z9N0pqkifsX08C8HdIY6P7W2eGOfX4HLbUG+osDs/ZIT
 F6E7ejn4SVI6XK+VwCMSrqeYegose1a0N7mULzRaNimh1Alt8qHyKpJYh3UBzaY4xfVEim5IV5d
 DshlRYMw96nzlwfk71Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfXys+VsbLGA/Tx
 tNdLLPLXR1VKaMKeXVRS5kjFPLk+nPVHMdl6TcncoFXElH9U9e3ElG5igUSo7KuD/LP69FRk5hY
 xWu3o9iu8ZsKv71W9kYb/ffQjSpNoOg=
X-Proofpoint-ORIG-GUID: nDYZ2vA1kftg7uD2kdiPt9yrPqz0eMa_
X-Authority-Analysis: v=2.4 cv=RKAmjIi+ c=1 sm=1 tr=0 ts=6b1ba812 cx=c_pps
 a=brQ6Ns8JFYEFb7Wa2yy/uA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=4DGjneDa7BoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=usM0OaOHwvqtFW4ZTv7j:22 a=FXUFUNJwpvKjC09mPCqr:22 a=e5mUnYsNAAAA:8
 a=ZgzEx6pTAAAA:8 a=zrkLqJ77AAAA:8 a=7CQSdrXTAAAA:8 a=weMVM5Gq9Bq99C6_GmQA:9
 a=CjuIK1q_8ugA:10 a=Vxmtnl_E_bksehYqCbjh:22 a=-w0VyNEE6uaQLKiy1A8S:22
 a=Iyir7959u0tlJhOqLFrz:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: nDYZ2vA1kftg7uD2kdiPt9yrPqz0eMa_
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11992
 signatures=596817
X-Proofpoint-Spam-Reason: safe
Content-Language: es-ES
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 09:02:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252608

The CVE tags in the two libinput backports use 2025 instead of 2026.
This causes Yocto's VEX output to include two incorrect CVE IDs.
Correct the tags to match the patch filenames and upstream advisories.

Fixes: dd14ab1318df ("libinput: backport fixes for CVE-2026-35093 and CVE-2=
026-35094")
Signed-off-by: Juan Alfonso Reyes Ajenjo <jareyes@gmv.com>
---
 meta/recipes-graphics/wayland/libinput/CVE-2026-35093.patch | 2 +-
 meta/recipes-graphics/wayland/libinput/CVE-2026-35094.patch | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-graphics/wayland/libinput/CVE-2026-35093.patch b/=
meta/recipes-graphics/wayland/libinput/CVE-2026-35093.patch
index e0119caaca..1ad7dc77f6 100644
--- a/meta/recipes-graphics/wayland/libinput/CVE-2026-35093.patch
+++ b/meta/recipes-graphics/wayland/libinput/CVE-2026-35093.patch
@@ -14,7 +14,7 @@ Fixes: #1271
 Found-by: Koen Tange <koen@monokles.eu>
 Part-of: <https://gitlab.freedesktop.org/libinput/libinput/-/merge_request=
s/1459>
=20
-CVE: CVE-2025-35093
+CVE: CVE-2026-35093
 Upstream-Status: Backport
 Signed-off-by: Ross Burton <ross.burton@arm.com>
 ---
diff --git a/meta/recipes-graphics/wayland/libinput/CVE-2026-35094.patch b/=
meta/recipes-graphics/wayland/libinput/CVE-2026-35094.patch
index 405a262b03..60cddfba30 100644
--- a/meta/recipes-graphics/wayland/libinput/CVE-2026-35094.patch
+++ b/meta/recipes-graphics/wayland/libinput/CVE-2026-35094.patch
@@ -21,7 +21,7 @@ Fixes: #1272
 Found-by: Koen Tange <koen@monokles.eu>
 Part-of: <https://gitlab.freedesktop.org/libinput/libinput/-/merge_request=
s/1459>
=20
-CVE: CVE-2025-35094
+CVE: CVE-2026-35094
 Upstream-Status: Backport
 Signed-off-by: Ross Burton <ross.burton@arm.com>
=20

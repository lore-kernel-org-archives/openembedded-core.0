Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76691.1797260007856709123
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 06:53:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=aXVqxtej;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=aXVqxtej;
 spf=pass (domain: arm.com, ip: 40.107.130.4, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=J/keyP+egw/SHY4PX8Nuo2FVcjqNeQhLATY6wHq81ygrcLDOLrEUzX32exepkJIInuyp5n/9QagMOlkjvMpDbaxxhgHhJ3cU1yhkewRlvdWADn1dDVEGWLEjJKQckj66PmOgP8IlIvUV5hhLOkrX6wFd5kwAuGx9nb7ucwJkVR0QjtEriw6Ztlaa8nw35GPG1umHxjfMDjl0FYSA/5uJIsqXxR7tav0DmPXDO7H8VmXGS9AESGpndXASi0s3aUqr+deM2k11c4GswmfTGvP003Gz61hHezhxNsD/G9Vl2yUandQgHWc6gt8pueMvoQajZ3zfeu7wYWC6k+CUGwD3vg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XWaGta4mA+UyLxSVs9j5FrQIx/oqO98Nz6y7OZyvrs0=;
 b=es0/WNwpffLJbVMGdl3QIdPdCS+rWJCqVi5/PnyECeDGSeTA8PzNN/amwG+622hUQ0h1RS6A+1ZrwaHtV9aX+V8piZ6BJXRYH1CYWTG7YnZVq0p9zNGQVdBkmywZ2Je78ArmCtPY95PnNgEVlkdL9EGFeMm8wa0Htf+SFEjR1c4UGQs/uBCPB5GFXSN5F0BYPiXAvw0D0C4cY8W0zIrOVA8iyq/Y9eO49pUQH7uiSTPvvi/x4psYE02c/UYrryDbOO7i3nYHY98X70VfNsX+7ru9IX7BHiZ6JV2dfDff+kq7ciZtvQ9XYPr9ee/o0+lqYgplcSoN/OXrTbu47IZDXg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=bootlin.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XWaGta4mA+UyLxSVs9j5FrQIx/oqO98Nz6y7OZyvrs0=;
 b=aXVqxtej298YF2LKVKDbWAQluPug5jdmxwxeT8dpaGiQiyDmstyS52OwgGelrmf7++J5I1SaIpfzVGIzn5FB/E1EwTJ0nhC1iekl/UdCM2nyVjIoIQRgvRPqYPcYUA1JN2oI1HzKq9jLkofkacwb0pj8H/C6U/h23UB6jsgtZ8c=
Received: from DUZPR01CA0023.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46b::17) by GV4PR08MB194865.eurprd08.prod.outlook.com
 (2603:10a6:150:416::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 14:53:21 +0000
Received: from DU2PEPF00028CFE.eurprd03.prod.outlook.com
 (2603:10a6:10:46b:cafe::e) by DUZPR01CA0023.outlook.office365.com
 (2603:10a6:10:46b::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 14:53:21 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 4.158.2.129)
 smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028CFE.mail.protection.outlook.com (10.167.242.182) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 14:53:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZkTNqg/M6mqPcan4uelBjIZaPBJtV04PyvOEruj2wJ1SD/FGkpfK+UgFCExUZkpV0sWkd0iFf9fmAK4upGi/hHMEAuV2UTKPw/tXAw2z6GCRl+GhYiLx5Galj09NeHc+BFMYnXzCShtgjKrKzAOD+I7puw4HRwlnBStnNqfeSm2ds6KjdqZHSmt9nxCxVJKf58As5bHLIu2ac1FOT8sZdAq7bNXBqGFABktFDcrI9tnZbSIdxG7ebIp07aqnSnfzg+Xa60e4YAnHgwZ9o/PF9oQuoTV806XMj5JOTTiIxAvQPOo/GyrlxLTICBpXEXM90XkAKIsmX99W7LtB9vkdow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XWaGta4mA+UyLxSVs9j5FrQIx/oqO98Nz6y7OZyvrs0=;
 b=R78bdFaGmMm+hOhmrelP7krqBsAMlSRtApWe2hWYjtqVECeOBLS8vHObtLyJkA8rEevterTFsdjcYIQGrQ4eohfMKTwFq6uU3pYtSJtvvO2/0oadaf7YzWlnODBt/Qh8A8fWG41gpnkXNDo1dly/hewrG3F1dzqBVB33S3dOfrgIl9D5+CHZhwljnKyKLy2lRildyVWNkc+/Vz6xzjejljLyqJqjexyEG3JoFji1cK/UaTmqL6OMcH6QR0BbNGqRBKQl6+lijU2rdo1KxWQj4ma975y6MWqNndSgy8V7BAuEun3GGlwTzn+IADwQSbnTYB/YdYe0dta19FfFMQMlaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XWaGta4mA+UyLxSVs9j5FrQIx/oqO98Nz6y7OZyvrs0=;
 b=aXVqxtej298YF2LKVKDbWAQluPug5jdmxwxeT8dpaGiQiyDmstyS52OwgGelrmf7++J5I1SaIpfzVGIzn5FB/E1EwTJ0nhC1iekl/UdCM2nyVjIoIQRgvRPqYPcYUA1JN2oI1HzKq9jLkofkacwb0pj8H/C6U/h23UB6jsgtZ8c=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by WA4PR08MB088304.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 14:52:11 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 14:52:10 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] unzip: remove recipe (moving to meta-oe)
Thread-Topic: [OE-core] [PATCH] unzip: remove recipe (moving to meta-oe)
Thread-Index: AQHdiZ1TgGIryEQ69ka0KQQhdXVqR7dat7mAgAHqY4A=
Date: Mon, 14 Dec 2026 14:52:10 +0000
Message-ID: <339F9E7E-66EE-4AB0-B105-A8F0184078EC@arm.com>
References: <20261211182042.2368768-1-ross.burton@arm.com>
 <DNJI51UOQMTM.298RBSFT4070X@bootlin.com>
In-Reply-To: <DNJI51UOQMTM.298RBSFT4070X@bootlin.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|WA4PR08MB088304:EE_|DU2PEPF00028CFE:EE_|GV4PR08MB194865:EE_
client-request-id: fc24cfc6-be63-471a-aa5f-91ec7e759bbe
request-id: d96a7ac5-d172-425b-1644-08df59f1d534
X-MS-Office365-Filtering-Correlation-Id: 8fee4c01-3a2a-421c-beab-08df59f1fe9c
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|38070700021|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info-Original: m0CRyNKmvGUd2cpcee67Zq9EQEtPMIIMB1AdtbORkSpx+D0UlV0K6Fu9G4stfJPTpfo8ZLT/sd2UmDXzN/6HM7Ccgqi6I7qI13mYOO4yB7aH1RRNIjcTV6oL44vehYb2SRWa+kjdF79mVZq42e5Re3fdpN8YfnIJQAKi/jaC4QmunlN+fCT/v6di94HpuE0v22FzLGrjYRV6gwrOtC0gpT669lxvO54okGHrK0safdHom2KWentKPTLEdd4ZgRt6V4mI3xRrU8VwD2OeSjsTGv0RHEe03FWAxXlhpUWutl4zqO+s29iu3ymRNTEQz4xssXbi+aUeodB7ZR48kT8CFEJ3bdnOhrgyZuxmXOUxoSV0BLalMY6MZCXzOJ5GVhMnXykm2k/aI1ZJMk2sUPOL+lcA77fm6rGlx/gy1fFxKTdSB+ZuP5IMUcYBELs35SU+kNHMqgitDqJfKL0v/CfPyXqO34RTpfejQfYkJgTcKdssmXZ6eZqgdIvINfmns5qwRzCvSl0cCZt/hmqsskuLbv6ctT7WoIti0Eg26+g8tDL1CN+xi9zSeCRLdGVMx+3IZ9epdnUhWksz3k7AKNr9cTVDdjAcPkV2VfQC8BG+qX1RJt3Xhb60yXrckXu/Flz67M4DvxG5CQeOWZvN3FDQgsEPXjq0YP3EDBuwIkeRB494lKjcaU1rK/H+UMsJdShAtDd0qbyiJtEAqbVGeAlEpYfsv3B0Z6S4ahc6fi76Obk=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <210AA894EA2D8540BEAE15B5EEF95133@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PcjECbwqAdT2gf2Hz0TmlVWcWmFZgYDpQRWUKGQrcf2Fr8EHbZTXMB0sglKOiY8ovrk99tFa/oaLIvf8jltfBXABsoix+OJ0LlEvaopuafuZ1NuEU1JoVgsL4wY0+RgLRD8G8UqO3JtMbSc4IIKWgZoQMxZ3Txbi3jzBBK7c6IDZHgO2LRxqWk7i2YmtqpiouigXyOafjHahPKyqda4fm6XWV6SFCWQVW5DQLAyatIpdqJt7VIhQRWzRWKQkR5FHZfQUukz4tNNJ6O7hGSKuK50NowHgC+FiQP+4pi+1BpRZnnDIZdML/G+U/haxP2/NY4ML9kBWG8KJXCGj3gZtZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR08MB088304
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028CFE.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: d96a7ac5-d172-425b-1644-08df59f1d534
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|82310400026|23010399003|35042699022|1800799024|376014|14060799003|11063799006|56012099006|5023799004|4143699003|261009223027099003|6133799003|22082099003|18002099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: zz5QCRuP9sIH+ZidZLe13GtahJNY1kGeVRvyIZ+lddNVAXRPXTI63hszxbTQ0GCCsD5DJ3IPFZ/4ifqVHhkBp2VirW2s0QaaokHMiVfkxI2Y8MaabhDxhauwfCptEEU5HPksWntP7i6VCUiHKmebUk8tJhppDy8h5rdLgpoiGj1quneNAICGBoAFNyVYNmp+za148dNScHNmLrIWETBPYidvWe2G9n3GN1vx5uzMyEEC95ohNdHY7DsxMrPD9SP0AqoYR1hYMIZy5RbX4bagFmS6MDvMtVgODV519IZB6H96l3TnQc4vJo07ar0ETxoJ6Y7RV3koKBXL9IHyVWofzcUMRFiSW5KegE6wR3eN9IKP+WrGbWLS5Xf+qPUbiNYzy84JA+vUF30gMexsWekEwcCC2PKr0vTD1N5PI51BCx33oO5Yi/xvaelZOPvQtw5KE/kowBYWwvF/klR2Sums6wglY3CfFS4FfiDKgd4/HZsw7DIkuOjVxpzIKlhlxPu8V+ckTfISqbMvzoMveLolYCG/h/yGzGNuYtW9fB2F6Nqs5NYR/0W8D8Q9jQX0/wO9iwf8J/sCByiGHxh+SXit3rbqjRRl8lZmCF3FezeB7zL2pSO8XwClIg9aCzt33YxJ7E+AggGfcYeBJLpVwPz5LTEPwIYL6coqH+aiOZIWq2lFZR6Xpm6iyj918Jrzd0KtDBcrnUzghyARtUGpXyD5lQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(35042699022)(1800799024)(376014)(14060799003)(11063799006)(56012099006)(5023799004)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iPb8u2N264uCl7CU03s6BSDjw4OtLVU5TaXnUnv6NFaEE2hCFZMxFrd2XGgu9jKRmmIf53WQEFPlHxvRm0YmHBk0v3Z+UxR9hdb2hXj4iS0z1ypaOKNNBcP3a1VZqczgbKc+grFqxkennv/BHzT9Km/tL+zrCufLSRIsMpcKZ1nhd+NvfQv5vpnbIqrEP4FbThE6uQnK6u3cnF3GZ59h9tS5wD/P2iHS3+OgZL9ssLJy8DXytsfZVeTEX/1OoWZzxQBbT4QCZs7dRI5Y1P2Vqp+gLvFmDoURAks3hkpWuh7DtXL4re0+DFQJT63ns7SPN4eAxjnvP74v30kPxwOQkqixdFo1u5zUDDC2i+AAZEfBIIFNMLiHFrKshi8YcIwLO/SRgmhEGAdYJ66jV8U4bZw0iaVXHyVl869VKJFvbsidY0xCaBg1dJuRhAnUdcoF
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:53:20.3073
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fee4c01-3a2a-421c-beab-08df59f1fe9c
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFE.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR08MB194865
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 14:53:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252807

T24gMTMgRGVjIDIwMjYsIGF0IDA5OjM2LCBNYXRoaWV1IER1Ym9pcy1CcmlhbmQgPG1hdGhpZXUu
ZHVib2lzLWJyaWFuZEBib290bGluLmNvbT4gd3JvdGU6DQo+IA0KPiBPbiBGcmkgRGVjIDExLCAy
MDI2IGF0IDc6MjAgUE0gQ0VULCBSb3NzIEJ1cnRvbiB2aWEgb3BlbmVtYmVkZGVkLWNvcmUgd3Jv
dGU6DQo+PiBOb3RoaW5nIGluIGNvcmUgdXNlcyB1bnppcCwgbm93IHRoYXQgdW5wYWNraW5nIGlz
IGRvbmUgd2l0aCBsaWJhcmNoaXZlJ3MNCj4+IGJzZHVuemlwLg0KPj4gDQo+PiBBcyB0aGlzIGlz
IGEgc291cmNlIG9mIHNlY3VyaXR5IGlzc3VlcyBhbmQgaGFzIGJlZW4gdW5tYWludGFpbmVkIHNp
bmNlDQo+PiAyMDA5LCByZW1vdmUgaXQgZnJvbSBvZS1jb3JlLg0KPj4gDQo+PiBTaWduZWQtb2Zm
LWJ5OiBSb3NzIEJ1cnRvbiA8cm9zcy5idXJ0b25AYXJtLmNvbT4NCj4+IC0tLQ0KPiANCj4gSGkg
Um9zcywNCj4gDQo+IEknbSBub3Qgc3VyZSBpZiBJIGZvcmdvdCB0byBwaWNrIGEgcGF0Y2ggb3Ig
aWYgbW9yZSB3b3JrIGlzIG5lZWRlZDogaXQNCj4gbG9va3MgbGlrZSBweXRob24gc3RpbGwgaGFz
IGEgZGVwZW5kZW5jeSBvbiB1bnppcDoNCj4gDQo+IEVSUk9SOiBOb3RoaW5nIFJQUk9WSURFUyAn
dW56aXAnIChidXQgL3Nydi9wb2t5YnVpbGQveW9jdG8td29ya2VyL2dlbmVyaWN4ODYtNjQvYnVp
bGQvbGF5ZXJzL29wZW5lbWJlZGRlZC1jb3JlL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uM18zLjE1LjMuYmIsIC9zcnYvcG9reWJ1aWxkL3lvY3RvLXdvcmtlci9nZW5lcmljeDg2
LTY0L2J1aWxkL2xheWVycy9vcGVuZW1iZWRkZWQtY29yZS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQv
bHRwL2x0cF8yMDI2MDkzMC5iYiBSREVQRU5EUyBvbiBvciBvdGhlcndpc2UgcmVxdWlyZXMgaXQp
DQoNCk9idmlvdXNseSBJIGp1bXBlZCB0aGUgZ3VuIHNsaWdodGx5IGFuZCBmYWlsZWQgdG8gZG8g
YSBmZXcgbW9yZSByZW1vdmFscy4gIFRoZXnigJlyZSBub3cgc3VibWl0dGVkLg0KDQpSb3Nz

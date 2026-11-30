Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.24])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33579.1796049936218064957
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 06:45:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=Z2D47ACj;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=Z2D47ACj;
 spf=pass (domain: arm.com, ip: 40.107.162.24, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=j3EWkzrfAg/gLxzN3NoxGI/Z960OBfWTx2hEgZxK+nDR5AR0teVBwiCgGdeJY2c57jxqjHGGjkNpLN3FmX0l4hkl3uUtFqvVwFScvqLWj93BNFaSUnlqhMScc7oqYdgf5iRRjY52FZ+iWJ+OTvMgOZUq9YzLpOupkDCCZ9i/3mkQq/5ERqAsu+lidDOlzpwM8ozGrtgDIt7ZbQKl39EEv3AryQxpPgDqFTPBgfZJiifK2BtcayJb75XryFykWruhoVDxkW/fONnH0J/TYyVkDTalWB6gFv+Dl08FEUj8ail7ABZ/9RVx+0wfQJBv9TKpzn2wOSKJoV5NgYfZNgeP2A==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7RyPWFDkPb5Y3MtGQAxOhjEmN9I/mHzG2ZQl7grGqL8=;
 b=BrtJMz0iczs8/Trqip3DIFvn0EOKE4G+cBMx110VU3lJlZhRHhPOknmx5yYQ/5iSDcEYCiFKCekNGOtEhYxzQJpakXmt6go1cem2U14Z2j9TSPhrNtAA0WWt8q84eIioedtvAr7x95d64tXDdkwpJ5jfFIRnxvYNwYkAp4pD2+22+GUkOjPdiAhahkW6rE7/y0KgBjhb2rv37duT6Oe1/2HQzuJcoGc2brXjkyGwAeqOigLjBb7pwEjVKKAcGRldE1CMR7CvVVVuxSBAN1PNeDghPyItn1CJaMZB3tRvluItNg56ImBn0Wzphy1HEB2BtC9uGYjzg69wraWhG9VZyg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=gmail.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7RyPWFDkPb5Y3MtGQAxOhjEmN9I/mHzG2ZQl7grGqL8=;
 b=Z2D47ACjnYGzIB708DWNKha+glJKhgy2jS0ZSGR6wpOdXABRkUpXAwadCvFb1Dn7Vx3wgogEZ5HKVT6Y3Uwr1NQyGM2nZH9jIASx8eFUnf7kqCF4GzaSJ0ns2njzEp41rR6+eUeBjrIV4Noh/oppO0gQUUaYmZLb60QMRO1whtw=
Received: from PAZP264CA0229.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:238::11)
 by MA9PR08MB110559.eurprd08.prod.outlook.com (2603:10a6:250:115::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:45:29 +0000
Received: from ZR1PEPF0000E6B0.eurprd05.prod.outlook.com
 (2603:10a6:102:238:cafe::40) by PAZP264CA0229.outlook.office365.com
 (2603:10a6:102:238::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 14:45:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6B0.mail.protection.outlook.com (10.167.241.87) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 14:45:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qiaW3hNTmhIKY+pwXW9O+BZcWdFOkjs0lHpnyLW0hU3hDEe8AnrJlTgZcd0CUYFuf7ytaRnIuzeWlurFo00NOl5E0BrP0k/YpDF3rCaS0IfSVekWe8Tfz/MgYofxbUOiMQZzMM1QALiMnK976djDs25V0MLltrkEGcR9n5jbC+uuxiSTNrUPxHMcfujJEWWYzh/5gg9Q9h8leMlyNqbnapq5xQ6wMo/yZVeKd003qXNALm4QpK2Oe8OQLJebRWoOQ6WKoL/Q9Q5Cxkc2T3/SfRuBVXFYUrmIt8g9FxX53nPVTOk++qpjTnkQumv5ysNnmzmGVuXZmmODVAgEFflchg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7RyPWFDkPb5Y3MtGQAxOhjEmN9I/mHzG2ZQl7grGqL8=;
 b=aNGW2qLnGoYumLmu4MqZZU6/l7+GJVaVQs+gAx03o8yMMqbdKE6jX5Xd3BXYL3fqNdmB0gsP3LV2So3rVhdeL8fuAYhIwGox09JD4n7AtXVf91gUfIb4xMqfde+RZuP7Fvzsf5i+wluyGuDqHZb5yf/EpTCZABXnVdUMbvTECa+iDgA6WHd9FC4+Cz6nXoOye9FeOPErdUo5Bw9qtl8/fTqACquuCAY6sOJoFM1NHpgoISm/zmgwx4jVWImyNboNW/N0LDiV21VjP5VOpC+KKRm3zJ2JQiv+TRr9YIiEvFMvygtTT59Y1nYMfvcmaG9KBvv9Lyp8k9P8QQRwvlzuAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7RyPWFDkPb5Y3MtGQAxOhjEmN9I/mHzG2ZQl7grGqL8=;
 b=Z2D47ACjnYGzIB708DWNKha+glJKhgy2jS0ZSGR6wpOdXABRkUpXAwadCvFb1Dn7Vx3wgogEZ5HKVT6Y3Uwr1NQyGM2nZH9jIASx8eFUnf7kqCF4GzaSJ0ns2njzEp41rR6+eUeBjrIV4Noh/oppO0gQUUaYmZLb60QMRO1whtw=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by DB9PR08MB8652.eurprd08.prod.outlook.com (2603:10a6:10:3d0::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 14:44:54 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 14:44:53 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "raj.khem@gmail.com" <raj.khem@gmail.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Khem Raj
	<khem.raj@oss.qualcomm.com>
Subject: Re: [OE-core] [PATCH] gettext: Use shared libunistring on musl
Thread-Topic: [OE-core] [PATCH] gettext: Use shared libunistring on musl
Thread-Index: AQHdfTTs14BEsycwPkGZkTVWCWliO7dGuEAA
Date: Mon, 30 Nov 2026 14:44:52 +0000
Message-ID: <8A28E216-E3BF-4BD5-8778-B6A9600D9FE6@arm.com>
References: <20261125232959.3962552-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261125232959.3962552-1-khem.raj@oss.qualcomm.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|DB9PR08MB8652:EE_|ZR1PEPF0000E6B0:EE_|MA9PR08MB110559:EE_
X-MS-Office365-Filtering-Correlation-Id: 325d8fd9-5337-4a57-8a30-08df4ef093b4
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261028144727099003|261102130727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info-Original: qaWjMYbPoyAL+/8OSXK+ibWkUwjDKo4KcriNjNbsCkyzxLSJFKpPS3808/F1W3Cx+bLUHwFjyNrqK5iktfbNY3GlEWHBl6w2LqJ0T/n0qXmKbeDjgwpBsdhxj42pgFiyb6eC3dr3og5HBi3v3bpyrEF6AWF+4mohXIeB0NswyPl8ZT9i8wEB75Q7aIJ7mCJ+TLv3fJ/ttORDeywLubaEKSgKdSQeYTHTCFtRdOIvypOT8+OkTbekxRiVqs3xWQwNNB+yoGpbGm15OLGLnYYzW2qaSVp+z+BXIrE2d4g5uQJbPD3d5CVv8uXxSwYU21iu+O4ZP/qpwuKzEzk40ykke4K3aJ9YDHisMuBOgaEYHrzbQKNQblerdpVpQLKPJaj6VdOatY/9M40/RxLnjsamqMNAl4NWaFzHUB1uK00lsnXHlFrRVXl9s4Fuvx6oErVTgEs+fMzSNfFXPnolGmIua3n1lIz29/luUPAkFQnPS0qb5oxWXBnYpmkEW/FfwOVkCJzVb2duM+2TZpP7A72Rvg5/ZwFC+D2MTKQtK8N/WnaHsl7HnZF0YMIiIHXsTDGngX9Mpub4IpRVhK4nsTS7oLJLWtPXKpscDWXx874BOtgejgDzCafYg9VxmbVNwZ7YMYwPUO8InwkgDYV/aZI9+sWmcoEhS+8etYsE9ZKKHFo=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR08MB9410.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102130727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <1292F060E06D7240815A6669891B4082@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: dmwWm44wkiVLOMV+xHycJRLkVYlzlx7Z3pawFLYdiiIlgFwpNhDVO9gYARbeGuQ+W0FGrnx+2DJgPbps4woepKifdFYgcIYJEaXme5TlQFmpehtQ5+ackvRJya39tlm1Jo9Tg0hU/5IIL9gXW1HszrPbGxpjmYLFxoLXj5WymvqYJKOBtuplvalqm4zSR7KfK6n9kfDObvkt6qG8nrp3XYXe820UJeyzxCxZcTrumWNKLioI7dKlZ0szIEMXcQgJKaoovZEOMOM7U2BCKfx5R75PtAyIWN80EdZPl5C/avKtykQl1owpV9Gtiy0ctCTaghJbhWpwR1cY32BGiXgbFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB8652
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: ZR1PEPF0000E6B0.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 0c6b0ba7-06bf-4c79-14ab-08df4ef07e77
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|35042699022|14060799003|23010399003|11063799006|6133799003|18002099003|22082099003|13003099007|10067099003|56012099006|261102130727099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: nL0RjlTD0PoR/Jx3ugs2EZc/GUndY6/pCo9zuo4Py+AGHhtkBjMOiT6Zf/nQTyjEGYnbP6sZYj4El/FiCfgPAdSfnfXH0EFVsA5yJIF2EODEddW3hhqhEyWh5v1FbT3oHNxTtiieZQWRA5+7SF3tMJWBmFyBB3o1zTG7ReMHzyE53guNpvGiXtctyL6qB4S+n90MUCy5AbrV2+WiObz5903zvDY1yp4ocJaORcf7e2K21MMn3pYsD8WNF71IJOqZUV3a02W68G0g88MU43lvBIlTx4vIp6H+LUsfSiqrGXXqxHxnY0s2bwlRExhDwZc1uCjN8ZLAWsFbz6vmrPEg365VZr4g7mj49XcKc8DLYWzPt23d+5LfKu7eTK3eKJTL5l+SxslJaZxN3kEVY22E6Z7atNJDwqmN5Wxr90KEcn2H28JcShQh+qtwTGQsBEhsxEWP0OthTnvULSQvJSI1wYubczoakBh+OJGJ/nqRhhqnEGqWuLbk35C5MbvWFPG8G892GcK1x99NF3zRpZgN2BGbQbyuhDAMYlhhubaRYyIqcpDL7OYqYbEVHU0wsgdNxmnIQ9+vcbUSPMQR0eOaJQSlHtutx9ve57vWWhvrxTqGgtm05VVXkdk8PeOSi971kGCI+feSXMyGy9Pf4cTm51HTERMRL9cXSLVZoqN5jKk=
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(35042699022)(14060799003)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(13003099007)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Zux83pLkvmDugPqZZjzMKcTnGJnzbdFmhZd2FkvaMUcFJWCKDQvT7HrhTJSFwv2244gyzfgxDU85cpt+B1ZjfdY6tDWqeZMAGVupjXvjPnxCwwwLnXULMae+w5EGvlrpkSd6Bw/3i2/yT62L7eYp+JrMQ85kilBuYZtlB787WK8lV6spCj/qbA1fupPu+6KfQaLvNUF+Bxclvz7ivzZ+IrAAtz35U3TuSd9SrJQkh0Yo+vtkrUr3ENwflMD+p0/TOglePCYEliyqNu13u5dyntaokBVnjn06MEzdotuhWHaHcLO55pfRLEFeDLdaKzJaIS765l0oBOTM/XrFIfleSaFRmrzpnKCzoPpY3GY5Deoi5eYLx3bZDlQH3NxPfNS2wrZWvhJA9nASLDo8kGnT/OQvzRRPSKVpYzjVVrcS8p8Is0XoRZFPR5xAtvqQnrTO
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:45:28.5595
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 325d8fd9-5337-4a57-8a30-08df4ef093b4
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6B0.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR08MB110559
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 14:45:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251606

T24gMjUgTm92IDIwMjYsIGF0IDIzOjI5LCBLaGVtIFJhaiB2aWEgb3BlbmVtYmVkZGVkLWNvcmUg
PHJhai5raGVtPWdtYWlsLmNvbUBsaXN0cy5vcGVuZW1iZWRkZWQub3JnPiB3cm90ZToNCj4gSW5z
dGVhZCBvZiBwYXRjaGluZyBnZXR0ZXh0IHRvIGRlZmluZSBpdHMgb3duIGNvcHkgb2YgdGhlIGxv
Y2ssIHdoaWNoDQo+IHVwc3RyZWFtIGNvbnNpZGVycyBhIGNvbmZpZ3VyYXRpb24gcHJvYmxlbQ0K
PiAoaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvPzYyNjU5KSwgbGluayBhZ2FpbnN0IHRo
ZSBzaGFyZWQNCj4gbGlidW5pc3RyaW5nIG9uIG11c2wsIHdoaWNoIGV4cG9ydHMgdGhlIGxvY2ss
IGFuZCBkcm9wIHRoZSBwYXRjaC4NCg0KSSBkb27igJl0IHNlZSBhbnkgcGF0Y2ggYmVpbmcgZHJv
cHBlZD8NCg0KUm9zcw==

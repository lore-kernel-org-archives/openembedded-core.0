Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11254.1796133631098359683
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 06:00:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=fiKBeIVw;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=fiKBeIVw;
 spf=pass (domain: arm.com, ip: 52.101.84.49, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=NONWAWinfYEfcqm1tnL7mRzTkYaEUKFt3xG5Rqiyseb/ZVUChjeg07O5yN23oWmX1NIj+In6UFG/UTwt4lhCZp0K1X7X5c0r1QhHtK0rWv3oeB0TaPnG1VB2s5D4CSW1FJRfvLcdBlA+TCQMtZyjDmTL6K/wHZbT6rOHf85zJZU58zTw1RMZ2N/k/VidFPlXlBXhEHLsq0EMqAereN4L7D+TMwY5LYw/XggE33r26f46k1sqbXq0Z19N7Dexpakq9gZHg8sNOW+Gfx4llwBK1NR0zSBIxEwQKuSrLTIsQp28EwySbqJcstpuHaTHykXDDB5m+GEFENIUOi33jCO11Q==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X1LjN4Uctb22cYxLBumds55nfaAurxKr0ameT2Iao04=;
 b=lpLXiot5SAeWIlNbNz5XT79bia0cZcN7+ThkRW6ul6ZsjGFo5KH/IdyhIDxItVhecUCVq9GDhubpXM/QdDYeAD/Sr9u7m4CjXFJOuZJbBjZxvJ0hXGUUP3+wSUaAe+cm/5FVHONIgSK6EnE03MFeuJVBYbwjDVbfkr6QuWBddnz362DFdc1jcbgGWZ7Ck8mOPyvm5vl1RZrLhHitlRZSyPaRiGmaOEdQMYFU0rboRVhLdlqsa41xG1O8tbWhRts6v/j7bgMn4ICxUy1p3C3V++serr7q0ZN5kY7btccLgo+Hw5zqb0/QvlBNtQmNYZ5lPm0ua4obrrdEoPFafzMflg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=est.tech smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X1LjN4Uctb22cYxLBumds55nfaAurxKr0ameT2Iao04=;
 b=fiKBeIVwj1l7zQGolAdl5CVOYhfBHuSI12tMxceeZL0uSrhiNiS36OaqGErdiGYylg941RAhrQQUGr472L0V0xq9Gqd/np8RGZZwUUoZwIEcD2WJQ/zalMi2jScj9hUpzDZxurXnWUqMUutbXyNhxwtG55Ing1j/j1ntnSNPNf8=
Received: from DB9PR06CA0019.eurprd06.prod.outlook.com (2603:10a6:10:1db::24)
 by GVXPR08MB11036.eurprd08.prod.outlook.com (2603:10a6:150:1f6::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 14:00:12 +0000
Received: from DB1PEPF000509F1.eurprd03.prod.outlook.com
 (2603:10a6:10:1db:cafe::9f) by DB9PR06CA0019.outlook.office365.com
 (2603:10a6:10:1db::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 14:00:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509F1.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.3
 via Frontend Transport; Tue, 1 Dec 2026 14:00:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ETXIK61kUaTYq9jVx8YK2bbfZspQpHKDV1dwwaUgV/Uzz/LO/p5A3oxfqSVW9JY0bNqFKYuvy2xYl9gCM36PZFJt2GhgPw7eMD6d80nfBot7EwH+UmF9a2xj9pkdj21zE/rBVFUsFTiMPeuSKfpTdmpmac2wxcowZLzG1Vzz91yGeBGBTsizW5lXUc/MY/AKBcFPTwAzEsb3Zcq6smqaJrThGcuLRzw+PY4l78p84x/9xu//1YIZzLdgXsADt6ELEK0CZSYdeugfaL70a8qQDePon+XOuvKbXbOVhntr9FsUhwl8PYvbjlWbRyQBnSmAzp7g7oV+QFUYV8G3WknqVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X1LjN4Uctb22cYxLBumds55nfaAurxKr0ameT2Iao04=;
 b=WJwzjNPynw+SeeMRx65lc12/an3VRIm8GcyMwFhhYtoNEC2bhepUkw5NZehv8Mf3iUClXgZF9YF0MOOf9wb5ILgKLRtrYp7tNrEzBtdb0J3zW6sx7U8yOmZHV56IKkaG7wnturDI9J9AayFDnDYy7NJHdXBIY1MajGAgD0/lEwUHy3e3rSrIlTgMiso8nJsqYDzWZSPFTe1aivVHgK3ud1ZiKIyGhx5g91BHgTn9cFptLMLJG41I0BDep+KNEj7LLggQN7AOnXrsT7/7cJDQr9KNul1oq9UWQqVfjjrc6wS27x0e+q7Jn+3ew14yPAwCQ9WNZL+9fHzerhwLxx1h8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X1LjN4Uctb22cYxLBumds55nfaAurxKr0ameT2Iao04=;
 b=fiKBeIVwj1l7zQGolAdl5CVOYhfBHuSI12tMxceeZL0uSrhiNiS36OaqGErdiGYylg941RAhrQQUGr472L0V0xq9Gqd/np8RGZZwUUoZwIEcD2WJQ/zalMi2jScj9hUpzDZxurXnWUqMUutbXyNhxwtG55Ing1j/j1ntnSNPNf8=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by DBAPR08MB5704.eurprd08.prod.outlook.com (2603:10a6:10:1a1::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:59:39 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 13:59:39 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "jaipaul.cheernam@est.tech" <jaipaul.cheernam@est.tech>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 3/5] dbus-glib: upgrade 0.114 -> 0.116
Thread-Topic: [OE-core] [PATCH 3/5] dbus-glib: upgrade 0.114 -> 0.116
Thread-Index: AQHdgMfbC1LZigHP+UyncfGOkrGuirdINswA
Date: Tue, 1 Dec 2026 13:59:39 +0000
Message-ID: <C2A53654-3779-4CDE-AF31-BA87EF3DA224@arm.com>
References: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
 <20261130123838.40497-4-jaipaul.cheernam@est.tech>
In-Reply-To: <20261130123838.40497-4-jaipaul.cheernam@est.tech>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|DBAPR08MB5704:EE_|DB1PEPF000509F1:EE_|GVXPR08MB11036:EE_
X-MS-Office365-Filtering-Correlation-Id: b2362f7c-3909-4dd2-9e0e-08df4fb36a94
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|22082099003|18002099003|56012099006|11063799006|4143699003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|38070700021|10067099003;
X-Microsoft-Antispam-Message-Info-Original: QtqDFG4j5FvsW1Lx+lRQ9hKFYumWV4C710J/uvf7HaHWZ33IFCWKWjUGENbtAU5EZtEB5ZQs/GSDLSBR4SU9S3142fntaZj04czPlP9koCY5b5viK9cqky3GKVewX8UcgiAsERgGewjcMO9rkf8QSqb3MEjirGol0FI5JWZrWACQZrMM3Gtjzql8LXi2bK4APj5qswyjY5jXLQsIAhcRXt0PT/qdsER9yrVSprue5oSEnGiQWxQYxU4rA0rzKZaJdikn/zDY8Fuy5jUzt8rupWFThlodL54nGOif8GK1vlusB4DNSer7guzNq7um+2LK0o1PMz9TftocBWiZo6jY0Xfx5waQpyV8EAs/Vx4MnScAxD+7T0DBefu/vmJ8rL8461YOPvDXD332SfoDPyyU87Z57LuxtH7SyhAqwhEGOFCxgzrs4mxQuR9RmpeyiEt+bQQahBz4vKmDwjAl2KcsGKvyF5/Frs8nnMN1yq1IuGn1GDQTVaz8JFwkXbkMQs/izaYRCR/MoskbKA2vbymsGaSYDAfTfFPuk3tHzTOiqnGmVUDJdimheZM9odU2GU1a6LTgNECxIQpLngRU+ne88BAfio1GB9htRApIsPdhVl+Ra6sP/RtTQ22ygNWq+p/Io3AhFZ4aWLbLVjRdtY5sdStNw6Go7DXRRLgzhcn46/xXWG1Wph4na/4S2qxI9oGxO8+nmkL/aPWYVvuYXhR/YJYasf/qTp493t9YkiGJN5U=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR08MB9410.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(22082099003)(18002099003)(56012099006)(11063799006)(4143699003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <6FAE192EBFD1EF4DB1716E6D49672FF5@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OLWZoC27pJnJeKnWt07KeiHUUszfcZwTEufhgZJumObHkRcm3GVfyGzgu2TLZ5lAbAO34shmBd9oM5ol1u1+5Bg+q3pR31jVYsLpTCT2rxVehAbG+I8X0m1hPg8J4ReGDWw+nrxxbKcBzkVwo5YKJIzr9KPlWi4Gx+jpWS0Re2xKtj+uMvGW/7VcEDcKX1plPTz+++iO0psbfVnGbysZ82V1xGIcuqtf5lkhm9OmUu9pk1w/oIlvB10Rk0mc+GLp5X237VZcxJIJ3jOD4v/uQ9rOYo9Zgpgy9JSl6YZmAlp7vpY3Ujbvm/v4J7NetmBzSVnFqiSQT7uF4zLnPCv8sA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR08MB5704
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509F1.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 54814c88-7868-4b1d-5df9-08df4fb3576c
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|14060799003|82310400026|376014|35042699022|56012099006|10067099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 29V+iXbAzMCYG0wZAouuY+PxN4e8/XZ5fI/j8SDWpsCErf7nzjez5wOc4zvlzrMdjxAUY6cZci9VlzYeeQcGhiylc9zIRPq+9Xq2dxLsY/mOyOpErCrw6rSFx4yH50B5nuTEeX6OXNkMh2PSphicA9owavBmucos3/e8saS+xIcvmQNs5y2syZM++5RlJH1BduKffXkkBPUCqGNRup7woY5I7J1XoALpobib7dMqEGs5HvsT62lx6yRLTNdZcO0521F1gjfopeFZ3xaKbPs255NMLgBuSxh4DgnjDGKolTT5qgIuY0TywiphrD4G92p/T6FdDlcLoPxT2GY4RpwwiKiwsUAl9n3kjLRcKR30fUi1puhZX3cIk0gByT6cKwNwNHhNZh8Gwl9CM3JRbVh4F+Jo8RIraRCHwTOMYFyFg9bPoCSxfWtU3eZpEdz9ND1zF0a6r4X85mwcOu/IS3FIrDJqEqJmG0pqdY3rezHcWu4B+9ZYAzWE9XZDfCkVBuJeBbDEbp81/2XQrYm3bSI2gQwG5BklBkoyGUR5vN/N5tqhFjpNRzzwYDMJQ3vaqE+XKJ66Dto5jlv+EtKeScsHBo8rjWwuseot5vvd/IXe6CheBSYsKneDd7U9DDeGgrANYtHtWVNSDZ7WoB6aQbV0GZuXQnIvvRuDuQROR7CznnNv0jCi1+SxodmJYzKoyRh9ZMMXaB/Oz+6lPq1riHKfEg==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(14060799003)(82310400026)(376014)(35042699022)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PgtZVR03PlZN7Z4sLyFe5H6nd54lUNL5nWG+oJz0ozCLiksX8qqvzGLkJkz2DtzBJuo/Rjjt9/OWTm6/by5NyBGwp/D1o2Bc5sriLBV06Y31OpVK90dxPUAgFEEfemDNPOnLOwfbaRNmGMDWj85sqFTTyWbpUQk2/aEaX32vAkqk0rkfQ4qyPklQ2bgyCDYzMNt14SENSDglrgboW1Xy3cM0sx1XQpADyFX93PyrPgQcIjaNNS6cRblqp7D1AwutkdJcPk5PqFDpxMqOFwfHRRcs9B5ftv6aVubv3KltDRIii5u2tF9bBIGXy1CNfzI8DfNcSq1MQU+jL0Df/t18GdtMXI64V+GiQbMWvC0esuKXVfh9RkvFBmrF7PLyX7zBduHek5VOlIwcGzEFywLkY6ds8pKxBXLDnyCQNpMLR+juStYfCEMrqAp5fnRFB+y3
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:00:11.5206
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b2362f7c-3909-4dd2-9e0e-08df4fb36a94
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F1.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB11036
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 14:00:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251735

T24gMzAgTm92IDIwMjYsIGF0IDEyOjM4LCBKYWlwYXVsIENoZWVybmFtIHZpYSBvcGVuZW1iZWRk
ZWQtY29yZSA8amFpcGF1bC5jaGVlcm5hbT1lc3QudGVjaEBsaXN0cy5vcGVuZW1iZWRkZWQub3Jn
PiB3cm90ZToNCj4gDQo+IOKAoiBEaXNhYmxlIGJhc2ggY29tcGxldGlvbiBieSBkZWZhdWx0Lg0K
PiAgVGhpcyBpcyBhbiB1bm1haW50YWluZWQgYmFzaCBjb21wbGV0aW9uIGZvciBkYnVzLXNlbmQo
MSksDQo+ICB3aGljaCBpcyBub3QgcGFydCBvZiBHTGliLCBhbmQgYXBwYXJlbnRseSBkb2Vzbid0
IHdvcmsgYXMgaW50ZW5kZWQuDQo+ICBGb3IgYSBkYnVzLXNlbmQgZXF1aXZhbGVudCB3aXRoIHNo
ZWxsIGNvbXBsZXRpb24sIHBsZWFzZSB0cnkgR0xpYidzDQo+ICBnZGJ1cygxKSBvciBzeXN0ZW1k
J3MgYnVzY3RsKDEpLiAoZGJ1cy1nbGliITUsIFNpbW9uIE1jVml0dGllKQ0KDQpTb3VuZHMgbGlr
ZSB3ZSBzaG91bGQgcmVtb3ZlIHRoZSBiYXNoLWNvbXBsZXRpb24gaW5oZXJpdCB0aGVuLg0KDQpS
b3Nz

Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.59])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.161.1796318111022857865
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 09:15:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=gAKdEXmO;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=gAKdEXmO;
 spf=pass (domain: arm.com, ip: 52.101.69.59, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=MoR5cjlppIWP43ezHO8By7H6B2tfYtQ/IM7AAt07hguxr1ht6lGHdG5smezUsVMzetApvHL1bfuGlnxJfjmiVBDX8mXzAnkQMcMO0srFc9mlobp1IlT88qZmtk3noeVF0gil7aY3kvhEEDNqVtLiGpixs5asPFQLHbOPdAdST/kMUb5jOHDKq0jKhD9mLloueNeQGq1Usp+07UWSsjKX+ZltUsuaPqHWrE8Bc7rpQnExs/eaq6BWezOUltO1/ZBaj8IUSlH6b2BAWm40MLSg9SOsNYkxMdCia3ISVn+hpLFRqcMApEJPP2iYkUQlDguaUToclBfY2PeZIipBHjd1mg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j1MuNgx+a2NSgW1IXbCXZIQYxPQGMQS/pZaR7LwLTtQ=;
 b=AklvlFsgL4KQOBbMmX7OSxDpkUesgIqRiQp06g6u5yCmZe8U05ntoEoi9s5iCm0VpptSaUl7WB35qvqWY5rSUAJr1V8EFo5lSCbTMK0C6F7+Y8YMqBW3nGRKtR5CaEiA1ArNnkcF8mJ0PR4vJczd3UmsOWS3HA5p2vvUcqGVmCJHBO2DtPYxSz8L5zDUzxDaXUX4qSuhLfotzb9Zjx0X/49ZNnSsYGXTpcDmBqLkGpXDhKrREE8agSbGJcQlsWeS7MMDZQHGgWKLX5zyzBRWlXcJS+SSOn+5NcQOqRg3vv2tHZtKAGk/G0SdD8uSD+p1+wDgmnQI80r+r4KeDhwYvw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=baylibre.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j1MuNgx+a2NSgW1IXbCXZIQYxPQGMQS/pZaR7LwLTtQ=;
 b=gAKdEXmO6PPwiiVrfvtTZaRfANz4vcQ407qj2x4zHVSDRWM5lYNo7tgQ1oEYthET4pChlpy0nNZ64my2BGM8YNzOA6Q17ySttjloNc322Li3vKpWPb9BYnBMvG2FzUI72U/XxNN3umACNpf6zCPnCX4vi6ixnmRZ9+nIIugDJI0=
Received: from AS8P250CA0019.EURP250.PROD.OUTLOOK.COM (2603:10a6:20b:330::24)
 by VI3PR08MB151736.eurprd08.prod.outlook.com (2603:10a6:800:37b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:15:06 +0000
Received: from AMS1EPF0000009B.eurprd02.prod.outlook.com
 (2603:10a6:20b:330:cafe::9c) by AS8P250CA0019.outlook.office365.com
 (2603:10a6:20b:330::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:15:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS1EPF0000009B.mail.protection.outlook.com (10.167.242.72) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 17:15:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CxPNFvAsWKuD1eeNddikthDB3QvGK935MG4+PvgQBZrOqcpIgciYUrJNv4jz7PzTFzjr+Pl/tgxmo91JMb5Y50SsxCLRuRWMAkOZF2OVuhKyIpjMNbVYNcmeP5vs30cF6ceGdskBIDYIRJAMlZdzGhhh4pFufr3AY4nF2uOtJve3kwC+4EjruK/qmlaKeQc3tjumcJStxSscO3d8fkVWeT3C3aLlfrUK1irTzEQ7vHR+1ak2fArqmKaJbeLA4PlD0nmX9z9z4XxSFljzPAxvUY3jifcKbljg6QwDxuDBHOZ6UzW8Uu+zCGX+QGcDRVmpgcrhlsXKr9ihmwJoYH+RBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j1MuNgx+a2NSgW1IXbCXZIQYxPQGMQS/pZaR7LwLTtQ=;
 b=kh5FXjk2a5l6c5QZcKARKMq+nx2bekW3VqReXySJEEoAu1QFA6wjlxOiGBQliCi1OxOI4aBzor/jeY6cEMKUXuw9IOoleSkRTtK4Kcn5w+s6fqbA3EDQJ4E4MT9oROIVsQE5A3PGFLpSmERu0iVafh2CcgrrHPVFBbdrDfhe5zQE7ps77PotDiGtKafAcHHQaJg6qOJhpVylemMeWTDbOkmrExPMpUU9B2pyrB7o+ef4mlHMugGq9dCyNIJdURyrtlLp9oO5K3ngEM2ra8nvPVv33W0JkCgeFyIiEF4S6horuiTfQu5569azTZC5DXw1odrGD2mRWwzjX9GOlDAobg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j1MuNgx+a2NSgW1IXbCXZIQYxPQGMQS/pZaR7LwLTtQ=;
 b=gAKdEXmO6PPwiiVrfvtTZaRfANz4vcQ407qj2x4zHVSDRWM5lYNo7tgQ1oEYthET4pChlpy0nNZ64my2BGM8YNzOA6Q17ySttjloNc322Li3vKpWPb9BYnBMvG2FzUI72U/XxNN3umACNpf6zCPnCX4vi6ixnmRZ9+nIIugDJI0=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by MI9PR08MB962323.eurprd08.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 17:14:32 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 17:14:32 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "ddrake@baylibre.com" <ddrake@baylibre.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Venkatasainath Ravikanti
	<venkatasainath.ravikanti@windriver.com>
Subject: Re: [OE-core] [PATCH 2/2] mesa: upgrade 26.2.4 -> 26.3.1
Thread-Topic: [OE-core] [PATCH 2/2] mesa: upgrade 26.2.4 -> 26.3.1
Thread-Index: AQHdfoawAibSLPd/Aki3Jnvg/cztB7dLlmuA
Date: Thu, 3 Dec 2026 17:14:32 +0000
Message-ID: <CCDAB271-1CAB-4F1B-B0D4-C39645720352@arm.com>
References: <20261127154652.253316-1-ddrake@baylibre.com>
 <20261127154652.253316-3-ddrake@baylibre.com>
In-Reply-To: <20261127154652.253316-3-ddrake@baylibre.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|MI9PR08MB962323:EE_|AMS1EPF0000009B:EE_|VI3PR08MB151736:EE_
client-request-id: 318fe0bd-dbf5-4e85-bc77-fe5f45d529f1
request-id: a33edb4b-f118-4dd2-433b-08df5160e5c4
X-MS-Office365-Filtering-Correlation-Id: 90596c37-9aa4-437e-bde5-08df5160f9a3
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|4143699003|22082099003|18002099003|3023799007|56012099006|10067099003|11063799006|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original: 42nuvasME8+ZtpNkmNfTFqjKCbtKM4a/TOtgK+XbIvHAaCM4diYU6n50JQriPU7im4B3t+76yZbkxqs+pT1qdOzjJ4xTJAsWuMEuej5BtbAIuxjwt1BcCzJvSDBHHdoNCBXw/QlqxyJwZA1VtmDq3mXObMF1wL/a8EysaLI82YPzSQP3tSJpIqKcgjDJ+4it16mX+aB15Y3xCsI1cA/1BvPiJPy6/qstAffbfUZAYTEa2eYOe/Reu9G79himT9J6wHLAJwNB+DtfsE9FkCGmPBx+GID7qGXBoOG+teul9S2yX0SrWpr1eReMW6w917jbvN+XmCVjWnJN94X4G2Uad7WEHjxhf0IMUlkwYqRD0K/UdPX265SAwD+sWaBWZiMxfJV+ieEJz7y99+P3J5ZRDPyty6oWC8TdyY+kG1GVoj5zZass76bqn4INhHWwEWirL0/LdHMP+huOvj7/iLMuhjz3wFOYjaYsQ8TY0xwmHhFAdBxgCAPj+rvDbv7cXPe6NU156QsY0Hps9UWxcX+e/qVso9T3yEzJQlOYXXnrytYPzug49g9yiq6semC+C3jKsfEwlUXRVmbnGyvGMaDaFdRtRNH6aIiCkCmQCklhFpm7CceuFjCqaIhpKAERzn2SFDCnwN6Kkx32KB2TAcX5CvyXfQk4k3XmU6dfnyUguEf4bfL9XxpjjsXkSs6CVDZ0OZZSG8tj6zMCpMc/8Bfbx6jYW9fg28oYk/HTnM2ZHAk=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(4143699003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(11063799006)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <6DBE09CB6201C84E87FA175F8BF49470@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NNkWL3WSq82WcBQoTKTsHOyIxb2H/o/GmUrXjGMoENbaMLqhmd01FRAW2KeTxYpOHj7keZbDUfBwY8cG0RPlTWEFz6RdnFrDATJW7ZfeXe+flEl5xurGnS5QEgw1wjJzvutr92M28QjUXNxLYaF9dKJIQv17/rmQ89ZUmLYaLWdiPl8vK/6KNwYxWp1sHzp7TFUqMdER33ds6qwIS7YIEk371t/YJ++bblGkIis9MlZ9bQSSXeP1Fuor5l43DfvAEZMq1MfTeSKeHT9T2ryF8ffbyzPs0C9J1SchOfjpEL2MlI4gHlGrsQZToelNNwC1qQK9EKCxK91iqxu/k9OGUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB962323
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AMS1EPF0000009B.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: a33edb4b-f118-4dd2-433b-08df5160e5c4
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|14060799003|82310400026|35042699022|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: wB7zRZ4b9suX6yuEzipRzhxOprowGqbE28EyRZlm23pj09SEKmPXJ/C72J7NPzeXkpyzKGNJOmCEdgZ5XcG1QGNWNYZBmyiAqO2++yVhelF3imzntp3FfZFKoJbEImXi4sMSG/S6OT3TOkgofYGVU0thjDzPArLdQtyNXre5nOvAVQ9C0d6mdJqa53c4Dgz9HFVloxKPpRmxNjVQqZjT/B3yGkTS4jrR3m6QpNN6Ymlf/J+TE8m7xkwt9sku4TFqOVktD2adr64Hq6RWoutI+lM3a2lmFS6Ooo0tnYnroaQhQIfR5HB6SbB97JSUuzIi9EefSOa2Rdgm/+eHxKq3qy/avHjc1rTKN/+y/iGwFv6IRuPM1mGqCZDHaPV/Dekh5VFTR0UpknOe5LWMuBkZ+aFrQykCRe08dUcjaMXifnbHbi1pcKwI0SXVbow+SfSdgyEfd9hOYrIGkfIBb9ijlUOvhwHLzisPzfYpmwpr0sU1a/8fs/MBXFpyFVAeXCi3RdyzGbTm4cEyI//Mo6BNdQnxVsYddE44v5bsU4gYzDnRgkK75C1Kh/4E4uFN9hD/2GdN5kqRkQDInVkzoNPKTqhEIoyOzO8PyXYwZ5RiFJmh3Zb3oFhe90fOl3RW5ABSRTsrjA62dsQrFINq5hX2RG3ct6PLYs6GnoMgnL2g4xk3J9nxyouhji2JZHSI17yWlGdhEsiicN2RMFb3YF7T4A==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(14060799003)(82310400026)(35042699022)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Z8ITsuB2s8ftBC7UdoxoDRTwTfmthTbdY6QUpjw5EKCaObVU9bV+EedFMdYYtMfgwOiOa1T1HyeUQIWYDs67x/pNKPvmtrVvqmBgexWbc90u54RKGfQjUwsqtbY3fgzec3ujV5eOVE8nDqKD1/elkhSKDfHcqxqexXxsufflz45gCkhSQLOzQpwJ0+UU2zjP+WSI+Yj408T3gi59KargwK1/FJcOFDmY3ME1fEb4enBLCqJgd4HG5rd8IhQ57GC9nDyzVVupfxYjB+sFqPzvGk6gf8F3YFAMQ5ppwcM0I3Ago8mZbSv/rVfeUWi65QpD36itslIQqF6FrObHd31LRjGB+g1xnYiRn6k5v3qUNxVTkxUxZ+Sa8WK/6oEdgqt7tgel+BKGXudSRzAij1YIUQjPrfdIenpLEwvSJkU12sTZea9QlRrsVZvsSgNsLmPg
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:15:05.6000
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90596c37-9aa4-437e-bde5-08df5160f9a3
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF0000009B.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR08MB151736
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 17:15:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251908

T24gMjcgTm92IDIwMjYsIGF0IDE1OjQ2LCBEYW5pZWwgRHJha2UgdmlhIG9wZW5lbWJlZGRlZC1j
b3JlIDxkZHJha2U9YmF5bGlicmUuY29tQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+IHdyb3RlOg0K
PiArVlVMS0FOX0RFUFMgPSAiZ2xzbGFuZy1uYXRpdmUgdnVsa2FuLWxvYWRlciB2dWxrYW4taGVh
ZGVycyBsaWJkcm0iDQo+ICtWVUxLQU5fREVQUzphcHBlbmQgPSAiJHtAYmIudXRpbHMuY29udGFp
bnMoJ1BBQ0tBR0VDT05GSUcnLCAndmlydGlvJywgJyB2ZW51cy1wcm90b2NvbCcsICcnLCBkKX0i
DQoNClBsZWFzZSByZW1lbWJlciB0aGF0IDphcHBlbmRzIGFyZSBub3QgZnJlZSAodW5saWtlICs9
KSwgZWFjaCBvbmUgdXNlcyBhIGJpdCBvZiBtZW1vcnkgYW5kIHByb2Nlc3NpbmcgdGltZSB3aGVu
IHRoZSB2YWx1ZSBpcyBldmFsdWF0ZWQsIGFuZCBjYW7igJl0IGJlIGVhc2lseSBhbHRlcmVkIGZy
b20gb3V0c2lkZSB0aGlzIGFzc2lnbm1lbnQuDQoNClBsZWFzZSBlaXRoZXIgdXNlICs9LCBvciBh
IHNpbmdsZSBhc3NpZ25tZW50IGFjcm9zcyBtdWx0aXBsZSBsaW5lcy4NCg0KQ2hlZXJzLA0KUm9z
cw0KDQo=

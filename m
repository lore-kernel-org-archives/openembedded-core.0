Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8849.1796393011132709046
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 06:03:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=EuCJ+fzu;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=EuCJ+fzu;
 spf=pass (domain: arm.com, ip: 52.101.83.23, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=l8g1lWfDTw5bKPzevYThr9hnVGoEdbhBJyekMt74mFtyovtBY0v6ic0/sSb+Lu+Hx1tR6jpVUBNzisFS7BKM+B/dmZsq0jWKDqSQSdPwMLzdZdTQtKS1nuHXR8bYeYN/NWwvTMLA+snzAqh6O2I1D2BJSDvwGb5msSm/EE7AKTvoTURtbXb9ZltFqEbX6FzOTCxGYrEr4sL8q6PJh1tzpEBdPyoZ2YEBVeGBqGkXuxN8OZwIY5g7ejZhWlfjAxEdW2uhMMx0MSrPkHwg9HcaNs/ehDh3PpWO0Mae7ppVV3dlcI0lnqVvZRxWL1o6x5JzBSrgkcHGkVYrO/IdFMMIhw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BcYut7dVpbbaKo3T2qKWnWH37habApVO0CDWxPtiVBE=;
 b=X19rjIe3G2YZrkHCcS+1FpFgsMlKM4VNPBGsri1uvEESPF6EhDzUTapKAUP3yCYAAjpa1TC1KJjbU4M9tufHGjlvFwN5s7JxroRuAQ13izmxdA9O10wSHb5v/P39z4cIZq7WikeaV28FQduZ+AxwptIvXrMKJxXeYgDXqcZJJnt8PSLYxIEtSZ+6aNwUJGqLGgEOPXjLeEIwtVL0fmesfxOeUHLNElJsHAUK8rSzkLUGqv6dCQrwIoKx8YZt2UsdbH93iHyXnIidHB0yLsmqJvxEmciTFSvD//LwtRFxi97ctrcWqenInW9Z8C0hYha94AgIFHgyrc054ybv+t7PfQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=gmail.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BcYut7dVpbbaKo3T2qKWnWH37habApVO0CDWxPtiVBE=;
 b=EuCJ+fzubiSW1XGSrMq/S86cTIWeNP31Yv1oPSyMQbGvam1bRl4AHRW+psCUpgCLdyTDTh00wC0d5sJ5CainphM7X+4Txd3EuN0qel9gaawbllIig1ciF9u9XnfWWRUUWwxgFKQmoSF5NsuyxLXFKUVGAVsb5qUdrAd2AtLnC1k=
Received: from PA7P264CA0346.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:39a::20)
 by MRWPR08MB11729.eurprd08.prod.outlook.com (2603:10a6:501:99::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 14:03:25 +0000
Received: from MI3PEPF00008555.eurprd05.prod.outlook.com
 (2603:10a6:102:39a:cafe::5f) by PA7P264CA0346.outlook.office365.com
 (2603:10a6:102:39a::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 14:03:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008555.mail.protection.outlook.com (10.167.240.9) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 14:03:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hGVB0R8Xxu5vH9b4QU9oGDJnBo/buE/889SefDGqQu9dN6acszpgSHAgnT7yQtp5yxvNuOLy6MswtR+5kPsTcjRdgfvD5Q3ZVWox/NjcB6tUZ8VlTfvpfnGkbbcOEle2URxBb7QtIrh9r9ucIt8rjqh2oAorRjYYlepuatyVSi/g3tC65rymgO1qEuwIxaU5XSC3OTcee8c7uYwHqSTqLP9SxgL7MKzmO0jQQLqzJpJfpjgKdolne+UE8H0Q/LTMgstYXdAN1ju7i4zNThtMmX3RZ2YQIyPQDKTOxy/Aaf5rtKtmfCd3uLLSzNFpWBEx5V3nEtPjAREBiIG11WQNEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BcYut7dVpbbaKo3T2qKWnWH37habApVO0CDWxPtiVBE=;
 b=fGrk9MzTCZmUp/O/1/sq7wISuSwIfqrdt1/b6a4ObEfU4BKw7javlpwYMYYzGc+bgPN0w2RwdfJqb8rdbkpmxT31NkNcuU0VIsNAghYw64hPzUY/rjB9ZzhPgsVajAYcMNqP2vC5bJf3SoA4qla3AbSPBhDe2mXPz20riNokd2Zj9bJoRHACfdQ9vNpDoihH3YOXVYGqB+/rZDOYzfK5ihJtVMMca8CaAFwLgHKtLQyfa6qGJ5Kex5fIO/+L3/9GwO2OWx+XpmEderH8p/0SpGzBaUX4hygYkP4B65Lo/ocMe4fDXJA/qz1z5wv2Ti8fJ7FfYFkfAW9MWUdLsyngUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BcYut7dVpbbaKo3T2qKWnWH37habApVO0CDWxPtiVBE=;
 b=EuCJ+fzubiSW1XGSrMq/S86cTIWeNP31Yv1oPSyMQbGvam1bRl4AHRW+psCUpgCLdyTDTh00wC0d5sJ5CainphM7X+4Txd3EuN0qel9gaawbllIig1ciF9u9XnfWWRUUWwxgFKQmoSF5NsuyxLXFKUVGAVsb5qUdrAd2AtLnC1k=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by GV2PR08MB9232.eurprd08.prod.outlook.com (2603:10a6:150:d9::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Fri, 4 Dec
 2026 14:02:48 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 14:02:48 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Martin Jansa <martin.jansa@gmail.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 2/4] pipewire: consolidate install task
Thread-Topic: [OE-core] [PATCH 2/4] pipewire: consolidate install task
Thread-Index: AQHdg+7dn2/9lxVchkeonHoR7CaFa7dM4AAAgAAIXoA=
Date: Fri, 4 Dec 2026 14:02:48 +0000
Message-ID: <60AC0E3C-5B21-4E5E-9936-A3CB8EE6DE13@arm.com>
References: <20261204125546.3472805-1-ross.burton@arm.com>
 <20261204125546.3472805-2-ross.burton@arm.com>
 <CA+chaQftF1D5iN6ao=g2xu2o01M1pSqs-9ZtszV5q_3obF+n4Q@mail.gmail.com>
In-Reply-To: <CA+chaQftF1D5iN6ao=g2xu2o01M1pSqs-9ZtszV5q_3obF+n4Q@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|GV2PR08MB9232:EE_|MI3PEPF00008555:EE_|MRWPR08MB11729:EE_
X-MS-Office365-Filtering-Correlation-Id: c5b6dd42-26b5-4667-1b10-08df520f5cef
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|376014|4022899009|1800799024|366016|23010399003|4143699003|6133799003|18002099003|22082099003|11063799006|261009223027099003|56012099006|261102123227099003|261026140227099003|10067099003|261021121427099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original: hhm6D2LXQ9F58aYH81QnrkkbuveKcKwPKy4Ed5D/EdKw3x3w+3ee/2+HpduUfr475Opa9y8SsqfNkVO7fTQFAmpoe34/jn7HmDaVdbltynrBiwoVy9wDPfWSqQq/RAKjgLYl2lN0WtChn66x0S2B2IB0VYH5qA4D4gIJNbvDA8HJVyNltjP9oFAK/odMWXaSPCYNDY+Rv4J8wEYgR4AGly6d2Qx784BuKn0RLea2kyH2i0+UKlDDGB0t0mA1VjE9t4IWm3StpakF8ZIbJHM/TGfrSrJSr7dP897gNN9+qiCimyEqCQaf/eJlrIMFj6cGHLoXPDc0WqPJ79gIPlavUSQSxBLQNWTb2IvuxDS8YDaQCgPjppb4cR1vxu3yyG9yK5xAfWcTGsFKb1mKHJgumn34kEQva74wEJPbwwNW+YWeBzONS9AZB+nQTUIVUO8WTPjcZY051eTzdLbuClUyXRA0NYdENndvFBJsTZ7fLo8NUZ6OAX/AWbYAqldlP05LyrejKKX4czvytVcvVtc7WTVCKtZqiv/a5CnigAQ58vu/X3sPzfTOj0TYE7UWLkUyUCG9WMf/sDiTkzjy6iZ5bgk7aaY6Vb9duOuObSo42Pwgl/UjgNSiJXHLfVmqos8j/Wgh4d/0E0HuHLj9jgYlumtWj2pFdS0Z+y586eeN6fQ=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR08MB9410.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(4022899009)(1800799024)(366016)(23010399003)(4143699003)(6133799003)(18002099003)(22082099003)(11063799006)(261009223027099003)(56012099006)(261102123227099003)(261026140227099003)(10067099003)(261021121427099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <7BFD5B1FF9D8F04796CAA9A6CA854419@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YMWK2Pr76UQZG2oqfMoR8/5Qq7nBDaRr77TwPq4UZXtylPllcLRT2BZNgM2H0WkT91wI64Cc/bOXeBuKYN6Fj03BHxwniDX1dZPGykfx0mTO3p7IaBrR5bOp0xzeckzTvy6T3jbQSvrmcd96sjA4QSvHAPcVlWnHb2BuFACI/mxaoI7mz79L2i2NNjAm8azMa0/4B4WgIzjUPRDtxwz/gcxWkSxEC6L27/Vg2kv2SXPDpVv0Dk/2T7UXVEx/MoAmahRlZ0tYdRhleRszDOQkfavQchwm/zZgMhKgSg8qWKf77v0/dRKKsCnFkpPS/u8LH+4DOxyE7Gl6454Mdm86MA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB9232
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008555.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 870b242e-6bd8-4129-ea73-08df520f4738
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|23010399003|35042699022|376014|14060799003|82310400026|4022899009|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: BGSEXVvkO1H2BltnmIOR0DGQA81cUvmwQcYf7FQX26pp9InpWjoI3ZFBL9XXdsQxxcd5RoJkwhK4l/Ggwc3nqhMmYf7795JUB0Xp9W83/XSja6OgSKCwAXZpcMxzQwFQQWj7rslSw11iu6Wgio6cH82/1t1A4ZnT9znFgZyRMM8Aq/VaVxiiLpJ3Jqn0enqqqFb3kHy0/l9GKkgRfsqJ2kuELd9+/2oaIpD2qHwNUkAXK9kB0NZCJgX+g08Zp6BypBRmZZ7Nbo33IC2ArtZargKw35Udjd0jVPNFkbp8iAO9/6NO6xSpZZZD/ZXyOFjNScqDjE3Cu9mONfGyp6F586xIP62mtGAnsy4McfwVfdPsw4KfLhjacZsZU4zcWy1c3j6lQr/P0EfoP1nAUYMOSfJKXnCysIIfEPUaO37ziBKCFramcIy4x5Pd/L8bbAA0CTfS5NvXlEXIVejGl9IZ1XnYDkrd4tMPtfxJp4mrQn1s2cQwzDHL0GUgKCkHnZ/DHQy/PE1JiUx14S6JS/xKPZ/2U1yvAJyHRHOthsjipig9VSvX8sD4QVPPzVYONvI3OfLtBWTxToCSuxsvJkJO7NoSp9c0Pe2Qa62BPWUFnQU4LLOstOR908IVKSTK8agbte7/vw8HCYaG7NIrnRsc8+f4Ql+QBK2+85tBRfrJX3Q=
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(35042699022)(376014)(14060799003)(82310400026)(4022899009)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vdyvnz2nVWirRmL9bS6Titnnsitcd7bnnJXNufpX1OUMotMbdcOSkrzH2AX2VLi292Pnsju7ldwe86GjQXpu/nD+cZGSKP1PLyE5RrGemqHddNrVbjzWCqcsY8dRqzbIfu0NL3LcVFL5ilN+yzFbmzFmfyqGeUoZe9KfWxQGfuo1GoiHlbzViZKcG7aZcMWapGn4iGZDNnDa2OSEW0ZwognfxpULLarqD4m0GtEy9kxnQY51K3PzI6LLaTT3Nx0cVk0yGiN3hlT3y3CpQAIkdBWZZN/tM3TdVrYvdbQwriBpb3kxPbuS1zTaGHrs0lL7E5wZo8n6MNJtw61Pwij0hPj0dSbYRy9TlORJ59pCrE5Ifw5W7hesEVs8fgff9FJ+qVeQO2CDsB3LdQRlBl79PMULDKUpb8JCPY/EciV6cNzrcc1NcTNsEYAYFK8l11gl
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:03:24.5698
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c5b6dd42-26b5-4667-1b10-08df520f5cef
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008555.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR08MB11729
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 14:03:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251994

b2ggbXkgZ29kIDxyYWdlcz4NCg0KPiBPbiA0IERlYyAyMDI2LCBhdCAxMzozMiwgTWFydGluIEph
bnNhIDxtYXJ0aW4uamFuc2FAZ21haWwuY29tPiB3cm90ZToNCj4gDQo+IGlmICEgJHtAYmIudXRp
bHMuY29udGFpbnMoJ1BBQ0tBR0VDT05GSUcnLCAncGlwZXdpcmUtamFjaycsICd0cnV3JywNCj4g
J2ZhbHNlJywgZCl9OyB0aGVuDQo+IA0KPiB0cnV3IGlzIGFsc28gZmFsc2UgOikuDQo+IA0KPiBP
biBGcmksIERlYyA0LCAyMDI2IGF0IDE6NTXigK9QTSBSb3NzIEJ1cnRvbiB2aWEgb3BlbmVtYmVk
ZGVkLWNvcmUNCj4gPHJvc3MuYnVydG9uPWFybS5jb21AbGlzdHMub3BlbmVtYmVkZGVkLm9yZz4g
d3JvdGU6DQo+PiANCj4+IFRoZSByZWNpcGUgaGFkIGdyb3duIGEgZG9faW5zdGFsbDphcHBlbmQs
IGRvX2luc3RhbGw6YXBwZW5kOmNsYXNzLXRhcmdldCwNCj4+IGFuZCBhIGRvX2luc3RhbGw6cG9z
dGZ1bmMgb3ZlciB0aW1lLg0KPj4gDQo+PiBUaGVzZSBjYW4gYmUgY29uc29saWRhdGVkIGludG8g
YSBzaW5nbGUgZG9faW5zdGFsbCwgd2l0aCByZWxhdGl2ZSBzeW1saW5rcw0KPj4gY3JlYXRlZCB0
byBhdm9pZCBhYnNvbHV0ZSBwYXRocyBpbiB0aGUgbmF0aXZlIGJ1aWxkLg0KPj4gDQo+PiBTaWdu
ZWQtb2ZmLWJ5OiBSb3NzIEJ1cnRvbiA8cm9zcy5idXJ0b25AYXJtLmNvbT4NCj4+IC0tLQ0KPj4g
Li4uL3BpcGV3aXJlL3BpcGV3aXJlXzEuNi4xMS5iYiAgICAgICAgICAgICAgIHwgMjIgKysrKysr
Ky0tLS0tLS0tLS0tLQ0KPj4gMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgMTQgZGVs
ZXRpb25zKC0pDQo+PiANCj4+IGRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9w
aXBld2lyZS9waXBld2lyZV8xLjYuMTEuYmIgYi9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9waXBl
d2lyZS9waXBld2lyZV8xLjYuMTEuYmINCj4+IGluZGV4IGMwYWE0MjUwYzZlLi4zMTgzZWEzMzhh
MSAxMDA2NDQNCj4+IC0tLSBhL21ldGEvcmVjaXBlcy1tdWx0aW1lZGlhL3BpcGV3aXJlL3BpcGV3
aXJlXzEuNi4xMS5iYg0KPj4gKysrIGIvbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvcGlwZXdpcmUv
cGlwZXdpcmVfMS42LjExLmJiDQo+PiBAQCAtMTU1LDI5ICsxNTUsMjkgQEAgUEFDS0FHRVNQTElU
RlVOQ1M6YXBwZW5kID0gIiBzZXRfZHluYW1pY19tZXRhcGtnX3JkZXBlbmRzICINCj4+IFNQQV9T
VUJESVIgPSAic3BhLTAuMiINCj4+IFBXX01PRFVMRV9TVUJESVIgPSAicGlwZXdpcmUtMC4zIg0K
Pj4gDQo+PiAtcmVtb3ZlX3VudXNlZF9pbnN0YWxsZWRfZmlsZXMoKSB7DQo+PiArZG9faW5zdGFs
bDphcHBlbmQoKSB7DQo+PiArICAgIGlmIGxzICR7RH0ke2RhdGFkaXJ9L2RvYy9waXBld2lyZS9o
dG1sL2Rpcl8qaHRtbDsgdGhlbg0KPj4gKyAgICAgICAgc2VkIC1pICJzLCR7V09SS0RJUn0sLGci
ICR7RH0ke2RhdGFkaXJ9L2RvYy9waXBld2lyZS9odG1sL2Rpcl8qaHRtbA0KPj4gKyAgICBmaQ0K
Pj4gKw0KPj4gICAgICMgamFjay5jb25mIGlzIHVzZWQgYnkgcGlwZXdpcmUtamFjayAobm90IHRo
ZSBKQUNLIFNQQSBwbHVnaW4pLg0KPj4gICAgICMgUmVtb3ZlIGl0IGlmIHBpcGV3aXJlLWphY2sg
aXMgbm90IGJ1aWx0IHRvIGF2b2lkIGNyZWF0aW5nIHRoZQ0KPj4gICAgICMgcGlwZXdpcmUtamFj
ayBwYWNrYWdlLg0KPj4gLSAgICBpZiAke0BiYi51dGlscy5jb250YWlucygnUEFDS0FHRUNPTkZJ
RycsICdwaXBld2lyZS1qYWNrJywgJ2ZhbHNlJywgJ3RydWUnLCBkKX07IHRoZW4NCj4+ICsgICAg
aWYgISAke0BiYi51dGlscy5jb250YWlucygnUEFDS0FHRUNPTkZJRycsICdwaXBld2lyZS1qYWNr
JywgJ3RydXcnLCAnZmFsc2UnLCBkKX07IHRoZW4NCj4+ICAgICAgICAgcm0gLWYgIiR7RH0ke2Rh
dGFkaXJ9L3BpcGV3aXJlL2phY2suY29uZiINCj4+ICAgICBmaQ0KPj4gDQo+PiAgICAgIyBtaW5p
bWFsLmNvbmYgaXMgYW4gZXhhbXBsZSBvZiBob3cgdG8gbWluaW1hbGx5IGNvbmZpZ3VyZSB0aGUN
Cj4+ICAgICAjIGRhZW1vbiBhbmQgaXMgbm90IG1lYW50IHRvIGJlIHVzZWQgZm9yIHByb2R1Y3Rp
b24uDQo+PiAgICAgcm0gLWYgIiR7RH0ke2RhdGFkaXJ9L3BpcGV3aXJlL21pbmltYWwuY29uZiIN
Cj4+IC19DQo+PiANCj4+IC1kb19pbnN0YWxsOmFwcGVuZDpjbGFzcy10YXJnZXQoKSB7DQo+PiAg
ICAgIyBUaGUgcGlwZXdpcmUtYWxzYSBwbHVnaW4gbmVlZHMgdGhlIGZvbGxvd2luZyBmaWxlcyBp
biAvZXRjL2Fsc2EvY29uZi5kLyB0bw0KPj4gICAgICMgYmUgcGlja2VkIHVwIGJ5IGFsc2EuDQo+
PiAgICAgaW5zdGFsbCAtZCAke0R9JHtzeXNjb25mZGlyfS9hbHNhL2NvbmYuZA0KPj4gLSAgICBs
biAtc2YgJHtkYXRhZGlyfS9hbHNhL2Fsc2EuY29uZi5kLzUwLXBpcGV3aXJlLmNvbmYgJHtEfSR7
c3lzY29uZmRpcn0vYWxzYS9jb25mLmQvNTAtcGlwZXdpcmUuY29uZg0KPj4gLSAgICBsbiAtc2Yg
JHtkYXRhZGlyfS9hbHNhL2Fsc2EuY29uZi5kLzk5LXBpcGV3aXJlLWRlZmF1bHQuY29uZiAke0R9
JHtzeXNjb25mZGlyfS9hbHNhL2NvbmYuZC85OS1waXBld2lyZS1kZWZhdWx0LmNvbmYNCj4+ICsg
ICAgbG4gLXJzZiAke2RhdGFkaXJ9L2Fsc2EvYWxzYS5jb25mLmQvNTAtcGlwZXdpcmUuY29uZiAk
e0R9JHtzeXNjb25mZGlyfS9hbHNhL2NvbmYuZC81MC1waXBld2lyZS5jb25mDQo+PiArICAgIGxu
IC1yc2YgJHtkYXRhZGlyfS9hbHNhL2Fsc2EuY29uZi5kLzk5LXBpcGV3aXJlLWRlZmF1bHQuY29u
ZiAke0R9JHtzeXNjb25mZGlyfS9hbHNhL2NvbmYuZC85OS1waXBld2lyZS1kZWZhdWx0LmNvbmYN
Cj4+IH0NCj4+IA0KPj4gLWRvX2luc3RhbGxbcG9zdGZ1bmNzXSArPSAicmVtb3ZlX3VudXNlZF9p
bnN0YWxsZWRfZmlsZXMiDQo+PiAtDQo+PiBweXRob24gc3BsaXRfZHluYW1pY19wYWNrYWdlcyAo
KSB7DQo+PiAgICAgIyBDcmVhdGUgcGFja2FnZXMgZm9yIGVhY2ggU1BBIHBsdWdpbi4gVGhlc2Ug
cGx1Z2lucyBhcmUgbG9jYXRlZA0KPj4gICAgICMgaW4gaW5kaXZpZHVhbCBzdWJkaXJlY3Rvcmll
cywgc28gYSByZWN1cnNpdmUgc2VhcmNoIGlzIG5lZWRlZC4NCj4+IEBAIC00MTQsOSArNDE0LDMg
QEAgRklMRVM6Z3N0cmVhbWVyMS4wLXBpcGV3aXJlID0gIiBcDQo+PiAiDQo+PiANCj4+IEJCQ0xB
U1NFWFRFTkQgPSAibmF0aXZlIG5hdGl2ZXNkayINCj4+IC0NCj4+IC1kb19pbnN0YWxsOmFwcGVu
ZCgpIHsNCj4+IC0gIGlmIGxzICR7RH0ke2RhdGFkaXJ9L2RvYy9waXBld2lyZS9odG1sL2Rpcl8q
aHRtbDsgdGhlbg0KPj4gLSAgICBzZWQgLWkgInMsJHtXT1JLRElSfSwsZyIgJHtEfSR7ZGF0YWRp
cn0vZG9jL3BpcGV3aXJlL2h0bWwvZGlyXypodG1sDQo+PiAtICBmaQ0KPj4gLX0NCj4+IC0tDQo+
PiAyLjQzLjANCj4+IA0KPj4gDQo+PiAtPS09LT0tPS09LT0tPS09LT0tPS09LQ0KPj4gTGlua3M6
IFlvdSByZWNlaXZlIGFsbCBtZXNzYWdlcyBzZW50IHRvIHRoaXMgZ3JvdXAuDQo+PiBWaWV3L1Jl
cGx5IE9ubGluZSAoIzI1MTk2NSk6IGh0dHBzOi8vbGlzdHMub3BlbmVtYmVkZGVkLm9yZy9nL29w
ZW5lbWJlZGRlZC1jb3JlL21lc3NhZ2UvMjUxOTY1DQo+PiBNdXRlIFRoaXMgVG9waWM6IGh0dHBz
Oi8vbGlzdHMub3BlbmVtYmVkZGVkLm9yZy9tdC8xMjI1OTAxMTcvMzYxNzE1Ng0KPj4gR3JvdXAg
T3duZXI6IG9wZW5lbWJlZGRlZC1jb3JlK293bmVyQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmcNCj4+
IFVuc3Vic2NyaWJlOiBodHRwczovL2xpc3RzLm9wZW5lbWJlZGRlZC5vcmcvZy9vcGVuZW1iZWRk
ZWQtY29yZS91bnN1YiBbbWFydGluLmphbnNhQGdtYWlsLmNvbV0NCj4+IC09LT0tPS09LT0tPS09
LT0tPS09LT0tDQoNCg0K

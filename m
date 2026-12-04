Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.70])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6986.1796387218460134266
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 04:26:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=PSIDX+3k;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=PSIDX+3k;
 spf=pass (domain: arm.com, ip: 40.107.162.70, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=ahkx443Tsy9IIiVqManrU4F5dd2aTF6P2xj1ycuH8Owx8GVoitmK+Ik9EKuKSXS2plP+QrnA9NGA9gd9iKkvRARQd8BtuvTOGbjEoTIr4SYuTbxurRkd2/8dgCRbhJ5o7eOlyvj09ej+9KtGPTNBiM1JmD0G+StswUKQBxs2EVJ6Qg6a/wpLSxyTmS9a7Ru0pnZ6Rhx4qXxG7ET9d0Ww4c9jk3bhjkYZctjDMbCt9CtUnwqQ73T22rvGG3y6A/DCJ9qCVwye3EMkosdabKtGXHs1QDpddzwGA7OnRi9GqFZOBrKPi2UMC3bEZGt86ikhPuo7HTHm6hsm9gkoreVieQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l8QrJZWUp5fw4bld+0/csa0ePrHFdtyZqvAmmK0yCdI=;
 b=gKjWb6eQxtZQS9pLWKt1MjvOR61QJa7nCMul9I2Hdu+ZGTQEWKKybrUKEqHttveQJFUDLCzG7dM0tRmf8wFTN7mS0MKIkNq1JFkXYjOQteUX7c+FILdJxLlSQG9DQbjumkXhQCpcDgjrxzqPvfDqHuRwmgzXYJ6vAyKeP0p98Odz64ZjZcZuOxDQw8nfZBLiSosiIxXNnaygY3bKhPabXZbNRZZbChyrjFIvSyPIafbD97BjsTQOT5izIkOwbqtkdYAvTmbnGFE05Aemothp1ciFrYbPhY3W0DDSkGqGAdE4UBOd8iOoD7OKf5ypR/1oC2HHf3wNCgWvPpB5t5+zOQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=est.tech smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l8QrJZWUp5fw4bld+0/csa0ePrHFdtyZqvAmmK0yCdI=;
 b=PSIDX+3kX1Jh3T2gs86UgDzlfYMebtxzoMKBlzo2JVV07l2t7p9qUOxUmKkGNbgirUKYPx4MOFaMIQBS4vYIma0XZRMSZTNG7KHoRce2L6yzGZdtB/EB2zApWjsZNvrfYJUyEMlgZe2F/healn2kAkb84xuD010b/XLRxZWhp6w=
Received: from PAZP264CA0247.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:239::7)
 by PAXPR08MB7418.eurprd08.prod.outlook.com (2603:10a6:102:2bb::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 12:26:51 +0000
Received: from MI3PEPF0000855A.eurprd05.prod.outlook.com
 (2603:10a6:102:239:cafe::20) by PAZP264CA0247.outlook.office365.com
 (2603:10a6:102:239::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:26:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000855A.mail.protection.outlook.com (10.167.240.22) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 12:26:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JZZwp7aIW4MLrPiXd+kK6ROC28KBtd84kjEcnoXZmvjPmnsMC2YoJ7mWJNGqLTat2XfmXvpyNn+zyqsuKAVB923MTyJhoHyEdmtEnXO9U8vSw/ByNL2Oro99Qg6kR621MNX0iXB5jzZ4zlP7UGVjJ+ws0nRtLJC7VCh5KkAPP9ehfoMvTN7kwhTdmcwSjB1+5cl2GszfD7SZlS32pMsMfNxmXbEWFK0xA5KLAU+QfQZ/m4qMekLbBdCl4P9rqAyzY9rYUqlOBjhGUZAKd2JqhM+3GFoNmzsvH+6RiY2uLWthtjuLIZGEFCArIsV6pvCHTFuz6I4miv97PixzMLqOqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l8QrJZWUp5fw4bld+0/csa0ePrHFdtyZqvAmmK0yCdI=;
 b=p1tkek0SqGfIvjvebkciNox0aBwnRNLZAwWKw8+nxIAl35J7Auye9c6TPWY3XYHWyiZfIIWkJjlT7Hj44gZTR+1/rNgrf22RiCrhKk0jlj6ejcRQD90QhVry4fsZt2JVQ2RLyIZV6x7Fs9EvjLd23rdcjThw4NPDexVq3MIgTLQVTUlxfjmgBLPipTPN9xu6CfMRC7o1Cymn7LaJ9EbPr673WZU29CRGGU0ePqzDL1IS4MAxHpPUCuIlRJI0cTuknZEDDmea8MEKpxGd8aLdvTBEIXtHShvP2F7c3ClQl4BrkkWfwqQwrmfQo6/FO7l3aGPhxtsOxgsvihRh7wTHNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l8QrJZWUp5fw4bld+0/csa0ePrHFdtyZqvAmmK0yCdI=;
 b=PSIDX+3kX1Jh3T2gs86UgDzlfYMebtxzoMKBlzo2JVV07l2t7p9qUOxUmKkGNbgirUKYPx4MOFaMIQBS4vYIma0XZRMSZTNG7KHoRce2L6yzGZdtB/EB2zApWjsZNvrfYJUyEMlgZe2F/healn2kAkb84xuD010b/XLRxZWhp6w=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by GV1PR08MB11025.eurprd08.prod.outlook.com (2603:10a6:150:1ef::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Fri, 4 Dec
 2026 12:26:17 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 12:26:17 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "jaipaul.cheernam@est.tech" <jaipaul.cheernam@est.tech>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 1/3] libpam: upgrade 1.7.3 -> 1.7.4
Thread-Topic: [OE-core] [PATCH 1/3] libpam: upgrade 1.7.3 -> 1.7.4
Thread-Index: AQHdgkzUgogdqCzM806l96WVNmFIc7dM0KsA
Date: Fri, 4 Dec 2026 12:26:17 +0000
Message-ID: <5E350437-6F59-4BBE-B232-DE541A48833D@arm.com>
References: <20261202110337.65021-1-jaipaul.cheernam@est.tech>
In-Reply-To: <20261202110337.65021-1-jaipaul.cheernam@est.tech>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|GV1PR08MB11025:EE_|MI3PEPF0000855A:EE_|PAXPR08MB7418:EE_
X-MS-Office365-Filtering-Correlation-Id: 00647a58-0242-43de-bb66-08df5201df89
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|38070700021|56012099006|261026140227099003|10067099003|261028144727099003|261022105027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info-Original: aCE4mwPP4D0SFecLPValytwlBJOJocaSndmYmnrf/4nJ1v6dBk4IyMyo6T0PAp32wvJl5ym+kF7JAMxA8jaYY1Oun0Ewpk0yoM1UFM3KM8tYAYILiK0MEZzxy16uxXvIgAMe9b5hJNbrQFY+r/aqOYlbhKHmnhmvA6xl8KGYPW/xJRmTmab5rnTVNkAxovtKGLVKD9K0W8w1HRSDzJtlnYBw8EtVucGNcuCXHpMy6PgSDmwfqqv3TQOUCQigaCrtPSqFHk6l4fEFRP300g9WAIQJG771rVIMxAfseFgHV2+dHCmW/Zo4m7oKUqBGi+f5UxE5HZqC4omd6uo+lFDD4n5sxesAgGDkIvPv1p1lQvroJ7HkL2RhHMWqRYFvkteQumbN2kys9QEuSSjn+Ur4atOXUW305kcgirQ+eg/xRJmFCHvHd5+7azXClUf0TdIEZFAzY+uByyNDxhu07F1rQol1/ccRhvES6XecKGIrTAJD6AyRMjHwGkzFxMdXyPnqPiR5UxO4rujQUvJVRGJwBY8KY8TOm3ITfMAYzgERJ1pHH8XuQ267eejLepGbvFDd3rghBYpm5jtQNlxoaGuj2SGIkz94spVAcG6Yzhe9G+g/KwOl0VHUoPKxsCYjAfOBJNpTB4GJWQv3uxFw8xr7AgPTICNONfaIl9jFok8jThjTI/i/XQut1O4lTJ6vPpf8LKcrgQSm9qS9B1MUJnzWhQ==
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR08MB9410.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(38070700021)(56012099006)(261026140227099003)(10067099003)(261028144727099003)(261022105027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <BEDCB8F664F54C42932953F361C99C9E@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YHuoqEe/ra47L1+rIBUntseSf3MarkufiMelYDwkPk/KbqeLoR1OUbr2AF5V03AlW9OYIt0CSrwmQQKiQZOeQ44ipS4GEXjwe5YjblR1kEKNiNcstRGl0c+f0fFNDSMICSH3lF6NRlqzV0vBfK+SGQILjTG3iEZjy6VPatifFcKzYpBnwaEe9kshkOlNTzSDZOIf2sKB6kknLaVVlnNyFctrRKQ9XUhmootdycoKQYOIv1fLeL+3ier8nrjPvf3cLKx0Cb2sXBQ4vMGc1cAmHPMxxL4Ngt9oAOeUW0aMDyDiIOAIyxJQz0AR/qifw5TxDQ3UEsWbpbQ+5P1CmNy0fg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB11025
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF0000855A.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: c1b25a47-64aa-4381-19ca-08df5201cb8e
X-Microsoft-Antispam: BCL:0;ARA:13230040|14060799003|82310400026|23010399003|36860700016|376014|35042699022|1800799024|11063799006|22082099003|18002099003|56012099006|10067099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 1uoyU5+BUM1Yw1S5LeO8bE07BbVGYRaGWhy2RdvKkLyyVDbwZBOCf21uP92ZtcfKBJSXK8/A0Rp/i0UP8N1RfxpB8VEJ6PTnQ9QGXCRADGxED9f8s/1Eljaz/28L9q7DAdypZ6GP3bdwnlVK0KeTeZP81XwDBDrnt8JMbtwQFyQmJOpuVhdrdclaHN3C0CrBoX6CjoCKf6jAj3AmWFvj35XJFZ5CrUJ1oIZ7CJ4gjvBS8tahvPAnLGvrUCphFD1CQ9Fs90EBirNVtRbalpzCqL5Cmqbg7LPqjDwZjN1QtfeHBUGnIrsh1nFMD3jZQLPiAO1+EkaHC3+8qilSJCaAkOOmQvqD9YQuKL/gxzNv2mTkE2PMDt5V9giLHNk2YaCkJWOTSuPpGmG8eT4+nEESXEW1ydFgxzNbKd+Sw1v3r5EjhG1iBfcrx0swvTSdEhE1gPUnrvqCYH1LYmDA3gKwml5I6tKvYfV179reBn/cjLf691KvK18Euz1RsZeykjDPAu6iXaR4SiAJHetX5Zv8v8mKYyV9jAyfEg6lTrnfJTTsy52U7Fbfyr8EqTqoDf3YiuscBsMf4DO8g+DYgnzcKxgS07IS6VKA6LzW8ZtRQuINaxc1pTP5Q1S4O/KH9jzdwYgvd4t7Gnp1EOVXESAXQP7PAQn4d6OvvFM2JkU6mceuBe8aTOiSMG8WMyfc7KxK
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(14060799003)(82310400026)(23010399003)(36860700016)(376014)(35042699022)(1800799024)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CRxFQ0c3oPicw4PHa1z42FIYtsJl+QFHZWE6wef2DXryWStnlrvCupTyF9C1d//PrpaTSVUC0C7DLi/Jx8L2ONe/kkbcO18SjKVKFiAEpCRJG4O790MOjKAeafHZz7m1vzxusUv7uuaLL0ra3mMTduSM9XAHeM52N24klan13Z/I4IrOTESlP9+l4UUtDIBRlHQiYdCdrarhdZmtTM8X3JvZH0Icpwwa8pKKfzwwVqIptO+q0AtUIUt+sqoLIEvBsFBf7gI07z9av6h7YVvj/jDZw+C6hLRgCK5jC62Bl67Irta9+kxdsfZuCmpLtzO6UNu2X/VzvFMJbbyyK6SoLHi6BSTYoaV7+enfcbr3+vpWVEesh4jSHwaLOQlIG7oBiCKnC78IWji9P1ketMJctlw2agXtjYbfHUJM/fvDNNvfA1+BNrRnMP+3mxZ4TzEO
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:26:50.7506
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00647a58-0242-43de-bb66-08df5201df89
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000855A.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB7418
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 12:26:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251960

T24gMiBEZWMgMjAyNiwgYXQgMTE6MDMsIEphaXBhdWwgQ2hlZXJuYW0gdmlhIG9wZW5lbWJlZGRl
ZC1jb3JlIDxqYWlwYXVsLmNoZWVybmFtPWVzdC50ZWNoQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+
IHdyb3RlOg0KPiANCj4gKiBidWlsZDogZGVmYXVsdCB0aGUgcnVudGltZSBzdGF0ZSBkaXJlY3Rv
cnkgdG8gL3J1biBpbnN0ZWFkIG9mIC92YXIvcnVuDQo+ICBmb3IgcGFtX2ZhaWxsb2NrLCBwYW1f
bm9sb2dpbiwgcGFtX3NlcGVybWl0LCBhbmQgcGFtX3RpbWVzdGFtcC4gVXNlDQo+ICAtRHJ1bnN0
YXRlZGlyPS92YXIvcnVuIHRvIHJldGFpbiB0aGUgb2xkIHBhdGhzLiBUaGUgZGVmYXVsdCBQQU0g
ZGVidWcNCj4gIGxvZyBpcyBub3cgL3J1bi9wYW0tZGVidWcubG9nLg0KDQpUaGlzIGZlZWxzIGxp
a2UgYSBtYWpvciBjaGFuZ2Ugd2Ugc2hvdWxkIGJlIGF3YXJlIG9mLg0KDQpMdWNraWx5LCBvdXIg
L3Zhci9ydW4gaXMgLSBieSBkZWZhdWx0IC0gYSBzeW1saW5rIHRvIC9ydW4sIHNvIHRoaXMgaXNu
4oCZdCByZWFsbHkgYSBjaGFuZ2UuDQoNCkhvd2V2ZXIsIGFzIGxpYnBhbSBoYXMgYW4gb3B0aW9u
IHRvIGNvbnRyb2wgdGhpcywgd2Ugc2hvdWxkIHBhc3MgLURydW5zdGF0ZWRpcj0ke3J1bnRpbWVk
aXJ9Lg0KDQpSb3Nz

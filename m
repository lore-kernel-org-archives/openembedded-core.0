Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.69])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7178.1796388508282334608
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 04:48:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=KOaluNUg;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=KOaluNUg;
 spf=pass (domain: arm.com, ip: 52.101.72.69, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=S19C9ldHz8OgaqjFBlVFAa3CQyNt4itdaje6RiBO7OEmWK6dr7lvIsUNcIofIQPEk7VC83PNnx8196YCcsReml3hoHK6UF0iBMFd8ZbM6EPXDrnJ4+m1JaMGPUeXbiLUdcdt/F7jHV3jK26PIzIQDvlTXSYjWPeYNjmJIPc5rNwrwBTpZolgccnrIdTJT+e46IEOSL4uQ6d3zUr5PvLzsqX11y44AEylLL6Cl8qYtkiZCcg6dfqI/4yIxWmB8XrAGAeT5Tfoe8Q3ZYn8lLlc6omAs+QIINPQVocAJH1UdxTJ+xo9HUdb3arPCrnFKFATNpG/Al9oeSLRdpejpFIDuw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y5s4TXWDycEo6yqgY3SxR9wcjGeJg/vzO2Hlr4zceKI=;
 b=Q216auMMVTRwn3NLXq0n8S85IuRMz5iPHNEiTuz4WQepYD28dfbsvV9uS52HFJY3J/czUyGryF71mT6/WpYpp29QqNuXUVm5YKd/KHfQh4z76PsX3r+GuwsVx8ACoiytO7799sIWBU7HJZfslitpjfXxHzmcvFY4Z8pnmyeo5tJd9zTumJzIdxBdJw7RadMfqPC8sMEcWjiCpYpYs5XN/ve8uDAU+qaXLnu4BZefaFuY3O4kUbWrHGcrmVxIK1aeNfDB9jRCcDo93HAAgsD6dY67wHVUDFx3yhz5dKXE4n05pB5eBK94rT5sqo+wwDTpd9BmVfjEqzNpi6ZnDRHkZA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=gmail.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y5s4TXWDycEo6yqgY3SxR9wcjGeJg/vzO2Hlr4zceKI=;
 b=KOaluNUgMYs1B2l3Hkw+HT8B03L0J6DXC88r9pGJPfemm1YntFW7yz6iV/0V5SpqAWvymrbc2KCkn8JjyDItbCpFvrMY99QWV4RhY/kV1A/+V6C+agl8m2SsYle9DRYvdIJrN9EKbJJwzPSApssQMHV8n7xUaiuOMC5n94M5ekE=
Received: from AS9PR06CA0463.eurprd06.prod.outlook.com (2603:10a6:20b:49a::14)
 by PAWPR08MB10059.eurprd08.prod.outlook.com (2603:10a6:102:35d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 12:48:22 +0000
Received: from CPH1EPF00000523.eurprd05.prod.outlook.com
 (2603:10a6:20b:49a:cafe::55) by AS9PR06CA0463.outlook.office365.com
 (2603:10a6:20b:49a::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:48:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF00000523.mail.protection.outlook.com (10.167.241.134) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 12:48:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CDjbfBYWSH7OHw56VoZXw130+kuCrC5U+8nZYN5WJcALmZ6XEa6LCQaFIUKq3yPzXhAfm71cnB8eTcdgtoBXp3kqCsx4ybbkc4NR3JCn2Xt64XrgOV7PO07wqR5eRV4IOxc6wrsaJ1T79QK8HfibV+PLcVWjL+wYL3Vu/KCwyT6tqNKZBA3Uhy5R1fEnFruWTIdPpuX0X2SeBU8Epja3E6hSmpiA9mWgq4tED+p1154G97lYj5aC4bSo1i2nRnSt/pU9MtzWiH2A95N5wTs+TaLa3DcSGRvJpu1PsFx7+jqbJH5R9T7nh9+fgUZMtb7qKQVBnLZPoTP7e5SBPQ0/cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y5s4TXWDycEo6yqgY3SxR9wcjGeJg/vzO2Hlr4zceKI=;
 b=OzIkwjxPo+nSThfP+LC3PSi6NFvPBqh7uu2W8ScBc3NZYkzv8HSEk8P0yzgDWKxqP6BB+RsvgnPE2TWgewwfXn5P//Ayz6oFkn9kSsuYetNroiIyDC1u2FTNkGOkU4JgFgOpBakdDmISjJQ12RtPR6Ly2enrVvwqD5V64UJoIBvt1BTaGFCHwxlBAPfiSa7CR3OxQK6OunaWJD66tTWhP2CxB367j+HrcKu8C9jqVRbinZn04w7b3k8dS12croyU6OGsQP5r0cxl+f9ig+V601tqJAtpPDAgmf28DeNoY8DHnV0kk5sxbckZvNfRPOElAk0nx4Z/GowluV9fuGTwmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y5s4TXWDycEo6yqgY3SxR9wcjGeJg/vzO2Hlr4zceKI=;
 b=KOaluNUgMYs1B2l3Hkw+HT8B03L0J6DXC88r9pGJPfemm1YntFW7yz6iV/0V5SpqAWvymrbc2KCkn8JjyDItbCpFvrMY99QWV4RhY/kV1A/+V6C+agl8m2SsYle9DRYvdIJrN9EKbJJwzPSApssQMHV8n7xUaiuOMC5n94M5ekE=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by GV2PR08MB11956.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 4 Dec
 2026 12:47:48 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 12:47:48 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Khem Raj <raj.khem@gmail.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] python3-unittest-automake-output: upgrade 0.4
 -> 0.5
Thread-Topic: [OE-core] [PATCH] python3-unittest-automake-output: upgrade 0.4
 -> 0.5
Thread-Index: AQHdgyZ775NPsjrfe02Bt8OL2FhLXLdMaI2AgABsbYA=
Date: Fri, 4 Dec 2026 12:47:48 +0000
Message-ID: <6828D3D2-2B91-4057-B91A-A0CB93A4129F@arm.com>
References: <20261203130128.3389153-1-ross.burton@arm.com>
 <CAMKF1sqceD-Rdpob1-3QD7aZTy_N+Wt0Un+YE2Vh_8N7smp9Og@mail.gmail.com>
In-Reply-To: <CAMKF1sqceD-Rdpob1-3QD7aZTy_N+Wt0Un+YE2Vh_8N7smp9Og@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|GV2PR08MB11956:EE_|CPH1EPF00000523:EE_|PAWPR08MB10059:EE_
client-request-id: fdfe0dab-ce10-47b3-8d4a-ddfe57bdeb73
request-id: 1137365b-145b-4423-d91f-08df5204cd2f
X-MS-Office365-Filtering-Correlation-Id: a608c578-4164-40fa-ba48-08df5204e0ce
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261021123027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info-Original: MARQqRFn48TrTZlEok04ijqxFXAW8HLOWMkA8DDnyLVDQCJd6GAdjvr5KVUyuE1DqSes+evNV8nMeaDLxu7QWhguN1B/4c7LbYOpKX2+WEzp374uDNSgDGm7VvD4HbD3FcHLf1/r3RI7YF/V7NuArJOH0dzRcGC6d/mDPVacb8qYqc+66iu37zrfwPY/+hcLBOf71pkBa0TmYreXivUCWEl7tE2HA3+Cx4ZYrELgIztGVfeIxACepkhgsxjbWyU8hXVNZ1Z7i/yPsq4VrhO7qFnD+h9b0kdD0UgQxBpjGWaaRGP8++1KE7oBr4c8W32GLUbu0V/sc5xDnRHUoc0shFRzjxejnKDEcbFl60FBFMaiMqkb8hd3Vs8iEsGDNf3rZqTnCYNiqcaHn/W6NR6qejxQye3wmIMlgWBdsSkhQG/CEzEn/rsHpsOONPYEpp9tFTjBQ4zWKGWVCv3Sic8TokCgIMuEsalraaYCdnKwUcDSxrndV3eXu6EnOq8XSxSTpBvxuQ/+u/x6amSG3FWNDHrAVptMxJYR4UwVRs4WICt7P5yL8APvU3JR6IFGtqVBjoueAZg2Hgx8OR7zrXdpEqClhF7JD8FbwJdjkFfm8LDw+GZaOn+UoI7/BDsE4auVsK/4x6Ao6eaGQOgSKKPsvyB2biImBX97caYywcREknPRch5lDlWbQfOkGDI4thxqCyJZmvt1n4tmqxpazJXzJyfZzrNpxjYJbqBKdnJwKH4=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261021123027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-ID: <30D3580B032C044D802DB067FE2F687E@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QIkIGSsN2l2X3HYcTxIr5BWO6GVJ/dNP2iVuSLH6GpVhPJZF40QKTTQ6EFWQnWOn5MpaqjCwk0EApAkiP9A12CTTCQLWtzqK/db5ybFWFggA6PR4UK63/7nsQDstFIi3aHhGHrwV7C/yOJ2BwITWsxwYawBVbNv5I+s+FwWDr2VNKATsWtwYNf/Ysnm278tA0FVIey7fPJgsk1xvxjtl1T7g1wDQURR75AINzGfiuh42a3uLAPDt9jtYYQ305AiLJ/Exefx5rhnfxdAirummd4Pg3dxoOfSxwi+udY7acz5fj3vqyA62Efzt0e34EDhAvm+qXW8MH0/7GO/juk16bQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB11956
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF00000523.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 1137365b-145b-4423-d91f-08df5204cd2f
X-Microsoft-Antispam: BCL:0;ARA:13230040|14060799003|82310400026|36860700016|1800799024|376014|35042699022|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261021123027099003|261026140227099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: SDr5EcN6EYWknh0xHS933CMjsJiRu20FWLWceZvE/P74TlThkzrJ7RB2gWIa0Tj0TfIFRVlQawfwfwdWmEWHMgnlxhS4CsIGoRuJsAq+0Inm1nxdlQRTbj2WFR8myzTR5HVjN0UJop+exvWw/zhu5cKHrR5xKoZSv8yEqw9IL/r83/nW9Gq+++DGeybovGb7SfqO1QR1l7mdGOqXz1NOOWJKGqgrXSVMKu+oQfsQWbD9LzcFI2EIpv5Tz+NENG7RMmUjrOdLyusp3ecRXeccKOLuglJ3crRKroZXkLMOEIOJLVdrtIQQ/r6jEWA2OaXeyV9f/qYYHTWlK3Bj0x8bxrPen2rvN1othMF6CVnfaLurKJN9hpd0f2pjsOw4F2DwcHKIjFNANg01UfrWlzNsMLMgQvYM+dYOWZGe58OjmerjG2MI7kyWt0ZtVhEqxb0pbUFOW74zpXGDtegg2nFpKSYfLbR7v6vRCblUhqmH+D3FZsoyMkv0Uh661942RQ6V/MaDOwuko2DrkxzUmzcYK2O99g2xokxaSCXt9weIXFE4wbc7CwSbuuKyfu59EaNne7A/WOlNOkWwIcyPQLCK4xdq3t0XjuHlXbeZ+ViJTN5pEqQJvktNEcParRlhMxu879ZIAE6sP5Dxf9yYwEYCKqNDv5PMEUp8X1mGdaQZTTgue+qtay39GbRS1/jJs8qCf13KwEhH1BjUpQYOHBSEPw==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(14060799003)(82310400026)(36860700016)(1800799024)(376014)(35042699022)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VjqWbqrc2TBPK0Qbo56aEiOkC1cuaFv5KnWcSRP5KiW+OzTzCErrJNXe0VcIKUgBMe2aIncqzmUBmM8jE3XmjAPCxsFlTMvIMmr9GeMnTkSMNgLENEaI8ULuBSsWZZmQtd54xCNcCjaFl9vrdupf/U8iDYUNRriSZQrTRl90jhV4+DC4QQNtOK3s+vQ94yHFnYDyh1MAmUdxoqnNvrMsPN0vfZkAfUNVYZGZzyLqzxZe5CW/1/KMOLpe1ei/bxV8d5wbz7WijTiCoO91RC3PKCKImfKU/nPUm4A96zVcWYUVSNnLUUVYQhvtlpv1qd5AUUVHVSyag0CreViY28GR3g5K9qte+ThEADCcf2WLJzJFMdXrMuKp6TVjVEs91JlmRUIaEQ/xfcWWWrl5lhxnONQ6HwA4RkEKg0qoE/lsALRIB0S2Q1daGehtJ0fFzWEP
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:48:21.4053
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a608c578-4164-40fa-ba48-08df5204e0ce
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000523.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB10059
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 12:48:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251962

On 4 Dec 2026, at 06:19, Khem Raj <raj.khem@gmail.com> wrote:
>=20
> Patchfiles need to be deleted as well.=20

Pro-tip: deletions need to be committed too.

Sigh, thanks for noticing.

Ross

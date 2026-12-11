Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.66])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14675.1797003212722128151
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:33:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=cLwJKqVA;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=cLwJKqVA;
 spf=pass (domain: arm.com, ip: 52.101.83.66, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=XP55qITtFfpYsdPbrdlD2O95f3YY3bzgO8P2Xkb1Py/4Rd5d6eZ8pCepRGqXayiP2jDK3aJEDq0MI7tNjDOM3da3M58dv9gcYSnWrM7SYRyL8lJeRdhjAqUWMeShH0BEVFJvymt4UJ4oOFgo6TNMXurzPuwUzH/Hq2bt63phH66oSDe/WVgOKh0qR1Vs9DeQvnu9/hMsktnj15bxjr1yH60wVVqXmX9hLCy7tjGPS7FWlaiGip57BDDDJW9SmqILnPCgK5Nuu7hM4KZY9ZBVs8HvFoKapv8G8fpl/nz0mTVTfqmAi4KkhZiODikkBAtW6AiEO4G1l23RDBczD7Re+A==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SsZ37vf4v2KNZYZFKYMyk/aDlqOBdEFY7pDU8m0r/bw=;
 b=Ye+xQZuEF6/KnTB/J8nZEHmSkuEsygfJKjqgmlBrZewZqacJcj32ZTvPTgJYvOJD3P4eZMwFb4GCFfDLvucNfD5DLFzAy6D7ppy3W27kv3qe1gJ/vV28oyXRcukLe9SfwWPLii5xPY9jzdT6tcgj3NLgdMKmx9VywHOpjWt0JbU52xx9gyWL9gD8iF3lMGkHGHRY5H7MgoLWpF/LL2BDuxFHLlSmx+4FgwAOjLbJev8X6MpHFSVQA90RiwVUtTA/F/ULv3gUSosobwUuTJgMjkVDgfKrB89HxwR4HSvyqvTbGxNmHgd1Jm/Uwvu6j//NF8PaYycAIJ5rSCr4OFDTqw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=ti.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SsZ37vf4v2KNZYZFKYMyk/aDlqOBdEFY7pDU8m0r/bw=;
 b=cLwJKqVAiVxVCLSxHB9dYfI0LqtDSkC9IHyeOrN7NaIlmXueRSxuk8ix01lVHY3RS66/IPdDbeHa3bJEGYpj9wP/ZZ1O3nhNHzlfBbakWvFbfSpTT9yD7npI1aSD/bJPV8IPjjhVSUCv7XycpPJA/TeU1eJJGAuacQtH0Qv3UBA=
Received: from DUZPR01CA0306.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b7::16) by GV1PR08MB8281.eurprd08.prod.outlook.com
 (2603:10a6:150:a2::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:33:27 +0000
Received: from MA3PEPF00000403.eurprd04.prod.outlook.com
 (2603:10a6:10:4b7:cafe::92) by DUZPR01CA0306.outlook.office365.com
 (2603:10a6:10:4b7::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 15:33:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MA3PEPF00000403.mail.protection.outlook.com (10.167.241.148) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.3
 via Frontend Transport; Fri, 11 Dec 2026 15:33:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PVsYBoC7qzflMZ0tvtk6B7AxJi2qhy9Qm3PQMlUGVWlQvyK72Fotc/0LduvuFbjWwbcQ9GTMEt4RuyZfNwl+kuLyf8nJSxC77IdNuscEaQiWAT7q8iP3p81ZNTEcppbfTEGwoiAUhWBe3WolRsSt+01thM1NC1tH+uZyzJh+1xNAptyUkp9OCyykFsdxzK20oBrc7qyzGCycNBTA8ED1J3dzCfoJK9Ikxs8kLVbhrQ626pVuflRaYXg0fyhVcUiavyUq/ztfq4CFKe/w9aLkAt3+CpHPRsUhqmAP21MK+vygWz2NR3fWI8LcDPB7XeJQkx3p+tFwGZs3NgRBDWE62A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SsZ37vf4v2KNZYZFKYMyk/aDlqOBdEFY7pDU8m0r/bw=;
 b=xeT67cZbxUFh3o6XccdLGKUhcz5MKzz/DgwPFVKALh8cvRnTHgnB/kUD0U1+vujtXNOgrelo59jVaItmGI9NqpxL8EnFIv+Am3QsGIbQ7PqI7cOWY/kljw8Iy/wC74vwXAGXTXVrufFa1gT9xn5D4dg6cD7+lU5hV4HxH9vC+rV5v3D//NVk5+GESVdcIm5vvj4Dw5xv/J2H0w4X+VYavs/2cTFEUAYOGCJAMSYqBY1L5HQWcVtwgiVdz9Fj7inWbMB4Sdp3B2MAIrwm0VhowWykF0Lfcb+LmOAGDCKaj7eQJ8iQxYXsL9J2KATCsXxW8LVmtpA4opv9VtlnexhD0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SsZ37vf4v2KNZYZFKYMyk/aDlqOBdEFY7pDU8m0r/bw=;
 b=cLwJKqVAiVxVCLSxHB9dYfI0LqtDSkC9IHyeOrN7NaIlmXueRSxuk8ix01lVHY3RS66/IPdDbeHa3bJEGYpj9wP/ZZ1O3nhNHzlfBbakWvFbfSpTT9yD7npI1aSD/bJPV8IPjjhVSUCv7XycpPJA/TeU1eJJGAuacQtH0Qv3UBA=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by VI1PR08MB10030.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 15:32:53 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 15:32:52 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Ryan Eatmon <reatmon@ti.com>, Peter Kjellerstedt
	<peter.kjellerstedt@axis.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH v3 3/4] pipewire: rewrite dynamic packaging
Thread-Topic: [OE-core] [PATCH v3 3/4] pipewire: rewrite dynamic packaging
Thread-Index: AQHdhAS3AO1/s8uFRk+YJ4Sd9GrLM7dVlmAAgAEBYoCAAB7/gIAAY0yAgADnogA=
Date: Fri, 11 Dec 2026 15:32:52 +0000
Message-ID: <7086D555-9199-45BD-A659-4DC13F08BF07@arm.com>
References: <20261204153201.710211-1-ross.burton@arm.com>
 <20261204153201.710211-3-ross.burton@arm.com>
 <115d8fef-4b9b-4ffb-8958-8bc81f04d6a4@ti.com>
 <DB5PR02MB1021376D8997A9C5907DBED51EF542@DB5PR02MB10213.eurprd02.prod.outlook.com>
 <C470728C-E7C3-4EF5-9D44-823F58692DC7@arm.com>
 <97a49e51-c257-4f9a-96ff-222dd346068c@ti.com>
In-Reply-To: <97a49e51-c257-4f9a-96ff-222dd346068c@ti.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|VI1PR08MB10030:EE_|MA3PEPF00000403:EE_|GV1PR08MB8281:EE_
client-request-id: 2554d9f0-1d66-4615-ba7e-40b23fc22d4e
request-id: ed4c57a5-c2d5-47c6-cc33-08df579c0584
X-MS-Office365-Filtering-Correlation-Id: 587b91d8-3864-44d9-9684-08df579c1928
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|38070700021|261102123227099003|56012099006|261022075727099003|10067099003|261021121427099003|261026121527099003|22082099003|4143699003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info-Original: VLJylkSZJiD4du6NNbdPnhbBVNQtxoqWcLKkg/DyvWHBCIlKn0gLj8vp1RoR1C7ELJtHb2WJUN8n392Cjrr9wFQhsgpxvCHvNOpWeoCRrpv76gsE0/56JyHCbszVMK9We9QfZoJAa1CzzAe4uGeFeFATEd7no/2Uc1niWlY0GYEXLtlpkrMMxHsY2Q6I+2qEXWuyLVjf2c7losJJ5sh8tBAjMUOqtdgpmxphOiG5ak0cM8WiiH6DInY5KyZv+Zck3Ew9tnytfizyIDqNwTWFS84yvMXokFPH7ewwIhOI9XNVfRR8sQ7twzbfW9oOlMSchOnzgVb8SpOoeeI8Bi4wpaOPiYJUMx97BVhJMu64ADU7AJ5jhVZeO1fbTCBrwgc/KmKhxswjcyENd0fhAFyPa/Lcnzunk8SCdTmJWTYbRaGlTdwXI8iBZ8DiaBAqp9NcWphcTZLmfrv4bUKypOfNKUDxsUcuJUICUet671Xe6bDuZJ5u3wjAUT98+byVBim6Ne2VlsGnzfvwV/AIJOpi9vT/h6AKZM+reWoBPv70Uaj/vDkbLFrDFok1wwdYC7qRDlokOOUlE0g4gqdP00QbJzyqFyihWX3fAn/QqDY3lN8KjvV31e7HUrALULKykO4/B0agiWTLnipjUWhx9w4z2zVztluj5WfybsZisIXKLWssKF8PfJuAWSNZXHwZCsGE3JfAcktuA2mZ9NGcrsmXsijPYstpN+KXuWCzJHhnrKs=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(38070700021)(261102123227099003)(56012099006)(261022075727099003)(10067099003)(261021121427099003)(261026121527099003)(22082099003)(4143699003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <34F0C64E3D1A0745917BC6D6EDB5883E@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: XH4CuJNEeRNN0KEi++7CDQ/33Cn1r5P9xEymXdixnSbUut4YDrdCDCmrvCJBYYyh4EqWn19MgOQiLws7jVyBByQtLdmNdUHe/QhhjFp5DkbNmG06j3wGN8FYAo9m+kIo2/t9ErzK884KC8mXRESJXdX+vdbj09FmkUbnOJeuO6al4XvfnWaQjKHFQlndjLlCh7aalLlm5H+Yb88KBtLQegOCVExto5PmfrrJWJBt5jcV2na4d6FPDIhHlhsQZLyjlCUj0fyj5Hu5YqGS3GI2YGKf9ZzmS6WGdL+Lag2f21U3FXM0163zXD6bqHj36xSDquVnWbGJy/6ayLGvRtiD7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB10030
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MA3PEPF00000403.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: ed4c57a5-c2d5-47c6-cc33-08df579c0584
X-Microsoft-Antispam: BCL:0;ARA:13230040|35042699022|1800799024|376014|36860700016|23010399003|14060799003|82310400026|22082099003|18002099003|261026121527099003|261102123227099003|10067099003|261022075727099003|261021121427099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: ZksSZbs/UyfND4GpJigJ41HrDrYsJCF12F40BO13WZiGUfSGm3jaWRPvl4ONmngfQKBmNg2jDpvs1UsJ9A0vHsb2+1TQbYmQwfWwAc/mGTjGoNyKcjJg4tqULNtlUZDxaqIIkYS9uABPwiddem4NnS3QbAeccPO3Y2FRtlc4hb43AqywYNDgD+GoLvFRQNsqWN2pK+I0IXLer4DpIhBaHC2QwDsXJ2JZKOD2Yo5kF0u/ijSVgNQc9hOSRbGwvCmGnpsH53E14Prwgqbar6ipjHlgniFTscCeDarn6ma6HjSndcBsPilGYoINBlmwII/LTKMaIo8LULcYt4pL6wpzEKIFacMDNnCQWXdpF7IF9yiuZUGNeD29feUOnLQcYLpKme7eY7dqf2L4BzyEMfR9c+6hbbURAjgaPX+cK0mQHseHzA+gXfwknY1fc60jH7fg4C0pbw2NBUc2HSCJ68Gel7CUjfvw8gsf6QqB34J8u9N7Xwy74R3pJAThbPGcylSMsQXsgvGri4viAm4V4wot+XDQc4zuY+5qHptQHUOB6VNvOjD11Cw6hFnKvR0UFlToiF/ix3Dqt/Bt02EwSgaiuYpaaOYIFu1+MObk5b0/02SEs7EVn1laN64uWB9tdmpLCljJlloWycsBy7lVep7CkSuhrE13UeDl3qBMJwgvS3aOuevx/KDLb25EYzAF3S8MYXvumV8u5gGjjuwx4RtOLw==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(35042699022)(1800799024)(376014)(36860700016)(23010399003)(14060799003)(82310400026)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(10067099003)(261022075727099003)(261021121427099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6aR4tFuwSNOZUPhVHad6mufcDWt+kW1HraClkdTy8gsFl0tia2IZsySpJwbZzyvwymVbF6xc8yycT0KZ6gHro7ovEPhmbVfeHPO055urcjZBB0hLAyk8TjezHhdqie5w/+VdIigFnD0Pe1TSYy81whb370cd59ev1+VIChj0LLoPFwZSKcUEKCvF9f9gHKkLPhppWvETGkeAu7oMjNVtfBraF/8jnM2Lb9HxzxVUTqcdQylndMFRsSfLSVh8UHmMa6DfLf/+1mTkKcghNdZ6RLqBXgNiHJKkSuLepedCDrqPfBUbPRhnrSORO78ZFDv4JFmEW8JLnyWywWvYn4jhf8J/GHCElaO0AWw9EccERHsPUuE597xFY7v8veje2iEEorDyDkRL9EudWuILCoaiRsv2VF+DoBL5lUAnxWsacnfwg+oqonD2RM9XMhiKBMZ1
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:33:25.6881
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 587b91d8-3864-44d9-9684-08df579c1928
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000403.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB8281
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:33:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252643

T24gMTEgRGVjIDIwMjYsIGF0IDAxOjQzLCBSeWFuIEVhdG1vbiA8cmVhdG1vbkB0aS5jb20+IHdy
b3RlOg0KPiBJIGRvbid0IHRoaW5rIHdlIGFyZSBkaXJlY3RseSBidWlsZGluZyBpdC4gIEl0IGlz
IGp1c3QgdHVybmVkIG9uIHNvbWVob3cuICBJJ20gc3VyZSBJIGNvdWxkIGRpZyBpbiBhbmQgdHJh
Y2sgZG93biB3aGVyZSB0aGUgZGVwZW5kZW5jeSBpcyBjb21pbmcgZnJvbeKApg0KDQpEaWdnaW5n
IGludG8gdGhhdCB3b3VsZCBiZSB1c2VmdWwgKGp1c3QgYSBiaXRiYWtlIC1nIGZyb20gdGhlIGJ1
aWxkIHRoYXQgcHVsbHMgaXQgaW4gd291bGQgYmUgc3VmZmljaWVudCkuIA0KDQpSUCBzZW50IGEg
cGF0Y2ggZm9yIGEgcHJvYmxlbSBoZSBzYXcsIHdoaWNoIG1pZ2h0IG5vdCBhY3R1YWxseSBiZSBy
aWdodCBnaXZlbiBBbGV44oCZcyB0aG91Z2h0ICh3aGljaCBuZWVkcyB0byBiZSB2ZXJpZmllZCku
ICBQZXRlciBzZW50IGEgcGF0Y2ggdGhhdCBsb29rcyB0byBiZSBwYXBlcmluZyBvdmVyIGEgcHJv
YmxlbSwgbmF0aXZlIHBhY2thZ2VzIGRvbuKAmXQgaGF2ZSBkeW5hbWljIHNwbGl0cy4NCg0KQ2Fu
IGV2ZXJ5b25lIHdobyBoYXMgcHJvYmxlbXMgd2l0aCB0aGUgcGFja2FnZSBwbGVhc2UgaW5jbHVk
ZSB0aGUgZnVsbCBlcnJvciBhbmQgYSByZXByb2R1Y2VyLCBzbyB3ZSBjYW4gcm9vdC1jYXVzZSB0
aGlzPw0KDQpSb3Nz

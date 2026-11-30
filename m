Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.16])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36084.1796055738565871929
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:22:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=jHNSIAIR;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=jHNSIAIR;
 spf=pass (domain: arm.com, ip: 40.107.130.16, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=d0nGOR1oIan+YOb1uuCUxU01McWCLCEyGFmqRwB3gJLbFaAT8XHLzozWC3zdX0GE/fBCIzjFFRyWkJVBVG7TwtJDRY7g3QpCK4O8zPGCsW3VQBBeVhy+GdEguribCkuFl3InFaYLilMZR2qijOvKmcGU6tpZc7xetPTRyRgwhRhMtuFokVyvlH9XU0hNf03lp1PLTc5khmwHLXg+Pa/7gBGjkfCnEV6c0iFab4xTyCnb/0tYy/Q7w1P/lCYeobwaWdB5Cpep2I+LzNu2WZRXUyGn2ktP5AP2GxWwKDg/0rW6Wu2s2Jlv3nej7YLSNnb0B1EzCn7adijoG7JnBCku0A==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gwtg4G9dG8s5x2GPX3dca21ULDyELirc1XBObSFTLbQ=;
 b=aT7UzqroxovezMMeovuDQDQ/mxhm5tG37xqN9ChjxkizO5mP3STcXyaeGgUqm5+ruxuZ25zf8YATMVvDTGyPz5ClWUwzdp1xJVtx96OSMI6R9UzUgqIFX1abhFBmSvpLfMtIUzWifnohGjbZnmvLc4xGwW1eNOflizE4wCKJhKMueTe82vttHauDEgOMivry2a2++C3fVpW2pTJFcRYGtVSgY4RJ86n0IL0tRLF6Zc5072BOoq2yElGl+De1QPhX27QYUEylsIUqU6jGNS2AU1uf8xBq5ENRhqHuffXymvvk4YwBF82fLo4nK9TVXUYjQwkyAVIJxtnH/R/jvKLuyA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=gmail.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gwtg4G9dG8s5x2GPX3dca21ULDyELirc1XBObSFTLbQ=;
 b=jHNSIAIRZjRJ458AY8bcy5Wdvy/E23wqNxFCoHSrgYDnSaCWt2nJC2c9NPOzJ+PPBSrsWTIlJpgNb18XXDkKyMSNXaVgPRisL4/y971GMQqqPVeejm70JKwamUwaHdhdDuut1BAwYM6fECypxisWXVA6YEjlVTti+Cr4YFZXmP4=
Received: from DUZPR01CA0303.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b7::27) by AS8PR08MB6454.eurprd08.prod.outlook.com
 (2603:10a6:20b:33a::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:22:13 +0000
Received: from DB1PEPF000509FB.eurprd03.prod.outlook.com
 (2603:10a6:10:4b7:cafe::9a) by DUZPR01CA0303.outlook.office365.com
 (2603:10a6:10:4b7::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 16:22:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509FB.mail.protection.outlook.com (10.167.242.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 16:22:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ScenWBmekUsbI9y9EUNCel6FLL/54qjU/0/mLHedgTk5y5BeInJpnt1RH/PD5UwQdeXjXiHSiAjrS7hvjOBTH2wt2BrWlVW1Vr4WLiV5rxp/lFhtrMecSRQ5GfcTIw1vfeJiZcU1b3pjOWdMKPKCyEJ8/esEPQtGWvaABcu9N46p1rYSacYnn3z1bA5jpX7YeFE8jv780bRaMZBsaZ6b89lp79CproIuikTFyvRBDfL0nE8d1rtYg/LO48Ct7gaTWE5wAMIanKkw9U9VkzOQla778/E2TJU8clAHSxPx1320LB1VraR+5/I7lo5M/9n+XunxrmnAsj/s63Lad99ZOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gwtg4G9dG8s5x2GPX3dca21ULDyELirc1XBObSFTLbQ=;
 b=wmC6K8/93uakRnFW23LQUObySq0Antdo6amiCICjTEM6U5ZE3HDpImMLdhguRpQ21CI76k3UlrsCAD7DDvqWCLEBJsUS0zr3GytMHHS3dgBacyo634aVmsraPziG0AOA/LhxlLtoj+8N4LVwSksrHttvMfqZ2fcRFIDt5GRyguiN9HwrAVxxoULadUU9OGUyf3hlky1G8lRkdERJxccf9tTvCkIayYyOAQkOVLlItN6atLtUGAzp2E1mXRQZurTDRveB4lWj68SMpTk2Tj9aArgCUy8EYfAm8DsmeJZJk1kfAT+0u2K1OyjSJYEy2TDxf5Q9stkoK4Kz33SBkMYSYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gwtg4G9dG8s5x2GPX3dca21ULDyELirc1XBObSFTLbQ=;
 b=jHNSIAIRZjRJ458AY8bcy5Wdvy/E23wqNxFCoHSrgYDnSaCWt2nJC2c9NPOzJ+PPBSrsWTIlJpgNb18XXDkKyMSNXaVgPRisL4/y971GMQqqPVeejm70JKwamUwaHdhdDuut1BAwYM6fECypxisWXVA6YEjlVTti+Cr4YFZXmP4=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by PAWPR08MB9032.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 16:21:40 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:21:40 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Khem Raj <raj.khem@gmail.com>
CC: Patches and discussions about the oe-core layer
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] gettext: Use shared libunistring on musl
Thread-Topic: [OE-core] [PATCH] gettext: Use shared libunistring on musl
Thread-Index: AQHdfTTs14BEsycwPkGZkTVWCWliO7dGuEAAgAAaowCAAABogA==
Date: Mon, 30 Nov 2026 16:21:40 +0000
Message-ID: <B6C76024-6F01-45D9-B1B1-FB73CEC1A4D3@arm.com>
References: <20261125232959.3962552-1-khem.raj@oss.qualcomm.com>
 <8A28E216-E3BF-4BD5-8778-B6A9600D9FE6@arm.com>
 <CAMKF1spb-J-C7gmaVWRjX7fFZzN4e3aSY8U8gobr67fYzgfNow@mail.gmail.com>
In-Reply-To: <CAMKF1spb-J-C7gmaVWRjX7fFZzN4e3aSY8U8gobr67fYzgfNow@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|PAWPR08MB9032:EE_|DB1PEPF000509FB:EE_|AS8PR08MB6454:EE_
client-request-id: a4dcf704-97d6-4897-8339-0ea41e7af191
request-id: 8d4d40fd-25c1-4169-29a6-08df4efe03d0
X-MS-Office365-Filtering-Correlation-Id: 31eef43d-4b96-4ce1-5a9b-08df4efe1752
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|38070700021;
X-Microsoft-Antispam-Message-Info-Original: Zb+y5m4WH0YDUw25sJ6sYXZ6CeKC2kOFZ7VkfxAC1mO0/7TZdixPGH8w0OHEYgqCARLnY9Ck7jauRNwHdnC2qMYanCeH+PAmuFVkTvMhigPSjWnD+3x/4lwiySSrshu/os9ZfAmbgWSjII4MO9IxwMw0parQU2ru57DWqrYoe0J5b3SNRKIq97/+Ktoc1yHllWVPqE2maaEUzC26vD+iL9aLPHJVNtAhe8c/X24cfWojpX/mRUn/glDtwf2An/nATgT5bWNIIoPHV3HtqOE1+gYkehnl8v3YqaBJDi2kHdCivQ+K8D4ArReNFm6KMRSc1D1xvR4SizZvisVBX0zsS73++TBsjz8hjqaF5r0bsCu6feD1j5Miir/q7XzPbstgTS7E7w4bZLpoyYJFcNbIPONVAJaWPeQCDNfTSlKsDWFVvj9Em91yXut2jc3sDiCWjz8ucexOJGVRgh/VBQj1C21ErQcD+t8emn+THaB7ypVDr2JqHPrsUCPUd7h+qW/ZJVUKT//y1jpHLE6O4Rh1k93c43Bus9xwdHgMeMm4+3/AzLaCMhwFOVaVtxlx1CTMLuVqOWq0a6gFHpec6MlIZE1CJQjNWn+ssA6sHG8grsz554Rmoh/Q8N5VnhufiRHS5j0H00ONgLLl79V8/HLR10M3rHw6wz4KNlJ3Hozx3XDm/nVJ+3kTsGWQZIIh28Q9bI2NGpqndfzFZ/SHyF9gzpMZ/uoLKgTGMYJxNFuAoRE=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(38070700021);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <A9CFAFE098C333489BB5BBE1567360A7@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: FLpsbcKFhVkXyq1UQdPrnZZEZsZ/to7Lypys4kMMPFEjlrQGeG5wPyyebY34q3eFs7BPiejo0V+nfQojB9Yeoo2RCiY4ugYJMsI962xxAXzKj1iMH1AjsXOIco/JKWsL8esxOTjVWTeqDAfK6JU8ImJ2hI8a0DQLokahqNXiEm8P7CkZ/8w6MBlFfonIqNCWwAtoQIlsxjz8Jr+FiljF52e+fI6Un6HPpQwRREvCm8YrzZvnIs/YIYQiwzsRNryBtfRs8uhNG4GqCDZHRquoThXESF0XdAdEgxVK8efipwRWkGWa3JyooWsLLzuhQjVkhFvy6D6zuMg+ib9tlEshzw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB9032
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509FB.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 8d4d40fd-25c1-4169-29a6-08df4efe03d0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|35042699022|23010399003|14060799003|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 3SGLz1ivf8mSK6eFHkxubtfqZOetHtI6KGea6dvN/ubhCtuP/Ag/RIoop5z1zdiCTb/Z85yTvOApOIzix9RtOSk4tAuKeIrPGNmY8XtbF5SfrZ6qN4/uMCLQ1+fE4Sg1xOunD6wwby6qrYUU01RSVYyBaYPOJDcHi/vnLF4syecNXkvCcXWedGzDQiiUWEpN7fincOf7MRcq9wuKpCQQ+ICsmgR9yfXAYSnkDLGA6ZB91LHPi53rCYBihgwYOEWT6HdLZCC9esBLEsQJ4f2cmPI+FGqGgOb9eyVdMyR+jaH+N19WOs+p8yKYKoN8DEII9PVebGvLyYAMV7LdPDGkZkPhf3LLjEJoSRxe0zvATWJNgqQBh5HzvFIIFQCZB1W1NjC7+58GDdhHrEe30ITlghNZJAPqUfRhHUVJtobKM40oBdqvQcJs9omUE8Z+L3/bYdSuQ0KoZmDiDv+mxDig8weQCDEFAigtojW4fXpUnylbVuVZcrqETyq+Vi9aD/Y0dGA7rdTaPsDOu09835czNQ7hcAb8fiJYa5gZfAEKzGCcKPQ4oB/lK2Q4sz11SN/BjvUYhEciXfpuF/XD6YhsxHYHyNsPXu3hgq8rMFUKNwZfbwOZAvHrI6XUJ+a1dLQ7vU8bpMGJThoL5AqeV7KOujYBvzfxNWJNo5Ic91ArhcFlfWvq1eIym3pPy6Io7/uQPjBt+1W2YZVGhUmMUd4mVg==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(35042699022)(23010399003)(14060799003)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HAValHjCd1j8onDFo3Q0wCjaJf57rF2umVZfzDQNqmq8nopQ22P/Lwd+Ra5Nb7SsLhUP3IND6q9PHW3UAp/1+EHpEPoTx0NtZVW4ZSqwRAqNzZ80zLcfM5XyDeatWPIXeLRR1PyDjBnKc4GNmzLXgUfK84TJPzWtvHCaayf9JcWQFd48PP3RH92GBrz9fh3DUQCMdINIUcwVAUcfgt4tHdv74gTzhEm2/lYIScU5hK/JXe4eshfG0Sb9qFpzasr3vlQYp6dng0QJ/9NBjP4D41aPAIugiLVq4AAhFuKcuH4NGuFMRjiNifNF+DjQ8/ktmfgLEjtCFfDPRXobx/Wwr14iKq19bRmKH10Ly9RZzKPVJf/59YxU47qrpp/lyZ3xp0yupaOwP4txalWd4gysesdYRKV5rGXT7q+vQx4FpuEW76DlOGFd9q9UyKx/XrAe
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:22:12.9349
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 31eef43d-4b96-4ce1-5a9b-08df4efe1752
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509FB.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB6454
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 16:22:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251628

T24gMzAgTm92IDIwMjYsIGF0IDE2OjIwLCBLaGVtIFJhaiA8cmFqLmtoZW1AZ21haWwuY29tPiB3
cm90ZToNCj4gRmlyc3Qgc29sdXRpb24gd2FzIHBhdGNoaW5nIGdldHRleHQgZm9yIG11c2wgd2hp
Y2ggd2FzIHN1cGVyc2VkZWQgYnkgdGhpcyBjaGFuZ2UgaW5zdGVhZC4gVGhhdCBsaW5lIGlzIGJv
Z3VzDQoNCkNhbiB5b3Ugc2VuZCBhIHBhdGNoIHdpdGggYSBjb3JyZWN0IG1lc3NhZ2UsIGFuZCBy
ZW1pbmQg4oCceW91ciBpbnRlcm7igJ0gdG8ga2VlcCB0aGUgY29tbWl0IG1lc3NhZ2VzIGluIHN5
bmMgd2l0aCB0aGUgY2hhbmdlcy4gOikNCg0KUm9zcw0KDQo=

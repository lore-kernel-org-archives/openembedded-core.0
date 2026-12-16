Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2388.1797444168138469187
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 10:02:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=nvm8K4QY;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=nvm8K4QY;
 spf=pass (domain: arm.com, ip: 52.101.65.47, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=QoxKPxp7PRLirp+ibzk5A1sLX2gXqblN8j5c7UbrtP45g0NRLuywPorW7HJiOOp9FBkPv1QaYHPji5mwKjNuRnAFULtzqn15ywGlfedDvG9B3XwVKjld/kZZDLvL87g/3PiTl6YsXI75Mveur6NnUmNrIl0x08eo1XnaCOhQV+tXBzK0cg4FdOukIAI/3mtf68IgMn/nnu/cIhbw7v5nMslg/qzkDxc+xFKr3X2pez+YG/wOsnj3CBU2rgmy0UKHbF7pTyXXtsPLKGmcRuB8PmqZOshHIqzigPpo/YmeZjITAmwgaIW+mQdaxdcXZKmb7d0HdA9XfX73IaNr37Hn6A==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NI0GAVtXLi24mER7SF+yrDUwe/eujWEQx4yyIOIZypI=;
 b=lIG3leWOwYsaTpCu8Vn2Jv8XiMfp9tWBx/UpxR5rFKfqejXuCDMo/DJwt9bDOG3mejm5+ApfNhyFbWjoECQ279JTFOsWG1Bs2ZGB9hjEiya2AshWAA6WnGpTstMK+68eCIgBsjSkYt3WXk2tSOuH3bU4TO70j724qvW00L9MIj4qV/MN3GGb36llzCu9TtfR+4mjtPNzQw1So7+K0RCdTPjLjmtBTjmRC91pMhrf01GuFWFoRRROerXNwH1jbjkwC70t7CnsEW2yaZ+noH8TG2v4O+HLy1x7AMkBkvxK3zWzxyCDU+2y1nqzl7RtHmb1cvKqg04EXOvhSlvEhWsLjA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=siemens.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NI0GAVtXLi24mER7SF+yrDUwe/eujWEQx4yyIOIZypI=;
 b=nvm8K4QYewxSnsQXMNnG+/g4pQCrNBQkHElMfBhU5HggpXW4HIqKA1iLiCYqyltlkubFqsNAbo5BTNCv04c1YSv21SyPFz7zdrCqXjDmBvSm3yf48uIUtDJPH5GVT4pw8+PSKHKX+as9xe8i901dSK9Ak4dM6v+TJlSEQc8ZY5c=
Received: from PAYP264CA0008.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:11e::13)
 by AS8PR08MB5958.eurprd08.prod.outlook.com (2603:10a6:20b:299::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 18:02:42 +0000
Received: from MAD0EPF000008C1.eurprd05.prod.outlook.com
 (2603:10a6:102:11e:cafe::26) by PAYP264CA0008.outlook.office365.com
 (2603:10a6:102:11e::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 18:02:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008C1.mail.protection.outlook.com (10.167.241.197) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 18:02:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m6hbfV77YUlmholy9jcXVVLIcI6W+zxTQPaqoLIlG6La8RgrrDDBtmYGCF3JAKWEybOGvHam8JpshIEapEeVqWNymetNsXvC4K2+VWILuvZ1u/Bz7qliUTUPE1/tnfIvGhED8bNPMm2uAf+VAJn8OuTzU2bXT9oeirY1EM8C8IKi5ySOKEHgznqSWsDud+ZpswusyoOMRIDOcqdurmU0St8Is6wOyMbPAQzRlb1NDu0KHcwowoVPrs46+v1JKZTeo7kdlBJWaskY4dWzGEbqFPan7pxBmgM7jrxfcdedu0JBK2fzxK3NnsGj3gfBlaMV0Itii57tT6gv1MA2VAz8VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NI0GAVtXLi24mER7SF+yrDUwe/eujWEQx4yyIOIZypI=;
 b=FrShFDgHx/B9fhXr7lcze+nAXuwIKBS7g3IBzXu+tY0rxfAJ1W6T4zOZTv8i9sywwodbKgYbIfa8EffKcU5nj0TJp//9pyerybmUMrT0CVW8zvIH2mG+mvlow4t1J7w0DQT0dYZRDACusjF+2aOLR/VBjMjx5vPJznEMQcWabSGd7FKcZCbtk0yZMXxAxBGku3TtiX/WK+w2R00rAbtQYJD7Sc40og9fYpPGfmKFRsDu9r3UkukLhRhJhikzUjEqFu9tN34lSJeQnYbVv8xa92NHFfJwBH11JvBxwIcPM+hDwwXhB+5rExdB5WP/axNUzOORzE8nc454ROcyZyTaKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NI0GAVtXLi24mER7SF+yrDUwe/eujWEQx4yyIOIZypI=;
 b=nvm8K4QYewxSnsQXMNnG+/g4pQCrNBQkHElMfBhU5HggpXW4HIqKA1iLiCYqyltlkubFqsNAbo5BTNCv04c1YSv21SyPFz7zdrCqXjDmBvSm3yf48uIUtDJPH5GVT4pw8+PSKHKX+as9xe8i901dSK9Ak4dM6v+TJlSEQc8ZY5c=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by PA4PR08MB7458.eurprd08.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 18:02:04 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 18:02:04 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "peter.marko@siemens.com" <peter.marko@siemens.com>
CC: "antonin.godard@bootlin.com" <antonin.godard@bootlin.com>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Thomas Petazzoni
	<thomas.petazzoni@bootlin.com>
Subject: Re: [OE-core] [PATCH v3] zstd: add bench, compress, dict, trace to
 PACKAGECONFIG
Thread-Topic: [OE-core] [PATCH v3] zstd: add bench, compress, dict, trace to
 PACKAGECONFIG
Thread-Index: AQHdgKyvpEn1wSJ+/0S54L2N5M2XM7dGWpMAgBmzI4A=
Date: Wed, 16 Dec 2026 18:02:04 +0000
Message-ID: <F148B7B0-F002-4890-A742-D6B7827538ED@arm.com>
References: <20261130-zstd-1-6-0-v3-1-b3664570bd09@bootlin.com>
 <AS8PR10MB5073FC237375C28420C30478FD4E2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
In-Reply-To: <AS8PR10MB5073FC237375C28420C30478FD4E2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|PA4PR08MB7458:EE_|MAD0EPF000008C1:EE_|AS8PR08MB5958:EE_
client-request-id: e8add177-4a7d-49ef-9db8-749dfd6767ed
request-id: f3d38641-59bd-4cbd-a927-08df5b9eb136
X-MS-Office365-Filtering-Correlation-Id: 10fa0a9f-3dbb-4fde-867e-08df5b9ec754
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|4143699003|56012099006|11063799006|3023799007|38070700021|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: 068/4E1Fmkr7wEpgIEvgCaipVaerajtENRG/39MAecmqvIpStf6iYbrPAwx5XxcsZjcxDTfEmXCIfzLe9RlOt2v4JSFDLWzW89plFNccDuLxxdZ1STQ9h29hyQYEorO/uJtD1jD8u+n8UAT5SE4vPY/tZi9PHV05DITYJKZkyPSpfNNdgrCVb0bdIVLLHM7xVGOtjCGQG8Wlkerxt3SKJCjWRg3jYeBbvh1qQrH9uLvP9wuLMMsatZL8LWhL8bajGrvpQulo0B+ZsE3mupBHwpW9ceiC6/beteFrdR0oEsdPfRln84VOn1IJ0Y2l6R2A/NfWiePv/tiIT83s8iaEWaxDypU56E5oAFC7umVqQamPbuajfq0enMFgzRdDI7l20mNKaA2n0dIvtSkEus0kx483UzYoavXePRw362id16K20jutHXLFwz2MILqE9lLB11kOeYtstZ/AMpevl32cRQQ5JUZcezwne8yxqWPywEjFdBTawBLp5KTYSSC3Td8q5/hkA3dwEq0rQSBTyBzq+3951Aa64bsqWLuwIGjzoJ2jcRhNOYebHqtPer7LttR30vn/sbXl1+LSleSszj8ZSgm9eJrvlqsUF5MBkqsaBqpWYEgj1lkHcYu0/aEtvDrOgH2V2BPh77Yjj3q51YxPudzVM+Ti7P2ePR0iPalUkWOgIMdlhuJKEqyBNPMMMC+2DPuposAmgXxy4ZpvQuPDbUc5JOR7R1kY9BQqVB8QxDQ=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(4143699003)(56012099006)(11063799006)(3023799007)(38070700021)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <1C68C9F5E4DBED4E8BFE654B97987638@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: KTUBZ7XDNZ9cuL3suP+PkoZ4eCLgiOEWxLbyMt4RyyoJTYYWALyfaiVfjYWoZzdNK4S6lfuubULTximvK+cYwh+OexOTxHxAWLoItsSu3BsvrBSHnX4Lq5ov3obDE4/YsbCuSBRBb5fgDSvhBwPywcEaff23FZ+p6KU5mcKOoz0MVYzppDlNOmgUS1S6Cgh9Y3RDjxEhK8JuIcsNHg7JzU0cnuWabT1FlnDDht7604acDIbu7GiQTj/ln23Y10U2f/OL+s4QdkpEed5DxtiQFahmuDKZTIDmOZyjh1gITeWtJYN/mLcg1A56xnucQ++bumh/Y5If1uW5ED8Qq6ofdA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR08MB7458
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MAD0EPF000008C1.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: f3d38641-59bd-4cbd-a927-08df5b9eb136
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|14060799003|36860700016|1800799024|376014|35042699022|18002099003|22082099003|261026140227099003|10067099003|261022105027099003|261026121527099003|261028144727099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: aUf80dEvNDI6NLnfaDRlE573b/gZRjGteDflZ5Ydg0FXLiNHKblTkS3zbBCNLHs0t5Wq3+I/L2z8jJM+kQ5qlE+6yUAfDQq9/9Luw5MiSCgvDg2bs0+km2rBIEA7hCLpJRDgFhpaer/+1yIjdC1x+AHDoY6AtSD02M7dwWJlpaa9MABgLmxTUwmGfgviYXqht1AZjw2YhDhDoNSZA9PvP52cxcKa+HOrcScgvy+lnu4s+PY3X2qmiyIQMfEDyzofjgMbn7qRQoPZqgRzRP6zkcyRY+Ytf6gXknB+kUqOQ4TVzbdfKVVT3YX8as3TRQIwGQljAbXml4/aLL2IqbBAVi8XnCeOoGwosTrnrLyGuC0GcUNedwS17FqFYo+Zq0ARoQecvUksez32g8O7UplkMbbfT9YAo+5GSdY8dhkTH5Rg7RvWuoFVCQCVzUP/fxuWndO25tsS/BtBRiS3pXj8Aaug87Oe2yY9RB4XUcCbuzdPuVCkrD/kEdAj6IuIRIO2C/fv5M+nVLF34Y+p3eq7JihX14txHgrxI9dYhUtAJVFB6BjM6VF+RXF4UAbfNTqa43K4UsLUcR6Zf2JhX95jDeUkwoRJ4Sz+bZBJgiplYb62ux4JOSJKoX728VJFQzF1kzSCqfr1+txIlC3+2efz/OPEkbt2dHtG5yei5aUkGGXjLxl5dPar2DrAOhiRAGt8oVYjri4SUaN9XSMj7DfxnQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(14060799003)(36860700016)(1800799024)(376014)(35042699022)(18002099003)(22082099003)(261026140227099003)(10067099003)(261022105027099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6l7TV/CsHu3lG3i9HJNAhjdfgNNJLs7rIkJU7Ddae39bTwoeUZ6/mWH1EOHPqW0mWn6tjcylF3xM1eV0QHFqXv/oMM3jCDcT0TuE6c5popWyBNRgXoc87F/jbtmTDPEjxdikfbxuRkLtXjwqYCu5NLd9XFIBgsAWF4EB1MxFIx0u+FF/nFN9L8wfR6jrsLRC7+dJuWmGG/oXfKFGDSZQMkS2Hmkd/YtFrMr0y4vs2zJQqhd7/ytDYMOREkDiKYG91StwpdAvDbg+KNAB+Px7gn68x6ciADu8D7U91jA0AxDtFQSYAI35YX9CnHup+zuvuc1IVGdsyIWmpjrzrz6DF0525BarX6z+RpKFfyEoaxzuz3kvn18EH5KFsFIINIvTn2wwCq8DNQPMMbK6pOrGEqQw2A9ncJkPpCvah9mK0DdV02m6CusMNcpru3TdIAT4
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:02:41.4845
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 10fa0a9f-3dbb-4fde-867e-08df5b9ec754
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB5958
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 18:02:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253113

T24gMzAgTm92IDIwMjYsIGF0IDA5OjM0LCBQZXRlciBNYXJrbyB2aWEgb3BlbmVtYmVkZGVkLWNv
cmUgPHBldGVyLm1hcmtvPXNpZW1lbnMuY29tQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+IHdyb3Rl
Og0KPiANCj4+ICtQQUNLQUdFQ09ORklHOmFwcGVuZDpjbGFzcy10YXJnZXQgPQ0KPj4gIiR7QGJi
LnV0aWxzLmNvbnRhaW5zKCJESVNUUk9fRkVBVFVSRVMiLCAicHRlc3QiLCAiIGJlbmNoIGRpY3Qi
LCAiIiwgZCl9Ig0KPiANCj4gVGhpcyBzaG91bGQgYmUgJHtAYmIudXRpbHMuY29udGFpbnMoJ1BU
RVNUX0VOQUJMRUQnLCAnMScsIC4uLg0KPiBIYXZpbmcgcHRlc3QgaW4gZGlzdHJvIGRvZXMgbm90
IG1lYW4gdGhhdCB0aGUgcmVjaXBlIGNvbXBpbGVzIHB0ZXN0c+KApg0KDQpJbmRlZWQuICBUaGVy
ZeKAmXMgYWN0dWFsbHkgbm8gbmVlZCB0byB1c2UgdGhlIG92ZXJyaWRlcyBlaXRoZXIsIHNpbXBs
eSBsb29rIGF0IFBURVNUX0VOQUJMRUQgaW4gdGhlIGRlZmF1bHQgdmFsdWUuICBVbmxlc3Mgb3Zl
cnJpZGRlbiwgdGhhdCBpcyBvbmx5IGVuYWJsZWQgaW4gdGFyZ2V0IGJ1aWxkcyBhbnl3YXkuDQoN
ClJvc3M=

Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7299.1796388247948262426
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 04:44:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=eP/WpOMe;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=eP/WpOMe;
 spf=pass (domain: arm.com, ip: 52.101.66.43, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=XQ0lWQcuIUbAQxrYHLwBAv/2Y/EoqupMmXoriZmNFCBqlhl5x20zDAhW7/HFKgyRtjVruWkKktIyYLXgrtGxaNdHmT1T2K5N2OmGqdAb0n8Y3OzZ6HSi9SGAMh32gvLIwDgeQYvdyhCsF4/s07oKdy7YWBRDkFa/UM3ZB91PHSNbEJuGkcK4o9SMYKZoee4zOxwf+AVPF2RK+g5Ak2OwXMrAAOmBW42NkdT0Dpgb1xUaVXkrgsBuQlRldMWWCbVVfmiZmFTY9xuXmREmKdbTtYIzwWflP0/P8d+u/qy018riES2RvYkdSjhBrlBu4OmOtH3rYKXkUVF59zpO08rvpQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BfP9k7Ad013f4P3COQtQ9w/87GtYJ73ZU3jc8t1glms=;
 b=n63P1t9QiCvFO4xAYUKlmK/ZRj/dMZ9Dkha1M1gS2fKPqdPJD+Ypdr2UZuk50uas257rHGsNwfi8YO7cfHwiWG/FSyirBN6eK3FJXECMkWbrGeuLquvTqCohZTTzBELuD/czd9mVsrWRTyB6jhBnKbcrKGbxQvFtLzwEvMyHGlOTuhnHF92XSe54MdF8Z3AneBu9pj2sLeWQU5yA9ATflLpGikNwzV6kZe1b/gcyISGGpUkCTOIjeHEUiAX3UsKA7UTHs0FWcdm0dYNsxt1IBeo+qnKTB5m56Uy19RlEi3GP3CQcyIBCqXx/6FXSce4BNxf/GVyUre1jGcc/ZU8/HQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=est.tech smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BfP9k7Ad013f4P3COQtQ9w/87GtYJ73ZU3jc8t1glms=;
 b=eP/WpOMevBn1axLhe77/TQJwc77bQNl77ISIo1u48ewyR6/2rOcaUnF4NeXo0EGmC+OJuYxSD9akvmPjBm7iZf1b1fuvfVW6NxxMXlimquQyM8/22HoaGRZI2J/SKOgLt4uBM7O2jjDFvVIeB0FAshEuY4GCRtk8CBVOHvzvUjk=
Received: from PA7P264CA0290.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:370::8)
 by DU4PR08MB10960.eurprd08.prod.outlook.com (2603:10a6:10:56f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:44:00 +0000
Received: from MI3PEPF00008495.eurprd03.prod.outlook.com
 (2603:10a6:102:370:cafe::52) by PA7P264CA0290.outlook.office365.com
 (2603:10a6:102:370::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:44:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008495.mail.protection.outlook.com (10.167.240.180) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 12:43:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R15ZtCcg16kWN5rsHpwFlkUA8xXDUTbfiqpFwVWoj/ELtqFPgdZdarBOuiSUPgCCC8gaguAeBIpewT2DK1fexZyX+wQQJ/9wrK3a8WrtpqacZgJVwzjpnsCl2kEYT7TefJ/IS2iNhn/b4wPJ44y7uBKDFmQD6Fnio+WlKZkCKK17AKUyZ8P8CTwL8gKjXrCZkoYagx9HEq5ATshC7oE2lh7TFpjlvJ1x5PdOfQwIj6CCGmjukzbb6mw7GhDFJB+8fWyv5Nu8Hx3FFHE/foGAYE/vDajItSe1BTkTjWJqUawvyP6ORszCVIL7rrKfQyShYCEYu/gcHYfzDXV9NW8AWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BfP9k7Ad013f4P3COQtQ9w/87GtYJ73ZU3jc8t1glms=;
 b=QHn7PYqVJCD5pluIfVftlXvmt+6X/ZPSlz8GCff4dq5PTK3IroQVrnwtEMu6O6jdj883w+Ka417xbtnLJdvWEV7xCbZPweFImYcKcdkqy+7/hEj6qXM8etatx9BO6VAfGLqn6gqu6Ym+7yBWOjxEiakfYo/YTUTTGeLDNa1yIVQoSPVK7JiZKwTV5ZF1QklWwp4LJJjMPXoTzil6RIpgakUmCaKlaJ6lMpABNZSqiNNtTLZ31fDbfWBkrJWG/16rGmr4FgNMR04yQBiVQoqp7qIIEiNWMXJ4WKO0dGroyzHNJ5Q/vWeOaNtDsQd1RJR3Ac1jTfg1QGqbqgVd+i+qsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BfP9k7Ad013f4P3COQtQ9w/87GtYJ73ZU3jc8t1glms=;
 b=eP/WpOMevBn1axLhe77/TQJwc77bQNl77ISIo1u48ewyR6/2rOcaUnF4NeXo0EGmC+OJuYxSD9akvmPjBm7iZf1b1fuvfVW6NxxMXlimquQyM8/22HoaGRZI2J/SKOgLt4uBM7O2jjDFvVIeB0FAshEuY4GCRtk8CBVOHvzvUjk=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by GV2PR08MB8172.eurprd08.prod.outlook.com (2603:10a6:150:7c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 12:43:26 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 12:43:25 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "jaipaul.cheernam@est.tech" <jaipaul.cheernam@est.tech>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 3/7] dhcpcd: replace INCLUDEDIR patch with
 CONFIGUREOPTS:remove
Thread-Topic: [OE-core] [PATCH 3/7] dhcpcd: replace INCLUDEDIR patch with
 CONFIGUREOPTS:remove
Thread-Index: AQHdgY0uPjU9Hu2qhECNdvItD3zEELdM1vSA
Date: Fri, 4 Dec 2026 12:43:25 +0000
Message-ID: <1D0FB55D-4B76-4A7F-9A97-C6C6D74F44B6@arm.com>
References: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
 <20261201121106.51697-4-jaipaul.cheernam@est.tech>
In-Reply-To: <20261201121106.51697-4-jaipaul.cheernam@est.tech>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|GV2PR08MB8172:EE_|MI3PEPF00008495:EE_|DU4PR08MB10960:EE_
X-MS-Office365-Filtering-Correlation-Id: b7692129-c38a-4ed8-b98a-08df520444a7
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|6133799003|22082099003|18002099003|261009223027099003|261028144727099003|56012099006|11063799006|261022105027099003|10067099003|5023799004|261026140227099003|261021121427099003|261021123027099003|261102123227099003|38070700021|261022075727099003;
X-Microsoft-Antispam-Message-Info-Original: m0v3LkNo4cIRFirSdaJM6YV9VLbWJjxSmpjiitsjExAzHzZT69TUWN9c3QpG8nIPoJwbKwomyAqRZQA5j/J3B4PdiJurCSW++gp1WbkWwR7A1h9KWFFHn5fX4nbMmnq0U35C4JvoZD88qJtJGNpSUrUbM0dRyXw+ihhxvE45HJAJTE5vQN2iatjrFxTR72Jyo9LQPLhRTVtrs5RRUKQrlwFUv6E0WnVzRtxeUx4mvF6RtZg/5EHF/EIzXyV3vl4HgKfBj23Qyp0RdgyB4181kLeiC11SB/CVtXWvcEUPhsNgZuyp0ZVJlKCYZPOqrP5l9f1b3ErSTHW74uVXyYwf6ilO3VfHj6A6tFhFWXd89TfvMB5x+TS1QkRM0hx8WV/F05Vjh+jShObXzOf2hVyeSsYOdnYnWa3dNYlgSEouau80jtWGWGgczJeJbofDH409NvVhxFJszxzfsjpcg1sIRykwuKbipLFhNnIPYZS4y9L9IabI134KTJUAjz7hsZhQ2auDWLb6ZwCIrMDJgqx/YR695OiD1lCgyseWnnRCuk/Tq3Db8OfYK5vUCem6GMqIdoW29xsi5TsEPfzj09C3UQVYIMVzcbI8y7tcPvDh9eHVo9pGCaTvWsWrPg0R5D+M105hfD1TnMGXguUydjK71bEsEY64V+H5regVM27Z1bkX1obbEZZ+YieHwY9w4IdObw/fiahPYJrrVKJio9BcoWd3ZPDFbH6Sbr279cdutU8=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR08MB9410.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(6133799003)(22082099003)(18002099003)(261009223027099003)(261028144727099003)(56012099006)(11063799006)(261022105027099003)(10067099003)(5023799004)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(38070700021)(261022075727099003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <2459075126651C4E9CD10B8B80E087DC@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: HMMyLqi4zn7otfusrjlW3SBJELW3osbSQcKcEEjTCtcmiO4x2ejcSwOUHeESiAF3wNlGg9dBhaJN8/uUb58CTiYPbSOe1+rGS8ftaD9ZEzMyRXjI1ATFHHy+ZW7J+sQbbbsxRywiXZhNzFh+WELhCj3PE0PolUpjmu0oW4oKIPlI/BRNzLc8b4saRElgGmpzJtxXSjH+x4xPu/Y8z5/oHLGoK3S/SrtsxJAJFW+YPoEwdukKXsQXF99K9HZVS8ndJhvL8j2tLAd/XeaFo2A+BzDYzHcIZKL7/pMp21FbqTHMJ5goa3iw7TcXGMXkqY3KS/i2ewL8RY7F49plHrdsww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB8172
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008495.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 677c1ad2-9da0-4623-264c-08df52043076
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|35042699022|376014|14060799003|1800799024|82310400026|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261022075727099003|261009223027099003|4143699003|5023799004|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: J6zaHDu1r7/aNBN9J2TQy7WfgjVJrfUFr+oB/CTu/c8d6l/OX+ynNb6NakTOAflTymYHaU3vSJVnXCFlYw6YF4/LczskoAi57IU8nOiCLqWLYH5ocW1B2A+sUgf76+0r11Y3grQadHmPh8fB/A77nOQm2aA1676yGttlDgHaVBbH1XgWrSo2NLplHqFTzvar+SKmLzI2QJyafSUVOHivxy1rPIN8z/yGSJPUVgPv9Ltt8eo+qdOtYKFHRmAl1JdfTOHRFRMoXJltHlOZNR2bv7VS4pwWolxRCTpMgPjJLDmO94AgDd9a9dV9RUS/qwdGkgk6z2ofNMXT7KdXf0MOkKGYxAB4XvnkxVJDfUcuEA+DCF0kYYdq/xje/gxLpFSMfVj5g/pm6COBCb5czeYFdHVYsH9tUbLOlROsOerMTCTWSIhNbATxcvVe6IhRVHD8d4pmgUWUZ6/uJdA28lR0B/LexOe41swDxvEuEAr6HUJQqFdzR14kz4pdZwXGaj68GMFa92QfW3E0nF7R87lgjyHCTICdYyqgscCkhXwI9rW8KN/YohBi23KavPb0hpJcpEg+ITEwn9ABMK4bBfflgELEa+3G/4A3Loq5/1P+3z8pg+lV9n9mwrsjYRMO78v7DRo4D3aNb4CUl1L53UcJngyRlJM+uTUXfRShsmM8zFCuQ4rb1TXRkDSUBdyYERLdwi8SHZ3MxR5vvVSE64AcCA==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(35042699022)(376014)(14060799003)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BP7i/1KwVng1/DmcY5lAh3lk8pU+E94ZrqWTEW+WLSs719G5Xf8LcGLIO8KHsHYx7oPZUnQd39ui+RX3Hg3zmQn8ve0eGFMVnS/Pc22V7SCLi/agBZ8+e1AAPROIx3EzYKbqpWPM+JGHw+tyOJwKKL8ilAJUziKyDVFYPPYbCmQvWspqJ/EdVrf4UvuNG1eZZvYOJIGiR/YYwUCHseVUUhRhTYiaqAwMMo7x6OLD7+rCcEplovO2fXxMJ+BZBOWsSzvDRqOLTiKQiO+3N21rvUppI52HWj43BzfUni7H85+4yJweSKS1Pyz7UPnfRbGsfvelYaLGgYhFba0C13FlzaGIE4bHEKjR9yXNxRjcTwufRTgN9TMr6uDYgNllTo8SRdr1vdh39y41u3DVOPUTSS0IUaID5W5WwdEXt4DUXhQOWeFXAasKejc5S3LVfpin
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:43:59.3993
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b7692129-c38a-4ed8-b98a-08df520444a7
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008495.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR08MB10960
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 12:44:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251961

T24gMSBEZWMgMjAyNiwgYXQgMTI6MTEsIEphaXBhdWwgQ2hlZXJuYW0gdmlhIG9wZW5lbWJlZGRl
ZC1jb3JlIDxqYWlwYXVsLmNoZWVybmFtPWVzdC50ZWNoQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+
IHdyb3RlOg0KPiANCj4gZGhjcGNkJ3MgY29uZmlndXJlIHR1cm5zIC0taW5jbHVkZWRpciBpbnRv
IC1JL3Vzci9pbmNsdWRlIGluIENQUEZMQUdTLA0KPiBwdWxsaW5nIGluIGhvc3QgaGVhZGVycyBk
dXJpbmcgdGhlIGNyb3NzIGJ1aWxkLg0KPiANCj4gUmVwbGFjZSB0aGUgbG9uZy1wZW5kaW5nIHBh
dGNoIHRvIGNvbmZpZ3VyZSB3aXRoDQo+IENPTkZJR1VSRU9QVFM6cmVtb3ZlLCBzbyAtLWluY2x1
ZGVkaXIgaXMgbmV2ZXIgcGFzc2VkLiBkaGNwY2QNCj4gaW5zdGFsbHMgbm8gaGVhZGVycywgc28g
bm90aGluZyBlbHNlIGRlcGVuZHMgb24gaXQuDQoNClRoaXMgbWFkZSBtZSBzdWZmaWNpZW50bHkg
YW5ub3llZCB0aGF0IEkgZmlsZWQgYSBidWcgdXBzdHJlYW0sIGFyZ3VpbmcgdGhhdCBiZWluZyBh
bG1vc3QtYXV0b2NvbmYgYnV0IGhhdmluZyBkaWZmZXJlbnQgc2VtYW50aWNzIGlzIGp1c3QgY29u
ZnVzaW5nLg0KDQpodHRwczovL2dpdGh1Yi5jb20vTmV0d29ya0NvbmZpZ3VyYXRpb24vZGhjcGNk
L2lzc3Vlcy83ODENCg0KTWF5YmUgdGhleeKAmWxsIGFncmVlIGFuZCBkZWxldGUgdGhlIG9wdGlv
bj8NCg0KUm9zcw==

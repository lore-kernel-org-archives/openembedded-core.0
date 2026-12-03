Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.322.1796318504855978897
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 09:21:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=NqKRXOWN;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=NqKRXOWN;
 spf=pass (domain: arm.com, ip: 52.101.83.48, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=HQqFqIKin2vcBgyf8Eh4GEy1D/sPqdb8aAh4onM3pEf08mL1nKeGFkWAm8/Q0wPNvPjKBzpQxI8L1E1RQKZDEJDxtX5+tmUI566cKdOkeUChdvV+MRN5XHzurJ2/qeyqU7E7RA5golRXeragsXK8JB+fTVktalDVKfzuyE39E2VkW+w5E6vGYMrEQVoGdC9nHgKccYVx4pSgGl/zxP413hoxdlhHEVBcjbgWHLoywDBtY357xXS9eRC/tVCZD6ffZtlVz1ZuOsL6/D3/XJIq8vLNRP3PFH0NmQFOtx7voHvtWZJQj4pbQ8QD+OzfngAyFkPlfxdi67pOK4v88mMBhg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dh4Hcg4/FZLi2ZS+wpG8hMa6IoDiRnZU24bjRelo+cQ=;
 b=SFBq7effB9Vgyyxdawep2Zk/9iVyawjfHkNRY7BhDnLoVKkG3keP5bsP/GgFgGG0+HZ44W+rJxFofjNrnLJQEdzFnwHRhYHyNTaDb/5jN7yAwEbasPvLKVLUSpWScayQMyHqmDCLCeE57sq5yrNexkKzJaOrW6EnmeI2Otkoin+rbPEGymM6NkkIBLRzTzV2N6qjaITMyQ4LCXnOL+OwHeldCa9HXIziGkEmvrwdKTeS1Onkrkh4onlH3k7L+DG+/JuDBxg2wjGw7osoSshhtKTAM9LG41rqQofJojTjhoUcJ0J1SB3+SBhpeI9p4VjcHLstS5/G5EzKar8xjsRGwg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=konsulko.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dh4Hcg4/FZLi2ZS+wpG8hMa6IoDiRnZU24bjRelo+cQ=;
 b=NqKRXOWNXC9LWY/5YIojv3bbEJtAeceDijozOafW1fFEwWgzL0S/fWySIJAeZpwIxF6cdaQTZgc5WbbqKdfScn3SDtlBa362GvYBRwlTu8LgKr1LqbIurFQDUbfhxE9R1/Dsklx45IkmSCQC8Zd5jy1Ih78ViIyLvSvS8bxyAk8=
Received: from PAZP264CA0147.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1f9::13)
 by GV2PR08MB11467.eurprd08.prod.outlook.com (2603:10a6:150:2b0::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:21:39 +0000
Received: from MI3PEPF0000847F.eurprd02.prod.outlook.com
 (2603:10a6:102:1f9:cafe::58) by PAZP264CA0147.outlook.office365.com
 (2603:10a6:102:1f9::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:21:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000847F.mail.protection.outlook.com (10.167.240.166) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 17:21:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Aer76maTCgXNAtc6Ge8Qb7G7oiJiECUQ+LwHIzBHKCLgokM5+M7i5kCyt7KNt4LRChcNEBi1m2AD6qEaSwXQkjMK9f990b9tqYZGN4iuRkCt/RjS6E2eso23RTRXFMyZOm1O6ICX+zcjzHetNQpfjF2kD8OuH9B62q4ShoIjb2U/amiOBXt4G4GMZG31g8a51zxACZTGX7SI0n+S98CZEADURBKdtSRVuEr2fd/AcK7GoW7Mn/s+IMHBce1qdvgC8Ug0bghnmch5AgHnJVTMqbS6IhnokOPgQ6baRCXlwEeHsnmVVhlX6/aFektUcmBv9apTHVGMAsN3giGPu8M/mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dh4Hcg4/FZLi2ZS+wpG8hMa6IoDiRnZU24bjRelo+cQ=;
 b=em/iHh4Zdts9MAnt1+K+57guKZibkavNXJp/t4N3AAQkzZ/H70gtdtqhDB0VRPx+XJsyeDB5MV3LbvoBfYdx6aI2x6A78MkYheh2E4nKnd9JZr9tGd6FobK25R/hjRyTymPrdHEKGvQjq6X/KX2KDn7Ubph1glMgdAt9TzRxuvxz3PtkY4/4dHzVIu4f6c3NaSV17V7SD5wGVRxuL9FQW3iCUDNPScC+b1Y1YnRQbCpvik+Ujmt0a7uL1Lx/00eSrm5jh5CSg4VYsuO7Wx2ukM8JvtV8qE1xZ8Q0Rgarf/otu1XGn4OBSI5rkzZzbZfwwX6t9QiG2et1k9omgBKkfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dh4Hcg4/FZLi2ZS+wpG8hMa6IoDiRnZU24bjRelo+cQ=;
 b=NqKRXOWNXC9LWY/5YIojv3bbEJtAeceDijozOafW1fFEwWgzL0S/fWySIJAeZpwIxF6cdaQTZgc5WbbqKdfScn3SDtlBa362GvYBRwlTu8LgKr1LqbIurFQDUbfhxE9R1/Dsklx45IkmSCQC8Zd5jy1Ih78ViIyLvSvS8bxyAk8=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by AS2PR08MB9643.eurprd08.prod.outlook.com (2603:10a6:20b:608::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:21:06 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 17:21:06 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "tim.orling@konsulko.com" <tim.orling@konsulko.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Bruce Ashfield
	<bruce.ashfield@gmail.com>
Subject: Re: [OE-core] [PATCH 2/7] licensecheck: add recipe
Thread-Topic: [OE-core] [PATCH 2/7] licensecheck: add recipe
Thread-Index: AQHdgUb/eKrxarnK+UWOvNCAJaQ2k7dLksCA
Date: Thu, 3 Dec 2026 17:21:05 +0000
Message-ID: <E28AA51F-1DA4-4C8E-8E09-37CE0FF3EF24@arm.com>
References: <20261201034910.25521-1-tim.orling@konsulko.com>
 <20261201034910.25521-3-tim.orling@konsulko.com>
In-Reply-To: <20261201034910.25521-3-tim.orling@konsulko.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|AS2PR08MB9643:EE_|MI3PEPF0000847F:EE_|GV2PR08MB11467:EE_
X-MS-Office365-Filtering-Correlation-Id: 635c87d3-8a14-49ad-9d5f-08df5161e419
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|38070700021|56012099006|261021121427099003|261102123227099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|10067099003|9063799003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info-Original: FSLJQ1o7HRm+UGRrQGCV2k/L0815lUVqRmDCdp0pSvdP3mhr0pgaOhVsJ190qkGA7z3xWsklhLqC766mjcHKV2g8neYcvxIdyXDks1COskjfFO5wC/4gVK1uc1KZtpdCujELtD8Cro9yHUdfYEsSpK23RxUhv72PLNnAXt3QjIM6tpqQ+sZVnjhfmmVXo6abZwH0l36EQcQIPKOvHxJ1iCLsAcCr91r6N8r8hnZD8DwBfljk/zISRtb875nvM1zjs5qENEwOLshewDAucn5MK1IKwwyOkgNDl4uLxs07SW7QLGIcfhTjIXa7VCSfm/FmlMHKCP7fsq9K5rFoVd9Uzrn+97l+P+gOMwb/7Vcr5yXmOhRNmeI2cnqu/nCBktuDrH6OHbE7rsoy8o2fKL1DudboltmCoqXrqeYD/pGOjP3umE8WKQk6wY3Aq4C6KI8VYi5hNfdGBGWwpSnZkhJP37OEe+mMj+8dlDcWvMRXB0Jr6Bi3VO8CTTZIQ3OTsbhqT5Q0wcyceddFCILu4Ok2HUeNy1D2YibFozFr2REDPY0MwVmwRk5xIiQPny+J5XOEsAQ22qsx5wWhbP+vIuxRAMax+ABwYb0eihYDA7xjDpbm4P8s1dDWoo2SXhJ8pWbAgmm0HVHvDf0wg+03Lx8CLvUBcn2b8YANw3Xf6Guqb+UeissWvP6aZlMV4RMAiUYBp2ozb3MoBR0ifrCONgHnug37NMlKqVu2Mx6r45rTozY=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR08MB9410.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(38070700021)(56012099006)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003)(9063799003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <0BB6FD01820F944AAC38C8FD1EFB6EF5@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QsEP3+ng4C9kGB+2KHrf6mJkoGtWxzb5AELtVn5GH6CnR3e1VspPe6FHlBBi1KDjX804XobSEJz3wjRXkDw4qExwh5e2WIb/oYW2Lfc36/WN5qabIWvQI2PCwHjx+z6U3SFzQT3ZQKN5baask+BYR+0Nu6qgOWBDj2XC7DY7QVtuv7tMGC1UWyhJW2smpQfsi09XGFNEC0d5mZK9MKcq3n/tRBLDPqmF9DhopnX+wA/DTe+kVS9aeEJ8Nasbgs1EuqLVVa/Iaz4Fgu+lIBnByWAUK44lR+uqIAUiAwndOeEQwentxbUXKbcrVULg77+MwLFNX0TfgS25r8DpykpOkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9643
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF0000847F.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: aa9e5fa0-bebd-4418-bae2-08df5161d064
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|14060799003|82310400026|35042699022|376014|36860700016|1800799024|4143699003|6133799003|22082099003|18002099003|9063799003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261026140227099003|11063799006|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 3PgaxKZKIqI+0UnX/neAkBaBr2Az0pCj77huPfIquMX7vjt7H2DomzQEKYTIwuWCsqXMGpjgRIsDsQ5767yUs6RYwFRb0MGfDelK7hck1qoQ+etRZwE9jfEeoL/nVZMXjOrShXRp0M5k65RKwLLF80D2y4KVCr1TUjxkA6SHLt7jC5Nsn0ZR4PQ5Z9OivObY11yH765ladrAA3w27mcgRorj/6rcxCQNa20ypjtxoCEemPvhFiglmTenQO3HmKz7kJWZw1Ro05P5CNccIDGey/1pa7M22CkRFfhoT6oGLeitITl2z68GuEseujhjA12dWJpH7D4D9tIf90vpljCpiVD6S1k+OyDAxsFS/4xl6xIbA4AaK8JVaSAgIar57/Tt9ezyIdWxD4s+gCZWM8a+VF5iQI9PUqJPz9sHSQykH7DXuVZgK/MDm9Lxys6d7KCb0pA9B75U6J9YbPeeBvsicrzo/AUHj768d/ZySFVHpA7fKs9LHYi0ruU6brHotDH/kmYW57Y2eu5EB+FrlHAlfqOVVEYSLsL8jshfsOTOdk/BfpeTIAbuZydUM9wHL5291yzPAhAp6XKpTWlN6LJgv5wu1xA5vhc9tYhh+IDe6JhX9skida2TN8Hk/i0XEGdaDWXbLGmmAAKiJHEzL6QjyVwA386MdRVPr0BONqYF3sicsmCVKZ5qXxC8u0CpagHo3CxcZv1Cx944aAEpIMKxZw==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(14060799003)(82310400026)(35042699022)(376014)(36860700016)(1800799024)(4143699003)(6133799003)(22082099003)(18002099003)(9063799003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261026140227099003)(11063799006)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FMS8lMdrrmAUg2u+Jzl1A0GWt+uKcF0v4vpc2WN90twfUnH4xlXPIXuiETNDiSUEqA9Yj3IL2wUyMKFZ2bZwNeHMoJUAwmnGEZmcNrPZfe1IoOSYMxTqXOLEFit9Fp5me8xymZRVT1qnvKc/2IZ3+R5UdVcs3TCTCIXFYGQl/n+kIzEbrDPX2Mvr9E4SYvetl+kRjBnUHOziMR2JbVVrLbzX8Siz6/6xaWFahcAvIo4NJ8qLZ1gXZ3ka0KvCJ1ESHIIFw8I+l0R+peazPsAsjXoeV9frqSGixq5vKnbuvmaJX4o0gnGBU7DCTpjxXuSI9Ojq2hQO1b5lf3WVJ6qBvTUnfK9FqZbke/43YMaaZnV2y2rQ2XHNxLJKbZf1xoJjAmhdhvLBQVZqws7ZcGHosc3oSn11RBSASnE0DXxYk3d7GtlNImICcHiRslltN8/3
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:21:38.8909
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 635c87d3-8a14-49ad-9d5f-08df5161e419
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000847F.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB11467
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 17:21:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251912

T24gMSBEZWMgMjAyNiwgYXQgMDM6NDksIFRpbSBPcmxpbmcgdmlhIG9wZW5lbWJlZGRlZC1jb3Jl
IDx0aW0ub3JsaW5nPWtvbnN1bGtvLmNvbUBsaXN0cy5vcGVuZW1iZWRkZWQub3JnPiB3cm90ZToN
Cj4gQWRkIGxpY2Vuc2VjaGVjayAwLjMuMSwgdGhlIGxpY2Vuc2UgZGV0ZWN0aW9uIGxpYnJhcnkg
dGhhdCBwa2cuZ28uZGV2DQo+IHVzZXMsIGZvciBnby1tb2QtdXBkYXRlLW1vZHVsZXMuIG1haW4u
Z28gaXMgYSBzbWFsbCBmcm9udCBlbmQgdGhhdA0KPiBwcmludHMsIGFzIEpTT04sIHRoZSBsaWNl
bnNlcyBmb3VuZCBpbiBlYWNoIGZpbGUgYW5kIGhvdyBtdWNoIG9mIHRoZQ0KPiBmaWxlIHRoZXkg
Y292ZXIuDQoNCmxpY2Vuc2VjaGVjayAwLjMuMSB3YXMgcmVsZWFzZWQgc2l4IHllYXJzIGFnbyBh
bmQgdXBzdHJlYW0gaGFzbuKAmXQgaGFkIGFueSBjb21taXRzIGluIGZvdXIgeWVhcnMuICBJcyB0
aGlzIHJlYWxseSB0aGUgYmVzdCBjaG9pY2UgaGVyZT8NCg0KSWYgd2UgZmluZCBhIHRvb2wgdGhh
dCBjYW4gZG8gZGVjZW50IGxpY2Vuc2UgZGV0ZWN0aW9uIHRoZW4gaWRlYWxseSB3ZSBjYW4gdXNl
IGl0IGluIGFsbCB0aGUgcGFja2FnaW5nIHRvb2xzLCBhbmQgZGVsZXRlIGFsbCBvZiBvdXIgY3Vz
dG9tIGNvZGUuDQoNClJvc3M=

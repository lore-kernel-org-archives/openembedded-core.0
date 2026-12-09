Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.38])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7298.1796812931743907646
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 02:42:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=lBDTkHAj;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=lBDTkHAj;
 spf=pass (domain: arm.com, ip: 52.101.84.38, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=pgvoKkY5plaWmp/UbmzpU92gOBGwjGrCcINhAJNJP14YhQSxqy8EP4qo/qw3/MKaRmjb2l1sL0Pf9CYnKN8pExYUw2P2FjP4LLFxDjx/b5/ACMYtwckjG2qOsOSik9bqC5+/cNitJg8ypba+1n/jsDT8XXS5i+QoZchgPurpKleONbS2NP2cXTNi5v2KaVIPzYzV/UoFgDD2jX3SrGhK6Xgzo7695ez/pCWJIc4k9e2Rz/Axz8wkUHr8iA4tUmsPzr7YwdxR3eOFl2VV3wX72vkZeGVsyUafF8+CKO14axTMPYT9JSsZwDz6u6V7HqbnaCMqogdecGE6qAdxUhyQBw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UE9htJOwJZBv9w54c0lkN9GTLWB/LkOGwygd6aN0lEI=;
 b=VuvXNBplM1qbIdLVVTWLiEbWe7VfOgGG62qaHShvhUW66cxRq+f9hytFEz/asJtIKDU6+osNLvwu28ECKWYBVk8HJSpknMzd7e85lJI3cHbfPd/qWrXztVryJXeS9mcpMaXYA7Pv5LTJPUewRIkb/el8f6w5YUm9N6BvPfL1+8P27goteHKTOSMiQPZ7Qt69pb2r36cOmB/xendSTHeL9Oyaz8PmILx5d4Dt23sSAcUAFGJjBpFG9G5HJEyGqc0dSx4yLLHbgMMBdnC+7JYgH2AJUjtxX1bU/VMyk3ll5Cza2NRqpYcD/pp0ayMkqTtBhWfx1EbLHsbO56UlF1AK4g==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=est.tech smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UE9htJOwJZBv9w54c0lkN9GTLWB/LkOGwygd6aN0lEI=;
 b=lBDTkHAj9WDpBX3ZCxrVDBBYV+s65lKGlRa80PRi0+jmuGpIbt4121Fsy6UzjKYlkpnDauvVzytFPGhN+YuGLFIj1dhNor/hZ8gZy8Qs0SRZiLN+J2/pQTc3rzX9kJckrinKEcrGbr+sX9NghUPcMsnayhSEMY12Sa0sGYC8Qnw=
Received: from DUZPR01CA0141.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::28) by MI9PR08MB641028.eurprd08.prod.outlook.com
 (2603:10a6:290:b6::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:42:07 +0000
Received: from MAD0EPF000008B8.eurprd04.prod.outlook.com
 (2603:10a6:10:4bd:cafe::2b) by DUZPR01CA0141.outlook.office365.com
 (2603:10a6:10:4bd::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 10:42:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008B8.mail.protection.outlook.com (10.167.241.166) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 9 Dec 2026 10:42:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R4InnesaMs/GIU30JClBs/FPnnJvkQC08kTri4pZE+FkMpkKB/Cd0XGEqQUNF5TYGugHwLBr1iUhxhIeswSFm6F9lHV092ogsNDo1UgM3XGdSn5tN4cGb4MWmEAO4NvSIYYzG20a9tl5Qe2Rdf/qwqy2mYGVykZOrqQvImMkhbim9XGbUMqvSGJz2vEe2sn4tvZvHrNAgH/Ir+uvpyM6T5ZzrTODHxGANhEEom2RQfGmwi+5xcKFgaF/GNn5JCcs4K3H0L7kFHg+1hQKTMDsFxcht5jajl2G7AivfFu9Unyh+rB6PXkCEAVZX9kD/RSMr/mQlMIhtXXJptWWLh5ecg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UE9htJOwJZBv9w54c0lkN9GTLWB/LkOGwygd6aN0lEI=;
 b=bHh4dxBns79Yl50VrfKXghpX6WSMMeapVHAeoYJFVTdmiDKYlOsC/8CbZQbep+eKQ4vWDiVkIj99SXVVhB9Yw2CsH0M1MatiUhts1VATCPz/RUbc41a8HbOyXnm2qRv/6v2ue5lFJyHs5V/CUmbRECIDAdY+uEcOEf5l2lw9VPnn7Q3FpZMu18yDinMuUgAsfarDT/rJeMqfPgMtDwKUggmL9kT1jZk7r5CgsB+aOGqnR32tGeWtg28izjyCXGSMfbU1o+yM3z3g8XCYQyq/ndmsgzGXc+Gmblxao4yWc0idDXTO3iXSlbKV+VBT4jynmO4WWx0mFJ3AO9JYG5to/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UE9htJOwJZBv9w54c0lkN9GTLWB/LkOGwygd6aN0lEI=;
 b=lBDTkHAj9WDpBX3ZCxrVDBBYV+s65lKGlRa80PRi0+jmuGpIbt4121Fsy6UzjKYlkpnDauvVzytFPGhN+YuGLFIj1dhNor/hZ8gZy8Qs0SRZiLN+J2/pQTc3rzX9kJckrinKEcrGbr+sX9NghUPcMsnayhSEMY12Sa0sGYC8Qnw=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by MIWPR08MB384561.eurprd08.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 10:41:26 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 10:41:25 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "jaipaul.cheernam@est.tech" <jaipaul.cheernam@est.tech>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 3/5] elfutils: replace do-not-force-Werror patch
 with a ptest-only -Wno-error
Thread-Topic: [OE-core] [PATCH 3/5] elfutils: replace do-not-force-Werror
 patch with a ptest-only -Wno-error
Thread-Index: AQHdg+hR8P+eQ4vTMk6UvGN/VMErlrdUi9CA
Date: Wed, 9 Dec 2026 10:41:25 +0000
Message-ID: <E899100C-E7B1-4881-8C35-3AD1E8F7D325@arm.com>
References: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
 <20261204120821.88472-4-jaipaul.cheernam@est.tech>
In-Reply-To: <20261204120821.88472-4-jaipaul.cheernam@est.tech>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|MIWPR08MB384561:EE_|MAD0EPF000008B8:EE_|MI9PR08MB641028:EE_
client-request-id: 63379c7b-697a-459a-bda1-d999ec958af7
request-id: fc2e2377-e67a-468c-18fe-08df55e0f9a5
X-MS-Office365-Filtering-Correlation-Id: 902235d6-1ca5-4743-5447-08df55e11009
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info-Original: XyYWVMqK8jgeZhNpT/zuOqmI4+63+3mDsDae4RBNJngz5l4n8KvjR4SBi6fzCCo9b9qjMOydf3S1nbJqoG4iXKGPWsprlhG9V1a0qU25xg/3EMNRW+J/u+8AmZXgSL+2QaBJKu+h79sZRWJS0nniGG4swNAGYAt1bfVhn95Y1P+Lo/VTwZ7jgQbR67ZdUqAprxHhhS+tmLaHE4ceTzHosuI6KFvNQ8/mZ8iAnHzMp+s12mr+/hrEcLERgpoH85dqQ6W6/poWfNSjf9aAfXpoJM4ktjFVHbLWORs35nR1pspeWA7hCmNVQxjdL4gFAbTR2EeVv9niZ5JT+FVt4DoOONpgXsUVLXl3qGtsGKr9ShqDccGl5m7lyAqreNiP+3x1BHIiRfqNHwzzu+nBa4vDLj3G27y04m95KhG+0g2kO+0i5zEdlxNUQ6WVw5Chn+mdjTczVCe+/o5x8ENeeAdnYJVoRuiVPTZ1OWdtL5lm5xT+clTbbVtFfS5r+WGcR+2bYYRBX000ZgB+3mD13+0hDk7J9umPBPad767w6GaE8INeBHtmeeC1JTMqi5jijphfhKJY1m8zZP9jwU53O3zH9CI+px48TNcJC/Pw1WRLhHIeLzTQIp88xcAXW5BDTCEzaTBQc8JFEMPZ0L1s95PyK34UP0QCTkgAd/5F7k2mo8tmLDQqxCIson3x5+IjZYOcsgSkdQ93+BCGUS9fL9oPN4S5AsYlkmRWLEWEfIhsiss=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <62CB4C842F130E4A94347FE4DEF06C61@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: mTkP2k3jb+KvWeNgbqp4CfU9NJd/Y/gxUrZ1QMcXR35AhV6bgF7Hls5C2SVU2T9x5r7Rl/KQ93EJ1hNaJh7Etml/ixRTTGlwBq5xS/Ewrf+LbuOt6TzciNid/r38xyJI0zrIM+jyZvW+aSK1Zuxkv3jDYLGtvBQ12iLKog2KfFmtR5gYDJPhpfq993OzeyQXAyI2bgDLWRtG7oHwtoGk9tvAcNCmd6y6VKaG7HbYitnZiTe4uaW8kyTcYdkzQde1/c3WDEiBe1FVHkeb8YfgwIe3pqCNkOFLrCMs+AnRJqYR3AdmxUNpFMeKWI888Sxkf82Oy4Nk8pWr/+lvI2etJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR08MB384561
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MAD0EPF000008B8.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: fc2e2377-e67a-468c-18fe-08df55e0f9a5
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|35042699022|14060799003|23010399003|82310400026|376014|10067099003|261102123227099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: vAdXkOdllS0fF3SRTa4JO9xjUZDBCRfNASsa9rcs/yrfE3MacWN0Tt1sQwpRKu1IZ5AyHAM9TuYD3a6laEzcribvquERFsx/Kegc3k4fJlrhYkRifmACbTsljHWcEz/+Y29Ljet6l7ZBkGfhTW7Nw5lLiBOCA1jdplSPDKb/xWImgcFClWpCJamQotQy1LkPN+F5EgFkxWvxSEU7+qzubeL+wxfs+yvtsj11HJoDLaGiN6B9RL/X3Zc+6MKFVtMfZgWmOiSBtx0gKOWUmdx6N0lAYaIVZdkKp0Tpo5zCo4xDzb9nhgOLOCAWNdTM4jmAGz+MgJnORKvpg6gyqf0E+dFQcXHHv06ih2JQ65Rs8+uJhb8a5gLE2xU+1ENuTXEVKIFdFfAruHiKe+3MirdV6KNU1JZT92UElSxUjYO91CCX7mGRAP/cp0VdDM1ixpjzSlDYluhWLueyzyT4SHlF1L+QABl2TF7BBzTwKe2elXIUx1GNe//ZP4gjpmWogKW86rN0CWk5iPjZ3Nwl2urUNr+s8oNCkVQPnMrgiTpzVBcvQlxpJE7CN4y+a3TNnqGTiWK3GqfI+3BGqn+LEgBofVIkaVHHIAuamhWI6zYDWp8sJwnakCKUqNLYSqS13jnnpmndV/8YWFN46YwFbIU89xYdWQBNQ4xiU7Jx0VJSd5R0+RaoNJ/h8fNFfAohAT35n2QYWoteGpjC7ZyWC1aLHQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(35042699022)(14060799003)(23010399003)(82310400026)(376014)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: A2LrURWFGxfGFi5FZhSvGbmLbSiW1hdpf3dNqIUEpavQEUZbhUVmqF3e987Y/Sq7ou8twYO3nF7k2CLhL9mfMyq2hf/hQu4a1f/Bb0GJu/BpQ7RvAFNQlN+XiD2bOojQa2mHsx58tvuJvu+RclMRTMqyjph3kyicZE5bzPy5E4t29E4Be7iHJe3CfQOIlQj47hb9rBgLCEE8Glx+yJSb/jNeLccGeMk5XOfh4GgESLh2bVyEWG/C+Az0f89WWyrKf4FeC/Iq6GvXQe14m44D+hHCJCafM2HXBJV/JVUjAx/a8/kX6wYCrwwfRypsZRSHMZJ0hKC02jW/7Vga+v8nwwRaWNS74aOPnkHZP8wQ1wMnHP2Xkj1F7hVd5U/junFz1mPmT7atsUG2L+eXxcVXuZP3U+vG++mCbDHHtw9WMltWsGxvsbt3+2lYVFKn90Lu
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:42:03.2894
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 902235d6-1ca5-4743-5447-08df55e11009
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008B8.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB641028
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 10:42:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252366

T24gNCBEZWMgMjAyNiwgYXQgMTI6MDgsIEphaXBhdWwgQ2hlZXJuYW0gdmlhIG9wZW5lbWJlZGRl
ZC1jb3JlIDxqYWlwYXVsLmNoZWVybmFtPWVzdC50ZWNoQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+
IHdyb3RlOg0KPiANCj4gT25seSB0aGUgdGVzdHMgdHJpcCB3YXJuaW5ncyAodmFybG9jcy5jIHdp
dGggY2xhbmcsIG11c2wncyA8ZXJyb3IuaD4pLA0KPiBzbyBrZWVwIHVwc3RyZWFtJ3MgLVdlcnJv
ciBmb3IgdGhlIGxpYnJhcnkgYW5kIHRvb2xzLg0KDQpfQXQgdGhlIG1vbWVudF8gb25seSB0aGUg
dGVzdHMgdHJpZ2dlciBlcnJvcnMuICBIb3dldmVyLCB0aGUgbW9tZW50IHdlIGNoYW5nZSBhbnkg
b2YgdGhlIGRlcGVuZGVuY2llcyAoZ2xpYmMsIG11c2wsIGdjYywgY2xhbmcsIGV0YykgbmV3IHdh
cm5pbmdzIGNvdWxkIGFwcGVhciBhbmQgdGhlbiBiZSBmYXRhbC4NCg0KVGhpcyBwYXRjaCBpcyBv
bmUgdGhhdCBtdWx0aXBsZSBkaXN0cmlidXRpb25zIGFyZSBjYXJyeWluZyBhbmQgSeKAmXZlIGp1
c3QgcmVwaW5nZWQgdXBzdHJlYW0gYWJvdXQgZG9pbmcgc29tZXRoaW5nIGFib3V0IGl0LiAgSSBk
b27igJl0IHRoaW5rIHdlIHNob3VsZCByZW1vdmUgaXQgdW50aWwgdXBzdHJlYW0gaGFzIGEgZ2xv
YmFsIG9wdGlvbiBmb3IgdGhlIHVzZSBvZiAtV2Vycm9yLg0KDQpSb3Nz

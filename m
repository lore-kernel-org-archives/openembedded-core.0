Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9380.1796821481609337350
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 05:04:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=jywhh/37;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASHBH1859493
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 05:04:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=XDX/VqLKmYjbyeJriS87dX/sjCOdTUkco1pNYWlN9uQ=; b=
	jywhh/37gFBkn0y+ZpUnWpqSuX0tpDVBZsq5dqilSnc8j79H2kSBzClZ37cqN9us
	W4HG030o2kcj34jywiQNfvi3kVxAggQ7FyDvTVhcfF3NMxLYyeFBEPYOSp6/SAae
	Z4yBfPHHlQsOSycXl7c6puYwSApiW+3NgDR1R0TNnJxnkklxs+8X8ndM+tZqKWL2
	AovFnxt8RIAZvJEYmxIEW1yhWBtL9iP8LEgaWBqXPfUKNeY+rOMqBMme+zBRfMSL
	9sN+6vX+dP+yY3BpcUMtO63eOHtb8kbyoDWigAq7FSMpNHDT4ekJWjqcY7+5e0fD
	AQYJT2x/my5kbNMiU7fVmQ==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11021078.outbound.protection.outlook.com [52.101.57.78])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j6bt5-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:04:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GjYli/XlILLJ+wmkxkUebQMmN1LW23QO7YS5i+2SrapK3+eFNlY2A1CgccOopC8HLmfp3D8zPYxQk9f/dbiQLB1079a+p7zleYHLSYDLdgdjynn8+v4AK48vqJJttIRrBKUoya6BTntvsMgilRfHBJBt0ZV3VQ4o817bQGwMMq2YTqezWoDLsSNrGYmMsihz9j1lHn+d6SXnfG2nhhk1c0EAYr+L3x97J22GDxOqJWAZO2PoxwpekD3/NV5sMtx4MgcAgCpcS4xPk1uKdl5477av5+tUOIsg4tXDX1OBbaLEhJt71GfCPzg+lg4K5PINchy/onLWGO70nrVNaNKjrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XDX/VqLKmYjbyeJriS87dX/sjCOdTUkco1pNYWlN9uQ=;
 b=ZsXv7YT0IP01tvx1evWctgpFktg66CHfOTSkMzjFip92AAb+optMqqL9eMOORR4ULOxRy5+cAEPwJv48kSgZtzwbzglLBma+RJSBakAXkpayPANgJtthkRYVE5rmRbG5J9BfQexVzbPEoswpefP1z0T6IH8rTfo/ahqCYUxzTaz89xaUMUrgO46GxEWmIQz8yALaOHdaE+QiC2Cd3F4ysEoIJR57Gj58Dyz90gp4IUlN92NoT6gLw6Svfr6RdvfG88kgjT/6Jva7Yac6RXnzOc3rhjUBF3oPFcNZhYCLvTp4GERU685fHhgTIWjYXqOYTz5//BdDdPKltp9DvNj4Dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN0PR11MB6303.namprd11.prod.outlook.com
 (2603:10b6:208:3c1::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 13:04:38 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:04:38 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [blacksail][PATCH v2 2/3] rust-cross-canadian: install target-specific env scripts and fix rustlib lookup
Date: Wed,  9 Dec 2026 05:00:39 -0800
Message-ID: <20261209130040.2410651-2-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261209130040.2410651-1-Harish.Sadineni@windriver.com>
References: <20261209130040.2410651-1-Harish.Sadineni@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0205.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::30) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|MN0PR11MB6303:EE_
X-MS-Office365-Filtering-Correlation-Id: 4394da6e-8388-4931-49a0-08df55f4fb17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|261021123027099003|10067099003|261028144727099003|261021121427099003|261102130727099003|261022105027099003|261102123227099003|261026121527099003|261022075727099003|261026140227099003|38350700014|56012099006;
X-Microsoft-Antispam-Message-Info: OzXquEHqZgsNCMZ8neqFJ/7aQbJXGzhk1wNCnrm1daXgORfxOAxiXLGMxdGFsU0C6r/seuN4pZKwEdIeIAJj518hzZjyMAcGpUbBcYW6MJiKWeaYvgQa8RUQM3EbmMyE+ak4jfT7BfqDj538T5BOYuUPse5duqODFgLAP8kgNHo0sRmWhd4X7x5uDHpmRF751DfQqeBL17mja2E4dw5Qsyer/Prk6Yv4QJYTjjbBpHL/VGANVQDId9kzlJl64PZn7D9INrns2FlLouUwlG7+pljyVF4hZrNn9o1kMKvgLAwGidZkQ/KwxFOx8jxOzBWm14fXaiz1xDF90b+76zWpckBKmHgtcdPjzMOWJdRwy/Q8JYoQSaOUgRhuz+wziXuje70YKkOTqLYk50N/J/Quwbb81ycqmAXywMZcyUnM5YXD6rNazqU/nhkLGUyA4h4sPmEG6dQd7e4hNN3s5Tj/EmRFwNwBIuQcffuBL4KhWf5LjL1T0lnfPh5L45hkJSb+tK5Wx/CrKTaBuvKxWI0XnWV8AXrySzztsVNzpy3OPxtf4WpOB9R6klH5ZxitBjLRc52jNzKcOLIv4tRc+OFyfZNMdZeQA52juiC9zDFOo1J4sKbPzG4dgIMZOUnuPcPJo73MxgOhqqkt30Mtfg/NZJFqteSh3Bx37+sR/K4XoMCGVYUMEFxMlFAk+QtKhH9YD/qoKMerR+kx4wvuFEpG623tREwqWWpFUQICR6dyDIo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(10067099003)(261028144727099003)(261021121427099003)(261102130727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261022075727099003)(261026140227099003)(38350700014)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Rj+FS+ly52dgc3CFTiSc4E21q+dq1oZQN5zNPc21UKaobFNFz3tJg2ptRalo?=
 =?us-ascii?Q?GitPlEnndl+gtR17ZPuVxFESqInMVQUgK87CIRasGY7hF1DhIv4MGCoEXjBD?=
 =?us-ascii?Q?rTUQ8UYlPkASZDBC64/+jK3Ykxsu4QEXask+zcgRQ+l9UH3YFYoHQPO9Yp1y?=
 =?us-ascii?Q?FiCEJ3BJ7YO8BayRKhV8ykolnXgWiT8uUVNDOE19hM6FYiDg1x/9fGaLnw2z?=
 =?us-ascii?Q?nweidpmfdx7XnD1zkj380Dog6s2sCXwfnTUDxzD+uJhZuDZVQ3s/NKBP0RsM?=
 =?us-ascii?Q?xfe2U2TiCXdhnyImqHjGXT8NmF1nifa4rVilbkt2lAcrr9SyY3dWOBPwuNW4?=
 =?us-ascii?Q?Z81DGFx0CsSiKls3PVN8rOkNla5+OSFLL4mB4s382aoHttkA186nmGFCewGt?=
 =?us-ascii?Q?SYWt8eGD8Zu3259hdLcyQPleO1cNDw58cq9hpsQL9E3EJ/97A76pUYDqs3IV?=
 =?us-ascii?Q?pmnv0Kg1dzY5XNEc5Z3wU12yZHT5shrBPusBemweQMqm7GksbfbC+nXW3LlV?=
 =?us-ascii?Q?OBIiDzi0l26HvuTf+EdNAr6+qXPStkLWFmgrX32j0UJsAsUG4waGF+fUTHKo?=
 =?us-ascii?Q?Ht47oHFaNtpPNyzRIjH1h8/9M1SyUXO6dNAnLc0l4TU6VANBBeRczAntKSCC?=
 =?us-ascii?Q?KIcMfT1phBF02M+vycdOxeSCjVYEPtOt+v6wfqSqpWygAkaIT57Yf07kXZKt?=
 =?us-ascii?Q?qSDzdAiZLDMD7MZl+l+Oh1k3vqkqE9yuteHlD/OOw7tS8a+uhTiR+/Gh9ajS?=
 =?us-ascii?Q?Yx1qDMowh+47TxPKi2VVHPdGhuEPNAhaaM6uBcEH1+DWOd9qzYPNuDsJjFOs?=
 =?us-ascii?Q?u2BdSCK/jCH6oYuOEZJSsWL2JvYSnkTH+Wd89AAbODUgd0+Zar8swLhn53/X?=
 =?us-ascii?Q?814eb1jrso3r7KI+8ULIkQF6S1mZjN8Lkqt7ia+VM0qs57XpTsrs6wn+VcY4?=
 =?us-ascii?Q?g/zA6ZsOytT0EQLKysKtPMU3K6DscbLGyMUk0gBAnAB4mhaEvm04p3Kwa9MT?=
 =?us-ascii?Q?1L6brtQbELF0f02bIGXBbGqIAiXzS6MV7NUf1dL1euDpefy5Mx73X4/kbghO?=
 =?us-ascii?Q?uS07Q9QqB8oOyAGE4X4p5hXQagM+YXo4+WaPbeySfKelQuVEmy8HMPg9Qsy3?=
 =?us-ascii?Q?FC0Imk1zUEdEXHLHYkuGI6WC+u1RBpdJ9dDI7S7EcYUpUlFzwB1WgoTEGQht?=
 =?us-ascii?Q?oc008SmcAcEZoGnICX9zx0NK1h43dGkIbbA18BVgXou0+1A404btqpA82LoG?=
 =?us-ascii?Q?4wmqJ2i4W96/yS4l9MgrQWU5mUfUtvOKlLuCpyT54z+7HXXShk5hc/0VFpRE?=
 =?us-ascii?Q?8AZcha+F7tRdQi9L1MDB50PlvbLWQXg2d3ja+CPmr9vMNsYKmOqI9GIgX1yr?=
 =?us-ascii?Q?cPghepfwxfTjTHKhOsxNSaIMujR4fXroMGZnh/zYOHgqz2v8wma5h7XWyU7q?=
 =?us-ascii?Q?1i5xQdRLbGCuZ9DCXEPSqYjSCfZC/X4BetgiTbbwSZcqLYGvmEanwVNKaBBO?=
 =?us-ascii?Q?NkpNVuh93nuq3zq1E1TE/tbVi/owSewdA34+0Itu2TSsnkdaaHht0S+6yUQ6?=
 =?us-ascii?Q?KOmt8gL2mGgrkuZEBonc0dGyAMqyesjnAGRiKuGaVKykKmINu3gtMvLtK13N?=
 =?us-ascii?Q?FFCEX/nxpeGg7KVLPxpMIycRMGwZUhUlI0mL87u+7va91d6J6tKMTM4oXZNf?=
 =?us-ascii?Q?gKftLXMCddABNEg9H7WSI8ShBSicBi7ORBt4gejMBkVKaHRp3jk/8s9O/lz1?=
 =?us-ascii?Q?EaOOlBcAXO654aG8rKhTItmHuF61Dkg=3D?=
X-Exchange-RoutingPolicyChecked: XwVsZinX57mYMFmfCwFW0mrGX9ZcLyZDw7yV1gzFiEYxIWkReZguBQVHGtcL7oKhyXSHfjK2s3oqNqgk7uTHbmdQcVJ3lDRueukSEJsrkRZU2hyvmus+ASidvRUQfT8CpOUtJWghRVXKA3XbXVpKbwYm07sL2kRFMnNxHoIZYOmjJTxe9AQzh0nvA5ZQLzT70Oj1KSEd496sQ7JJ3lEVyZx7scmhPqiGFhtLzWUXxQtWyBqAY7Yt186ta1tcEJdL7b0fL3ismanSsWCM710Sgtg7G2Ck8Zcni5N5V8+IFaSYMBxnVIk4+tIGIpAc/xLCUOeqXlj/cq1/rzTSd6rE/g==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4394da6e-8388-4931-49a0-08df55f4fb17
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:04:38.3515
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KvkUY4GH6FNkBes7/kcYWlqqEGHIsPb8HE0PdNpd7JLgOtZKJcPqd1E7xMh2/16mpdF0VNuIME8yhiwf288a56Qca5pczxkHEDQ1hazSdjc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6303
X-Proofpoint-ORIG-GUID: DJW7CvuhlN4kQmlwxxbmJ9lyVUBZK_55
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX5pfNFmT0g9WO
 XeFj8U5l8NUO0PbbjCqTHB+jne+KSAwx6XNsVdgatqqZpeskDsVp8+EdtlAZStvIZr9DH8FPf+P
 RdGqBnT9a4NyDl6SAXRZ71sLhjDpcgjPqvXt0oHDaGQKguGb5Kh1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX8a+Cuoq7bzha
 6WqIaM/7UVyvCNr7f3Iq3iZreyKRm56O6l/ko+xm2x0TGbg0muDWCiEgQG7zCNYBxNfohHA36sw
 TnqtB/JzJIqoH3bJUPuxbpEGsLAsKQkpLJEoWF0diNQlDnIMC/GUouFukZqeJ1VVrKryonVmz7d
 5p/DE3i77vLr0ouWOLP3ePXK14zHEmTQEVSIMF43K0zHhPQgD2U1BO/6IW25FBSEaPfAlbKAswE
 fjdxytuBodwWw1Hf/vBKrBs5b+OfwGVcCPC48kAxHy2bOy6/0LFWKruq1ur93FxQkO9RvlGTbDP
 OfSlkSHNoQ9K6QBALWtT7OXb7iAdaZRVlYPyXnBqkHNF3jaPlEZOKSZtNYIFf/Eh3nBm344Xvaw
 n+u7mUeKRoH/jkL2dEJJfQhfKx2JeDqC/mPoEeW0uz/VCzJh1McyMe2DIGioXt5JQskcaGXSkGK
 XVMSv5oJmdP/T/H+TmQ==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b1951e8 cx=c_pps
 a=sajROsZvL5DJSFuOmYePsA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8
 a=P-IC7800AAAA:8 a=ag1SF4gXAAAA:8 a=EoEa0L0g2eIUafYROuIA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=d3PnA9EDa4IxuAV0gXij:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-GUID: DJW7CvuhlN4kQmlwxxbmJ9lyVUBZK_55
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090048
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 13:04:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252384
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

Fixes [YOCTO #15061]

Fixes 32-bit Cargo build failures when using multilib-enabled SDKs.

Store the generated environment setup script in a target-specific
subdirectory so that sourcing the SDK environment always loads the
matching script for the selected target, avoiding accidental reuse of
the 64-bit configuration when building for a 32-bit target.

Also update CARGO_TARGET_<TRIPLE>_RUSTFLAGS to add an explicit -L
search path to the target rustlib directory inside the sysroot. This
ensures Cargo can locate the correct target-specific Rust libraries
during cross-compilation with the cross-canadian toolchain.

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 4ded97c2905d1c4ec7911d904cad3a5fce98255f)
---
 meta/recipes-devtools/rust/rust-cross-canadian.inc | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/meta/recipes-devtools/rust/rust-cross-canadian.inc b/meta/recipes-devtools/rust/rust-cross-canadian.inc
index f083bcda82..689ffa7efd 100644
--- a/meta/recipes-devtools/rust/rust-cross-canadian.inc
+++ b/meta/recipes-devtools/rust/rust-cross-canadian.inc
@@ -51,14 +51,15 @@ do_install () {
     chmod +x "$outfile"
     create_sdk_wrapper "${SYS_BINDIR}/target-rust-ccld-wrapper" "CC"
 
-    ENV_SETUP_DIR=${D}${base_prefix}/environment-setup.d
-    mkdir "${ENV_SETUP_DIR}"
-    RUST_ENV_SETUP_SH="${ENV_SETUP_DIR}/${RUST_TARGET_SYS}_rust.sh"
+    ENV_SETUP_DIR=${D}${base_prefix}/environment-setup.d/${TARGET_ARCH}
+    mkdir -p "${ENV_SETUP_DIR}"
+    RUST_ENV_SETUP_SH="${ENV_SETUP_DIR}/rust.sh"
 
     RUST_TARGET_TRIPLE=`echo ${RUST_TARGET_SYS} | tr '[:lower:]' '[:upper:]' | sed 's/-/_/g'`
 
     cat <<- EOF > "${RUST_ENV_SETUP_SH}"
-	export CARGO_TARGET_${RUST_TARGET_TRIPLE}_RUSTFLAGS="--sysroot=\$OECORE_TARGET_SYSROOT/usr -C link-arg=--sysroot=\$OECORE_TARGET_SYSROOT"
+	LIB_PATH="\$OECORE_TARGET_SYSROOT/usr/${baselib}/rustlib/${RUST_TARGET_SYS}/lib"
+	export CARGO_TARGET_${RUST_TARGET_TRIPLE}_RUSTFLAGS="--sysroot=\$OECORE_TARGET_SYSROOT/usr -C link-arg=--sysroot=\$OECORE_TARGET_SYSROOT -L \$LIB_PATH"
 	export CARGO_BUILD_TARGET="${RUST_TARGET_SYS}"
 	export RUST_TARGET_PATH="\$OECORE_NATIVE_SYSROOT/usr/lib/${TARGET_SYS}/rustlib"
 	EOF
-- 
2.49.0


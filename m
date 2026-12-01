Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5133.1796103062328421562
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 21:31:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=hXptMF2l;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6795445c1e=omkarabaji.patil@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12J5qm1631591
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:31:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=LEoSYHH20Hod7LSkk3MHMt2zaqVvkSip0gp2lVoYUas=; b=hXptMF2lJc3f
	IkkP7ju+2Lq1DScwNtAdCiQbvKsXhc57dtWyqVILpEpSGsZJK/T2hymAfmACGP++
	T73cexx8Cz3NshDSt2Zx9mAN7UgkDgWsmJB7F+n5g2QHMvh+rYLb+D7+GOpXcQ8p
	iW2RsP32TWw/7yW2OV6nMzfAbg4cS8+b/ocYV1/lax61aNE6yOllTFyn9Bfbxh0U
	Vj7Zlc8GbswWt6mOarTNo+WzH5soD5wlUjbQL/RTo78mQkHt5/QCwWkpSEOWZZXy
	EIX5NaMblnHqI2Kl91IVN59UehwWNK/HKnntZFlpUCxlS8pI4BsMWs83MPr6d6tW
	Jb8xbSJTXw==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022081.outbound.protection.outlook.com [52.101.53.81])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhumvg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:31:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iQBi9vv07u0qWh7iy6sT95op8h+WAHYmBNzYFpXF2tVu7VIZJcU+8m82Eran+Mhn7qrnRMGr9JTXnwA9lfNYxuaTfnEZ6tCLrGDHcggf6lScXOUGwrojUf0kOFfg4QgPivpTNO3RKbYVsHtpzmq7FkyHeGx95i57ljtBg0VTTSa2k0poyNHY3lUA9eKkRbnCKqdKXq7NF4pvIDx2NafJv1jNyuY2KOBE5fP+5AOMzrOIDq3sPDoxLyCB7wvLGuSqPAOcPU7bAhSnJKM6dg4vxhgslVgSml/9crgWYdHAEq1cjZJLgBzYuPRcctNT9oKTinQOpdpDvYpBWFs2+25FDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LEoSYHH20Hod7LSkk3MHMt2zaqVvkSip0gp2lVoYUas=;
 b=sh3tmqo6mVLuvBX1qz14m9uVE2kuAI+Dwp1D0IY4Y1AGSLFp3uN0HNbmo+ZrlHyBY6JJmlfMuQSBGCNGyY8lAl61AejWzKfwQXkWWSKI4qJaQ0hd0kySe9u+USWhlmw9LRFBgAeDfgdErndC4OXN0fyeyu0KPri/xkGGrw0FcEK2vkTWbCdsIfKFuhZLP4Ynkzrqn0mSMIQZ08hAXrWMZaKURKyWt5h5a24sloNfOacC52W4HR+sLdu5pLEtYShkTxj+i2jBUsVXmhOvY5YS+W4WHNUoyD/iY3ClxqcwEWpa9XW3RvKl4kx95wQzbL1YgKtpY/VO7Lga8xmU1SnU7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DM6PR11MB3243.namprd11.prod.outlook.com (2603:10b6:5:e::19) by
 SA3PR11MB7488.namprd11.prod.outlook.com (2603:10b6:806:313::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 05:30:57 +0000
Received: from DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1]) by DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:30:57 +0000
From: Omkar Patil <OmkarAbaji.Patil@windriver.com>
To: openembedded-core@lists.openembedded.org
Subject: [blacksail][PATCH 3/8] libconvert-asn1-perl: fix CVE-2026-126576
Date: Tue,  1 Dec 2026 11:00:26 +0530
Message-Id: <20261201053031.3542039-4-OmkarAbaji.Patil@windriver.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261201053031.3542039-1-OmkarAbaji.Patil@windriver.com>
References: <20261201053031.3542039-1-OmkarAbaji.Patil@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0205.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c3::12) To DM6PR11MB3243.namprd11.prod.outlook.com
 (2603:10b6:5:e::19)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR11MB3243:EE_|SA3PR11MB7488:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b34dda4-8313-47f8-5b5a-08df4f6c468a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|260925022911599003|260925021911599003|260925021311599003|11063799006|56012099006|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: TFQN6/tBJAav93F7K7zivhYHDFiCXQA0SxM/gXaeIjCi3cD+QRIcdL7Q1A7C9sPZh9LQaQpfe63rTVJIMAHy1NjAA9VwYEP5thXxb2A3/V/grqdppuGpVR8lYonuBYyrk7cqIf8LdbJQBfxV98ufOLYHVjOC66Zj53fm/mzOPxmqRLT3/6uCzqfdk2TBPb5VUCPZQdZ8uPwIvBlZeISMKhy+fgik4G85O+8SuaVne6kMaWAUBLMzFGcQifm9Z+twNthStmfJfa9se42/d54tz+P0090siN7ZkCDVnwrkSRC1bdJwRW46e2GUU4v8KT926E85aOxjKsPRNwGOWWkHXuGSYQX1cUA9K33I8cDf3dcvaeOBvujAMRdtuV2ttBHIuwEeRZ7U+igdPL2HX666riT6y46Pf7WHpzdEsrEUh8LDNBTTu8NM8amkd6oOeMbSMHHvtijzwEScWCKgNFoAWI6yVjPlXp6u/tlT2r+Ziizwa1UJ/3f/GFFbJPFzBxHsdYx9JclAYokHNS8pJxL9KS9+WdWGgsIUDFF/Uds89wI071RKnWHhUBGxeuAGpEG3znR3JV6nRpCSt8G2hCoFZnks07ev/mJI6O8Y90Utp7ExEGIBXVCbeOCQSmo42L4rAgfA2h01DW7i33u5SRW2EtPB+n5Cx2eRuwTs3STZxsKNH+zyMXl4PE8xttX/vp2viahtcPoUenvpLEUlhza1ulTs+hKpSOfpZbea8Y6nEl8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB3243.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?c6IA3dLnWimyd7Nb4yk46rmlJukAK3SWI3L95QmHt8OfJwAvSyJhJxWTTniW?=
 =?us-ascii?Q?e8HxNZ3JAJ4sfN74AyillrK8V0b/yibpQ+3ElWXCNcVp5aRujtT++FXlSiu+?=
 =?us-ascii?Q?yJAd5YeBVH66Sh9FSdRBYw4Bt1wl3V1GLTwrgzQ15q00Ka3sbzLUyTvaVjrZ?=
 =?us-ascii?Q?D3WhIWuQoNzae8Rk5z4hTnizOcnJkzEkiMDh11+mI03zFxaiDG1zQ9gXvqId?=
 =?us-ascii?Q?k8EaSrWekLySvcrLZswhZwli5D4N6m1M4cVUrm8ESKwuoBSbil1ijgzEtDqj?=
 =?us-ascii?Q?DbytD3icmAmzilK1B7vUSVhWiaMSFGqoTgyWCbHOU2QSBW77tnzP+cYAFGWx?=
 =?us-ascii?Q?A/wUnxrmVIi3yuXCgeqlgNchyRcx5Plf2iGbm3O+FhGB0FnEUwN940Cia2/T?=
 =?us-ascii?Q?X7+BlHWR3qtJivMIdPsVTQX00IhxKHZiSvwO4RQET3wm37nW5GMEj7crR9rP?=
 =?us-ascii?Q?vYxQXbZTwkbLG+AvZ6TQldCKSG6fP2QQWFl3/smqlABYSLQLHJ49XZlSxnND?=
 =?us-ascii?Q?mqIUYz1QHeditVfzl/6zSfNO4GOdvbq4z3fLqYpBdolXwjkJfmXBq7vdeW/w?=
 =?us-ascii?Q?hZu4lRXQAdpqokmTCWBxSSAjw01ghS8IH/3jsQKfPgIbGnWfijWvcbbzsulP?=
 =?us-ascii?Q?Y3WNWpxMBux6e/PJhNdgc2MFNnsHsrnyyJsK/9q713L7nda6VhuJ9Ud6VCSD?=
 =?us-ascii?Q?7YBtMF0pSzkDh9FAiDPHS+0WysgvP9f/7+pIgmAM2lnoDc/mo2OgHO5b+nOG?=
 =?us-ascii?Q?YAURsthhXrsukUjHwprM8YwTGd+581bm92ZZNJrZ9d7RMiHKXCVFO+95Uv4i?=
 =?us-ascii?Q?AkHeebl/Pk/10SCily085KM2qe2sKyIqtVVBg9n4s5Ef9qMUF8K72RQtZ+IN?=
 =?us-ascii?Q?UN2/rqNWv09f11bczdKOfY3xEIyfShcxln72QDaxtfbYuMgCqtATLOIrgtOj?=
 =?us-ascii?Q?zlyXvoU35wEINJjR871Hgekdqlvgz/gjkoIv+8o1Svnv2WrjBkUoWYRLGyep?=
 =?us-ascii?Q?KNztLNY2cW8fbM9OpH23hiyTGth3Jo9VwMZm8y7BqMSxWo8iJonT1tcvnXfJ?=
 =?us-ascii?Q?yya9C18zJ7e74rtR57wJZYAQwqRprHvSXr59tDyrdmyXr84YjuMdOOWI0HsZ?=
 =?us-ascii?Q?8yhXUPYt/IKBiDNFvrDGkJa5zG1hjr+xj2qSnIq+7Ej2/hh8noJnHf3aREgS?=
 =?us-ascii?Q?sWBipJ35WiB5RzAcQpM8TgmY8DHgOBWOTKKIB6TDjakq4w+N4Iwv817XfFvR?=
 =?us-ascii?Q?MTs7cQfAptimDWBOlzo57/fJs7B6JPqsLmMV0bbLCcCa/DO1HWSemMQmpShd?=
 =?us-ascii?Q?P9ERdh1SzJz3ci06uNNmHkr7KJqI8VQyIF/ZHyW2Ikarlk8Cjvs9rr418EIO?=
 =?us-ascii?Q?tMSfbD+Tu/MxzH9E9XYGNCiviDt118MiMuhrlX+IvfvPzzRjLTK5lh0Bzin3?=
 =?us-ascii?Q?lONsIKx+p/MhacMd/hPTxjtIGjX8jPF05R4uEX2Td9g6C+YASv7szXdzbVPw?=
 =?us-ascii?Q?5Ma/PkAiU/aZv4+6VlW8d4fjU/wM5SDvmW4PWu9SKSh68D6kqyuoLuB/pJMW?=
 =?us-ascii?Q?N1vC6qVsrfb5f7Qie/GBHiNeGMAnBJfzd/8MNYcGBkPTA1KQqK9AW66bAyJg?=
 =?us-ascii?Q?hYq6SbgqofdEkLNbF1BJkTI7g9tf9sp511EJJ4sus/RikEau1yeVbAZHCnWm?=
 =?us-ascii?Q?TjafUessuuIh4MLOpvoPkk6ieCMECvooK9N7zv0HA/J4804RJC9Srpty9pNk?=
 =?us-ascii?Q?3ye+4BNDze0S4snPe145HZmxafGiTIU=3D?=
X-Exchange-RoutingPolicyChecked: AO6BLj5p5HWUnONOZmDo+OvbS4wH2kNpy4XaFqdIbU/P9Y4hvHKcSkOo7j2FM2tIe9TBE8EacClB7RkJfKcMchV/LOCLi1zbuLMZnPJ1vgfOtzdLcaUZlvw+AXkzlTO4dX01PVXLcKarEfyOhxiar5bUuASo4PXTISGB39tvGlPAcWSBryx1xG/UJsfX83Hp5E6e2qbvnv52f+Do1teFJDUZPplnJ2bVwYOqn60PK4w+1Y54Oh+dKfspCm+TmOvobPm+SVcEO/YGxTikIr9Nuurhm0mnLk4cjqx22Hr6s17g770zjsu8ukg8QwGGMwIlAccsAqFrpyGGo/AYeHoIXw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b34dda4-8313-47f8-5b5a-08df4f6c468a
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3243.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:30:57.1092
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MojQIZjny+f17Jhh+NunonN7PChfrTZLcBtOMBQNJzyZUfoxYq5WVXBypJqNOZhUttC2aWtej3KQH4MXdfI6DesjeTUojjhO63GSJBZBOaM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7488
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0e5b95 cx=c_pps
 a=MVTdNaybHAW3nHwJGrV5wQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=PYnjg3YJAAAA:8
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=pGLkceISAAAA:8 a=sZr9-Sand4_KaS_hrTMA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: VmgmA8uICGvp09Rh0ghrPp2MR9q0wg77
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX8688YPgVKpZ3
 TJ68cams39GO7/hSfJZlqsbPiYukGnx9wJikqP3kNtHNpRCFdxrb7jPiIkoquKJMFMbYnDEt+GO
 2WJrRxFsZBbqKOxqS3MG1KjBBzSYMauJNdA19H1ZaA/cl3cPY0xhKH49Cb749XtV2t32ue5G256
 2kNwQr6D4RdmaZupfV++KnSz9Aw7rJx0yf4jwmR8FCe4C/XCcFnM5gGBTVcyGrKgBoXEJkprNcT
 EQI6hInZddJtwdM5aDWlC62RVap5LEB1pcnJ/WlYoYH72j9nNV3QpBFn4e80P+ncBLn9lP2nEXT
 woIQCGR1uQXQ0xramfBxSno1gs4pYV3KZ4MIjW/R9k+LebxWC+tsDP5q8jDwibKVcaSRZwce67Q
 e2vvYdQKhlmRdl3swMdvZA4yb80afVQG9VS65+SV8ZtZleQ3rrawKBY6Jw7IyHc5MaRoER5zpv5
 yhzhWhiAhW3e33kBVFA==
X-Proofpoint-GUID: VmgmA8uICGvp09Rh0ghrPp2MR9q0wg77
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX95Vumk5O42Ct
 6j5OawAbWr2KFCN+JJRK5ijsOdglZa/8QCuSd307vjHjpgAsIu/xqh6+f/cYXfWxBa1c35cFN27
 9OtHhjchLEOvDfgveEgjTv/jGj95zKcZFWj0vN1LJuFj5s5WQtvv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010021
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 05:31:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251669
Content-Type: text/plain; charset="utf-8"

Convert::ASN1 versions before 0.37 contain a
flaw in binary REAL decoding that can lead to
CPU exhaustion (DoS). A specially crafted ASN.1
value can cause the decoder to process large
portions of the input repeatedly due to improper
exponent length validation, resulting in excessive
CPU consumption.

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2026-126576]

Upstream patch:
[https://github.com/cpan-authors/perl-Convert-ASN1/commit/6158dbb33cc3d248a95b4ab4948a135e18141b51]

Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
---
 .../CVE-2026-126576.patch                     | 125 ++++++++++++++++++
 .../perl/libconvert-asn1-perl_0.34.bb         |   1 +
 2 files changed, 126 insertions(+)
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126576.patch

diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126576.patch b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126576.patch
new file mode 100644
index 0000000000..147f8dfcad
--- /dev/null
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126576.patch
@@ -0,0 +1,125 @@
+From 6515eb600911c846c0e98651825d8583ff99e689 Mon Sep 17 00:00:00 2001
+From: Timothy Legge <timlegge@gmail.com>
+Date: Wed, 11 Nov 2026 03:43:20 +0000
+Subject: [PATCH 3/8] Fix CVE-2026-126576: _dec_real bounds-check expLen and
+ fix mantissa length
+
+Add a guard rejecting expLen values that exceed available content bytes,
+preventing buffer overread. Fix the mantissa length calculation to use
+the actual header overhead (1 for short-form, 2 for long-form exponent)
+instead of a hard-coded 1. Add tests covering both cases and correct an
+off-by-one in the max_int_len pod comment (4096 bytes = 32767 bits).
+
+Reject exponents longer than 4 bytes; they were decoded as a bigint
+and made pow() compute an unbounded exact power.
+
+CVE: CVE-2026-126576
+Upstream-Status: Backport [https://github.com/cpan-authors/perl-Convert-ASN1/commit/6158dbb33cc3d248a95b4ab4948a135e18141b51]
+Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
+---
+ lib/Convert/ASN1.pod        |  2 +-
+ lib/Convert/ASN1/_decode.pm |  7 ++++-
+ t/23dec_real.t              | 57 +++++++++++++++++++++++++++++++++++++
+ 3 files changed, 64 insertions(+), 2 deletions(-)
+ create mode 100644 t/23dec_real.t
+
+diff --git a/lib/Convert/ASN1.pod b/lib/Convert/ASN1.pod
+index 3e9614b..dc98a8c 100644
+--- a/lib/Convert/ASN1.pod
++++ b/lib/Convert/ASN1.pod
+@@ -167,7 +167,7 @@ value. Defaults to C<1025> (enough for an RSA-8192 modulus, which requires a
+ leading sign byte). Set to C<0> to disable the limit; negative values are
+ rejected as invalid.
+ 
+-  $asn->configure(decode => { max_int_len => 4096 });   # allow up to 32768-bit
++  $asn->configure(decode => { max_int_len => 4096 });   # allow up to 32767-bit
+   $asn->configure(decode => { max_int_len => 0    });   # no limit (not recommended)
+ 
+ =item null
+diff --git a/lib/Convert/ASN1/_decode.pm b/lib/Convert/ASN1/_decode.pm
+index 3d10bb3..72db28e 100644
+--- a/lib/Convert/ASN1/_decode.pm
++++ b/lib/Convert/ASN1/_decode.pm
+@@ -369,10 +369,15 @@ sub _dec_real {
+     else {
+       $expLen++;
+     }
++
++    my $overhead = $estart - $_[5];   # 1 short-form, 2 long-form
++    # an exponent over 4 bytes would become a bigint and make pow() run unbounded
++    die "REAL decode error\n" if $expLen > 4 || $expLen > $_[6] - $overhead;
++
+     _dec_integer(undef, undef, undef, $exp, $_[4],$estart,$expLen);
+ 
+     my $mant = 0.0;
+-    for (reverse unpack("C*",substr($_[4],$estart+$expLen,$_[6]-1-$expLen))) {
++    for (reverse unpack("C*",substr($_[4],$estart+$expLen,$_[6]-$overhead-$expLen))) {
+       $exp +=8, $mant = (($mant+$_) / 256) ;
+     }
+ 
+diff --git a/t/23dec_real.t b/t/23dec_real.t
+new file mode 100644
+index 0000000..6d7d1ef
+--- /dev/null
++++ b/t/23dec_real.t
+@@ -0,0 +1,57 @@
++#!/usr/bin/perl
++# Tests for _dec_real exponent bounds fix (F4).
++
++use strict;
++use warnings;
++use lib 'lib';
++use Convert::ASN1;
++BEGIN { require './t/funcs.pl' }
++
++print "1..15\n";
++
++my ($asn, $ret);
++
++btest 1, $asn = Convert::ASN1->new;
++btest 2, $asn->prepare('r REAL') or warn $asn->error;
++
++# Helper: build a BER REAL from raw content bytes.
++sub make_real { "\x09" . chr(length $_[0]) . $_[0] }
++
++# --- 3: zero-length REAL decodes to 0.0 ---
++btest 3, $ret = $asn->decode(make_real('')) or warn $asn->error;
++btest 4, $ret->{r} == 0.0;
++
++# --- 5: valid binary REAL (1.0 base-2: first=0x80, exp=0, mant=1) ---
++# 09 03 80 00 01  -> binary, exp=0, mant=1 -> 1.0
++my $one = make_real("\x80\x00\x01");
++btest 5, $ret = $asn->decode($one) or warn $asn->error;
++btest 6, $ret->{r} == 1.0;
++
++# --- 7: expLen > content length is rejected (buffer overread / quadratic) ---
++# 09 01 80  -> binary, expLen=1, but content is only 1 byte (the first byte) -> invalid
++my $overread = make_real("\x80");
++btest 7, !defined($asn->decode($overread));
++btest 8, ($asn->error || '') =~ /REAL decode error/;
++
++# --- 9: long-form exponent off-by-one fix: valid encoding gives correct value ---
++# Binary REAL, long-form exponent (bits 0-1 = 11 = 3 -> long form):
++# first = 0x83 (binary, base-2, long-exp), expLen-byte = 0x01, exp = 0x00, mant = 0x01
++# -> 1.0
++my $longexp = make_real("\x83\x01\x00\x01");
++btest 9, $ret = $asn->decode($longexp) or warn $asn->error;
++btest 10, $ret->{r} == 1.0;
++
++# --- 11-12: a 4-byte long-form exponent still decodes ---
++# first = 0x83, expLen-byte = 0x04, exp = 0, mant = 0x01 -> 1.0
++btest 11, $ret = $asn->decode(make_real("\x83\x04\x00\x00\x00\x00\x01")) or warn $asn->error;
++btest 12, $ret && $ret->{r} == 1.0;
++
++# --- 13-15: an exponent longer than 4 bytes is rejected; decoding it as a
++# bigint would make pow() compute an enormous exact power ---
++my $t = time;
++local $SIG{ALRM} = sub { die "timeout\n" };
++eval { alarm 10 };    # fail rather than hang if the check is lost
++btest 13, !defined($asn->decode(make_real("\x83\x05\x01\x01\x01\x01\x01\xff")));
++eval { alarm 0 };
++btest 14, ($asn->error || '') =~ /REAL decode error/;
++btest 15, time - $t < 2;
+-- 
+2.40.0
+
diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
index 9b3d61bff8..26fba7eeaa 100644
--- a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
@@ -8,6 +8,7 @@ LIC_FILES_CHKSUM = "file://README.md;beginline=91;endline=97;md5=ceff7fd286eb6d8
 SRC_URI = "${CPAN_MIRROR}/authors/id/T/TI/TIMLEGGE/Convert-ASN1-${PV}.tar.gz \
 	   file://CVE-2026-126540.patch \
 	   file://CVE-2026-126568.patch \
+	   file://CVE-2026-126576.patch \
 	   "
 
 SRC_URI[sha256sum] = "a628d7c9d390568fb76359975fa03f626ce57f10dc17980e8e3587d7713e4ee7"
-- 
2.40.0


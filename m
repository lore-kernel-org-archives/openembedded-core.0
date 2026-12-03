Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.569.1796319074486294782
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 09:31:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=WEIwzCZq;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=679744102b=sunilkumar.dora@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fnlah3780113
	for <openembedded-core@lists.openembedded.org>; Thu, 3 Dec 2026 17:31:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=JR6yUh7hY
	ru+MHhVZQS/yLzJ9An21Bj1Iar+/dZe2Lc=; b=WEIwzCZq3kb7VoILK73YQ8cHK
	T2kNlvObKPg2kMSHBRkzzxFoAmLb4aBspgD5qFw2EdWjeTBO/nBJp/w7PdbBEa8F
	pF+qbR7bA8bPn7QoH0CBBb2EcZQDEpaKVBnUyT1n5fn1ztP0z11A6PKgwDpHY3Y1
	Eq22CM8rkkqlWBWwzXtWrYfaj7OtZMk0RB/YI6c/GkhqntOPDamVFjCN3ua/q9Ki
	b5JrRXvpeZ4vSCzbYh69hCiKoRMnXzEI57Qqyv26ODiwnPFJQkmQGcOIGt5vWJGV
	/o2QuGEptQ5WKGzOOJ4C9ejP7Zx9xNR0uFz/FE0OqqmQhbaNPHqZ/IUXuBJ6w==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023126.outbound.protection.outlook.com [40.107.201.126])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jate19pm2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 17:31:12 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tWoDi866c+CgzLTQ8a1Ag6mpVN0F7h/lhVJPL9YPM90xKWJDaZuENd1v9ZFze8hrxB+BAODpHbvvE2UH54hvdGJqEERg1lUQFJO4QJgQ9B4CZTZau9eIRGuftZ+lp/OFhN3z0zGv9ChR3Mav0TpqGdCXHdLbd+TdqJlGRhvaGJ1y6wmzIsg7e19wO+/tn3nIDRNZYPhy90r+We/2MFsxXHuE5YYTivk+Z4pEdtUn2vwndXsednqWCcDvtOwdENZcg008iH6Okr2Vp/DwhUJBhFp9gxx7U9dqZkrxS87BkjSSqLMTezJ5EYLe8xYqNx+AhLXQwAcNvbNzAB8qWyRwNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JR6yUh7hYru+MHhVZQS/yLzJ9An21Bj1Iar+/dZe2Lc=;
 b=UIzk0HxEFRZEAJXfO+/TzIi9WKmx61t9KrUuKWia7iTuJIwCag3OFzbFhezdg2GeB+E/rbchBQYYId4O5pZyjkmP7pHpObCQLdAWkzqiQsraTPnBm+kjS5SbfjcfQfnau0M7BhLRINjlHHGgpzTyN4+70tIE6X5UTuryuLvh3bL5Z5isVUtZZyHGLXEqgCV0W9p5bWOsP+JbHc1vVIgoW5qU/4IwmiUBv1xie4+1iZDPVnZAurwzCOay2TOTyxQwJTsUhwXQmTUS/CNUoeMD1MGHxTDtXAdXS9rV0vUPGpvajETEZ8GGdiIhf3dso1lGlGJLSJ660YzHsQFxAelQAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DS0PR11MB7901.namprd11.prod.outlook.com (2603:10b6:8:f4::20) by
 SJ0PR11MB8296.namprd11.prod.outlook.com (2603:10b6:a03:47a::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 17:31:06 +0000
Received: from DS0PR11MB7901.namprd11.prod.outlook.com
 ([fe80::4293:7c4b:a0b5:eb5f]) by DS0PR11MB7901.namprd11.prod.outlook.com
 ([fe80::4293:7c4b:a0b5:eb5f%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 17:31:06 +0000
From: sunilkumar.dora@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: sundeep.kokkonda@windriver.com, raj.khem@gmail.com
Subject: [PATCH] clang/llvm: Upgrade from 23.1.5 to 23.1.7 release
Date: Thu,  3 Dec 2026 09:30:49 -0800
Message-ID: <20261203173049.1165625-1-sunilkumar.dora@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0161.namprd03.prod.outlook.com
 (2603:10b6:a03:338::16) To DS0PR11MB7901.namprd11.prod.outlook.com
 (2603:10b6:8:f4::20)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7901:EE_|SJ0PR11MB8296:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c7b326b-9034-43a7-0e5b-08df516335d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|52116014|376014|23010399003|18002099003|6133799003|10067099003|261009221727099003|261009223027099003|261009221227099003|261009220027099003|261009223327099003|3023799007|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261022075727099003|261102123227099003|261102130727099003|261028144727099003|261026121527099003|11063799006|56012099006|38350700014;
X-Microsoft-Antispam-Message-Info: TBQFKfZM9qfh6ZfkI9txpWvWbiVgQTbq4iVNkaVN6i5v8x2vN+7M2dJsojljC2zXzXQRoO2ItSsbECzVinqi+jslqqa6Fj2G0l2mTUJoi6h6vA+g1ABXqnCNom5HhIbqRTAtEUUjyxBu/3qhYrNx215YD5NZOGy82RxyMKG+MVke3RGGesQzouj7Dyh5ncujBm6vbQVYYgzFu035iZhkZr3uIem65pJ1yMPzcL0ciBp3KYzPCvhm5x7JcAnHzKJDo9TaJyfuMMPC6+qO8GLvtZ167mNbhG4d57ruguB+0slA1+pCQhTrs5XKLZ7qHsad5kNvsr2OA4voKE46SJgR72Lmu7BUlgGslGLwmAmeySqL5z7OMa76Y+12WSzM4WZlKqVLgkmDzRMYLyvQGoKTcfikxWcxlm5nWBIbHKE9orkDOsrxkIH2TloACJZV0P4D8BzQNbZVJrmwDViN0gH31cMq5yBMpVfviwh+iU8fxNg/AMbvREBip/FJfMKBpbHl+Hr1t3R5NGZgivCGrw3c1C97Rw1iVSvmAONUIiQjorxN3NYek5VkdYkjpdXYDdbuW479WijVI8stQEm5j2OWZ+c5yYXwtb+dSnhq38lRb19VGelLpCy8a91tGoWMRAlipOoaxdj1ybHA5uZz2xwAdwInJ9DxHeocwYXpAtR60lGYVz1/h0UO9QGlXi5sRaeR
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7901.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(52116014)(376014)(23010399003)(18002099003)(6133799003)(10067099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009220027099003)(261009223327099003)(3023799007)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003)(261102130727099003)(261028144727099003)(261026121527099003)(11063799006)(56012099006)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sWVpHDinJnmQN2hVHUAoYgiYnLH9RIlCjvsHwCCvTmpTAqqnqHaEki7ufmN6?=
 =?us-ascii?Q?GztjKu86GqwLnLFQBoYjS3uryHTSd8fBlWeRx8QDGDPwexE1UHQN6yhFlUff?=
 =?us-ascii?Q?SrvufMM5LTazhSroXmk8KV233Diiu+sDuQo/L78h1UNByWnS6Ae8MwdbJcsu?=
 =?us-ascii?Q?8pWnRVebVqdH7E4O5d2fdTBO+dEyGvMI/VnY38Oyyk6Fwaxp3VHnDrjqlMOn?=
 =?us-ascii?Q?nB+zQFXkXWQiP+Pvhjoph6XDTyqv7Gv9FhIXURBHa+v92epPoq7NjK0cm+jh?=
 =?us-ascii?Q?FCzHcdg0lBGonQlJiHaUG+f0ebsV6sOHAyfAGovQyMD+uwfC6peIBveBl1y8?=
 =?us-ascii?Q?IVpd76v994LNn4Z34wJ//pPyd/Nyu9ov2Bz4tiKaZNv9GBLCwc8bsMoSdx8o?=
 =?us-ascii?Q?6LWk6J5ATuUFDL1c8LC6qFrI7+sVbqNNqreOlbzLAy45YmxwnEyPLx4r6WEC?=
 =?us-ascii?Q?9Qlj7pIDu0f1ewRCziTnCAHdlXEAgDaAIyxhWPczsGxufAe07e6KO9eonw57?=
 =?us-ascii?Q?z6+eHLsqirf06RrQNFm34sz1EE3+ngtCSDegzcVTBhRLxGQHcwPt6iV3q7X/?=
 =?us-ascii?Q?ft71O1a18mlK4O8Pv0/YcX88f+kLY0V52lHcWzjbD1rzZhUQ9TZdl+SXZJtS?=
 =?us-ascii?Q?CzgU/6z8xyVmCKUVEabNHC56m81SlgxMDq4mcxZ3/R2QlmcE/A58wZmcyXja?=
 =?us-ascii?Q?cT2jgbO1uAFHl9kbCQdcoONqPvtqJmP2ZqKcdt1ur6VjZM+LCzCiL0uT2Oi/?=
 =?us-ascii?Q?6JxIByyQz9SXGU9B/JX7/U3X0za3cZXSCOCUBjaRSlSxgewB4QlOhy6WNDmu?=
 =?us-ascii?Q?UOGe7qZXV62hPgT43KmCA3dLVE85Aaw4ipSW8PrGth7j51GTOWftOMZqd9T7?=
 =?us-ascii?Q?AZqBb4KIZPIHnKYxnzM0YDvXp+LIyOBSKwJxO6c7PD0fqNDS/wyhNyFfBvnT?=
 =?us-ascii?Q?0Nb30s8c/eqGpXKdk/gtPlhYL8AJkfaLLGInpC9SopTu9C3ZSbAOs61+UWy2?=
 =?us-ascii?Q?x7VACqafJvAA2kA80xhjKFSzRRhMMU9hOSDwWcGj/NlXnkideDjEizn5lEfQ?=
 =?us-ascii?Q?12B7f1jmzK0r59F9Yyw9obaSs/tCieBZX06C9KMInHJy8mjbOw/tmgiss2By?=
 =?us-ascii?Q?j/kJSLIlPKQnZoDyDa2z6bsbiVMxKiq/GAOs1Pn4CmUPLdQxROAOgi0ZtnXV?=
 =?us-ascii?Q?Shey4UctKuz10y7dYu/veGyilVZj4K0rJmiN1WjajNOYlE1ann3zWdqaUjgT?=
 =?us-ascii?Q?4OZUgklLrAtQ1RM9IXepuXBtHhSmq50KRY9Od0HwpqC8AJ1OwXTEktZI0qQF?=
 =?us-ascii?Q?UjzA0NH1Wcf/I2pcAUiud/2xfo7dpXaCvWXOx0UePPZ2+iFCjWnbNqs1H4Pn?=
 =?us-ascii?Q?2CV6NDarHhQzpa8HG+Z7MynAyHSs+gU8AyAkccuWRHKopL5q3J3ogQOYL07t?=
 =?us-ascii?Q?r35rhpWaMEun9gX+HOstNRtm4TEN6H14nBxf+P56V/I3CHX6phYpEdtLxEWC?=
 =?us-ascii?Q?6KJG/u6JElntMOKWVfYVYDgzeCdutKJc7D0IwlqPYGU0ym2L+VXWEiK4A593?=
 =?us-ascii?Q?weBBedBfzApkymQJGRfaPtS8jd2lVuV/2r+GR4dwhYK/snkE+j0b3XTwEJsI?=
 =?us-ascii?Q?d2B1anOYcjSiVEgwmdS5udnuaJ3W9KK8x3FVgs5LAfuSm9Sj0tTdvmB4MN0R?=
 =?us-ascii?Q?uWHaZnlRQ4iQYgErn8kffTu3lN4SSHOnjd6dvAlGj3RCosqr7fMDB6Rpx/EI?=
 =?us-ascii?Q?dXPczLNLhuDmX/QaDZsnmi0Dt3lNaDQ=3D?=
X-Exchange-RoutingPolicyChecked: dQb7j6P+TeJfXTL15JiNlcNG64DlRB8xkc3bx1pLnAHfaCzgmOBFwgH9HO8In2jlah5CYQSed0sLZvWgss5yWDg1IlR84ylifZcsqy9DjPegs3UW6RPETc/ia0LJU5pmHWSMplULXqfFbf+6J3yzlWybC0M7MThlB5H6oTuPlzf3LJCrjuyrR5pwg0IiRhSbMvoNM+phKFDziXcdg5oJAtQ6ji4Z5Ia0C8cqBu2sXC49csRkEKz/rvvPWrkJ9EzJv6prz+KFIrIRzltddcEVeOttn635uPHOm56TfF2S/P7lf33706GzOXwlE3fi38ReZEWmP/Q4u0yfhsO27aklLA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c7b326b-9034-43a7-0e5b-08df516335d5
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7901.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:31:05.8916
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xUW3F/+C2U7CufSA5IxfylxsIndst2yFb2VHTZoxw15fJWZMyYzJQQ4Pj9Tgn66CfqgEs1jzGbAVYO9CAOAT0U5tkAxeKD1rgdNzBqgh6zY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB8296
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: ebmGYmKQ0BP8iITHfk-VfavdgfmYFYyW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfXz4+ZCU/VcpdH
 KwZzkfunM/WeGlUSzGpVkkG8i9wtyfVcFaY/LdEtVRqe9kbB9P8bWzSF2dL1FoKk//1FNwJIiWC
 C6mYyYFGxU9H6uYxMDKEoRW6S7GSHDkLywiFya1Un8shUhN/tXLP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX/RpuY3p+zPBR
 Vp5GhEJP2ywQyD0mzpoAQsd4U0mBQdVcJ04GrjGiBF2vP2QZrMwivsi32rbaE0WZD/UfUu5f7j3
 H2FM+DADMlGk9joAnP88xpecOdaIocTthlpJe3qO2WZTLhackbbOnURQgSo6vV7C6gc4dWS4VGU
 OgDPMvnMRJOfCaA7rOwS4Ui3v949/oj7n8+ljMvVkkOzxffu1LVVdVUD4eCzKVKN2QHxF5TIH2T
 E8dpUZGyoRuURRyIQPXco2yreZElDqSaqpozTH3pREPDO1iJnkzmN367D+77VsaMmrfvhBpcepb
 hDC3yZNY2oP+foB956ik1zDNIMlw82tX8pGXpbJDwUEc5BP9aBuBg7HgRIYdxt/eLm/l+UsLpmV
 cqCtlI6TDvBbcWR2BRPRwgpURSffLZ8CJr7hnbFoJfmnAOrf+GurQte9rhCvilqIsOPNS8bEFtV
 Hx8fAoO08MtvoovLNNQ==
X-Proofpoint-GUID: wop1FwS3dB3iiMd4JE8F3Lz0B0V-_p6F
X-Authority-Analysis: v=2.4 cv=Q9xHcI2a c=1 sm=1 tr=0 ts=6b11a761 cx=c_pps
 a=F+uFsNuNoBNH7XrxSTh6Og==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22 a=Twlkf-z8AAAA:8
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=pGLkceISAAAA:8 a=iGHA9ds3AAAA:8
 a=e9COguWZBxGGnjeYLxQA:9 a=-74SuR6ZdpOK_LpdRCUo:22 a=FdTzh2GWekK77mhwV6Dw:22
 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0
 malwarescore=0 adultscore=0 phishscore=0 spamscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030069
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 17:31:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251913
Content-Type: text/plain; charset="utf-8"

From: Sunil Dora <sunilkumar.dora@windriver.com>

https://discourse.llvm.org/t/llvm-23-1-6-released/92877
https://discourse.llvm.org/t/llvm-23-1-7-released/93040

Brings following fixes:
6532c21545b7 [X86][AVX10.2] Use INTR_TYPE_1OP_MASK_SAE for 512-bit VCVTTP.*QS intrinsics (#244127)
c9a3e301dffd [X86][AVX10.2] Fix mask type and variable name mistakes (#244095)
b8f9d1e31e86 [ADT] Compute end() after removal in llvm::erase and llvm::erase_if (#243189)
579f172ca5b5 [HashRecognize] Prevent values other than `ComputedValue` from exiting loop (#213080)
07f5e6edc7f9 [InstCombine] Drop poison-generating annotations from call in select-of-zero fold (#245874)
6ec811882537 [alpha.webkit.UncountedCallArgsChecker] Crash in printArgument (#210411)
5d6a424247d7 [X86] Fix miscompile of srl(xor(y, vecreduce_umax(x)), bw-1) (#244835)
434231759145 [InlineSpiller] Use a new value number for the COPY range of a fold (#243055)
f562bf252c5e [InlineSpiller] Do not merge or hoist a spill with no original value (#237148)
96616dff7ba5 [libcxx] fix missing `__get_locale_encoding()` for OpenBSD (#228306)
f4215f9f611b [X86][SEH] Emit epilog SEH_Push2Regs in PUSH2 order for unwind v3 (#237829)
646888283496 [RISCV] Specially handle multiply by negative power-of-two cases (#244731)
621b6fa7bacd release/23.x: Disable AArch64CodeLayoutOpt for Windows targets. (#225974)
f51e6963e4ed [VPlan] Don't look through FOR splices in isUsedByLoadStoreAddress. (#233141)
808914427c95 [LV] Add test for miscompiles with histograms and scalarization. (#233135)
9613def24bf4 Bump version to 23.1.7
5b10d2d74929 release/23.x: [LV] Have ExtractValue match the shape of the operand. (#229927)
429a7cb1707e Fix pass name in LIT test
f4c8597e9991 [X86][APX] Fix commuting SHLD/SHRD NF, NF_ND and EVEX variants (#233873)
31207bbd011a [ELF] includeInSymtab: Fix crash for SHF_MERGE section symbol with out-of-range addend (#240732)
15b7f2cfa1a8 [libc++] Use section-based overridden function detection on Mach-O (#240482)
551bf48cf74f [mlir][python] Define __index__ on PyIntegerAttribute (#215555)
fd53b625b99f [clang] Fix target-dependent default for -mincremental-linker-compatible (#222099)
929c079551c9 [libc++] Fix std::mt19937 seeding with std::seed_seq under vectorized ABI (#209860)
95da43936de0 update CHECKs
afbc638a5bf8 [AArch64] fix invalid GISel lowering of saturating `f16` to integer conversion (#235676)
66c2aaaaf048 FunctionAttrs: Check all uses when inferring captures for argument SCCs (#231536)
02bb1ee675b6 [clangd] Index symbols declared inside export declarations (#234755)
2e7a09547728 release/23.x: [clang codegen] Fix MS ABI with deleted template constructor (#237634)
6a1cd3390561 [X86][APX] Save R16-R31 in interrupt and no_caller_saved_registers functions (#237109)
54dc6b01555f [LoopSimplify] Use SmallSetVector for dead predecessor removal (#231155)
31dea7a7eb1e [clang-tidy] Fix false positive in readability-trailing-comma (#220548)
a46047f68c13 [Mips] Fix O32 lowering on 64-bit CPUs (#224937)
c47d7823685a [LoongArch] Fix misaligned frame-index offset for vldrepl.{h,w,d} (#239516)
996ce0d4d93a [LoongArch] Pre-commit tests for misaligned frame-index offset on vldrepl (#239515)
b2307d24960e [VPlan] Bail out on FindLast reductions with extra phi users. (#230676)
fa5a27d5c1a1 [LV] Add tests for FindLast reductions with nested phis (NFC). (#230640)
aa7ff64f138d [flang][OpenMP] Fix DECLARE_SIMD warning annotations in linear-clause01.f90
ee2b7a24769e [AsmPrinter] Emit null pointer vector splats as zero bytes (#235980)
6ce52ac1698e [DAG] LowerShiftByScalarImmediate - early out for shift-by-zero cases (#237365)
5bc6d89525fa [DAG] Add test coverage for #235663 (#237334)
a4ae88b0bdb5 [X86] incDecVectorConstant - use ++/-- prefix operator to increment/decrement (#237176)
abce5cb2f0ca [X86] Add baseline test for #236021 (#237155)
dcf3540a96ab [DAG] foldSelectToABD - ensure -Constant negation doesn't overflow (#235279)
52039e3bca78 Update llvm/test/CodeGen/AArch64/stack-coloring-alignment.ll
13b0ce2b2cda [StackColoring] Update IR when merging stack slots of differing alignment (#237412)
62f97eda1cb2 [LV] Invalidate interleave-groups with gaps if for early-exit loops. (#237409)
032c6b6049ac [lld][LoongArch] Fix crash with TLS IE relocations in extreme code model (#234508)
2875c6073a7e Bump version to 23.1.6

Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
---
 meta/conf/distro/include/maintainers.inc     | 2 +-
 meta/recipes-devtools/clang/common-clang.inc | 2 +-
 meta/recipes-devtools/clang/common.inc       | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/include/maintainers.inc
index eddfaca84c..7a5b15689d 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -485,7 +485,7 @@ RECIPE_MAINTAINER:pn-linux-yocto-tiny = "Bruce Ashfield <bruce.ashfield@gmail.co
 RECIPE_MAINTAINER:pn-lld = "Khem Raj <raj.khem@gmail.com>"
 RECIPE_MAINTAINER:pn-lldb = "Khem Raj <raj.khem@gmail.com>"
 RECIPE_MAINTAINER:pn-llvm = "Khem Raj <raj.khem@gmail.com>"
-RECIPE_MAINTAINER:pn-llvm-project-source-23.1.5 = "Khem Raj <raj.khem@gmail.com>"
+RECIPE_MAINTAINER:pn-llvm-project-source-23.1.7 = "Khem Raj <raj.khem@gmail.com>"
 RECIPE_MAINTAINER:pn-llvm-tblgen-native = "Khem Raj <raj.khem@gmail.com>"
 RECIPE_MAINTAINER:pn-log4cplus = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-logrotate = "Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>"
diff --git a/meta/recipes-devtools/clang/common-clang.inc b/meta/recipes-devtools/clang/common-clang.inc
index 9eb253d165..c530171148 100644
--- a/meta/recipes-devtools/clang/common-clang.inc
+++ b/meta/recipes-devtools/clang/common-clang.inc
@@ -5,7 +5,7 @@ LLVM_HTTP ?= "https://github.com/llvm"
 
 MAJOR_VER = "23"
 MINOR_VER = "1"
-PATCH_VER = "5"
+PATCH_VER = "7"
 # could be 'rcX' or 'git' or empty ( for release )
 VER_SUFFIX = ""
 
diff --git a/meta/recipes-devtools/clang/common.inc b/meta/recipes-devtools/clang/common.inc
index dc1f8a7d8c..0b5bae2fce 100644
--- a/meta/recipes-devtools/clang/common.inc
+++ b/meta/recipes-devtools/clang/common.inc
@@ -17,7 +17,7 @@ BASEURI ?= "${LLVM_HTTP}/llvm-project/releases/download/llvmorg-${PV}${VER_SUFFI
 UPSTREAM_CHECK_URI = "${LLVM_HTTP}/llvm-project/releases/"
 UPSTREAM_CHECK_REGEX = "releases/tag/llvmorg-?(?P<pver>\d+(\.\d+)+)"
 SOURCEDIR ?= "llvm-project-${PV}${VER_SUFFIX}.src"
-SRC_URI[sha256sum] = "fb50b1eac93ddeb3aa8dab4cfe324dff74f4a9c2bdee6160c9e36188f8d06a6e"
+SRC_URI[sha256sum] = "dad1251bcc0b96000c6dc68097b571b7de9794cb77c30c0adbd35d297de6923c"
 
 SRC_URI = "\
     ${BASEURI} \
-- 
2.49.0


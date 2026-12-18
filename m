Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7356.1797586236772252190
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 01:30:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=nMu+GBSp;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6812a09303=deepesh.varatharajan@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7NiwI2643660
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 09:30:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=rzA68MQCc
	QNY39K2nIbIfFSlOluek8lEWMRcX2t6EL8=; b=nMu+GBSpPFel/T3brIYREsJA6
	nS6lmcqF85KHOG5wHBfJHmyCErO9LIwN78iHXpctr3ZRE2HqZgvEPAi40BhAP3jW
	W06th6x2A+mxv5/jRt+cceCV+SsnHOjDvF+V2bYgeNry3yc3+mAVVL2EOrofAYjs
	p0LG/jnf0kibkqHdfLfGBcpl/nJsmh5rzudBF/H0PdhsE8lc7iLX4+ioyR++1Vo4
	P180OELwHm9E8KMaLy0wOblttSVW6mUBcL2nSS3rJZWsoMRA2Za2nxEDg3/KgD0/
	BHG6oqUM7ZV4VUTRPcAN9vZRpFsjgtRyd0YaDxWqJ7NvbVBkYrbTV7SXeYt4Q==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020095.outbound.protection.outlook.com [52.101.85.95])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat8grb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 09:30:35 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iMWywVFAcJTIjTswxXBHqOC9PZwrimr1blWITms7ovjERuZeRp1LAjhvj7p0gXltYqRadOLiAokSsXrBrR+OvFbJR+8LMVsNMAizqNaAoSPqW01eViKnkTFdnXqjO7mjARvFs3QcbvM3yytYkcfOfWfgi+GO3mawHasX4uU04tErriFFqG24SKou0qRav7IVacDjwsLGpeE+k3E2u8YhheWRX/XuizzCxya/tcyj7WVh2dpGbEGSKYypE8HLGqo9WbQsi/nohNt2wit/dPgnDT2sd1mULuwVkhM9j1rdvlv+yECz/+rT+rlkmWuiDJ4Ml1d7FR9v3Wix1KeWgIbAgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rzA68MQCcQNY39K2nIbIfFSlOluek8lEWMRcX2t6EL8=;
 b=Obb10fBpAYFFwIl8lU97CQZZW6HigtUZj27dP7N5XNiPi+ECzZWs+QKuV+mNcffjL0k8CYC8zSqu//Qcn3q4/Tmr6SiFLzZCvWXHJRLXwqYtLo9paHdvhrAW4cByRtwDMvedxpA5Bfd2a8QKwLbxcdXBze4UGJo9tUSqn6sfc/vzy8DD3ABatJSTBRopvIIfmiavYbXuokQ3T7jrjr2vK6ErlQUPnH+ffqUnsi0If1v5QzQfQT4YzXwSBpZ5dqo3gjU0PS5KKbElW/VOCMXmz+AFkoC8n3nQxrDP8SbCllpgFlke2jlseIXZNINgRXviv8lheNlN6hjTAT5S9RPAqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from CH3SPRMB0031.namprd11.prod.outlook.com (2603:10b6:610:14d::10)
 by MN0PR11MB6086.namprd11.prod.outlook.com (2603:10b6:208:3ce::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 09:30:32 +0000
Received: from CH3SPRMB0031.namprd11.prod.outlook.com
 ([fe80::edd3:84b0:a509:60df]) by CH3SPRMB0031.namprd11.prod.outlook.com
 ([fe80::edd3:84b0:a509:60df%5]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 09:30:32 +0000
From: Deepesh.Varatharajan@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Sundeep.Kokkonda@windriver.com, Deepesh.Varatharajan@windriver.com
Subject: [PATCH] clang/llvm: Upgrade to 23.1.8 release
Date: Fri, 18 Dec 2026 01:30:14 -0800
Message-ID: <20261218093014.2623006-1-Deepesh.Varatharajan@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR07CA0011.namprd07.prod.outlook.com
 (2603:10b6:a03:414::15) To CH3SPRMB0031.namprd11.prod.outlook.com
 (2603:10b6:610:14d::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3SPRMB0031:EE_|MN0PR11MB6086:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fd27dc8-5df7-4ba7-509c-08df5ce98fd7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|18002099003|38350700014|10067099003|260925021311599003|260925021911599003|260925022911599003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223327099003|261009223027099003|261009221227099003|261009221727099003|261009220027099003|6133799003|56012099006|11063799006|3023799007|15866825006;
X-Microsoft-Antispam-Message-Info: iQjt+NtpKxK+4P67PSs1SGqRdVJfmmokcbxP4X2rEOTH/J5K2/4cldXs4jruHcfNYiiBn9f3NM0BS0INi7+J/iIeKHbVOXhEwgYVKtsq38ovT218jMJ2+m2HkXx5VpBiJae/UI15ealDdx+8EG6YBwSKSlpgPQNLhhxfRi2ScvxvvyWQRULYwS6ijIXJ77DVHG+1KpFbYjuD8GRDkko8rHDEqSdxkcn4C/xMJtla35x0H2JVC2dqL41xlQ6VXQrRtT6KRmiASlStNJSCRNpkECwtWXlToQQN+nGQ0rSO6bF8QYHpf6fRIMqfike3pbaJWiDbBnFRWaewXa/ef9eSImXvM23zA0Uv/Aw6QRF39MaH/jc1h2Np+bCAFv/T5TCkbBMl9ogA46QRpoLLXCc8A7Wb9mgjYBcVyR7hcWEc0pqPBpNONgcJ2HHp+V9ySE0oL6UJULeCj8FmWBd3fw5D1hiyV7BS3d1D009ywuukIKou9jzxBbh+KHVPmrGwuehm5VZnUl2HV+mXL3xj6uRj54jQeYTn3+QlWt3VN1AbdRXeBeSUVI5+MNJnDrUZWRTSvtb+9LbZ0ipNI41apLXo9U/XozeHfDxOur8uJ1OZfpBn8EomYznobeh+JZNNPFk9XUkCYpy9/5xl1wmbmfPHsBDIs7G5WfQkd3QgUMjWyrjYwEt3GGh8xdSDerIBjpVrXqeC5wEK631igE1qnSvXWA==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3SPRMB0031.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(18002099003)(38350700014)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223327099003)(261009223027099003)(261009221227099003)(261009221727099003)(261009220027099003)(6133799003)(56012099006)(11063799006)(3023799007)(15866825006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rgLU323KpB6ta+IEFbeaHa3GWtGQrCc2qpPtkk7UbyNxd7QOttbMO1x+4YC0?=
 =?us-ascii?Q?PfLbYMevB2fIVZ+BQnMe4Gc4lhUKC3TunIZs52D7BgQEo85UGukJKfHPJXDa?=
 =?us-ascii?Q?UuRlufhf16UUaYLEdLJzVTO9yyAM91nfdOXlLS4mFaBDE3iHs6PvELf/P/M1?=
 =?us-ascii?Q?gvvGqkRQHbz6+j47DLrFbxfIfr/zIl8JwZAoo9uKmFbESeMHq5DOPB2juEOf?=
 =?us-ascii?Q?mAh4c+JkDB6bXQO46JP1cvTv7VuFYsUbAza5Vfrd77QbLAOsulA9OjlMj0q2?=
 =?us-ascii?Q?YNtHznz7FHCi/ox3OgO1O19UyRFyE6Yh0v56kTQk+dzwKf+6TlU6p/7iWVci?=
 =?us-ascii?Q?VYMIipmjLGowTW2XHWhBZB+0lYoEOqxWdSB1zFDwH2MQa2s6Cq9pqn/xiO3Q?=
 =?us-ascii?Q?KOBGhmPBhRoCoMSCKGhN3IHGyfk9qNIbd6oj32iEWKnFKYNDfsn9C3wKdjFQ?=
 =?us-ascii?Q?3P6Gig+dHrCN47Ohcbi17kWVXXJ89o7RlUtXEJLoYdpew3d8h/HanXo2rYCi?=
 =?us-ascii?Q?SKvJ9oJgjtIP4NQVz4FHN+k1scGU9zkk9ez/5x45DnVfMYhwFaVOnGrdneVr?=
 =?us-ascii?Q?+ulfkuSCaJTLKmBS3boibDv2RvZ7meNeg556JHDKPiECLyD0CmnajtPhDmNU?=
 =?us-ascii?Q?+stfeY/aQs6vMsvLC4/nTF5v8DxAmKL0hM89PTIiWJhVIkwh2HrstBaRr6Fe?=
 =?us-ascii?Q?q/aDWNsXbRG7+cZuGe8X/uH8YxNm/cAg3wplJVPIGgQBmdkf80fYr5r5r0D7?=
 =?us-ascii?Q?6M4WVbSNOpHyBp08dYYI3tT4pCHaJonQm0qlNGc+aeQtKPLLFpRj5BpBxKAa?=
 =?us-ascii?Q?+AMGfyTV2TLXjC1fbc2v3L+/xTbnpHSYA2CAUJvSLSGOp6CA4PXmSu6r0BHN?=
 =?us-ascii?Q?H2ZtM9yAp1wJXXDysy5LiQQlwNR0HktPEk6eN+QlVY4AQp8xHazv93UDzysU?=
 =?us-ascii?Q?HpzAlXI/N3TUnMjEHujw83wBlJyzx4vZmaIxpkiPu08Ecgg/JEjL1NAb+wd8?=
 =?us-ascii?Q?9VcrTYonSVQDUe+GrqxaqalH6dqRjv6BjZbvXLqOgAVrZXzjRNsegKAm6XCM?=
 =?us-ascii?Q?aQK4R78U4PjwZP0d7pPEgb1Plpyj4hOstDIXaHozQr4684lpnn05JqgGj/oU?=
 =?us-ascii?Q?9ltKEwlEUPjAuEFGHLkoBHZveyLWXRyLZGDj+K1gEeOl74AbPhtUJo5z3fqK?=
 =?us-ascii?Q?1j4kGG1TQdE8a4sE5iGm8NE1Fwgj0jRyuJbtgBz2qtBWDhN8EMSmU2pM6NJ7?=
 =?us-ascii?Q?azy6xEvxy5n2eTZx/p86tDbF6w8tHji7b3VS7QcToYTzxLPnlIgrtv/u3ih9?=
 =?us-ascii?Q?MbSzz8rIjTfglgWmjekN0UgEBSItOAl6xdsryjiaimCS5ECqU5Bhx5nBNVQh?=
 =?us-ascii?Q?nqwvfh/s+Sa24yC/9yr0e1c+2fxaJv0ZcY9SOaSL1eJ3K2mRycML6lP18lcf?=
 =?us-ascii?Q?vRcp2gfPC9QAtFWvjLNnwaGfUpEDd7D2VT7mCZZiJs3LuLMLMylL8Z3OgLsP?=
 =?us-ascii?Q?AHVJd56urP6RU7k4yC9lfcUVvaDDsOMLp0JWmm4sojW5D5bBhKEogKySZpjM?=
 =?us-ascii?Q?dxgcvrox3AUCrrYpGYE0YjhQRL/dYL3XvPp+XK7HCR5tOUm36zWXasZdFDcg?=
 =?us-ascii?Q?LiaEDUr8CnkzcGUA7kBCphW5GBwT6SQIpHYWULuJZc/vKts8aPfncTanyCxd?=
 =?us-ascii?Q?FIq70YatvMhOJ0eoGYQM3Tu+iOBedSfiRHZ/8SGk0P7jiZUgFNCmlEr+Zggq?=
 =?us-ascii?Q?nNNNSGyEuJO0jcgJfMRFA7eiqfTNNzOQzcgiK1YME+IuTwx+SwM0?=
X-Exchange-RoutingPolicyChecked: E+A7k3ie9YWSqqVsgF2qgl0z7aBcSGlIlUk4yXsJPbKiV6mgK/a9R1r4qnKZfQ55S5fXDV+LSoVUTujF6JEqQmGdgUNa+jQyZ0hPJgjBg9jc7ErgVgFvqOrQ+SLdGQfZT+O4QZhktKuQFJwYCsji3zTm/cCwZ8GPBpz1R0VhXOeCQw1dDmHH9V0O8DzZ7w6b5IEgMl6ZehkiFg5wibK+sRypxhHmfmgOQG15kzX3KEw5BSNVA3y68YNRsYlWooB1GmU29WkquBefBHwsEaTZvlSo7ysK8/HA/wLwU9o8xKzVIkfeAUJpI15ISX/vsjaU9TJ3eak5h3jRp+jfzwMDxg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fd27dc8-5df7-4ba7-509c-08df5ce98fd7
X-MS-Exchange-CrossTenant-AuthSource: CH3SPRMB0031.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:30:32.1534
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3H7f0K3POkIjJ9DdoNsj9sXOsCjDp4uhkyOvr2lEbcYpCFA5Quv4ryvEiqhn7g9IXeeROZ6jSxRqZBTctZBD/i24U2tEnl1Pvx5JR4e7ZexPhKwFqMCFh2+Szl7g0VMM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6086
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX+l1+T85Pu7FG
 iU4Pa1dfA1ffmlJeVxsyoWWYUWfJC/PZBADofRzU/c/7//qXfWgDP5FWi5Hpb2nVXphApOR1NFj
 HAUtBR5YJJtnL8A8yG9MNN9QPl8aSj//iUCgpQ676yXXBpub5koU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX0P9QCvcfJssy
 XIrs4v/KaICjEIJ1j8Tm6xSBmXGRevqX8tVfw8U/UJm1NWzXsmc7dGpLSyRnTvQLS76j8l0gCbw
 qzyqEhVaaK0yYQCbcMLrkJ1GzHoYvBth9ZuyCAF01HPfGLdqjPGPxtU1tfiRUkDrbMrrEldAP94
 Y11m7k+i4hGqiHEdk8JVmoEKKxBNFF37u6VOyDTtW/Hsi0Cd7GcznJgYDdKwJwOG5UprHBjKMPc
 I3QRswwadCPo+0WklfhM5ng1pHjAWF4Y1uxQ5hU5Fc9lR6GCd0Vp9LoUAKBfGUME6fhRF7SDp1b
 yEqjSaCB/uJ1i6hGQnlfO47RNRZ/b87qrXO7B64qoQJb6qVarcM188SOfn4/W4y2NA6DjjL7vRj
 2BMQZeYh1W5eh/CAk1/tMSCBbQ6nNagMLHTqYr3R8JUYy4SXxVwodZsafrhpeOwK0JzqsFphS4f
 8G8dZpum7md1bwTs/sA==
X-Proofpoint-ORIG-GUID: ccK9rrs9D2eSQEEbggFqymoACkLHThLa
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b24fd3b cx=c_pps
 a=ws69a72eWNNXWagsEosLDA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=Twlkf-z8AAAA:8
 a=NEAV23lmAAAA:8 a=pGLkceISAAAA:8 a=t7CeM3EgAAAA:8 a=iGHA9ds3AAAA:8
 a=EUspDBNiAAAA:8 a=KF-odOPmt4RKhiolXKYA:9 a=o7S9Qut3hrngub-T:21
 a=-74SuR6ZdpOK_LpdRCUo:22 a=FdTzh2GWekK77mhwV6Dw:22 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: ccK9rrs9D2eSQEEbggFqymoACkLHThLa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 09:30:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253270
Content-Type: text/plain; charset="utf-8"

From: Chakali Aishwarya <9182aishwarya@gmail.com>

Drop local patch which got merged upstream:
0035-PEI-Call-insertZeroCallUsedRegs-after-materializing-.patch
50331005d049 [PEI] Call insertZeroCallUsedRegs after materializing registers (#214147)

https://discourse.llvm.org/t/llvm-23-1-8-released/93199

Brings following fixes:

8bd1f7f0e771 [libc++] Fix deployment targets that were incorrectly demoted (#249040)
f8fbc8bcde13 [llvm][release] Fix building of tarball for Win64 (#248380)
131ad20fe1ed [SLP] Skip erased extractelements when merging shuffled reduction groups (#243246)
e41b3f38743e [AArch64] Don't rename fixed implicit uses when forming load/store pairs (#235446)
d1ebe91a3a2b [Clang] Use class availability for ObjC category members
b2cb921038fe [clang] Profile variable templates found through using-declarations by declaration (#249391)
dc659ddf6845 Replace python 3.9 dict | operator to support older python versions (#236599)
78e64d9adb99 [libc++] Fix vector::insert_range with a sized input range when not reallocating (#229763)
568a51bb9fa5 [green-dragon] Run clang stage 1 jobs on macos-arm64-xcode-27 nodes (#248193)
01821616439d [Hexagon] 3-source HVX shift packet restrictions (#244653)
47309b20f0b0 [Hexagon] Use unsigned compare for unsigned hwloop distance guard (#236824)
50331005d049 [PEI] Call insertZeroCallUsedRegs after materializing registers (#214147)
41f858a22b7a [CodeGen] Avoid sinking EH pad blocks (#224812)
b43ef1791e1d [InstCombine] Fix 0.0 / x -> 0 folds when the divisor may be zero (#202482)
58e2b4a82334 [WebAssembly] Fix chunk order when reconstructing illegal bitmasks (#226824)
0e4e2bbfd178 [X86][FastISel] Don't look through bitcasts when forming an address (#242973)
2e33c6f27bbf [X86] Fix f64 mask encoding in demanded-elts VPERMV to VPERMILPV narrowing (#238829)
07d1eed783f3 Bump version to 23.1.8

Signed-off-by: Chakali Aishwarya <9182aishwarya@gmail.com>
Signed-off-by: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
---
 meta/conf/distro/include/maintainers.inc      |  2 +-
 ...eroCallUsedRegs-after-materializing-.patch | 72 -------------------
 ...rinting-policy-for-declaration-temp.patch} |  0
 meta/recipes-devtools/clang/common-clang.inc  |  2 +-
 meta/recipes-devtools/clang/common.inc        |  5 +-
 5 files changed, 4 insertions(+), 77 deletions(-)
 delete mode 100644 meta/recipes-devtools/clang/clang/0035-PEI-Call-insertZeroCallUsedRegs-after-materializing-.patch
 rename meta/recipes-devtools/clang/clang/{0036-clang-Honor-the-printing-policy-for-declaration-temp.patch => 0035-clang-Honor-the-printing-policy-for-declaration-temp.patch} (100%)

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/include/maintainers.inc
index bb62a7efcc..37d41fe8f5 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -487,7 +487,7 @@ RECIPE_MAINTAINER:pn-linux-yocto-tiny = "Bruce Ashfield <bruce.ashfield@gmail.co
 RECIPE_MAINTAINER:pn-lld = "Khem Raj <raj.khem@gmail.com>"
 RECIPE_MAINTAINER:pn-lldb = "Khem Raj <raj.khem@gmail.com>"
 RECIPE_MAINTAINER:pn-llvm = "Khem Raj <raj.khem@gmail.com>"
-RECIPE_MAINTAINER:pn-llvm-project-source-23.1.7 = "Khem Raj <raj.khem@gmail.com>"
+RECIPE_MAINTAINER:pn-llvm-project-source-23.1.8 = "Khem Raj <raj.khem@gmail.com>"
 RECIPE_MAINTAINER:pn-llvm-tblgen-native = "Khem Raj <raj.khem@gmail.com>"
 RECIPE_MAINTAINER:pn-log4cplus = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-logrotate = "Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>"
diff --git a/meta/recipes-devtools/clang/clang/0035-PEI-Call-insertZeroCallUsedRegs-after-materializing-.patch b/meta/recipes-devtools/clang/clang/0035-PEI-Call-insertZeroCallUsedRegs-after-materializing-.patch
deleted file mode 100644
index d2b27deb5b..0000000000
--- a/meta/recipes-devtools/clang/clang/0035-PEI-Call-insertZeroCallUsedRegs-after-materializing-.patch
+++ /dev/null
@@ -1,72 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Lucas Chollet <lucas.chollet@free.fr>
-Date: Thu, 3 Sep 2026 21:31:08 +0200
-Subject: [PATCH] [PEI] Call insertZeroCallUsedRegs after materializing registers
- (#214147)
-
-As insertZeroCallUsedRegs only operates on physical registers, we need
-to call after all registers are materialized, so after
-scavengeFrameVirtualRegs.
-
-This fixes a crash that occurs when virtual registers reach
-insertZeroCallUsedRegs. Virtual registers can be introduced during the
-pass by emit{Prologue,Epilogue}. For example, RISC-V uses a virtual
-register to hold the size of a large alloca.
-
-Upstream-Status: Backport [https://github.com/llvm/llvm-project/commit/7a27b9779e73d3bcb0cf2deb1f74f68ec725595b]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- llvm/lib/CodeGen/PrologEpilogInserter.cpp      |  5 ++---
- llvm/test/CodeGen/RISCV/zero-call-used-regs.ll | 17 +++++++++++++++++
- 2 files changed, 19 insertions(+), 3 deletions(-)
-
-diff --git a/llvm/lib/CodeGen/PrologEpilogInserter.cpp b/llvm/lib/CodeGen/PrologEpilogInserter.cpp
-index 43c7e89..d3ad107 100644
---- a/llvm/lib/CodeGen/PrologEpilogInserter.cpp
-+++ b/llvm/lib/CodeGen/PrologEpilogInserter.cpp
-@@ -285,6 +285,8 @@ bool PEIImpl::run(MachineFunction &MF) {
-   if (TRI->requiresRegisterScavenging(MF) && FrameIndexVirtualScavenging)
-     scavengeFrameVirtualRegs(MF, *RS);
- 
-+  insertZeroCallUsedRegs(MF);
-+
-   // Warn on stack size when we exceeds the given limit.
-   MachineFrameInfo &MFI = MF.getFrameInfo();
-   uint64_t StackSize = MFI.getStackSize();
-@@ -1179,9 +1181,6 @@ void PEIImpl::insertPrologEpilogCode(MachineFunction &MF) {
-   for (MachineBasicBlock *RestoreBlock : RestoreBlocks)
-     TFI.emitEpilogue(MF, *RestoreBlock);
- 
--  // Zero call used registers before restoring callee-saved registers.
--  insertZeroCallUsedRegs(MF);
--
-   for (MachineBasicBlock *SaveBlock : SaveBlocks)
-     TFI.inlineStackProbe(MF, *SaveBlock);
- 
-diff --git a/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll b/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll
-index 46b0cba..78198b4 100644
---- a/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll
-+++ b/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll
-@@ -335,5 +335,22 @@ entry:
-   ret double %mul2
- }
- 
-+define void @huge_stack() #0 "zero-call-used-regs"="used-gpr" {
-+; CHECK-LABEL: huge_stack:
-+; CHECK:       # %bb.0:
-+; CHECK-NEXT:    lui a0, 10
-+; CHECK-NEXT:    addi a0, a0, -944
-+; CHECK-NEXT:    sub sp, sp, a0
-+; CHECK-NEXT:    .cfi_def_cfa_offset 40016
-+; CHECK-NEXT:    lui a0, 10
-+; CHECK-NEXT:    addi a0, a0, -944
-+; CHECK-NEXT:    add sp, sp, a0
-+; CHECK-NEXT:    .cfi_def_cfa_offset 0
-+; CHECK-NEXT:    li a0, 0
-+; CHECK-NEXT:    ret
-+  %1 = alloca [10000 x i32], align 4
-+  ret void
-+}
-+
- attributes #0 = { "target-cpu"="generic" "target-features"="+m,+f,+d" }
- attributes #1 = { "target-cpu"="generic" "target-features"="+m,+zdinx" }
diff --git a/meta/recipes-devtools/clang/clang/0036-clang-Honor-the-printing-policy-for-declaration-temp.patch b/meta/recipes-devtools/clang/clang/0035-clang-Honor-the-printing-policy-for-declaration-temp.patch
similarity index 100%
rename from meta/recipes-devtools/clang/clang/0036-clang-Honor-the-printing-policy-for-declaration-temp.patch
rename to meta/recipes-devtools/clang/clang/0035-clang-Honor-the-printing-policy-for-declaration-temp.patch
diff --git a/meta/recipes-devtools/clang/common-clang.inc b/meta/recipes-devtools/clang/common-clang.inc
index c530171148..bfa488e6a3 100644
--- a/meta/recipes-devtools/clang/common-clang.inc
+++ b/meta/recipes-devtools/clang/common-clang.inc
@@ -5,7 +5,7 @@ LLVM_HTTP ?= "https://github.com/llvm"
 
 MAJOR_VER = "23"
 MINOR_VER = "1"
-PATCH_VER = "7"
+PATCH_VER = "8"
 # could be 'rcX' or 'git' or empty ( for release )
 VER_SUFFIX = ""
 
diff --git a/meta/recipes-devtools/clang/common.inc b/meta/recipes-devtools/clang/common.inc
index ed3236e170..7159542a15 100644
--- a/meta/recipes-devtools/clang/common.inc
+++ b/meta/recipes-devtools/clang/common.inc
@@ -17,7 +17,7 @@ BASEURI ?= "${LLVM_HTTP}/llvm-project/releases/download/llvmorg-${PV}${VER_SUFFI
 UPSTREAM_CHECK_URI = "${LLVM_HTTP}/llvm-project/releases/"
 UPSTREAM_CHECK_REGEX = "releases/tag/llvmorg-?(?P<pver>\d+(\.\d+)+)"
 SOURCEDIR ?= "llvm-project-${PV}${VER_SUFFIX}.src"
-SRC_URI[sha256sum] = "dad1251bcc0b96000c6dc68097b571b7de9794cb77c30c0adbd35d297de6923c"
+SRC_URI[sha256sum] = "3c29e3e3f31b01df916fabbbf3590bb1901e6e88f96daa1891f9722a33916433"
 
 SRC_URI = "\
     ${BASEURI} \
@@ -53,8 +53,7 @@ SRC_URI = "\
     file://0032-llvm-libgcc-Fix-symlink-path-for-libcc-when-LLVM_ENA.patch \
     file://0033-Consolidate-and-fix-sysroot-based-compiler-rt-search.patch \
     file://0034-clang-tools-extra-Add-separate-CLANG_TOOLS_EXTRA_INC.patch \
-    file://0035-PEI-Call-insertZeroCallUsedRegs-after-materializing-.patch \
-    file://0036-clang-Honor-the-printing-policy-for-declaration-temp.patch \
+    file://0035-clang-Honor-the-printing-policy-for-declaration-temp.patch \
 "
 # Fallback to no-PIE if not set
 GCCPIE ??= ""
-- 
2.49.0


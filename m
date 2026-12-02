Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33832.1796211891667433184
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 03:44:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=UDGjy8uD;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6796927703=mandarmahesh.kamble@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26poqq3978137
	for <openembedded-core@lists.openembedded.org>; Wed, 2 Dec 2026 11:44:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=pLg8i9i5n4GuQHEP0YX3mUMpcIWXxOkySMVmwXRFhCw=; b=UDGjy8uD5XjE
	FSMM0/H6uleIeeg48rR9QQsFGttMVzA1XK5bvKoBlDKwQT2ANQjEAsnP9vSvMjKE
	4oVvXY1mlV4O1nntcSjxhFbQIsYFafdhICzOxVYGrMNiZ4cG5P/grjEkjRmX/sW6
	DiYzJwWYcm2BKrE2VyC3I8PMgj2PmEHcmgOtMPKTgIzguGojQ0BSmGAehZmDW1Uk
	aQOgSXP1KEXpFrhknF5GxdJJiYQf9GxRbsl3eWsu5uSLETATwJARNM9DkZB6bcJc
	JDNKPQFkcYekeDLDX7xzwNqY6utTQ9AaRzxcIAXAOAy2eektKZpdIHWAJ/NVmWsl
	4xCxIo+hiA==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020102.outbound.protection.outlook.com [52.101.85.102])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7nx76qg3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:44:50 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q+g4/P0gVZa6tcgYatRJVqgJR5B/hQAObHgE7Dg4Fb7LPzrEGUJ1EDv7Og3upnwCAu1UBJZ2CCERAxF+vsBl0HU6qTqOVHEU/0SvKgN2vu1X/g/A/ySoBZJQElwi9VGuGpb87OGReQsUg3n+oNiIPPHXJzUZja/yoFFe4zJiijTnM6KB90GVB7ay08k5wvrS/jmpXKIaZ82omm4ThUHHP08q/iVtVDiFjCsGREJS+gCW52UUioqmAAoVyYa7dc4HDVjN6PwAst9T08F+o4ws/oE4wPWRd6J4TKAjrEbyXdB/Qy7ATPMtmj5VkO5O6mCJr2VxNDgZpe78CBmrcpV1gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pLg8i9i5n4GuQHEP0YX3mUMpcIWXxOkySMVmwXRFhCw=;
 b=EezmCz2dAto79Hi9SO+ctkNWKQu4DgOBkeLjf0mbgGFVH+QWyCoF+zI7xrCbJzh1dqkWv3SD18GLQFHDzJzl9q/BPtLUR2W8X3bHGunNWvdOG6htKJDCdTfxtGYh1H5Mf91qhLclp9NbqUUxNVuluWHGwBXO5oVBCwFIv/tmIJfVlGm4uT+za+KfRGS68CcsPgV8e96U5l4w4RYqb5YZkzzlavBvzj/qmrWpVeH39u+Gmm56Y32UvMWPBjKTtNsZhteWUt2rbCqYAN78jfyfn4wN4vV6WdMiKFjW6UrWnNNcsLHeOQT2PnugOlkYNz9qf6WscP0KuQ4vbN7gbE+tHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from BL0PR11MB3124.namprd11.prod.outlook.com (2603:10b6:208:30::10)
 by DM4PR11MB6041.namprd11.prod.outlook.com (2603:10b6:8:60::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:44:48 +0000
Received: from BL0PR11MB3124.namprd11.prod.outlook.com
 ([fe80::7bc9:aa5d:a164:da5b]) by BL0PR11MB3124.namprd11.prod.outlook.com
 ([fe80::7bc9:aa5d:a164:da5b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:44:48 +0000
From: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
To: openembedded-core@lists.openembedded.org, sumanth.gavini@windriver.com
Subject: [wrynose][PATCH 3/3] u-boot: Fix CVE-2026-15390
Date: Wed,  2 Dec 2026 17:14:16 +0530
Message-Id: <20261202114416.2749848-4-MandarMahesh.Kamble@windriver.com>
X-Mailer: git-send-email 2.35.5
In-Reply-To: <20261202114416.2749848-1-MandarMahesh.Kamble@windriver.com>
References: <20261202114416.2749848-1-MandarMahesh.Kamble@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI1PR02CA0019.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::15) To BL0PR11MB3124.namprd11.prod.outlook.com
 (2603:10b6:208:30::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR11MB3124:EE_|DM4PR11MB6041:EE_
X-MS-Office365-Filtering-Correlation-Id: eb37f145-9c93-4277-2025-08df5069ab29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|52116014|376014|366016|23010399003|11063799006|6133799003|18002099003|22082099003|13003099007|260925021311599003|10067099003|260925022911599003|260925021911599003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info: YAGeAY8KuHq3qiPICxRJz90Otzit0HXEhoV5rJQActYo0Vy/FU3aOSkWpambmcFG/OBc3nhSjLXgqecHxkZD5gU6aWCMol9mXfAWylbP0CLWMGigMyfd7R5dHqNvSEh8EtrWx1AZhXUzvYpCDLBZQDNyFG/q1lB8nO1i02Q3xRa82ycLoLC4e99xb7etm6cD7JwG6rQZOEugSPG6XZv8aY3ZhMXJeaoXERLTo3rnuXhBNnyeTx+kGFc0dddvrVKNmsEOLA7JdlCYZqovJwn8BZ5m3q75RlKH+1xNei7mhfuhr2tJp8IL3B/11R+GUnCQDGhWW6ORhtE7AhuQKZ7a1t2/vs7hc95EfjwupFMEGxIZMlz2eYFL/QKwmeNsloASNasTdJNcHsXM88WcoAm+HYX6KRe2Gm05UAcBJ7Yk9DCFwkCzmizlczbihADzVh+Sf5RuneWtNke5kGLImX/znt+ptKijirqc5EgvKfNJr2+Mzwj4g+UftUccTKDXLs//TXcvtaU9nPwGAa1X8BAfhTS31Kvp3GWJMZxebyA3DJ94islYgAKmmy8h7YAr3gucsmm5oRatvKGNaY1OZ/fQ+NAMUn0G41Y+A5s1/e4PX0yo5glD4wbkCY5pwHu7qyMx3lqJtxMf3fi1SHkL8o6Tyvlqj8qQiVaPiRtFNtR8ggggXYQdVewAOKrhMHCK7Hc4
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR11MB3124.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(13003099007)(260925021311599003)(10067099003)(260925022911599003)(260925021911599003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VVVmu0YIo6S8sza0+YEz09SmQRvpLqZaYHu+AeND4B4Xcv1e5iNQAAySnsBh?=
 =?us-ascii?Q?n5iXRUutEb4TSu97TlVXUv3w6qeIyK9H9spFomRmCUZypbs6c/LxJyrAbWZl?=
 =?us-ascii?Q?+ITZlqt2N6VUQ3MwpyHgH9Q99LXdMiJmXuLVYNesPaZOIV0Rl36+0PaeO+vn?=
 =?us-ascii?Q?HvMCFvtzXwhhVg0/NHVLJmiNgRD53a6daWtUHGy3/HIZBT9pdoizaqyP1ojP?=
 =?us-ascii?Q?7N5LPJccXjuODvVPFs2rQObnA0BBLT74Lji3TLaXWXWYmuzIQOhV/mdpTUlb?=
 =?us-ascii?Q?0EIBsTPVxpgOV7Qbi+5O04zusbBxyNM/wHEcu6R/UdClmR9CLV2Csecn7pbk?=
 =?us-ascii?Q?ik6yBnJh+1kpUP+2yvQIbHVwe9REVmwZwp2768etu0Xw+u/NukKosPw3eFiu?=
 =?us-ascii?Q?Esi6SUzYXmvXciORQ2rYJse810KAOmlCGShvnhy6zDO58xViaBnmL0B11UVW?=
 =?us-ascii?Q?b/lPbp6+G2RnuQKUsJtZqAlAnnyORbPztyb0ALw7qu293ezFiE2C+dllH26e?=
 =?us-ascii?Q?hTXrWxxlxNiA2VVIj/nCRw/5EHGfDBfQ1kIY6NwPPXV5JK6D2UkkgVlNdDOI?=
 =?us-ascii?Q?QfqZ5+Oza6u2V/TU3wzR5i+u+QpmJBiw0EUZ0Vw7MIKgh5ehSn77R+ORL7y6?=
 =?us-ascii?Q?OdiOqEWtGDmQPZ9NMGCJgf9YrZBFV79c7KeWUCkkESVhzVvhkMcHnfU7dLu7?=
 =?us-ascii?Q?p/Zx11j9yJzS9LJOPv2OssgtEenqMJuVR1LI4eh+7DazAwMxu3MeaGNgBjeb?=
 =?us-ascii?Q?fj6pJRJ5gnkPNO3R5JhqBm4IRRx1r/ubXM+ADZqrwZ9Lj6/af7DTurrYHwEX?=
 =?us-ascii?Q?r+2gzKwQJuJ7XBkMwmap0JMBYciLsi+ZzvNlMbIXeCSZ/vy11m4ORpoGNMte?=
 =?us-ascii?Q?zCav2PN0J2IgoUPFQeZnqluVygdYbPjKfP+mMbTnSGZ+H60wnOsZD1ZDq39F?=
 =?us-ascii?Q?BAXpUgDk1a2Gi988VMAELLfl6UZL31L92QxmEjioFlzuhYQxt5ls10EE7nrV?=
 =?us-ascii?Q?1M0uuqnozBqXhAgRUUmLqFBxn/9gG1NrvZQBHHSbZjY3QAIKYsMHy1b4ZIIk?=
 =?us-ascii?Q?cBaBzeVR94UXOp7IM3K9SLI8OjfVcaXcp2eeCBJQwTvy0h9DSJ11NkGeqKLa?=
 =?us-ascii?Q?9g8BhJc5DIkYAZXo3bUDMFz16zA+q/nvP1hrHvxSqSMOseX3VfpRoFwhE3Ds?=
 =?us-ascii?Q?IfTKw7Y/tj/R3w5X9ykriL4xs9NFmIeQ0QlpAmAGf60zTjuazCZB5cpbJKP8?=
 =?us-ascii?Q?My/WSxH/ltxe+qKIBMou1ZUl1EVYlB3zX1xn4gmONqCf7V7H/8BLtvvHZfn5?=
 =?us-ascii?Q?9+WtBEKGbab+pAKzixJTPkOmllwXAZVrQvAQgBS8/9Zvnl8zWo6GHdMPe/4z?=
 =?us-ascii?Q?ODor873gkq9+RC5cGhhlPGvXz9dIUyxGRgDFTCXuW5orVaFzolcrGp1qBWO3?=
 =?us-ascii?Q?CjBHdoDitb0HgAspi0VuPzpUp9JjbZaZcQt8gAWOMhZJrBfYgSbcfgDgcfeV?=
 =?us-ascii?Q?5AqR843CSfLjnMHp+GwYdnKJ31txoLSuOa6/RbbmS/opDfXgiO2UH3ai7I4L?=
 =?us-ascii?Q?lQdPydcpoIdr0ZqyLaT8u56L4hdbBb6TZwK9r3mlHMVr9Trg+ALmDpM0iZmd?=
 =?us-ascii?Q?lRkNwGsOtpT1QK5JR3xnyTIjWU3MWBKRSwE3PABc8y5odqs8fU5SZqVMHXZ5?=
 =?us-ascii?Q?SIeXJy+TpJSeZSsHL09yIkg7dwIF4MyAxaxuXFgXDnKWkeAnO1jImna51m24?=
 =?us-ascii?Q?Mbb91Ihkes2ctW7br7bXn2+l7g7733Neh49ZkQkOwDPqHb9mqAoI?=
X-Exchange-RoutingPolicyChecked: fx+OAELVVjB1pVDi6zmFXMBNWzrK4R1aIksm52wXkPgeI/gXyF7prajnN5CVBxc8IvESCyucb6TPgBKTt+lyc2rt/STu1JIsZP3NyXctvgulqUvzqDJa4EL93Rq1effVV3DFmeyaXVYZ5GgdBpp40Tu112wKhjJNZXEAAltjCvVe4iB+UBdSu+3fFNACFh3Yu8nMi0K//PRkYPhb6FG7anUH3xaa0uzNudY2i3wBbIRgnbbXebLQ0GfoKWyzHyIxfIbr+rBELFP+YdgfbYR/Q/jut+3ZcaLkUJJ4yzLAZ0t5AIQUjo541nkFO4kF4pcMWQ3jO/ok3rb/w4fbTNzTug==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb37f145-9c93-4277-2025-08df5069ab29
X-MS-Exchange-CrossTenant-AuthSource: BL0PR11MB3124.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:44:48.4665
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VJEj7T8z3CczJmN54X2V/Bzi6f75FtG+lZGgkcElW2Q3kZViTjU9fnQGwKSmIcac1Yr/5kUViEPn8y8f67sfIJmL75e7bHDhjt62gjKr7YJz5e8rFOU5j9zoeU1oyuU0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6041
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX3gf8svnQ0DZY
 HUqLuvDocHVxc7q3rZpM47OzrPRtjE80VYbk4wRTBF81lm7r/oeuvE7pSxK0f3qDvUY/ZPxZe1S
 QTXXnM1ZEPiPctUTCsRWsknPgNSLF3tFkH+OhX4KuzpP5voDwPvW
X-Proofpoint-ORIG-GUID: r2hmVID_v0hfEYHSq4Uh_QOC4P4FZMki
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b1004b2 cx=c_pps
 a=/HvL1LX/IhLcM0VBVohJhQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=1VxDqnHFAAAA:8
 a=PYnjg3YJAAAA:8 a=t7CeM3EgAAAA:8 a=9qxNCY_qAAAA:8 a=cm27Pg_UAAAA:8
 a=06FcLzm9AAAA:8 a=ZxiziFM1Oe0-Uqg2egIA:9 a=aZ5uHUMKh6B-zo3GvD48:22
 a=FdTzh2GWekK77mhwV6Dw:22 a=sJPJ-8rNSBbO9Kz9N3JI:22
X-Proofpoint-GUID: r2hmVID_v0hfEYHSq4Uh_QOC4P4FZMki
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX8KQZ4ncFiwAg
 K2+JUsPj4QMwVN0paHxGKpIdgEc2KminKwl+U53MAahzVpZiRUdsA6D+8BJo3LyPv8zeID+tVBN
 fassNRpbGCPD/M5J5RfcmFpls0+XV2DA0HTtjpQjS9w8fipcMsGUdPoxRAePILk3vWDs6T6g20W
 tn2gfPIZBtYSN5Tx82aq+qED/QaaMh4oiaCE7g0f+HOH//DZaVBxcQ8G7eVYFRKBmMsmgoL03wa
 n55Wan2Mws+XgCF6IoJGfQnxD42cL+vR94CVoBB92V8C6Wb7BPt4qVmNkd8YPhXLR3KzmFCFn4l
 wqJDGaEOFC1SgL8ORor91CtJQdf+NtM0MdPCBQAfm+wQ6k5zapcwiqhodC9ZvrXWw5whzT23dw7
 IFuNKR3C+SDUpfuQYJIyqf+IHzGgL0n6HCV8iyt28bfdGuf9hlHKKtxWG/ryTqy4TDXmyEqQGlY
 WBpT6jdZ1l+wYSHsZkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0
 spamscore=0 phishscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:45:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251821
Content-Type: text/plain; charset="utf-8"

Das U-Boot with CONFIG_IP_DEFRAG=y parameter fails to clear IP
reassembly state after delivering a complete datagram. An attacker who
can deliver fragmented IP traffic can execute arbitrary code by sending
duplicated last-fragment IP packets. This issue was fixed in commit
b1aec609bb5e0d08c25c888c91935287ab4ee5fa in version 2026.07.

Upstream Patch:
[https://git.u-boot-project.org//u-boot/u-boot/-/commit/b1aec609bb5e0d08c25c888c91935287ab4ee5fa]

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2026-15390]

Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
---
 .../u-boot/files/CVE-2026-15390.patch         | 63 +++++++++++++++++++
 meta/recipes-bsp/u-boot/u-boot_2026.01.bb     |  1 +
 2 files changed, 64 insertions(+)
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2026-15390.patch

diff --git a/meta/recipes-bsp/u-boot/files/CVE-2026-15390.patch b/meta/recipes-bsp/u-boot/files/CVE-2026-15390.patch
new file mode 100644
index 0000000000..e3cc208aa4
--- /dev/null
+++ b/meta/recipes-bsp/u-boot/files/CVE-2026-15390.patch
@@ -0,0 +1,63 @@
+From b1aec609bb5e0d08c25c888c91935287ab4ee5fa Mon Sep 17 00:00:00 2001
+From: Mateusz Furdyna <mateusz.furdyna@nokia.com>
+Date: Wed, 10 Jun 2026 16:25:33 +0200
+Subject: [PATCH] net: clear IP defragmentation state after returning a
+ complete packet
+
+During the IP defragmentation process, after the reassembly is finished
+with the last packet arriving with MF=0, the reassembly state wrt.
+static counters is not cleared. In case this last arriving packet with
+MF=0 gets duplicated, payload bytes are mistakenly treated as hole data.
+
+A malicious actor who can deliver fragmented IP traffic to a U-Boot
+instance with CONFIG_IP_DEFRAG=y can corrupt memory via out-of-bound
+writes and redirect control flow into attacker-supplied payload bytes
+that already sit in `pkt_buff[]`.
+
+Publicly available AI models are able to generate a reproducer based
+on the provided information.
+
+Fix: once the assembled packet has been handed back to the caller, mark
+the reassembly state empty so that any further fragment (duplicate,
+replay, or a brand-new datagram that happens to reuse the `ip_id`) goes
+through the normal re-init path and rebuilds a clean hole list instead
+of dereferencing payload bytes as struct hole.
+
+Fixes: 5cfaa4e54d0e ("net: defragment IP packets")
+Reported-by: Mariusz Madej <mariusz.madej@nokia.com>
+Reviewed-by: Simon Glass <sjg@chromium.org>
+Acked-by: Alessandro Rubini <rubini@gnudd.com>
+Signed-off-by: Mateusz Furdyna <mateusz.furdyna@nokia.com>
+
+CVE: CVE-2026-15390
+
+Upstream-Status: Backport [https://git.u-boot-project.org//u-boot/u-boot/-/commit/b1aec609bb5e0d08c25c888c91935287ab4ee5fa]
+
+Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
+---
+ net/net.c | 9 +++++++++
+ 1 file changed, 9 insertions(+)
+
+diff --git a/net/net.c b/net/net.c
+index ae3b977781f..61c5a6ef6c4 100644
+--- a/net/net.c
++++ b/net/net.c
+@@ -1103,6 +1103,15 @@ static struct ip_udp_hdr *__net_defragment(struct ip_udp_hdr *ip, int *lenp)
+ 
+ 	*lenp = total_len + IP_HDR_SIZE;
+ 	localip->ip_len = htons(*lenp);
++
++	/*
++	 * Mark the reassembly state empty so that any further
++	 * fragment goes through the normal re-init path and
++	 * rebuilds a clean hole list
++	 */
++	total_len = 0;
++	first_hole = 0;
++
+ 	return localip;
+ }
+ 
+-- 
+GitLab
+
diff --git a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb b/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
index ca7126b485..381fcb8e7e 100644
--- a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
+++ b/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
@@ -7,6 +7,7 @@ SRC_URI += "file://CVE-2026-46728.patch \
             file://CVE-2026-29009.patch \
             file://CVE-2025-70290.patch \
             file://CVE-2025-70293.patch \
+            file://CVE-2026-15390.patch \
 "
 
 CVE_STATUS[CVE-2026-33243] = "cpe-incorrect: NVD currently maps this CVE to denx:u-boot, but that mapping is incorrect for U-Boot; the U-Boot-side FIT issue is tracked separately as CVE-2026-46728 and is fixed by the included U-Boot backport."
-- 
2.35.5


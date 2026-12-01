Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9663.1796127992503794911
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:26:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=l0gipTCX;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=67958a462f=poornima.lokesh@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ASBxK2497229
	for <openembedded-core@lists.openembedded.org>; Tue, 1 Dec 2026 04:26:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=ggX0lKi7E
	NQtSHquimFVU/cnEScZ1Qpa+RAPgjTKE+E=; b=l0gipTCXY0wvsMyvw7NeRn9g7
	cVfUUJK9FS9zL7OzRa3KMUy4rpkSSJCJwnaPdJWKpOgPOKJ0lZ3+AR539VwqooQm
	9ut0q9ZECS87k/Fx5LQbBIPkfguTo+PQyqdU0AEKnNK+PJ9K9qxa6tl2uB6tzYRb
	ylbBp8/cXW87pu5lBPXmZoPzLo550o+6rW4FlV76vvzMfgWpmhGoYaXdvrV+oZWz
	p9EQvH4PQHZNG/bMaBviaN9SUf8EHMtQPLE7eFuQZn8k699TcNkpFm3XtZrc0OTt
	dYPppm2/nW3gL91/XQXTZwdydDYquVzWhaqHVjjlab6oz8hf+x+t1i4w/KODQ==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11020080.outbound.protection.outlook.com [40.93.198.80])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhvahj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 04:26:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=puRW/NHBJqrLmOZIlaHIc4zcvgTfhHBCHNIT4q3GDFd7IWonpbu0ejrmhYVatGh8ybMwrspRdpZXEcY5lN0qYyt9u/H+37m7lsCmeHm68s28dpQTwPyH3B4WhRJZZWYLXyaH54IzhwS3fpmJZ1GobdXPS5PvRSbJcjmsETMrVcaIuFFxpuAJQU+EQ1aLNfzDutr0d2p2QN2xyV2Ip45evd7/O8LIO+KOxZcpbcFy5TrVs6UrDDWg37FwFCgNJ5tgZL3ifV7tbtd6EeKev8a9nhU/Z5oIYQnzb9ZLa0DPMedSBv3a9F1YJgBnoWF9pV9nF0Qbm4CoiPPxc5nuDJNnqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ggX0lKi7ENQtSHquimFVU/cnEScZ1Qpa+RAPgjTKE+E=;
 b=loDc8OWXy//QmX5+zBBEnd4qan0SUec9nqkYH7cehos8ZIO8zZrhZTJEsDNwMqzLUaVFjjyhmTzBztQJseaNg6bXyc/Y2nRiQaLWlVzPOGET6/AVyrQYBO1GA1vAtjVb+TUAfamr7tMZ37nbUMzr1eTXcSN189sgwMBBTd8AwtivlkJDkeqqx9bVFCV1PyZZUoiS17BOn5h7HmXaheOUxlrAgfQxT2BIYoapIz8GHMZE4FV1cz7LBBieODH+dlxVooVppoxoU6H+hNPWWqrchEjJS1ANUMZr9g0RXEjqD/AzBQMFXfdln2YvXLSbv8sjpWyaUud3RdjMGhg/8HcnfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ5PPFBBB839A03.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::84d) by LV2PR11MB813179.namprd11.prod.outlook.com
 (2603:10b6:408:416::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:26:30 +0000
Received: from SJ5PPFBBB839A03.namprd11.prod.outlook.com
 ([fe80::a244:ba7:ecb2:ca7e]) by SJ5PPFBBB839A03.namprd11.prod.outlook.com
 ([fe80::a244:ba7:ecb2:ca7e%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 12:26:30 +0000
From: Poornima Lokesh <Poornima.Lokesh@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: Poornima.Lokesh@windriver.com
Subject: [wrynose][PATCH v2] ghostscript: fix CVE-2026-39919
Date: Tue,  1 Dec 2026 17:56:06 +0530
Message-Id: <20261201122606.3868406-1-Poornima.Lokesh@windriver.com>
X-Mailer: git-send-email 2.35.5
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TY4PR01CA0113.jpnprd01.prod.outlook.com
 (2603:1096:405:378::7) To SJ5PPFBBB839A03.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::84d)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PPFBBB839A03:EE_|LV2PR11MB813179:EE_
X-MS-Office365-Filtering-Correlation-Id: 81c14af0-a24a-400a-334a-08df4fa653df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|3023799007|13003099007|56012099006|260925022911599003|260925021311599003|260925021911599003|10067099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261022115727099003|38350700014;
X-Microsoft-Antispam-Message-Info: gZim+V1yBZwwa6A2njpQ8n65Gj1qc3w1EqBtCzQvyRy61gU+f1IFRSj68jreKmRmdqz1vFKfaM3IvBymOJdQLk5DflSK6Xy46BY1suryp0n6dbsmLkf8ySV5lucEKgc+ppSyleCM3ms7iszsr2c1/CzexFn/jUrlukjugJv9f0+MnB6MvBt9UVX+fDO67SbCUR7IhXKT/NanE64vPK233f1GQkiKrVbdnOw8N/Psklvrrr3jJvmAGCuZtk0JJA8Ly6jKZpwOT/aYuJ6MHoTe/sPnIBcHHrZElwcUKmGvYRkpxX8K/kOwWQzho8SwIoEbI8n+W7IGR06cdJzITS3d5us4KtEzhZvB5wn7TmmPiiRRpuTJ+MNr5iYm1L+ZEm0wpcOp+d/pwhQ+oOVa3Z6d/TkvQV6ap1XpIQrGySS71HigDGdG+QbhCFA+4QndnldquW29mompVX0pTrmmL5xqiyqNEEVCYEjHalhV2jVoObrkweGD3BaWpvTdxEHythSfUd1lms5oGB4U4QkvwoddnluzaVg9Sw7dbA/k75oKX5ds5BTCeCwl38IfB1sNR9+riyA2xVRRKr6y5zFkVwnq1MK0xC3eVJxfp7tt37ReU3flWkXfT0WruwuIaoMmVtA1AU9hsstC3YHkWHlq7SIJbuE9zTr1uKbDyw8InaG/tYs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPFBBB839A03.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(13003099007)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022115727099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IAHqZQaNkZ5z37Ym20ql7U7ZgoajqLfMipVjxBvXY6znOuxFVCwim+KHo+sq?=
 =?us-ascii?Q?hhPLe5cCwoJyOjTTE8SWS9VN/5gb3oiSJsA00gjnXmzq743RbXjUouz09YWv?=
 =?us-ascii?Q?ia2xm+ZBbJyUamZJVyKKR3XU3RRBV7zMkz/ppSc7DrnpWdmfG6cC25v4QCzf?=
 =?us-ascii?Q?OIRUnfhNoIWJ2Zs4E9A/5KM5vfs00s3ta9qlgDG7448ghVx/DPi4pJZjrnTC?=
 =?us-ascii?Q?O3qZyEZmYOOeMlOQjhIcYapu3omNsUOWw76cfSAxWIrM8zafgqKb77bH+4e1?=
 =?us-ascii?Q?DVZ8oQbZMP46nn54RwwXqFwm0t/Z15SH01oV7FO1Jq7pzEEJi3oOzOmwvACv?=
 =?us-ascii?Q?n/xYuh14aPd/IS4Cqay/A1mMB6YhwGQKbKtHYz1DLZ7HzrJFQ9TLDnjXkMBJ?=
 =?us-ascii?Q?JLcxa9OO0GLs1zcdJF2oTBEWm6S2xcrYt6S3LbygBuok3MdqFeiGWnaE6PMw?=
 =?us-ascii?Q?6nkTmbu0VmeacRUvYazbA/1VMG50vIQPFRAv5UIIhcNYVmRKYyHuqk3IPJwm?=
 =?us-ascii?Q?KobrO0fbAJCiTKQejH9XvpdtX8ZH0UNrEH1Phzsa5Cd4cBovteH5PA/mdl2P?=
 =?us-ascii?Q?Q6PgkLN04nqVY+NT3qn/9vBzMleupDwBbnPJ2hE62Lf5UGQf5xTuhd0nJByz?=
 =?us-ascii?Q?WhhsgwtP3GGU08B9m9n++NOT6X4ZJSoyr/PhIk4WA7fGGw7trANiRv6GdmLS?=
 =?us-ascii?Q?G3HRQhz1mbg6/JLAGfZc8xT/E5NtFXYvLOlhHS7uBJrr3/h3MPqD8OKcj+Mr?=
 =?us-ascii?Q?32hyx/FMVa6M+a9OinLZM3oHnE3gVbuYx9EcR6CLcVUEJM4uxNe0LEcY7jB1?=
 =?us-ascii?Q?6E4nRbHpr9XmR65sTOAkHQbRoCmJFUOIGINhMCnQnAXE76ivDNcgVKwDo27E?=
 =?us-ascii?Q?X3YTLt1YJ7qNN8nsR+KrKQi269r0fsfLOrcD9/VXpC6GeYymrCHcG3fydoLi?=
 =?us-ascii?Q?QobsCkz6yjV3uOvu9j0Q5RMmq46kp27oLQASrLzAMHGHzgHtsfLHn7+ilkUB?=
 =?us-ascii?Q?E3LPFvbS9pIw20I1NAuR7qFzEhVjtuZ6YIuxaRPAe2Vguyds2SPDHtLfRU3y?=
 =?us-ascii?Q?vtnYR0Y69SrRbkTEXJrPlXJ9+a4pjSawdNYlyfxU7+LlhNM+jCmu5Oa5ONqH?=
 =?us-ascii?Q?eX/pHRo7/xzP4NvH1NakgONEzxoIhTS7F5LywFVQsvl2196FNADallPBP7+L?=
 =?us-ascii?Q?e9bBXW+WwRroBflLPNUlEJCVDhtSYE3+28l/I2LlxmU1yKS6YWI6NvJ6+RHr?=
 =?us-ascii?Q?oIDss0Ga1r7gvJhfcP4lMyxo1os84EuG/Fz25Tb3I+e20tKqCScIeT2ROqzZ?=
 =?us-ascii?Q?lRAmFoxDO9tGTM/ux6TohRevVMRxcv3WAmN+278Iti52aEROabNUbrAdGF51?=
 =?us-ascii?Q?gjPTb6Y39MPVjR+3THCym8amjt4AcIgM1OFHMUtOgwwX2/9mi/BKgOQZR6rA?=
 =?us-ascii?Q?BPJLnR2ZfRqk3Xylkkilf8cw6TQu3PxwrHJCXOFClVC7zwMEwMczWsdJN59/?=
 =?us-ascii?Q?YSTw46skRYw0+f4+1VciDIap399p8eWAETSOiMzhB3HAUbCL0au8Te0WfBrM?=
 =?us-ascii?Q?lNw9+9W9ud9/6kRDyqyPfnK5116U/1uiRhvcE7iBL83HoxA75rPKzGdYj0rg?=
 =?us-ascii?Q?h9gsl1GmtDlnXfO1wbR3pcw+y03WaxlzmpaPlmIzNiPFO5K6REs6fFHClOkU?=
 =?us-ascii?Q?Wbgjw3BgtfFT3mgH0o792R0ZrhHZQWwFF/FT22dc8+/JRKnq+jy07jNJPzUq?=
 =?us-ascii?Q?I47OlDLww8mtLuV6salvi3z67eiUE4w=3D?=
X-Exchange-RoutingPolicyChecked: OOJgNT5uvGHMP4m8E5n6z3i2Z+VwyffU5CBSwpVRJoHc4l2aBu7YBKrqzbGcP6fTffmNrR5a+vN56mGL26E6Qn0puUKdgJSh2u6RDCAIyU0ElgBq1IrBScNxrupDVpOQ3x1GNb+boyEg1KSZs/wWIk7Gn2VVU2nzDaJEmRzuu195vv4ngIkNRdccQt4Y1SilVPPd8HJjtXfYBz1xNvUQQD3DRZUSt32Yw3OMjff3SRo7JVi79HSTgN/5hgT1Gf77Zh542Tm8riBjySMDgQun3/vx1tmzaJ2/BSs4DXwgT4COoh/5S0oc4xbDdJnhS5ryeMUfE/BKqd5b3Gw7IMvIEw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 81c14af0-a24a-400a-334a-08df4fa653df
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPFBBB839A03.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:26:30.2919
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BhoBuczoRz2B2ErydtS5sG2rLGiWmYOdxVAGZx4q9b91J/ARdce+EZlhRHf42iUapa9Sr67x+HcsdpyGNhHAmFJXYzCSviMHKxgFMpy7p98=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB813179
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0ebcf7 cx=c_pps
 a=IqvtZjdTCxDyJ1BytLCmxg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=PYnjg3YJAAAA:8
 a=xNf9USuDAAAA:8 a=NEAV23lmAAAA:8 a=s02cFAkQAAAA:20 a=t7CeM3EgAAAA:8
 a=slZ_zXfIAAAA:8 a=fJO_H6BMAAAA:8 a=8lstWjE30z9dnATd7e4A:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=WUFrAgOMYDQKzGe6rZ6X:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: T_YzSPWcPTdcXET3EVm8XDsVhbUp3IKB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0OSBTYWx0ZWRfX9hmBGYSTnl3i
 fgerC7u9U/bAqJz3H21FXRleonSqbdXhiY0in8aLOheH5batlgBqyxjnUL4CF7utQ+XPF5KvMt7
 weCAW3BehL2VCVbtk0SWq7xKvyBS4tK/1rqgoO1hssaRtsEs8gqCU+BR9jexTdJSBzepEI+KJIu
 PqSPmZhpijyJy/o7aKcpFtyjQ2vBq9gDvYTW6FXVureKYGpPmIC3DN576ABp3MM05Vlb4dip2aM
 6JYJgPRAHw9XNNP3oD9GMxgRsYuObHZt9CY9dVXMpFkA19sN4pANNHiPbgQB2Cq86U6owfx6s2I
 UUDleLDzxq9loDNw1EIm96eR539j96YRfJzBxkq1BcBW+8+glAsNwHjXa7zXP2BJOHCr6fHuMYn
 tG5urdQ8P/wSvXvtZKkjrKZF6WsyuNPaTSRbfR8tIcUF49pB6X7a45x2puNxo2RhlmwSvJTtx+h
 7TQ5LVh/odWMR0i+PDw==
X-Proofpoint-GUID: T_YzSPWcPTdcXET3EVm8XDsVhbUp3IKB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0OSBTYWx0ZWRfX+rqo59v37YCd
 8TWPniBRhKFbLmCO/UsEJlQ5M0KgkARp/k5wv9rpU25kgncadgiG/9TvAaHHf8/ivBnXtuTYwdz
 T9bY1f7iXRAkqjgSgcJKCj+g/N8Gr49RDaMsqrF5WbDDGuc1iWUq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010049
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:26:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251731
Content-Type: text/plain; charset="utf-8"

Ghostscript before 10.08.0 contains a heap-based buffer overflow
vulnerability in the JPEG 2000 output adapter (base/sjpx_openjpeg.c)
that allows attackers to cause memory corruption by supplying a crafted
PDF containing a JPEG 2000 image with mismatched component subsampling
factors. When image components declare different subsampling values, the
non-samescale sub-byte-depth output path allocates a row buffer sized
for packed output but writes a full byte per output column regardless of
bit depth, overflowing the allocation and corrupting internal
chunk-allocator metadata to achieve code execution.

Fixed in 10.08.0, which master already has through the upgrade.

Reference:
[https://nvd.nist.gov/vuln/detail/CVE-2026-39919]
[https://security-tracker.debian.org/tracker/CVE-2026-39919]

Backport the patch to fix CVE-2026-39919
[https://github.com/ArtifexSoftware/ghostpdl/commit/8ddaa67d13daeca55aa13e9e3262172fa93b72f7]

Signed-off-by: Poornima Lokesh <Poornima.Lokesh@windriver.com>
---
 .../ghostscript/CVE-2026-39919.patch          | 77 +++++++++++++++++++
 .../ghostscript/ghostscript_10.06.0.bb        |  1 +
 2 files changed, 78 insertions(+)
 create mode 100644 meta/recipes-extended/ghostscript/ghostscript/CVE-2026-39919.patch

diff --git a/meta/recipes-extended/ghostscript/ghostscript/CVE-2026-39919.patch b/meta/recipes-extended/ghostscript/ghostscript/CVE-2026-39919.patch
new file mode 100644
index 0000000000..4b3325b7df
--- /dev/null
+++ b/meta/recipes-extended/ghostscript/ghostscript/CVE-2026-39919.patch
@@ -0,0 +1,77 @@
+From 0a8bf88e39db07b0751a58d6ec1cf992073e4dc1 Mon Sep 17 00:00:00 2001
+From: Ken Sharp <Ken.Sharp@artifex.com>
+Date: Mon, 24 Aug 2026 16:07:23 +0100
+Subject: [PATCH] OpenJPEG - Fix overreading bytes in some conditions.
+
+Bug #709666 "Heap buffer overflow in the JPEG 2000 (JPXDecode) output adapter via component subsampling mismatch (base/sjpx_openjpeg.c)"
+
+If we have more than one component, and the components are not the
+same scale factor, and the number of bits is less than 8, then we would
+run round a loop reading 'state->width' samples of data to the output.
+
+The problem, of course, is that if the BPS is less than 8, we don't
+want to read that many bytes, just that many samples.
+
+Fixed here by incrementing the sample count in the inner loop, so that
+we correctly count the number of samples.
+
+For completeness, also check the number of samples in side the inner
+loop so that we don't overread. We do need to run round the loop as
+many times as there are samples in a byte, because that pushes the
+data read so far to the left so that any unread data is at the right of
+the byte.
+
+This exposed an interesting bug in a regression file. It hits the
+same scale loop, but has bps equal to 10. This resulted in us reading
+no data in the old code, but in the new code reading way too much.
+
+Added a guard in decode_image to error out on images which have BPS
+which we don't support.
+
+The original issue was reported by Alex Thomas <alext@wordfence.com>
+of Wordfence Argus (AI).
+
+CVE: CVE-2026-39919
+ 
+Upstream-Status: Backport [https://github.com/ArtifexSoftware/ghostpdl/commit/8ddaa67d13daeca55aa13e9e3262172fa93b72f7]
+ 
+Signed-off-by: Poornima Lokesh <Poornima.Lokesh@windriver.com>
+---
+ base/sjpx_openjpeg.c | 10 +++++++---
+ 1 file changed, 7 insertions(+), 3 deletions(-)
+
+diff --git a/base/sjpx_openjpeg.c b/base/sjpx_openjpeg.c
+index 205d2fa71..2e6e90d7b 100644
+--- a/base/sjpx_openjpeg.c
++++ b/base/sjpx_openjpeg.c
+@@ -509,6 +509,9 @@ static int decode_image(stream_jpxd_state * const state)
+     if (state->bpp == 12)
+         state->bpp = 16;
+ 
++    if (state->bpp != 1 && state->bpp != 2 && state->bpp != 4 && state->bpp != 8 && state->bpp != 16)
++        return ERRC;
++
+     /* calculate  total data */
+     bps = state->bpp * state->out_numcomps;
+ 
+@@ -688,16 +691,17 @@ static int process_one_trunk(stream_jpxd_state * const state, stream_cursor_writ
+                 int ppbyte1 = 8/state->bpp;
+                 /* sampling required */
+                 /* only grayscale can have such bit-depth, also shift_bit = 0, bpp < 8 */
+-                for (i = 0; i < state->width; i++)
++                for (i = 0; i < state->width; )
+                 {
+-                    for (b=0; b<ppbyte1; b++)
++                    for (b=0; b<ppbyte1; b++, i++)
+                     {
+                         int dx = state->image->comps[compno].dx;
+                         int dy = state->image->comps[compno].dy;
+                         int w = state->image->comps[compno].w;
+                         int in_offset_scaled = (y_offset/dy * w) + i / dx;
+                         bt = bt<<state->bpp;
+-                        bt += state->image->comps[compno].data[in_offset_scaled] + state->sign_comps[compno];
++                        if (i < state->width)
++                            bt += state->image->comps[compno].data[in_offset_scaled] + state->sign_comps[compno];
+                     }
+                     *row++ = bt;
+                 }
diff --git a/meta/recipes-extended/ghostscript/ghostscript_10.06.0.bb b/meta/recipes-extended/ghostscript/ghostscript_10.06.0.bb
index 1363aa281e..4364ff8916 100644
--- a/meta/recipes-extended/ghostscript/ghostscript_10.06.0.bb
+++ b/meta/recipes-extended/ghostscript/ghostscript_10.06.0.bb
@@ -27,6 +27,7 @@ SRC_URI = "https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/downlo
            file://0001-Fix-32-bit-build.patch \
            file://out-of-tree.patch \
            file://0001-psi-ztype.c-replace-static-const-double-with-macros-.patch \
+           file://CVE-2026-39919.patch \
            "
 
 SRC_URI[sha256sum] = "5bd6da34794928cc7e616f288e32bd0be7f9a5ca2d3c206a0af2c19a4e3a318f"
-- 
2.35.5


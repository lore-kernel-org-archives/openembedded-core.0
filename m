Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5119.1796103056940474060
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 21:30:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=SPiFYQVe;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6795445c1e=omkarabaji.patil@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12JBM71631655
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:30:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=Zw1lIaFRRqLGVqhNe8tHyY51rtqBxsIrMSOmx9CsfJU=; b=SPiFYQVeHLbZ
	x0AojEPJ2Ih+9FUU8kTPB+KSiYEdyz4F82fye0bKxeJzscOtgko94pUSwkt/NDRV
	CG/K0mjxYHkZcDGkYPaVHWLQpTquzHZAfvlKD0R3IslvazPrI1obdm7R+O2JGBtf
	shT8mBebZ1+B9CxASzq9X4ndYqrzgxq5TxFM+vAmRdYcTTxYoRHAvIBfKumj9Wm0
	DNzxKO28nLvXpzM8OpEEzC73ArpWFxnse9tUIEesQDrgF6XxGJUSObhOn4zChATF
	fUgqmTKCHoCGJDPlMMEp0SdZ3zgmvBpasz4/NncLl2WBzEDs8kjsowuME8pI0Hf/
	aiVGSgdIAw==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022085.outbound.protection.outlook.com [52.101.53.85])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhumv2-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:30:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PgC4oVa/Rhim+pMB7QtU0h4LZWwLUwP8x/Vqss8mOS+Ej1B06KkCqH57DnEg24qo3a0lZI/TSL6diAKgWx787hGeZy4EQYAeQEmPDY8yAAfbtn/eJ7TlKJ28jvBXKtA2kyFO9qjmBz78E3LEUJYyjeC+GotQ7pisuKRYCakbOJJqKsOFwDNIKaXQ16yn3QcKuZdqgxNI9/5BWaWvGbieC4LxSt4jSqWdHLYFRLuQiJotNF4qVT5AT2hFWYRSMgAyRr860Yx+lKN+6WszNaRWPGJG39Zwx5IrOZbAeqQtMVufJQIA/0G2S+IyfQBhnesYkkgzhgRA/kFTuY+upGtlBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zw1lIaFRRqLGVqhNe8tHyY51rtqBxsIrMSOmx9CsfJU=;
 b=ueuEy+1HkPWfksuoDTaqDmlHIPYn+4vfLk8gp9uQ1BrMaiQlzL0JA3A5zDh3RnTLvNm+2zo4sNlS7/Lbp/Zc1R7ZL9FXZV1hfprNbrmVxzdWpRiLk4VOVqRgCDdQhuI4535X+Yh2dcdMlRJpQfODjCPs6hDeri5F1nv3M54eMxn/CepGS9mDiwfaN/R041GTLow47CEl1hTukdaUd6MZYrKcn9RCb/r7r58Tl41h1oe60DhOXRJPukGy4nHQdgbxubxSZ9VYVpC6y9oFrz97QV87hQ3nh8uRlqSTtqQQ8PKANc0sClqcJ+3EW3z52hO+KP0DbcssD2MWc3Vj60IfUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DM6PR11MB3243.namprd11.prod.outlook.com (2603:10b6:5:e::19) by
 SA3PR11MB7488.namprd11.prod.outlook.com (2603:10b6:806:313::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 05:30:54 +0000
Received: from DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1]) by DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:30:54 +0000
From: Omkar Patil <OmkarAbaji.Patil@windriver.com>
To: openembedded-core@lists.openembedded.org
Subject: [blacksail][PATCH 1/8] libconvert-asn1-perl: fix CVE-2026-126540
Date: Tue,  1 Dec 2026 11:00:24 +0530
Message-Id: <20261201053031.3542039-2-OmkarAbaji.Patil@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: bfd5f143-b5b1-4fc4-3b06-08df4f6c44b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|260925022911599003|260925021911599003|260925021311599003|5023799004|11063799006|56012099006|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|22082099003|18002099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: JRNQRyq5c4+dLxG8gJ1dLOTYm1kgL0lsvEycQd0K9i6Nemi6P1qvgHixU8TuG3oeWcJwtZT1azRb1H04ddDCS6S5Cu+y66IzKlFyDmt0qN3Hf2u5JXV3eiz0IAHDVyTou2gwQjX0mx+mKoWsdFD3FdSjGxn+YRB0PULX0KZdDF15MEyObK5ZFQOX80ovDr5Nsb5JAz9LPFgNc1Flnu9Cayu4tT1qtL+73SrOX5sCpYRBfrB7hQ/I46duoUTsB+OREu9FcF9GxBFGBX0pslAfg9UibBfp+L90Uc6O7hpJNjkIr3s1RCdBFAvyjlWO1ih5SO3f2Gtr/AOB4k/EVbz2s4VEx8YhCGACbv0ueRmvLPwLAccdDDevbjL5570VTz3zIXUYx/b6UhyK1SmQSBGVidmv4WB7NqIsFlej6m3qI9txxddi8gkfLhFNV8ddsIf6rY1HxrYt5PkMD/0Zktef3S4xtz6VBl5ck6ReLWwGKUKwc5sDzWupiFM4zlJQd3IEMhKm2UNR2vdemTZVdhsHHa4IncMRnR+BcEJnNQHQojJFxANy3JAO3Y5Dow5b2MpJf0MkLDk8HOaWvO7EuePCg0wVIfyfFVUGabI4bCaRv8Wevy7njNxe7seGfLA12gALYLx4HxndQiZhO640dRjnwzLgGoNtWt6LHcNkq3/OzQbEnV+JPdUk6bnNV/Vs4mB/myRohy/+1/4bbOHH2qCKOrKjgZj6vsfGfds7s8jow+0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB3243.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(5023799004)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GA4YsaB9BnsUGQZyrp1ch95PKDL/ZE9fw+TgfjjV9bRHo5dMtDPC90vL9aTp?=
 =?us-ascii?Q?dgcVRD7dNq/WGUUiF8OULLUqfW++rK2mKc8mMKsR2WRM3dZmQrCHLr4KHemI?=
 =?us-ascii?Q?UiBYND9XlKO7CRDSdnyqKYGgb+DFqkEuEt+wgOj38AtEtLvKfaNL26W8gkuv?=
 =?us-ascii?Q?qqbNZjbbRFHztKY3hhzPQblS/3O/ItNrZdUvWYBgq0aa36vmGdHtQcRWJtf5?=
 =?us-ascii?Q?orwfiDFaQIUNR/kXUb33u6nmxGC9a492Mp+3iANg8MRq3oMIh91mPlLRnyI1?=
 =?us-ascii?Q?bawQyIzIJ7kwP/iTHGBvcadt7AUnRP5vhGdC/X3nNfVT9JAWGDl6O54N2Tfr?=
 =?us-ascii?Q?CVg6o1WptBepniUfp0gTtPhoxtcVjLpDT4xi3YZO1p9KIkXPAF7SOYhFNyQ7?=
 =?us-ascii?Q?BtPl1djDzGbq7niNX8WQU/nunbNdmb+1X8A5+r8xVrVixT3/1Wyjt8pbV1Z4?=
 =?us-ascii?Q?O6BU+dMSpjUiBk+hub0Q1pghEYRDYQyp872kEI7KdVmbldr/Em3lDvR9LfpW?=
 =?us-ascii?Q?9etvFA2YECboVsb4hlTHWizGTzz2yPSSMrxpz0ihHtyCukwLhqQajXXHwyXc?=
 =?us-ascii?Q?4wB1kI6KGbt8GezSL7XfU58qx1BsFacAUd6luUpGxcQ8JmCZ84gWVUl9DOET?=
 =?us-ascii?Q?n/wxXXbOEbTIJYy7p97dovAnavl9AUOdgrrB4veLzIIF+5MuUb8uuyjZ0aWf?=
 =?us-ascii?Q?BPJBINf4Pd6l27QJmEiLXflEjqVFBATvAvegtI+hEitLcfROmePV+ya35kMd?=
 =?us-ascii?Q?nF4jt15e7ykzCzkjqk6aXYw+AtB/NezpQGIST3RpBCzP87lcA+jxecFklQgO?=
 =?us-ascii?Q?RlPIVJsKQbl6vqAUsvZZjFs5idAUE5+VGWcEwHXrV2QPZmxvLQ5yyi4VazWb?=
 =?us-ascii?Q?2D4oa3uKBGBfLEMenesUqbIjLvUmT0vVsSsZdmTjjIPcFUL3oAo8AHZV/XfV?=
 =?us-ascii?Q?C6/46iRIAa/4SouCrnDgU0oOsun1mcLPMvaMRqSjZ1SgB9REcAPuaZ5Ygvdc?=
 =?us-ascii?Q?p8aPLL4R/z/bw6ZVVIV793h/gcmuG0317hepbgzBJ6mRH2Vw8f1DEfRdgz8m?=
 =?us-ascii?Q?0g5O+5igg70VZY3KHDNnO8M56hqxJ4P5/B3GHc2DJRp7cCJqX48IHk42ZY+z?=
 =?us-ascii?Q?a45MNR0+A9UfZuXQm6f+BxVpaUwRxaUh5LXf7iPrWzTAPrAQRclxlFB3lSY8?=
 =?us-ascii?Q?VOPU2+QLvZKOZ7rRVgdut13477tVu2qpaq/5HfaoHmKFaTrhpXO7aGFdmfvN?=
 =?us-ascii?Q?a6o8fle48Amp0Msj5x9jpKH26y3u76OHP8cvmRpcx9FhNvgsEqHAWcB5CuVe?=
 =?us-ascii?Q?ktvsurmPMGnRw3ZOe8axqilwaIW+zNpMxRdCJY7gJI2Q6Ap7ZY76l9XTZTJ0?=
 =?us-ascii?Q?s7/7sWe4D7JvJ/bqLmeTjrh2GNOasivvPg7gXIHs8ZBrAhHoy5emcdz7VDzi?=
 =?us-ascii?Q?82eN7sBs7eycYWv5mCEda/e9DLRett1j8axAkFgBTPsm8GT7PsHdKi1aStjv?=
 =?us-ascii?Q?5rpPEQoNjv5/VFw0KMdrAHApMxIZYFhoYNOIO+DAI7YupR8hYm7qGOH+tSij?=
 =?us-ascii?Q?yM/THOagjM86iZQBWdgW7k8AcCM+GOAhkCBxMJnSOKPgLAlXjdxycgOKiQ3D?=
 =?us-ascii?Q?tVSu21ekXH1SybzZ6ElCeX6UT3sbFqbiNgTg/KYONVLsBDH0ZNaAzOWpBxrO?=
 =?us-ascii?Q?VafO3QA3E+XkQlzpr5jsqjURb+TaTm/nlUUiYsKmBmYrW2+X7+gYIMXoBgHF?=
 =?us-ascii?Q?rlowgDDg7ssl6wzi6qzdRcnRCvkBsSE=3D?=
X-Exchange-RoutingPolicyChecked: S9/P0p2SQvYWhBiNR6qptdE6luPcqWMVxb+sP5/RXE2yYhl7d40qquHpiFPcDJo7N3WFcRx2+i1gONabXsK54tx056JOX2rNtCgjCw2nmFtm9av/JNRYYp3iA6GZd4gT+n1RnGef9eQgmqVSClmz6CsOdXjeRMWmOmlNkMWjHoJEWMB/M1dFKPm+aY4foP5BGM/oQpcGV2MSs5IvlAmi77ChCrkvjquAJwo/Nzj1BJ0/gRDDCy/U8PpBQjLy7qJNhlSn256K5+tkzkw1IBNJRM543HgadjNsrENCWXMOybbn9jrOwa6xNhz5vQ6tBvop/v7GmeRqpXtQViMGIjt2OQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfd5f143-b5b1-4fc4-3b06-08df4f6c44b5
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3243.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:30:54.0004
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iX+fB5XCjQHipL50+RfU2EkNiQwrx564HCyvR+6L8bzwZG79gxpPd3Ygk6/Lrp68eUU4dMOn73o+Lmnl+wEtx+j6Jx+2iRJh50osTY1mZAk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7488
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0e5b90 cx=c_pps
 a=jgSDuZMfJWq5ef40Xplyjg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=PYnjg3YJAAAA:8
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=pGLkceISAAAA:8 a=SM-Wd2BG5h-KDB35ZrgA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: rExLlZwXibAQWN_9hoB12Q2U1MO0hwHM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfXwDGXLQyOuzlX
 AyEwxhl3Km2/W9pusAbpnh4dDdoZuwghKUqlmF+2YPmHv5TmDlvwImp85LnMXVFNVD+wBu87iHS
 xvxNBcBczyoEoy7w0667N7fE0Qhzsuzw+Ahtgl1rGCNuAW7HqSR2DSKdYtOqHu//JMva0bz5hto
 fpQe5gAkrAXxvzWQbt3+yJlk+3XkoPV+XrZ4ubhJOXq5ekyCeUhHQxcYH9Cg7Nx372WAMVT9ZkP
 q4QbMTQe29VZbhZ+UY7C+YrsSooExluGwfeJJTJxDlI/tc6XBn4Y5563nec2zY7OGjik2ujSvuY
 RbJ9o+AADOV7y5fuz+BDUZ+UUGSUbNWbOBNvfkuQfCt1sTi8DTdMDHmVREt4Z78G1X0IDqnTV6b
 kMwgI/iY1CEhLNP/OtMZCpL1rFHDa4DYluBUHnlp/PLmKsqLjFM/dXXubrttOvWQAChZrTZVNlC
 pQsT0G2FQC3ZBKuLahw==
X-Proofpoint-GUID: rExLlZwXibAQWN_9hoB12Q2U1MO0hwHM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX2ITr2wDV205j
 sgyc7C5m85+hnZdVI1FjWJx6kJzDQdyn1uLrARR8zoHDiiqjaSMS84V2lCnK38CdLfJBhhct1BJ
 AHdxL7c4CtMG0s1PDqsXZlzDo4Vx34iTJTc6dCXvfzeQw+N0msVf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010021
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 05:31:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251667
Content-Type: text/plain; charset="utf-8"

Convert::ASN1 versions before 0.37 for Perl allow CPU exhaustion
via quadratic bigint loop in os2ip. Every INTEGER or ENUMERATED
longer than four content octets reaches os2ip, which iterates over
each content octet with $result = ($result * 256) + $octet. Each
multiplication operates on a bigint that grows by one octet per step,
so decoding an n-octet value takes O(n^2) bigint work. Nothing limits
content length before this loop runs. An attacker who controls the
decoded data can exhaust CPU with a single oversized INTEGER or ENUMERATED
value.

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2026-126540]

Upstream patch:
[https://github.com/cpan-authors/perl-Convert-ASN1/commit/49b362c527e0af05fca9be1e97e4a340d95afa75]

Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
---
 .../CVE-2026-126540.patch                     | 147 ++++++++++++++++++
 .../perl/libconvert-asn1-perl_0.34.bb         |   4 +-
 2 files changed, 150 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126540.patch

diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126540.patch b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126540.patch
new file mode 100644
index 0000000000..e50a3444c3
--- /dev/null
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126540.patch
@@ -0,0 +1,147 @@
+From d8b5b05682280773040e53adc005d15b977b46a1 Mon Sep 17 00:00:00 2001
+From: Timothy Legge <timlegge@gmail.com>
+Date: Wed, 11 Nov 2026 00:40:45 +0000
+Subject: [PATCH 1/8] Fix CVE-2026-126540: cap INTEGER byte length to prevent
+ quadratic decode cost
+
+Add a max_int_len decode option that limits the number of content bytes
+accepted for any INTEGER or ENUMERATED value requiring big-integer handling
+(> 4 bytes / 32 bits). The default cap of 1025 bytes accommodates RSA-8192
+moduli (8192 bits + 1 leading sign byte) while blocking larger inputs.
+Set to 0 to disable; negative values are rejected as a hard error.
+
+  $asn->configure(decode => { max_int_len => 4096 });   # allow up to 32767-bit
+  $asn->configure(decode => { max_int_len => 0    });   # no limit (not recommended)
+
+CVE: CVE-2026-126540
+Upstream-Status: Backport [https://github.com/cpan-authors/perl-Convert-ASN1/commit/49b362c527e0af05fca9be1e97e4a340d95afa75]
+Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
+---
+ lib/Convert/ASN1.pod        | 12 +++++++
+ lib/Convert/ASN1/_decode.pm |  8 ++++-
+ t/20integer_max_len.t       | 71 +++++++++++++++++++++++++++++++++++++
+ 3 files changed, 90 insertions(+), 1 deletion(-)
+ create mode 100644 t/20integer_max_len.t
+
+diff --git a/lib/Convert/ASN1.pod b/lib/Convert/ASN1.pod
+index 746b538..4eb4a5d 100644
+--- a/lib/Convert/ASN1.pod
++++ b/lib/Convert/ASN1.pod
+@@ -158,6 +158,18 @@ than 32 bits), they will be decoded into big integer objects. This option
+ controls the big integer class into which the objects will be blessed.
+ The default is to use Math::BigInt.
+ 
++=item max_int_len
++
++Maximum number of content bytes accepted for an INTEGER or ENUMERATED element
++greater than 32 bits before decoding is aborted with an error. Prevents a
++remote peer from causing quadratic CPU usage by sending a very large integer
++value. Defaults to C<1025> (enough for an RSA-8192 modulus, which requires a
++leading sign byte). Set to C<0> to disable the limit; negative values are
++rejected as invalid.
++
++  $asn->configure(decode => { max_int_len => 4096 });   # allow up to 32768-bit
++  $asn->configure(decode => { max_int_len => 0    });   # no limit (not recommended)
++
+ =item null
+ 
+ The value to decode ASN.1 NULL types into.
+diff --git a/lib/Convert/ASN1/_decode.pm b/lib/Convert/ASN1/_decode.pm
+index 766a3d6..3d10bb3 100644
+--- a/lib/Convert/ASN1/_decode.pm
++++ b/lib/Convert/ASN1/_decode.pm
+@@ -281,7 +281,13 @@ sub _dec_integer {
+   my $buf = substr($_[4],$_[5],$_[6]);
+   my $tmp = unpack("C",$buf) & 0x80 ? pack("C",255) : pack("C",0);
+   if ($_[6] > 4) {
+-      $_[3] = os2ip($buf, $_[0]->{decode_bigint} || 'Math::BigInt');
++      my $max = ($_[0] && exists $_[0]->{decode_max_int_len})
++                  ? $_[0]->{decode_max_int_len}
++                  : 1025;
++      die "decode: max_int_len must not be negative\n" if $max < 0;
++      die "INTEGER too large (length $_[6] exceeds max_int_len $max)\n"
++          if $max && $_[6] > $max;
++      $_[3] = os2ip($buf, ($_[0] && $_[0]->{decode_bigint}) || 'Math::BigInt');
+   } else {
+       # N unpacks an unsigned value
+       $_[3] = unpack("l",pack("l",unpack("N", $tmp x (4-$_[6]) . $buf)));
+diff --git a/t/20integer_max_len.t b/t/20integer_max_len.t
+new file mode 100644
+index 0000000..06221ac
+--- /dev/null
++++ b/t/20integer_max_len.t
+@@ -0,0 +1,71 @@
++#!/usr/bin/perl
++# Tests for the max_int_len cap on INTEGER decode (F1 fix).
++
++use strict;
++use warnings;
++use lib 'lib';
++use Convert::ASN1 qw(asn_encode_length);
++BEGIN { require './t/funcs.pl' }
++
++print "1..11\n";
++
++# Build a minimal BER-encoded INTEGER from raw content bytes.
++sub make_integer {
++    my $content = shift;
++    return pack("C", 0x02) . asn_encode_length(length $content) . $content;
++}
++
++my ($asn, $ret, $ok);
++
++# --- schema used for all decode tests ---
++btest 1, $asn = Convert::ASN1->new or warn $asn->error;
++btest 2, $asn->prepare('n INTEGER') or warn $asn->error;
++
++# --- 3: a 5-byte INTEGER (> 4 bytes) passes the default 1024-byte cap ---
++$asn->configure(decode => { bigint => 'Math::BigInt' });
++my $five = make_integer("\x00" x 4 . "\x05");
++btest 3, $ret = $asn->decode($five) or warn $asn->error;
++
++# --- 4: a 1025-byte INTEGER is rejected by the default 1024-byte cap ---
++my $big = make_integer("\x00" x 1025);
++$asn->configure(decode => { bigint => 'Math::BigInt', max_int_len => 1024 });
++btest 4, !defined($asn->decode($big))
++    or print "# expected decode to fail on oversized INTEGER\n";
++
++# --- 5: the error message mentions max_int_len ---
++$asn->decode($big);
++btest 5, (defined $asn->error && $asn->error =~ /max_int_len/);
++
++# --- 6: exactly 1024 bytes is accepted by the default cap ---
++my $exact = make_integer("\x01" . "\x00" x 1023);
++btest 6, defined($asn->decode($exact)) or warn $asn->error;
++
++# --- 7: raising the cap to 2048 allows a 1025-byte INTEGER ---
++my $asn2 = Convert::ASN1->new;
++$asn2->prepare('n INTEGER');
++$asn2->configure(decode => { bigint => 'Math::BigInt', max_int_len => 2048 });
++btest 7, defined($asn2->decode($big)) or warn $asn2->error;
++
++# --- 8: setting max_int_len => 0 disables the cap entirely ---
++my $asn3 = Convert::ASN1->new;
++$asn3->prepare('n INTEGER');
++$asn3->configure(decode => { bigint => 'Math::BigInt', max_int_len => 0 });
++my $big2 = make_integer("\x01" . "\x00" x 1500);
++btest 8, defined($asn3->decode($big2)) or warn $asn3->error;
++
++# --- 9: cap of 10 rejects an 11-byte INTEGER ---
++my $asn4 = Convert::ASN1->new;
++$asn4->prepare('n INTEGER');
++$asn4->configure(decode => { bigint => 'Math::BigInt', max_int_len => 10 });
++my $eleven = make_integer("\x00" x 11);
++btest 9, !defined($asn4->decode($eleven));
++
++# --- 10: cap of 10 passes a 4-byte INTEGER (small native path, no os2ip) ---
++my $four = make_integer(pack "N", 0x7fffffff);
++btest 10, defined($asn4->decode($four)) or warn $asn4->error;
++
++# --- 11: negative max_int_len is a hard error ---
++my $asn5 = Convert::ASN1->new;
++$asn5->prepare('n INTEGER');
++$asn5->configure(decode => { bigint => 'Math::BigInt', max_int_len => -1 });
++btest 11, !defined($asn5->decode($five)) && ($asn5->error || '') =~ /max_int_len must not be negative/;
+-- 
+2.40.0
+
diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
index 88f22fff37..f2745f95f4 100644
--- a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
@@ -5,7 +5,9 @@ DESCRIPTION = "Convert::ASN1 is a perl library for encoding/decoding data using
 LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM = "file://README.md;beginline=91;endline=97;md5=ceff7fd286eb6d8e8e0d3d23e096a63f"
 
-SRC_URI = "${CPAN_MIRROR}/authors/id/T/TI/TIMLEGGE/Convert-ASN1-${PV}.tar.gz"
+SRC_URI = "${CPAN_MIRROR}/authors/id/T/TI/TIMLEGGE/Convert-ASN1-${PV}.tar.gz \
+	   file://CVE-2026-126540.patch \
+	   "
 
 SRC_URI[sha256sum] = "a628d7c9d390568fb76359975fa03f626ce57f10dc17980e8e3587d7713e4ee7"
 
-- 
2.40.0


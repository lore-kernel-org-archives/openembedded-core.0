Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5125.1796103063013799768
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 21:31:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=AEudAdQb;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6795445c1e=omkarabaji.patil@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12J5qn1631591
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:31:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=eFXiXbfJf0KdPK7Azc/GFi8LyYDrGh8CTg49d6/xkKo=; b=AEudAdQbiDzD
	aPGuGLsdx6QUEyPjWg67EZazYyNLfcvtyL/cHhtqUWi4EXrqghnV4wONnKyoUzZe
	ylgRc/TrD8OOYkIv2x9XfZh411jqb34kL4q5kQgtZcHBRO4Pmyy4h1Cq6KyN1ZOo
	h0cHnTiqJpw3p52PSqPS057w/T7aHWVg8UmRkXef94biuvptUYqt/kDarGoac7cE
	Mn8j+IVXTB7EiFVbWoa57nQ4OIfdyVM1egFQkkl635iPob8y6q5RO74cvgDwdZAU
	MpsgPD2yYwIwGyUe29kw0ealw0dbipRKl384Y9f2M8/02eGfJsdaqI6+haNED0Wt
	uyLYNeF2PQ==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022081.outbound.protection.outlook.com [52.101.53.81])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhumvg-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:31:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y8VkO/ZsWff7fTsHcyuEFUvJUSKPyuDItJpqZ6BctC30xrl4CVkS9jmmZ/ykZlaVksqUkILxD4l12yQ80HGx7tOXqKk8Gn70AgQl1uiINFHE89nK8y9+Mz718kPXufQ93ZvdqSbNm6byzuynPWWfAbgElXeKoSqO1Of2EgovVfcHsDS2IH6YgmiJJhfWeFvGN51jtqjey4WMihpxcUUsbD0iMR9fgTlsRctYlynW5XrLOuDFDk6qu5wwbNwwchuL9fhIAoOFGDxEOoQOPDtIcOYOM30wtR7/mpv0UzOXNtiPuWBQesBS+hkrMAVM8DhDPKZ04wqkxZHlLA0JyFFNvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eFXiXbfJf0KdPK7Azc/GFi8LyYDrGh8CTg49d6/xkKo=;
 b=NyLiAzBx1aG9V0DVWcNANEAzZGCbOo4EpECFTAbbSX0ZyAtwe0LUw6BEz+5xPZ57bRhX4OxX+ZvHtb/1zzGXOVhdp3N9JNtSP7TukRaRm0VzagXs2H/oW1QSC/T/So3moX8omVMDaAfpEeeTE/fcKxpy9RyrvpoGLXKFJRNbM1clHLb4OFRcuXvM8lzbnz5PlHuOgz5L8XL5NeH1W7PenVsvw47LeSbscWDUci81itMYKTNPZPjDjc2CiwCrpOovtZv6tGb34p4EZ6yeqFCXayOd/lKwgUQVcf8o2KeuYMawTmTCCOvgFokCOHTsFJmVe7rNEK5zl2LmVCvbUQKGJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DM6PR11MB3243.namprd11.prod.outlook.com (2603:10b6:5:e::19) by
 SA3PR11MB7488.namprd11.prod.outlook.com (2603:10b6:806:313::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 05:30:59 +0000
Received: from DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1]) by DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:30:58 +0000
From: Omkar Patil <OmkarAbaji.Patil@windriver.com>
To: openembedded-core@lists.openembedded.org
Subject: [blacksail][PATCH 4/8] libconvert-asn1-perl: fix CVE-2026-126682
Date: Tue,  1 Dec 2026 11:00:27 +0530
Message-Id: <20261201053031.3542039-5-OmkarAbaji.Patil@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2ee935b9-8e1f-4b7c-ded7-08df4f6c4778
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|260925022911599003|260925021911599003|260925021311599003|11063799006|56012099006|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: x+vPOhXE0PMLzLLbhPP5eyv09723BPn6z3kNRhPVY0eomoP2dUWTCM1iErYJL4RV3ln8LWfwPDM0/RMdi5dCGHACsBWkJEUA2Ru5Bq+/mOKEJaZNygVBVNBpn0STQQRbf+NrvoVpNyiAMQyxULoSVhZDwB+WcpdPmeOENiD1dYfA+ycextBa1ODv1nQaafe/eVwCuRZPx5it6EcSb4bXcUQjcp32B8zAIbkrdgiaSbsMkBO2jVIm6j/v30GNCmQM+jLXmSgnToRtJBKuLo2cx6qHrMTiQStMBYDb/6wOAIaIpFHgtzD7yl9wnL5UYngGbdVhZz92dZjMLbkfOj7CieYp9ol3V+XMZfs/G7imricl4FbtmM3bCmYaBUf0Z6dHR7Mw0fbK3hvcnoss/WE/Fk/WAo7Z5MjpaN9kiWkeyxWwxVT2vL1phO9y61aJAyQk2DWm9iEzNlVp4yiYOvj90hET6n1LlpCS8gDURNyyOCOAv+1Qh8mRB5/aBaJoIWkqoas3CM0vpBtwYVAPbkuktqt+FIR2Ag6CEyZivLf5l0jz+k0Ei+CXSGPl+MZbMB2G81PJClB/P1F7ICaFVKd531JfQfIqpu6WtzXVxArzVskFzKDy2vqxgmx/vwgWdI7zDgbrlRpoHORgohXSc0qcOfa0FbzwLCKXeKNAnTDQq8tsr+7jc0mUyoXyqAwiYULSnv8GymVx8Hw0VgKGDJGrLe6IMARyh54hLjNHB8oydyY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB3243.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?18DTj1S0F1LoGCIQxl30fQvCa9LFIo0oiH5h4oxC2XV7RduQpi5v2tGZJlrA?=
 =?us-ascii?Q?5dNmgqWV45jUiIgCbokFM5GNTmUYVvRoqq41F3hLZXaT6KnvYRq3kblAhmpD?=
 =?us-ascii?Q?4zjdngmMMk2V9G6HyXtQ36CzNCEBaO2+hgoloo5QQ3v1pumvETIc/3vO3j9i?=
 =?us-ascii?Q?hQpKuU42JBogJt86AmX6RGXOx03z5BbrOxm0bbl5RsdPw8SpKOZUW6MMhStL?=
 =?us-ascii?Q?ZWxF8Iob01R7sDMPpI+8VVEn5AjLnBWN1wJjRTrdaLYkJmThzC87T6MfpTNU?=
 =?us-ascii?Q?aXm+9KEw/tSPzFzAjXvLf7lCuXwlHSokvvrT+XbYIz7tJdSua6o59Zg5zJPf?=
 =?us-ascii?Q?/Fp7qyxs5oCh8qklZ7rn5QCeSr/SVU9f3XsEaskg2ka0PujpoHIYOcH+Mwmo?=
 =?us-ascii?Q?WDiIdfnIkkjxXjvvM13zdPn/ehl/Ym+1VwwxFkZrcjZr1xhxCUQOfHXx2f+0?=
 =?us-ascii?Q?enwPpSwTyw8zG17tZIho80dWmV0MCqPikbOdeUpXpGYgVjDMGduahCCIfzdD?=
 =?us-ascii?Q?mz/8nMt3NEsJsemAbUeW3LnMi5PAhM5wv+X+hotZcLLCzYXiGZLucFaznynS?=
 =?us-ascii?Q?E288qttGhTp7zUXmGBRjdUfl52szfrqyEbW1YhpIh3CY1jKLMSUv9oqlE8DF?=
 =?us-ascii?Q?GVtxcWkXX3teBRooYVIcgL9gtRSoc+BU23E0mrHZrMyfqt7adfKZGVTwu4F9?=
 =?us-ascii?Q?QzDJc7IG+RVlc27KOHczpIwdI3+hGJB+MCH7DO3RMx2qK/AHgPhjW2SZuPCC?=
 =?us-ascii?Q?2JmLvFYHtyC9mUt6NKFOK2x6FTdyZEcmM5FpApRLm+43b/e+K6LbAyioB+eD?=
 =?us-ascii?Q?KPp9NpF34RwNccqdhnNIWn9H6O2utcqzqKHEr1JOkJKavaA31dZjd05iStO+?=
 =?us-ascii?Q?CgyZi+5CHrPXcqlndhUtIPuyI9Q2T3vY9umcH2Zw2tOlGuTdLtpxcB+kfxgQ?=
 =?us-ascii?Q?vi/tGKW1u295kuoR9Drp/sXDR7HakhmKd/pLLgNAHY+glsZ0FWNFT4zvRe23?=
 =?us-ascii?Q?MUFwhiz3bngNYZFcB5sJl/ePcJqC+C4JOe8Z6WpY44OwBUbkVE9CYsmS+mb1?=
 =?us-ascii?Q?dAX6CMqrs597r4OFfEJ4yRm4Lp0PtlCZGx9slnIkQxVK5dsiABPbbNrcdvGR?=
 =?us-ascii?Q?R6ouwta79YSbnwbReWVvz4nbR7M9q2iqlLFQLedAbTLjzZRTsIEgoqLB/p0l?=
 =?us-ascii?Q?pkvK8b3WLg7RoKkgzVTLVWaSkPJrvl2tfWXznqQu4sQGrM12misbHDeCIxa2?=
 =?us-ascii?Q?5rcwzU3HRtwLlZRvXKfYNb/mwtOpPySBERRNCMqhkMPjI704IWnThdSHmQfG?=
 =?us-ascii?Q?PlGHPKQm/mKiJIBG0eFO4T9gBHXDvhl9m4IuNUdsaHqvqMwNYkhfScQ01TwV?=
 =?us-ascii?Q?bEeXVUYmf1+n1GZ76/SqSHWt4xMCyZRdTC7tHskQ3/t89ve58+RpfRlv1Hkj?=
 =?us-ascii?Q?cC57Z39luavUDFRQk+T/fUTr/LSMNqBA4LOuWqVeqk4/LbCsAMpSYVIkM8Jq?=
 =?us-ascii?Q?KPJabC/WvIZqK9JWn8aWNEUKgrY5I5Vrtfvg4AxnYqAv4zzipP5ZYeBN5ReS?=
 =?us-ascii?Q?2/nNrHKqi2B6COgnuopVvcJ2eDk3EeUWsyn+G0oS+qO7meUW3bV1E1w1yaDD?=
 =?us-ascii?Q?+rWpovQG4fjrk2tgEYcTO8qQFqNQosyk8/VhluIcMK1zqeJrhZ76Rzxxl6sU?=
 =?us-ascii?Q?7cEcpbvU4mVf8F1syXOqeM12ujooViyW+MJ09SoBHssRJd1g3znkeD/8Q3mQ?=
 =?us-ascii?Q?XxpM1vBzj/1hK9dmo2sM3mB5zxSK3Rg=3D?=
X-Exchange-RoutingPolicyChecked: dp7htOMoApUHZpWuGkogZ2/3yxQ7bBj4+iLpIf6k/P+7FYkun2px11OveymgPwQdzxZKR6vz+tmwIX03kX2PipELT/5V8gTv1ewxuv/1S55IjFy7pSwfc+sE7z8+AvrveCLfVkXOE7wS8fjXmS7t6rW11MznHqdPZuaZpE+/0TEQm1DYqxDizGfDvi6e0zxlYY7eU8jIB45e3UQJYioByq8yp8pqm0c6NirPEKCGHSvI9P4SGuqno79Q6xBiArLAmqfIWjQDmYwlOCEr1OMevXN93AIZzTTT+enJsWpVqsS9Bs4qn8I5AzYse5wBu/LYX2e/27vTxMU0FddWi4AFfA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ee935b9-8e1f-4b7c-ded7-08df4f6c4778
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3243.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:30:58.8151
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ooIYsE+/GtIVvjO1hgqTFpM5NsB+bL+JMrQ7nR4rsZYPZWM5UwXPFExDuxNiZzpdDCG2qYQeG5k0ZBC3YKL7xB4UpRTO0DKnGZdBsdq3JDY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7488
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0e5b96 cx=c_pps
 a=MVTdNaybHAW3nHwJGrV5wQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=PYnjg3YJAAAA:8
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=pGLkceISAAAA:8 a=4kGSsMWPG3EPgkU54KgA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: r742b0IP35yU6oxepBJH3eIEXw0rAJUm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX7SWEzdRgDE88
 Ag+myu4G47byIymPdtxXOt5TACui95FPPBB61qz84uBDGZjPfe5pZLLGwNy4EnwPzBmWdkIOMIU
 09c4S0AJoxNMCoPQ0fs0xcC603YlGEDrbQB4fHrH/nPGECIZ+X/46ql1Gx/t/cJNcIYKjiFdbL5
 jpGQrWPybtOiDLZDhNlnVSlu/GqDoqfCac/V5f9DbRnK9LM2mvhTrvVDKbZElLhVeOjphAQbSnZ
 zT1kxjNAf4vWzARfUGwu4pv8DA/9GNqTWwvJChtKvpUmVkmogExcUNMJnI8YOX+LHgjm5uKHhQ0
 kHJrgkumAQe1IyaVOianSs0o8OmWJOj5g+TCuDu7p17xHnm/Xu7+gmYvDj0VlOpJfnvoFnnsz1l
 aSRZSVLnHL83SyGvoRpYkauSo5hmXkYMFJA1vRC9bCmDWr/gPaaYQXaUN5wVzZdd+oZFORmLPhd
 uJWshDHuOYT8sF699AA==
X-Proofpoint-GUID: r742b0IP35yU6oxepBJH3eIEXw0rAJUm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX01mvDe+HNy9z
 B1FSu/njIzQVi4L6bDJtHXnhECerJcUicvnty6oOxcLLV9UeP8R7IN+QcqL5xanlVJZfOMRYdvV
 dWErrgHufeDLvjQLr+4mSvlhV3ieXnv4WgHNWsX5uS05+wktQqZ3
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251670
Content-Type: text/plain; charset="utf-8"

Convert::ASN1 versions before 0.37 contain a flaw in INTEGER
encoding that can lead to CPU exhaustion (DoS). A crafted
exponent-notation value (for example, "1e8000") can trigger
expensive Math::BigInt processing, causing excessive CPU usage
during ASN.1 INTEGER encoding

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2026-126682]

Upstream patch:
[https://github.com/cpan-authors/perl-Convert-ASN1/commit/f259213110a90f38cfd1c7e7ff6789178ce9105f]

Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
---
 .../CVE-2026-126682.patch                     | 204 ++++++++++++++++++
 .../perl/libconvert-asn1-perl_0.34.bb         |   1 +
 2 files changed, 205 insertions(+)
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126682.patch

diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126682.patch b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126682.patch
new file mode 100644
index 0000000000..984fbad351
--- /dev/null
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126682.patch
@@ -0,0 +1,204 @@
+From 48ab5bee001fd6f4f03a3830c4e47496fbc00696 Mon Sep 17 00:00:00 2001
+From: Timothy Legge <timlegge@gmail.com>
+Date: Wed, 11 Nov 2026 14:26:12 +0000
+Subject: [PATCH] Fix CVE-2026-126682: cap INTEGER size on encode to
+ prevent quadratic cost
+
+Add a max_int_len encode option (default 1025 bytes, matching the decode
+limit) to reject oversized INTEGER/ENUMERATED values before they reach the
+bigint conversion loop. Exponent-form strings are sized from their exponent,
+so a short value like "1e100000000" is rejected before the bigint class
+expands it. Non-integer values now fail with "INTEGER value is not an
+integer" instead of a pack error. Document the option in the pod and add
+tests.
+
+  $asn->configure(encode => { max_int_len => 4096 });   # allow up to 32767-bit
+  $asn->configure(encode => { max_int_len => 0    });   # no limit (not recommended)
+
+CVE: CVE-2026-126682
+Upstream-Status: Backport [https://github.com/cpan-authors/perl-Convert-ASN1/commit/f259213110a90f38cfd1c7e7ff6789178ce9105f]
+Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
+---
+ lib/Convert/ASN1.pm         |  2 +
+ lib/Convert/ASN1.pod        | 15 +++++++
+ lib/Convert/ASN1/_encode.pm | 27 +++++++++++-
+ t/24enc_integer_validate.t  | 83 +++++++++++++++++++++++++++++++++++++
+ 4 files changed, 126 insertions(+), 1 deletion(-)
+ create mode 100644 t/24enc_integer_validate.t
+
+diff --git a/lib/Convert/ASN1.pm b/lib/Convert/ASN1.pm
+index 65b8f7d..2db922d 100644
+--- a/lib/Convert/ASN1.pm
++++ b/lib/Convert/ASN1.pm
+@@ -372,6 +372,8 @@ sub i2osp {
+     my($num, $biclass) = @_;
+     eval "use $biclass";
+     $num = $biclass->new($num);
++    die "INTEGER value is not an integer\n"
++        if $num->can('is_nan') && $num->is_nan;
+     my $neg = $num < 0
+       and $num = abs($num+1);
+     my $base = $biclass->new(256);
+diff --git a/lib/Convert/ASN1.pod b/lib/Convert/ASN1.pod
+index 80fea5a..8acc9ba 100644
+--- a/lib/Convert/ASN1.pod
++++ b/lib/Convert/ASN1.pod
+@@ -126,6 +126,21 @@ converted into a big integer object. This option controls the big
+ integer class into which the objects will be blessed. The default
+ is to use Math::BigInt
+ 
++=item max_int_len
++
++Maximum number of content bytes permitted for an INTEGER or ENUMERATED value
++greater than 32 bits before encoding is aborted with an error. Prevents
++application code that forwards an untrusted integer (such as a search
++size-limit or paged-results count) from triggering quadratic CPU usage in the
++bigint conversion loop. Defaults to C<1025> (enough for an RSA-8192 modulus,
++which requires a leading sign byte). Set to C<0> to disable the limit; negative
++values are rejected as invalid. The check is applied to the final
++two's-complement byte count, consistent with the decode-side C<max_int_len>
++limit.
++
++  $asn->configure(encode => { max_int_len => 4096 });   # allow up to 32767-bit
++  $asn->configure(encode => { max_int_len => 0    });   # no limit (not recommended)
++
+ =back
+ 
+ Decode options
+diff --git a/lib/Convert/ASN1/_encode.pm b/lib/Convert/ASN1/_encode.pm
+index e9e0bb4..44852ed 100644
+--- a/lib/Convert/ASN1/_encode.pm
++++ b/lib/Convert/ASN1/_encode.pm
+@@ -6,6 +6,7 @@ package Convert::ASN1;
+ $Convert::ASN1::VERSION = '0.34';
+ use strict;
+ use warnings;
++use Scalar::Util 'blessed';
+ 
+ BEGIN {
+   unless (CHECK_UTF8) {
+@@ -86,10 +87,34 @@ sub _enc_integer {
+ # 0      1    2       3     4     5      6
+ # $optn, $op, $stash, $var, $buf, $loop, $path
+   if (abs($_[3]) >= 2**31) {
+-    my $os = i2osp($_[3], ref($_[3]) || $_[0]->{encode_bigint} || 'Math::BigInt');
++    my $biclass = $_[0]->{encode_bigint} || 'Math::BigInt';
++    my $digits;
++    if (blessed($_[3]) && $_[3]->isa($biclass)) {
++        ($digits = "$_[3]") =~ s/^[+-]//;
++        $digits = length $digits;
++    }
++    # size exponent-form strings before the bigint class expands them
++    elsif ("$_[3]" =~ /\A\s*[+-]?0*(\d*)(?:\.(\d*))?(?:[eE]([+-]?\d+))?\s*\z/
++           && (length($1) || (defined($2) && length($2)))) {
++        $digits = length($1) + ($3 || 0);
++    }
++    else {
++        die "INTEGER value is not an integer\n";
++    }
++    my $max = exists $_[0]->{encode_max_int_len}
++                ? $_[0]->{encode_max_int_len}
++                : 1025;
++    die "encode: max_int_len must not be negative\n" if $max < 0;
++    if ($max) {
++        # estimate byte size 0.415 = log(10) / log(256)
++        die "INTEGER too large\n" if int(($digits - 1) * 0.415) > $max + 1;
++    }
++    my $os = i2osp($_[3], blessed($_[3]) || $biclass);
+     my $len = length $os;
+     my $msb = (vec($os, 0, 8) & 0x80) ? 0 : 255;
+     $len++, $os = pack("C",$msb) . $os if $msb xor $_[3] > 0;
++    die "INTEGER too large (length $len exceeds max_int_len $max)\n"
++        if $max && $len > $max;
+     $_[4] .= asn_encode_length($len);
+     $_[4] .= $os;
+   }
+diff --git a/t/24enc_integer_validate.t b/t/24enc_integer_validate.t
+new file mode 100644
+index 0000000..1cab859
+--- /dev/null
++++ b/t/24enc_integer_validate.t
+@@ -0,0 +1,83 @@
++#!/usr/bin/perl
++# Tests for _enc_integer exponent-string validation fix (F5).
++
++use strict;
++use warnings;
++use lib 'lib';
++use Convert::ASN1;
++use Math::BigInt;
++BEGIN { require './t/funcs.pl' }
++
++print "1..23\n";
++
++my ($asn, $ret);
++btest 1, $asn = Convert::ASN1->new;
++btest 2, $asn->prepare('n INTEGER') or warn $asn->error;
++
++# --- 3-4: non-numeric strings are rejected ---
++btest 3, do { local $SIG{__WARN__} = sub {}; !defined($asn->encode(n => "12345678901abc")) };
++btest 4, ($asn->error || '') =~ /not an integer/;
++
++# --- 5: plain large integer string encodes correctly ---
++btest 5, defined($asn->encode(n => "10000000000")) or warn $asn->error;
++
++# --- 6: Math::BigInt object encodes correctly ---
++btest 6, defined($asn->encode(n => Math::BigInt->new("100000000000"))) or warn $asn->error;
++
++# --- 7: negative large integer string encodes correctly ---
++btest 7, defined($asn->encode(n => "-10000000000")) or warn $asn->error;
++
++# --- 8: round-trip of a large integer ---
++$asn->configure(decode => { bigint => 'Math::BigInt' });
++my $big = Math::BigInt->new("1092509802939879587398450394850984098031948509");
++my $enc = $asn->encode(n => $big);
++btest 8, defined $enc or warn $asn->error;
++$ret = $asn->decode($enc);
++btest 9, defined $ret or warn $asn->error;
++btest 10, $ret->{n} == $big;
++
++# --- 11-12: default max_int_len=1025 rejects integers > 1025 BER bytes ---
++# 2^8200 encodes to 1026 bytes (no sign pad needed; i2osp msb is clear)
++my $huge = Math::BigInt->new(2)->bpow(8200);
++btest 11, !defined($asn->encode(n => $huge));
++btest 12, ($asn->error || '') =~ /too large/;
++
++# --- 13: max_int_len => 0 disables the cap ---
++$asn->configure(encode => { max_int_len => 0 });
++btest 13, defined($asn->encode(n => $huge)) or warn $asn->error;
++
++# --- 14: max_int_len => 2048 allows 1026-byte integer ---
++$asn->configure(encode => { max_int_len => 2048 });
++btest 14, defined($asn->encode(n => $huge)) or warn $asn->error;
++
++# --- 15: negative max_int_len is a hard error ---
++$asn->configure(encode => { max_int_len => -1 });
++btest 15, !defined($asn->encode(n => Math::BigInt->new("100000000000"))) &&
++          ($asn->error || '') =~ /max_int_len must not be negative/;
++
++# --- 16-23: exponent-form and '+'-signed values encode as they did before the
++# integer check was added; huge exponents are rejected before bigint expansion ---
++{
++    my $e = Convert::ASN1->new;
++    $e->prepare('n INTEGER') or warn $e->error;
++    $e->configure(decode => { bigint => 'Math::BigInt' });
++
++    my $r = $e->decode($e->encode(n => "1e20") || '');
++    btest 16, $r && $r->{n} == Math::BigInt->new("100000000000000000000") or warn $e->error;
++
++    $r = $e->decode($e->encode(n => "+5000000000") || '');
++    btest 17, $r && $r->{n} == 5000000000 or warn $e->error;
++
++    $r = $e->decode($e->encode(n => "-3e15") || '');
++    btest 18, $r && $r->{n} == Math::BigInt->new("-3000000000000000") or warn $e->error;
++
++    btest 19, defined($e->encode(n => 2**64)) or warn $e->error;
++
++    my $t = time;
++    btest 20, !defined($e->encode(n => "1e100000000"));
++    btest 21, ($e->error || '') =~ /too large/;
++    btest 22, time - $t < 2;
++
++    btest 23, !defined($e->encode(n => "12345678901.5")) &&
++              ($e->error || '') =~ /not an integer/;
++}
diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
index 26fba7eeaa..b33663a51f 100644
--- a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
@@ -9,6 +9,7 @@ SRC_URI = "${CPAN_MIRROR}/authors/id/T/TI/TIMLEGGE/Convert-ASN1-${PV}.tar.gz \
 	   file://CVE-2026-126540.patch \
 	   file://CVE-2026-126568.patch \
 	   file://CVE-2026-126576.patch \
+	   file://CVE-2026-126682.patch \
 	   "
 
 SRC_URI[sha256sum] = "a628d7c9d390568fb76359975fa03f626ce57f10dc17980e8e3587d7713e4ee7"
-- 
2.40.0


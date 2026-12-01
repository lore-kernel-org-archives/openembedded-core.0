Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5137.1796103066850557414
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 21:31:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=LaVttlIK;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6795445c1e=omkarabaji.patil@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13f7rO1362214
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:31:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=W3sES7us1gOoM4s6KGqD5Z2ees1ko3sZdFzCkFy/Cs0=; b=LaVttlIK/634
	PdQ2p5mCsBzo114tTGQuuhakdW7tr04Q72/fiYtP27ehlqb6cG4EDAYQ8x8/ZYb9
	DtCtqJAEX69Gn3A1ORNJGrPWS7vtny2goZt/z/MqFrQmK12aouKTlOhMIu3hoCLf
	FklzR7QPVrQTqfLkTFvU0m2+l1KthZZKPanGlerIP1PC6ocjVImex9MAF30FsYrE
	r1QoywUJvurHpjNUqLFZ4GduczZjhElgspx5mEfgdIj+hqz7ANTSFTQup/NJbQc6
	37RIGSA5bd5efWAsYp885ZaBpHCWKXEjWe7kC1G8IHp9WMLg9UsMvv7jL7fnNT/a
	e/4M6gkV8Q==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022140.outbound.protection.outlook.com [52.101.53.140])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u453ua0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NBorK7KeeTIL4NJi6oDnJndER/T3XCOxL0/VU64S8vCseJRVh/VMRJJ8osCEyBgo54nvgg1g6lFaANak8wn46Gq/brNY3vkUUZuwtYJl7UoGm75fmqHYVKjzIwpgMi22kQIoy1f4WWPl09wFMLHLUS3r198xqj9OdKcHMqC3b0YoPBUqibZh7sWUmswZHV64/1n8cM1kWsV8K9l1GQr+s30UsE6KJDKOctkf4gQQZjjy3ScnEJLiZDFOVGCjw1QlSNALjm2yxcHArKDyJA9v8f/4oLvLst3rMJAotre4wCZZNImNDum6JgnlWq1WS2Qq4DDsKpDZxiBjPR3zr6eFlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W3sES7us1gOoM4s6KGqD5Z2ees1ko3sZdFzCkFy/Cs0=;
 b=LhKtdav1O62hWQobXXofIMil9NyC+mE5zwiYge5CUBFi16E6WdVkJYJkCmDLyNx1ecJnyxNiblo9v5ecVAyMfHbF4jZ8fgyX2rzhu0DSUPFPvhYkEB1glloN7C6usPqJ5qKUKlrCQwJx6/ILlFxgZNwvoPEq8RuB0XBltqwRMdi/mGPQfZXK1KBbbBKFVvkSpDa/w7h3sDQjFzKYd/JinC/xqz97pFDSa0A/ttsj5svrjdZe3D1DpKiizsE8FWSf7cQWiSFhcWWYWzKIIwtuCu8hO7thhm7iTF/tZ+O7g/G5RMavzrGnDxhHu1MUHsBowwRChqSJ2OcveDY47GLfCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DM6PR11MB3243.namprd11.prod.outlook.com (2603:10b6:5:e::19) by
 SA3PR11MB7488.namprd11.prod.outlook.com (2603:10b6:806:313::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 05:31:03 +0000
Received: from DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1]) by DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:31:03 +0000
From: Omkar Patil <OmkarAbaji.Patil@windriver.com>
To: openembedded-core@lists.openembedded.org
Subject: [blacksail][PATCH 7/8] libconvert-asn1-perl: fix CVE-2026-131868
Date: Tue,  1 Dec 2026 11:00:30 +0530
Message-Id: <20261201053031.3542039-8-OmkarAbaji.Patil@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 3b9613fb-ff1a-4c60-a3c0-08df4f6c4a62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|260925022911599003|260925021911599003|260925021311599003|11063799006|56012099006|261021121427099003|261009223027099003|261021123027099003|261021133027099003|261102123227099003|261021130227099003|261021135927099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|22082099003|18002099003|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: V6lZUyyKR4Bj8RWcl/XxXDYiVP0PnIedV1wGoAXWJqIBqMbvuZ9abaIPuvPOe7VSV3V/Ms25QzUJ0PMe7gSNV7MgsVZed9VBK1lx8+Shm+Dsp7O1++lacc1vvYl9K7ljPNJ3XieBOuJABwVxqmNsLaXxsv2X/Zu2cbrKXTL8fdrwOcF1kdkrbWFugNav8WheStj3Sa4f2skkqRGkIhXTRHPo+B4HYtvHjFx3htOJT7K7HE4RSHspt/iz7hz6wuN/VHLleVvrfrofFon06mUkmanV0EmQIImqeLMzvKSRrHu/6vhHwVtBKAA8DyuGT/2BtmZp5bfGEHG7nnETtROyHOQ7Bdk3uzMMFusgw86/tVyW5XI/G8kXXXntrXbY1d5e6zHpo5qPk+ieR3E/VffCy22vprHv3apQxrQ6FgXMxXrz8sLtn+n/SQ6PDncmMmS1fr7pJlW29sgxBNOcgFoqNYKP1l+gWVsSJlQGgfM9HF9RMpHgImERutnK6M3gt7mkOCoF8xjza1SMnkkQxKED1qkKBjosMYW0zCG9x9BhNGdiKh5w/kJRJd44spbHW9ftzHXAHFgjdyKcpWiwhBzCxwk+jC6fN27s47U7sNSCy6H+TpZfDjQy+fJ3VlDAwjE8n5J45/OONsYO0MFWwJR7HtpMzbfgH61ngLsFSJUQi6gv0rYl/YbP5/GXOceBMigcOWQxJVeThIi6VoaEj7rQ9eHrWLv1XslglJQy7XLiB/8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB3243.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261021123027099003)(261021133027099003)(261102123227099003)(261021130227099003)(261021135927099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(22082099003)(18002099003)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2iGzNcLgcIjXWIM/uEWgzhAyHJtiXD+7m29do3ajsdAafSEyDrxbr6rD2+ed?=
 =?us-ascii?Q?ioIBSAmzwoaqIO4dFVJBy4XJC41h/pT+SGn3JaxpZVwyFictjZxUwRAdY0sM?=
 =?us-ascii?Q?EhmtV0dkjWH1D13foBMiRTHiIR/ofR2XIDB6YfGtoPkOr2Ue4Y//sWvFjzpW?=
 =?us-ascii?Q?Vx97JQ95idWCI6xmZxkjW7OtHmspznMYFHRy+L2BvmMDe8WRCD6cayrHpRNx?=
 =?us-ascii?Q?IkDegp4hJ6473vsjMz0y3V80lRkalSNrUOMDLG5A1JSI+xzZVsd5jaRjPEd7?=
 =?us-ascii?Q?/Hf8AexraEubp8yxow4ih+kQiqtjMXctKCP2dfqyL3AbI0q5FwJjzx7eEpnP?=
 =?us-ascii?Q?w0r1hJx6N8xeMLJmxS2HByZROML5dw6LIBwNcmKaj1vn1DSOoQU+gX4F0YWQ?=
 =?us-ascii?Q?HQ2UkNBubVGCxohzq5mDtSnN++z4/R6XkzpnplSHmt9QCo6xJrXrPPbNAeqs?=
 =?us-ascii?Q?Fa70f7Vkz9N3KZDUCpktx55hAod0rl9q+cxDQOFF16X0g/yfM9MOVc0q3eU+?=
 =?us-ascii?Q?3nBZIb078Un642gDMM978ozRjWX8ydTTmaHDg8Ok2mo5uqzCeEar1roHCeXq?=
 =?us-ascii?Q?p+O+ktLC6snhUdS759IPHXrmzakDfQhQWd0C0SvWccMr5sS0HtCBU4YRLtoB?=
 =?us-ascii?Q?KBsxE58ZrxVnWc2590XERliFmSIX0NCwddIZ5QlOJV0nbApTabj/iIgLOjXn?=
 =?us-ascii?Q?UHB9z6QbUs8qb8qH8aMJZkzQUil3BFO0mM3s0CUIsUEzPTnfA8299PFHyBs5?=
 =?us-ascii?Q?2pr5ZTmAqKO1/cBbJpk7Etz8++XgMx6siF/KK/2nK3CjeKxdxa8K7/+d65Y+?=
 =?us-ascii?Q?naIwdSgWAHWEw6I3PYijbFNrxTRoOSMduD94QH0HKjK1c8ltiWJ4267hH7At?=
 =?us-ascii?Q?7nyOtfWNg7lTbHo8XZSp0/puJlzBJer8d1c13n5oODevUrF3fDPaFwpJNkyG?=
 =?us-ascii?Q?JkH6xDp+Uacj3kfHhJehfMbBAq5iI1QXeiHFo9xnxX8gP+ymlZ0AbH0Cyak1?=
 =?us-ascii?Q?op++Oqn9rnJ94MaRGUNEG+TF3Gu3nfHsvP2ZJa12OMuG8qJnvZ2l43ayXS4M?=
 =?us-ascii?Q?eaIVICvaq1KGSDNlzLW5tWb4CCyWkakW6y3rxr/FZ/wMpiMT2e3VVxJO6jhU?=
 =?us-ascii?Q?3sb4Q6GzYbItzAVlgfAEsVXpYt6zzjMIpe56p9KqV/5myxWxtwcW8sD606Fk?=
 =?us-ascii?Q?dkiJTu0oiVy4pzL5gl9fMyaAUYKf1fA3AQKDpVz1s7WuusLumB1glCkHYtEf?=
 =?us-ascii?Q?cbhQidKP7/kvkAo+xdUagIujt8xs/Cu82sDW1vjlznrXoFKoltaMo/22PDNo?=
 =?us-ascii?Q?j8Tf1VHWVAji4ohVwkUZqCuZFrLKT/tb4zHwTxfETxVWuva3bjN51xTaCErO?=
 =?us-ascii?Q?OsmMoWsL22aV69ubiCs6gBUaEOUswstE/4RBNaJxlB+pSAE/KJduC6NXaWh7?=
 =?us-ascii?Q?BAx12ZY8aqGcOBe9yskSA19PfeKhmfKQwPD2gGprVpj0+Ls3JyhcN+Sc4H7Q?=
 =?us-ascii?Q?/wwCSxBDDZ8YDCw0PxMV8jcIUHhfBoyOoL/vHeHthnVHnK0qhiFhs3KTfKOR?=
 =?us-ascii?Q?y9O711hCNQoYt7P9nF4R73atLmnnpYXZ82yjWTg5nDUFfuYjUPUhYu6ryYqM?=
 =?us-ascii?Q?bFXBdyycHoOAVSON8dVlp/0kn++JcZcZCsWuS1ih1aFLXMyLmOTQI/tqfZLS?=
 =?us-ascii?Q?lCw/Q4IrRggHIdOBqfKZIU7z02+5bFQMVqq/JtfptQflYF9TIbisNAo7yhJk?=
 =?us-ascii?Q?TTprxUMjxaq2YABBpXqNr4w9IltnCFE=3D?=
X-Exchange-RoutingPolicyChecked: N3345hhGr4LQ7FrVzd18c+JPz9BFeB7yMO4PEn89gSBSmA2G/JEQh0feKpbS/WLlKJ1skUwPo/figp2Wj9HsjY3Wcp2RVf3UCZCqtDgJUrWushFG++MIk+3KRNxvH08E9RGXNl9iBQXYifAzGoK6Z+My0b/KacZwFq4FLBXFCKWihVZu0gpDPGJhHj3hNHT/bzzj8VlBq/B2VwoimqqATF6pp95mOuCUZ7b2hEuk3lVdiHSOCxyEVTG4gy/3q1csA4zPpphPW+k9+LGOtchon/z3dw62ndYPiUuwcmlWZ8hD1IJOjonUKE61B3i9LCdJxLBVnAC3L7Tkk+F/9nEZ1w==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b9613fb-ff1a-4c60-a3c0-08df4f6c4a62
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3243.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:31:03.6184
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 49TcDNci9xyTciH00urztPasZoF5oqSkOTC1JAs0YXOhtdrLAl59ZRJBDqOdv1pSh5df8vuZSoO1W4+AdPZv6VNR9sn3zSYqNwkrTlem4B8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7488
X-Proofpoint-GUID: i5cDmm8SrLX14nsygKivA4tKS0oytgUB
X-Proofpoint-ORIG-GUID: i5cDmm8SrLX14nsygKivA4tKS0oytgUB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX39p3UA8whlV2
 veLCDk99ESKqkrPuzCr2ghkifeAyBAPCYOHnepE156/THpvdPA1/cGhptiDYA+cM/GRVn55EsUQ
 1Cpc51gMF+WUxqxJdkzhWvpvAE7SXVzPO5v/NgxVzhEzaL8O/qzt
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0e5b9a cx=c_pps
 a=+JdfgjdjdkA1bIRLmkjrZA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=PYnjg3YJAAAA:8
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=pGLkceISAAAA:8 a=rIBJHUus6d2i0TBX3h8A:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX48ZCjIe6xQhz
 TDQM2yccLmU47s5+MbYMzdHzA9bBLl6fETrzPqDJb6l2hBO0YdTndjowsJ3jEANOWfaIpWo1BYJ
 nIseY7AkZOT4dYPn6zYohbHLSETdDM9iZwi4IhiD56Pv71ZHwTYL2hbtDVbvpvYfIClu8SGGoSP
 T11XlkHAaweYcU5U036KFTvJUyIByVoW4vwNfnWbaaf44T4wHyEritC5tIUuWVQf+bVuqutumSh
 4+6PRBGiFpk6kZjJ5MV8bqbg3j9hAGQisQjdxKUWVKxB2tDHknMFyzI6U/b4qsSlKJY468hh/ev
 FSMXa41R9Cvn31XsYKgR1Dx7DTPFRvbkyVPbzSlHVWhKpoN3f9pNhtKu06jdl9B5/YhYOkjkjfv
 SlXH1DEqk1evFPv2UxhFHeJrvdOZAmfDXq1T2SBtVm48eTn3TNy4OBWQJdwnx7o9sEZIGn62ArH
 noZLNhp40f25OLcMUtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010021
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 05:31:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251673
Content-Type: text/plain; charset="utf-8"

Convert::ASN1 versions before 0.37 contain a flaw
in asn_read() and asn_get() that can lead to memory
exhaustion (DoS). A specially crafted BER header can
declare an extremely large element length, causing Perl
to allocate a massive buffer before reading any data,
potentially exhausting system memory and terminating the
process.

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2026-131868]

Upstream patch:
[https://github.com/cpan-authors/perl-Convert-ASN1/commit/88bd86b5a3ce3430ebb8b78fe5307f234198bf16]

Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
---
 .../CVE-2026-131868.patch                     | 190 ++++++++++++++++++
 .../perl/libconvert-asn1-perl_0.34.bb         |   1 +
 2 files changed, 191 insertions(+)
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-131868.patch

diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-131868.patch b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-131868.patch
new file mode 100644
index 0000000000..d178c208f4
--- /dev/null
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-131868.patch
@@ -0,0 +1,190 @@
+From 95f4eb1da6ed1ec3d27777ad9fe9ad335e98019e Mon Sep 17 00:00:00 2001
+From: Timothy Legge <timlegge@gmail.com>
+Date: Tue, 17 Nov 2026 21:40:25 -0400
+Subject: [PATCH 7/8] Fix CVE-2026-131868: prevent huge allocations in asn_read
+ and asn_get
+
+Both functions passed the length declared by an element straight to
+sysread, and perl allocates a buffer of the requested size before
+reading. A 6-byte header declaring a 4GB length made the process
+reserve 4GB; where the allocation is refused, perl exits with "Out of
+memory", which eval cannot catch.
+
+Cap each sysread at 64KB. The existing loops already repeat until the
+element is complete, so memory now tracks the data actually received.
+Add t/27asn_read_length.t.
+
+CVE: CVE-2026-131868
+Upstream-Status: Backport [https://github.com/cpan-authors/perl-Convert-ASN1/commit/88bd86b5a3ce3430ebb8b78fe5307f234198bf16]
+Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
+---
+ lib/Convert/ASN1/IO.pm | 15 ++++---
+ t/27asn_read_length.t  | 88 ++++++++++++++++++++++++++++++++++++++++++
+ 2 files changed, 98 insertions(+), 5 deletions(-)
+ create mode 100644 t/27asn_read_length.t
+
+diff --git a/lib/Convert/ASN1/IO.pm b/lib/Convert/ASN1/IO.pm
+index 5284d06..34f9964 100644
+--- a/lib/Convert/ASN1/IO.pm
++++ b/lib/Convert/ASN1/IO.pm
+@@ -12,6 +12,10 @@ BEGIN {
+   eval { require bytes } and 'bytes'->import
+ }
+ 
++# Largest single read, so the buffer perl allocates tracks the data
++# received and not the length an element declares
++my $MAX_READ = 65536;
++
+ sub asn_recv { # $socket, $buffer, $flags
+ 
+   my $peer;
+@@ -146,7 +150,7 @@ sub asn_read { # $fh, $buffer, $offset
+     $need = ($pos + ($depth * 2)) || 2;
+ 
+     while(($n = $need - length $_[1]) > 0) {
+-      $e = sysread($_[0],$_[1],$n,length $_[1]) or
++      $e = sysread($_[0],$_[1],($n > $MAX_READ ? $MAX_READ : $n),length $_[1]) or
+ 	goto READ_ERR;
+     }
+ 
+@@ -157,7 +161,7 @@ sub asn_read { # $fh, $buffer, $offset
+       do {
+         $need++;
+ 	while(($n = $need - length $_[1]) > 0) {
+-	  $e = sysread($_[0],$_[1],$n,length $_[1]) or
++	  $e = sysread($_[0],$_[1],($n > $MAX_READ ? $MAX_READ : $n),length $_[1]) or
+ 	      goto READ_ERR;
+ 	}
+ 	$ch = unpack("C",substr($_[1],$pos++,1));
+@@ -167,7 +171,7 @@ sub asn_read { # $fh, $buffer, $offset
+     $need = $pos + 1;
+ 
+     while(($n = $need - length $_[1]) > 0) {
+-      $e = sysread($_[0],$_[1],$n,length $_[1]) or
++      $e = sysread($_[0],$_[1],($n > $MAX_READ ? $MAX_READ : $n),length $_[1]) or
+ 	  goto READ_ERR;
+     }
+ 
+@@ -181,7 +185,7 @@ sub asn_read { # $fh, $buffer, $offset
+       $need = $pos + $len;
+ 
+       while(($n = $need - length $_[1]) > 0) {
+-	$e = sysread($_[0],$_[1],$n,length $_[1]) or
++	$e = sysread($_[0],$_[1],($n > $MAX_READ ? $MAX_READ : $n),length $_[1]) or
+ 	    goto READ_ERR;
+       }
+ 
+@@ -201,7 +205,7 @@ sub asn_read { # $fh, $buffer, $offset
+   }
+ 
+   while(($n = $pos - length $_[1]) > 0) {
+-    $e = sysread($_[0],$_[1],$n,length $_[1]) or
++    $e = sysread($_[0],$_[1],($n > $MAX_READ ? $MAX_READ : $n),length $_[1]) or
+       goto READ_ERR;
+   }
+ 
+@@ -246,6 +250,7 @@ sub asn_get { # $fh
+     }
+ 
+     my $get = $need > 1024 ? $need : 1024;
++    $get = $MAX_READ if $get > $MAX_READ;
+ 
+     sysread($_[0], $href->{'asn_buffer'}, $get, length $href->{'asn_buffer'})
+       or return undef;
+diff --git a/t/27asn_read_length.t b/t/27asn_read_length.t
+new file mode 100644
+index 0000000..1ede07c
+--- /dev/null
++++ b/t/27asn_read_length.t
+@@ -0,0 +1,88 @@
++#!/usr/bin/perl
++# asn_read and asn_get must not size their read buffer from the length an
++# element declares; memory should track the data actually received.
++
++use strict;
++use warnings;
++use lib 'lib';
++use File::Temp qw(tempfile);
++use Convert::ASN1 qw(:io);
++BEGIN { require './t/funcs.pl' }
++
++print "1..10\n";
++
++sub vmpeak {
++    open(my $fh, '<', '/proc/self/status') or return;
++    while (<$fh>) { return $1 if /^VmPeak:\s+(\d+)/ }
++    return;
++}
++
++# Return a read handle on a temporary file holding $data.
++sub handle_for {
++    my $data = shift;
++    my ($fh, $name) = tempfile(UNLINK => 1);
++    binmode $fh;
++    print $fh $data;
++    close $fh;
++    open(my $in, '<', $name) or die "open: $!";
++    binmode $in;
++    return $in;
++}
++
++sub mem_test {
++    my ($num, $before, $after) = @_;
++    if (defined $before && defined $after) {
++        btest $num, $after - $before < 64 * 1024;     # kB
++    }
++    else {
++        print "ok $num # skip no /proc/self/status\n";
++    }
++}
++
++my $huge = "\x30\x84\x7f\xff\xff\xff" . ("A" x 100);    # declares ~2GB, holds 100 bytes
++
++# --- 1-2: asn_read fails on the short input without a huge allocation ---
++{
++    my $in = handle_for($huge);
++    my $before = vmpeak();
++    my $buf;
++    my $ret = asn_read($in, $buf);
++    my $after = vmpeak();
++    btest 1, !defined $ret;
++    mem_test 2, $before, $after;
++}
++
++# --- 3-4: asn_get fails on the short input without a huge allocation ---
++{
++    my $in = handle_for($huge);
++    my $before = vmpeak();
++    my $ret = asn_get($in);
++    my $after = vmpeak();
++    btest 3, !defined $ret;
++    mem_test 4, $before, $after;
++}
++
++# An element larger than a single read, followed by a small one.
++my $big   = "\x04\x83\x03\x0d\x40" . ("B" x 200_000);
++my $small = "\x30\x03\x02\x01\x05";
++
++# --- 5-7: asn_read returns exactly one element at a time ---
++{
++    my $in = handle_for($big . $small);
++    my $buf;
++    my $ret = asn_read($in, $buf);
++    btest 5, defined($ret) && $ret == length $big;
++    btest 6, $buf eq $big;
++    asn_read($in, $buf);
++    btest 7, $buf eq $small;
++}
++
++# --- 8-10: asn_get returns each element whole ---
++{
++    my $in = handle_for($big . $small);
++    my $ret = asn_get($in);
++    btest 8, defined($ret) && $ret eq $big;
++    $ret = asn_get($in);
++    btest 9, defined($ret) && $ret eq $small;
++    btest 10, !defined asn_get($in);
++}
+-- 
+2.40.0
+
diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
index 7a66fdc5b1..8c40d06caa 100644
--- a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
@@ -12,6 +12,7 @@ SRC_URI = "${CPAN_MIRROR}/authors/id/T/TI/TIMLEGGE/Convert-ASN1-${PV}.tar.gz \
 	   file://CVE-2026-126682.patch \
 	   file://CVE-2026-126819.patch \
 	   file://CVE-2026-126956.patch \
+	   file://CVE-2026-131868.patch \
 	   "
 
 SRC_URI[sha256sum] = "a628d7c9d390568fb76359975fa03f626ce57f10dc17980e8e3587d7713e4ee7"
-- 
2.40.0


Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13047.1797608269910417868
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 07:37:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=oSU4SFV4;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6812dfd2b2=kanksha.paturi@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEmvsK4046627
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 07:37:49 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=ZYaKaMY9u
	qwiVH1m3YUIzFv6SADx4plrZfRVYSJKAxs=; b=oSU4SFV4TkrL6j5z8r/J6lpYQ
	SO28WRv/05Ds1hJ2sySbKPlVKDfInN0njz0lAeey+KuJXtpBZPo7kpYqtC06zjX5
	P+PBjpQwJxNO8t2RCKVAvEO65k+Z30voM70tYI1hk+y9aT3FAnWiL5/AoS17XTxv
	ryStyavpgMUQWUnRllZYLUZLR0rmdi1qdAYqUJZrPU4ILOgs9kMckxyL7DSc925v
	0OglgRl6rXco/qFLx5XI/DAb81o5Zx3vsPF6ZLKWXtqlgXqD3FmIn6pmnxFTjUve
	ZK2jKn6tjC1jbakLZNoMincaCCxym+Vb5HNQIZblVmS3dBcJSq5ZYhCfh2pcw==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11020088.outbound.protection.outlook.com [40.93.198.88])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh6nhrca4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 07:37:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S5xwlXeWcyg137tzx44SrDV+8z3Gih/Puc/mc6iTVXfG5bAiz+Q7q0HA0EsKwoB8c+6TN68pFC48yVLnCQX3gkZcWrOnb9aZo0uz/VO/AsywTgBRIRW9ihUU7+yRgjv7N8bD0WTTGLku3z1AQwg5nBflZm5wrcw5tqjan00JzkQGzavzNNNqND3+VP+QHiLX7apozsiinmTQTLlSdLQDoLk/OW+f6LfEG30zJ/IpdblB927nW+DJK3HMIwedpF3d2Wv9cwTxmxLcW/Jft8OWtWtU4L41HrDNLrhsb6WThkmS+ir0jmk6wS1LyyD5LuVmIH7DCj6l0C9QQDZBgnqasA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZYaKaMY9uqwiVH1m3YUIzFv6SADx4plrZfRVYSJKAxs=;
 b=vWXx3N6tgl7Kgh2HZ03mAa+3YESuzPXAmUeFl8GTQqMW1uXuHGWCbCr3NrD02HInT+nNCie6g4FX+NSxfCV+LnZVenNkzNGhwlDYtdu4nx5dBMWDAO4WywBzumrG00MBcGHhMXY+DGGel7sJpc5t+LoAFxsXQl1VUssuagZcDZb6yOrr85klxBNQKOpERjzu++Za1NcR992YRwbp6he4nvSp7wjL3qi20vcAp4Qff5pePP4oYbrhuhLDfgYpYcqiJQ+YLidihEGowLmJPTdtSkj7vMTf83MHQdwbiApaKbHRyvQkKeHDs0H1XSVh7oDa2BswQkan95vS0IMLMpCZKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14)
 by SA3PR11MB185972.namprd11.prod.outlook.com (2603:10b6:806:53b::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 15:37:46 +0000
Received: from MW5PR11MB5812.namprd11.prod.outlook.com
 ([fe80::da55:acd0:4790:4586]) by MW5PR11MB5812.namprd11.prod.outlook.com
 ([fe80::da55:acd0:4790:4586%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 15:37:46 +0000
From: Kanksha Paturi <Kanksha.Paturi@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: sumanth.gavini@windriver.com, Kanksha.Paturi@windriver.com
Subject: [PATCH] ghostscript: upgrade 10.08.0 -> 10.08.1
Date: Fri, 18 Dec 2026 09:37:19 -0600
Message-ID: <20261218153719.6567-1-Kanksha.Paturi@windriver.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY5PR03CA0014.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::24) To MW5PR11MB5812.namprd11.prod.outlook.com
 (2603:10b6:303:193::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW5PR11MB5812:EE_|SA3PR11MB185972:EE_
X-MS-Office365-Filtering-Correlation-Id: 862df93c-4821-4fa4-d034-08df5d1cdd1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|52116014|376014|18002099003|38350700014|10067099003|261022115727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Ylv2FU/HOEIDLBl+IeoC/Vl5DfCFnFPUmkY1317dqPeeVJciUVAO6N1AfXo5pi4SzN+c0moRARvRTMXL+kH2tkhFnCSdQRoC3aail0tb8oRztTvZPtXQefoLOW1Us/eqCgMAWCqehdcyNo5oSqdFQPDxp5gZd+gnMkDLFPCIdSgPpt9DaXLq2xPMdPeHu8IapFXQkcT6ni62NorFPXjKSDnuWOSZ4A505q4ZnlfiVtwSrOqIhqdFbgsSBkGDs4icygxz6by0pQ+01W5otKmc7HPBc2qc+p5sJVIasyNyafqa/qXbALEnyYzLaCu9h14fP5/VtCtUQT5+YQoh85DrEPLI2kUNwB+rSth4kV75KKOJN1HbH2Arwx6Fki3f/cXNe0wYRn5rAl7OuXZBsb2f5YGeoRIahXLgZLwNLRWxbyOrMO5iFi9eswPr5OccLbd0PE5bGmGVW3xQ/AZpGVgjCIIriiwh3GuL8sWyeFtX2XZLHNT/zXGG8aPXxaTPXUI9ysyLaJZJQ57ju/IrIuXo2TbnZ6DQH47Zf7IdUZWhXsCH6qoTPkfmtC5m/JW4+JGBzoq668pOKhkJ7o0g+iblcMGSFF+m2Dv5tw/4XZghO8YKstzOwmeyD11xVS7gNIOjGUrsZcbR58VJmyrFJpLuinIb47IwnmEv/dMSrRy0Zy8WJF+kfqTz4BLUl0E5Loce+vnhYsmDfK/gYNvpZ2xxZnFmOMtppOV1YCeuHOozXsU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW5PR11MB5812.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(52116014)(376014)(18002099003)(38350700014)(10067099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tBfGsQdhHeExxf4KUOrzWahWGoGu7xc/aIXP81EUJRR1BOE/xSRRiuryRKlZ?=
 =?us-ascii?Q?rAyYUwBZV9Pmx6xJUpjvIEK+HYXISkz78k/CR+i9qrb3cBEXPVYrOZoo1fd6?=
 =?us-ascii?Q?h1US3KQ/ejWFQZi5UAl78SyZWQvl3aEQ1GOJynOG0bV96svZgZooUsj2JNck?=
 =?us-ascii?Q?XSzFF5JiiCYOGjGz1b//hPzZgY5ONTm4o9Y9lxx9UGpqtr7Ji/8zpmvJzxOK?=
 =?us-ascii?Q?pb/ggoQFS2ih8COd/Arc+ZZ32D3ZLynpTvtXNJttUX58TT8wV3J/JlszVBtA?=
 =?us-ascii?Q?4xprOFZ+aFWj0TJ9b9a/U0RaF9ppnyAddzlVGmVul6KJ1nGAPJPLV4To3WHc?=
 =?us-ascii?Q?oh4cisP069aC8aO2Q3lLUdsLCTMDDUNUI8dNobs0ShBTc9vQzA7X42glqw/G?=
 =?us-ascii?Q?meebTOLm5YfP/Kfzu8IYLnC8mEtyLn+fjqWBUS+BUoI3YDsa/9Y3pvD+d8Bo?=
 =?us-ascii?Q?Tq669Zg/DdwPXwJv9E73Rjrawaq82FYdENwNXUylhlC6lZLxCsskz4WGJ347?=
 =?us-ascii?Q?t3+aaTFIJuvSDv0qGvk362V8pst7gqfPkLM/sneLbohTSqEy0Q2cyZbDtHYc?=
 =?us-ascii?Q?lIZA+qXu9yKy1dv65sYB4brs9LV+U0SWCC1xRasB86dQo37gUGbHSLRj3xxQ?=
 =?us-ascii?Q?j7gkDnx+yW+XMoMKb+6WHnSxonHuHJzyhVVC/yuZpZQ/sAMN4/DJ0J8C716h?=
 =?us-ascii?Q?5Wc1ri7PITsirfUIUviD3XttzuHKS+xLJ6iGXl4R2136oyyae/nqMlJ2nbcz?=
 =?us-ascii?Q?0whJcKoYBfrRCtYrx7CKdoYvxiUZaSvdwpDDnVoINTrFVXmkQvVYjiOSEfQc?=
 =?us-ascii?Q?iXohxVABM+l3xJ9xFv6va2odTBnMH2i3eEAcsh+aIBcD9aA+TCja/xbpxElE?=
 =?us-ascii?Q?5TQHiiclW4teRxLzY1oTtJrBa3jxhZgsD3M5g8NQhoFjOqvWRnvYTOXM9coe?=
 =?us-ascii?Q?rMYM0+Vfoad28pBeUM1nZJRbH6Vi3GJsaAPDTaas7GJe98oMhAc/RAliAHFt?=
 =?us-ascii?Q?DvlfMKZcpJCMtr35b+AxEGZY9Nb2ON+A87szH3FYfoBj9CuG1tu8KZRV9RNH?=
 =?us-ascii?Q?7UDt2ecNsZAKz+bM5E+HtXSzaT+LgkczHcC3dx5VecvzEwEZCJSxI35CUshr?=
 =?us-ascii?Q?USiHPI4fKWotvAJQ2Mb063Ek+3HFIXkI40wHRBIedB/oo3l6FKrPnsdfLfJK?=
 =?us-ascii?Q?IcQ+bCb0CaqlMdUA7WMBKq13VBZa9LOfj5twKUtAhGW9Twyjkyek1yD90svO?=
 =?us-ascii?Q?b6hEdNES2BEds0gsusIw+j9MdMsmqQEU1wxP59P1XQiw5F3CQM0udanboGQW?=
 =?us-ascii?Q?DXItC2xRiJScKDfIDLGN4qZBp+MpPoqCW8/j1J4v3KlM973JV1lRHLRA0mQo?=
 =?us-ascii?Q?ax9J87ztSk3OETsqH8YvyIMGvHTAPn9VfXwx6ROL/tk0ZdviH9nQKLLn2mSL?=
 =?us-ascii?Q?dTjv9022W3KyBFJaUxZyGGo0aY0YIJEvVChsdZ2+EVgntyExOVboNrty4vEW?=
 =?us-ascii?Q?iJLnSe6Hv+mDDjEnl/m8HeCJ2d6AXx6Cg5z4pL7rrOjF/WvfM1hSOEo5PXKI?=
 =?us-ascii?Q?WPMMaXuu5EWWA+VLrh+RqHZlh9acZ5/uDNRNEfHqMDBxL8A0adCIiyqh1jk5?=
 =?us-ascii?Q?ZWRhf5PR3R8pHj4i3X1lve6VLiOmjuYqWVNEMJYVJpWFaBe9Y33NY/pl7xQK?=
 =?us-ascii?Q?55OJ9JAhE72sm/RtdWco8xNSZVMcMe/buph1PyLn2F/iiYnoQ4iI07OaSqJP?=
 =?us-ascii?Q?UiaN55qDd3yDbyjpeeQrG5mt9BJvmyk=3D?=
X-Exchange-RoutingPolicyChecked: BKOMdRdRLJQtr/CCSFykvUQUuxlkR8q1Faop4NMoH034am0kRqGFZmghqN4TtblYuAb4PQ+SjOWepY7/L10UeDYNoHW5EXZRpOID8BgcVtvfTxzOgV2gPC5ajC0mC/N9YxsttDQsXqrjhFGF1yiyI4k/jlS4Np2EJDuKbJTw43HDyITkYjadkNPuyZggpM2fWOnrBfSPe6Txy2urStvpugkxXTFUqZnuWNgSYld4fyoSd+y8W5zPbPFORKJyltBzIsZe/m0l1ELe4N/oeF1jyE088PXpG/+9nFFriF6PrfICtbmVitYXWx+UaX3h8SGb9LatQ0J7HFsO05ymIT+QOQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 862df93c-4821-4fa4-d034-08df5d1cdd1e
X-MS-Exchange-CrossTenant-AuthSource: MW5PR11MB5812.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:37:46.1522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LZPsBnC5s4+rJfcIk2DhSiddNxIHebJXvkW2tQyuHD4jPiy6u8/87evvVmpnJ72F2dS3sOuzMEzcI4ZJP/YuaAMBo3RCISNN1vkBHPlLiz0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB185972
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfXwAswkAlyhX42
 0agSZZ4DXyivSeME+MBlG5eKSAP81/xDEdGsasvpwVWVW/QZed4f84+u3TaSICzKrayaWORIPOy
 CEMwKP0v7b61kpRRuZiHv/2Yvhi1STqOZNMaUyXtPg5K6Tdoei7j
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b25534d cx=c_pps
 a=B4HvfKsIdAoZ9ZdT5gFWvw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=s02cFAkQAAAA:20
 a=t7CeM3EgAAAA:8 a=FxJNuGCcbxVhe-HHBlYA:9 a=FdTzh2GWekK77mhwV6Dw:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: z7fC-qVpPMF7kflB5ODaYPF5O0JB4ip1
X-Proofpoint-GUID: z7fC-qVpPMF7kflB5ODaYPF5O0JB4ip1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX9BQsZEsVe2Aw
 UJJkDpIMTcTPldvcvdiUlm1K9p2ETVNVUXohlwUs9gMk8mI6VyMWPyYLwHP0B3teYs0FiSQ/gCW
 tEe4ZuYEcH0qsxr8aD5Jp4QzfnL3TgNZKmRSaVy0HLFasnovmAMkXWhBMyzOpO/GY9lwHH2Iuaf
 +IsFcn6ZHFgtFoKXqQ59YkSnTr5JzrmeRwbClU094TvqcyDL9L4mRq0JWZppVIcSmVmAs0uJ6Ch
 9vYc5YSlmOswTHmuB96ll86qz5mXmLHmRqjLGRasz8k60L6P0VNxPoTDDqCv+tdDOT6RcOnSwZx
 bXxJpWvbXtfk3fNBIAmSHJuLLpzuMLbWUxYAF8uFivvI9iK8P2zOs81kGZeyceg/Io0hw8YpHlx
 KEL/WnBkGNEYr7X6PPwFTX7cse77jVEvauFoU58/QfqqwQ8ISdMqx3j7NnxREQs1Adi0D4B5ECg
 /+ktold5FWK7WjHXW9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 clxscore=1011 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180062
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 15:37:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253320
Content-Type: text/plain; charset="utf-8"

Upgrade to release 10.08.1:

- This is a security maintenance release. It fixes a number of
  potential security issues in 10.08.0, mostly crashes and memory
  errors that a badly formed input file could trigger.
- PostScript and PDF interpreters: more checks on bad objects and on
  stack and memory use, and fixes for use-after-free and NULL pointer
  bugs.
- Image and file code (JPX, JPEG-XR, XPS, PCL, ESC/P, the downscaler
  and the memory allocator): fixes for integer overflows and for reads
  and writes outside of buffers.
- pdfwrite: fixes for reference counting, and more checks on pdfmark
  arguments.
- The bundled LCMS2MT is updated to 2.20 and FreeType to 2.15.0.

No patch is dropped. The two existing patches only had their header
lines refreshed.

Signed-off-by: Kanksha Paturi <Kanksha.Paturi@windriver.com>
---
 .../ghostscript/ghostscript/avoid-host-contamination.patch    | 4 ++--
 .../ghostscript/ghostscript-9.16-Werror-return-type.patch     | 2 +-
 .../{ghostscript_10.08.0.bb => ghostscript_10.08.1.bb}        | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-extended/ghostscript/{ghostscript_10.08.0.bb => ghostscript_10.08.1.bb} (96%)

diff --git a/meta/recipes-extended/ghostscript/ghostscript/avoid-host-contamination.patch b/meta/recipes-extended/ghostscript/ghostscript/avoid-host-contamination.patch
index d191231c7b..951fb136b6 100644
--- a/meta/recipes-extended/ghostscript/ghostscript/avoid-host-contamination.patch
+++ b/meta/recipes-extended/ghostscript/ghostscript/avoid-host-contamination.patch
@@ -1,4 +1,4 @@
-From 85905ce3b1bc63f0be9eda9888e40d8e7a803d21 Mon Sep 17 00:00:00 2001
+From 02a79cc4efe5feca82add2eec5ea2ad37db5ba9c Mon Sep 17 00:00:00 2001
 From: Kai Kang <kai.kang@windriver.com>
 Date: Thu, 29 Mar 2018 16:02:05 +0800
 Subject: [PATCH] avoid host contamination
@@ -15,7 +15,7 @@ Signed-off-by: Hongxu Jia <hongxu.jia@windriver.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/devices/devs.mak b/devices/devs.mak
-index a5dbc7a..27b55f2 100644
+index abba7ca..b7d93aa 100644
 --- a/devices/devs.mak
 +++ b/devices/devs.mak
 @@ -403,7 +403,7 @@ $(DEVOBJ)gdevxalt.$(OBJ) : $(DEVSRC)gdevxalt.c $(GDEVX) $(math__h) $(memory__h)\
diff --git a/meta/recipes-extended/ghostscript/ghostscript/ghostscript-9.16-Werror-return-type.patch b/meta/recipes-extended/ghostscript/ghostscript/ghostscript-9.16-Werror-return-type.patch
index 0598c3dcd2..4ca6623e9d 100644
--- a/meta/recipes-extended/ghostscript/ghostscript/ghostscript-9.16-Werror-return-type.patch
+++ b/meta/recipes-extended/ghostscript/ghostscript/ghostscript-9.16-Werror-return-type.patch
@@ -1,4 +1,4 @@
-From c23b787f9a38be2cdc57133915c402b69acedd1a Mon Sep 17 00:00:00 2001
+From fd8535d9e8240bc401fef7decd70a4a5dc0cd911 Mon Sep 17 00:00:00 2001
 From: Robert Yang <liezhi.yang@windriver.com>
 Date: Mon, 4 May 2015 22:31:48 -0700
 Subject: [PATCH] base/gendev.c: fix for -Werror=return-type
diff --git a/meta/recipes-extended/ghostscript/ghostscript_10.08.0.bb b/meta/recipes-extended/ghostscript/ghostscript_10.08.1.bb
similarity index 96%
rename from meta/recipes-extended/ghostscript/ghostscript_10.08.0.bb
rename to meta/recipes-extended/ghostscript/ghostscript_10.08.1.bb
index ccbcc347f7..17d0d438c0 100644
--- a/meta/recipes-extended/ghostscript/ghostscript_10.08.0.bb
+++ b/meta/recipes-extended/ghostscript/ghostscript_10.08.1.bb
@@ -26,7 +26,7 @@ SRC_URI = "https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/downlo
            file://avoid-host-contamination.patch \
            "
 
-SRC_URI[sha256sum] = "caf199e3f233f1290b27d0972d636f66c303355f2353309b7bfddf1edda06b3d"
+SRC_URI[sha256sum] = "a5e504299d3a605b86d7306d73f8be37a4531a492de2bccc22f4c3ff3b1c6594"
 
 PACKAGECONFIG ??= ""
 PACKAGECONFIG[gtk] = "--enable-gtk,--disable-gtk,gtk+3"

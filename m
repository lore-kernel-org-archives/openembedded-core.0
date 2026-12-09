Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9381.1796821483924209482
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 05:04:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=Pr7IxZVA;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASZqW1389658
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 05:04:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=ditEhERJUhgHdVVHYDyQikd/oJ8/BjkQKVOkuJnf6S8=; b=
	Pr7IxZVAfIZODVkUl9M6ExczgAq67TEdJYWNjaReHrvw1BiSDKm2zChSA0j1zoug
	JxosWgEUTJWjEzZx8AgixhKJJAZZQWQ6Rd9Cgr4zrjYJa7ePLlvOKOUOwdMOUap/
	aHR18PQr2zrbMXnGyp2N7aTXZ2kyd3+nFUM+SD+GoMp71PEk3s05ZlBrjAXsGExF
	GIPjewAx7a/fIdRZtULlqgnADEcaBSgRkLiJ+/SypiJuE3l9ySGmmsLTiPjZRZfp
	zWoJdn/bmQ6SqyvXVkWrY04Yb2uKJ52yThqxuNlED18AK+uHL2lBj+h7jw9MpEPa
	5Fws0lewrGFetibajOge7Q==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11023086.outbound.protection.outlook.com [40.93.201.86])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jces56k3g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:04:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RwLtfyPI9slBQs0Mo5JAxZBIhV4B7u46SczdbiXPzLYFOe03dFzNTcbquRfSQWbk2su3+Lx1GqMRF57v4erUPWMg9+gWyKyzJxbWFnCTrN4FFheUQ+GCqarJdA4c/RPrvKXL/TSukBQ1CML/DV3FewsM0Ng+NfPGBgrM12F+6tfv5dQaXmqoy9+kABj9x+Q5zcdp2yBD0iZBfLwc0zc2xvZqGl+jYMXVwy79/6Wx5W+8dCrkAhbBDwbZa1g388xrw8YxxAOLy5mxN0xTpByryYS+t36oV1pP3NqqBfvIjlPROXkFeskcDiwyokmjAZp+KNmaaqFbHLVRqaM2NO8Tzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ditEhERJUhgHdVVHYDyQikd/oJ8/BjkQKVOkuJnf6S8=;
 b=YOC68v1wxYgUZlRSifK0vRiA/i/TP6CXLvTiJC05fh4cvd9y6UdvltEytXHVBaSuNJ8BZ508m9o8m+rs4PIj6OhRTN/O+LlW+8fbiNtAJGcpFVVgqvqNP0SM6fFXeZaP+ubujXx5tIxUDUwNYr3euX9yElBT/WDaFIzXs/HFf6Y0DXE7H5QzTE4ykbveqCwCirwffUqjoikwDMnil2d2givTJ2AT2rn/5YVx8ZFEBekLX/UAkEz9/8yQ4M1IPUBwCxpjfC4A86iMrNno7MGp0eoj7uiudk+xmthvC0IADXchrMTVvP8U9W2Jg873WKzS735iHeSmQVhXlVrF+929gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN0PR11MB6303.namprd11.prod.outlook.com
 (2603:10b6:208:3c1::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 13:04:40 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:04:40 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [blacksail][PATCH v2 3/3] oeqa/sdk/cases/rust.py: Expand test to verify cargo build builds for target
Date: Wed,  9 Dec 2026 05:00:40 -0800
Message-ID: <20261209130040.2410651-3-Harish.Sadineni@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 40cbb993-25b5-4a6d-4ad4-08df55f4fc42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|261021123027099003|10067099003|261021121427099003|261102123227099003|261022075727099003|38350700014|56012099006;
X-Microsoft-Antispam-Message-Info: fTRfmb7PKQSTLmlErUqNfRAD4G32JRW9G3Qbo1JkA3z0JhMxa1bjT49fcT3mZ9SK8SGjtma2AUcUMrgWULg9utDVMsQUVZCy8Gmno2F9IAjBliTCl3ISuVgWlBVhltf0xg0zGYASkG3197IXM/f11Lrnhc8eg4XMyKNwzAKRpA36oSYqxFOBUAK3Waizp71Mx2dqaqeVsJtK8pT8xWWloguV5LlgoPrS4PA+YGN+ZFlJy7orzkM9mNobH0UWsIzuN5DIPOO1VYMjKYw5C61jQPAYVlmbGB5M+Cgse9wVID5HN/4uZzBVzzePIPIGpv1iqdVo9PVRGS/jMNCh2K4CbzRm+LIA7uO04H1jtT9mOlXKjCmW0tjzl/CMoyLHHJ8BNMllE3BA4/v2M62M3eHmkbPFivEO2UsfT15nv6UdPFkde07qJjCkY2/0jmG1N/3vb3AunJviaWKfe4RN1FXYHcQbzP19zBiikq8fS7p9e1sZxheK3UusAVI9Ul/YY0xQHaZMudvwWrvqbrXInLtDRtS734Bm/7M+debLVucAFeN/QK56TTOnq5q5D9U/ELIenrt+4DahwfjiF3ILtOHniQpE3Z2LA2e7IX4QZ7HeHdAFHXGJra+jTEQie9/sYv7ntxzj//J8mqRXAgMMqWA93Hw+zJ0cu/4LhQdMfLIL4b3FDmRalWm91Vx9gbUoRyZq3G/iODg/OW1ztAQkVIqBtkviz+EFevoWjlXiCJb/67Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261021123027099003)(10067099003)(261021121427099003)(261102123227099003)(261022075727099003)(38350700014)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ED1KryE47fFn2wMKExpesE14Rvq8YmfgT/aPw/g3PLgOEq0ZPVoFqZYLZe1n?=
 =?us-ascii?Q?60yl8FhoTkUXRziD6ZoU2wcm4nDZIL1Eekn3B91uIu8992mX7giIEwWUpJKe?=
 =?us-ascii?Q?VDNC9dXw2WkcuIv7afrhhCmkw4V5gzH+U9VzI3czbmx1opWZbzDDg3x9Xw5a?=
 =?us-ascii?Q?pL0bV65Nkyg3LcGi95lVuJvFtCj3qj4AFQQaEQDFw+SIgv5NL1jpBvnt6+bx?=
 =?us-ascii?Q?emD4vKq+5gWVHs252hlCSzFNvdu/qgOQcmf6SS+IMd236yEGMwbV0MnO1brc?=
 =?us-ascii?Q?Hq34Jk0r3QO+KcKEd9V5+dE0aCNPCEdwaocUvH/wf1qSvBwaQxwOQSlB0QA1?=
 =?us-ascii?Q?MgTEKJnUo44LmC4fMkKVhLs/N36x4K06LqDvshc7XD9dsWQBr4/DzuzEAo7x?=
 =?us-ascii?Q?EA8gumHGwsDwjRYVbKyRdo0aRE940hC2a/gBinFSljpYuqJAFvR45pwTU940?=
 =?us-ascii?Q?yOWz7Agzc2zVjP56nB5lFdhqCiTiSZnOFg3k3XTUJU3jiIuplfFGw86Kro+T?=
 =?us-ascii?Q?XuAoBZQwMKl84nCReCLIOsagxsnYP4TA3T8bzjxSew5mdDlARFoSEX13ytFp?=
 =?us-ascii?Q?ZMPXmKBcjWLDZbfgkPu3NSX7PcUvoFQhtdMkfe6/+aAXgDPyz75WhIu/VHiS?=
 =?us-ascii?Q?iQGFpM/GtBklkDzqpn+RKnwEPe3n275JHNYBok8BUOOgHCVLBa1/WngjSPau?=
 =?us-ascii?Q?HqE4LjzudCbRjM5H+M+yeldrwekwycdL6MY4p/ntn8Kxr42O1AzGbL95/cvK?=
 =?us-ascii?Q?oSeluebU2FCLMmbKdLitm5raM/bZ+dwgBHZ2M8gGCHFxuqYAQ7Y8bKJk+frQ?=
 =?us-ascii?Q?7MBleUdf72DXUucRH6kNEQDuZu+PIpV2W1999dutHSHuN82YL3BByv0WuJQR?=
 =?us-ascii?Q?OEufpoABCMPG4wDKZt+KcIgkdPBqToRN1A3T4uFVszi0pmMChMLgTm7PXnrz?=
 =?us-ascii?Q?+I/Sl7xqdWMEtB/RHkC7lzOGxQ9lCDta0Tz6OMhsG0bxtwbm+3w+2/mYIGkJ?=
 =?us-ascii?Q?3F3kPqda1QhZCc8RF63/bMYv1XKYlJgIFKGTxb6uyYtNAdQBMR45dlVFv+9P?=
 =?us-ascii?Q?1kSgI2YZpdxCEPJBHttiJ1hCDgszvcGIapINES22HcufZmkqGNp5FC0Laq1X?=
 =?us-ascii?Q?+8Bu90SlICyCPG/xkokwvYF7fZpshdBxnQxH1e0j+EGN+w3rClXBIGU3OjMt?=
 =?us-ascii?Q?h+d1jOMZBVnWFvKIx42dGptwvcZEeNJXYBHixikZkYdSJaiSH7wrKZrifOc8?=
 =?us-ascii?Q?OQXr9wmFq7A6nPN4ePkQ14ubey1xtQqz4YG/fvdiDs5ImvsmxTcbFNHCbR7/?=
 =?us-ascii?Q?uDyRzBT4jUZ67++IxxICKc9r0B7fe1/X7/jIAJHMN0KLpfr2/6m3jchRuTF4?=
 =?us-ascii?Q?Kwrr0LVyeVygCLvnBsyJ5ebcng5icomF2rAOvc9ZHa2gHs5jfqtQwr8YyndU?=
 =?us-ascii?Q?pJSKNEp4HJDAjrLbj3tKILH6gIYJyGLh2D3ZmXcxr3eMb1DuAp27H0PZXsGF?=
 =?us-ascii?Q?0nDhNCFaGzo3pQUYWF/5X+BmUhAY4VAaFBX6BxGcFKFqssBgT1xnxHszOkin?=
 =?us-ascii?Q?sBpy9NpH4TYPebLWbt+A4ubWBdHmI3bZqXkge7j0wtpk1FXcAhVdsn/LDT/W?=
 =?us-ascii?Q?4QaVh/ziiU6YTeqEIR5+3II+5mk2E3gEavFZTSl3zdSwNzgXqhO2rLurvw6L?=
 =?us-ascii?Q?1lbfIttr+E0APuHnGWFTFfvdQFktz1/I8cOtXpwkFjfECxuLGGx33X33ckYT?=
 =?us-ascii?Q?3Fu9GoT9MsUFmm5aSnrTR3yWXu1dmTE=3D?=
X-Exchange-RoutingPolicyChecked: TcXfoiiSew8ixC4/glgm2n2G+qM+7JaIoKQmVvMAj6QzoThUz4ts4CEldTdYxuOQC9IasPAaHHFild5XGkzJCW+U4ise7eLh467iLS3W3WvfFhao6T+uQrcJOHrIabkCF3Bj7/stYyYJhAHvlA2um/R8yPBlWh2kBshdXc9wlIxQV52gv/t060bU7YOYGrmWiNnnuXgWIJYk1If2eorlOhSKLMFXRQgo+7Xm/vpArWBKf++8RslYz5g3T4SvB92DxGNWpKuHAxMy2gDSgsMvrgJrWiMJ9RFZ9VUiYx/mve+fYtWsVHbuijKUALIFD78DB41HKQcAR3qmCGDzn9fPXw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40cbb993-25b5-4a6d-4ad4-08df55f4fc42
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:04:40.3114
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nH2TAqb5teZBGxicO7EPj76IGIq4UbAAX/+87M2nzz8zlsTUOTkEFY4IhJG+fT34YPwxZI4gmdpHWXOPiHLrk0LVEy3D20dKUVHvGSIZ6r4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6303
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX0ZBjrS5gyg+8
 hBxtDB1wRKKc26cnp4xysO5LRP/QD8pEvjE8Cp7ioBZm9ScVCWOJo5FVJWzagxLFMxQvlOO0RT+
 vKgP5OMUvWhl4GDeXk/Xc5GAp+w3MQjG3ZmjhwI60FT6AwE3rLh1
X-Proofpoint-ORIG-GUID: 3WFD-AjQDZNkCcnn-Vy_-EjLLAFMF8Av
X-Authority-Analysis: v=2.4 cv=HJFWhYtv c=1 sm=1 tr=0 ts=6b1951eb cx=c_pps
 a=abZUFfWgJRaQ0xfFFz1/lg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=P-IC7800AAAA:8 a=ag1SF4gXAAAA:8 a=vbqt8YWObaADYMrP3jIA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=d3PnA9EDa4IxuAV0gXij:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-GUID: 3WFD-AjQDZNkCcnn-Vy_-EjLLAFMF8Av
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX6VpPoeqh+y+0
 Rip6YcQbu/rFCiYdSJSSuHhmXOH6d7r4nwH54vgyG6Ua9izgtoK8ws85hbtBPlhAfS6g93IFwTa
 Zul3j1nDi/qaJ6TFcwD94wwRWOuVQ/Hh5EocKvHiIOb+kPBNVw4HpiriMfBEAWJBdYJAAS4uDy1
 23yvdv0Y628LYlgA+G1/zOyDf7FAaMMT3ZXsKBv4gieVppvZ00+1V4CXj4mmA0rNHyxXCfnuf1p
 rSMEWpboPHVTnTwVRPqOYxr6+aIlGOGdzheKFkknsAMN0OJFHtABTWibE/1jW0O3bQqd6Rz+s13
 5ot3ajGOnlAk83Hh6WDKobhgIKfzTbT+5IqZWOvmuQiif9MK0gRCqePO0Gnrfvq72Z9IZ451qqZ
 4uxmcEixgZxmqZFVu2XctMIwwYUpew7si5K5xdNl/S52tgD7IGOghe09txYbTQ087p/WTYaHK1I
 dTY1WjMx4Q++Ojp+ZWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090048
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 13:04:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252386
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

Fixes [YOCTO #15061]

Ensure that cargo build successfully builds the binary for the target by default.
This test validates whether the default build process produces the expected output
for the specified target.

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 482cc0ad714e60adf670b07fdd5bd8b0255ab1f3)
---
 meta/lib/oeqa/sdk/cases/rust.py | 37 ++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/sdk/cases/rust.py b/meta/lib/oeqa/sdk/cases/rust.py
index 4b115bebf5..b4a8a1b671 100644
--- a/meta/lib/oeqa/sdk/cases/rust.py
+++ b/meta/lib/oeqa/sdk/cases/rust.py
@@ -7,6 +7,10 @@
 import os
 import shutil
 import unittest
+import json
+import subprocess
+import re
+
 
 from oeqa.sdk.case import OESDKTestCase
 
@@ -32,8 +36,39 @@ class RustCompileTest(OESDKTestCase):
 
     def test_cargo_build(self):
         self._run('cd %s/hello; cargo add zstd' % (self.tc.sdk_dir))
-        self._run('cd %s/hello; cargo build' % self.tc.sdk_dir)
+        result_env = self._run("echo $CARGO_BUILD_TARGET")
+        rust_target_sys = result_env.strip()
+        result = self._run(
+            "cd %s/hello; cargo build --message-format=json-render-diagnostics"
+            % self.tc.sdk_dir
+        )
+
+        executable_path = None
+        for line in result.splitlines():
+            try:
+                msg = json.loads(line)
+            except json.JSONDecodeError:
+                continue
+
+            # Cargo emits multiple JSON messages; we want the executable
+            if isinstance(msg, dict) and msg.get("executable"):
+                executable_path = msg["executable"]
+
+        parts = executable_path.split(os.sep)
+        target_index = parts.index("target")
+        path_component = parts[target_index + 1]
+        if path_component in ("debug", "release"):
+            file_output = subprocess.check_output(["file", executable_path]).decode().strip()
+            match = re.search(r"/sysroots/([^/]+)/lib/", file_output)
+            target_triple = match.group(1) if match else None
+        else:
+            target_triple = path_component
 
+        self.assertTrue(
+            rust_target_sys == target_triple,
+            f"Cargo built natively for the nativesdk host instead of '{rust_target_sys}.\n"
+            f"Cargo build needs to build for target by default not nativesdk_host"
+        )
 class RustHostCompileTest(OESDKTestCase):
     td_vars = ['MACHINE', 'SDK_SYS']
 
-- 
2.49.0


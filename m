Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32141.1796203246948185339
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 01:20:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=oya68aLz;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=67963735c0=abhishek.bachiphale@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B28CbQH417298
	for <openembedded-core@lists.openembedded.org>; Wed, 2 Dec 2026 09:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=wdm/VLis4
	822yRth+N2uN4ZOtUsBlzyKqsxtRNEKnt0=; b=oya68aLz6Nq7/KWNhBQ65JXHw
	RTslzVAacN3E/YedezLQoCM5CWptzrrMXvysFYIwopoDLLOfjWHMktGCYO6selNg
	1kK8+ydIVe5/OiYYxIE4/aZq+Fhpm5GpfJlmlMAn2pPSjqAAeRaCYHpPz1UFFmJr
	y7LGBPkJ+PZz40O9YK69DYYdcoRDbZAAeCmH4iofXxcCj7SmzcQnP6180GShkSru
	OxUDTRNS8Aad040DF7we67fptQGy8qwzmKN1rnhi+Zlvqovs1MY3sOszpS6IwyDv
	GXF9rAjHAMOioDmowavGhdwujS9qrJKGwU499W/dZhBEFedgAMmoj7IuQ1vsg==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023103.outbound.protection.outlook.com [40.93.196.103])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7m5uxgnv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 09:20:45 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UkaLAunoc+v4UKdIhOhRiETRomcAa97dFO7aVsCaqpHj8sl6SEJj3UBDM7eVw+aqholzzNzH4Nf+dcUHDc93hXETRv0IscW81yYOPUkbgDOiXILl4DJ7JlAdmmf4EIN3bOB59b0S1TLritHxbpznV2SitUR+9ZyJ2NJGvG4lYmN1EvX+DafNsMSGt79Duc1vepqCvzzQHUnCeXxDXvZMhD2szyAelz/mbTlpyXyuJMjn9OyTZzt161wLOdmq0hqbgfyeJ9IWTY3ZSI1XgLdGQ9vyzOTk9eUIldHR2LbmN2NQ9s005L69NLNSRmkaow7VSPk+9acwrLW5haH3Y3eABQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wdm/VLis4822yRth+N2uN4ZOtUsBlzyKqsxtRNEKnt0=;
 b=Ukly/gboStMXB8hwURDXrLWWfwFUNvys6YjFNQiMQXfce2w57w6XtSHYPNcPgPa1o0u07zVQ3Fqw0sYjfxmEhKf5Nl9XpFE8uKvxcrRYfU8MhA4GFTNdBLwWcg7gAA3SUdrfNJJK2gHHmk9nWFNKFHu29VC+S7xsXQhUFefYAfFQscfZMywl0e2twKYnb6aY7I2FRy4FDBtGvRjIBWjiX+Vtr7LLAgCay2A3Jerhd4LcIPjU6OA2U3w7AVGik2zbXNL3AB2OpmNJYpnrtNM/sTDx4aQ7wR4PbafOIjMSO+xtwr5h3AOjzzs6sIL4ChHT7GXdgGtY3NZOjKzsk32VaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from LV3PR11MB8695.namprd11.prod.outlook.com (2603:10b6:408:211::15)
 by SA1PR11MB5804.namprd11.prod.outlook.com (2603:10b6:806:237::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:20:43 +0000
Received: from LV3PR11MB8695.namprd11.prod.outlook.com
 ([fe80::ccc3:3fd6:58f5:927]) by LV3PR11MB8695.namprd11.prod.outlook.com
 ([fe80::ccc3:3fd6:58f5:927%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:20:42 +0000
From: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: Shiva.Komati@windriver.com
Subject: [blacksail][PATCH 1/2] ffmpeg: Fix CVE-2026-135736
Date: Wed,  2 Dec 2026 14:50:11 +0530
Message-Id: <20261202092012.672164-1-Abhishek.Bachiphale@windriver.com>
X-Mailer: git-send-email 2.40.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SEWP216CA0056.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2bd::18) To LV3PR11MB8695.namprd11.prod.outlook.com
 (2603:10b6:408:211::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR11MB8695:EE_|SA1PR11MB5804:EE_
X-MS-Office365-Filtering-Correlation-Id: d6d9afc5-e850-44cf-a3d5-08df50558952
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|52116014|366016|23010399003|11063799006|18002099003|12006099003|13003099007|260925021311599003|260925022911599003|10067099003|56012099006|260925021911599003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info: jRBI6aK9CUAYjz8S0oUVF/MqpqjDU+sqNhWYyuk4tkB3xeyKJT7h2wwTE3hSqEBpLPgSOCB/7PTzrMw6FXyHgyNwmW4TJz2QCZUrKAdf64SjTH5Zmd17sCOg+Z90CzEk9xfmBsF93jDvbPNnzldl0HfkIQTjLhWEOfclNGDYPc4jZ3g++lGGSvF1QtZT+VTnw/zwE40dSNMrUzhK9ODmcQnBnOpt0FVis7rt7/C6m88dDI4DRQ5QBi7H/quFx3NjYWNWPfynvk8LPiGXX3W76uls7jzrvkvHm2vlJ29WVGAAYBow5d+Xhjir0gXYEqkwhSGYzxXKE4uQHpTcrEtvqKGEWDeDodphWkSlH7xs+uQX+XDbyqN4qEu/dxov2UhtyNriwGorikgp/PMoj/YlPFhoMPLR+08zs3MPiIEhobgNPM2dzR4KkJctyRBDJvHTXRVomhLxT/giOznaa3Mdzh+1h4IwxLjxr4MLi8HlgQKfpoRz5q1rY5ubFBs5zYn+NL1vaYNP1CYIo7GmZSmKzNK+LpKBvt76BGDDB+6N5dybFSrGAIIrsjyWwrT5i2iAxK+CkeWW3MAyVYLVgWNEWFt47HmX30k+tRhZsO4LAZsp8JNOgRXIqYXYZfRLGQauLKCJsDQSbVHCIvcjdZYEqmLzc5HS0g+McPCdxkKdGNc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8695.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(52116014)(366016)(23010399003)(11063799006)(18002099003)(12006099003)(13003099007)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(260925021911599003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7V2Q/eCdLlLUTXAkpUBYplJ+JAFG9pa/IuoVSo008e3cf+ovySjSRvzvSpX0?=
 =?us-ascii?Q?yBmPvADNlqR69Yab6CrfX3Z4xpvx4MVLmbbtwdqLkjz0LybUieSQRXNZ2zLo?=
 =?us-ascii?Q?x8uXd+bMTmzf9qkHGiTp42GErZ03tpFji0WZnUHvrl8DvfxANxLVfzm31G0t?=
 =?us-ascii?Q?KNHFJwLygAEzyS3SssGbqPxQZTglkRFHLBWetHlZeupFwVkTtOPYbB9wzFGR?=
 =?us-ascii?Q?mpu29SThZVwO+uT5tMMNnVCInDZACTtA6YKHiTcMXM0qEAILtYiu098bDeb0?=
 =?us-ascii?Q?WYHkalIRs8UenYfW/jFS05Fh/CyQvz6umxbclkiLtHUNmlPBlZmGdIxuIexK?=
 =?us-ascii?Q?oQaT54Fs8pT/lYT6zpO0JWLnS4pA+wgb8gSnZVeYhFcQ85xj+nRaJJolKl7h?=
 =?us-ascii?Q?eMJIrVfUV1ngMuPUinoIsZKi80GDyPRyfR/cKGVY51R/m1nuJR16iGhKO6Fr?=
 =?us-ascii?Q?TOfEhXQs1VWdRZfWGUuqwbV8n9GheXNA/AtcQNgwze/9zeZwJW1olnmCwy9K?=
 =?us-ascii?Q?gGH6r060O7rY/OEHHf0r0c9Rn1dv4NAeVu8cHb2tGa5QpoU8B98BRxQiOBCJ?=
 =?us-ascii?Q?XX2Hbg4MGs14OSZIQWd+EXpZvRYKUelddsNZzl9IPcTpXt2n0Aq5jLXGEfTp?=
 =?us-ascii?Q?QhYMg6IKTqqn8DwHnhHB+7aTr7PHp8OxF3HO5myP3uHDlhpYT55ne501IW81?=
 =?us-ascii?Q?R+xq8ygWhKZNOuFf748JgIuJ2jCwUO5NVIF2Adc+eB08/04C150sJAR1moxq?=
 =?us-ascii?Q?8xCDDuOdIUw7CLUxZT0u81c+1RLG/GKkYyfzCfd4lCVEtLLR6+OtZVQL13ly?=
 =?us-ascii?Q?JFhqi6cZoj5E/lViYR+fUrSaIQKjMhZQEuLPeeqwzDCpM7X03aYBw6Qp/qD9?=
 =?us-ascii?Q?AGOXLqNbt+EO8zUwkqsJ16ibJJcaU8UxFyLd/HJsAH3D91x2tYGFIWC291/T?=
 =?us-ascii?Q?kTwEUAbTje9QUc3V5Tn8cmp6tvkX9/R2UCibqHSom/XPflN1UoBQMEnjSf1g?=
 =?us-ascii?Q?pJGJeHQPj8MtFFF9BdcLBNaz1CTYyNu1ec9UBp/K0ygiQSDqhk+e+CN/gNbc?=
 =?us-ascii?Q?Bu/kw926LvQdCeBtbt36GBeeQ7Y7qd2H4Vtwg+BLIwVy0CVujmOsfSg0d2Mp?=
 =?us-ascii?Q?Gn+62ndjmJg0MUhTy/neM1XELznYuHf5rynCitcTxQTRdJktabffKWMgE6aJ?=
 =?us-ascii?Q?QxghZKMVYoimpMs72PhOagusXMIwAAmoRnyxZldOYhdCGC08oMrngYzEJwrw?=
 =?us-ascii?Q?D/eHWMZNV60MgtLa4eMkah7bIrGl7Xngh/TRt8OrQptbOWDW09r7JNFJHbC8?=
 =?us-ascii?Q?ltrFaiYnVWgAIsWOL/HqgRq3UuT+ds6hJoz30/a6L2Lhfkp22NmAV5riJwPH?=
 =?us-ascii?Q?i2ja7ZE4Q41ykaHu+89TMUMXRfjy/XS/VjcK4Xr4kMTBZFQHRrfsptLzg9L9?=
 =?us-ascii?Q?aTeox0A3FNMKdI8adizu2kFrH6TXymONqgjjb0sEHTPkYbv5abETNGWDWroG?=
 =?us-ascii?Q?LXBqV0xVaihHMUHennWcZwBMC2BWCGNs6NJBSWbpVsG+3+TeCZ3MRb4sfynb?=
 =?us-ascii?Q?+pWOF2EwoA6bgoEAaYPZJJ7EKXk8aMP917O7fZjP9U3ziA3d+Z1wTQa2ONwJ?=
 =?us-ascii?Q?GZDwz00iu1KHIytpXFhstW0e88YbdHIq5zYZFnwrBXrwl9dhZ6Df8l/aKet0?=
 =?us-ascii?Q?Oo8Z9XJRFBUdyeG/7BGyI67Y36vLSf9y7M4oltCPKzUAnj8cMsuotcjrkTmW?=
 =?us-ascii?Q?JFfdXt8LciknibuUHIu0YO0Ecs20G7VszcYqmdHtV7uqjxG7ZgoQ?=
X-Exchange-RoutingPolicyChecked: Rl7XxY0IX8E9NTV8mhsxFyiYERBF/vvcD3MRtsljA8cY82ZXQZWqEO6MpQDIlyWkkkJjb0hOF8VKXSCqV5a8DUgyDR4Npneq74ZNttfeyZdN9X0CASoXB+jVqMV7sHV4X3lJ0GeJifaAFnmy/axkL26LBfBk8HIJ4CAIRxWND4OIB42AyffeGui02rnXId5TBY61ylbmi1sXGtWQ1r5/PvJIug9DBZZSwnwbDYtMtqQSMsxXwcKskKhMAw8UyITqVQhsicL/qe9cW6J6RxE2Q5xDvoEsMTnS0hs71kU8XlI0NTlBqeJsiLv1D9UVkxojQUQ71F4hxTyGTKucp2UsPQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6d9afc5-e850-44cf-a3d5-08df50558952
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8695.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:20:42.1372
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NYaf3WRmX17B4V0hxjmSJpbaPeML0to6SD1UFaC7z48I6CI24mqxNEqdU8ZSCvEpg7kTKc3+vhzj9VuT2KNXA32rlqiChqyh4vjErIT9p7o5A/tSyvwCBmSjn6DGk3nP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB5804
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX/cKsT3/62Myo
 zYjD1KiUfiGWha40+Qm6NN3odTlQ+HoLxrZ6gG+/bolIAm/vYPJN/m2b5w9rqiuGZR+lTDNXNB7
 I5eaO1rUP9Bce70b75cBsgvK3MKdZhFph+XPOOJOlqB8MBrjYwLI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX+1Z4DDmuWEni
 uOU9S6idkghw0p7GomihUEAn9lQN5pZglGG4gNUKGYt5JgGHaMAC9DynsxI9xMMUECFKW2/XrG9
 XwiyLviVYU2URTSQiKtjpmeubJcx6WzVMk33sanu7uTowfj3YJy9jlepAauGkhJPVMcsI77srcu
 y+aSf1NAW1s0TW4E/ZqaYDKemd13nYR+OqVRnwneAZxzMxwcT6Rsbu57NyhmWQ9mClnsWjx8jmr
 hq0JlckRMaAm4MniD9eq0zDHJHbio3D3UDvlFIrqGXlLOSe0u/pzWoU7q4KpBoxK4zD6VrCVKlU
 lo70gTWlAcLTUdCTA4xiv1w8D0CnZ1Ok5lwocE5AtwI7rI8ld/lHcS9QZnlG+I3YvGs0rxo64GS
 0w3N/GCW+NUzwh11FmZvqZLdagvbIAhpZHe6FC0TTHIuBPRAI4qwuZvMbd1eacxllsxTBe5JHNd
 qly7gUXQzIxIDrAfrUQ==
X-Authority-Analysis: v=2.4 cv=b5YncdGx c=1 sm=1 tr=0 ts=6b0fe2ed cx=c_pps
 a=wzqVpK3G+266qiwA4JElng==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22 a=PYnjg3YJAAAA:8
 a=NEAV23lmAAAA:8 a=emhf11hzAAAA:8 a=t7CeM3EgAAAA:8 a=hEZrmcNObazYDD2x4DUA:9
 a=HLUCug_QN4oeKp6PugZw:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: uXVbsnF4e44KCfFX3b2-PtReNYKq48hH
X-Proofpoint-GUID: uXVbsnF4e44KCfFX3b2-PtReNYKq48hH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020036
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 09:20:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251805
Content-Type: text/plain; charset="utf-8"

FFmpeg 4.4 before 9.1 contains a heap out-of-bounds read and write
vulnerability in libavfilter/vf_deband.c. Sending a 'deband coupling 1'
command through sendcmd or the zmq filter makes chroma planes be processed
at luma dimensions, which can corrupt heap memory.

Backport patch to fix CVE-2026-135736.

References:
[https://nvd.nist.gov/vuln/detail/CVE-2026-135736]

Upstream fix:
[https://github.com/FFmpeg/FFmpeg/commit/24ad423d908cd595c983b6c503ddb0ee94901ba2]

Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
---
 .../ffmpeg/ffmpeg/CVE-2026-135736.patch       | 48 +++++++++++++++++++
 .../recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch

diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch
new file mode 100644
index 0000000000..c362bd34c3
--- /dev/null
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch
@@ -0,0 +1,48 @@
+From 24ad423d908cd595c983b6c503ddb0ee94901ba2 Mon Sep 17 00:00:00 2001
+From: Michael Niedermayer <michael@niedermayer.cc>
+Date: Sat, 14 Nov 2026 05:23:08 +0100
+Subject: [PATCH] avfilter/vf_deband: reject the coupling command for
+ subsampled formats
+
+Fixes: out of array access
+Fixes: QJKTLuAvDBVR
+Fixes: AISLE-2026-0166-00123
+
+Found-by: Joshua Rogers (AISLE)
+
+Out of array read and write Replicated through UnModified FFmpeg with ASAN
+
+CVE: CVE-2026-135736
+Upstream-Status: Backport [https://github.com/FFmpeg/FFmpeg/commit/24ad423d908cd595c983b6c503ddb0ee94901ba2]
+
+Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
+---
+ libavfilter/vf_deband.c | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/libavfilter/vf_deband.c b/libavfilter/vf_deband.c
+index 2ff4fca6fa4de..6dd08dd10f80e 100644
+--- a/libavfilter/vf_deband.c
++++ b/libavfilter/vf_deband.c
+@@ -438,11 +438,18 @@ static int filter_frame(AVFilterLink *inlink, AVFrame *in)
+ static int process_command(AVFilterContext *ctx, const char *cmd, const char *args,
+                            char *res, int res_len, int flags)
+ {
++    DebandContext *s = ctx->priv;
+     int ret = ff_filter_process_command(ctx, cmd, args, res, res_len, flags);
+ 
+     if (ret < 0)
+         return ret;
+ 
++    if (s->coupling && (s->shift[0] || s->shift[1])) {
++        av_log(ctx, AV_LOG_ERROR, "coupling needs a pixel format without chroma subsampling\n");
++        s->coupling = 0;
++        return AVERROR(EINVAL);
++    }
++
+     return config_input(ctx->inputs[0]);
+ }
+ 
+-- 
+2.43.0
+
diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb b/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
index af92a0b0df..00ea6ab042 100644
--- a/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
@@ -25,6 +25,7 @@ LIC_FILES_CHKSUM = "file://COPYING.GPLv2;md5=b234ee4d69f5fce4486a80fdaf4a4263 \
 SRC_URI = "https://www.ffmpeg.org/releases/${BP}.tar.xz \
            file://0002-ffbuild-common.mak-ensure-target-directories-are-cre.patch \
            file://makerace.patch \
+           file://CVE-2026-135736.patch \
            "
 
 SRC_URI[sha256sum] = "8c3850283eb25fa026482078a04051e0be17347b09ef81a0849bec15a96e002e"
-- 
2.40.0


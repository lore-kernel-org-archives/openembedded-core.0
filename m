Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7590.1796118320745639598
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 01:45:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=OVi666DR;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=67952fc0ac=abhishek.bachiphale@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16e2G91675351
	for <openembedded-core@lists.openembedded.org>; Tue, 1 Dec 2026 01:45:20 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=x7qXOq5TE8A3MxEACSPXXYuYJUFmz0/cwAAuR8lh1rw=; b=
	OVi666DRoWOtIFKZSMAQig9xGnP8Cjh9C9wigfkBlIhR9vNIyTH2LvyQyEaSeFfv
	SkyHd3DnqkbFjTtNRLf8OueZu8KhrNh8AcS/kPNfMGMaZN/3x3BMRb27Y3XZuzeT
	SAuonuew4TPwhcPAsCRY0DeuWEQB9IX21Tn3GhFYsBh2BfXiw2XK3wS37tG5aLBy
	qJWKy6vPdrVVwt+k3hI7MYDXm5ZyF+p5x/ixfT1bQ5HACq+AgTIrdic+ZKblOfrw
	XDAgb+/3wdTL7pUKnzCbMSN8BB/M8EHmIMeOb/ih7ndUfFX3d2/+1Iw4l/Pxxjry
	6oDtcrrJCBUdmGxBiEQSaA==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020085.outbound.protection.outlook.com [52.101.46.85])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u4548vu-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 01:45:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xblWe3dVpFGv4cAqtTUPh9l9UVVSgyKYxa2buZrelvGDYJkvT1NMYsEQmHcX93qIdmU1lg0ChXb04/+9Y3vQQmVcdTLrYuRAFcxd404tfsV6adSWzU1r+nlcSG2qMR2aufUfflj1C4i2/p4I3//6l9VYU700YWLFh1CesiUmzYl6LIwPio8GGUCeW1Nr2ssSY2ucMAv6gaKPMLC0/6agMo4u5orqtbZTwDnZnVUU/1XYLa0vqqSrS3jGGdQKSIbsj3Um/cNr4g+0UCD31c5Le4AVnFurq9fG8pqSwuH/6gaKhIndtoOPcBCoJB8lsxlQYMLez/Zn2bgcIlrepBWZRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x7qXOq5TE8A3MxEACSPXXYuYJUFmz0/cwAAuR8lh1rw=;
 b=PU+9o7afp6zzWU2H8lOi4yc0n3FjV+if+KcH8gebAk/2bI2hFAjkIJfCqDfqgaIxg/FDqjvcX8UfpffEwuW6CIfN7rJJHKZH6Ll6/+FslrzfpAFiErESk56xqw8LTBpREcCmXOEWBIYtNffD7iHiejnkzzZAIpTpQBSk8DzUkSr3IJzF7dTsQ+j6oCN/DdAuhI1uYfzK+baXs/1Kjc+Cs3KdBdMqmZzPaduNaB5ymuJJoer17ZEPNlppvaBQw+AP9o/NsdqB7j3Q7YZ297XuG/R7/rxSm+5U3Hjx1RsqGLDGkcsH6iza0suJ/XWuRTlmuxyT23IM1TkDOD5z3B4AhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from LV3PR11MB8695.namprd11.prod.outlook.com (2603:10b6:408:211::15)
 by DS7PR11MB7739.namprd11.prod.outlook.com (2603:10b6:8:e0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 09:45:17 +0000
Received: from LV3PR11MB8695.namprd11.prod.outlook.com
 ([fe80::ccc3:3fd6:58f5:927]) by LV3PR11MB8695.namprd11.prod.outlook.com
 ([fe80::ccc3:3fd6:58f5:927%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 09:45:17 +0000
From: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
To: openembedded-core@lists.openembedded.org, sumanth.gavini@windriver.com
Cc: Shiva.Komati@windriver.com
Subject: [wrynose][PATCH 2/2] ffmpeg: fix CVE-2026-135743
Date: Tue,  1 Dec 2026 15:14:45 +0530
Message-Id: <20261201094445.4048994-2-Abhishek.Bachiphale@windriver.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261201094445.4048994-1-Abhishek.Bachiphale@windriver.com>
References: <20261201094445.4048994-1-Abhishek.Bachiphale@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR01CA0008.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::7) To LV3PR11MB8695.namprd11.prod.outlook.com
 (2603:10b6:408:211::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR11MB8695:EE_|DS7PR11MB7739:EE_
X-MS-Office365-Filtering-Correlation-Id: 978f88f5-18ab-46cf-3c73-08df4f8fce3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|52116014|376014|23010399003|38350700014|10067099003|11063799006|260925022911599003|260925021311599003|260925021911599003|56012099006|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|12006099003|18002099003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: t+DEhTkSNkgYV+YmTlD8KIyn9NInhCSozZ1JvjIrx6y2jXSxOTOMMeZrg7LEDOofyKREu7Da5L2Q2TKGY3wmVOuYk0cQHnJlZ5BoORjET61Z1tD9sskv+B0VextZN8SozjeNURuw7zG4CTI2zVAS/HbXKb+QAxk5Jw0/Kt16mSZMo+cwqf3Sp0F/OepqKVv1D4PGt1W0KWkexG/0xfgEKGnjkuMUiYPKSCsHN9yc3sxndlfjcMKlPC8R32heKckQyebwAs3M+AU25oAO1j0KP2Q0XU6L5YZaaoXuV+oYmYoaIQTvaGVqeXSD1ZIQGmBpVMm1NRNKQBRPljy7MlATmC0VoWw2EzmBVRhmMa5gog9Fhri0KFwFB0eYACNYgaPUInTWevSl28Bfq/bhkB/9rEwnOl5Jb7FeTLS9pthJbwgkDPF0PByoLWoHtA/Hb5/MHwCyXvddWBr205DlI7pnkwg3fX6m27MLQOF99ZaGgw4aRUjqbyMnv2tRt3/uWlci194b1Gb+fqOWVErUf5Gw7Thcof7HsFXtxW5ZVdvhiwSologhZN8Coi43iBIdYst7RxxkIsj0cUjLZnI6lKeq1YQub4JkmqMgKNDGwHFka2HzLLVCqunSzuRm/n9DAbYIosgOMzawhH0aM2+qtgp7gMPqh8irJBg9Bq5Ai8Ke26c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8695.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(52116014)(376014)(23010399003)(38350700014)(10067099003)(11063799006)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(12006099003)(18002099003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TZpE+AZuVcCSvqikQKgZoIpS6Su8MMERxE7sJpLRMYlaKTESDt7E/ekVycSR?=
 =?us-ascii?Q?XDHxERdPyL6lyZVT+nrPY+Nfv1EHFjWsp9XOTA8h+alkRytDV57WW30VL+P0?=
 =?us-ascii?Q?mVXzoW7/S+TwSxXtPPAkqfhaHAbO8+hPYqQoWZszLlslFat/+fpBiF4WqWkb?=
 =?us-ascii?Q?n0SfWvzqpgrYsuKqMFpenmllhG/vddlIlKqEprm8ij3Z521FGjRY3R/Acc0Y?=
 =?us-ascii?Q?kbpyVSI1UZJlA42SS21haLbY46tFBznSb3GMk/NsG3+fhgJj5hxWoZe4Kdvy?=
 =?us-ascii?Q?9of7qUcONeFVgDi5qIFsr2/v1nWijVhZAEuSY8HzAHV2TCnu5zsvAzm9bOy1?=
 =?us-ascii?Q?a9kSRMXnFxu9siP+1OueCGhnjkI9gysDdQ6W3rqiflsOK9jw2NdrpmvP500I?=
 =?us-ascii?Q?X5358CehSxLAxcHNQT3sOZsmRDeJVhdTemcwnehQpvLbtqYR6dyuNWfHzkkr?=
 =?us-ascii?Q?AeYcEGVzMz5aUym/5kXiO6kCP0fQna0MSbLc12lpe5ftj9L/fBw3nK2pA+b+?=
 =?us-ascii?Q?ljS+0G8tuf4Uc9aDN+QwolHp785J5xA2nobFj7GkARtA99313dALAinB+G64?=
 =?us-ascii?Q?UGTjbUJ2BPZ8NtT4pTkF6+LEajGqXf4gUOHXyOUA2yF6XRSraHtKOKhvdXlQ?=
 =?us-ascii?Q?Zlv+uyQYNHY6i0v27i6wTwoWePVnLnR195izT2wf5PPajF7c9XvixRZeS9Wt?=
 =?us-ascii?Q?fRXvllY8GhEoleJEiIAHq3QArYo0DOuPwPNq+OF2Y5ZO050YNlsHovQtvqEY?=
 =?us-ascii?Q?iCqo1r3nz+mWYsJ4iWRH73dEYUT/Vmt5s3g874ySugnI1Hk30wiGnpOtp91x?=
 =?us-ascii?Q?qP0Sk4wQN+pQNDmO66WXTKK0QSvjr8BUIyW1bWGfflCQeyy36R0c+1CVxIoO?=
 =?us-ascii?Q?cGnAOFrkS4Dm/QDspKkXUxQ2g7h7ofwj9pSYlSzUSeTTDNQT6xRKwLKYG1Yl?=
 =?us-ascii?Q?Q7eRG67N4+nZars/nutXjxFGn7/ZabrGadJmGPJ6g55hE9RNBhjeas4yDEOU?=
 =?us-ascii?Q?+wxbDIe/ztRmeWI6clbDY+qmIz9XDXXgQk3P6Hd9A4VbVHlPvo0+uBv+2jkW?=
 =?us-ascii?Q?+u19/T+GkQqY/z/2k7sLdRM9EqYVDfsyBE5QWh5hIBK8kaKsebBhUgji9n9q?=
 =?us-ascii?Q?UqRA/V0FnwqOVd5jrZeiD7B6xQ390nCF+BN/xYrJKLMuf8ChO5s/UmxsGirS?=
 =?us-ascii?Q?/opCRlWnUV0CAl5WsPuIqXHQoZQslCg8NMIGV0G+fivVtpzMv/T2l9Rs+14U?=
 =?us-ascii?Q?q+P2CKU5CZWS9oK4mzxEy0nCWp/LkPQ/aJL+MR2JFms8sLrn2uCvX6FWQyHl?=
 =?us-ascii?Q?vR555qlorqo74m7g/sHV4xfkdFZOHZ0ycYhHGU22sKmY29j/tscccXqYrY3x?=
 =?us-ascii?Q?5nxrrtP+uNXj/Wrl45o+8GzX6sE3yY31w2MmKYvuNQvp5v7MJIDV+RfPZR0B?=
 =?us-ascii?Q?WkbQtUUBN5P+jF+0lap93jfPr7n6usVVUZe3OC+V6MP/kVUlVLJ1gRodj8IJ?=
 =?us-ascii?Q?w4mdqOWUShCKQgT9knG1i+IoWOzo+CyrmsGzsmAQnYC3Di9Q/IcHcWhNTzVS?=
 =?us-ascii?Q?O0gCa6o0qiO6nOM02Su/wLUBRli4mRSfGtCczKQnt6U830iP1MZI0FSCHbM4?=
 =?us-ascii?Q?ZKy5fCJzWvPyKD8GynmpqHvqCvPJ/sxx27dmrapBYeDL/R9vUvLF6J4wJWMN?=
 =?us-ascii?Q?W3Y1p2eE5PrE/2p5aFKoUg+nZ4pj4pvz5kI2Oh+/Z16o2oml4uwexddDtaFf?=
 =?us-ascii?Q?u8xxDw5zJqhQYMGO2IH4ozuYuQcaxtz1ZkFM+NggMBh+aQbEzRUp?=
X-Exchange-RoutingPolicyChecked: kLCV1i0GsNGDVvcBf10Tesr3WAGcFYPTx/MxjT4EffuYglT3NLBGocGlwFbuxUxAdiAVrFDegp20tZN6jceI7nHd+eD4Enk2i9WVXIu66Fu4WnnM+V43tk3DbhG73tEqC+hYemi1I2lYpZJrzmfIcRRQD0Yeho9j7KSxrrXbyalKE0px1wJrG4BSwN+P064DyYw32yBiOSOetZD6KvdRT8p7O7lGSdQl64BsKUf1f0K9QKAe4qKi9fX9GWQSwREqA6a+mNLd6OaycU2Qp3Q2pgUPH0OjNskxQ7IIwMcTAWQ2Z6SZddLZsQ4TVSEpOtMbhYUjq4xfDSa6DiKRta6c5Q==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 978f88f5-18ab-46cf-3c73-08df4f8fce3f
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8695.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:45:17.2060
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dZP/Q7TVpxh8s1m6IbXXB/KA6UqiIPKkX5vN+SYA4eY1597fKsy+bXLdwWONeKScmVCw060DNqMlBsstjlFEwFe5dsvegbItNt1rwW3UO2QE3UYSHQTJsb3Rbq5sR34p
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7739
X-Proofpoint-GUID: A6oieQTi9F84Zjgq02McG2ypMq2qAwxf
X-Proofpoint-ORIG-GUID: A6oieQTi9F84Zjgq02McG2ypMq2qAwxf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX6LGYiFLwUV9e
 GA5GpM4LjM59BgsqHXVbevve9qMNnVCmCJQLQ5UyvavFxGz/muGPOa3FsDHbMe+qFhFnzep2oVx
 VwjV32cJVxWAUtxNac6oao4Ozs14qj6nW0F2svfhRHApv4yxGOV0
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0e972f cx=c_pps
 a=NH0nRcagBPXjbvxaFUBjlA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=PYnjg3YJAAAA:8
 a=NEAV23lmAAAA:8 a=emhf11hzAAAA:8 a=t7CeM3EgAAAA:8 a=QVYD33iRhbENdOV3x3wA:9
 a=HLUCug_QN4oeKp6PugZw:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX7fxyGf7B2W38
 mTYx2rR/s8IJC8AhahTfMhbcnmmL3OaFtvjtqI9Y0me461gnIZmJKanaFhk0gR+WAsgDUsnKaKO
 WqXC69GcR+BPEcjkxXYkQc/PPszius/cHn7S4of257ni5oUmIvWrWMcwuxQTDU/dKL0T6Ye+UiP
 eV7aIHymeOMfGxjYpNxL/lnQx4IWvHfeJr+S95LN/5QR+Y/48arUcjU8xBxcOfAnLd0I/9t5Plg
 qD3uGPgckEVUvEtYIvqeEb4nlM02tV4h3CsriVzaHpGxsu5NOWpk1x84ubXekciNli93+R0xA9b
 vjy3DdUXwRyWr184i/4QAOEfnBFCpB+BfjC7CuLXReZuyyVB0rvHNCKg7GEHi9xpVn4DSlXIgnN
 ZzfHDxWZgNsXtmNCxNY8baQ2ZMs7BSqcU84WFhJ96JBObxDK6InYpOBp+6UAbU6gDtn9/MW7qtF
 C6JRq4YkA/Zx2OgoTTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 09:45:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251699
Content-Type: text/plain; charset="utf-8"

FFmpeg 4.3 before 9.1 contains a heap out-of-bounds read and write
vulnerability in the dynaudnorm filter. cqueue_resize() miscalculates the
gain history queue element counts when gausssize changes at runtime, so
gausssize commands sent through asendcmd or the azmq filter can corrupt heap
memory.

Backport patch to fix CVE-2026-135743.

References:
[https://nvd.nist.gov/vuln/detail/CVE-2026-135743]

Upstream fix:
[https://github.com/FFmpeg/FFmpeg/commit/3dd257f99b5cdc1bf38e1cadff1e34ec559c7b7c]

Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
---
 .../ffmpeg/ffmpeg/CVE-2026-135743.patch       | 52 +++++++++++++++++++
 .../recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb |  1 +
 2 files changed, 53 insertions(+)
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch

diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch
new file mode 100644
index 0000000000..301cd636c4
--- /dev/null
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch
@@ -0,0 +1,52 @@
+From 3dd257f99b5cdc1bf38e1cadff1e34ec559c7b7c Mon Sep 17 00:00:00 2001
+From: Michael Niedermayer <michael@niedermayer.cc>
+Date: Sat, 14 Nov 2026 05:14:09 +0100
+Subject: [PATCH] avfilter/af_dynaudnorm: resize the gain histories by the
+ change of the filter size
+
+Fixes: out of array access (memmove with negative size)
+Fixes: out of array write
+Fixes: ArUvqAYbevNM
+Fixes: AISLE-2026-0166-00680
+
+Found-by: Joshua Rogers (AISLE)
+The out of array write was found during triage of the security report
+
+Out of array access Replicated through UnModified FFmpeg with ASAN
+Out of array write Replicated through UnModified FFmpeg with ASAN
+no further issues found with 3000 iterations of a random gausssize command sequence generator
+
+CVE: CVE-2026-135743
+Upstream-Status: Backport [https://github.com/FFmpeg/FFmpeg/commit/3dd257f99b5cdc1bf38e1cadff1e34ec559c7b7c]
+
+Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
+---
+ libavfilter/af_dynaudnorm.c | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/libavfilter/af_dynaudnorm.c b/libavfilter/af_dynaudnorm.c
+index 938f99f75ccd9..9bb77d96939d9 100644
+--- a/libavfilter/af_dynaudnorm.c
++++ b/libavfilter/af_dynaudnorm.c
+@@ -259,14 +259,14 @@ static void cqueue_resize(cqueue *q, int new_size)
+     av_assert2(q->max_size >= new_size);
+     av_assert2(MIN_FILTER_SIZE <= new_size);
+ 
+-    if (new_size > q->nb_elements) {
+-        const int side = (new_size - q->nb_elements) / 2;
++    if (!cqueue_empty(q) && new_size > q->size) {
++        const int side = (new_size - q->size) / 2;
+ 
+         memmove(q->elements + side, q->elements, sizeof(double) * q->nb_elements);
+         for (int i = 0; i < side; i++)
+             q->elements[i] = q->elements[side];
+-        q->nb_elements = new_size - 1 - side;
+-    } else {
++        q->nb_elements += side;
++    } else if (!cqueue_empty(q)) {
+         int count = (q->size - new_size + 1) / 2;
+ 
+         while (count-- > 0)
+-- 
+2.43.0
+
diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb b/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
index 98e7c86906..1dc7317c64 100644
--- a/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
@@ -45,6 +45,7 @@ SRC_URI = "https://www.ffmpeg.org/releases/${BP}.tar.xz \
            file://CVE-2026-66041.patch \
            file://CVE-2026-75143.patch \
            file://CVE-2026-135736.patch \
+           file://CVE-2026-135743.patch \
            "
 
 SRC_URI[sha256sum] = "6136812ea6d4e68bdba27e33c2a94382711cdf4f8602ffef056ff792bd6f9818"
-- 
2.40.0


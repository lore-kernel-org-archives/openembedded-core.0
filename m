Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8570.1797420587912728283
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 03:29:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=Md7aHeWU;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68103e815a=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG897tC2487490
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 03:29:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=a6+gEcWQQ
	IM9GiqeTUE2BEwo0pnOLI8TQkztRf8xqaM=; b=Md7aHeWUujTPZtxYtV/28WCIB
	IkTnIGPBnXreNjDb2owjSKxMpjQ5H+8zAPfLrgvGm1XqW5jzttpQDqGObG/ORbQE
	gx0eJ3mdLXM53r4gfk9NrHBlccRiC05VGdzlbZ3kOjqOBiE9OVG2U33uYy6gfVbx
	zcn32MoIqpY9eWiaHxvj+PtKW5u6YAcgJM6m3MvND5b7zDFOVjU5QkfV2Jbm5yPk
	uE8x5EuUuolfsLyPUS3x6OX7r96/0DuJSHOyTA/RvRki9GlmdEfgKHh8dafEBRd5
	znpMzeMMZzZ0K2arNsyOZB5x6GTk/WI9Jd/ll4mL6zLhZYcfxP0YFVwpcIndg==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020119.outbound.protection.outlook.com [52.101.201.119])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh6nhmy1v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:29:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uc9k4ZQrpV8hZRXzqa1ul/c/5navY1khIvxUzR1uaPfFP74R83mAii1+TsDlrq5uDHl019B9pvc1yHqzCbLLRdNT5DCTcCjlsLxtmG7e6xSZcvNOAmAOgYBBUUDuR9JcZnDOwh1wlkZDPi4BEdyrkAJ5P5rn/kuc6/dsDYjrrCGo7VEJNYcrqmugaMHoibKm/hOq3cfRKPM2uZc/o6mRdA4/WWlw1cpa22OZLbALpjuMQ84WkxjliseOvD2+DXnEqpv/5nIfn3grfe1H07aDsP2a0ASLQRwXTq2aE27qSGf0JFKJSUyjuvF3Um8rMwl4F2VWObs/pd5SiO2euyDM1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a6+gEcWQQIM9GiqeTUE2BEwo0pnOLI8TQkztRf8xqaM=;
 b=xQ7H3DYoevzQgfwo07vQm2qamOkPgit8DwFsSsKzkRfVtD12JMZhXqBak05dqa7bOJAjKJCNUWNM96/v/SOq0gGp7PpVrQlopj/wppQjMztpQbL/1ndfcW7iht/me5TzX/+HuHhreiIoBgZFhiSUUcb1evZQBHo7FOAFl0hyHBd2spUPeYE1Nbq7NIRsO0nG2nySz6J5jMmF4vkk33B1OFN6u0ETNmSn6RB6PjE2HqbgevlND+hOYsrdmODw4adZ/mlvLdcGz7kOF/QpMOCs34obWw9gXHHqXhEgJdk2BK1U83W2ufczHbdHRip/kinSu5y7wWg7NSnyzrJwNM0dcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by SA2PR11MB5017.namprd11.prod.outlook.com
 (2603:10b6:806:11e::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 11:29:44 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 11:29:44 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr, Sundeep.Kokkonda@windriver.com
Subject: [wrynose][PATCH v3] gcc: Fix for CVE-2026-115455
Date: Wed, 16 Dec 2026 03:29:21 -0800
Message-ID: <20261216112925.2626010-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Type: text/plain; charset=utf-8
X-ClientProxiedBy: MW4PR03CA0155.namprd03.prod.outlook.com
 (2603:10b6:303:8d::10) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|SA2PR11MB5017:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b537d9a-b9f9-4168-f1bb-08df5b67e242
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|18002099003|38350700014|10067099003|260925021911599003|260925022911599003|260925021311599003|261021121427099003|261021123027099003|261009221227099003|261009223027099003|261102124527099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|6133799003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: wXG1OlcSEUhoOBvU2axSYzFbTSzImJLZllk6/ksmUynIVSIrBkUwdILetqH3dwzr9JcPy2YEnLxhwBoAwMHZxgU0qGHlUtUTMcpQljIV2Ek/OvDWT3BKzsvjJxCgMqBF2b3MLjsv2yaHKyfUDAdcukk3hNGUHXeekf+DREDFlanQ8iYiQLFFjq7HQAjhTdC93gjPqTPxFK/vglqnt5WWQC24YNbHxJewD7jET5di3Ii8mdUrv2f8srsQOgtjRExDS85wdhmbsVYHlpTLbt8Q6lfiajsZulJb42WVcrxpoH4va6C5On7qv+I9DGC8kjWdqT1ObGm3zXSydk6Iw4EVeBO4dL0J8VfZPLNeV+v+oNwturALnh3lRZ5DQpm/I11tjjcctZibxRRkBY+KbvJJOYN21+A+TrMC1m/CJy48abgr3e7HaMOMAehOo29dSwnzqHNL3OvYWhZtzNIFRKpuda/H5Zl6imFJvOCg9JYaIgExVDsBxPXOLxr8yVqKZdsTntAJHZahkVAHUclpvEwQImEQYTYxOT1iEH2NbBF57BFh0mXVUBp/3i0TuOt7OFuyGBeUN10FU0zRFuWpiWhSMTYOhESNto4eOY0W5p7XC32WSCcrUcYtcBMhDJGxZ8d4rKo54xz8FupS24Daio0Rh2vcfP98bFSaPi9yVolJzh4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(18002099003)(38350700014)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021121427099003)(261021123027099003)(261009221227099003)(261009223027099003)(261102124527099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aDZnZEFxMlJPanZYcDVQY0R2RkxrSUFZRzRvby92NnlURXZkekdERXdMYXNG?=
 =?utf-8?B?a2FzMnlQcmdXd1ZHUC9WNE5hdlFoNElUQ1d2NlV6RHo4bDZKYjNDRWw1SHpV?=
 =?utf-8?B?dzNscENDWDI0b3pVWTlLazYrSnJlZDlFeEc2N3dMZmZTd25TQ1U4N0swNldi?=
 =?utf-8?B?VmMzRXBEOXZZcWlEenFReko3TkMzRnV0K0xGS1B4bSswL3YyN0ZnQzBjQ2tW?=
 =?utf-8?B?cHBMYVpSN3lyR2tjZ0xNVlR0VUFvWU1qQ21ERU1JY2w4TFMxMXNkcW03dWxn?=
 =?utf-8?B?SkxvZlBwOWJwbTUrQVUvYUROdlp4UUVGMHZ6MWt2NU54Njc3YThhNjU1Y28r?=
 =?utf-8?B?WFVtSmxuMWhncUo3QUFaaFFpS2FsTDFoVXRlMzU0NVB1OWg2MitkSDU1TzRs?=
 =?utf-8?B?dDlHYjRRQUJ1Lyt6NVJOOE1sc3lQcUxaZmpEZElmeGRxakQ2eUkwWVJITTFi?=
 =?utf-8?B?UGdIbkRPd1Y2S1FoK1hpaHNka0FETEVqNmdXTW1TSXQ5RmhQaFYwWjBJc3pl?=
 =?utf-8?B?Y1JyNml6UGxwcjRyR2JrSUFQNlF1TUVtWVlUREpDUXFiaENKOXIva0I5UXlU?=
 =?utf-8?B?bTdNRysvaldvaGI3ckpvWlVQNzYweXA3cjNwNkE4YzlpYnpMcjFrVnh4UmJ6?=
 =?utf-8?B?bnNjTVB3Y2VhbzRMTGM1VEpsZkNTUUw3Y0J4Y0JIU0pSQ1JkK0VHT0greGh6?=
 =?utf-8?B?a2p5VmhTNVlOdlBPSTVvRFZxVVpVcjhGL0Y3Y2ZLNmIzeFdLV2F3NWRGZ3Zi?=
 =?utf-8?B?Zk5CRmxuVitIOEQyK0VxZGx6OGh5TXoxcFh4MUtKbURnSW9IVWFSTGpLUEQ1?=
 =?utf-8?B?aEs5Q1ZyaGw2L3A3NUdxK0FPWmkweWhwbUtWbUVQdEhGYW1Fa3NCTThKYkx6?=
 =?utf-8?B?ay91b3ZHSjVKYzRMOWpiT2h3OUdvZ1lXYUdnZzZPejN6WWdHWW9sSmpWQ2VN?=
 =?utf-8?B?UjZudUxzOWEyczF4WlY0YVFSb2wxdzJjUkNRY3BjM0VLNHFtSWFtUWgweEpO?=
 =?utf-8?B?WXpNTXAvUWpWcEZSQXFvKzYrNmVXczZMNWxHMTU3b2JNV2JyOVVSWjIreXI1?=
 =?utf-8?B?NFhFSlRrbWhpSlB1NFVNNlA1TGhnaXN3OVNXM3d4b3hEZ1hibjgxV3dueDVz?=
 =?utf-8?B?aTdJNHR2WStBdU9Dby95bmJmcW5SRVA1NFlWQWpaKzFNaVNlMHN2N25aTXRD?=
 =?utf-8?B?NEJ3eFRlSGlmYTJQVHhRcUZnc2RCY2c0NHExVzFyTDBUbmRrQlFmWjJObTAz?=
 =?utf-8?B?aDRSQXB5K0lhQmMzUGpISmpVeDRlVXVHTjRUdVEydHBlNDNXQUx0SFI3QXEw?=
 =?utf-8?B?WXZ2cEJicW43VktObjJUNVRLK2dLMFo5WGd4ajR3TmVPR25Ha2N3cUkrVUtY?=
 =?utf-8?B?K1NHeHdjVi9iSy93SkR6Q2x0aGRJdVQ0dllSMDJqSHduUW9ydmg5akt3Ymk4?=
 =?utf-8?B?ZktVOXFFR3hxVTR6TGlKb3pIZkkveDI3RnVGSXZ4Sk1JWmI5WW9DbFdIVSty?=
 =?utf-8?B?allCWHdoR3VzcnQvL3c5OHdlbCt2SE4wWnp4UEhjRHdXeXlXMjN5b1RsQ25s?=
 =?utf-8?B?Z016SFZjL0lTSmZNR01kMnRwdDVzdzM4bDBPUllXc05QWHRlYkxMN0tqYnZ0?=
 =?utf-8?B?bVJ5QmlPbjVMN0ptWi9WZWFrTmxvazUrMVZKTnhCOG1xS0pRN0RNSTJjZDBR?=
 =?utf-8?B?ZUVINDFsQ3cxS3BLcHJnaFREMmdiK3dveUFKTVpEOVdQQjVpcHBLcWJET2pC?=
 =?utf-8?B?bk0vUzRpTXpBNXp3M0hIWmNLUWZHK090SDBxODV6MmwvVHptaVFtR29wK2h6?=
 =?utf-8?B?dXUrdFNTd0ZLb1RBSHJKSmYzNzhMeXA5Sy9nT2pKWXA1SEFZa1ZaOWRad3pU?=
 =?utf-8?B?S3VuZzkzUys2QktxTHd3M2pmSjZ4Q254YjBWZW53SDFHZEZJanpiMUdmLyto?=
 =?utf-8?B?REJVSnZPVnpvRUNWUWs0VzdvbGhpSlVSMUc0Z2QvVEJFcUZvbzNLOVVXY3lt?=
 =?utf-8?B?b21xbTJURmh6QjZwSzd4QVIxK0l4QTdCSkVqWncxeTZncTlrZ1hmR1R2Wlda?=
 =?utf-8?B?TFMwSExpZFd6L0JNL2FqT3NRVGJFengxdGxpZmF4clF4VHFlYlVja1RkRlZJ?=
 =?utf-8?B?RVI3elJHWndDa3lVS0JPQ0x0a0xLMGlpN3M5OTdFYkdxcUVVS3crTml2RnhL?=
 =?utf-8?B?T3lpQXRWYTFCL1BQV1lhV2h0NzFKaDR6MkJkN041VGMyb2VOZWptSUdxT2dj?=
 =?utf-8?B?aXJWQjcwMzlJOGFPSHZvOHhodzlSY3hhNjFvODZBRmVrdlBSVmdQN1NHZ3dT?=
 =?utf-8?B?UlVGaUNNdk9zNWJxMjFHL25xck42OTFyb1YvOVJaWXhwKy9lVDVMN2pZbmxu?=
 =?utf-8?Q?ECGQlDby7lXUPuqo=3D?=
X-Exchange-RoutingPolicyChecked: NZhDhbKql6v1ULxK2jVbfA7CtW4vf69BhDJ3iVN0o/tOJgpIZlALc1WxS2dcnlt+mcsm3826U2mX3P9iN/aIVpd50C955IBpBFhTzl7rcnPsnSYF64c7Yttou0r2DtASKcntt2BAeZm1Vpps3GL5LF2Ze6NW3nYcAkVQW91QWDkBMAMWmkLXrOjfZj+Yy+5rknte+x/w1P79KBzG78WtDtQhE6giAb64QZ7Rtcc9DFycAYm84JwKfbY5fwuRL5PGB49uMU2iLRPMpIkd3c+3M2xhqNtH4gHv9AIdV++Q1wIF2XSDHJ+XasgDg5mvSP6aoYMVIAj4HmgT2tsJf3GTag==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b537d9a-b9f9-4168-f1bb-08df5b67e242
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:29:44.6845
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LbKx6M+tPFIuorJjWxW0PYLsyAguzfy8mZuawQebAvatiZFzJELf7kGjsomL5+ilJ/i2CP13aT65vpLwaaiSh8DQdzRg6nEuXBd356vBFnI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5017
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX/Tneki6ocFPP
 8LNOuTVQ91lugsyXU9AaiM21mn/yhIQOQhJD+lmhadp8v6c3SEpfy4T2vR1pAIDZcZnH60OrX0M
 wYApPXxpHgs4YFH3W6DOaRTMJKYp+8bXmRDuNfdVo5BDXy3f76GU
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b22762b cx=c_pps
 a=j7k210cWVAfXhyiYu0S74w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22
 a=PYnjg3YJAAAA:8 a=mDV3o1hIAAAA:8 a=t7CeM3EgAAAA:8 a=20KFwNOVAAAA:8
 a=dDKyn1YTg480ebcgj9YA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: q78nt_0cCOnOsIt4TDpudodbASNnfp5i
X-Proofpoint-GUID: FgTff5Esfk4NxGukYv8uBxsv9wPdwG7p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXyyeucgswbUa5
 32d9j58RUM3ja3HRcr129wbn+E/aFNBzH8pdSuE88GpeQXSIswqRRKScUojtClx5AYYEp/5IxCJ
 5v4y/8B6Jw1UwgzR/eY6e/M+jkyzOrWMPRS7P5snQ76W6J9qLeVznRZsA01Gt/4yvE73kiCVJ4J
 PyavWY3qigMws1gd7PwTp+vaTv4sCIxvN7yhQ/5fgdigsm+dA1RKcTIqaOfg9ljlOdCFj6Vm+G8
 1iugY08If6tDBElGdi44xwp2F5F/W+ZKEtFtx7Aa0IK2Ug4a4tA1kB91MSHFDF9XP8qqRC+5s4+
 wBYsec9mJMLpWULgL6CRQ+/lwxaZzoynmx4iFs8JAnnAu+S66dAecwljtRMsW8SJ8pTYmYCx6x1
 JA4KPy2xDa7uhEV0alADNlsR3w8+unkFGP78Cx4mURDwjKJUXoF7Mq6bYktJC4AT4UfbxASzB5M
 FGjw+wfukc2tZhWyjxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160045
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6BG897tC2487490
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 11:29:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253083

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix stack corruption in std::bitset stream extraction [PR12437=
0]

The __builtin_alloca argument didn't account for the size or alignment
of wide characters.
Replace __builtin_alloca with an array _CharT[small ? N : 1] which is
used for small, or a heap allocation otherwise.

References:
https://nvd.nist.gov/vuln/detail/cve-2026-115455
https://gcc.gnu.org/cgit/gcc/patch/?id=3D2ffbcde8634f69ae6086e2677bd90ecb=
ad687f9f

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/recipes-devtools/gcc/gcc-15.3.inc        |   1 +
 .../gcc/gcc/0032-CVE-2026-115455.patch        | 141 ++++++++++++++++++
 2 files changed, 142 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.pa=
tch

diff --git a/meta/recipes-devtools/gcc/gcc-15.3.inc b/meta/recipes-devtoo=
ls/gcc/gcc-15.3.inc
index f32efb51fd..a56ae0f535 100644
--- a/meta/recipes-devtools/gcc/gcc-15.3.inc
+++ b/meta/recipes-devtools/gcc/gcc-15.3.inc
@@ -79,6 +79,7 @@ SRC_URI =3D "${BASEURI} \
 	   file://0030-CVE-2026-125709.patch \
 	   file://0030-CVE-2026-115456.patch \
 	   file://0031-CVE-2026-114691.patch \
+	   file://0032-CVE-2026-115455.patch \
 "
=20
 UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch b/m=
eta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch
new file mode 100644
index 0000000000..24c4e692cc
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch
@@ -0,0 +1,141 @@
+From 2ffbcde8634f69ae6086e2677bd90ecbad687f9f Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Thu, 1 Oct 2026 22:50:13 +0100
+Subject: libstdc++: Fix stack corruption in std::bitset stream extractio=
n
+ [PR124370]
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+The __builtin_alloca argument didn't account for the size or alignment
+of wide characters.
+Replace __builtin_alloca with an array _CharT[small ? N : 1] which is
+used for small, or a heap allocation otherwise.
+
+libstdc++-v3/ChangeLog:
+
+	PR libstdc++/124370
+	* include/std/bitset (operator>>): Use array inside _Buffer
+	instead of __builtin_alloca.
+	* testsuite/20_util/bitset/io/input.cc: Suppress pedwarn about
+	C++14 binary literal.
+	* testsuite/20_util/bitset/io/wchar_t.cc: New test.
+
+CVE: CVE-2026-115455
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=3D2ffb=
cde8634f69ae6086e2677bd90ecbad687f9f]
+
+Reviewed-by: Tomasz Kami=C5=84ski <tkaminsk@redhat.com>
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+(cherry picked from commit 5d419c69ce2e6b86d7da75f18736904885674219)
+---
+ libstdc++-v3/include/std/bitset                    | 25 +++++++-------
+ libstdc++-v3/testsuite/20_util/bitset/io/input.cc  |  2 ++
+ .../testsuite/20_util/bitset/io/wchar_t.cc         | 39 +++++++++++++++=
+++++++
+ 3 files changed, 54 insertions(+), 12 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+
+diff --git a/libstdc++-v3/include/std/bitset b/libstdc++-v3/include/std/=
bitset
+index c07117ae8d82..f9ec96fbb5dd 100644
+--- a/libstdc++-v3/include/std/bitset
++++ b/libstdc++-v3/include/std/bitset
+@@ -1605,26 +1605,27 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       typedef std::basic_istream<_CharT, _Traits>  __istream_type;
+       typedef typename __istream_type::ios_base    __ios_base;
+=20
++      static const bool __use_local =3D _Nb * sizeof(_CharT) <=3D 256;
++
+       struct _Buffer
+       {
+-	static _GLIBCXX_CONSTEXPR bool _S_use_alloca() { return _Nb <=3D 256; =
}
+-
+-	explicit _Buffer(_CharT* __p) : _M_ptr(__p) { }
++	_Buffer() : _M_ptr(_M_local)
++	{
++	  if _GLIBCXX17_CONSTEXPR (!__use_local)
++	    _M_ptr =3D new _CharT[_Nb];
++	}
+=20
+ 	~_Buffer()
+ 	{
+-	  if _GLIBCXX17_CONSTEXPR (!_S_use_alloca())
++	  if _GLIBCXX17_CONSTEXPR (!__use_local)
+ 	    delete[] _M_ptr;
+ 	}
+=20
+-	_CharT* const _M_ptr;
+-      };
+-      _CharT* __ptr;
+-      if _GLIBCXX17_CONSTEXPR (_Buffer::_S_use_alloca())
+-	__ptr =3D (_CharT*)__builtin_alloca(_Nb);
+-      else
+-	__ptr =3D new _CharT[_Nb];
+-      const _Buffer __buf(__ptr);
++	_CharT* _M_ptr;
++	_CharT _M_local[__use_local && _Nb !=3D 0 ? _Nb : 1];
++      } __buf;
++
++      _CharT* __ptr =3D __buf._M_ptr;
+=20
+       // _GLIBCXX_RESOLVE_LIB_DEFECTS
+       // 303. Bitset input operator underspecified
+diff --git a/libstdc++-v3/testsuite/20_util/bitset/io/input.cc b/libstdc=
++-v3/testsuite/20_util/bitset/io/input.cc
+index ab7cc36fc833..6bd658f7e911 100644
+--- a/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
++++ b/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
+@@ -42,6 +42,8 @@ void test01()
+   VERIFY( ss.rdstate() =3D=3D ios_base::goodbit ); // LWG 3199
+ }
+=20
++#pragma GCC diagnostic ignored "-Wc++14-extensions" // 0b literals
++
+ void
+ test02()
+ {
+diff --git a/libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc b/libst=
dc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+new file mode 100644
+index 000000000000..6c7c496daa17
+--- /dev/null
++++ b/libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+@@ -0,0 +1,39 @@
++// { dg-do run }
++
++// C++98 23.3.5.3 bitset operators
++
++#include <bitset>
++#include <sstream>
++#include <testsuite_hooks.h>
++
++#pragma GCC diagnostic ignored "-Wc++14-extensions" // 0b literals
++
++// Bug 124370 - Out-of-bounds write for wistream >> bitset
++void
++test_pr124370()
++{
++  std::wistringstream input(L"10011011001101");
++  std::bitset<10> b;
++  input >> b;
++  VERIFY( b =3D=3D std::bitset<10>(0b1001101100) );
++}
++
++// Round-trip through a wide stream.
++template<int N>
++void
++test_round_trip()
++{
++  std::bitset<N> a(0b100110110011010101101010), b;
++  std::wstringstream ss;
++  ss << a;
++  ss >> b;
++  VERIFY( b =3D=3D a );
++}
++
++int main()
++{
++  test_pr124370();
++  test_round_trip<0>();
++  test_round_trip<24>();
++  test_round_trip<1024>();
++}
+--=20
+cgit=20
+
--=20
2.49.0


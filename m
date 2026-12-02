Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29035.1796184704636175952
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 20:11:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=mC7PsuVw;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6796291ee3=deepesh.varatharajan@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B24BhZP3695413;
	Wed, 2 Dec 2026 04:11:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=TqUEI7V0B
	2trfbbxRCkTxIbprar8e/qpmBkYd+Jc3A8=; b=mC7PsuVwQtbB2zKNtgvy2EHdK
	exzJuTUIEBEn48V2jw/dZrqC1HvcpxLGqmGOiI3bgWujnijawghEzor4/EhG+XKk
	HRS0XQ2hDWM8Vz3i2YVlwSOlPmeXCbD+MJdNQY+TcAT6Z0b3dK0NeHR+435+A3zT
	dsWaJQswMY9OUQxxOVVCFHFtzd+Db6H9WbBtawIO3oFGHpsh54Dm1+vAE4vEQ3nP
	QRhSkn2zr608tolt3l2BwCL+Sv0P4NHN1xcQJ1MCL+VuEDPuSYhBEi/yxGg+euY0
	9THzzo+WKeYQgp7Gt/3u8EYdnTXietYcUBAB8yrUQ8jk4gEG/iu2RCHNzbeWA==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022101.outbound.protection.outlook.com [40.107.200.101])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7nx761me-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 04:11:43 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tGmduPU7s4HCmlL9SROJ6LToz2+YylVLjHUh6XbXM0rIyls6psi0myRjyh+0to4O6WBXaNess2m9N7Sn6ji+XvMesYsa5Q/xle3bRZD+nqQISxDqggKehg7PCzehKuxPXCv3n+t0Oq5QZBVKv+MiAwzpmfv0wlVk+JFM8vxdnAuPQnFMAe7ARkULgSrkvd4rMWso7Zv+FxRMZbmGZzrlYzmg0WIIdRj9IKaLBmUnmD7QgVm+IwoPaOdGUOy2bZFUmp0wMttiH5ArzNlFOyRe9pCKwKyWCRedDbxHuPPTcfzwyKCk57Lq4T3kIIzg93lYGC7y0SUqUxcEokbHa0rW6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TqUEI7V0B2trfbbxRCkTxIbprar8e/qpmBkYd+Jc3A8=;
 b=tPuLZiGjzcaculmgAfJDG6b3DCuKcFWJTiwAgE0Wd1gp/endxiOodeWq49CfISgNR/Ybn5MzxyTWsUtwVxLpxBP5e9nA0mDOc06WcT0KUcbdFcdG1RMDQEUyshbsm/DHLWKSmmlwmoVZ/6qPrybKBrrcz9ff/UtIeKmI2Gru/6azOs6m2B/ImtWmHgOHp/p37pgaa6rVerYfjp0mGW7GSSa6Vd/1TmHIJ/uCEceyxfAhDEVmWxTXwJtY/ulaxP+mSaRn/RZ4tYQNUXYgON3zGCLfENc/w8iD6I5//V9X6eOlwqx3hxtRoF5Z+wSgaNJxHVeR6YBIpZQrEzpyXP3rog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from CH3SPRMB0031.namprd11.prod.outlook.com (2603:10b6:610:14d::10)
 by BL1PR11MB5979.namprd11.prod.outlook.com (2603:10b6:208:386::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 04:11:40 +0000
Received: from CH3SPRMB0031.namprd11.prod.outlook.com
 ([fe80::edd3:84b0:a509:60df]) by CH3SPRMB0031.namprd11.prod.outlook.com
 ([fe80::edd3:84b0:a509:60df%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 04:11:40 +0000
From: Deepesh.Varatharajan@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com
Subject: [PATCH] rust: Upgrade 1.100.0 -> 1.100.1
Date: Tue,  1 Dec 2026 20:10:40 -0800
Message-ID: <20261202041116.1816881-1-Deepesh.Varatharajan@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Type: text/plain; charset=UTF-8
X-ClientProxiedBy: SJ0PR03CA0348.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::23) To CH3SPRMB0031.namprd11.prod.outlook.com
 (2603:10b6:610:14d::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3SPRMB0031:EE_|BL1PR11MB5979:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c1391fa-bd28-4803-a344-08df502a5daa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|38350700014|10067099003|56012099006|261026140227099003|261021135927099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|12006099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Rv8GmfAD646nK5Uqd1/GqcxFD6r5bckPwRQZ5LR4aEp3d/DGGBoAD4Xa8euiTvRkuHdRSQW3GXOkWlyPVaBNek2lCLiGBin6WhMqOOpLPNRnuJYa6M+R6qMHh7k4ZQjfr9VYdWgHh/klWWdZWQ6O4yzQM9Ss7uX+VVf3EmTFF/r5kVjoqEjW7OMIXjfzeXHq6SImpemHwvduKIzCQkKpsCHcf2+kwOcauR24Ew+kQ7ACPqUol43sb1eQDhjxxgNlis1r3+8zQab900OK1zUOTsIz625h7zTCzQJwkCfTQ7DZjbzChnBZOXcWqIb7OgRZz8X+o1rddB36A5RIllJGHV45yDeFas2OsDLqHQTzEz9jLMes6LxSSgmXn9ti99gP5k5Zb2nZLU4u2GoN02NZE2llx5mN7zBXhZNF1CFQF8Gd2RkN+VMWSgtSUhXtGce0UaPX0HT/pe1r1l4bUscB2GpHGynyF+oMwY1jm+n46G40LiqVg3hCANUNnHe7JFIAWqUmxgWePlXXfsG1dg8Sw8vm6Fy7WKPSTBSfohJWJ1ElK/3/GF2F6QlHJsdnn5IQ5+pBXYgNMQ35ZVq1gpeJG9ThMkxub0e16+OVpHTIL5hL6rK7K7H9fus4pyi6RZdpmPaMYYLhH7UbhMbu00zt8X8pDup8Rzby+zcPZc3bjcQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3SPRMB0031.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(38350700014)(10067099003)(56012099006)(261026140227099003)(261021135927099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(12006099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QkU3UCsxQmtRT2l6WHZMMFRCV2FHMlhKTktJRHAzU3UwSUFFNWpaUHFMNyt1?=
 =?utf-8?B?bUpob25ya3kyRlRLM01MZ003RkV5RXBuemdwaXJoY3JyZGZxVVA4MjFvNDVu?=
 =?utf-8?B?Z2V0SHl0SkVvcEZLVzFvNGFxcGF6UlhyTDhBQU5WVlJ0aDVsdmJYMU5ldlk2?=
 =?utf-8?B?STd0OHlnK2RUMTk4WEhPamVkWFdiS2xUVEFtS3ZkbTFXaDNoM2xBSzJnaEda?=
 =?utf-8?B?eVowYWxEa3hIRytKT3hvN0dXQi9ER3BVVzJ2bTdxSVFkc1BENlgzbHBObkxM?=
 =?utf-8?B?cWpPWnh2S2tkOTkxOUcvOU9YK1R0em9mNzNWLzY4a3Z5Y3BaczVpenhuODZx?=
 =?utf-8?B?MW94WlIrNG1TVXFMQkR1Ny9vdVVlVmliNXluR0Y1S3YyeWMwMlY0Tjg3QXFM?=
 =?utf-8?B?RHR2OHhIdnFaZE5RWlY2MHlvSnY1Q3RxMVRsS2JRQUJyR25jU0FNZEw2dm9y?=
 =?utf-8?B?UTFxMExwVU53eExCNlFiL3NMNVdSbWdteWF3azZBMjdPMHhGMS9temhtUXJ3?=
 =?utf-8?B?UnMyL1prN2l3ZVpaUUw1SW5ZVkVrKzRkcHZZSkNnUTN3d0w0SzRDV1R4SWFM?=
 =?utf-8?B?Zmh4WlpQRTJOTmNvazRMbDVpM3lIU1g0bkRWak9RR2tDRXJuQXkxN1k1NGhn?=
 =?utf-8?B?NnNVZ2h4cDVHdDdaWmlIaUJ0aVFFbDQ4bGVhd1JUKzFwVVp5a1A1TTZwczVi?=
 =?utf-8?B?T2hFTzRMYmZqZlV2WEJaaEp3dHlHVEx2cFhneEtpclJLVHdCUHZRN2VSUjd4?=
 =?utf-8?B?ZGV2M2dlV3JOSGpDcUphMG5OMEtBQlBMTU83bW1wRlliM0lQYmcwUDVSR3Bp?=
 =?utf-8?B?YWVGMTFyallLamNTNCtmODZVOFZWT2xaVnhHMmtqcTJGandhNGF3dVZKZTZ2?=
 =?utf-8?B?NkVmZTZpUTBBRDdNT0w5bjk1QW1ZcDJETWNyVXljYVlvTzVBY1YzK21ITFF2?=
 =?utf-8?B?RzBOTzRrVzNrazA5dmRzbThSeU1yMWpWQjA3cVVvY3YvcmhXbGltM2t0anJI?=
 =?utf-8?B?NzREeDBYSERwN3U1SnYva000MVlhNW13NXZHRkNrdk1ISm5nUUMzaWtLUVg5?=
 =?utf-8?B?UkxyWDRZeTRmamFadFBxQTdTMENPcXhjeDRrVENPVWdGMWM5aGU1MDBzRllN?=
 =?utf-8?B?SVhaYTBYRTZoU0xUMUFnRnYwWDVZQmU2Ykt5Wko3Wm9wYVloM08xWE5WWEJU?=
 =?utf-8?B?YTQxR0d1L0pMWHZjclhYYkdFMEZqNFlmN3I5Vm50TWhwMlNqd0l3Z1pIZmo1?=
 =?utf-8?B?VDBwOGk0eUdDSzdnc0wrQkRGcmQ5ZGVLbm81ak9PaWUvcjBFajVpMW96amR5?=
 =?utf-8?B?dmt4VGRDc0szRGVVblRsKzdYdFk0eGk0SkhKakRnRGlockFic0ZJQVc0OElI?=
 =?utf-8?B?emFmeXNSWFo5bHBZVHEzSlJ0dmF3Yjh6a2l5M0ZDMlgxTWVhTGVES2l5M1Ju?=
 =?utf-8?B?U2FQakV3cDlxMWdtZlNwa25pVDg5c3hkTnlOVllYWnorZFM1OTBRMWJBUytq?=
 =?utf-8?B?clF5TVQ2L0dQTEhhR0V3RGNIbGF5WkkvYkFKc1NmUU03MWlMVzZwY0dFQnJj?=
 =?utf-8?B?Mm9VSklaa214U1FJQU05b2hRR1dHU0pCTFZrUHprLzBVeFRsdXFYMkQrZ1Nm?=
 =?utf-8?B?a2NZRS9Iekk3MlZQbGVZdjhua1lRVzAyRUY4OXNybGs1QTFKeUN5Ynh0VmtJ?=
 =?utf-8?B?Wkw4QXFVWWE4ZGRoeE5nQnR6TGMyQ2thdGxXMGNndlJGKzRqU3RheWpGc0dR?=
 =?utf-8?B?QzlPb3ZmajEyc3JDMU1RTU9UL2pJeU12OW5GbEJ1Z0dncDFmYjVPc0kzS0xx?=
 =?utf-8?B?SGVnaHJ1aHFiRExHZWpiTVZxaG1uc2VBdk1ZQzhQTi96SDVjcGZOQ21MZnll?=
 =?utf-8?B?c1IxS09GQUEvZ29STG42N0p6VGtheFh1a3lkRmRYcWVWTzNmVGFNeVBWSVdu?=
 =?utf-8?B?YUhGSkplWFlCNm9nK1BlcGgyM2NhemxpSVQ5Q25pL0h2S2Y3czZaRjFvOTYx?=
 =?utf-8?B?WkJsZ2M1YXZUeXVDbDlhYXNHRXR2OG4vNEZIWVRLUGltbGxQK1cwZlQwZUkx?=
 =?utf-8?B?NDhDakZobzl3OTMvc0E4RzFIVnZnVy9XYzlDUXRvS2JETTBQcVJ0anJqVnlQ?=
 =?utf-8?B?clhkSWNhNEZxbjlHVUhqY1RpcTJxTExGaTdKdWh6a2taWUJ6U2pzREpWOUhz?=
 =?utf-8?B?anFjSi9ldEMyalRKZWE5UUZ2ZmE5Sjhnc2ZiOFd6WmhEV0UrT2UvYmxqZlZK?=
 =?utf-8?B?ZEhSSk9OVzdsUis2NXZoelFFS09hY0xBMzAwa2xVZ0RtNVhKVnJ2cDFzb0py?=
 =?utf-8?B?MnFic3k2S20vVlFkSkQrVlFBTnJPalpxcXlhbUYwampwekkvUk9nVnpDWCtx?=
 =?utf-8?Q?KeAxK3Q6Mqht8ZBH807+RgIkovwHTlhDkaRbx?=
X-Exchange-RoutingPolicyChecked: n+CzCpKUz5TR/eucnwQIkBPdtthR0Rma7O5G+jf4t6WIzmUtXH253tBIHTdTU/J5iQrQPnue28oAD9W8JdliP8jY9OGmr/58Q3GrrvypXTpamNJyzxBf814SmnULlgX7qo7Lfpgk1QO8XJECkr+iflcGd6oOg5jMUs+noDkxm2pHeHovLVBqot5EOrWB2A+Az3szSeVl5FaODKgF2PJSAuYoO0SVw4r8PIP8+FVX5LcKmZEo7wM99k014tkFHZUjw8o7Yx1389BO8rMd2o++iiU+8FzE0rYX/tq4s1P6NWAkgCMzkvfZzdC4fvN3rS53GC5XR4lOw5Vl/E8GuMb7ew==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c1391fa-bd28-4803-a344-08df502a5daa
X-MS-Exchange-CrossTenant-AuthSource: CH3SPRMB0031.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:11:40.2615
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 32SE5vjUAbeWahNT2lRAKAFiadjG9DlCrLaCmttrk+XkE1o8VrTea3z/QyjU6Gev1wKEdW+m/hgo3EeHo/ntUV9ivKwhSfwnInbhDokiYQGS9wWjhmrfyc7YvJKY6iN6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5979
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxNiBTYWx0ZWRfX0Fj8Lm3xIj4U
 w6hTeArNoGRSysspASUZMM+CNvbCbvZSA2/9eRpvlXNM1vgP5Jw0cpO0g1rnnXnMTRwHNQ+hq4j
 AhM8FkL4lP4h+xdEZHf7g77D4tRThYXBnjylL9224wa4ivyKM3Df
X-Proofpoint-ORIG-GUID: 7YgkEcc8D2MLQWeq-5fj-OXMyxgxII8-
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b0f9a7f cx=c_pps
 a=aqjypfCBT7xgBBIDtMg2Ug==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22
 a=j57RdskLAAAA:20 a=ei4SEBeUAAAA:8 a=pGLkceISAAAA:8 a=t7CeM3EgAAAA:8
 a=7CQSdrXTAAAA:8 a=iGHA9ds3AAAA:8 a=8wEic9LhAAAA:8 a=ag1SF4gXAAAA:8
 a=pjPnUeLGMdY6braZhqUA:9 a=QdjJsVrtEpESJCbI:21 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=8zIOOLb7Ym0NljyPXbuS:22 a=FdTzh2GWekK77mhwV6Dw:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=nM-MV4yxpKKO9kiQg6Ot:22 a=M9VCcFR7d36vLOFuqMn8:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: 7YgkEcc8D2MLQWeq-5fj-OXMyxgxII8-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxNiBTYWx0ZWRfX7Omy1WwyrvSG
 Vo40s3ZvK+RU2xSMwYwNKHqF4gfIaCTRZc/gM/K5z1YICyYaXlbBygujtI4kD+RWJgm3Otc/yJ9
 DGbsotdzVzKtnu95i+D+yxaM9d3H1wmUzJXdeRPbCumNvM0c+6k9pe7NvogNH6+JPj99MkohB5G
 dIW/UDJM3iBqi7Dwly1HuRz4XQRkim2g/hyLbcxqKeXsdTK9H1BHM0UukjCcSR53gtyHovAf8ht
 y7IcFj1w2cPhqYmRjWF2I3KRkFrsYIT82e/PRV7SXP/TtVG7svzRjTRorzY1adxEtopH8hAFToA
 igDQLSgIQWzGPFGWZ69yNmxuW17HyXlAI1tDr4efo+6v+nBeA0Zjxx3SFBQdWlRUzuu84BHPXbN
 8HB4GMbAJiqM2Y3TN3EF/xPGpiWqD3M2cXI8hKTt8YtCuaEfh5Ihou44izM33qXW1gsufrQ40KV
 3Qf12mjhJZ6Vo5ZjG9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0
 spamscore=0 phishscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020016
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B24BhZP3695413
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 04:11:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251777

From: Sandhya Reddy <sandhyakamasani123@gmail.com>

https://github.com/rust-lang/rust/releases/tag/1.100.1

Rust 1.100.1 fixes the following issue:
- Fixes a regression where some types were not inferred as having
  Iterator impls, caused by a change to the unstable const version of
  Iterator in 1.100.0 that has now been reverted.

Test results:

rust v1.100.1
+-------------+---------+---------+
| Machine     | Passed  | Skipped |
+-------------+---------+---------+
| qemux86-64  |  24202  |  1083   |
| qemux86     |  23935  |  1352   |
| qemuarm     |  23915  |  1371   |
| qemuarm64   |  24029  |  1258   |
| qemuriscv64 |  23970  |  1315   |
+-------------+---------+---------+

Test results difference (1.100.1 - 1.100.0):

+-------------+--------+---------+
| Machine     | Passed | Skipped |
+-------------+--------+---------+
| qemux86-64  |   +1   |    0    |
| qemux86     |   +1   |    0    |
| qemuarm     |   +1   |    0    |
| qemuarm64   |   +1   |    0    |
| qemuriscv64 |   +1   |    0    |
+-------------+--------+---------+

Signed-off-by: Sandhya Reddy <sandhyakamasani123@gmail.com>
Signed-off-by: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
---
 meta/conf/distro/include/maintainers.inc                        | 2 +-
 meta/conf/distro/include/tcmode-default.inc                     | 2 +-
 .../rust/{cargo_1.100.0.bb =3D> cargo_1.100.1.bb}                 | 0
 .../rust/{libstd-rs_1.100.0.bb =3D> libstd-rs_1.100.1.bb}         | 0
 ...cross-canadian_1.100.0.bb =3D> rust-cross-canadian_1.100.1.bb} | 0
 meta/recipes-devtools/rust/rust-source.inc                      | 2 +-
 .../rust/{rust-source_1.100.0.bb =3D> rust-source_1.100.1.bb}     | 0
 meta/recipes-devtools/rust/{rust_1.100.0.bb =3D> rust_1.100.1.bb} | 0
 8 files changed, 3 insertions(+), 3 deletions(-)
 rename meta/recipes-devtools/rust/{cargo_1.100.0.bb =3D> cargo_1.100.1.b=
b} (100%)
 rename meta/recipes-devtools/rust/{libstd-rs_1.100.0.bb =3D> libstd-rs_1=
.100.1.bb} (100%)
 rename meta/recipes-devtools/rust/{rust-cross-canadian_1.100.0.bb =3D> r=
ust-cross-canadian_1.100.1.bb} (100%)
 rename meta/recipes-devtools/rust/{rust-source_1.100.0.bb =3D> rust-sour=
ce_1.100.1.bb} (100%)
 rename meta/recipes-devtools/rust/{rust_1.100.0.bb =3D> rust_1.100.1.bb}=
 (100%)

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/=
include/maintainers.inc
index 62de04001e..6f5fc02204 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -787,7 +787,7 @@ RECIPE_MAINTAINER:pn-ruby =3D "Ross Burton <ross.burt=
on@arm.com>"
 RECIPE_MAINTAINER:pn-run-postinsts =3D "Ross Burton <ross.burton@arm.com=
>"
 RECIPE_MAINTAINER:pn-rust =3D "Randy MacLeod <Randy.MacLeod@windriver.co=
m>"
 RECIPE_MAINTAINER:pn-rust-cross-canadian-${TRANSLATED_TARGET_ARCH} =3D "=
Randy MacLeod <Randy.MacLeod@windriver.com>"
-RECIPE_MAINTAINER:pn-rust-source-1.100.0 =3D "Deepesh Varatharajan <Deep=
esh.Varatharajan@windriver.com>"
+RECIPE_MAINTAINER:pn-rust-source-1.100.1 =3D "Deepesh Varatharajan <Deep=
esh.Varatharajan@windriver.com>"
 RECIPE_MAINTAINER:pn-rxvt-unicode =3D "Unassigned <unassigned@yoctoproje=
ct.org>"
 RECIPE_MAINTAINER:pn-sassc =3D "Simone Wei=C3=9F <simone.p.weiss@posteo.=
com>"
 RECIPE_MAINTAINER:pn-sato-icon-theme =3D "Richard Purdie <richard.purdie=
@linuxfoundation.org>"
diff --git a/meta/conf/distro/include/tcmode-default.inc b/meta/conf/dist=
ro/include/tcmode-default.inc
index 4891d310ca..0bc7406a7d 100644
--- a/meta/conf/distro/include/tcmode-default.inc
+++ b/meta/conf/distro/include/tcmode-default.inc
@@ -12,7 +12,7 @@ PREFERRED_PROVIDER_virtual/gettext ??=3D "gettext"
 GCCVERSION ?=3D "16.%"
 SDKGCCVERSION ?=3D "${GCCVERSION}"
 GLIBCVERSION ?=3D "2.44%"
-RUSTVERSION ?=3D "1.100.0%"
+RUSTVERSION ?=3D "1.100.1%"
=20
 PREFERRED_VERSION_gcc ?=3D "${GCCVERSION}"
 PREFERRED_VERSION_gcc-cross-${TARGET_ARCH} ?=3D "${GCCVERSION}"
diff --git a/meta/recipes-devtools/rust/cargo_1.100.0.bb b/meta/recipes-d=
evtools/rust/cargo_1.100.1.bb
similarity index 100%
rename from meta/recipes-devtools/rust/cargo_1.100.0.bb
rename to meta/recipes-devtools/rust/cargo_1.100.1.bb
diff --git a/meta/recipes-devtools/rust/libstd-rs_1.100.0.bb b/meta/recip=
es-devtools/rust/libstd-rs_1.100.1.bb
similarity index 100%
rename from meta/recipes-devtools/rust/libstd-rs_1.100.0.bb
rename to meta/recipes-devtools/rust/libstd-rs_1.100.1.bb
diff --git a/meta/recipes-devtools/rust/rust-cross-canadian_1.100.0.bb b/=
meta/recipes-devtools/rust/rust-cross-canadian_1.100.1.bb
similarity index 100%
rename from meta/recipes-devtools/rust/rust-cross-canadian_1.100.0.bb
rename to meta/recipes-devtools/rust/rust-cross-canadian_1.100.1.bb
diff --git a/meta/recipes-devtools/rust/rust-source.inc b/meta/recipes-de=
vtools/rust/rust-source.inc
index 94a20a5350..b5b35ce303 100644
--- a/meta/recipes-devtools/rust/rust-source.inc
+++ b/meta/recipes-devtools/rust/rust-source.inc
@@ -10,7 +10,7 @@ SRC_URI +=3D "https://static.rust-lang.org/dist/rustc-$=
{RUST_VERSION}-src.tar.xz;n
             file://0005-rustc_llvm-drop-native-sysroot-L-when-cross-buil=
ding.patch;patchdir=3D${RUSTSRC} \
             file://0006-alloctests-use-thread-local-in-c_str_alloc_error=
.patch;patchdir=3D${RUSTSRC} \
 "
-SRC_URI[rust.sha256sum] =3D "90dab90b8084eb57c35ae2b1d0b70c8e5138ace6023=
b22c60a5a400f586f63b2"
+SRC_URI[rust.sha256sum] =3D "0478d9d8c0e462dfc51bc277c77dab80de8f93d83a3=
9ad8f258bf92e6678a5ad"
=20
 # Point UNPACKDIR into the work-shared location so rust-source.bb and al=
l
 # consumers (via S/RUSTSRC) reference a single shared source tree.
diff --git a/meta/recipes-devtools/rust/rust-source_1.100.0.bb b/meta/rec=
ipes-devtools/rust/rust-source_1.100.1.bb
similarity index 100%
rename from meta/recipes-devtools/rust/rust-source_1.100.0.bb
rename to meta/recipes-devtools/rust/rust-source_1.100.1.bb
diff --git a/meta/recipes-devtools/rust/rust_1.100.0.bb b/meta/recipes-de=
vtools/rust/rust_1.100.1.bb
similarity index 100%
rename from meta/recipes-devtools/rust/rust_1.100.0.bb
rename to meta/recipes-devtools/rust/rust_1.100.1.bb
--=20
2.49.0


Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24114.1796918685746351336
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 08:04:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=XF18wref;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6804d1e31b=sunilkumar.dora@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6upNE3551776
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=uKOn1UoJWjUrra+xFjroQjnOJUKmAMB6qUGSoklv3Kw=; b=
	XF18wref7vJjhkYE1UPwC4HOgMMLQle2Pb1ayB7YOqFNuJCDJnd6ryYN5LtIPkeV
	9ER0TFATaZq30Wd4KBKaQo/2eIqBzsW1Ej5h0R+l3E2C2/k19Ckc7qpnb4SxlVRX
	aqc4XYQk5irCHiHLNcTs5G3fv591GkwSknslM63FSLhXqDnAMWOUg5RE/SqjI4nd
	qSTPL1xvAoWfKWo31n91RLbMHv5BzGcMFzpzQ46VGyV52xx6I5NjCdPlnbz2j/1b
	jIYegj0lzm8AwRoww4YStJV8kbxD6149ARYf75umLtNIYwmbZdUJ1zdArpdtE+QS
	4Vp6hDYBO54eP+uEG10z+g==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023132.outbound.protection.outlook.com [40.93.196.132])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jces59fxa-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jQABg4H/k+UXZhlv/FyERR4rrJFvYzIodag1d8MgQbzGSveI1d7yaIaEo8gJOTlt2rOonP4JPOG9qsEyoN8i+SJoYDFsyofGRjhWpSlxR6oviNci1/CIQw9s4UFFlMxAfapPVHPj0aS2S7Hkg1Al2SJn4N97Kt5nGJjMoxY/0+nR1PhrIRrM2TrSrm8pflYD5bWsUb7UOyQVljvsfeLzkEfyefC2I+BoQ1wXVz4JyR8VmoKgpeT40+1lo9hCEA535PEwXmiUl6IOc64qomzyXhi1CXAr/F0vjddNfsL4+x/e2aqhESmKG/xYq1rhIZHvYeW7OC4SfFrMglvS4xNqMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uKOn1UoJWjUrra+xFjroQjnOJUKmAMB6qUGSoklv3Kw=;
 b=Wkch4r/tjDzEmg6q90rc0M/V8dJHD65hKgX6QH68FM8GtAbRySUBaT0/6aagx77N8li+3D8X6hBIpCPgn9ZjdjgXzcVl5RYhyaTJfa9K6O6N5XNV07iOi47PWscaAuWx+yBrcoLOYuQPsFnyX/JeMyiYTxVpslwdWAnGQxv8t7Q9tHDvUQtJ6cad+QbGZ6pdUXpulOxeHuLsmQK0AKzV/otcXQfMUx1+9jVn2PVblHm9Ktpvn5vb31nmBCLs3X/N9wcNx72EKGXohWmromoIpWvEHzo+mn9WyNzX/ZHkg5vwOMmQh6wrkZh9WUeBKXPtK+2RReUeWs9RH6XPjMNu1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA0PR11MB7910.namprd11.prod.outlook.com (2603:10b6:208:40d::6)
 by IA3PR11MB9253.namprd11.prod.outlook.com (2603:10b6:208:571::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 16:04:40 +0000
Received: from IA0PR11MB7910.namprd11.prod.outlook.com
 ([fe80::b63b:e9f8:611f:ea53]) by IA0PR11MB7910.namprd11.prod.outlook.com
 ([fe80::b63b:e9f8:611f:ea53%3]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:04:39 +0000
From: sunilkumar.dora@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: randy.macleod@windriver.com, sundeep.kokkonda@windriver.com
Subject: [PATCH v2 3/3] cargo-c: keep host-kind dependency metadata out of target -C metadata
Date: Thu, 10 Dec 2026 08:04:20 -0800
Message-ID: <20261210160420.2815602-4-sunilkumar.dora@windriver.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210160420.2815602-1-sunilkumar.dora@windriver.com>
References: <20261210160420.2815602-1-sunilkumar.dora@windriver.com>
Content-Type: text/plain; charset=UTF-8
X-ClientProxiedBy: BY3PR04CA0029.namprd04.prod.outlook.com
 (2603:10b6:a03:217::34) To IA0PR11MB7910.namprd11.prod.outlook.com
 (2603:10b6:208:40d::6)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7910:EE_|IA3PR11MB9253:EE_
X-MS-Office365-Filtering-Correlation-Id: 58959997-7a20-44fa-1351-08df56d74b78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|52116014|22082099003|18002099003|38350700014|260925021311599003|260925021911599003|10067099003|260925022911599003|56012099006|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: 5Ii72SOBTOcFO8BO2zEIxaFkJ0Fc5CxtpOvY75TvQdTqXUyIZyic8FKFquXGPzzHsBP5gDtnNFtlqA1bBwqeWVq55OXnXi/RB/1JKakgqNTvenxcoi0trBj9p4nwdogwZu0YXiFmSbuPtlP3bgvWzg4bAOT56rYfULcou3hGSzEwp291+fi9SSH8oITkZkcawHs0GY3rp9Xx4gRhfvmbf6D/YcdWsPOWS3qxbgrwSVYrvNwK+lVyVYo5Ol9juETjyCOWDmetuVZTZxbVWqNjuUMs+C3xHKJ0oLjn9lXlgZngKNmseDDEkQEYZDB5beA46i7f0JN+pl1Dx27st+c4VwDIf0Ia2ZN4xaKp5PnsNorRLcl/NbQEmecFXF9jLxOZWn/w6mr78vLMRAsJbAK2kAUstPRXcCEW63PSFmjvBGCrh7XMc9cy8ZWFypzjXZ1Y/TFg+tbWnd/JzrOb1QFv3ZzcJrxhkXl40JpFaElqu04ob4z/SoknxwjP/gcPxywTCKuV1gECr61P3gL5bNgE2yakCZjRy7xINEQECxHjY+gcXch+ohuBhLw39vqdFBYR290y7jSR7HaQQrPRRtWxqBmJeJ2U0YQp+9uhCaNHqvLNIfUgZ216UJJ/H6nsUlxjSWYWfcivCdqGwkGqFosK44CpF/s7ObCtJI+X04LvBgNT361PmcQcR6Hhrg3gNG8f/ky8cGV1BaB1FMtrN+HrRKgTLuRSaGAf2FXa2Tj0sl4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB7910.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(52116014)(22082099003)(18002099003)(38350700014)(260925021311599003)(260925021911599003)(10067099003)(260925022911599003)(56012099006)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?emhnMzhiN0p1bWZjMStwbm1ZMWdxcW5udVBGbThXWm5QTDc4QldMLzZiSVdD?=
 =?utf-8?B?VFNUb2E2SGJRZEN6aUVLTmtmMDZvTEdPdWY1bjlrbjhWM0xLZlA5M2RUVkFT?=
 =?utf-8?B?cnZBdDlvczZRdStxcjdjamU4enhmUENhckVNbTdjNEdDbnFuRzR4NFlsMEs0?=
 =?utf-8?B?aTAwUFFONXZNWjI3Snd2K1ZEQjM5d2JMRUVXQzA2WTJuc3dFSlRFR2E4UW03?=
 =?utf-8?B?eStrVzNNRkx0bnJWcjVUd291a2JNbTA1N21ISTBFZmpwWmhNTDYyZHkybTNi?=
 =?utf-8?B?RVZoOUQ1VzN3U2FKY204d3dqOWhudXVkVU1nMVB0SHIrL2Z3Mi9XZmhEMUdt?=
 =?utf-8?B?dnRkT1RGOW9JZStFNmhQNUJndGhJUWtSalNldWVlRVo3VS9oeXE3eE5ZYVUr?=
 =?utf-8?B?dEwrUTVzOXg2SUQ0UVZLOG0zU2hZSGtJM09YZjA4eDVpVFhWUnlpL3pETWs0?=
 =?utf-8?B?Y2dTUnBHQUlETzcxb0Q4Wlo1bGFJNGN0ZG84M1hBL2EyRFlYc0p2Zjl0WGRP?=
 =?utf-8?B?UTBjK3FweHErWk03NFQ4c21QTUswd0pQaGN3UE9VVWtDM2tIUnVkWTRYTnVj?=
 =?utf-8?B?azh3N0pPbGYwSjI3cUlTR0ZKclV2OEtIU0lEMlNVWGJRMllSUGdIL0RnSXJJ?=
 =?utf-8?B?MlFPYUllQVhhMTVMVUdWU0RKVUlVcWdGOC9wOVBlcFIrTm1RTWI1bTNwMHhj?=
 =?utf-8?B?SVVRRUcyUXJXLzhBbFBDdUlaVlozTGtRM2FFV1JUR01qSE1jdzlkY2FUSldy?=
 =?utf-8?B?Y2R1Y253TWtsOXBROFVXV05NR1RpakZuQlZSditWaDNFVnNXaUpYdkdkTVRy?=
 =?utf-8?B?bklpOHNmbkFnMXpqTkFvRkhtYzBEWG1CbnFLQVJIcU1IUS92MjdMbitMeXNo?=
 =?utf-8?B?RG1zbHdhUlY2TzdBdG9KdDZ6MktNUFBiMzhBSUY5VUkxSC9FSVlJdnVXeXdV?=
 =?utf-8?B?NE9FbkJXTE1qSm4rd2IxMDhIcmIxK0pLa1Z3Yk9ZZjZBTko0aVUxQUt4U1kx?=
 =?utf-8?B?RktDZXQyaUxyeFUxTG55WHRSdk9BMVdBVTlkVVBCb3ZGMXZCRmpveC9rWkR6?=
 =?utf-8?B?YUVxVmdsVWcra1hieFB2Y01BeXY1RHM5RElUYW9UcE42NEVYcE1xdlpaam9y?=
 =?utf-8?B?LytTRWI2QkdHa3FmcDZqVkpPSVRmMURZQWpkWjMwVG1sT3lBWm1lUjE3bHZ0?=
 =?utf-8?B?R3lJZlhudEttVGk0L3FWLzNrbkpsZ0s3K2NQSk02OTdXUDlBOEtRdWFrQzJl?=
 =?utf-8?B?VW9IK1hXYktJenEwaG92ZDlUemJ1RHQ3WW9rbVYyd3cvYTFnVnJ5cXlLY1gx?=
 =?utf-8?B?ellOdi8rUVZMS2NGQ2R6NE5nblVoeXI1L3JKalhNaFRkUER2blp1ZjM1Y2JB?=
 =?utf-8?B?anhkbG1IMFo3R0lnbHNMU2NNVTlEczJqaldIYWhGdjdVdnpkT1g2RUFJQTZP?=
 =?utf-8?B?MFBsUFN5aWt3VGYwS050c0grVXFEenRld0QyZXpyS0c0d3NJSUJock14aXBX?=
 =?utf-8?B?cDUwOGFycFZGNndROGYyOEhYSkR0c2sxWk9hZ2x5NHluK1NWTytGak1pMjJ5?=
 =?utf-8?B?bU1GSHI4S0tUWW00eDVHMjB5VHVteWJZMzhaMDdYUEN5elBKYU1pcThFaWlD?=
 =?utf-8?B?RktjWE95U0s2KzVJeSsrYmJiTjQ2YWtiL1FVT3B2VFBteEpqYnFqeWptbjI1?=
 =?utf-8?B?ajhtb1NIY3lJWGVuek16R0xMN2hJTVpXa0w2Qmt3Sk5tcU5Ba3RJOEVoK2ho?=
 =?utf-8?B?QlRZTnA0eVo0cHlDUkNlZmdjamRQNXdqTFJwR3g2Mm9VQzdGVjBneGxFTjgv?=
 =?utf-8?B?MVVzaWxCT0FRMk5GRWlCaHJaMlVDdnBEek93aUdpU3VUUVd0c01YdW1ENmMx?=
 =?utf-8?B?dmFNelprVDl3UVZLL25HM01HalF6VlIvOFhIWFl0blRRT3BtRGorUm9oRCtw?=
 =?utf-8?B?TE9PaG1kQVk3Mk1zck1Ya1NzSU1FVlpSdWN4YTJ6bjdVckJVbFc2c1pIV0dL?=
 =?utf-8?B?NmlmbEM3MldkYVZGanNCSG5kUmlKcGU5SnB4QUVjWHhoYTUwdnFyUWF3Si9r?=
 =?utf-8?B?Q0tFM2xDeVRJM2o1L2tzQlN2L1Vuei9RQ0t2Z2Fadm13WGJaSVdXQkdXYkJv?=
 =?utf-8?B?aWVUQUJHM2RFeHZtaDFFZmR5ZUx2K2xjbkVBRGdoK0xTdkgvSHhnNk9GdlN3?=
 =?utf-8?B?UkVKV0RNRVlDMDd0QjR4RS9PQkdmN2hhYUFtZ2dTeEZHQmZsbWR5emUxM3JZ?=
 =?utf-8?B?Nk1lYzdsQ3pvOXpqWFZRQk5sZHZxQ2pUVHB5Z3dqZGkyNFVmZkpkSmUvcHhq?=
 =?utf-8?B?WWxIUG91VWFnTVVpY1JQSEkxQXhYYTJSbFBKOWw4UnRUcjJNNlJjNlhjUHpR?=
 =?utf-8?Q?J+q72QadnTJB3Pac=3D?=
X-Exchange-RoutingPolicyChecked: bpfBTg3wCtiQN9+ExwdFJq/2wOttSxtwu962wpG/dndyOt+gXJ7vSs7XT0fdfCxtP+Cc8uIhB3oHJXAcWN4LtqgfpSgCVWWvCl7SMYG62CfHa0QU7IqCqEsEGWYno7XnPlkAj0Jm6eT+FPyJYKmdGqMPNpV5wq+EOWSXhukGdsOzIk489qIBykJWcVs8OiXaFa75HpJ0UNgpOxBEm3U669qE6iT9sJzHC8VLiOlxhcIprp/xu1z3Q943fx5zhQcyjgpHCF835FW0MY1JPkU4HL6Qh7aXr5WHyTdjk6Cd8hTYeu4eoJVroX0jyMqNnsKNUWs4MpXKm7fepOH3bPQ6yQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58959997-7a20-44fa-1351-08df56d74b78
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7910.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:04:39.6618
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jtLKLkoUtr+Ag4Z3tNz2NKnf6FBQddl3yQ+iTtgIxlta6YC3GcuwvdUOyCUkPP6gCD5D6VxSji+IiM7EJJfttseAHat1+wjxCgHc4Nh1mas=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9253
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXxkCI4GJ+cKfO
 a66xD9dlJJJIZCp2Ga+XETd+zit2AYF5xTAk1MvOTNdj1tTmoisv0tLo5+I1PX8sQXxFFQ1aFb1
 ISvejMh9vkmIOv98slgIKzzpcM5mZbbYwch9fnTudd7ALKMoKPdi
X-Proofpoint-ORIG-GUID: KcFh1URXXGyIV9Zdji2KU-4gevzxa6RS
X-Authority-Analysis: v=2.4 cv=HJFWhYtv c=1 sm=1 tr=0 ts=6b1acd9d cx=c_pps
 a=LH/tFbq2k+kQ3xVriB62Mw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=gVYdgmCXAPvokO4GIiEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: KcFh1URXXGyIV9Zdji2KU-4gevzxa6RS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX0RS9gnQd7jOa
 bgbsYvjUe0g3BilId5ars8N/gEAFsdwLDde63eq7eIsUpKGCbEL6oQmugHJ3W/1VzjHMmeZR/X2
 g85QEd3dlPgzPdISBQEBgTT/iCMsFd0q2CRwv40vNNNTJee9Rg2CmwnWY5/3cPmBe8Sos+OFqwq
 Ps97ZK+5E0JL9bwtnL2/7GzuUsmuOIf5FkXfmt5GNV+JgiulTuDNwp1xPWZjpytQrVvJL3zco1I
 c6dPyubW9yTiWIVQ48TlLTb0TJTsKgU1jIFtZTIL7yi2FarxWj9cljCEbbggg+BuEhuXAlkR6n1
 7O33N2ZNXx3+02NJJGTSVQZ7T91eUDVToA9y/qhBKIksSBHo44uszEHyBEomo++6Pbtphr9G2Xt
 H5GwuE9bwqgF3zDEB2Nj4hK450pHfM5m90MaegFj90MTwPp+94RjpdElkwudAKuHeVChNKsgrE1
 /QhVakxWbkQVC5odU+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100063
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6BA6upNE3551776
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 16:04:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252551

From: Sunil Dora <sunilkumar.dora@windriver.com>

Same fix as rust/files/0007-cargo-keep-host-deps-*.patch
(rust-lang/cargo#17522)[1], for the cargo crate that cargo-c links.

Without it cargo-cbuild still mixes the hashes of the host side
dependencies (build script, proc-macros) into the -C metadata of target
crates, so the symbol names depend on the build host. Only the paths
differ from the rust copy.

Same as with the rust copy, this one should stay as long as
rust/files/0007-cargo-keep-host-deps-*.patch is carried, and go away
together with it on the rust / cargo-c upgrade that has the upstream
fix.

[YOCTO #16376]

[1] https://github.com/rust-lang/cargo/pull/17522/

Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
---
 ...ps-out-of-the-target-C-metadata-hash.patch | 128 ++++++++++++++++++
 .../cargo-c/cargo-c_0.10.28+cargo-0.101.0.bb  |   1 +
 2 files changed, 129 insertions(+)
 create mode 100644 meta/recipes-devtools/cargo-c/cargo-c/0003-cargo-keep=
-host-deps-out-of-the-target-C-metadata-hash.patch

diff --git a/meta/recipes-devtools/cargo-c/cargo-c/0003-cargo-keep-host-d=
eps-out-of-the-target-C-metadata-hash.patch b/meta/recipes-devtools/cargo=
-c/cargo-c/0003-cargo-keep-host-deps-out-of-the-target-C-metadata-hash.pa=
tch
new file mode 100644
index 0000000000..b045c5b6fe
--- /dev/null
+++ b/meta/recipes-devtools/cargo-c/cargo-c/0003-cargo-keep-host-deps-out=
-of-the-target-C-metadata-hash.patch
@@ -0,0 +1,128 @@
+From f936d6a954455eff3a60968d155852f9de730228 Mon Sep 17 00:00:00 2001
+From: Sunil Dora <sunilkumar.dora@windriver.com>
+Date: Sun, 27 Sep 2026 08:47:23 +0530
+Subject: [PATCH] fix(compile): Keep host deps out of the target `-C meta=
data`
+ hash
+
+A target unit's `-C metadata` mixed in the `c_metadata` of its
+host-kind dependencies (build scripts, proc-macros). Their dependency
+graph depends on the host `cfg`, e.g. `cpufeatures` pulls in `libc`
+only on aarch64-linux, so the build host leaked into the symbols of
+cross-compiled crates such as rustdoc.
+
+Host-kind dependencies are not linked into the target artifact, so use
+their package id instead. `unit_id`, `-C extra-filename` and
+fingerprints are unchanged, as are host units and builds without
+`--target`. The upstream PR also adds a testsuite test that fakes the
+reported host; it is not carried here.
+
+Upstream-Status: Submitted [https://github.com/rust-lang/cargo/pull/1752=
2]
+Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
+---
+ .../build_runner/compilation_files.rs         | 29 +++++++++++++++++--
+ src/compiler/fingerprint/mod.rs               |  7 +++--
+ 2 files changed, 31 insertions(+), 5 deletions(-)
+
+diff --git a/src/compiler/build_runner/compilation_files.rs b/src/compil=
er/build_runner/compilation_files.rs
+index 23d980f..35527d3 100644
+--- a/src/compiler/build_runner/compilation_files.rs
++++ b/src/compiler/build_runner/compilation_files.rs
+@@ -89,6 +89,8 @@ impl fmt::Debug for UnitHash {
+ /// mangled symbols need to be stable between different builds with dif=
ferent
+ /// settings. For example, profile-guided optimizations need to swap
+ /// `RUSTFLAGS` between runs, but needs to keep the same symbol names.
++/// Likewise a target unit only mixes the package id of its host-kind
++/// dependencies into `c_metadata`, see `compute_metadata`.
+ #[derive(Copy, Clone, Debug)]
+ pub struct Metadata {
+     unit_id: UnitHash,
+@@ -749,7 +751,7 @@ fn compute_metadata(
+     let deps_metadata =3D build_runner
+         .unit_deps(unit)
+         .iter()
+-        .map(|dep| *metadata_of(&dep.unit, build_runner, metas))
++        .map(|dep| (&dep.unit, *metadata_of(&dep.unit, build_runner, me=
tas)))
+         .collect::<Vec<_>>();
+     let c_extra_filename =3D use_extra_filename(bcx, unit);
+     let pkg_dir =3D use_pkg_dir(bcx, unit);
+@@ -848,16 +850,28 @@ fn compute_metadata(
+=20
+     let mut c_metadata_hasher =3D shared_hasher.clone();
+     // Mix in the target-metadata of all the dependencies of this targe=
t.
++    // Host-kind deps of a target unit (build scripts, proc-macros) are=
 not
++    // linked into it, and their metadata depends on the build host, so=
 use
++    // a host independent stand-in for them (rust-lang/cargo#8140).
+     let mut dep_c_metadata_hashes =3D deps_metadata
+         .iter()
+-        .map(|m| m.c_metadata)
++        .map(|(dep, m)| {
++            if !unit.kind.is_host() && dep.kind.is_host() {
++                host_independent_c_metadata(dep, ws_root)
++            } else {
++                m.c_metadata
++            }
++        })
+         .collect::<Vec<_>>();
+     dep_c_metadata_hashes.sort();
+     dep_c_metadata_hashes.hash(&mut c_metadata_hasher);
+=20
+     let mut unit_id_hasher =3D shared_hasher.clone();
+     // Mix in the target-metadata of all the dependencies of this targe=
t.
+-    let mut dep_unit_id_hashes =3D deps_metadata.iter().map(|m| m.unit_=
id).collect::<Vec<_>>();
++    let mut dep_unit_id_hashes =3D deps_metadata
++        .iter()
++        .map(|(_, m)| m.unit_id)
++        .collect::<Vec<_>>();
+     dep_unit_id_hashes.sort();
+     dep_unit_id_hashes.hash(&mut unit_id_hasher);
+     // Avoid trashing the caches on RUSTFLAGS changing via `unit_id`
+@@ -889,6 +903,15 @@ fn compute_metadata(
+     }
+ }
+=20
++/// Stand-in `c_metadata` for a host-kind dependency of a target unit:
++/// only the dependency's package id, see `compute_metadata`.
++fn host_independent_c_metadata(dep: &Unit, ws_root: &Path) -> UnitHash =
{
++    let mut hasher =3D StableHasher::new();
++    METADATA_VERSION.hash(&mut hasher);
++    dep.pkg.package_id().stable_hash(ws_root).hash(&mut hasher);
++    UnitHash(Hasher::finish(&hasher))
++}
++
+ /// HACK: Detect the *potential* presence of `--remap-path-prefix`
+ ///
+ /// As CLI parsing is contextual and dependent on the CLI definition to=
 understand the context, we
+diff --git a/src/compiler/fingerprint/mod.rs b/src/compiler/fingerprint/=
mod.rs
+index ebaa5c3..b8477c7 100644
+--- a/src/compiler/fingerprint/mod.rs
++++ b/src/compiler/fingerprint/mod.rs
+@@ -74,7 +74,7 @@
+ //! `TargetKind` (bin/lib/etc.)                | =E2=9C=93           | =
=E2=9C=93                        | =E2=9C=93
+ //! Enabled Features                           | =E2=9C=93           | =
=E2=9C=93                        | =E2=9C=93
+ //! Declared Features                          | =E2=9C=93           | =
                         |
+-//! Immediate dependency=E2=80=99s hashes              | =E2=9C=93[^1] =
      | =E2=9C=93                        | =E2=9C=93
++//! Immediate dependency=E2=80=99s hashes              | =E2=9C=93[^1] =
      | =E2=9C=93                        | =E2=9C=93[^9]
+ //! [`CompileKind`] (host/target)              | =E2=9C=93           | =
=E2=9C=93                        | =E2=9C=93
+ //! `__CARGO_DEFAULT_LIB_METADATA`[^4]         |             | =E2=9C=93=
                        | =E2=9C=93
+ //! `__CARGO_RUSTC_BOOTSTRAP_WS_REMAP`[^2]     | =E2=9C=93           | =
                         |
+@@ -91,7 +91,7 @@
+ //! `[lints.rust.unexpected_cfgs.check-cfg]`   | =E2=9C=93           | =
                         |
+ //! `--extern priv:`                           | =E2=9C=93           | =
                         |
+ //!
+-//! [^1]: Bin dependencies are not included.
++//! [^1]: Bin dependencies other than artifact dependencies are not inc=
luded.
+ //!
+ //! [^2]: `__CARGO_RUSTC_BOOTSTRAP_WS_REMAP` is set by rustc bootstrap
+ //!       to customize remap-path-prefix
+@@ -111,6 +111,9 @@
+ //!
+ //! [^8]: including `-Cextra-filename`
+ //!
++//! [^9]: For a target-kind unit, host-kind dependencies (build scripts=
,
++//!       proc-macros) contribute only their `package_id`.
++//!
+ //! When deciding what should go in the Metadata vs the Fingerprint, co=
nsider
+ //! that some files (like dylibs) do not have a hash in their filename.=
 Thus,
+ //! if a value changes, only the fingerprint will detect the change (co=
nsider,
+--=20
+2.43.0
diff --git a/meta/recipes-devtools/cargo-c/cargo-c_0.10.28+cargo-0.101.0.=
bb b/meta/recipes-devtools/cargo-c/cargo-c_0.10.28+cargo-0.101.0.bb
index cf237a5e26..15acfc7074 100644
--- a/meta/recipes-devtools/cargo-c/cargo-c_0.10.28+cargo-0.101.0.bb
+++ b/meta/recipes-devtools/cargo-c/cargo-c_0.10.28+cargo-0.101.0.bb
@@ -8,6 +8,7 @@ LIC_FILES_CHKSUM =3D " \
 SRC_URI =3D "crate://crates.io/cargo-c/${PV};name=3Dcargo-c \
            file://0001-parking-lot-Use-libc-SYS_futex_time64-on-riscv32.=
patch;patchdir=3D../parking_lot_core-0.9.12/ \
            file://0002-cargo-omit-host-triple-from-unit-metadata-hash.pa=
tch;patchdir=3D../cargo-0.101.0/ \
+           file://0003-cargo-keep-host-deps-out-of-the-target-C-metadata=
-hash.patch;patchdir=3D../cargo-0.101.0/ \
 "
 SRC_URI[cargo-c.sha256sum] =3D "489d4becd9fa75bf5b50af47267c88d2dcc6206a=
2850dc1f4f59d5e37d11e9c1"
 S =3D "${CARGO_VENDORING_DIRECTORY}/cargo-c-${PV}"
--=20
2.49.0


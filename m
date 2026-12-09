Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7566.1796814415363135934
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 03:06:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=G1QQMd1L;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASeST1860110
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 03:06:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=rVdeG3YgwUch4xiUjV8d8FSl3JF2ngIH8ii0na+ofn4=; b=
	G1QQMd1LE9zkwmV57lPLVI2LLWhWKqxe12dO3cC0ODsn8W2nKOkGOJYpRm1/HmVK
	LQotpcjJfrqYN6OX4PWqFA8RKy2BHFURQhLeZk7gSvsO1yTQE3vs6UlqL+qfMNnw
	tqiXPCh23CiJ84ZE7qfLUviZpxT8/2DOPada6wYYcKULxxYwaOafcHZ9mzvxKzQI
	GwmmB98CprBn9077hus5Q9tzQadqQgBzG1EuCtRmobkcYAXGD2+XwZPvBwb/BRau
	T+e8XeTimuoXepd9DmBU/l+FoCgVxuqm+/Ms6GdIIQb55DoRT9AAGvQAu202QSNG
	+sJNaAzDoEe9qBxQe6z11w==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020121.outbound.protection.outlook.com [52.101.61.121])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j65t5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 03:06:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VfTW8ky6SVqu2WasXOXz8pMEMgyCFJCpA9aEh6XqcKvqgrqA/jgSalQsvoj2qp4/HckjvhgfAjw80OwkllqkhANP8hKiN6y3Z1WsjNEeWuv4/ydXYeVT1HNnqnn+XaJdGWNX4MGE7F0y4Tw9Df7gjHtUtkOJ76kaMm73R1uE3AFbvrhWjdxOgPksA4w5DSKUUjlew53pPQKHeiUOk0RNHyxHUYVPaqXNJRP+LxLw4cPKqKgfmVp1KlsOoDUG4Rls2KbBFm0ksJggTEVuYYuBZDRhPBYhqDbSNIuytWj7AHhQ9UkhkvCn7Vwm2uZyKjeAO1nGwW8VOTSVjR6uvC3ipQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rVdeG3YgwUch4xiUjV8d8FSl3JF2ngIH8ii0na+ofn4=;
 b=G0HjRNHFjBPyKpyoyfsbU8LhJyha9YgJUFLGybDRYtDdSj3t/v7Yc1jzt3e6WX1qLIFHqvJ70vRdNx3LDLdL4lQE5tmGsR1yxbvWqca0Kt1iABeTZEL6Ek7sfs1h4s1W3ptLggr4oXFUB7KR+hmZmCxzd95U2n36rSIspDl9i1DdMpze+vtkvfTHn4E5xjCLtWG0l80hX4gGy0fLY27593CT0K9tDWkNtp1hvceXohKUvLSZ+tLw2/ta8fNucs0aKK2poErm+LahNiXCbLbVtvnrLxbpXUVu/L01DtRIJLVadmyQBwI37pilCVLJMVOzx6cYt/PUZSWxyODjt2QVUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by DS0PR11MB8083.namprd11.prod.outlook.com
 (2603:10b6:8:15e::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 9 Dec
 2026 11:06:51 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:06:51 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [wrynose][PATCH v2 2/3] gcc: Fix for CVE-2026-114691
Date: Wed,  9 Dec 2026 03:06:28 -0800
Message-ID: <20261209110634.1403047-2-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209110634.1403047-1-Harish.Sadineni@windriver.com>
References: <20261209110634.1403047-1-Harish.Sadineni@windriver.com>
Content-Type: text/plain; charset=utf-8
X-ClientProxiedBy: SJ0PR05CA0058.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::33) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|DS0PR11MB8083:EE_
X-MS-Office365-Filtering-Correlation-Id: 4dedb8d1-16c8-4cf4-010a-08df55e48681
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|52116014|366016|22082099003|18002099003|38350700014|261026121527099003|56012099006|260925021911599003|10067099003|260925021311599003|260925022911599003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003|11063799006|6133799003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: hqDMJbmSPFGPlwzLW6Pt5QZd1KgO6HzUTUHk+vYlHnpX6/ysaDqPrW8vcdNi7Zn7/pA/SMHQnF6UYuJb9IJepsCW0FpbBEJ/LYs1PgysyLuk34GnSVXly3vI2IHvffIBp8PerWuGeJJVwbEKDPnCjEEEVLI3MV86bOjSHroDdslBvcrrD5Pop0QnpcfzikwWkvyFMTY78h81XpUgYNT8/ZRbE9V22v3rn3LXYiU6sTfTBr6K6ooN1YM44migYj2sn1Bb4AYwbpAumPVq+wPyM+e9NCbEut+/4H2FtsVqqQqhNwH5C6CfnxfGReZyZ1qRo6RZs5mKZXZQDquaZRTEBCfHKfsu9JCsEJYte21S0TFYj4cg/v+COppC2h8nzuvcaBQU9jvg2Gi4O1h4Mlc16wu4finb6bTfuHJsjRxOGV0oztzxvqtpToaIN4MDWhPxaqS2Tx2DGPg1iLpl0eYduplLoTsjxwgXY/ZfIBhlWfLcwKISMr2xHCkNsU/mA7Fo2ElWUbKaV0fEJVnNk0m9/lW6raJEdanVr6f6n/R8rhIpWDGkoq1EJ488g9DuVsltKXS5vBnJvSLLxt60QTgd7A5oHipaNmXcT7rX6tNrEDa6KMqShHt95UGxLsl31EGpUiRVHOuIvIbs8r5e7LTL3vlFHzvNSpT/DZcC4AecVPjTMSq+TtoDH84YJQ7croFhVCa/11zmZ0nTOS7FsWP5URT4Pr4jSdwok9pUfrrmJ9E=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(52116014)(366016)(22082099003)(18002099003)(38350700014)(261026121527099003)(56012099006)(260925021911599003)(10067099003)(260925021311599003)(260925022911599003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(11063799006)(6133799003)(261009223027099003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QmVwSld0RnByUmN5UUx6UkVMSWk2Y3d3R1ZjRTIrbUlQVGF5ckRCZzB1akVj?=
 =?utf-8?B?Y0RjdEQxWWRZVTd5dWVicVNZeHNOZG5DQktZYmppWkFudWdIMW5ZbDVOTW12?=
 =?utf-8?B?NTNGWVV0Y29YYjlvUVhLRXo3WjlHQnBtbE9ZaWlGWFVveHN5Zk96MTBhS0cz?=
 =?utf-8?B?M0F0R09MYUpyN1NpK1pTNTRyUnlxcTBMekxrNHNuWGM0S1B2RlByZVJuYXh5?=
 =?utf-8?B?NUNpQjVqaEZjMEpacVAvSklHdDhaaGlxT2I2UXFuajd0UUNwTU9vdTZoM0lw?=
 =?utf-8?B?YUkvSkZKVng4ZzBkWHdUSkR3WXJTd2VLeEhjMGlGN2JBQ2d2MVV6bW9VL1ZK?=
 =?utf-8?B?U2ZLN1cxZ0plQkhSOWxWNjBQNDNCTm94b1ZCNlpxTkI2ZXZpcVdTdGZYaFJv?=
 =?utf-8?B?aFFSTmJyTllBMlo1VFpuREZ4T3BDQjZUZXpCbnl1UkdONVpaY1JJZ3JSVGNU?=
 =?utf-8?B?Vi9lTEtEYUs2SEFrV0ROWURyRUlnVGRQOEdBdjVKTURydWx6ZkZDSlJCOG5s?=
 =?utf-8?B?R3YyMlhqNmsrSEVXSy9LM0VxNFBuNXRlb1U3SExYNWhMbmp5N0t2QmR5T1JY?=
 =?utf-8?B?elBVcGNuM21IR25kdytqVkh1bXFmZ1lSamJVcUp1TzhXL3dUTUJNZ0s1Q0hl?=
 =?utf-8?B?RVFiYmR6WkZiYzlXUDlpR3gxQWhBWDdSWnRabDMrRjdKWmtSd2Z6Si9KeVpU?=
 =?utf-8?B?QmI5R01nbXk3QTNGNmZhQXhKQXptVDNsQm4zWTdSVHo2cm5IdlM1ODAra0ZP?=
 =?utf-8?B?bnBRbkZiNEpOUEEya2lSMmdiQXZoTkU0dFdTY3Z0SFJreWJiTzN4ZUMrL3BU?=
 =?utf-8?B?R1NnWUQ1ditzd0p5REd5RFpNYTAzckFwWDQ2Y29NUGNQVTYwc1JyN1pyanZm?=
 =?utf-8?B?WHNySEx3cHhQU1dhMFpsV1g0b3REODdUS0JxaWNLeklmL0RZc1dKRWhlM3Nl?=
 =?utf-8?B?Yy9vNTQyZ3U1ZWxLSlZwUnpLM0tqcDNTeVdmOEhTTzdoVjE2cFVydk1DVmgr?=
 =?utf-8?B?YVd3WVB4UDE4eG02ZlJFWGNlWXRUdG1VNTNyQUtYU083ZEY2dFFZRXpEcFNx?=
 =?utf-8?B?MmtLZThMREtBM2VMRUd3L256WXNnWHRuVTVuV2V0TDZXZXhYdFlOeDhNV0h0?=
 =?utf-8?B?bnNPUXV2MTFyOGJrSitjVVZFbkc1N2F5YTJoRlhEcDRTSUFTSE1hblVOc21p?=
 =?utf-8?B?c0xua01WamlUNitjaUZvSzZaSit3aHVhZGN4Sm5OUDNGZjhsQW5tNFVvZHVr?=
 =?utf-8?B?bVloMUJCdVl1d0lvNU5QUm5PeFZ2OXAxZVVDSUFNVHJpanlVSXJaZnpwQzhY?=
 =?utf-8?B?MmJYUVpjNlVtUWpQNVFJT0ZoSThwME9UL0NtTzZEMkFWMGdzcDRkK3ljR2xj?=
 =?utf-8?B?NGJEYTRrZjcrWlhhTVBWUXg5SVc0dW8xZGFzdThrOVVBNmNNd1ovaSt6NkM3?=
 =?utf-8?B?a2xwWXptcjRZSjJ6ZHk2STMwaHlDOXQzSVdRdjZMSXZmWmVNditMQXlVWWZF?=
 =?utf-8?B?RUxaNGZFSkkrcHRUQWxHZzNDVWEyTllMWWJRZzhpa3hJalNidGtXSlRkcVAr?=
 =?utf-8?B?alNJZEpqYXYzVkhpTUtjWkhrY2NUOXhDVzNIbEJlcHNOem13TVpmeEVwcHR3?=
 =?utf-8?B?ejFPMERjbFMyaDBYMFB5ZFlRZFBFc3dFbjUxZ21CMmFqMGVST28yajZ6VjZj?=
 =?utf-8?B?N2QvMStWNjZ5ajFaV1Y5VDcrdk9rRjN6NU1UQmluTCtNWEdyL3lYVVA1LzBh?=
 =?utf-8?B?SmY5R012eERxKzdKZEdsd3pZTmlnd3JJYkJsbnBxZ2F6M3U5ZC9ablFjMElN?=
 =?utf-8?B?WjEvWjFKNEdCZHlsdkE4UlhjQk9nWGl1ZUowZUhlQkpCNHVOZlJjMCs1Sm51?=
 =?utf-8?B?S2tEV092WkJWSms4blNtZEpZRGxEU0UrUUp5QXhIZk1xdWNrV2RBZ2VESzF2?=
 =?utf-8?B?T3Z0MjRkYWhFVVJ6SkZxV2NYL1FDZkdrbWEzM25ydlNjSzVlb0pNbGtaTmFG?=
 =?utf-8?B?MFVVUnl4VHl6QW5qdmtCTXFxdHBrY1FnUDUyQVNzMXRSc2xHY3hoaTJGVXh4?=
 =?utf-8?B?a1dCTXpOZCtMYWZQdTZwemIrdDhyVktmenVndjJ2S2kwcjhLa01kUFpoWVNZ?=
 =?utf-8?B?amI3ejlrNUozclZUQjJ2YkpSZ0pHYm1LSEdYcWhHT3B3WFA5blp0U2tiaThz?=
 =?utf-8?B?NmUrNkprTGNTdi9ZL051K1NKdUZLK2FING9ud2srYTl6cUxhKzNRK2ZsWHBl?=
 =?utf-8?B?QzEzZ3RGN0pQUG9obVhBWEhpYUtVTm9GNmRSbmtCaTVrZEQ2SDQ5VDg1MWlU?=
 =?utf-8?B?dEVtMGlaNXA2NDVYcFQrbjcrdG9paWtzb090U0hIQm8zNDB1M0lZSEE2aEpR?=
 =?utf-8?Q?tVrB1ERIdPatknJA=3D?=
X-Exchange-RoutingPolicyChecked: G7ohxqfINXGSrxknVieYx+gske9gASt/sxLZ7WIOPHMpQ5m6tgS8WLCzg32yGvScz4JVRch1W+ZnxQHvLINlgXsRKCHL/4U6G7bnGsND+gjO2IVXTzpT5Uf09ylQ6FChhqUUKxMBdD6502OYbgdanOFKrOsvvZftvqJVrH6NtHCvqKk+WzVYS2KYWIKDnmalYJups2ZNaIXQFerBuw779N7mPiY0pdImFSa0Zs7/9ryjcYADnLHMdTqRuj94EpT2Yo26iHrvM3w5xpXJ/Yvi99jwXW2MxPzsNuHQdbGmxMxNoxYtkPYCxaxC7g0u3N/4uZsigsZ3iQ8PaELOFEG+NA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4dedb8d1-16c8-4cf4-010a-08df55e48681
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:06:50.8048
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CTohhTu50V6lke1Jd77gJSA49xoRQN1bOeB4Unt6ATfbMeAp5AfUnYJ2+XN9AlUPRbecCmxNuTB1H+VaQRdkQFvXuKUTYSyMVo4OdbBDtJU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8083
X-Proofpoint-ORIG-GUID: jpwG_MPTeMzhIbwYss6TqDaHGdvUFgZQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX1FuXGVVXb4jV
 LDOx4khp1d9wutBWYsGkH7VsTiQGmVw9PW0JG9BIjHE4gTVTwP1ws+89ghis9cPR2wuRLVbfYFW
 5CESKvRt/6QuumkyLh6GDzWceibA7I09ncWOfrZfyCl/K5u507CK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfXzV3zlepeCtco
 N9CSjIgpADNakc63x1L+pkufqCzHe7AyMTg214A1hg3ijy3f5/zVAhWCF6EpcCtlcBuEL6r4e/H
 +G5LFPpnp/389aKfyuXpuN4vnRbBBTGvH9ToQEzr8+Ki7MX1bMYcF0iNieaW1T3gtLvN26fCxCl
 hT4gLXS1XsfyhiYNBozRuBmPcPM/GlEOHlBNIbTaFculudH78DI/4YCzKQWhHWrZhgYWrJD6GBF
 WQThSQRqjUXKMmHF637rsQs86fAAk51zlYW+hlzn0mtvKKDfg0LRVm9l0uMKsKrus8jiASRTWF0
 CVK4jadT/DG1+7Qoxmfnk7znqc5iEliTAt5LW7hz4lGpbvtFv7UCgIxDtBAr5r5MZsgNO5wQxfQ
 0xPSbdLtbOK0Eo36YgUxWOLizCrFBvCnWT0vYcUfuXP6iIOwk8ROZGUOH0GQO9Ui72nr5VzMMnL
 2trSS2D7cMoSJvjz6cw==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b19364e cx=c_pps
 a=gVSWREVB2+MMVoEXIx77hw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22
 a=PYnjg3YJAAAA:8 a=mDV3o1hIAAAA:8 a=t7CeM3EgAAAA:8 a=20KFwNOVAAAA:8
 a=Ts-6AtMENj6w9u1THSIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: jpwG_MPTeMzhIbwYss6TqDaHGdvUFgZQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090041
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B9ASeST1860110
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 11:06:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252372

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix overflow in std::vector<bool> constructors (CVE-2026-11469=
1)

Some std::vector<bool> constructors pass a user-provided size (or a
distance derived from user-provided range) to the _S_nword function
which does addition to find the number of words (of type unsigned long)
that are needed for that number of bits. If the size is close to
SIZE_MAX the addition wraps to zero and the number of words needed is
incorrect.

This adds a new function for initializing from user-provided sizes which
checks against max_size() so that out-of-range values are rejected
before any call to _S_nword.

The new function rejects negative values as well as large ones. For an
invalid range the result of ranges::distance or std::distance could be a
very large negative value that would become smaller than max_size() when
converted to size_t. This detects some invalid inputs (last before
first) at minimal cost.

References:
https://nvd.nist.gov/vuln/detail/cve-2026-114691
https://gcc.gnu.org/cgit/gcc/patch/?id=3D2ab9ded76e8714b1654260ac68a815c2=
0567cc09

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/recipes-devtools/gcc/gcc-15.3.inc        |   1 +
 .../gcc/gcc/0031-CVE-2026-114691.patch        | 295 ++++++++++++++++++
 2 files changed, 296 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0031-CVE-2026-114691.pa=
tch

diff --git a/meta/recipes-devtools/gcc/gcc-15.3.inc b/meta/recipes-devtoo=
ls/gcc/gcc-15.3.inc
index c6695b4a1e..65988d050f 100644
--- a/meta/recipes-devtools/gcc/gcc-15.3.inc
+++ b/meta/recipes-devtools/gcc/gcc-15.3.inc
@@ -77,6 +77,7 @@ SRC_URI =3D "${BASEURI} \
            file://0001-mapper-localhost-might-not-be-known.patch \
 	   file://0029-CVE-2026-102010.patch \
 	   file://0030-CVE-2026-115456.patch \
+	   file://0031-CVE-2026-114691.patch \
 "
=20
 UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0031-CVE-2026-114691.patch b/m=
eta/recipes-devtools/gcc/gcc/0031-CVE-2026-114691.patch
new file mode 100644
index 0000000000..2065beb73b
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0031-CVE-2026-114691.patch
@@ -0,0 +1,295 @@
+From 2ab9ded76e8714b1654260ac68a815c20567cc09 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Mon, 26 Oct 2026 17:21:01 +0000
+Subject: [PATCH] libstdc++: Fix overflow in std::vector<bool> constructo=
rs
+ (CVE-2026-114691)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+Some std::vector<bool> constructors pass a user-provided size (or a
+distance derived from user-provided range) to the _S_nword function
+which does addition to find the number of words (of type unsigned long)
+that are needed for that number of bits. If the size is close to
+SIZE_MAX the addition wraps to zero and the number of words needed is
+incorrect.
+
+This adds a new function for initializing from user-provided sizes which
+checks against max_size() so that out-of-range values are rejected
+before any call to _S_nword.
+
+The new function rejects negative values as well as large ones. For an
+invalid range the result of ranges::distance or std::distance could be a
+very large negative value that would become smaller than max_size() when
+converted to size_t. This detects some invalid inputs (last before
+first) at minimal cost.
+
+libstdc++-v3/ChangeLog:
+
+	* include/bits/stl_bvector.h (_M_check_and_initialize): New
+	function.
+	(vector(size_type, const bool&, const allocator_type&))
+	(vector(from_range_t, R&&, const Alloc&))
+	(_M_initialize_dispatch, _M_initialize_range): Use new function
+	instead of _M_initialize.
+	(_M_initialize): Add debug assertion.
+	* testsuite/23_containers/vector/bool/prX.cc: New test.
+
+CVE: CVE-2026-114691
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=3D2ab9=
ded76e8714b1654260ac68a815c20567cc09]
+
+Reviewed-by: Tomasz Kami=C5=84ski <tkaminsk@redhat.com>
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+(cherry picked from commit 2fd8866591b5aea7098835f80ab7e176382175ae)
+---
+ libstdc++-v3/include/bits/stl_bvector.h       |  24 ++-
+ .../23_containers/vector/bool/prX.cc          | 160 ++++++++++++++++++
+ 2 files changed, 179 insertions(+), 5 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/23_containers/vector/bool/prX=
.cc
+
+diff --git a/libstdc++-v3/include/bits/stl_bvector.h b/libstdc++-v3/incl=
ude/bits/stl_bvector.h
+index f190d1be5ce..24e5e7bf042 100644
+--- a/libstdc++-v3/include/bits/stl_bvector.h
++++ b/libstdc++-v3/include/bits/stl_bvector.h
+@@ -715,6 +715,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       { _M_impl._M_move_data(std::move(__x._M_impl)); }
+ #endif
+=20
++      // Caller must ensure the addition won't overflow.
+       _GLIBCXX_CONSTEXPR
+       static size_t
+       _S_nword(size_t __n)
+@@ -811,7 +812,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ #endif
+       : _Base(__a)
+       {
+-	_M_initialize(__n);
++	_M_check_and_initialize(__n);
+ 	_M_initialize_value(__value);
+       }
+=20
+@@ -909,7 +910,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	{
+ 	  if constexpr (ranges::forward_range<_Rg> || ranges::sized_range<_Rg>=
)
+ 	    {
+-	      _M_initialize(size_type(ranges::distance(__rg)));
++	      _M_check_and_initialize(ranges::distance(__rg));
+ 	      ranges::copy(__rg, begin());
+ 	    }
+ 	  else
+@@ -1553,6 +1554,9 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       void
+       _M_initialize(size_type __n)
+       {
++	// Caller must ensure this, to avoid overflow in _S_nword.
++	_GLIBCXX_DEBUG_ASSERT(__n <=3D (size_t)-_S_word_bit);
++
+ 	if (__n)
+ 	  {
+ 	    _Bit_pointer __q =3D this->_M_allocate(__n);
+@@ -1563,6 +1567,17 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	  }
+       }
+=20
++      template<typename _SizeT>
++	_GLIBCXX20_CONSTEXPR
++	void
++	_M_check_and_initialize(_SizeT __n)
++	{
++	  if (__n > max_size() || __n < 0)
++	    __throw_length_error(
++	      __N("Cannot create std::vector<bool> larger than max_size()"));
++	  _M_initialize(static_cast<size_type>(__n));
++	}
++
+       _GLIBCXX20_CONSTEXPR
+       void
+       _M_initialize_value(bool __x) _GLIBCXX_NOEXCEPT
+@@ -1588,7 +1603,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	void
+ 	_M_initialize_dispatch(_Integer __n, _Integer __x, __true_type)
+ 	{
+-	  _M_initialize(static_cast<size_type>(__n));
++	  _M_check_and_initialize(static_cast<size_type>(__n));
+ 	  _M_initialize_value(__x);
+ 	}
+=20
+@@ -1616,8 +1631,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	_M_initialize_range(_ForwardIterator __first, _ForwardIterator __last,
+ 			    std::forward_iterator_tag)
+ 	{
+-	  const size_type __n =3D std::distance(__first, __last);
+-	  _M_initialize(__n);
++	  _M_check_and_initialize(std::distance(__first, __last));
+ 	  std::copy(__first, __last, begin());
+ 	}
+=20
+diff --git a/libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc b/l=
ibstdc++-v3/testsuite/23_containers/vector/bool/prX.cc
+new file mode 100644
+index 00000000000..bc97b9bfde5
+--- /dev/null
++++ b/libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc
+@@ -0,0 +1,160 @@
++// { dg-do run }
++
++#include <vector>
++#include <ranges>
++#include <stdexcept>
++#include <testsuite_hooks.h>
++
++static void
++test_n_element_ctor()
++{
++  try {
++    std::vector<bool> v(-15, true);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++}
++
++static void
++test_n_element_ctor_dispatch()
++{
++  try {
++    std::vector<bool> v(-15, 1); // in C++98 this calls vector(Iter, It=
er) ctor
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++}
++
++// A Cpp17RandomAccessIterator for which std::distance always returns a=
n
++// impossibly large distance. This implements the Cpp17RandomAccessIter=
ator
++// API but doesn't meet the semantic requirements.
++// For the test below, all that matters is that the huge value from
++// std::distance(first, last) causes std::length_error to be thrown.
++struct FakeIterator
++{
++  typedef std::random_access_iterator_tag iterator_category;
++  typedef bool value_type;
++  typedef std::size_t difference_type; // should be a signed type
++  typedef const bool* pointer;
++  typedef const bool& reference;
++
++  FakeIterator() : val(true) { }
++
++  reference operator*() const { return val; }
++  pointer   operator->() const { return &val; }
++  reference operator[](difference_type) const { return val; }
++
++  FakeIterator& operator++() { return *this; }
++  FakeIterator  operator++(int) { return *this; }
++  FakeIterator& operator--() { return *this; }
++  FakeIterator  operator--(int) { return *this; }
++
++  FakeIterator& operator+=3D(difference_type) { return *this; }
++  FakeIterator& operator-=3D(difference_type) { return *this; }
++
++  FakeIterator operator+(difference_type) const { return *this; }
++  FakeIterator operator-(difference_type) const { return *this; }
++
++  friend FakeIterator operator+(difference_type, FakeIterator i) { retu=
rn i; }
++
++  // Return an impossibly large distance
++  difference_type operator-(FakeIterator) const { return (std::size_t)-=
8; }
++
++  // These are meaningless results but not actually used by this test.
++  bool operator=3D=3D(const FakeIterator&) const { return false; }
++  bool operator!=3D(const FakeIterator&) const { return true; }
++  bool operator<(const FakeIterator&) const { return true; }
++  bool operator>(const FakeIterator&) const { return false; }
++  bool operator<=3D(const FakeIterator&) const { return true; }
++  bool operator>=3D(const FakeIterator&) const { return false; }
++
++private:
++  bool val;
++};
++
++#ifdef __cpp_lib_ranges
++// Wraps a std::random_access_iterator as a Cpp17RandomAccessIterator
++// except for having an integer-like class type as difference_type.
++// This one is _almost_ a real Cpp17RandomAccessIterator, except for th=
e
++// difference_type. Again, we only care that the huge distance is
++// detected and std::length_error is thrown.
++class Iterator
++{
++  using View =3D std::ranges::iota_view<std::size_t, std::size_t>;
++  using ViewIter =3D std::ranges::iterator_t<View>;
++
++public:
++  using iterator_category =3D std::random_access_iterator_tag;
++  using value_type =3D bool;
++  using difference_type =3D std::iter_difference_t<ViewIter>;
++
++  Iterator() =3D default;
++
++  explicit Iterator(ViewIter iter) : iter(iter) { }
++
++  const bool& operator*() const { return val; }
++  const bool* operator->() const { return &val; }
++  const bool& operator[](difference_type n) const { return *(*this + n)=
; }
++
++  Iterator& operator++() { ++iter; return *this; }
++  Iterator  operator++(int) { return Iterator(iter++); }
++  Iterator& operator--() { --iter; return *this; }
++  Iterator  operator--(int) { return Iterator(iter--); }
++
++  Iterator& operator+=3D(difference_type n) { iter +=3D n; return *this=
; }
++  Iterator& operator-=3D(difference_type n) { iter -=3D n; return *this=
; }
++
++  Iterator operator+(difference_type n) const { return Iterator(iter + =
n); }
++  Iterator operator-(difference_type n) const { return Iterator(iter - =
n); }
++
++  friend Iterator operator+(difference_type n, Iterator i) { return i +=
 n; }
++  difference_type operator-(Iterator i) const { return iter - i.iter; }
++
++  bool operator=3D=3D(const Iterator& i) const { return iter =3D=3D i.i=
ter; }
++  auto operator<=3D>(const Iterator& i) const { return iter <=3D> i.ite=
r; }
++
++private:
++  ViewIter iter =3D ViewIter();
++  bool val =3D true;
++};
++
++static_assert( std::random_access_iterator<Iterator> );
++#endif
++
++static void
++test_range_ctors()
++{
++  try {
++    FakeIterator x;
++    std::vector<bool> v(x, x);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++
++#ifdef __cpp_lib_ranges
++  const std::size_t min =3D 0, max =3D -8;
++  auto i =3D std::views::iota(min, max);
++  try {
++    Iterator first(std::ranges::begin(i));
++    Iterator last(std::ranges::end(i));
++    std::vector<bool> v(first, last);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++
++#ifdef __cpp_lib_containers_ranges
++  try {
++    std::vector<bool> v(std::from_range, i);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++#endif
++#endif
++}
++
++int main()
++{
++  test_n_element_ctor();
++  test_n_element_ctor_dispatch();
++  test_range_ctors();
++}
+--=20
+2.53.0
+
--=20
2.55.0


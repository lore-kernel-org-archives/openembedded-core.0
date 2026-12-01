Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.12])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11993.1796134642801720550
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 06:17:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@est.tech header.s=selector1 header.b=NKFOfUQ5;
 spf=pass (domain: est.tech, ip: 52.101.65.12, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=amMlGy0AyKPOFt7ulohSwUqLVGUZVLabNuEQ0kn7jkJebWoZvKc7lipaR3jfZtnlBDnP9Aj/GEfxua6qoN+82C0lT3EgVqHnOmGFOMxFssXOqLCDx1a51yr132dAPMRfbHcX7AHQ5mdLFytDrP48jO0oIPlv2hkcvbOzaiTXPhXhZQRYYod6Kfp3wSwspccnX5QPPH5hcgjVvxJkiatkJvxf9wUvkY8CMfUgoumSboIclFUx+qpnZRVbhWoC5KstSFKUrLPBJscmpmoD2QbdM1SUyjjuZ0vdtvR7wqAtrH7cJrx97l3axQM/NQPLLEpXmr4yGLCjRB+LyfxLuIet7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k5BoOvIidcBJ9p4bPXO7Lzg6r2TwRPGnBhMOgWIlMmk=;
 b=YpPieGhQLBL0LRCKjSpGO2AFuEZbpLHPDk4cwsCDY6pZepSU7QdtzzKrKFr6CB5kdsT7BkCfPv+PwiR2aXlzwpc27SG+VuxXwnbig67yg7iARIjjaO8YnQaEI3kk4cPRmUV+54Y61ES0wDVrxnWy4GasDWCp9I/FjtHXeOsnuWrg5/Uw169AbAF0QeXp9Ybd8MmoozrGYgHHXsKg8ns17TkEaTtHBiryKTRIAu9mY5UzocjZHEuHpczEkGokflWXDFvf9kRo/O2EjSzcev5BOMBolcISPRYOzNzqBH7tCy9DKBymI4UtFXamW/c4SYbeR5QiausmO4P0aoupq65RpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k5BoOvIidcBJ9p4bPXO7Lzg6r2TwRPGnBhMOgWIlMmk=;
 b=NKFOfUQ5yRUHTZwMniwCbJHjqPs8Yoe+Zuc5a1nFd9x7WOGkF4hS7zD4MULhKQFz1MWqp5EzRLWuSwmXX2jFdCZArUv9WYR7Cwn5hEjvp2+eHXhzoIw61NdIGTZTN2pcwhP0fqkqnpTOt61CYVqaupblNbIDL+fItZr8KuLSzhuZrkm17SblQBuhxOWj1ox9ZH0D9DDMfO9WaUvoZfa984k4K2CgA8Avx5qa6QqH1Yqa3mAS+fRUZqgOCMLftejSYUWUoeWXoDsTv+fbGJXP2qOYHKAMPD2zR2Aate0NpjmUJazeDTdQ7ImbUuQkQEKj/8eWhWydRXco1GPXnC1DIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU7PPF88BD08E63.EURP189.PROD.OUTLOOK.COM (2603:10a6:18:3::adc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:17:17 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 14:17:11 +0000
Message-ID: <2b00459a-2171-4c96-8e5d-21a0a449b960@est.tech>
Date: Tue, 1 Dec 2026 15:17:09 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH 3/5] dbus-glib: upgrade 0.114 -> 0.116
To: Ross Burton <Ross.Burton@arm.com>
Cc: "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
References: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
 <20261130123838.40497-4-jaipaul.cheernam@est.tech>
 <C2A53654-3779-4CDE-AF31-BA87EF3DA224@arm.com>
Content-Language: en-US
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
In-Reply-To: <C2A53654-3779-4CDE-AF31-BA87EF3DA224@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0147.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::29) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU7PPF88BD08E63:EE_
X-MS-Office365-Filtering-Correlation-Id: ab5d3e56-0a2e-4836-1c03-08df4fb5ca58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|56012099006|10067099003|11063799006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: 39oxxCyICofPJmpwmIk7lh0gE/gF8372PcKeo5HulBp73LRgp8Qm1wbKeXHpKTwWbUPRiKoFWo4G8JdSzxmuCXH42rNIlIMEqmXTLVd3G2pOVjZMcuAHKyWi9qvDP/EEtqHZhFjVY6utRta/zl1v80Pts6PAZWux9D+Lp69n3zmdbwPi0vWiGtFVq45krFzVepmL4onzilQW4twfKsAMsNWF+yVjQJ9MdcMTJ39SuykMxFF3TJ8Y/wlK71FJcB3PJxdh/Dxu/yRJPseN4ICxY2BLeLP3kDshZnTs8CirttRTxRvsG/4WD9FQKK3HwrnNBatLl/y9/S4N1tVLms9CK19KJpZdqGhyI5aAX7fu2NvDjdoyaQVborrQhwDoFIVYGSi7ZcbocERcvKmxKEAO3S+2A/+MD+gufldcqaTm41uYx0O+MYH+kObdhFYLMAFhr3a+K6YzBJ3cmsAkX2TnOJ5fsZOo6U3smmPPABcJ0ZZ+hj0KTXDScWpfQ+07JnHUBstUTN78+wtMM5RGPqd0oTe2GuYq8fYDynaugp/RDXtENiPy9rGhLL/3APNXQBEzyaZnoS7j3tpmsQsLMsKlHCLfKpO33D6VDducxb9owjlLA5WgYmPs8bzmSUnuNietvXb2xAqTdW00pdj1uQlMllw7g1bv2dMAZO91iI9vSG0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(10067099003)(11063799006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eXJVSmtMTEQvenRiRXhXK0ZsQktZWVZRNzVBZUdYNFZScnEzQ1dpMGo5Vnhu?=
 =?utf-8?B?cWVjOHdKWS9SSTRWWVQ5bXV3aGhETkF4K0ZOUWJJdVBpbE5yUTYrU2w3T2Rz?=
 =?utf-8?B?bk1jOE93YXpBY0VzN0tPUWhEM2JFQ1VwWkg5MTc2YXp2M1VJTVplc1JzVmF5?=
 =?utf-8?B?K0RCR2V6NG1aTXBySlNkS0ZPc0d2aThoelFXV2xJYS9VNWVhdEhuR3BxMllG?=
 =?utf-8?B?MlZ3UzlUcEt0OEdjZTZ4RWhpeEtrYkp4Q2hPTjNsQzFnRmFQWTJyQlhnNXlw?=
 =?utf-8?B?MEJacFlaTkZ5OUpDTEhaVFlib0V1YlVudDNpaGxWVnVOdUtzVGxtaTRXNHk3?=
 =?utf-8?B?Z0FoWUozRzc1bVNHVWtsQUNLSDJSZmdmMW5LVlNDZ2VDdU5Ya0lCc0ZDOVBQ?=
 =?utf-8?B?b2c3ZDV0WU1XaDNoSmx1aHZZNjd2QnpGeE9aazJiS2VPT2J5cTN3VklCR3h4?=
 =?utf-8?B?RWJNT0t5Rk5Gdm9XQnJLNGlCRmtuV2Z5elpPcHB2SWR1bXdNVnZmRzZwRUtD?=
 =?utf-8?B?dFBscS9RcmpDUE1BNkJoVk9lVEg1UkN0a1FERzh5NXVJZFRFVlQrRCtIQ3Rj?=
 =?utf-8?B?VGtKa250K3VlR0M1MklVNVo5K3hsUnZDTW02NEdja3VRanArWVQycXdBakdP?=
 =?utf-8?B?U3FWYXZDYVNONG0yQk9ES2ZubGZ4dTdZeWMvQmxkYUY3bDZNN2k1MThuclB5?=
 =?utf-8?B?SHF3ZGorSVFFMHdGaG9pM2N4WXhUTCswL1J1Qk81bEg0YkNId3M5SEpka1Yr?=
 =?utf-8?B?SW5EUkpMN1NzMkdtci82TkNuMmg2RlhnZDdFbFpWYWJqMlJnMTJGak1sRjUr?=
 =?utf-8?B?V3hmbnZCcGVrdmo0elNzcHFJbmo3bXBuclNtZ2M0VlpkYXM4Z1FIM3owNEdr?=
 =?utf-8?B?TUoza0Y1eWtKanBubTJtUklpZ2FaQlQvanV0NGkrZXhaQ2x2YjhreXlYRjJn?=
 =?utf-8?B?UHp0aG1aSVpRSlVqRWtHN3dsTFBXRUI5R0FlZXNwN3o3bFlYdzZ6QWZDWjd2?=
 =?utf-8?B?Q0RLUTNuS2IvaWcrTHdGUWtub1pHK3JPZVdaKzgvUnR5MW0zODlRcEswVVdK?=
 =?utf-8?B?c3N4VndRQ251SGgyTDZrYkZUUzEveXhqOVdxTTlMQmJ3eGd0SkJoZFI5YklX?=
 =?utf-8?B?MUJNSWxUbXhyMnA0YXdnMTB4elhUbm5PUTBJaENGTDFLZUJHbmZHSGRVQXhl?=
 =?utf-8?B?NXBKblNtTml1NmpBbjVQRlNnZFFMRFBsSEhqNi9rY3lBV0Q1QUlyU2N4TWth?=
 =?utf-8?B?eHlpcW83cmd6RVNSNkxUd0lPbjdpcnBVeGhvaTN1SzNQMVlkbkFoTHpBdlJy?=
 =?utf-8?B?KzNSdUhNMk9sb3FsTEVGWEhodXA5Nlg5ZlpmMUpzdFp5cExrNlpwY3crWEEv?=
 =?utf-8?B?TWVwMmc4bXlpRzdsRnZoNkp5UTJjUTVrUkVyZVlwQXVhM1lDSVZaMTVWOXgz?=
 =?utf-8?B?U2l6RmxVbmo5ZUxTM3lHdEJmWmw4NmZ2WWJ2ZkdWMzMrQnZHcTk0Y3hyaklp?=
 =?utf-8?B?ODk1Q3J3VWxVeVcwWDdWL2taM281ZUhqNmtIa3dvUER4VnoyVnAyZDR2RzY2?=
 =?utf-8?B?ZHdaYzVpZUFmdG5heklLalk0Z1g5QS9rOVlvOEhoSE8zQnRyVDBNWG9LMm5T?=
 =?utf-8?B?TGhwWFc1SDQxNnY2VEVpby9uMnB5QS8ydGxrUk9nY3VsdmNWZ0RPcDRZNVQ3?=
 =?utf-8?B?Y0E5VGx4bVlCU3Z5ZFJNNkEzSDBzUTdvekZQbWF1RnlITlNJdnUzUEJoVUNa?=
 =?utf-8?B?S2U0RWxGRTVQK1h5OWpSeDlncnE3YTUwV0wyUUw0SWh6ZXNQMFVRQXlzZDNE?=
 =?utf-8?B?NHpnNi9DdmtDZGpZbDg5Ry9zdFBLTUdabnlyWmZneGIwQ2kxME45REJkL2RX?=
 =?utf-8?B?amdpYVJPSEM5UXNFYzg2Zk9xMWRLcEhiYVM4b29QQS9jQ2hFbWhlZldJK0tM?=
 =?utf-8?B?RlBNNGt6aDNGUkRpeE0wVXNabC9FUDF0bFhlZXlFdHB3aDFFNTd5QnZNZG1r?=
 =?utf-8?B?WlRFblN5VWQ0a0hzcE5MT2xBOEg2V0hMZHZMMlEzSXljNGxhTkNiSEFVOTBz?=
 =?utf-8?B?ZUpIenhkazU1cnUzQmhJNGdJM3pWekNIY2wwbUVsR25TYWg1elNVUis5d1Yx?=
 =?utf-8?B?ZktycGZ0T2R2QXJ1RUs1bVZ3MDA4d29uN01tUVFKZXRnVkI0ZEwzenllbEhz?=
 =?utf-8?B?eFFmRXVwVmJuZEhvaEphNDh1MktLVmQxTmlSdVFVdnlWYy90L0pKeGlJbXBJ?=
 =?utf-8?B?UTV4dDlOaU81eFduZU1iWXUvQy9sa1BhVS96RlVVNTkxSFNmbGdkK3RSZ0oz?=
 =?utf-8?B?M1hxTEFiZGVzeXJremZpK0MrUHpsR0dDOTBkQkkzWGVNSHpKbnFTMERjSlI1?=
 =?utf-8?Q?ITz6+tz4yFJ4DJdk=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ab5d3e56-0a2e-4836-1c03-08df4fb5ca58
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:17:11.3634
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y24TzPq8LaD/09Mp+Buai05hGUfLUUMQ56o0YbzhfNFFi5HfbewYmIyVFM+/uCRF0Ri2Es17g2U/BVxae4ilekHVaRZ/jrMeBjcIp0CXOhc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU7PPF88BD08E63
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 14:17:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251741


On 2026-12-01 14:59, Ross Burton wrote:
> Sounds like we should remove the bash-completion inherit then.

Good point and I will do some tests around it and sent.

Regards,

Jaipaul


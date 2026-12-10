Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.141])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22235.1796913874772515759
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:44:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@vaisala.com header.s=selector1 header.b=gO5e5ote;
 spf=permerror, err=parse error for token &{10 18 spf3.vaisala.com}: parse error for token &{10 18 _spf-dc57.sapsf.eu}: limit exceeded (domain: vaisala.com, ip: 52.101.84.141, mailfrom: niko.mauno@vaisala.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gbD0QiNXOsSHrbVE3OWPstCcLht4EFm5DuZdRQYNVSQXeRY7tHOy2SG0IeNn1A+acxoMXZiilQV+47aH0ntT/x+A+uO5S77+wnlwXvwN6bMbYzSBSTsD1y4QuBlD/MbdMP3jSGNyZQ6MREj0QKD2osCimEZddx2cJeYzhu1GaZDIAM3Z0Pj6kH7O8Vf+rAMTEbCazq8fOmrMIC0rhj4Dh8Rx85h5z9e5kOd+MTeEUjIs88WYaA+0dz2pXuqaP72cjzUFuTiCs1e3OB8pVR+DN5Snz5Ug+s4VYaNivNd/u7WE2dtYC9sppzI6GIdzlKuPZxWLYo5ibpTFeXIO4zTDMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oEiPfjGr3OinFmAmQUfb+6EQXuGwVz3YFqLYlLlaedA=;
 b=QbOOorxtx+E1eF2wIVHSgrwfRFCkvp+i6SwEsipn5Q4AqpFOk/u2mpCIV6Bdd8deVH9oe9O7fsnbS10BmmBd+vM1Fcvx9hESiyeD9AS04GV/LcRDFqpCyY+jJCvfq+qxSQWfQPF6MkMUtVKB6xCW/LJlM7ZWInDws2tTW+8Zjo8Gbo0hc8LHjMjcROcj2l64BLLSlI/N1GECAP9R65ZLYE7pZNT/vis01AyzcKsjkH0An7FyhXsTwfZSk7gFc8UWWZxfyvGGmYUPPyF0fN+jpIt3jA+ZMN7uQfPsFss15Noq5byE2MJ5wNmuA15bcJU3Q1hfgeJZkMaDUJj6ORSJYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oEiPfjGr3OinFmAmQUfb+6EQXuGwVz3YFqLYlLlaedA=;
 b=gO5e5oteRroU7r+pkoyBYG5ucjjaI8u2Eyif7ren+xYdOweRFEyjFtH0YOa7GQck2ouCCYz/e6gmrwudzAPDknsPceSWIRtC3qqPTPTE8mHfPXMwXfZLOZTBpdbeoTQLJa/BBtUYSwlUSZUS/d9aFGadPB/LC/Tn6tlyUyWy/K86QI7bfLtIack+/D85ogR9buLkXe51RnUxaiTn2Vn/4L7mjimxdpCQr8MTtW25oaETd084MR4aTnKxdXEXHFYd/M/HAXXbRCORJRb8BDweXua6ez5QWLrup879BiFgZcA4D+bS/WKTS0FUy2qAWhnqJwmFiROkKcFbeRSl1Vnbxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from GVXPR06MB9766.eurprd06.prod.outlook.com (2603:10a6:150:1dc::17)
 by AS8PR06MB7352.eurprd06.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 14:44:31 +0000
Received: from GVXPR06MB9766.eurprd06.prod.outlook.com
 ([fe80::485c:86c9:bd8:53bc]) by GVXPR06MB9766.eurprd06.prod.outlook.com
 ([fe80::485c:86c9:bd8:53bc%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:44:30 +0000
Message-ID: <94bd4607-7bc3-41f6-90dc-823852098a32@vaisala.com>
Date: Thu, 10 Dec 2026 16:44:25 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH] sbom-cve-check: Read the SBOM through
 IMAGE_LINK_NAME if it is set
To: paul@pbarker.dev, Esa Jaaskela <esa.jaaskela@suomi24.fi>,
 openembedded-core@lists.openembedded.org
References: <20261204183008.1948784-1-esa.jaaskela@suomi24.fi>
 <DNH3GZPL5T4N.FR3ZDZFQKBDA@pbarker.dev>
Content-Language: en-US
From: Niko Mauno <niko.mauno@vaisala.com>
In-Reply-To: <DNH3GZPL5T4N.FR3ZDZFQKBDA@pbarker.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GV2PEPF00048098.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::473) To GVXPR06MB9766.eurprd06.prod.outlook.com
 (2603:10a6:150:1dc::17)
Return-Path: niko.mauno@vaisala.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GVXPR06MB9766:EE_|AS8PR06MB7352:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9906e38e-86a9-43d0-bf0a-448f2100fa17
request-id: 2a135160-40bb-46cc-e27e-08df56cc1901
X-MS-Office365-Filtering-Correlation-Id: 2a135160-40bb-46cc-e27e-08df56cc1901
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|56012099006|4143699003|3023799007|18002099003|22082099003|10067099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: rMuxrQxtqtDw8GjsQ9nT23OPFxWLo5niBru4em1+glxX9THMhH/7WVBK/qkqal0N5QniBp9m+1HVFWqY1HH9cjngyTmsr7wi1cFlRvLFTJiVqERu81jscUAMFn22Dc61LLnUa171Fr/AWIcjU4s3LtEs2Y0gxIYBohbEI9afwhwV1S9OOj5tFr3N5pNRqlwHATkEYCcU+ngZoONt4ARC1pc0vlG7NzYUZfboGNSqmVQeWFbEoWGF6cMwsfvP9mXf2j+PTysN44rrI3DXhZ//b6SpG3k+RA/66uAWS043upewU9sMQhfzooDZPcQv0khI32AN/Q3/Z3dBT05S6ug3TlJv0dMhqRb0sED/FaDGNjqycPUSV+qK8eVoj6WQdphFkDqtFLNCaGmYs94qrrXKVlI21iuxXlbKeLIJ+Ny+IvG97qErJd7sYI5E/p/kGPK9lb6mu+u9trEz4m47OXQk96BB+90A0gblOVcE4ppSwyPUm++WMGZ5+QN7HnEuSag1YdtHquqJzFIT6/vI0lteMbTsr3H+0zByiR70hhbSGNHDJbf4YS3xNFmI3M192BllRxdhpPWt8deIvSaP/FEpo6ck5DoO2zZtXkgxoV5iMiqMD3U329MSeL54JC8P3r1b
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(3023799007)(18002099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022115727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q014NWhxYVRFT1pOYjBQc0lHejVMZkNhM2lrNVpqYXByUnptU3htNnlzM3FP?=
 =?utf-8?B?UDcrYjVMYkxyZldrVlhVTFRYdHZIWWkvNjc1aHZzQi82Y01xRlRXZUdkR2k3?=
 =?utf-8?B?VklyMWJ3YTNDS3BQbXB1QUVUeEZkRlFhUG1OblNXZ0lEOGxscGtVemNSRjR1?=
 =?utf-8?B?dmdkcU5PREdjSkFXK3NoaFFLMU1QN0c4SzJSTTllV0Nwd2pqdXgramZCNy90?=
 =?utf-8?B?azl4V2xUSDNqSnNpeWY3RmZQeERZdGVtUWdSRVFnL2F4bUE2aEM4ZitWeitw?=
 =?utf-8?B?YkRhdVMveE54aU1yb1p6V2JmMDVQZll2bjJPazBEY3l6Qk93TEViSGlhT3hJ?=
 =?utf-8?B?Q0VsRFdzVDI4RzNsL213UCtjMEVLNEtJMWt2K1RIZnNSYWtDb0VoVkN4YjYr?=
 =?utf-8?B?NXZKV0JjMDBQWFlJUDMvMHdEdjExR3l4bnJGMENienUweS9oYjVrK3BKNzZh?=
 =?utf-8?B?WGFoREt4TXBzZGJ0eHQyNkRjK3FSbkdnemc2Y1ZXTnY2aUhRQmNzcVBteTEw?=
 =?utf-8?B?T3BRNVoyN200QTcvK0pGRWpVVW5ZRWRhTlc0UkVIZm5hbnM1c0hiYUhFYk40?=
 =?utf-8?B?K2Q2ZnZVSU1pK1dpL3F6ZVZxVW9jS2FmVDR1M0ozWjlxbWducU80MFFnZDBE?=
 =?utf-8?B?eEZ5TzNxS3djNG5sUkNRWTNXcEx1dTZ3eTNvSEUzeExTQmV4RjBVNUF2bGFl?=
 =?utf-8?B?Y2xBYjBqeUNiWXA4VERCaEVoTEwxdXlqczhvLys2YTJrMnNyd2lhanNBdjdp?=
 =?utf-8?B?ak11R1hNSTNScm1OTENHVm02REdtbTNMNWN3eFdaZjVMZXBpNzMvVzNYSjRp?=
 =?utf-8?B?VVVQa2pZZmp2NlFJUGlJT0FxVUxGcjQ3WmZndExtZTBxVHViZEFWcWpPV3Vj?=
 =?utf-8?B?UDdqTVFoS0EvdnVBdzRQRWQ0Nit2bkFFaVF6Q3l3YnoyZDUvZnE3dkFJRTNh?=
 =?utf-8?B?TEtzSlpQb2FRdkFhTXlqamxUdVdSUmpNME1GelZRdkVJaFRXTmcya0VZK2pI?=
 =?utf-8?B?c3FwQnZoU0hOTXZicGpRUndWTTF5WENWcXFPQ1BwbzY0MVQzTVRYT004U2Mz?=
 =?utf-8?B?aTNwTnVCaWQwSnQxWVZrVUliZkVSKzJwQzBaZkF3bC9uR28rSnhZYWI1N0Ri?=
 =?utf-8?B?M2hJM25XelRoWUkyUWRxbEZ6Ry9jbDcxM2E0N1BhajNWK2treStzekE1NnBX?=
 =?utf-8?B?SExzRHlPMDJnTGtvdVMzdE9ocEVpV3BFbHZNQ20xVnVCQ3hBUHJxbWNOOXdG?=
 =?utf-8?B?Y3lzT3ZHYkRneGxMaGQ2SW9VSGtsdm9ra3V4MVBwV1QxMHppQmpTUFZoM1k2?=
 =?utf-8?B?dkRnUElMcUlYQm9ydWdySlJra0JpY1NLWUZoZjBKaGFNZkhIY05NVFBOeUNP?=
 =?utf-8?B?TnhaUnU2dFFtUENCcjNXWFpuaE5Ea2JwMzgwZ2l2MVpDUWM0ODFnaDdtZ0Zu?=
 =?utf-8?B?SitqalNsdStyTENya21kMWgxdk5SYVZiN1dsOExiZEZZa3lMTlhTa2MzcXli?=
 =?utf-8?B?K1hNcS83bnNpZjZ3dlVYbU1RUi8zeWhVaGZTU3RISkNsdGZsNm91Nm13N0NK?=
 =?utf-8?B?L2dDZjJPZ3g1bnJXZGpvbS90S0dJVUFsS2EvLzRMRjM1RFhXN1dreXBWQTNY?=
 =?utf-8?B?WHhZS3NIeFEvaWN1bXJHV25FS2JJOVNMMlJvQ205UDVSWStnQ2VXT0ErdHB2?=
 =?utf-8?B?NDIxa0VLWVVtL0FNRGxlSzlub0tsQldmTktJek9ueTNYclZHVm5qYUJZQ1VH?=
 =?utf-8?B?K0R0dHNyd0lRMnRqbjhqZm9rMEd0UkhqQzR0UXZWa3VONFBWVElaNEtyTUFO?=
 =?utf-8?B?R0Eyc2k5QlNYWGFIdVQxem1ZL0NGM2ZxR0hlam1KTVZVUzlpTmExejl4TjJL?=
 =?utf-8?B?dC90NGpVVXNRZUtYRENiTkR1aUtFaHhpaVlsZmQyY2lhTjVjeXE4NVZUYW5o?=
 =?utf-8?B?bFZjS3NFeUhvZy9xZGR6eGxGNTc2NStmNUFNTFdnNnRIcWJYSnVvSXJEcTZV?=
 =?utf-8?B?cUtjREYrM096Rnk3VEN5N3JUUk9LK2w4RFgxWEFKWTMwRTdQSW4zWDRIaThO?=
 =?utf-8?B?WXNMYzNDT1QvVVYzTTRBdTExS29sTm9CemlnalVhZDJDYzh0T1FZM3pFSFJN?=
 =?utf-8?B?SEp4Q0dxeW4xZTdPellYU3VxU3hMRFo0WlVlazF3NE9BRElMbS9aZm9XZHJD?=
 =?utf-8?B?VDJUUnNjMU1QQWlhOVBuTGk2OEtKdXRiWHN2THNaS3ZDb0ZEMzBmbW03Sm1W?=
 =?utf-8?B?Qk5JZkREcEhKbmRtS1p2NERMeng4T2oyTXphR2dOMG12RmNaRnRXcWV3NHNi?=
 =?utf-8?B?bEExVkhrZHJJREJCU0gvRENkY1FZS0RrNGZaSndkVFdiRmFudVBWUT09?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a135160-40bb-46cc-e27e-08df56cc1901
X-MS-Exchange-CrossTenant-AuthSource: GVXPR06MB9766.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:44:30.4712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kIxL/hF42iwopxtLBptnNHiq1PSHdBaVLyoT2xvrFz7FyPYG8UcLr75x79or6YdyAi1znfE0kqOc4FLNSJXrvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR06MB7352
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:44:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252545

On 12/10/26 3:41 PM, Paul Barker via openembedded-core wrote:
> On Fri Dec 4, 2026 at 6:30 PM GMT, Esa Jaaskela wrote:
>> If the image content stays constant and only the CVE databases change,
>> which the AUTOREV in the sbom-cve-check fragment makes common, the
>> do_sbom_cve_check task runs again in a new build while
>> do_create_image_sbom_spdx task is not re-run. This in turn results in a
>> failure, as an SBOM with the full IMAGE_NAME containing the timestamp
>> cannot be found.
>>
>> Read the SBOM through the ${IMAGE_LINK_NAME}.spdx.json link if it is
>> set. It points to the SBOM of the latest do_create_image_sbom_spdx run.
>> Fall back to ${IMAGE_NAME}.spdx.json if IMAGE_LINK_NAME is empty.
>>
>> Signed-off-by: Esa Jaaskela <esa.jaaskela@suomi24.fi>
>> ---
>>   meta/classes-recipe/sbom-cve-check.bbclass | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/meta/classes-recipe/sbom-cve-check.bbclass b/meta/classes-recipe/sbom-cve-check.bbclass
>> index 451595f1d7..3a9fb39df6 100644
>> --- a/meta/classes-recipe/sbom-cve-check.bbclass
>> +++ b/meta/classes-recipe/sbom-cve-check.bbclass
>> @@ -14,9 +14,9 @@ python do_sbom_cve_check() {
>>       """
>>       Task: Run sbom-cve-check analysis on SBOM.
>>       """
>> -    sbom_path = d.expand("${DEPLOY_DIR_IMAGE}/${IMAGE_NAME}.spdx.json")
>>       image_name = d.getVar("IMAGE_NAME")
>>       link_name = d.getVar("IMAGE_LINK_NAME")
>> +    sbom_path = d.expand("${DEPLOY_DIR_IMAGE}/%s.spdx.json" % (link_name or image_name))
>>       run_sbom_cve_check(d, sbom_path, image_name, link_name)
>>   }
>>   
> 
> Hi,
> 
> It would be simpler to always use ${IMAGE_LINK_NAME}. Do you have any
> actual use case where IMAGE_LINK_NAME is not set?
> 

Hi,

Regarding actual use case, we for one build with IMAGE_LINK_NAME = "" to reduce the number of files published under DEPLOY_DIR_IMAGE, with IMAGE_NAME set to a value which does not contain a timestamp.

Also on related note, https://docs.yoctoproject.org/ref-manual/variables.html#term-IMAGE_LINK_NAME states "It is possible to set this to "" to disable symlink creation".

-Niko

Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.79])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11802.1796995442210086067
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:24:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@vaisala.com header.s=selector1 header.b=OQ61r3zT;
 spf=permerror, err=parse error for token &{10 18 spf3.vaisala.com}: parse error for token &{10 18 _spf-dc57.sapsf.eu}: limit exceeded (domain: vaisala.com, ip: 40.107.162.79, mailfrom: niko.mauno@vaisala.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lQOPc+7y8XFRh4W1VA+V5HhkqU9UAz69snBF8KIGRG+Q+WdciDncgXdFJ2vppo2NjkyUrrpBzNyeAj+HXCQbcxfsqq2ynX7EAs5xU2KRqMyCcWVvRVxQ3xdQX5wDUT91r+KN8yI5QmHR7Q4Dp4zU/tQXS8VeD9p0RsDIDa+Gj4EO8sOgxI0VANkymnvK4nBuo8P3od3dNuR7ENY6Cco/V8LAg6GqXsnyr9qt3O41TAM+fNE0yWaXSykCNL4n+9XyRDZ+7XAuTqs5vH9A+svsGpNJccgaN7mDuRhIXR/1+8bY/tSSHc7Pt14a/HqxdnDMWQFJKjC6GdkfwX9iO54dIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Su8JUscF64lk/DHdk0trvDxTkmyxwIxvN6AUkxk+kXw=;
 b=hrTAsb+SYf+RoJsH7dgHQDnOcXWaa3sHFjC5GlUsatAjYuRrBZ5BndVh+aD91ktndJy4hZAWzMuSq0ZCdTAGjXZzUjZF9E1CQYtPtzkbZNbgPm13p9gs39LXyhVTd9zoO5kcpACAxgKCKb455PQbn+SdERZ0Qr7kEsk0CAi+g7lXqCaBVfSZKacoJZOyCm7cHfNMV9tFScM4v6rqWmWdOapbpeCnT7txOX9KmblvvDENLziyBPg6GKRlLWifZ2GcyKcYFx+5IONO8F1xiWCYycVRSNjDsm5qG+bMHVUGlvW/05ftVLaqWFZ7YW5GJ3kVN5Wzeap8Lx2gI9ZDH1N6wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Su8JUscF64lk/DHdk0trvDxTkmyxwIxvN6AUkxk+kXw=;
 b=OQ61r3zTBKmCtgL6pVhqyevLMSUmTUvR4UrrEw/8yTG4UcahrGpm2MW9e0IDV/MV4dwqKYxmR1uWARivUOAlupMbOinCHCdWDup95yDTx08dyw0hbdJBXBola0dOEJkwJDTB3YuWR0mIvmlxSYOxu8nkZOrw3j9wI5ZI5s1tjy0g8d1LgDHGjZqMVkzWPVAvTWgeoBeXTsPPbqCUnnAbVCtvRplMrsXZvzdC3gYgRn/8+j85edohJaQ+hvmLSfnHlAjzI+ebIKwg21pEVrNvHIcne62NHbt6sBBNeKArY5jRGRCIFubgC//yvfF/ekaXfUwq1cJeGYhXW7wJ4/6Y2A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from GVXPR06MB9766.eurprd06.prod.outlook.com (2603:10a6:150:1dc::17)
 by AS4PR06MB8519.eurprd06.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 13:23:56 +0000
Received: from GVXPR06MB9766.eurprd06.prod.outlook.com
 ([fe80::485c:86c9:bd8:53bc]) by GVXPR06MB9766.eurprd06.prod.outlook.com
 ([fe80::485c:86c9:bd8:53bc%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 13:23:56 +0000
Message-ID: <83bb29bc-ffff-49bf-9d82-e3dfc5fb1cc6@vaisala.com>
Date: Fri, 11 Dec 2026 15:23:54 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH] sbom-cve-check: Read the SBOM through
 IMAGE_LINK_NAME if it is set
To: Paul Barker <paul@pbarker.dev>, Esa Jaaskela <esa.jaaskela@suomi24.fi>,
 openembedded-core@lists.openembedded.org
References: <20261204183008.1948784-1-esa.jaaskela@suomi24.fi>
 <DNH3GZPL5T4N.FR3ZDZFQKBDA@pbarker.dev>
 <94bd4607-7bc3-41f6-90dc-823852098a32@vaisala.com>
 <DNHSG6TD0ZTM.36NU33SJF3DJD@pbarker.dev>
Content-Language: en-US
From: Niko Mauno <niko.mauno@vaisala.com>
In-Reply-To: <DNHSG6TD0ZTM.36NU33SJF3DJD@pbarker.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-ClientProxiedBy: OS6P279CA0111.NORP279.PROD.OUTLOOK.COM
 (2603:10a6:e10:3c::13) To GVXPR06MB9766.eurprd06.prod.outlook.com
 (2603:10a6:150:1dc::17)
Return-Path: niko.mauno@vaisala.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GVXPR06MB9766:EE_|AS4PR06MB8519:EE_
X-MS-PublicTrafficType: Email
client-request-id: d7e3490a-0056-466d-8cbb-d93813f718aa
request-id: 92f8218d-282b-400b-fe0f-08df578a01c7
X-MS-Office365-Filtering-Correlation-Id: 92f8218d-282b-400b-fe0f-08df578a01c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|261022075727099003|261021123027099003|261026130827099003|10067099003|56012099006|261026121527099003|261028144727099003|261102123227099003|261026135527099003|261022115727099003|261021121427099003|261021130227099003|261022113327099003|261026140227099003|261021133027099003|261021135927099003|261022105027099003|261009223027099003|11063799006|5023799004|4143699003|4133799003|3023799007;
X-Microsoft-Antispam-Message-Info: rigNsSA1A4bGG4Vo33IrjAfQCOmGx8ENhpbJYLMixjcvkuF6/NHSMPmWIbjzg1TvTvRrDiEM3ZiG+pJLSDcu7p1up/ng3SPFF/aKssnsdWu8c2TOH2h3itUF3fRBzVoO4DqYv7tW8npO/oUuL+5XIM5kHOHsUmLG0v2vYB6LqmgZt1snC4tog0/JyUcjuhKudhRXCnRxCMMbMfaijaB89QhsQ+ak9p069hcd6JlkGZZL8AmucogTMo2xW0cZO2vzYN3j0sPpJSZ4t37J9J1p6iIvwkxsoSyIk6obrIyxNJG7UklNhZhSf0JVnEA2WRPozC8gzj6p4BAfo1u4TFwSIEH379ZyaVeTi+X5aWn5nQLWu5dk7RKuNIa01N0z6tNGRV+DUkV2kLdATH+0NwluIK1oDlJw0I3TUwSfngjzpA5Bsv9uZK4icpa3Zy2BWgnPsCIN7uCk4LS+MHNecEyH72qjbhpPbI4sHQQCUK+5yJIoZrtgZjlw1XP+UWP5f3f/GDeIGkrgTOrwAk7lh2gDsNdhkgkiGezjNdAssjSNLd8PWLgathuyr9d4JEZeUyGk+Ka6csrWX9y7fTF6InlUiDWANcb2SrpM8RMdpoYo/iOEAVexJxKztdcn3kwqQU4X
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(261022075727099003)(261021123027099003)(261026130827099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261102123227099003)(261026135527099003)(261022115727099003)(261021121427099003)(261021130227099003)(261022113327099003)(261026140227099003)(261021133027099003)(261021135927099003)(261022105027099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(4133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WnppVDdtNWZQTlBySGQ2RXI4Z0xKWkJwY3llUXU2TjhCaHhCVWljVURyUW5r?=
 =?utf-8?B?STZQaFVrVnU3UWJxNGphbnFQT1BVdC9Rbmc1bERCRWxPL2N1djQwUkhmVm1V?=
 =?utf-8?B?UlFpNGtYUkxwTFIvV2QvckdjSWRFeGs5NDA2RThZck1wQnBkaUdkelFkWTF1?=
 =?utf-8?B?eG91dFBYZDMzeSt4SXVGY29YQWRPT0hMcERvaFBFTWloM05sQTlFanVpRDhP?=
 =?utf-8?B?ekE2ZjN0ZHBkZE5RTGlRR0R1NjBUQjA5ek5FSmtCc2c3RzVwR3ZYMmljenl6?=
 =?utf-8?B?ZXdNSmMvZ0hic0l3UThNc0p2VmN4NGNhaUh0eTIxcXVFNmRXV2tXRmIrWEVn?=
 =?utf-8?B?Z1dSVDd0aEZpOFowQ2lLOEJXVUZNbEpOZmJvbmtxb0NNeDZid3V5dm44Vys0?=
 =?utf-8?B?VUY3b0srR04ydmRMNlNhYmNRYWlKSzFrclZwWXArV2h2NUxabTUya3FkR1lP?=
 =?utf-8?B?b0p4SEkyNjNzRVBaN0VDOFl6ZUVBdlh6SlRoYlo1eXFjYnZoZnR5MjB2a0tp?=
 =?utf-8?B?UGhqVWtFVi9zNzY3ZjQ4U1IwRHdCeExKenNreDNzMFhndDAzTDZDY2JJc1VQ?=
 =?utf-8?B?SVo5NDlOdWQ2Z252Q0k5anIzWmhqZEtYUzdVQndGbWlIa1NYc0pwbWFUYU16?=
 =?utf-8?B?RnN2czgwYUVOaDFxSDM0RlJtUW1sczZYaHNYSVRBMHp0eEhpazJhN3ozWVli?=
 =?utf-8?B?VGpqRHZFLzE3d2tKVmU3R1JvdG53S09zSm5SZHBvNUp1Zlc1R2FkcVVzOTNK?=
 =?utf-8?B?eFBRN29BOWlsaDh0TEp2V3A3d1hhT2RtN1lVRm90TGNFK3pHUDRFeHRmZERQ?=
 =?utf-8?B?dXlZbk9xTllOakhxM0FPNS9SSGpQdmpOWC8yVnBLYnFYT1l2b3lIZTlnd3JM?=
 =?utf-8?B?VW5vaW10UHNGQ011Vndpd3FGaUNLYkl4OU4vd0pNTlFqcDFmL3BZcm9SRzdx?=
 =?utf-8?B?dFJOekRZNWc1RkhUR3VoL0dKMnRBSlBwZUorRXpRYTVVWmN4R2RJZktzRkFT?=
 =?utf-8?B?WmNqckNyMnRHZm80Mjg1UzluK3BDNThRcWY0M0U3ZVpGWElpR1dRRk91bnNx?=
 =?utf-8?B?cm5zbFN4d2YxU21rYU5FUE9WazdpT1VPMEhvRE1vV2VwdGhsYkUyUmxKUnpj?=
 =?utf-8?B?c3JwUHdwRmNyMVJUcEZETVdrcTUzandDR1dacHQ5dXJ1MUI5dU9ScitRdGJj?=
 =?utf-8?B?VVF3dmNjYjVka0xEb3VWNDNFbGQ5S2orckhqTCtUZW5mSGYwSUk1aEw0eW9I?=
 =?utf-8?B?QmZ6ZVZncnY4VlFZYXJPemR4RktVSGJUVjh3ZVhPeDZ0ZUJLUzhqRXNWRm1Z?=
 =?utf-8?B?NU9yVE5YUzJkQ1UzWmw2aUtaQTlxcjU0N3VYR0ZBbnZHY3c0L2ZvZjlUR0Rm?=
 =?utf-8?B?UzNGT2dFMmw1MW82OGlWQXVaWlR6SzZCM1htOFFiQWxnRHRGajBFSGxkQURW?=
 =?utf-8?B?OVRXbjE2Z1Q3QXJqZDZZUDdKT1h3YTdxUk91YWF4cnVHKytYWUVzQ2NEcWg4?=
 =?utf-8?B?ckFWVXlMWXM0MnNHQVZKaU40c1FWNE1aYVZUSkQ2elZhbTZyakZYbmFaWk5I?=
 =?utf-8?B?bmptZGErQ2txcDBQcVRpV0JhMW5qaTloblQ0Rk9VN0kyak9Xc1R2VHJ2cWxN?=
 =?utf-8?B?TzlsV29ybTQ3RmxoM05vQ0x1U1hOYnh0WlA3QjUwZjFGajFyNXV0d1RCMmZF?=
 =?utf-8?B?aW1CZjJEK3hEaHR4MjUwcE40K2E2TnpwT2hSUG1TaDlyOUQ2L21qb0VaWUF5?=
 =?utf-8?B?MFFvVkNnbVhBWkx0MS9EZk5MbGVOV0N1QTUwZkZpVjdhK1BSU0pkWjk2Q3Qy?=
 =?utf-8?B?bXdqNkFYYXJJN2o4Y0lXZFFENS9iQmRaRE1HK1VzMmNPall6YjMzOWhCT3pK?=
 =?utf-8?B?VFFXb0FhNzg4Y05mbVF4c0xFSGtaYzdJVkVZSEIvZEVqbFV0NVpuYjg3M001?=
 =?utf-8?B?Mm5DTGJBb2FpbjU3V3ZnOXRxc2dCOHdMd0ptc0NvaUlxMUIrNTVwTXFDSWh3?=
 =?utf-8?B?TEFUaHFIcTM4Wmwvc3pXdnl2UGZIMTUvWitqWk5xRkdoa1JhVlcxV2dHNjFy?=
 =?utf-8?B?T29PSTVOa25QWWRyK3lYUllwcXRFTUNOY2RKN3BiVUpIbFoxNXMyV3VtOUly?=
 =?utf-8?B?VlBQOFRvV29na1p4aGhEWVlXOUJoWm1UMmhLQ3ZqaC9yTmplbEpYbXZUaFpi?=
 =?utf-8?B?VmVqczkyMktDc3djdWxuNnQzNkNpQll2SXdYblpRdFlXNDVBcEJtRkE2ZHhk?=
 =?utf-8?B?VG1VbkxKZ1p6dGJldkFIOGpYNU9VbldSenczNklaaytoOERmWEs5N1dOMXBP?=
 =?utf-8?B?OFRaWWVMQ2F1NEFzK3docFBNdS9ZeXFpd1o5RGpRcjRjVGRIK3hvdz09?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92f8218d-282b-400b-fe0f-08df578a01c7
X-MS-Exchange-CrossTenant-AuthSource: GVXPR06MB9766.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:23:55.9090
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0xPcUEskjNIwc2i4izQCbwVHS6+33iiPGXidujpeYmThHA3dHDvK85M3uDMK6PC5MT6QtU3YBjB38GfV3GKJiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR06MB8519
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 13:24:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252624

On 12/11/26 11:16 AM, Paul Barker wrote:
> On Thu Dec 10, 2026 at 2:44 PM GMT, Niko Mauno wrote:
>> On 12/10/26 3:41 PM, Paul Barker via openembedded-core wrote:
>>> On Fri Dec 4, 2026 at 6:30 PM GMT, Esa Jaaskela wrote:
>>>> If the image content stays constant and only the CVE databases change,
>>>> which the AUTOREV in the sbom-cve-check fragment makes common, the
>>>> do_sbom_cve_check task runs again in a new build while
>>>> do_create_image_sbom_spdx task is not re-run. This in turn results in a
>>>> failure, as an SBOM with the full IMAGE_NAME containing the timestamp
>>>> cannot be found.
>>>>
>>>> Read the SBOM through the ${IMAGE_LINK_NAME}.spdx.json link if it is
>>>> set. It points to the SBOM of the latest do_create_image_sbom_spdx run.
>>>> Fall back to ${IMAGE_NAME}.spdx.json if IMAGE_LINK_NAME is empty.
>>>>
>>>> Signed-off-by: Esa Jaaskela <esa.jaaskela@suomi24.fi>
>>>> ---
>>>>    meta/classes-recipe/sbom-cve-check.bbclass | 2 +-
>>>>    1 file changed, 1 insertion(+), 1 deletion(-)
>>>>
>>>> diff --git a/meta/classes-recipe/sbom-cve-check.bbclass b/meta/classes-recipe/sbom-cve-check.bbclass
>>>> index 451595f1d7..3a9fb39df6 100644
>>>> --- a/meta/classes-recipe/sbom-cve-check.bbclass
>>>> +++ b/meta/classes-recipe/sbom-cve-check.bbclass
>>>> @@ -14,9 +14,9 @@ python do_sbom_cve_check() {
>>>>        """
>>>>        Task: Run sbom-cve-check analysis on SBOM.
>>>>        """
>>>> -    sbom_path = d.expand("${DEPLOY_DIR_IMAGE}/${IMAGE_NAME}.spdx.json")
>>>>        image_name = d.getVar("IMAGE_NAME")
>>>>        link_name = d.getVar("IMAGE_LINK_NAME")
>>>> +    sbom_path = d.expand("${DEPLOY_DIR_IMAGE}/%s.spdx.json" % (link_name or image_name))
>>>>        run_sbom_cve_check(d, sbom_path, image_name, link_name)
>>>>    }
>>>>    
>>>
>>> Hi,
>>>
>>> It would be simpler to always use ${IMAGE_LINK_NAME}. Do you have any
>>> actual use case where IMAGE_LINK_NAME is not set?
>>>
>>
>> Hi,
>>
>> Regarding actual use case, we for one build with IMAGE_LINK_NAME = "" to reduce the number of files published under DEPLOY_DIR_IMAGE, with IMAGE_NAME set to a value which does not contain a timestamp.
>>
>> Also on related note, https://docs.yoctoproject.org/ref-manual/variables.html#term-IMAGE_LINK_NAME states "It is possible to set this to "" to disable symlink creation".
> 
> I discussed this with Richard and we probably need to change the docs to
> not suggest disabling symlink creation. We rely on IMAGE_LINK_NAME being
> valid in many places, and we don't want to complicate the code by adding
> conditionals to every one of those.
> 
> In your use case, how much do you save by clearing IMAGE_LINK_NAME?
> 

Hi Paul,

Not much in absolute terms - in the nightly builds of a few of our products, it keeps 10-15 of the 76-187 files that a build publishes from each DEPLOY_DIR_IMAGE: a link for the rootfs, .manifest, .testdata.json, .spdx.json and sbom-cve-check outputs of three or four images.

Our motivation has been to curb DEPLOY_DIR_IMAGE contents because it ends up containing quite a few files, which makes it harder for people browsing the build output to find what they need.

If the docs stop suggesting an empty IMAGE_LINK_NAME, could an IMAGE_NAME equal to IMAGE_LINK_NAME be a supported way to avoid the links instead? The manifest, testdata, qemuboot and SPDX links already skip themselves when the names match, but create_symlinks() in image.bbclass does not.

-Niko

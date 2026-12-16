Received: from BL2PR02CU003.outbound.protection.outlook.com (BL2PR02CU003.outbound.protection.outlook.com [52.101.52.3])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4223.1797449387397366183
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 11:29:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@amd.com header.s=selector1 header.b=pBs2/sZg;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: amd.com, ip: 52.101.52.3, mailfrom: mark.hatle@amd.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fBXgnq3O8Zf5dOfqS+zWY2JdSou+aJ/nUFONL0b9Nr6YMCTZ3UwFhKXJIQKthwFfxrfJ4Q9fVdYmaC/XShs7vU0DJYQBsM2iOP1qSQ5HlYdF/RGhI7axQx9kWGmpVrDi9Pfbw9N56+NygiOSc+/FbpwQluo4M02jlV31Lv6hz/QLyWYy1NL+FD6Fwe00M2tawweX+GoS5tWXKMDppVVZ2l8ObTZmCf5PGsNGBjf3VdGcjmWmK0YgYg6nd703BdcRz+aZ4+IYyko+Ms1bFb32lhizOjDJm3hWHn+FQjhFMsL95+3dfM1P47qrHSLXvhWwRaZnFOKFGcS/oYbMU7l09w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x+Y2BzhHp8D2ylSpfA4DnGGqQtr4sGRjKZAJvHFmc78=;
 b=SG52yWLJFHKBGdbugcqd1ci3LOg3EiSg+l/oH1MpzWOrpCblZoD+KIfVm1X5lf4XibtaoNW5NqEFqLD0t42tI+lKKVi78FGaiZWZGaOcmJLnR/RnjvDx01tq+xnliHBd44ceNqQpBs2+W2oSPwX6kuUUrwQFZyT/uIC2jxYS1Mi1IasbCBPMLFYqx3TZ5jg/YnjIWcaKc1yV0eQiqmNRkXT/zIRsjH+1xoWilZDIw46xUSODK/dhW6xiail8a5KW9JLAN/LbjRUZ8DTqo7K6ZO6Z6FY8jv9ts+JH55IUCGf4RjCjsdlDZJMsczqd4SvAqVnAplzIhJFoULRem7QP4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x+Y2BzhHp8D2ylSpfA4DnGGqQtr4sGRjKZAJvHFmc78=;
 b=pBs2/sZgOj9qSnQStHGSID+dtTdQo9FFXFyNCLTqDX0VWrEcADsdcj11kfG1RKYzYK0UKFRXCMi7aSxGNXIFIj9kO+PCfLwlaxYJ53EqtLRH1KscMINek3qqFz2COgwTtSKIEdd8dMKk3stTz8Vyaq9MT8P6p8NPGR4Gzq8kYLc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB7018.namprd12.prod.outlook.com (2603:10b6:510:1b8::14)
 by PH8PR12MB999274.namprd12.prod.outlook.com (2603:10b6:510:40d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 19:29:43 +0000
Received: from PH7PR12MB7018.namprd12.prod.outlook.com
 ([fe80::e2bd:c56f:ea1d:9a11]) by PH7PR12MB7018.namprd12.prod.outlook.com
 ([fe80::e2bd:c56f:ea1d:9a11%2]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 19:29:43 +0000
Message-ID: <ccc8cf68-b17e-4746-a5d0-f01e88f4448c@amd.com>
Date: Wed, 16 Dec 2026 13:29:40 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH] multilib.bbclass: Check COMPATIBLE_HOST and
 abort early
To: Richard Purdie <richard.purdie@linuxfoundation.org>,
 openembedded-core@lists.openembedded.org
References: <20261115221401.758706-1-mark.hatle@amd.com>
 <8687a48070cf58d4302c21743a06da8328d67cc9.camel@linuxfoundation.org>
Content-Language: en-US
From: Mark Hatle <mark.hatle@amd.com>
In-Reply-To: <8687a48070cf58d4302c21743a06da8328d67cc9.camel@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: CH2PR12CA0010.namprd12.prod.outlook.com
 (2603:10b6:610:57::20) To PH7PR12MB7018.namprd12.prod.outlook.com
 (2603:10b6:510:1b8::14)
Return-Path: mark.hatle@amd.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB7018:EE_|PH8PR12MB999274:EE_
X-MS-Office365-Filtering-Correlation-Id: e66cd5d3-d294-4448-57df-08df5baaef5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|56012099006|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9j9DTon8tKusE0eJvIAs7nxBw3E+5wOjUTUvKA2uTNo3UG4BtFAj85Ia6EQVHjngjJqOu/f41E9qlj+NAId8XnUVhObAmjYtnN7A7tMtQn4VcfLuLvvvsebjV9A5DHzaAWu/iYBgnc7vn7Lu/3YSl43B+BUrU3E1/7tTz4LLyzMWOAuVeiJG0cOOjqNNOQdMSYP7ctwZHWPN6i3qer8/HUKS3pzZ75iy9qe4h0j6ZRKukmZO7OYIM8B0Gk/B/4gFMiOG+LBbsJn+RjPfmMC8PxxWSm5H0gDgh70irOp7D4f4Pdx1u2hwNJCjmVRwErV8JVheQYD+8X46s+cnrQ+6lqCh22+BGfgze69BHMWdjlg7O20W7R6YIU+MlhZvTSrzLkE8sKSTVrmcYxnzFvOsX9JuZ4bde4aDvD1DSEiJ2sLNFzEdxsm+lF8VJjeb1xwDh/lQptTeytCgEIum8658Qh/DiNoh+MZ8Xw4DKsnbzM4Y3oiJRRRyRHrcr1Wt5NO2zHX3mSrJ4/aw+RTkuyTPvbnQdX0Z8aAQMnXcvudixNLvoOyPIqLdLi1x1hlshTgNbiaeJYuNtgefOzhqylkcLj6SZxtgbjHYJ0a1M8saoy2BjCT3z8FYz2NTOE1Uc53yaVf2tncos1xuNWL8p+59rGHJxc+0bPRK/Tc8lY6Mw6k=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB7018.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qaAOV7XfJ6MR5n03Zz9qiEiRyzVAds5D/VVMyrv/bFQXFsLaI4MkStSwXzJG?=
 =?us-ascii?Q?9Z5Mi8fc0xDscV+OK+Q7AVBnP4bYuYfnOTap8sal32gEB7Q7QRRkjBpQLVIm?=
 =?us-ascii?Q?pFkaDevWgq7i7UfGKO1unfxBcmo+udmU+StogOkf0cg+g38john4EG2E6oA+?=
 =?us-ascii?Q?mojeOrhXG5Bjl7H/BQDZpyeHPzi1QrzmwJOhngyoUr6j9agrFC91555c/SNq?=
 =?us-ascii?Q?ZYYvs7Z+rYNmnR7P+3Y//ogmnRWncKAA1X5xxcptNpjYuLOx+NvJKFAreueX?=
 =?us-ascii?Q?lIa37hB6HokPG4rD0mNOeSb0zD9rE2lX6cPaCbJH6VodcHimRi3QPwvuiAsF?=
 =?us-ascii?Q?q7caksbpdVMetQYTbu4VR2E/dH07awACnL/TEIXZv9wDqp6d4oMi5K8+NiQm?=
 =?us-ascii?Q?Q4HF91oBPYYWC+rE/R1TiYWA7fsIcF07naevGPfQSzOCgW+3rja9BSCc5/zF?=
 =?us-ascii?Q?YMqFcU3XrSFOn8G8+W02acMa/87iP9pDRjDoolucCbNzphp+t34AJr6dfjQH?=
 =?us-ascii?Q?PjODOGlFrzL6NJc//QGLQv1e4JO5E518b0iiKJNgG9QKp61oxIn+YBaedHaX?=
 =?us-ascii?Q?nASqTTQAAU6WaRxnQFWzTPjtVeM3MNBZQMca8re8ZZTiuT57sHgoSzuogwJn?=
 =?us-ascii?Q?yJl6f0qGyUsa4gDDBpVmIncrl30LoKCWvEJxNp84CN5fvrK6mmGatYcHUQYC?=
 =?us-ascii?Q?wGK9qd18QTxv8GK7paymwgLclPYLrBjaEZbKCaK0SC4Gxqtild2FbG3IBF29?=
 =?us-ascii?Q?ctbV8MMDr4qb81kNzZ3DxjjC2gOq5DorLWjHCqybhFGi4QGtt/F/IB9bPEnK?=
 =?us-ascii?Q?YHEravlYnwTFSSLu06/vP2QqKFu/6cojwQYq8LHRklgknI7gXpdYWLOchLzr?=
 =?us-ascii?Q?oGrHXicpVHhXtLf6oRSLJj/9gqr4gLS+Bh5NtmxVGBG69pcWRWrTQ5GS4/WP?=
 =?us-ascii?Q?JVyJshy9lFyAkLZYLz9SfBvLKVyVxDYmjzrSLFadZoCqcCmgkAekHd+m7ano?=
 =?us-ascii?Q?iwJZzIEQDxAbtXaAGZFOgFXzGXYcJ3xLzRfa0E3LnqtPeHpjQpC9NUH2NqVh?=
 =?us-ascii?Q?0Zqaxt5UrUxLDzuKNApfLk5CJyl8K/u8C4UJJ8CqjhzrTP7iKszNyXK2fclv?=
 =?us-ascii?Q?1wYiDR7SE6K2y7ESduHqmJWgjBa2s9ds//bdnqoFov1qf6vd6KaSPXflw686?=
 =?us-ascii?Q?fAewYuVqRw7YaFDutHSSXifKqismgnol0fzjn6l8u7/Hhl2+v0HUgSbv9Mon?=
 =?us-ascii?Q?Uj6n4yopatATGu18G0mzvly6zSB0LeJekNaXeNbC+EqijDZGTtTXVysyl/Ww?=
 =?us-ascii?Q?IGKoWX2P/hJtYJYS+Vo+jUSXA8Zaigb1s2liq+e3moluBmPlgA5PWCW29M/R?=
 =?us-ascii?Q?5aVlJJxM76iAtssKig03dH2WfxEahVoqCTyiysrg9b3P69LImWyaSEQNJGFe?=
 =?us-ascii?Q?Or/+6km+9fFOktnN4bGdKZvBbALbWFiVStlZA21mksh8dlCGR5ExTpy5sZfp?=
 =?us-ascii?Q?Dvx/gSWUO5srFrJWaHGnKtVx95+OVc/uOSylprMwdWJQRdC4HER70sowLG+P?=
 =?us-ascii?Q?ZP1PxAiWhE3sQJ1fFHyVPwwoh0kex1DN4TNaUz/FbEUvp8o9+Cz4Toy54BVm?=
 =?us-ascii?Q?bjA+2C2Uc3YGrE6/FwEQr53j1O7d4Oo6V0pSALFUnuWgv80WdV1ZK8Bkrm1X?=
 =?us-ascii?Q?qb67YT/FkrKe4Oyw6tvOvI3P7nmafxjQ0pvgLD8r4yBU/Mhx?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e66cd5d3-d294-4448-57df-08df5baaef5e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB7018.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:29:43.1075
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vTn75Z1jrGRJz6725nUOtutOe+npgkKnZtyuhpOHkO/GWKxnKhKYQJcMzwaOwNW1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB999274
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 19:29:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253118



On 12/16/26 12:01 PM, Richard Purdie wrote:
> On Sun, 2026-11-15 at 15:14 -0700, Mark Hatle via openembedded-core wrote=
:
>> The change duplicates the base.bbclass COMPATIBLE_HOST check in the
>> multilib.bbclass, after doing a basic expansion to quickly exit if
>> there is no reason to expand this recipe into a multilib.
>>
>> For a baremetal SDK toolchain, there is a configuration that contains
>> 54 multilibs.=C2=A0 This causes a pathalogical case of multilib expansio=
n.
>>
>> To attempt to prevent unnecessary multlib expansion, the baremetal
>> distribution sets:
>>
>>  =C2=A0 COMPATOS =3D ""
>>  =C2=A0 # Set the regex for target recipes only, follow TARGET_OS defaul=
t
>>  =C2=A0 COMPATOS:class-target =3D ".*-linux${LIBCEXTENSION}${ABIEXTENSIO=
N}"
>>  =C2=A0 COMPATIBLE_HOST ?=3D "${COMPATOS}"
>>
>> Parse time still was taking almost 18 minutes.=C2=A0 It was determined t=
hat
>> the system was still expanding most recipes and then deciding the
>> multilib was not useful in that environment.
>>
>> With the change, we now detect the COMPATIBLE_HOST sooner in the
>> multilib expansion and raise an exception if it should not be expanded.
>>
>> This lowers the parse time down to about 90 seconds for the same
>> configuration.
>>
>> AI-Generated: Uses GitHub Copilot
>> Signed-off-by: Mark Hatle <mark.hatle@amd.com>
>> ---
>> The Clause via Copilot helped me determine this case.=C2=A0 In my bareme=
tal
>> SDK for microblaze, I have a configuration with 54 multilibs defined.
>> This takes an exteremly long time (18 minutes or so) to parse before
>> any building begins.=C2=A0 With this change, it drops down to about 90s.
>>
>> I've looked at this change, and I understand clearly what it's doing
>> and why, but I'm not really sure if it's right.=C2=A0 Also I'm not sure
>> if there may be additional checks that should also be done at this
>> point to help reduce the number of multilibs being processed when it
>> is not necessary.=C2=A0 (i.e. SKIP_RECIPE or other reasons.)
>=20
> I had a look at this and the patch isn't ideal in its current form. I
> really don't like the duplicate data store and override change in
> particular.
>=20
> Looking at the code, DEFAULTTUNE is actually set at the end of the
> function you're changing, so perhaps if you move this check to later in
> the function, you can actually drop that entirely? I can't see that
> causing much of a performance impact compared to your version it is is
> *much* more maintainable.
>=20
> Can you try than and see if it still gives the performance boost you're
> seeing?

Reran this (on wrynose, but last I checked this path was still the same cod=
e)

Parse as submitted in on of my configurations was 1m40s. (smaller then the =
truely pathological one in the comment above, but still a lot of multilibs.=
)

Moving the code to the end of the function the parse time is now 6m34s.  Mo=
ving the code around a bunch to try to clearly identify what is happening, =
the comment from the LLM was good:

... expanding ALL_MULTILIB_PACKAGE_ARCHS ....

If the check happens prior to:

     # Expand this since this won't work correctly once we set a multilib i=
nto place
     d.setVar("ALL_MULTILIB_PACKAGE_ARCHS", d.getVar("ALL_MULTILIB_PACKAGE_=
ARCHS"))

it's "fast".  If it happens after this, we get the longer time.  Expanding =
it further, the cause is:

ALL_MULTILIB_PACKAGE_ARCHS =3D "${@all_multilib_tune_values(d, 'PACKAGE_ARC=
HS')}"

./meta/classes-global/utils.bbclass:

all_multilib_tune_values will iterate over 'MULTILIB_VARIANTS', creating a =
localdata store (get_multilib_datastore -- oe.utils.get_multilib_datastore(=
variant, d)) for each on and returning the value in a list.

def get_multilib_datastore(variant, d):
     localdata =3D bb.data.createCopy(d)
     if variant:
         overrides =3D localdata.getVar("OVERRIDES", False) + ":virtclass-m=
ultilib-" + variant
         localdata.setVar("OVERRIDES", overrides)
         localdata.setVar("MLPREFIX", variant + "-")
     else:
         origdefault =3D localdata.getVar("DEFAULTTUNE_MULTILIB_ORIGINAL")
         if origdefault:
             localdata.setVar("DEFAULTTUNE", origdefault)
         overrides =3D localdata.getVar("OVERRIDES", False).split(":")
         overrides =3D ":".join([x for x in overrides if not x.startswith("=
virtclass-multilib-")])
         localdata.setVar("OVERRIDES", overrides)
         localdata.setVar("MLPREFIX", "")
     return localdata

So it's this that takes a long time, it means that for each multilib, we ha=
ve to expand each multilib in a copy.. so in this 6+m test case, I have 29 =
multilibs (including the base).  So 28 expansions of 29 items so at least 8=
12 extract createCopy operations which is probably a big part of this slow =
down.

(to be clear, I don't like the way this patch is implemented either, but I =
didn't find a better solution at the time.)

--Mark





> Thanks,
>=20
> Richard


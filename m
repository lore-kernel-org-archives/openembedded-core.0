Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.16])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3606.1797362766224429853
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 11:26:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@est.tech header.s=selector1 header.b=OPhhmH2i;
 spf=pass (domain: est.tech, ip: 40.107.159.16, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JexGXREHBXhWDEj4RdglGyYJezSOJd1Y9z8YQH7+aoP8tmljFI1feawwHiW6w+bnShar7XylLRtASekXtUB8fR0YvJcE3jeilW7UFLEKmdCbr+hy3a/GbvIgIbm3DQEg/Kb+037rW2WcZyCxyFD5olPRHY8n14PgJukPDBshWPyO6ToFFZmI/F4beh/++lvwFe1KcmGPocbe3CDvEUkD6Mc4X0EOdsg7bA6S1GNl6ubCGcEAkWH6lSdwPTToFVLINdUbk/31prnX50kbiNXwwE29+5mRAIMefD6W8wRK3srq50eMdipyu4ZdYdBadN3tGEKe4fT0tte8VtlO0sy1Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rlqtg8d1OmIPRCxE268IoOU8XGAZjPEW9s8uPNJjl90=;
 b=HKRVWxUM1Mvg16TPuQyzEY9c/wus0EHTU3B6oTJdplvM/4eG3UPf21gV/s7B89TSDR6o+EsQXPq2YI/b+OshHzjABoeGrLUm2OvO2xPRLjZ13ZJNwhG2E7XSfnWif6W4wmuVBeDjvSKyRS0Bz9KVaiWvEBPUL4E3AOEO53xZW9G1BT1E4EZcApHTCm7cTA+bynFYukwguZgfY4ofVtqAu9gZyJy17tGSmGMcvSDbYa6gJ3QL0/ATT8iy66BlyoWwrzWt77ORr8H1Mp9o7/ofsIO5GQiJnf2xh6OIoQd1ftdOPmPrAHmAjCoCrkAxC8HT5L0iGFQ2VTPzt+IRvu/sbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rlqtg8d1OmIPRCxE268IoOU8XGAZjPEW9s8uPNJjl90=;
 b=OPhhmH2iop4PcY6dI3Zx6CdybhM5aO3sqxGttZrbBbDuykn1+gdkMaJBGsAfmdQk/6ZwzFIaIGwZXQ+GagR23LG3jRmSZezi1YC0vjyTaLsFghcL34vzzhMwQBq6VVWjW76ShvaqeCfvFcRXWg3oR3mERA599IvCJ/15Cztzx7Az8urFnYPuCv9qYL0udwc0g5mjvqGj729PHarQsOooF6KS/OF6RdD9c3/3g60KWGCIkl1xmjUAaxKxWyNx5pTZI+MFDlKRRGdOFOGFPd/I9E5jCGVnMJxpS9PqsI+pI26oJug8DkS94ovNajdYxRJVI8Aa78XxtZZy0udk0CzgIg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by DU4P189MB3752.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 19:26:01 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:26:01 +0000
Date: Tue, 15 Dec 2026 20:25:52 +0100 (CET)
From: =?ISO-8859-15?Q?David_Nystr=F6m?= <david.nystrom@est.tech>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
cc: =?ISO-8859-15?Q?David_Nystr=F6m?= <david.nystrom@est.tech>, 
    openembedded-core@lists.openembedded.org
Subject: Re: [OE-core] [PATCH 2/6] kea: run kea-dhcp4 unprivileged and harden
 the service
In-Reply-To: <DNLFQ2KNPZPQ.9VBCQHTTFL64@bootlin.com>
Message-ID: <7ab27a38-9cff-f369-a2fb-e72ba903dd65@est.tech>
References: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech> <20261214-harden_kea-v1-2-a58c9f20f03e@est.tech> <DNLFQ2KNPZPQ.9VBCQHTTFL64@bootlin.com>
Content-Type: multipart/mixed; boundary=832332917759627111797362752399627
X-ClientProxiedBy: GV2PEPF000467F4.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::38e) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|DU4P189MB3752:EE_
X-MS-PublicTrafficType: Email
client-request-id: e0576ff2-b4a0-4375-a37f-29f3fec71894
request-id: 1d30eefa-5db4-4d33-e2d9-08df5ae140dd
X-MS-Office365-Filtering-Correlation-Id: 1d30eefa-5db4-4d33-e2d9-08df5ae140dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|10070799003|1800799024|23010399003|366016|4143699003|11063799006|56012099006|29003799003|12006099003|25016099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261022075727099003|261026121527099003|261022113327099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 68Ax3Y9ZSl1VrlCJYlV1qyJAXbiHR4wal3p4q+AZciAbm+cvvM9Bh/hQf7bYDD999XoXTu9tVUCd7uaOkQ04Bvyl/Ld9Zry8f6Nn/dw23fnHR+24BQzjMIU8sVjcs9UUNYDzow2porGtoenmuZldOHXvX/H2tBolPcXvd20kx8wOESbl3ZR/HJcsOnzeJ0i9moFElSyn5GCyU2CQAVvZmE/FtZ2XYAnSkrcCq5ASLir+jHtYFY378HyZEm8iX9K1jb/SQZYDFo8AB52PvNj+7F44H7+FbbI+1oGKltC2n5uIKxfOQuIR+IZZe2LpHBKa28gKbLZE8ZgM6CkBkvA3jC0SrgaI0olN7c6WhiLDnWCP1z1on+tp2ddhNlBHoPwn0CRurLpUaQ4OzwcL4r67zN06OL6B04Lu0QnpbZD7vBs85VhKh2dI+ypefMyrvGddb2t01avBbR9IJTMAKcr/+snjlQ98nEQW8ZYcoiQculeZvZ5kqIUARy4AC2tTg9Am0OeFRBhAFgVe3Oy6BSnBnIPBOcv901aQj5xMZfZCeSeCM8v225KI0klFUzHQCOm2Ev8ntCD3q3oCTgaQSsO1Ga9qv92uYsAZp3JQOUaxjBs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(29003799003)(12006099003)(25016099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261026121527099003)(261022113327099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z2kya055YzM2Q0dxVk9VRVd1T0c0UE9taW1zOWZ6OHJ5S05DeGNvb2phL3N1?=
 =?utf-8?B?ajY5N3krcEFHUHc5ak16UnB3V05iV29iZ0dKWlNYbHdlcm5HeVFtQWg3NmNq?=
 =?utf-8?B?SUVMTngxTEJoSUh1VjkzalF3eVNDaURvRktHdlhEbnBPakkzTUpjditIVmdD?=
 =?utf-8?B?SzNmR0k1Zi9LbWtOVURzK1o1bUMrZ3F4bDVrYVlYeGpDUEZMYXFNL2pnZi9C?=
 =?utf-8?B?bHBlSXRuQ0pKNTUwY240WE5McVF4VXFia1FOMHU3YVFHRHpsVTV4dTFUeTlE?=
 =?utf-8?B?eU5qUlV5M3NBdnBWRWZqbWllSFl4MW9BVTVVZUphYnQyM01MRWRHUm93UitQ?=
 =?utf-8?B?RlNEbTlENWNraW83ZlM1UHp1SHBJRHNpRkNrQUZYb3V0TFdkM3NDdUVUZHJC?=
 =?utf-8?B?RWhDRjdsU05lSEUxVm9oeU1JdU05dVE0TXhPM2JTK2l1WStQbUpqeWZIY0VQ?=
 =?utf-8?B?akQyb01mMndCTWxFZDBsWndzSUJtcFF4dGJ3Q2pxaG1XUnlhK1dLd3g0RGox?=
 =?utf-8?B?cWVhUkx1NDRqOVFJNXlLcU0rNTIrSTNhQWdrU3VhNmJGak5iMkNjS1MwMjk4?=
 =?utf-8?B?NFcybW15WVVvcTVDK1U2TFBlTGZoMTNubFk4bUNnOTM5T0JwUm1qKzk5bm5U?=
 =?utf-8?B?OVJ3NDN2WnMvZE9lZklwNG1BcjMvTkkvUmJ0d2hmZmZoenNTOXNhbTh2MXpN?=
 =?utf-8?B?OWlLZlFBWFY2UHhmT3BEaDZOSFZyS2lKejRTYmVqSmxtNjd4RklVMGxZMWtv?=
 =?utf-8?B?dHNGU0wzQmNyei9POUFWUzdyTEpjSEhzVkMwbHpobDFiL2kyNzh1UURGOXRZ?=
 =?utf-8?B?MUtNODJ2ay95aHJiUVJEQmpwNVY4enZIUWY5WDBnRFdCRVhpRzllRk9ScVR6?=
 =?utf-8?B?UHJreTNiUVpvTmRqRHB1VTZ6NFlVWkppM1RJaHFzOU1ZV1YxcHo0QlVYU0VR?=
 =?utf-8?B?TFRZMjd0UmNqbE9yZHlDb0h4dnVMVFd5ZGlrVUtTcXIxOU5NOVZ6SU5mOHQ3?=
 =?utf-8?B?Ry9WL0ZpY1RQUnBQdTNxUERORFFBVlN3WVRwTm42V0ZhVTdVUGlhOEVQSDJJ?=
 =?utf-8?B?QXFEZGt2WWMxazBVa2lWQktlb3BhZmJYbUFnZHA2blNmSlF4RnBrdkpETFdr?=
 =?utf-8?B?dFZrYTJNU3BNRi9ZSDBlUmFvOFd3S1NLa1IwU3M4bUhnY3hzVm1nOWdXSy9h?=
 =?utf-8?B?S0dLVWJmcEFyNEpqRlRrMHRYODRTaytEUHcxTmIzeS9IellpQ0V0aExDRDA1?=
 =?utf-8?B?TWJsN093VUU2bXlUTEdBc3lsTks2OHp0eVUyZEptQnp2ZkhKZG9sdE9sd0dU?=
 =?utf-8?B?N3VLYUpsb1IyR2NES3czOTVmdkJhUzRMZ1lrRWl3R1REeVlHQktJWkhpdzRa?=
 =?utf-8?B?czFQQ2FQcGM0ck9OTStFSk56R3lCOEZkVXpnRWVxTG45ZmI2aWtRY3Y4TFhs?=
 =?utf-8?B?c28vUmxMVHphTmgzTkp3NlNURHRzZjNlNGEyakFJcE14aXM2RGJlR0Z0TzA3?=
 =?utf-8?B?cTFNRDBtYk9PR0NBRUdmNTlkWEdiclBJSWUxVDZPemw2aDZCUHNHeVFlbVNI?=
 =?utf-8?B?Qi82ckdtemNsODZTQ2NKTFhreEJuc3pHTkJjKzk5akkrUE0xMVEveTN0UDdM?=
 =?utf-8?B?UHNJZUt3eGtvYmJkanQ4K2FmTnBHdncwOEl5SmE5bDdmVE9Cd1pYY3FFZWdq?=
 =?utf-8?B?dEd2YUNnemhFcWZMZFZLYTFvYnhJR2J5dzhGZkpUL2U4dFF3eUJvY0k2dEdk?=
 =?utf-8?B?UGwyOEFsd0VTMmY5VnA1d2xqSHhFbTBGVkJlM25VSTBjeFVtVEREY2xTUWVL?=
 =?utf-8?B?ekFhMitIdXVhazZiSER4cWw1MC9ZMTVqVGM2QmJIL0h2WFFWTWQvUUZ0RnlZ?=
 =?utf-8?B?QU52WFp3YytNZ3NXNGpMWWhKZHFaMnFNMENEa0lncXJFV3JGSmJiK0pwaWVX?=
 =?utf-8?B?bVJPSlNUcjdsanhPejJhd3lMV0xsUGRkQytxZWYvUGN3eWJMZVIxSzRGR0h3?=
 =?utf-8?B?V1BWSHo4VVRVSWp1aUt2K09kTDduVE81b3RNTU5PLzVkTHRCQTBYTFdRc1My?=
 =?utf-8?B?Y21PY0hqcUpwT0x0QXZhZ0pIbmRZbzhUVTZDaXI1SXFFVXhUaWpZSHZJMjZj?=
 =?utf-8?B?VDV5czNPRllZR1BPbHRZcXBWbjVIc1pxL1lUZlloYnV6dGx5ajFaTmpHcHFv?=
 =?utf-8?B?TXVLTVVtVHVXZkJ4L2JrdUw0VW12aHlJSTVHUHBPVWVrZzNWTlM4TUFKd2RI?=
 =?utf-8?B?MWJ4T3ptenBCNTY2VjlBVjJVRzA0VXhOemF2cUwvbHZNRUJ5dGlzUGErZmh0?=
 =?utf-8?B?UElaNUxMb0Ywd2c4Y3FLckhDcldkOVNKc3FDalZMRmZ4Vm42a0ZreHU2Y3cw?=
 =?utf-8?Q?pIA3NEUz+5rUgBvFuk95zZbY+2wUo1WuamHFEXK6mcGFY?=
X-MS-Exchange-AntiSpam-MessageData-1: ti5EEVslsOG5aw==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d30eefa-5db4-4d33-e2d9-08df5ae140dd
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:26:01.3300
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yYBj6bGwpCfiwIbzzQnRVXg6h4rLBzzh870mHKBixSynLVdVl/mgycM1KAxn4PVjMPZKGm+xdlyHC3AUVNfA8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4P189MB3752
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 19:26:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252943

--832332917759627111797362752399627
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



On Tue, 15 Dec 2026, Mathieu Dubois-Briand wrote:

> On Mon Dec 14, 2026 at 2:48 PM CET, David Nystr=C3=B6m wrote:
>> Like Debian/Ubuntu, run the server as a dedicated kea system user, added
>> by the recipe, with only CAP_NET_BIND_SERVICE and CAP_NET_RAW as ambient
>> capabilities, and use a kea owned log directory. On top of what Ubuntu
>> does, the capability bounding set is limited and the service gets a
>> read-only system, private /tmp and /dev, kernel and cgroup protections,
>> NoNewPrivileges and seccomp restrictions.
>>
>> The config-write control command writes the configuration to the
>> directory of the config file, so make /etc/kea writable for the service
>> and, as the server runs as kea, group owned by kea with group writable
>> config files. The config files, which can contain database passwords
>> and TSIG keys, are no longer world readable.
>>
>> systemd-analyze security exposure: 9.6 -> 1.8.
>>
>> AI-Generated: Uses Kiro CLI (Claude Opus 5.5)
>> Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
>> ---
>
> Hi David,
>
> Thanks for your patch.
>
>> diff --git a/meta/recipes-connectivity/kea/kea_3.2.1.bb b/meta/recipes-c=
onnectivity/kea/kea_3.2.1.bb
>> index 3e98e33433..b5d84508d9 100644
>> --- a/meta/recipes-connectivity/kea/kea_3.2.1.bb
>> +++ b/meta/recipes-connectivity/kea/kea_3.2.1.bb
>> @@ -22,7 +22,7 @@ SRC_URI =3D "http://ftp.isc.org/isc/kea/${PV}/${BP}.ta=
r.xz \
>>             "
>>  SRC_URI[sha256sum] =3D "3478220be62b3aa361a2c7f97d5d2989b934f7864e82d4b=
d17056e1e208b9735"
>>
>> -inherit meson pkgconfig systemd update-rc.d upstream-version-is-even py=
thon3-dir
>> +inherit meson pkgconfig systemd update-rc.d upstream-version-is-even py=
thon3-dir useradd
>>
>>  EXTRA_OEMESON +=3D "-Dcrypto=3Dopenssl -Drunstatedir=3D${runtimedir} -D=
krb5=3Ddisabled -Dnetconf=3Ddisabled"
>>
>> @@ -32,6 +32,10 @@ INITSCRIPT_PARAMS =3D "defaults 30"
>>  SYSTEMD_SERVICE:${PN} =3D "kea-dhcp4.service kea-dhcp6.service kea-dhcp=
-ddns.service"
>>  SYSTEMD_AUTO_ENABLE =3D "disable"
>>
>> +# The systemd services run the daemons as this unprivileged user
>> +USERADD_PACKAGES =3D "${PN}"
>> +USERADD_PARAM:${PN} =3D "--system --home-dir ${localstatedir}/lib/kea -=
-no-create-home --shell /bin/false --user-group kea"
>
> Please add the corresponding entry to meta-selftest/files/static-passwd.

Thanks for the pointer.
Will send a v2.

> Thanks,
> Mathieu
>
> --=20
> Mathieu Dubois-Briand, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
>
>=

--832332917759627111797362752399627--

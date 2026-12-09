Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.65])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6129.1796807079373506487
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:04:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@est.tech header.s=selector1 header.b=UYXzjjSD;
 spf=pass (domain: est.tech, ip: 52.101.65.65, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iMZtwUrbSqFEQ6EoJOpwbCxhjvMK0Zfw41XXrYdzk0X+HV7K4fYyeZDiJN6yEHz0eKahCVxjidum1xqk3vxW2XsBoUjP2we0x/B6B8OAHMM719NgVINKg7OtS14nva28e8/2ejkhLRWlhaKejyLX99EKABr0rOIlkSQs4X4x7TE7gzChlpkO/IsEbdVTAsnoWVT09BoMGfjJPLIN7IVAim3nGx9O98bZXurpuYSYmxKZFz/DkWuJ3FiPiHGBS7WJENkoUHkSN5a/EJ9B8lkyTHCDjpitg8Y/8MFqjtviteijCc74fRPluaA1ItoM9xaFptZZAcIwVfo5xs1TP57I7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RT6+b7ctDUFpiNrKBKEmk0zHNGK1hqSsKGQeoXI2y/U=;
 b=xjGyhGZ5TQSNqUI8mRkWPtPzNnOG1kiMavG6ZrPgM2DOmDga6BFvDMn6rDxTGdgZKz94q8lpNcIjtQ1wMMMFz3FYzMDoUwLBM1FgbEylj3X4ri27uyi7kx+DXU6dtCNiiGhrCH7Cx2W3dhb3tL0cC1ljHhxNIKM6vQmCPGqYtJBEw0aP5c19tUsOvtAN8K9ZljEJ7IQfUVrrqHFUu2aYbphMaagSdNvIBm3Hn8bD3oY0+aVn/yhcHv+50DrzrNQ7vtbdaANzbrlQE1NRyeYZf6hvKRk7bUjCNOIYAJ3YmWHud787MDMqCVUwsE7Twj55zpTNg75TFeFFMoe3/2bDow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RT6+b7ctDUFpiNrKBKEmk0zHNGK1hqSsKGQeoXI2y/U=;
 b=UYXzjjSDs6Tf4P+WCdmU7PQBNYGHTpnH72HZIETB6FeG2TGSPO318lgGrirnbfBF8/wzheKqQ+gIlq5VFTCQXMWXR43g17uKPGMEp1j/NAQ+ro0yO4r/Vm+f6f05IbmVA3Neklno1Q9bn3kL0dvjwkYD5ZRRtUGgfKPBjWasQxADhIDo69FukgTdE1Mehnf+ALobv5TFpObI85e3cZbBcM8cMNv7MQQh1aAifybb4ElKi6qOe2WzHrQF2OwFtqPpiCWDbe09bt09H2/3s/zJYPRcRJUO1mBYKSNDA5TLFbPaS1+Xt+HqdJqrvlNDxmQAzofEqGsSSEaDf4nb3pooCQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI0P189MB3360.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 09:04:35 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:04:35 +0000
Message-ID: <299d424c-d66c-48ee-97b8-5bbc6d558ae9@est.tech>
Date: Wed, 9 Dec 2026 10:04:33 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH 24/30] gawk: upgrade 5.4.1 -> 5.4.2
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
 alex.kanavin@gmail.com
Cc: openembedded-core@lists.openembedded.org
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
 <20261208112600.18869-25-jaipaul.cheernam@est.tech>
 <CANNYZj9a+gsg3Mj+Rg3pXyBiE1KYEAbqtEPR0aRda9ggkz9mtw@mail.gmail.com>
 <DNG2WFLMUSMJ.2LACYA8SM09Y5@bootlin.com>
Content-Language: en-US
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
In-Reply-To: <DNG2WFLMUSMJ.2LACYA8SM09Y5@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0674.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:351::6) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI0P189MB3360:EE_
X-MS-PublicTrafficType: Email
client-request-id: de7ad305-b4b5-4e49-ad4b-f87f927abb81
request-id: 5df86649-4763-4eaa-32db-08df55d3720b
X-MS-Office365-Filtering-Correlation-Id: 5df86649-4763-4eaa-32db-08df55d3720b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|261022075727099003|56012099006|261026140227099003|10067099003|261022105027099003|261028144727099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: ZXZSSWWSEKWajVmFETkp4N10YRywU//n2u4DXXk3LtzjIj+Ja48M0QDUu6CsgZn4/SxXyzqY4BRAXYJotNxl5TMPJ2LEehVYCakjPFKi5DKq/QEmYUqLSyWCZm39KvSs2Wgz1JLw8w/cmWXRUDAStwbYu7OaDngCbrsUvsc6woE4FVuhogtQvqfktawPEDHUupwy3bXRsjDG4Zd1QroYTsh6dDLQaEtneGwqt3w4WWnRPhpqazN979kgK7lQJMkjYOstM6mtuLcm7m5/NqG/Hi6EI2FiEf3NIj3oZKcTFK5hCNepJF5+FPWZ58/uN8QgyaH9swKn25HQHb+S6ADFaMf8o5JoOOdMt9O8SGwQR+RejzRFUndulZupn2qgOxbYm6KLuEA4BEj2ie8AOivMjtwlaljadaJ7cNny5e7ROU8EFFtaO3UBPQsMBoEP4CvEASZn8evaH6SKgX9UFOEdf2CFxuSYuGDBZ9NsnmMpUgPBttbh5emUrdTVW4nZ5KPN3q9dQpFADcFMZcEAu9liRUlOlY+ogNCYXzBt8xAQyc/ZzrLQ27dl2oJZyOG8H5WC6p1Ic/+ytEuF7+m25bE4UVAPph8LjL9lIrSZNl/rxtxqCIYEjhI0DHjvvOckeooDXNHGFPTjUWIUWswz8hYuu9yekMDm/LWQDmsjRHTWX1g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(261022075727099003)(56012099006)(261026140227099003)(10067099003)(261022105027099003)(261028144727099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UE1SRm16bnVLU3JzRVNxU05PYjd1aFh3SE9DcnNPY2JIc2tJSjAvTzZsUHVy?=
 =?utf-8?B?ZXVOV2xoNFY1TzNZNEpzUXZBdUpTN3hOWGpXN3RGZ2hBU0VNY0RvM3lWbWZx?=
 =?utf-8?B?NUtVVDJ2b0Ftb1ZWb1Bpcm1JM01GNFZEUmo0UDVEUFJ5dFlrY2FmZVFDM005?=
 =?utf-8?B?K3dVbUlOa1hZL0J5YnNOeXdvWEVLYUljWm9kVWlSMThyTThsMVJuenZLN01W?=
 =?utf-8?B?eDM0RGlvRnZmcUxLZEYxaU9EaTZrN0tVUmVDeGV6Nk5LOHpPQmVuSHpWdHJv?=
 =?utf-8?B?bVZTcWpPOG5QcEUxZkVUTk5vS3FtaDlzZGYxTVVDY1Q1Mno3OFUvTmF5YUZT?=
 =?utf-8?B?czBHaUZlOGFIWENTUm9Bazg2cVJIN1g2N0o3bEpEWGV6YXRLSStnWjdPcGM0?=
 =?utf-8?B?Skd4R3dwSDNVTEpyVE91NEtvQWU1TWNSVnNtWUk2NnVLc0lzRis4MjNLRFpT?=
 =?utf-8?B?Y0Q5RE5QZkl1ODR3cnRYeHU4SnZuSksrVEJnQzZoME9QR0Npb1NtV1o4L0N1?=
 =?utf-8?B?MzliMHlZeXpPM3l1L1ZRVTBvQXlmY05DQWdWOGlvMVM4L0pHTGlvTUtkVG9l?=
 =?utf-8?B?SHpNWXRvWGVZSnFJc0tOdkdCa1hFR3RNWG1QbHI2cmpCcjdqcEc2ZFRHTnZl?=
 =?utf-8?B?WGdjQ0hrWkxYS0xSdDBZcnB3QjZkbXJJMlY1N0JDcEN2VkE3eVB4THN6bDJ1?=
 =?utf-8?B?UDlqOE1EcXBCbUpNMmtVQXVjRnRwRzJsd2kvMExBUzhNamFzRTJZb09oSXhC?=
 =?utf-8?B?c2x1UHFoZ3lHbWV6bkVOQnc5M21UV3g3VHVBcmFzWVJ5QW41MklTMi93bjBR?=
 =?utf-8?B?YVBxNTZoMHZRbHp4YzdKRGFmRkMyVUZBMTY3ZmYrM2cxWjd4RUI1YnNXNDRY?=
 =?utf-8?B?RVRkUWZXOUZZZUp3V3JraDFDeVZ2eGE1c0w2WUgyc2dEUWx6ckwyMDB5dzVO?=
 =?utf-8?B?ZnVndUZqYVpZRlJON0gwM295Rm8rNVBzaHJjM3F5Qkc4YVNURU9RamtCcUZ0?=
 =?utf-8?B?K04rL1VkV3UzSnZ6Y3M5WnQ2dW9HejE2RXY2ZjEreDcxdmhoa1Y1OFZ4WnZu?=
 =?utf-8?B?RlNLemVHYnE2TklaWitvb2MzSTFsWXQybjM4WWxJRFJ1T1RlQ0phbUVxalJE?=
 =?utf-8?B?U01xQnVmejRSZXYwZVFrRXNyN0g1b3hqMFBRbXJWajBka200anlsY291ZE9z?=
 =?utf-8?B?OWpnNVJ1QUVodVpjNlN2VTRldDRUUExpU0YrRlQyZnhpNnJQUG5ib1BHNlBn?=
 =?utf-8?B?eWhOeDRteVVPYm5ReWRWNEVnRFNqRzc0NnJMM2ZqL1I3NG1IL1hKMzZ5NXhQ?=
 =?utf-8?B?dEFhaTVZZzl1N3J6NTlTV3BUM0NyNWFURUxObmt4NGpSQk5NS1NVQm9GOFhJ?=
 =?utf-8?B?ZkFiOTZ2QS9DdFhKcFJ2ejh5c2YyYUNUaGRJWnBsdHVMYWxsRnZqb1doK1Q3?=
 =?utf-8?B?Vlg4K1FVSW41eFJZVW5NQU1ia2hQOWtsRk96SUdsSDZBWmNXQ2ZtMjcxbDla?=
 =?utf-8?B?OExhZDgxaDRhTHNGQiszSm1WcUVpNFRUWGtDZUNacXI2UTNFVkcvSkJuTHhR?=
 =?utf-8?B?QUN2RzNzNHlDSStFUzNSNnhCWEtOVk4zWlFNUnNDTGVGdGd5RVoyZ1d1TWYr?=
 =?utf-8?B?MTVTdU9zeTI1OEwxZnFqMFBJc3JCWllkSW8xN3BKT3lVRS8rZy9rL05oZDlz?=
 =?utf-8?B?OVFjWWowV3NrZEI2aXdHZ3hudVg4WnRGVHorMnQyK3ZWL0NxdHBMNWNXSFho?=
 =?utf-8?B?R3ppYTNJRzFRUXFsRC96aWh4bVI2VlozMDE4WTNJcGx6RTBESlFsTUhKM3pl?=
 =?utf-8?B?UFhYRWhvajBYcGlpM1FYVUtTWW14UUpYbjI3Ym1VOVhKZGx2YktnQnpteWVI?=
 =?utf-8?B?SEo4dU52TnVMdVNISWR1YTdkZU1qWkxlai9pZHRpLzVoVzc2ejNKYy9Qa21n?=
 =?utf-8?B?Kzc0cTJBaHNNUTIvR3dsSzB1TmJyVlRnM3g1TFlJZ2ZXbjVaaEowdXIycVdK?=
 =?utf-8?B?ZXZxc3ZKOEwzV25SSFVjMHAvSUlLMFZZNWtKcGYxT0JWWUp3TTF6ckFPd2Ex?=
 =?utf-8?B?NUVRdjhYZnhoZjFIYWprdE5TVThkOFpobE1PVUQ4anFHOHFlUi81WnBMOWlK?=
 =?utf-8?B?Ukg4YlBIcXhubkVaNjVMSXhXUWtQbDRIZmtPV1Z3RzVPSVlBbEQvWGFMUGRx?=
 =?utf-8?B?RXcwWWtLY213UjV4azhJS2F4M3FDR2psYVZRNjRKNmp2SC95ZFNsSEZjME1r?=
 =?utf-8?B?ZXRWYlVRRk1Ddmt1bXM1ODNWMjZUZ3JWeHNxdjN3Z1pWUjdRNUlkZEltd2dV?=
 =?utf-8?B?TGcxbUVrVmpQd0VRam0yZHhQM280ck9Tb2VkYW5VQXZ2a3VMcmdCdz09?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 5df86649-4763-4eaa-32db-08df55d3720b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:04:35.1702
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FX8doiN2L6ZGCOJvsPOY89+CRoRAps7V9LCIkavsrCx2881U1giTcBZx4JUSOydsWxJoqGji758WB2kL9Gh6pjpW1AurU0XMU9GUf6Nq7A4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3360
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252349


On 2026-12-09 10:02, Mathieu Dubois-Briand wrote:
> Thanks Alex, I confirm we are seeing some failures:
>
> AssertionError:
> Failed ptests:
> {'gawk': ['addcomma',
>            'anchgsub',
>            'anchor',
>            'arrayind1',
>            'arrayind2',
>            'arrayind3',
>            'arrayparm',
>            'arrayprm2',
>            'arrayprm3',
>            'arrayref',
>            'arrymem1',
>            'arryref2',
>            'arryref3',
>            'arryref4',
> 	  ...

Thanks Alex and Mathieu.

I will send v2.


Regards,

Jaipaul


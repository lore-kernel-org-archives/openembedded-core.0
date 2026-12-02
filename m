Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.22])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32423.1796202421784143309
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 01:07:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@prevas.dk header.s=selector1 header.b=TT776Eez;
 spf=pass (domain: prevas.dk, ip: 52.101.65.22, mailfrom: rasmus.villemoes@prevas.dk)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BMD+SchbyYl4aOP6+NjLd6tE5VYYbqNYeJZY+9d0erZlTFFKdE5ODDHNRhDgYOmIRIyLELn65UYk2gkLCSYOIRzeVVGfePRMk7PTMY26c7tn0o1CsFqbahZcoN6vfdjQKm/1vWwod3ShaXMEBZJ+41SriSWhSsVlZ2eKf+7c5TCgVJcUd+AuL/perUiQtxmOAQDz+f8UkiFWvgOO4F1EHhzgCMxEE7bMVu8EWfsDNaauWo9ztTAvPXvPnjxdiIdQzBwvMKcWPrpgvGVAlkNbrSyuB/teCGBOJX0pCJ9KSeX0NQPCpQ+LH3r2zeNbc6B8HQZRGa6AXZjSghLnH9d/lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S3KFtcBXSC9kVIBGm/qzsVzGpcVIbdOixBjhSy+dld8=;
 b=TS2M3+ZRg/osomLJistuHnwWNB7l4hqdKzICiB29k4bB2Idc7aX9DpT8E+m/aDBqZVfFb8PKTX8+mv3rI4S4LQYvVYUko1jeRMhv3Jg4azG6602mK/hsb+nl2UXR/afzQhU7OSaS8MUg2yL0AQIi3GqRdlaw5FVbWj0RsBBY7EJtFRoIqjE9hM2NDhr//LQEzDTxRpCn0qhAajdQ+JtX81KdUZgL9Sp7MLG7lnMEhfoJsEtLhM2z6vfSoLIhg1Srd36CVKhRQkr22tq/BqIag4xjTc04osqTZ+XOCzzAloHJUldfgs4eJsPHaB0UGfkrgxawZ4tE6BSmngcHFGmbQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=prevas.dk; dmarc=pass action=none header.from=prevas.dk;
 dkim=pass header.d=prevas.dk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=prevas.dk;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S3KFtcBXSC9kVIBGm/qzsVzGpcVIbdOixBjhSy+dld8=;
 b=TT776EezwID0z6u6M4L+nj9tuBLrX18KGaf9B/Q2Q5ZAghRsdKonePMm2UVteqsMJfWoJIwqHeZV5SwJzz10rAXpsqUoo/1mDUsMtqu9TR9hhjTH/iVNqz4XdIxakII7164MPFFqBWqgFJM4WMqCZlIfDZ0Wg1HbS8RlK0JEjk8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=prevas.dk;
Received: from AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:681::18)
 by AS4PR10MB5197.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4b0::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Wed, 2 Dec 2026
 09:06:57 +0000
Received: from AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ebc6:4e0d:5d6b:95d8]) by AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ebc6:4e0d:5d6b:95d8%5]) with mapi id 15.21.0709.003; Wed, 2 Dec 2026
 09:06:57 +0000
From: Rasmus Villemoes <ravi@prevas.dk>
To: Ross Burton <Ross.Burton@arm.com>
Cc: "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>,  Peter Kjellerstedt
 <peter.kjellerstedt@axis.com>,  Mathieu Dubois-Briand
 <mathieu.dubois-briand@bootlin.com>,  Richard Purdie
 <richard.purdie@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] classes/insane: improve HOME checks
 exceptions more
In-Reply-To: <868DA485-3940-40A7-8F96-69ABB7609956@arm.com>
Organization: Prevas
References: <20261127203105.2860300-1-ravi@prevas.dk>
	<868DA485-3940-40A7-8F96-69ABB7609956@arm.com>
Date: Wed, 02 Dec 2026 10:06:55 +0100
Message-ID: <87tskw3vbk.fsf@prevas.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-ClientProxiedBy: CPCP307CA0003.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::12)
 To AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:681::18)
Return-Path: rasmus.villemoes@prevas.dk
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS5PR10MB8243:EE_|AS4PR10MB5197:EE_
X-MS-Office365-Filtering-Correlation-Id: 511b9fb2-dd2d-4f41-f070-08df50539db5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|18002099003|22082099003|11063799006|10067099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: TGZoOLKeJF9z4E2Y4Ud6U5QQubq65e60dZ3Ehi+mfjMsqrP9dW9Tr6MGro3DK4zSMBc/sTrP5PUalt8J21mDSbCq2gDL+Y4CdOmxoHi+rHd+wPB/pBWA6NXBRPTaRPc7GkcF24NCwgglXsoIAh8g9TngC4Vx0LeYtu8tZcbZ0i4BIXD6Hpg/gYVhRl3fuv1PD6ri5KQhsRaY64FEyVQcmWyTUjYb/GNewoDf647lufuA2lr2XUZfKlyuNbsIImA3Fc70EDP62r2jc9BC1diuSW9GWI3PNG/T5vnXwS+ZvXL4KHbru/13PJLMb/+m0yEALyYB8LJbqUMi2Jqs7XvD/xvJtOSKG5eHBiMqm2fWvc4Iy54oyo91A8w+m4Pk9YswN8eZg8QiNnG25ZBvH556qZ17nhmR+M5sTnj7Metd4NaUlJ8DFloLyTNEA1diErDLpJXzco+R5m46ZDpV1/dug6J3OUxkGc9RWrfiG5MxF+3JRTT9z5nHux8keWw2nREm4iNobUOLrYU+6TN0yqY820by44xtLFb2DpPWZD6fe/eWH4bhhX+KueGsaWf6hHYNcsAASQ68IJyRX/EHondrpelqZOs3nu5US9xEAEs30qHNJvx8vmt34tHqv7QXz7qbSTJYu2GgiCLQcEliVnB80qjlzH2QwqUhrGWUKMHvGas=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fl56+tHmoAgw1Lu4gVMRtvYow3WwFLR8g8fZOAE4sNss5rfLxbs1vVM+0ZjD?=
 =?us-ascii?Q?BZCv6ihRtFt4+Sa8CsGT4W2I2mTJmx+62+oXNuoiDKrPhBbIo3soTnGjtLVH?=
 =?us-ascii?Q?BsDSXcXSm0pJZBMrxlgfAMVOZ2bujUn4/TagwZzJtwWzVhe2elMAgmpgdFEW?=
 =?us-ascii?Q?lL/phwZebpZssUMNdMqx5I3WYl0GLi3f15k8k9cchVy9xnaPha4ofSn8lNsi?=
 =?us-ascii?Q?xRDaVINHNtMzRMKV5sIGYVIx/zfiQRd9BH7MWzonoyFVZPnmE4/tKQuJUKWR?=
 =?us-ascii?Q?K8tEWMZHW8MizY40fObY9TiEgMTYAgKVIVkzPhpLZ7em8h0r0oV7tmtfRUmp?=
 =?us-ascii?Q?QnZNzuAscINwfKmNCOaL4si2+UHz2z45MICj3oQj9ingJB9xfw4J/npLQxJz?=
 =?us-ascii?Q?Xqff1lPY0jRYYeRudjPI1KV8/RrNbB9dliY6jkjAlaeAIUzl2BQ/SV3zI70I?=
 =?us-ascii?Q?qPRe+wS6tddM8mOex3Al1Xbvp6LTh6dnaOUFmtjSuQfJvO9/WA+tCvAXS+Uf?=
 =?us-ascii?Q?HlPnC1Tr2moyMECqZDc9MH7Yg2JrhX9R4eBZ3WoG2nkvB1k1YH0TZg7ObLXo?=
 =?us-ascii?Q?UW1qISiOTEsWSn1RFWo5z3kGiTwTvcTt2DGBSvd3ZU2kXiTDO9C6J95HT6W7?=
 =?us-ascii?Q?xlBwQt3YVpkaLS5uWw3vCbxU1kUCB091JufJmU3XZYQPSDF4ktn3hytKKZYg?=
 =?us-ascii?Q?lk0bqZqb+1JbWzz1WtTgKw0ksYsY7t2hyOR4DQuwVNpSl2ovbch+72tkr6ld?=
 =?us-ascii?Q?0XBvyAS804AbNaLtEMv2PjILICwmnvoFra4LUUG6D4H3v+RMOXUASAMmiiIq?=
 =?us-ascii?Q?bHnHl2x32mIAYh2vFlbeVabDpq3YTJ5UeBtgYVIpe1tpsnKO5PvZWE4TMBUT?=
 =?us-ascii?Q?oy4Y+LzZ6LEDIRjWhx5hrJJxD9q78snRdPUQCF+bnAIh3Oqd+43MIS/rhLf4?=
 =?us-ascii?Q?3pXmjbQHmtcIkveyz1/nOAy8MPhLDT0OR/y7cHfUX/BHoAyqOLx1wGy7mD0I?=
 =?us-ascii?Q?yshOB0Wrzq8HO96trSgaxR1Unjfax5HYNk2eng0zAaaXW5H0KonkZinBbqjr?=
 =?us-ascii?Q?gaZcuqXEJrH7M1o0Vi4Ed+mnm+DLSBtgB4TFdsrn2Yg97AbPnoj7fbQCHJaJ?=
 =?us-ascii?Q?vg6U755K0fwm/FjKGVVu4kMyJN9NMWO3J8qWxsF9NzWQ/MbygYCQEEIDXd0h?=
 =?us-ascii?Q?NmydnLNl5bskuYd+kUaGWkmcn6LinkqGwwjWZDCBwJ/p4MwhFsK2cOzQc5XJ?=
 =?us-ascii?Q?THzEw1Ld4FjlAufQGIRcqe8Kni0ZyQkSsNlNHWiXEtV6vas4zkbV76J3yGg/?=
 =?us-ascii?Q?YuX3MqBz+xMNxl5QTIC/6INHV+XkGbVORxE522ooxXwDZ8IuNmNWnClk9ojk?=
 =?us-ascii?Q?s++Gmmu+tXtcXa7X9Z/n5SeQ6N0NMGMK0fSYdfO03YSCYZmX1jEiSPQX3jnI?=
 =?us-ascii?Q?vdXXUNHGSe1tYHlMB70pVAd71LAjuiyal71tNRq+/WinROGx0Dfe+B9Fjf81?=
 =?us-ascii?Q?KC1MZAwhAPxZbDcxk4Ba/GMIp5rHsSg1RvvJLDhc9zSo8VrwbmF5wcrthgwj?=
 =?us-ascii?Q?dlorn2JXVaopalEO5Cthchgq+OkGPqDLJBe0876FrWtfTREv3ZKC9/PKvmwn?=
 =?us-ascii?Q?n3GMGdPyjNM01lQVs26JW8lZj6E6K0w96eXEp7RjhNkzYnrp+AKl9c1AQ/la?=
 =?us-ascii?Q?1tYb2Y+F7Ooda7UWDFuefxpvGNCXpkAfAFcNZF2O6SQKEoB6EyRJFMijyA8p?=
 =?us-ascii?Q?clWNAeXGws4UOneETFzeIyCq5Q+vOGg=3D?=
X-OriginatorOrg: prevas.dk
X-MS-Exchange-CrossTenant-Network-Message-Id: 511b9fb2-dd2d-4f41-f070-08df50539db5
X-MS-Exchange-CrossTenant-AuthSource: AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:06:57.0140
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d350cf71-778d-4780-88f5-071a4cb1ed61
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EjOr4GZdeBytmitZX2fl+AMKSaxNIMCvPT/JxvlUSvko9Sb801m+GUrSdDHrAX7CcDZj8Uqb3atexyXaiGnoFLZDfZl+MbG0Q+3b+Aliu0E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5197
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 09:07:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251803
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Mon, Nov 30 2026, Ross Burton <Ross.Burton@arm.com> wrote:

> On 27 Nov 2026, at 20:31, Rasmus Villemoes via openembedded-core <rasmus.villemoes=prevas.dk@lists.openembedded.org> wrote:
>> 
>> We're dealing with the file as bytes, so we cannot use
>> regexp matching, but splitting on the homedir sequence and checking
>> the first byte of each following part for being non-alphanumeric works
>> just as well.
>
> You can do Python regexes on bytes, and that might be a lot neater/faster than splitting the entire file on the buildpath.
>

You can? I didn't know that. But regardless, I explicitly made sure to
only do this after the existing simple .contains() check, and since this
isn't something that fires very often, I don't think the performance of
that matters too much.

I will look into the re option, though, to see how much better or worse
the code would look. I'm not really convinced that it will perform
better, but if the code is simpler, that's justification enough.

Rasmus

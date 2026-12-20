Received: from TYPPR03CU001.outbound.protection.outlook.com (TYPPR03CU001.outbound.protection.outlook.com [52.101.126.130])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30854.1797769531615503102
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 04:25:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@processmission.com header.s=selector1 header.b=PSEJQazR;
 spf=pass (domain: processmission.com, ip: 52.101.126.130, mailfrom: kai.liu@processmission.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tIoxiWmLtskHNcE4t+PDHja8yUuBGqvTjOkQN1sKy4reP3q7SjEsjmHSgTiB8rt4GC2n5LHYehJVHVRRD5j1JkaoVpyyM9RxYpna/mO0AivVbFBvCmEEE13QiTNaz2KUMBsQpw6bkaG7zEXf/1Zbz4PmrWNqUOIBcTv14WBOrdxaPj2+KACfqaEyGcTpFQztS1C6r287Q7yXeJwA5UjmUJ5bYo3NrewKDEi7DdE4EUiDmseOmObAOUzjdi4hC8w4nkDD2LwKpNOzENPq6jyl6ddJtfHFsVb+xZs4ofNTl7nVgL7uOO8RNBTITxEpKAJAYFLLITIuS7gYbFKwECT1Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BpiUEvj7nhi1bLSshMG1lihG/WCKKbevlY8Jx9xmlPk=;
 b=d8G3qOcNBN8pplWu9Tr41NZtRWwmqw3a/RyNLdg3cptCIdnrlFnVlbCXpTmjwqB2ZRuskkMQL1n3Ww5QHwKgSzPMItB7x5FajIC3yMNcgcfk5Hl7fhzCXQ9/mSh3W1FF5uzPcTCfj4cG85XOUsW1p3vZcE1wDlaasIWU+TBi7IlqjpBANGfcLhzX/69x6laG6XGzdW1GZ8PDzArA/L85Pdf3JKttkByRcAAgRPJJHMgbCqXLkTlAbCYIcJV6TXIO4C4ElTpvEHm0CyqSdWybvzpLorTnXjIgXPCwPqj5exYFPVXjhWb8y/JkAuDMxOqjO6xaYIqfcm++BlxSNRo/bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BpiUEvj7nhi1bLSshMG1lihG/WCKKbevlY8Jx9xmlPk=;
 b=PSEJQazRFvQRZ76S/Pu6sB5/eHVWag6qf17NcdN7R5GH0ZEgKQBAmUYjwoRRPXajXxOw8aGH7V8/i31UjeM2c4v9hKy0I9s5gUgwhOpCdJ7Vm36JA4sRMfRdksZv9AphXOi+b1wfdXa1gT3rxyVWvxomJCkkw09bFHjeCLPYcPxqvfA2jCrnJXsYnYHCyi+5tUEL48flReDx/PMIdpemFzXjs8EPQfJ4MFvVW5BX7NnJOo7CXP2BZLZYfTH1PWuxjVKFa5Zw6lq7pLuc9eFEZaFy7Tg8y4r/f0/iGpohhUmcz1ShwY7g2FQKSzJBcV0H5OHMpBvBkcC0K+3JabrMtg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com (2603:1096:101:335::22)
 by SE3PR02MB8999.apcprd02.prod.outlook.com with HTTP via P2P; Sun, 20 Dec
 2026 12:25:24 +0000
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99]) by SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 12:25:21 +0000
Content-Type: multipart/signed;
 boundary=ae1ff5306c2d5da1e1f9fe4e27ba48c019d995d8767d37e5eadfff7eff79;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 20 Dec 2026 20:25:15 +0800
Message-Id: <DNPK3TXCM2OZ.1OUSPJFNZ524V@processmission.com>
From: "Kai Liu" <kai.liu@processmission.com>
To: "Khem Raj" <raj.khem@gmail.com>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [PATCH v2 2/2] qemuriscv: set default
 PREFERRED_PROVIDER_virtual/sbi
Cc: "Kai Liu" <kai.liu@processmission.com>, "Thomas Perrot"
 <thomas.perrot@bootlin.com>, "Alistair Francis" <alistair.francis@wdc.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-opensbi-virtual-sbi-v2-2-030ff567cbb2@processmission.com> <20261219161741.490571-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261219161741.490571-1-khem.raj@oss.qualcomm.com>
X-ClientProxiedBy: SE2P216CA0063.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:118::12) To SE3PR02MB9514.apcprd02.prod.outlook.com
 (2603:1096:101:335::22)
Return-Path: kai.liu@processmission.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SE3PR02MB9514:EE_|SE3PR02MB8999:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4146909b-9574-41f2-be93-c0ab117ce419
request-id: 5303510b-4f47-40bc-44f0-08df5e94507a
X-MS-Office365-Filtering-Correlation-Id: 5303510b-4f47-40bc-44f0-08df5e94507a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|42112799006|376014|56012099006|4143699003|3023799007|18002099003|22082099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: UjgG0kVEfKahRUjAzn1iENmb2X2n9Ch7kjXf4wvUjvXMs4McsKzqNkUF7wgQPQ1zsfGE2pmDDbnG5Zx7UA1V0hDZ28kSRRtsCjAy3l1jLgk3XxqLbBXGpWl83/AakNohUuRizo6vU4ueGKouKmD52iwO9TDYumYL7B9zHuB7ZrqHW3npddv83v82sSggB6Hbk33BGV851sZ9ru5QnZR/MuYEK6ujhzjDGAhNB3ghrEmRO/SfIDEY5e2lbKg6Jia8C7ou9NRu0Ry89P/uF5V8Mh/a3aFwd+GMfOHWfOT94/gJt9D6LEypWtrkU3soeCQfEF8scsVisHzT42Kj7ksAGjvoKwgliVReWN+KGWLwwl65YEpgRoqn+xEyAJ22Llc46Fe3DftcHVqYP8zNOdnyF9k18X3Cmdh0aRgA8qdzWY3QprB8DqUSbbpUla3W0S+i3DWsDLDP/ISO42slIXtQRMaLNQXEVmh+fBFyzROPAPbfRF4iao0Zj4CApnHi9Gaor/stam1bp9JTQR0pbxfvz+9Zev6QKbHotX/kFjRVApTLnpZjmBuCBJKBTp7Sex56ucYur6VX3L+ypr+8vmUxlQbaKnLVwF8IzewPkuNPn8bSAAbV/hzF0dcjT52NEd7oHAd6vvoK4nNTeLNnQLL2qdl2QfW4yKezIfQeGrWl+WY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(42112799006)(376014)(56012099006)(4143699003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmhJUE92SzFDS0tuczFNd3liME12OVA5MzRYa2sySHVSeVA1YmVyZkpCYVdh?=
 =?utf-8?B?VzRHaUNYNXNWNmlWa0JZbml1d2RMT2dFdEZwUFdhRURkYzNzYm9xNzZIa2kx?=
 =?utf-8?B?dUNVZVhoRHdJemU0TkdNVDdSQmgyUWdRTHRpaHkwWW1ITi9lcFFTQ2I2UmNM?=
 =?utf-8?B?eVhrNmd1MkxJZWVZTDU3MXRSY3FROWk0TWZDOVV4UVR4TU5VWnZhTW11c0RP?=
 =?utf-8?B?d1lSTTNtbnBULzFTdUtvZUMzZHVVZFp3R2xrV2N2amFFUWZoaDAxd2djSDBa?=
 =?utf-8?B?aUJ2V0JnbTJaWkFxOEw4QmNKaUZXcDR2dEtZSFZQM2Vsc0FHcUxZZm1aNEhD?=
 =?utf-8?B?YVV2aUZSVkhVWU1NeVFEYUVub1hERnJxelM3ZXRaTzIxbkNlRWMwL2FCZk9q?=
 =?utf-8?B?bXlrV3JTcll0ZkNOREVkbi9UZkVGdU1rcmRuZW5ZSlk3Yzg5cTdjSjRFOGp1?=
 =?utf-8?B?alkxSGVjOElyV3MzMXhJUHZPNnlSditEWXVGV0twaExrWktsazRqTnhVQmQ0?=
 =?utf-8?B?a0EvK1lnUW15OTM5cnNtTWl1TE5xRUdHMlpNTnBwYkNjUVZVSndLSkFNVkRr?=
 =?utf-8?B?NGIrbkR0aVZqRU1Xc0Npck9hOXVCMVlYQVRwaVNMRDczZnVQdHQrakhObWpT?=
 =?utf-8?B?ZmlDUmExMVpBdG0renlGaGthanJIYzN0d3hNZHhGK0dTMS9kYSs2Q0dYeTZJ?=
 =?utf-8?B?WWxraW5qeGFLazIrNkhQMGFDMkRWTlJlMkQ3M2FFWWNBQkZWZldGZlRpVTBC?=
 =?utf-8?B?a3lRakIvUjVRQjByWjh1YVBVNFdwSGxUVEZ2MUVsYUFGRXJXYjJ1TGltR2Q0?=
 =?utf-8?B?QUxBM2ZzRmZCL0xSRkFGTkNFNndZWHptNnZNVGFncUxDcW1DWm5WSXZFZ2lw?=
 =?utf-8?B?MzdlMXF2SFVLWElQalh5cDA1NjU4bnB6WmEyblJWdWFtazBZa0ZlTzFSMXpV?=
 =?utf-8?B?bzgyWXlERXBzNW45WkNJQ0R2SkNOTWZSekdIbGx6Nm1vdG9JU1ZEQlpTRHk2?=
 =?utf-8?B?WGwrRzFxMmpVQXRpM3BZMmdhU21xZDNQM1NFeEVkem5kZ0FkRG11QU9vMDBi?=
 =?utf-8?B?QjBRZFZnYjBhcUtIVEF4S25RZVd0UjhRRFI0Wk1PUkZsaVBYRGhWN2pUblph?=
 =?utf-8?B?eGwzejRRTmUrVUwya24rcnRqbjU3UkRNZzdGOUNraG1lb21kYUlOaklaN2tH?=
 =?utf-8?B?N2dQSkhmMVIrYkx2bDNmWGpQSUc1cTlsRmt1aTJUQkJEY0NadlRHcmhLSW5r?=
 =?utf-8?B?b0pOajk0UUJ1ZURiU05pc09DbGo1UXJWZlhyVVRhRTFySng2Q0tUYWtjemNq?=
 =?utf-8?B?T0R0ZTJSTjl2SzkyeThyZkdtdUhidXI2a253ZUZzOUJnT3VUUE0zcXJRL3pp?=
 =?utf-8?B?T3dLTEF3cFFTTVZWVHBISUlOek5LUUhNQkVxQ1ZXdlRQdkh0SUZMdm96R1dC?=
 =?utf-8?B?USt1NjZnOWhsTkZTc0YvSW5nN1FHaHlVUUYrWklTQVB0STRDMmNGV1h4ZVYr?=
 =?utf-8?B?ZXpJYjhuMEIwOXVIdll4Y0R2dldFdU1PK0Z0bkFKRXYvMjc1emdhWU03NXpR?=
 =?utf-8?B?T1JITzVyQXY4S2krdTNkeCtuRW9vL3VzQklXMFpCbWlUR3RFdVY4SUdZVG4v?=
 =?utf-8?B?Q1VQRC9xYmJqK0pFOTVwbGR0WXVFWGtWQzlzLzhnS3FUUk4xV3RvUDVmbE4z?=
 =?utf-8?B?M0IycUVVUmVNOXh1UVZ3aG1Ld0NFSGh4aXdab2dUWUxvK21SbVI4ZHBteEN1?=
 =?utf-8?B?dXRESE1sL3kzcUVNUDJNZTBrS1RzY0E2d0E2ZnMwRnZac1NIeDJ4Lzg2YW1j?=
 =?utf-8?B?WjRIeU1jS3pKRFdmQThsS1JmMUtoNlJQMXFvR3dsMFcwUGVObE1TZ1VpN015?=
 =?utf-8?B?a2pQVHNnZE5JRWhSbGw0b0YyL0hibzhOZGozRXAwM1gzSXIwelhQTkxJTnBn?=
 =?utf-8?B?ZEY2RXd6TitNS1JWcmVpUzl5b0RqS2ZWRGtDcDlsZ3dlNEdnM2dNZ0xhS09m?=
 =?utf-8?B?WmcvSFRWRHRDOTBmcEx6a2N3MGFXYW5xd1dkYzlPcEx0dE05YnRkeU5rdlpa?=
 =?utf-8?B?UVZYWUp3ak1BZGJMRDZPNWlQVGQ2SGJjdFRULzJ4K2ZJV1ZNTUlDSkdzSUhY?=
 =?utf-8?B?SmdWbXh2eGluQTVEQTBDK3JlRDJYaERwRWtFY2R1YVF0K2ZQKzVWcEJPTUpw?=
 =?utf-8?B?ZTVCTkRCaU5QZEloYjY4VTRlOVdScThSSy9QWEhHam9icXZhMkRhQWlQSFVF?=
 =?utf-8?B?bjFHSlNRM0Q4SkhieFpxb3RrbE14NldpZEVnWHBaVlVva1RqbU9zdnhaNC9i?=
 =?utf-8?B?MVVqMmdVb2NFUDhEcVA1TkNxQUxHQVlnWmVjeXdnZ0hwZ2RDeUlsbjM1aUdL?=
 =?utf-8?Q?gZ2H1uvb58PngWCQ=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5303510b-4f47-40bc-44f0-08df5e94507a
X-MS-Exchange-CrossTenant-AuthSource: SE3PR02MB9514.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 12:25:20.9809
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zjryUS5Rsbe9IYM8xnaNU2JwDgVG9Xg+iBTCHSfTXE0YJI1ta4+Mh6StCgf6Awf1fi0Bmts9ztkq3GwXLFi0d48gnqsuBq+0imNd3cOwf3k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR02MB8999
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 12:25:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253418

--ae1ff5306c2d5da1e1f9fe4e27ba48c019d995d8767d37e5eadfff7eff79
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 20, 2026 at 12:17 AM CST, Khem Raj wrote:
> Looks good to me. With the ?=3D default, a layer can switch qemuriscv to
> another SBI without touching the machine.
>
> One thing for the future: QB_DEFAULT_BIOS =3D "fw_dynamic.elf" and the
> RISCV_SBI_* variables are OpenSBI names, so another provider has to
> produce the same file or override QB_DEFAULT_BIOS. Making that a ?=3D
> would help.
>
> Next time please add a short v2 changelog under the ---, so it's clear
> how Alistair's comments were handled.
>
> Reviewed-by: Khem Raj <khem.raj@oss.qualcomm.com>

Thanks for the review!

Good points, I will keep both in mind for future patches.

Best regards,
Kai

--ae1ff5306c2d5da1e1f9fe4e27ba48c019d995d8767d37e5eadfff7eff79
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEmDIuzd6zDfnnQP4VYFcxm0/Y4AwFAmsnySsACgkQYFcxm0/Y
4Az5SQgAtGNpOa/IcQqrnz7wmbLKN/6zHnKXmU0zAUSO6umog7FZATMYAaETHPvh
3OIwvoeixfOocOKdZUKRuM+mTyUGttm5m/5tIXd3Z9TI4wtTEyoxUdb9lLI1ErtL
qVpHQ1+9oU8fCCZixUt8pjDs0t3iKp9aQo9jUqyfSU/J+RlgacNrNMjDuSaQwYIQ
dGePJJSXzC3iYaqDZv1v/1f97DpZe/PLGSQfuCElssCOTjdOJfIkRkZWPqRrDVes
h0K/9kKPQxcPAVXI+nEVhP4E4cGYmLCN6R69mxkqfmd7t8m9D/opN+jegpVKKfvB
ZSdnCBmijK3LwKYPkTHU2HUheY6CkA==
=NwBw
-----END PGP SIGNATURE-----

--ae1ff5306c2d5da1e1f9fe4e27ba48c019d995d8767d37e5eadfff7eff79--

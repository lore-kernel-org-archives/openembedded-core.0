Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.9])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3423.1796932147111241380
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 11:49:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=A6hrQTd7;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=A6hrQTd7;
 spf=pass (domain: arm.com, ip: 52.101.84.9, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=YHQ+2WmLFtfu3BZIc5DRzGqlBo4VqRR3Xn4aDdY7Tr69Q7L2jvjAHceVe113Bn/dW2cFEV8TKcEUIsAIB4xig3C9RhBfu50BFiALaQq4DKOESn7sUNllDD3ktNuy2jHQ+8djqqxoFsriEmVcxVDrnJ03pWkmuz3pQ0l/TeL5mFPVJbUhwLvJefbg4W4xz/Gw4IDEdbCkwLTTYIjIZcQJDd9/SAl/YTX9jDH7Yj4vOb83gu6ezgOOwXnth/R6QBHOlLP3jFaz42IQojlCS2aNjxNvsQ1Q81qAhlsf65SHxKC0S3Po2KAV4IIFtP6EJJ8V7gVOyCYiNtChXjksGSOdig==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ISnZd6ODQEPj8Efc6/dokt8Dr17WgM7FRyvzSbRMPCk=;
 b=uYp68ggNDPwojb846lTSdnwtC7gCErEv1LrN5jxcuN2nJHg1ck7qQAXIE/07lacTH3GiQws27vIkOshNR84VR8d4b9TboRDAjnUir4aC9ZL7wX794NjuP5JshMKUr1t3IMtcgZ2ZPmM/Jn9OfmRDbBuy0FTMpQU3zFzuBKqI5IUqsn7u2gngvEG19OIhg0pjisNgAw4pFQN7UsCBvtZCZ3IdB0p3mGifZ3uH7BzdqRu+6j8y3O9EcCi1ASI3/UnDWxi3irQ3a0ILuAzHqetLv/TOinZwPavtEo43dHo7idVxij3IblSFA7YukdDpP1Ii7+80/Wr2y1zmzT4FWM09og==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=axis.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ISnZd6ODQEPj8Efc6/dokt8Dr17WgM7FRyvzSbRMPCk=;
 b=A6hrQTd7k95DkWS5aPRj1rG01r1tGbcr9aQZWO7IddFcuoqNdDHSVe4H2f/ilVavv+xNhoqEy4gg9aczj+BHR/F9UKYbmwYN3U3GxlFDozjCnZL+d5lEm5Av/oJbnSljcMDVQzBhX7Kd+9LAcbBlF/KaknS0F28P3YntFNzqGDc=
Received: from MI1PEPF00000AE6.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::4b8)
 by GV1PR08MB8155.eurprd08.prod.outlook.com (2603:10a6:150:91::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 19:48:59 +0000
Received: from MI3PEPF00008489.eurprd02.prod.outlook.com (2603:10a6:298:1::48)
 by MI1PEPF00000AE6.outlook.office365.com (2603:10a6:298:1::4b8) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.11 via Frontend Transport; Thu, 10 Dec 2026 19:48:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008489.mail.protection.outlook.com (10.167.240.136) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 10 Dec 2026 19:48:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F0GhtaYxireqygeDUPHl4tb0GMKeSEiBfI7ScQD3+3krC63oZ4hSBiYzcfTFOgBa2CGIlMoJG8Rx1m6QGggwU5GaUTbCGj3EMbK3Eq1o13z8VQT2KBOSWalqgAnFsjePq97EeHACRvCqwux0veOFxM1/Boqf/ORw1ik01XciBs66cmyMMcZQ/nPCZ/WZzS67nBXuNyAC/t7WflBpzDjrO8WFvO2QBTNAViLxJ5bIV2T1Sm9HrbXI44Bp7yQJiPXH569rJUHNPC9TypJGW8jJHD+utnSLq0IG1end79B1s1ycE8rpZDd1XR6nk3mLlNu2AqdDhRExjGwMjO5nqRFDCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ISnZd6ODQEPj8Efc6/dokt8Dr17WgM7FRyvzSbRMPCk=;
 b=UC7QD4hDiRHvbXzi4XwmUyYGMs3DptqVRTSf62U92MhwYvhCknu8zzZbyA48JYsoW+EJemJEpHa64BM5S/Lo1KlRDd79dpw8ouDSlXhWXxTZt8VE9PrS9n70mBSE+rRL8jPz5/aIBjyNwYQufCFy9NyeVJxjHx6+XCQCCMsHSLTfdQZ32Tqj3Y65xrGX1ZKFAnHx1o6fmgUfW+SCa8yXUdZqCAphU2AoAkNayQj7iyHRuvnuhUjSxuDLDBsuIV/xL4xqippglLExa0ydXLW2x8CcH+v+7GZLcibHJn4yRkZRoKIfqzDkws4WOCc9LXBNt/VqgFGXHOOXMyj/7kQiMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ISnZd6ODQEPj8Efc6/dokt8Dr17WgM7FRyvzSbRMPCk=;
 b=A6hrQTd7k95DkWS5aPRj1rG01r1tGbcr9aQZWO7IddFcuoqNdDHSVe4H2f/ilVavv+xNhoqEy4gg9aczj+BHR/F9UKYbmwYN3U3GxlFDozjCnZL+d5lEm5Av/oJbnSljcMDVQzBhX7Kd+9LAcbBlF/KaknS0F28P3YntFNzqGDc=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by ZR6PR08MB999902.eurprd08.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 19:48:25 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:48:25 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
CC: "reatmon@ti.com" <reatmon@ti.com>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH v3 3/4] pipewire: rewrite dynamic packaging
Thread-Topic: [OE-core] [PATCH v3 3/4] pipewire: rewrite dynamic packaging
Thread-Index: AQHdhAS3AO1/s8uFRk+YJ4Sd9GrLM7dVlmAAgAEBYoCAAB7/gA==
Date: Thu, 10 Dec 2026 19:48:25 +0000
Message-ID: <C470728C-E7C3-4EF5-9D44-823F58692DC7@arm.com>
References: <20261204153201.710211-1-ross.burton@arm.com>
 <20261204153201.710211-3-ross.burton@arm.com>
 <115d8fef-4b9b-4ffb-8958-8bc81f04d6a4@ti.com>
 <DB5PR02MB1021376D8997A9C5907DBED51EF542@DB5PR02MB10213.eurprd02.prod.outlook.com>
In-Reply-To: <DB5PR02MB1021376D8997A9C5907DBED51EF542@DB5PR02MB10213.eurprd02.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|ZR6PR08MB999902:EE_|MI3PEPF00008489:EE_|GV1PR08MB8155:EE_
client-request-id: 9f8b839e-3f4b-4100-8220-db103470b3e1
request-id: 69dc758a-ff80-4e14-42cd-08df56f68df4
X-MS-Office365-Filtering-Correlation-Id: 391ca618-6c3c-4ecc-0aa9-08df56f6a1f1
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006|261022075727099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original: QpVuectk5TduMyMqHUK0/JRbBmxs9ins6i6Ch1tLvpcNjbv+LK48U5DqwZCqLSPMOHREziJbOtygQqZWZNYG1zCI/0Df9FWB47kzgBEJbgG5yzBsEznGd9oOnl5p6dXTE9kxBYVIFVZXIvpV/Ljb+pskC0e919fuPdxdH3kdoweUd9CqB1S4rWWQUY99lwwhVA6CmGYebI6CcdetacoyIU7UOh/rKXqLO2D+0SD86csq7yz7YRoGznL0qoIELQf22/3Hq6PvArzNyr8bxUj+CXEksa50WMy1my8YCZOLjxPE5exzlIjjMitDtOPwkc+9O7rmW308STbiSiHzIg/Kp6Rm5zmI/jPBviJWZoYNzCV/eaZu2UddjU5O0/spAyImCpm4O3RCYJOYNVn35NcMvJD/VDSmJOHoZ5kATQR3aFIHePBMp6eTIoHoZrkprQJizHbgpWpiUzXmadmtMtkAEIJY0meQZCSd4ynp9K36+Dzs7LFOByLYBDN2p9CzKwVBo2uip3HoPCg3pIjSBChguSx1oGEkr9gAPSN4z48xpkQaTvnWdwvHkctCz9E3eugoTi3nEvVrWpgCOqdo+zUQoxPi5hjadve3kxqJfRU9OIfeBMa4sevl0irRUZRy/VINlb6lHoZ9d0kPJvN3AzUOQYEclKHIfzWGh2+TVfp2lKHQfJHoeR9PgdxXZGrQG8qF7/sRbH6SkiEAE8nkkAP0IUrhDSmK9MwhHFf3tCf0qEU=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(38070700021);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-ID: <0B914E0CAA03BA4AA209E0279507A957@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: pHPzaWPISDaJMu7sJDNZUDFBcptM2aR1pvGKlB1DgOz7D8ULvHtMYYjsEaN8Ziv2tXYG65j0D8txvYbw60Of//aeZmlDDvba7X8Gf45qHAACTQ8KZi6BpJtofABgF/d9q0eN4Ymzyj7aNLyihTTMuo935nBr16xgMX1qRynjhXK4PT9iM9Xl0urVhbjnqMnrWMqLPJT5eWjgU5pFYIuj6s+VYIL5xPrsnPW9NsBzgmm1aBqnrNz7ti3D1SLconrsrZJLI7DkoLKkqhc5G6HVlOHzjRrIOl2QhTwGAcrHb48WvJ/bykimQ6W8CsDfnuSoTvYQggw/zfQXHS0AKkIbzw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR08MB999902
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008489.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 69dc758a-ff80-4e14-42cd-08df56f68df4
X-Microsoft-Antispam: BCL:0;ARA:13230040|35042699022|14060799003|82310400026|1800799024|376014|36860700016|23010399003|56012099006|11063799006|18002099003|4143699003|22082099003|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: BYJx9UMVu6qUuHMGjQoe4Kt1R+JPD4Jvp94Q2f3oM+FhypVmqSq6+CpV7YUWlsfG/SI5r1GqLyEolGq+vZoihcwNdwrB1eICn26mRsbR5qTI1JEbpJiMx+y4nNCyob/ssK6V/zs0/Z4ikchnxGLjI2A5/h7SX19eI8hL9CLWWMWoSCnSlUNjrzsQjzwQZGkraNJ7ljcCbMKS4HazTIdywMZMaFwf4/0aBBjEKd2uSlZeo3LSKXE1rknXRJPwxjd0PkrUmbEBEzdbB8cBWRzPRGdzncVuB8AHqKJNNAvqtsGYj/biTdOPMn+nhmFRrq03mgboDx1Mja2WpClSZWh5xvNiTBRqvGFRfdxlc6tUZu5MxvFBoGmweCdk7WtlWwqBXLf17rNfHgzFqKlbjpu0mtWNFzQhsKMXK/4RKaRZD7De+/Kh7hipSak7gVBCThG4eiARkCEU2eZDtcEzs4r97/+u3fUh9EcLj6OzfuR056U0fDU0J2gKMQTeE936aKQ/RIROCunpxLDYIrCTIeUNdE5+phLEbOOUrIRlgxWu1QZAtNx1vey+RUa3Lqn7piYRYPYdocNmaCLST9xbzuymCNhSK5VTHct7NSn1mQ2VlOkg/vZTMVIlOanIrxZJtEY3oprt69GNjPQwJ6Z6jDBJZfA08qoWGd/pOnUVprt6uf8lDq8cOyO5nCIDLpqYR/0qIdPFyx+Ea6MvTUcFp89dsw==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(35042699022)(14060799003)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(56012099006)(11063799006)(18002099003)(4143699003)(22082099003)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cBYSPb29BsXCbYqAoVkD4j7PClbT92ZvA0b1OnzcMqvtn0NHLFc4v9szGLtAAt0koQ8Ww1A6dVQ/8RqfMu8S2Jfbs0Q+rKTPa+ZVEK7K6chKIh7aJNtqAlNHuSJznjCcHa2uCUy05PcXhrkTbD1qkd24Xpe31Jlh+ZzCB0asTR+5dI8EwT7mOTT7KFWJiA+MdhxjFkhe5gnC/qjI4TjiowaoEgZUhJLXjNJGBngJZwMFV6u1eZWUuHyF7k+2zLjMFDyajMPrFpb5BHakCCQfcQ1Ewv0+rFuvwAw23utQKxFu8FRiYDhhNsNnX9r2rO3pkWO7XQruAplHu3qap+Z7aqt/TXo6/efNL+YGMRAZsi9kLRRxYvQPpEJlU/7ou2tdsEBCkOrxqGlcTsef85urEvxfEvQg+kT5zMrLzMf+B/zIlY9GzpmOolngfw8am0wd
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:48:58.7020
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 391ca618-6c3c-4ecc-0aa9-08df56f6a1f1
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008489.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB8155
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 19:49:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252558

On 10 Dec 2026, at 17:57, Peter Kjellerstedt <peter.kjellerstedt@axis.com> =
wrote:
>> There is a problem with this patch.  We are turning on the pipeware-jack
>> config option and with the above line no longer gating the dynamic
>> packages to not apply to native/nativesdk  we are getting build errors
>> where the tool cannot find a jack-native package to depend on.
>> Previously we were depending on the the -meta packages and everything
>> built fine, with this patch I am having to force several packages to
>> build native versions.
>>=20
>> Not sure what the best solution is...
>=20
> I have noticed this too. I have sent a patch to restore the=20
>=20
> PACKAGES_DYNAMIC:class-native =3D ""
>=20
> line that was removed during the migration. This solves the problems for=
=20
> me at least.

Can I ask why people are building pipewire-native at all?

Ross=

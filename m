Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7669.1796389972912530165
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:12:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=MQX7Ng8l;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=MQX7Ng8l;
 spf=pass (domain: arm.com, ip: 40.107.162.50, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=bc8ioGrW7g+tpskz9GGEAmthkn4VoAg714IdRJNYtgO7p2QhGI15L98GfB7li8vUhd6eYuG/TbgJX4ekhqCnJSwzomE6FwJ9YRoYKN464RA60DRqjaXAumEcj1/LiYAFNbPXamD2PgUqiNqAx8FE2U1QEagH+K4yR20zMeaNcd6DUw6f1A7U6yYd9zCo79Ic/7i0vJkGKPBHPf1eDdR+mb73hVAfMT1WDlGjqP11nk7nxVBN68RkNltRL0avvTRan4ZqD9nMlw/qaXth9r15pc2zvfuiz2CzPSzjsv/PNYAIEayv6rj9pmsItkO9aFWOUp+dJGR3mNMeQbBGFrC22g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oZY3wgMvegwsLhHZPBgtVcthkuF1QR1hftuscpBvajU=;
 b=CXLeez2ncQScItHYWyzd2ay/HJwGKkmMPfcDujYzeMI9GzzG1pZk/iIj7evAUt9Pqy9zx3sTSBMdGCJW4SREznbcqxq/LH/MIMZFdHpInyHDG4yu2LUi3LPKA4qtEw7/cKZilYfh5LkHyeb49SXLYiOhJ+rlExPISE+Szp65YmFS2QWpMUb2vg9sYuYe8Hh/wiABEyjSUND8IFAziNUvCflTo4rQuNfzrK18DyYXCzBWrtW+KjvH3hGe7WpuR4sdCtuq862XDrQ5LSKOSESw4QQQHlD4TCk+Ll1dzYQY1q2WuvoD1cV3YF4s6mo/6KZ2p8r/Ckz8611wrwRxYK+XmQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=bootlin.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oZY3wgMvegwsLhHZPBgtVcthkuF1QR1hftuscpBvajU=;
 b=MQX7Ng8lGwKT2IZnEWJ6vGglieLFtvgXnOfoHhpcqqwJ8v5sEAeAVCLpNEmBF0G6idaM29Llf0sKSA+tZvH1+mq7Aj1+/TVy1JdyW1d5yGDCQ9PZXZ3tex6AwfJQ0PcxM+PJRJfny1fDJ0phJGA2RXqcvwBw2CmlBQnSCIGPAKc=
Received: from AS9PR05CA0056.eurprd05.prod.outlook.com (2603:10a6:20b:489::19)
 by PA4PR08MB6287.eurprd08.prod.outlook.com (2603:10a6:102:ef::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:12:47 +0000
Received: from CPH1EPF0000051D.eurprd04.prod.outlook.com
 (2603:10a6:20b:489:cafe::4) by AS9PR05CA0056.outlook.office365.com
 (2603:10a6:20b:489::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:12:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF0000051D.mail.protection.outlook.com (10.167.241.232) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:12:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Auv4IzHLJu/6iuAf+hk1VxiLIyNCA4d0ZtLhY8q611ou4yDx9xFAb9PCZVNd/w+/wT1P071rkL4BNKWKbO670um80WSBhN23D3Z2JUOzxLpAaIGt3fByhtsQT9LYn3P7gGmmd6jQBeZI05NRVdnxXa4ZsXQSnbfbCyWciNakjBRYxQDoDWQYi0/Ka31nLOjtCrS/NYfdjaX15POBq2xQ6QvV/6qlrMu3DSgqJbaADmbTXT7c+7WqHhBGvkVbgeZYcS2VIFF8Er7xEFhF49SvcYDkNu84b18R5bWiwGn16TCPGpH+gFnCSVXrbw3DmDkZ6LYVGvzjfeox+BNk/pNOyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oZY3wgMvegwsLhHZPBgtVcthkuF1QR1hftuscpBvajU=;
 b=sciJgza3HS6Py3SXhBpQtNg/Er6IhET/kp96bFppNysGonnF0AYxFTQwE9ZETXtkCHKUIK+AqAJP6shRKUaB8zSef7Swh1WmgMcsRf3avmXxpfGoJUCWoBE6Ws2Fuo5SCVb9YhxOmdgjxi4SeNxYwxmzlNzDU//Kg9SIJz5fU6N8RnCEZIldULsEVvNDe3HhCdzCxjLhIGqvUu2WY8WGuGQqFD8CWUtJc8XOK6WZZ8Ao/3F4zn8gErnaF/1aOx51xnYmK7YHXqoZDZO63PIaFm+v2hYSlZk9lKaUsA9GWnjXRk75Nie4QHMlL8S4nnKGnBVN1OOREJHx8vhp/uIGqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oZY3wgMvegwsLhHZPBgtVcthkuF1QR1hftuscpBvajU=;
 b=MQX7Ng8lGwKT2IZnEWJ6vGglieLFtvgXnOfoHhpcqqwJ8v5sEAeAVCLpNEmBF0G6idaM29Llf0sKSA+tZvH1+mq7Aj1+/TVy1JdyW1d5yGDCQ9PZXZ3tex6AwfJQ0PcxM+PJRJfny1fDJ0phJGA2RXqcvwBw2CmlBQnSCIGPAKc=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by VI1PR08MB5325.eurprd08.prod.outlook.com (2603:10a6:803:13e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:12:08 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 13:11:48 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 2/2] oeqa/selftest/sdk: add install tests for
 all SDK_ARCHIVE_TYPE variants
Thread-Topic: [OE-core] [PATCH 2/2] oeqa/selftest/sdk: add install tests for
 all SDK_ARCHIVE_TYPE variants
Thread-Index: AQHdgq9fiDh5hlJ+IkSHQ5XXPWjMkbdLpgCAgAE2nYA=
Date: Fri, 4 Dec 2026 13:11:48 +0000
Message-ID: <D9D5761D-9CB3-49E3-BD11-B03BB0708110@arm.com>
References: <20261202224846.576290-1-ross.burton@arm.com>
 <20261202224846.576290-2-ross.burton@arm.com>
 <DNBBFEU117CW.2B6X2A0BW5SSI@bootlin.com>
In-Reply-To: <DNBBFEU117CW.2B6X2A0BW5SSI@bootlin.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|VI1PR08MB5325:EE_|CPH1EPF0000051D:EE_|PA4PR08MB6287:EE_
X-MS-Office365-Filtering-Correlation-Id: c2a09eb2-e88a-4077-5c1a-08df520849ef
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261022075727099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original: oxwgUW7FMr050C8BxWSYDSb96nZ4rHuqhGzLKzVykicC7SnU6ytyt0beRHBoNxv2srYwdibPnJMSLji9gb8U2F/MkG/KSCnx1C6LVkowu0YByJOlj2meSfuupfuOUcKu3mtWmCt2P1sQJkOymO1sv9tDZwluY0DjN61I6tLdqQpNF91NAMUmoCPZvY9XnwXCjh8NVU+xaFDo6npeeCg6N6fTFQAOmqAtxYQcedndbIAjSqDzM3NgiX9H/IxkEl9ZuvzpgsiQ7/eaUVsXm7Yn+unS3JIMaCoO+D1USWrBxO3F+je3T/Y1/wluhyJN4JEZpypFHNADbdDPdU35xzUqvfOuo0gb7T+tWr91/uams+SxmjNkcVF93Y1KS9E7U49EW8Pl/TnLdtjMGRX33tjVZYOKpqdPpucplw3JZkCJ47UaT4/Tpx2R2Wa133P/8ISlkxpOSh29IWQIP4ART2DDV9XfAVi8NIFaI79zVqGAJgN//Q/wcey4YRg5URiRcMhyBv0bAFnv1wJNNrnwp5IuaZ13JdrPen+6dHTAndtrMdehWq2vxd4p7PRwRTCMN6/g3QH9bdUF8epkCtAY+BRkUuAqgC38+FhXSbUVcZkRXIL3MrJjQAW0fsdleLwlfMFbaUF13BEFHkkxRvNNmnH8Ws/+sziNNIgIspgHwlAcwAZKkDbMBvm61Zef0gJkzmhd6Y5nd4S08BM5LVFHMgvyeW6PB26op6dARh5EBkk4JN4=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR08MB9410.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(38070700021);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-ID: <B8009F14429FA14293B7EB2AA6FB74DC@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gfi3JPuWBRlZS3FUNMHg4N46TTYZSyYGWiLd3dv0enk99u5oECO5k3jYNi1TNgosUanplxV6U0AEvu9cpSOvGkNNQ6c170yPH/K4qyJgN/3NzWrLFHV93PwSDwJPZx6BR/1CIqxZI3CsxDjsHeoS+xF6a9iewhUDIWZ50BqCHA0GlDe0cBUoLxm0RKnDxX3zak4O5NBzltASZ11g3/3JNTGS9v59dV06U6tT1mB4YF0PIM3uyVobOJD9xFCRZgvljF4YsQv+6WA12i+2SkS+Yv9Lt+XURAFEDSjFn8Sj3CB0P+t8tyWJT9Wwlt2rVrStW7MBJlk1TQEPxTGQWmuqpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB5325
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF0000051D.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 6ee1f7d2-fdb2-428a-4dc8-08df520827b5
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|23010399003|35042699022|1800799024|14060799003|82310400026|10067099003|56012099006|261022075727099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: Q3WvsbXOkCLcbaJTC5iGO7KoGgjWpMsBXjpUbbOJr3T+k7fT2EjeYDB7+I+QcHgl5f+UwU7SwF2oDT8bBeVVVkonqTesBiGhmHBdb8NnCjVESoZMLo7x4D4NA9IKM0ZKe8bzberDGZT5BYgmvJlbVJfpupPAG9KHMTS851dRAmgupFjqg3GPuHKkZHYCTyebf7Ko5xj0miuAO6555x0RFb7/e4j7Ee30ZTg0HBq0Jw89Q5MLhh8DSlkrSoMXEqu+iANuPWqu6Oyu4nLLtp8mjkafIUKb+1Qt4dBi1revWGg2sygxO+IbHL5cXSp74h12o1pn1OnMFYdpLjp/PS5q8MgvHp5KlYP6gF40s5vJXkv0e0v26J06CHJrwxZK5JcUpF7SxlcafyQgVU8veo3NTKe+WeSD01LFthqHrp3adEqkYJyBPCuMM7vVVk455LtqPtv9akTlUOVU9JS9z1Ed7ax1lTPNu83Y1S2p8zAO+0hGm0SHMyXOun2KJOX9gO1YCWWcTLbZVJVkEHOA8b6nWURJORE6WusUSFMCtPBygSWBxDuA8nKEjgnawdzcqNGoh1W27pkCHQ/lu7+lU0cJrOqNySeOP9eX6H+DCmSxtetECaXrPSBG1N+JtcyC5jWjqVSeC17sf2KfBsLZ/6Mj84ObJVqs+FsDb5ynmlVB3Lreh3gG16mZkumqLOl34onML3pCDkS8cpKoy2vcEVuSxA==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(35042699022)(1800799024)(14060799003)(82310400026)(10067099003)(56012099006)(261022075727099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Pu5owHC30NXZFO1GloWKc7tm1BOl2xqaHq4hJw/qRtbyRFtIsFNz3mHMJ5Ql0sVMYkKDaY/Wl5NwEenD1oadmArmNXtoIBx76NF1AWCjjexaSZ8N55tSvJreSzm2d4ITO1ke0pcMBgM4MXp8scVSv+NKpGU6PHj24i7lQZhNbPwjw3qHfta2VSIv7VaH0EMnwOCktUSe9tZafoRde1R7D5xDatKramRboCT8sodTFDp6B8DuIyty0LPD07mpuyMzjcq6mZ1w6wnzrd9KhjcitfoBrMhqJguqVXfpkLnQVLMHG0kideZYhrqNUjq+wOK3O7kK0TrRlUB//DORmMURbrw1Nz0k9etPJPIwQaoJoQvZ5xBY7+smacFNQ3kqP9GUDvj51nx/KeUjdmcnOX5Ytz4VdCVMxgz3TjN/J62yIeULsUeLHege9SnzgR87X080
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:12:46.2687
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c2a09eb2-e88a-4077-5c1a-08df520849ef
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000051D.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR08MB6287
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:13:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251968

On 3 Dec 2026, at 18:39, Mathieu Dubois-Briand <mathieu.dubois-briand@bootl=
in.com> wrote:
>> +    def test_sdk_install_7z(self):
>> +        if "openembedded-layer" not in get_bb_var('BBFILE_COLLECTIONS')=
.split():
>=20
> I'm sorry, BBFILE_COLLECTIONS just got removed :)

<shakes fist at RP>

Sorry to break your build, I should have remembered that was in there.

Ross=

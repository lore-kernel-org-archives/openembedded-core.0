Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.25])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33674.1796050195685098476
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 06:49:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=qouhpzNe;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=qouhpzNe;
 spf=pass (domain: arm.com, ip: 40.107.130.25, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=ni4L6Wipt6IWzBZTSPu9Srduwq3m8b6Rk7aTunx19Ni/U4AckwtJ5svTKn9faVn83XVq+nyRdxTQHdNrJ3/lEKuZEsxCvciDhHDZj0DAln6rFDSfE7cw3LsoNjLs8SXt0/7jHwvtddIl64azNv5WIFAPihthQcY9II05NlHFvdb/K6A1GJPJRvZl6NuVg1WlGAbo6UwDwi8N+VFfrdDJH27CEBXyEecXeVpytDoFzCRD6uYnQi1czeaXbGFjvaJ3M0uO8sxEoOvr148akuTAv1ZMMJh4u24VcwGkXsQ4hiVqvrfpV4RlTC2+cLE+4uIedRnjcURnQiWDMSStXF61Jg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5O3EuUsgwqOHjYgNavU7SfYo4tfVYdZArtyp2R7l8hs=;
 b=lp2fdPZzOjOHGUmUUe5LO3GsMJz/2rI9g4MfbZN06h5L6DlNjtHLZnroLFi3YQxjFjvVC6sFxyBKY4CQcZyMc3rtVVScOtCaup5FVax5xxW1hv7JgEeSqzqRPQzc12gywhwNQryJIntdcdxKxluZYkl7/5f5Q8x08KXqJPOkM67hF492d9MsYsZw/WkqzNdNMWkKD9R3Gp38JxfN3pnOru9qKNXkdnUcZTTVDKtaYmeRIm8gsMH+Yh5HRKiMy382W3zu6dwYCP8RSpYN7EWlRyS7w0u/OsRMJM41g8YGt1QvgG49J5Wyh/0DIGeLLkGVCT6PgHFXQ6DrMHJ1/Q/r+g==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=prevas.dk smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5O3EuUsgwqOHjYgNavU7SfYo4tfVYdZArtyp2R7l8hs=;
 b=qouhpzNeH3Upc7y2VJ0bkHBDxjSvtv0J6xkA1R77ftym+chOEx+z5T52eIMFMnhiURBIi6OGMPSksklLvLRj4o6+sS3RdhM1fS753i3KyLX0Jzc9L5+Gfg8UlYjEFZjTZncUqWdGo6WGNLzEVWO7tl+gXA/va2PmdlizvYSjGCo=
Received: from OS6P279CA0101.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:3d::12)
 by AM8PR08MB5828.eurprd08.prod.outlook.com (2603:10a6:20b:1df::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:49:49 +0000
Received: from CPH1EPF00000524.eurprd05.prod.outlook.com
 (2603:10a6:e10:3d:cafe::53) by OS6P279CA0101.outlook.office365.com
 (2603:10a6:e10:3d::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 14:49:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF00000524.mail.protection.outlook.com (10.167.241.135) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 14:49:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w3qdZ6HZx+stFBMVW8yytT4DS1jKFIb/vE4ORkvsSKik/RKEn5RnTuFX7yBhHWDCaxJWgToZENlf8ql1JJy3LuVq1CvDmJyVR66UqRg49d46vkbNBlFArqA7XaDHvT0lgWmmIZlmOT6znR89CZRHjlMJ5Er3iMocCPpf2X6KYHQM8DGcxDkuRxipsKmxfxXVJcaLfpFXQIlLFeFVdDEPIpVKrNYfbBf5Sdb7rxKP6tvRhXaF0TyGEwhtpg739zy+/WOorxqViHlN3i1K/Meo7cPq+BoyMXNkmmpbkmKO6kJVuYVAGpcqh/E+dXn1X14U+m2HfeeCbko63nPDYmgRaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5O3EuUsgwqOHjYgNavU7SfYo4tfVYdZArtyp2R7l8hs=;
 b=x0l010QQn8LXCtWn1vlCAZImqvh9vxcoIpEMyGQgOkOhrbcMGkekDfW0RaidMJuykqcElMqqbr9rLyiPwvEeXn6ZAPyISkL4gMT1YBrxpf8VIUdklwbos9uGBM1WHvhmKJSX/4c/qHJet1xBs5n2lw9NXwRhuWpfuAUD2RUo0H0sGHgcyOM/K//TOd0eyI0FpfWHz5CHA5PAPm97K9N3JtIIBXU9qVnrLJFnFv1fNmmnBUH6YOjRC3vu/kRgfW8omiLFLiwtk3c7VF9WAab+WSZOqOOAstVV2lL9u/0/z9uVkyuuGMtiw3GcVf/IM746r07inKMf75PsQGWqDndjyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5O3EuUsgwqOHjYgNavU7SfYo4tfVYdZArtyp2R7l8hs=;
 b=qouhpzNeH3Upc7y2VJ0bkHBDxjSvtv0J6xkA1R77ftym+chOEx+z5T52eIMFMnhiURBIi6OGMPSksklLvLRj4o6+sS3RdhM1fS753i3KyLX0Jzc9L5+Gfg8UlYjEFZjTZncUqWdGo6WGNLzEVWO7tl+gXA/va2PmdlizvYSjGCo=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by DB9PR08MB8203.eurprd08.prod.outlook.com (2603:10a6:10:39e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 14:49:14 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 14:49:14 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "rasmus.villemoes@prevas.dk" <rasmus.villemoes@prevas.dk>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Peter Kjellerstedt
	<peter.kjellerstedt@axis.com>, Mathieu Dubois-Briand
	<mathieu.dubois-briand@bootlin.com>, Richard Purdie
	<richard.purdie@linuxfoundation.org>, Rasmus Villemoes <ravi@prevas.dk>
Subject: Re: [OE-core] [PATCH] classes/insane: improve HOME checks exceptions
 more
Thread-Topic: [OE-core] [PATCH] classes/insane: improve HOME checks exceptions
 more
Thread-Index: AQHdfq5I6928+/vOS0SIuRtZLjNjiLdGtoYA
Date: Mon, 30 Nov 2026 14:49:14 +0000
Message-ID: <868DA485-3940-40A7-8F96-69ABB7609956@arm.com>
References: <20261127203105.2860300-1-ravi@prevas.dk>
In-Reply-To: <20261127203105.2860300-1-ravi@prevas.dk>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|DB9PR08MB8203:EE_|CPH1EPF00000524:EE_|AM8PR08MB5828:EE_
X-MS-Office365-Filtering-Correlation-Id: 79f9fd1c-0bf1-4b9e-08bc-08df4ef12ed2
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261026121527099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info-Original: qCviq5WbrwIIGC68Km68sCVXHpeEryeLEwZp8XfocurkmqytpClpqK11VKYXiJlZOtXsShu971si3XE7E6fnkkvaKkaxpNI4BvJ9DJBRSsIZBSkWNFSbYrsVlemfcMD/zLDxuZKlS/Tn5522yUegwTNRnq6XC2T3FZcoFj30CNkDwfLJWUuxf3aoMK2ToA5KUER0ObJQBN1pzGv6zkLMr9U9cWHWxvLVu+FZcr7H25Uy8E2A9T7/hpNP/wji7EmxlcSiU3/CWQKL65GPzKfrt31IHpyGyZPzuo0ZQt21gi5Sa2zRxNzQAONPqkpwVpJ70CGlM1yj13wvljPoFKgQKJ0pvvZEHwAfD5V6Rih0S8YHVVqBTyS3qKWNBN7BNIMYcX2tEjA4ROkFZNc6mM+Rz5yojPA3DZ4CbbFJCKR1rS1/qRzzfPv1myPP3FgOS/P9aEh1JSZKe1qBU0YLuqvErmmhdiM2cF0mqnTWiKD8EDXSY5A8TzWzqviPGkb7jY4evS3GcesdgWI5Gcdw8QBxRM6z6L4mscjY8NL5GP5bk6LDKaX4kz80Xj0WMN4u7gi2khAfCtY7Ac7GRHySCuglaxVE+Ps4AtB+dtYsvbqkRY9b1g5+nTAzQU8gyL0vJFoTRY2Btgar1P0PlUX1zxE0QlKtpI81Gz97wWmBd6KIiYgzSPhObJB8dQHvV0ew9EujK8VTDUuTMcxz41UX3Ztj3X4LR/rHqSinpRRHbVWJEwc=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR08MB9410.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261026121527099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-ID: <825314E034C9C4429F371A4CFECF854E@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: eYHYKcs8BSW+4AlxKdHQFzcK1mhwtyVL6Hc4HcV6D3JpxIFyVhqn3BbQgkD4uXJFYwO652vNuRzDtoMO+9gVNk80q7VZ7W48ozUXMQCZlUzurU1xnh7DiGby+WIL/v6cDfFbdjJvsYawVt9yy+IgJ0Xwykv5PBIjnT1mSrf7MmJKzSsJ6vzON9wmt7DaedSa/0V6twvXsXCQw83PKXS+jhj/ESBGDLYe0CX3cfNvGyGkP2dY6RaWjoGpmmpxSdaUBsbaAy6zKQG9a4aWb7+8DP6fmsxJhubwPv45kuhZHBpRYO3YEWQ60pAOBEoseN6vOyXHB7SHfBfBZkv4BaLt7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB8203
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF00000524.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 6e19d861-fe5e-4b93-6c58-08df4ef11a3f
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|14060799003|1800799024|82310400026|35042699022|376014|10067099003|56012099006|261026121527099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: endavhYwp/w8Hnp0ep1o8vSlPWM5t4+0GZ8K5OrXyDHFWhnIJoLaZEwmrLpf7V39MZkN4hEk4xaDl+QKfSfBPPSXJ/KTo3Ug+XmgK6pdi4vjx2RzrJEdYDY0RzFwvRfzr/0fBLLf9lB5CkpcKJMJ7lDfcA+xnbHooqtJBlG1aqYhEqul2vMP4sKGXXSpGRYckJe2vz8rNGFZSO73ZN2s4KLNrY0aQH+vmDXxrl0PODBLAcV9fIpK6c8KfSe2SoIgBk81ADkkhsHR26/ulFYM9YM3DLDRIR2EzkTRU6ihjixb0HXBOiafO82+zrQSl8d8WRmVQwawWMguqKrmJSziV+6xY3Odzdul8ZhzPldiXwsd4aAllNJ2t+Gu9QQLx4/wcWMRBT+WfYi8/uu+d9xbv8gz7Pj8tIYZJ2ADp0xNUQt0LJf2RuQYM7dSYrB/veIQiVGqb5M3MaObS3D+jF5Ooe0PU9Zn66eFo/T0qrc3hv2MH5B0DCMFKLFhxQfASx/WNohfIO1kiau39Rh3OZzgU5K6jFzLdPDYiiTyGcpiZ0py9WRgWWnHczBcXLFWCAW46sxdSTd/nMkIypdRF7nWBltnT4CQnDOS/tYxjIDFywg9aH0pMoBGI/+RjRgQ0NMnZcoM/Kin7VkrSN+NXGtGElw8HHM8LVJDIR1IQEKIfToNV5iV5VqvYUeGw5n41sg6TP7oUhrXZX9ycy/Dlt4/KA==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(14060799003)(1800799024)(82310400026)(35042699022)(376014)(10067099003)(56012099006)(261026121527099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: P+oeNQi0cSqBLiuBc2WL+MuI/oSd5gOzsOdRKNAk2N8Mbs9K/Ha6AXZlGPh2tdLASzkQpnGqS+pZ8aNeIgVnuSdOyDpzXTLIw3rvTXjnG01FkvPJq+LjwJqg2a+RyAkh15o85FSKvYOxmoInhxGnmpa+raHo2K3qATcNFXPxdEXo2IxLR54U9bUyLgkE+leqMFMacblTsTyACHtQTak2QRIJvADJ0Fv2rwkzt6ySey9gt7cChTnxsxBm7ZmgLtO5OoFRvBrpYhoaDqt0nlq7ReuN8FzAZ7gTj5GCE4msSq0/8cTj6APOGiwMvS7XtITGGO9c04Q1+Ekkytp71ascuokFRQK3KPuSSXe19E2+tUzT4w9fiTnEr2m30RHGjWPQOdxynL2vFYbAM+AbqP+H9jssdVg5ZO4eC2Gbb3CJS26sc07xfEkRpqtSClYbcIer
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:49:48.8068
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 79f9fd1c-0bf1-4b9e-08bc-08df4ef12ed2
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000524.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB5828
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 14:49:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251608

On 27 Nov 2026, at 20:31, Rasmus Villemoes via openembedded-core <rasmus.vi=
llemoes=3Dprevas.dk@lists.openembedded.org> wrote:
>=20
> We're dealing with the file as bytes, so we cannot use
> regexp matching, but splitting on the homedir sequence and checking
> the first byte of each following part for being non-alphanumeric works
> just as well.

You can do Python regexes on bytes, and that might be a lot neater/faster t=
han splitting the entire file on the buildpath.

Ross=

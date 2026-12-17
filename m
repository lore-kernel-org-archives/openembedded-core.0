Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19161.1797508642634827417
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 03:57:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=mPBigFmm;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=mPBigFmm;
 spf=pass (domain: arm.com, ip: 52.101.65.41, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=ZPeB+SwiTplfYZkBdU2Ld0d91rF8VhjGw6BMpxrdtazgAFggrUr+/S8k+ZbLRvXIyncCjyzm+8jZKpwhdTn1C88cfbqyKCeAQtts8eQSsreMITVY0fe8PFTMcaSxtMyQ4/zRpG6ic3fQSDaki7y46lx2jWnLJNn7KyLVp8iBGzg2d8YN9fEIIyHF4NAF+bgxHtwxVCBS8MVIn8w1xqthKQZc2tXpu1Lep3KRsGDR8/SQybqbZ8y9gsrV+msH4t0qaLyrAIKpFqqJNk9i0cZhLKlBHf4dJ0cyBcnr0EywOmUb20AJ16FCxdcJKVOeI9vB6OrmQXG4MdVTtENbjZ/TBA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V9GXZtHk5rYP6uc5coJhwBSh2Gjylh2xGLyFCcVgs58=;
 b=XjR1rrMhoV9dL7rrff/IM8dR1Jr6MLp61Ettu4/a/xlfYDxvTJkS9dr+M7imC339/ciU60oVerVDfezgHqqLw05b3XzZ68s8wE46meC2FQjG5pJ5KpxOkIEUhPA/I1Q2eyrchh2HoVchQHV44hXiTOm0k4aV3Jqcky4MeFfG3kr78C2mQahQ4+YaIAejlc2O8Qs5S4erB7ylvLTGcNPZbC7pinlbdEwpsMrfYmQnFAVP3zujZfVnvlvJ6NQkGrI7Gi3AJI7sfLslojTZ85lRQZ+FZay7dTL1VVEXk+jHelDdaQwciAuoNt/n+E3jBIQ9bvCn2yw1QVniGLGI5IideA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=gmail.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V9GXZtHk5rYP6uc5coJhwBSh2Gjylh2xGLyFCcVgs58=;
 b=mPBigFmmeeQ1nzicSnIm2h5gsicV+ZD8Ncnv3jymIoOAc142q7Ygf9OeV8RHRnq23ZReQauIz10XlztEkdj3cfdSXXLAbLaHS1fQ//kt77Cyc1xqijv3JTfRnrgOsRD5hxxsUPPYTi5kfjAPTtW+C09axbrAHTlghTbcRCiF0VI=
Received: from PA7P264CA0497.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:3da::20)
 by AS8PR08MB6565.eurprd08.prod.outlook.com (2603:10a6:20b:33c::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 11:57:14 +0000
Received: from MI3PEPF00008557.eurprd05.prod.outlook.com
 (2603:10a6:102:3da:cafe::7b) by PA7P264CA0497.outlook.office365.com
 (2603:10a6:102:3da::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:57:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008557.mail.protection.outlook.com (10.167.240.11) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 11:57:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uQswpuYA7HEduKY3PgnXGQkqeehearT/1c+fCOZ4B+iOFPN/nnFSn+8Z0Vxf+vFbTWfSbucZays/d9/4x+IjhAiHmZnxla3QGmnmpaJpGHYh1rtnCrux0DnqUsnSClS/rRA98mzhfgzbmHa8c0o7SovZn8OUAjmgmIdF6LOWFhymNds+CXGv3Cb0Trp+vTH5d8CqZ/nF/ymKWjslgDWMI6TbGcyvN5CxHD9hhLp6ps1jNZeuDMQLR9Vy1s6E1CcbGTWUSIcqpIl/Hid8Ynoc0sqJIEEMWDZefpjxGYkGErocFXz39sDq0FRloVkhICHxn7nawpE8GKR9ezj0PsYSkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V9GXZtHk5rYP6uc5coJhwBSh2Gjylh2xGLyFCcVgs58=;
 b=XlxdvphxpORkKDXa5ppaOIob9ibWqMhEIxq9lDrtP08cgOZMhnqTFECv4kmzYvWujgbuFD1BlIt6WHBDaN5sXm+MiqKjM0CDymWWH5lXivpq9m3BDtvovH+cb5zvtKomjZqb6+FN85GmQwyMVRnCglsPGpM4t6QZZHOfGJxl1AOTsH7YlKbYURCGGwK4O3HSpqreD0ds8xC6lVfjwWdQARUBE8tEh3G7wYojICoFmrNRkC/yZRgB7DYBtN1ACclaZLuWTX4gi8MqdpCPBSfsU/VzsSRyWLRPsJRp0+00KNtnqUiG6N8zUcURAIKjZ+5D4gfPzMuOqH9vWJHqaAQwrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V9GXZtHk5rYP6uc5coJhwBSh2Gjylh2xGLyFCcVgs58=;
 b=mPBigFmmeeQ1nzicSnIm2h5gsicV+ZD8Ncnv3jymIoOAc142q7Ygf9OeV8RHRnq23ZReQauIz10XlztEkdj3cfdSXXLAbLaHS1fQ//kt77Cyc1xqijv3JTfRnrgOsRD5hxxsUPPYTi5kfjAPTtW+C09axbrAHTlghTbcRCiF0VI=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by AM9PR08MB5889.eurprd08.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 11:56:39 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 11:56:39 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "otavio.salvador@gmail.com" <otavio.salvador@gmail.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Khem Raj <raj.khem@gmail.com>
Subject: Re: [OE-core] [PATCH] gcc: Make the arm parsecpu.awk output
 independent of the host awk
Thread-Topic: [OE-core] [PATCH] gcc: Make the arm parsecpu.awk output
 independent of the host awk
Thread-Index: AQHdiXXeSKRwSaAZ+0KmtnihcdG4GbdhKGIA
Date: Thu, 17 Dec 2026 11:56:39 +0000
Message-ID: <D2806897-84E3-41AC-9E4B-7F37C5FF935F@arm.com>
References: <20261211134502.864968-1-otavio@ossystems.tech>
In-Reply-To: <20261211134502.864968-1-otavio@ossystems.tech>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|AM9PR08MB5889:EE_|MI3PEPF00008557:EE_|AS8PR08MB6565:EE_
client-request-id: ce2b771e-f747-4197-9392-b60cea05181c
request-id: 687223a6-bd9e-4468-44e5-08df5c34cf25
X-MS-Office365-Filtering-Correlation-Id: e9eaffa9-401d-4b1c-faee-08df5c34e3cd
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|56012099006|38070700021|18002099003|22082099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: KOJE+RlnsjynA8HkpPXouQ6sSJ3CKi775AD5B/+d86KLwlZPmmHitoQ+hCQmfotkViHTlLNk6PWE7UaLyLOkUYxJUDeZ1t4SsZbItmKwzCfStHBa5ceU4eSECgdQe9sRegUtvdqI07NxJVnomnHU31+c5PzsGQpRAEKw3ZlwGWSqErXzI7K9X52kdWyBWvhtnRTchbd35VeXb7nuV7IXyQ3Oq/z0NXBSbZs7wEGA9SvoWeX7N55gBk9CkX76mqTfvrgU3h2tROt86cz100sE8R8Ao99XZ8tdJrA0eyrrb4AQK+9xLnZT8mg33JCodP2ZVEvA6AsmTJd0cRvfoqt1Tx3Crdnc6eOMGX85WP6abGG6D7BIZiXiblb8+5NXCyLGubavmsow2lql55gPgT5uTdMmN3QfzDGohRwrUtRQVLpMOrLiwnOkqIC1QaOqvXjc3Qo30X3J7X7/5iaa0tC6CGJJAxdBZ3AZiJR9uXxmWCCHsSTDyXoxa+niA2nN2bk2HyIrFIxiYS7OxoCIkFAi/snLlAQay1QHFbqgkgzgTzTTHc7HaAaOAJaXXST291luMiC/BLUMEUZTF0TkHovKWHrL5fF7PrA5lVNUlZKCXF4B/Bojb3OeUKcDfau5cixWOij7mek1ahOSexJPO0+U46CSmmmlAeLawYPa9n6RYuJM43XPX+7dDeVUfONMR5/p6ulAix7pVzgQisAAealxzQSQg3BUI6bJYWxpCefX4Pg=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(38070700021)(18002099003)(22082099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-ID: <3073FEF4302E8E4FA4C42DFEF3D1EDB6@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ZUVCJWmkx13WkgsvzSKt2+LAJuAg43GkpVi4fr4TrVyEMO3U6yDpt2z1hmmjyMMDQPsRyNNXKoLtqdzuPFyWSTxwAgrA8YDWUZOED090oXhvhtYtdOwliBaWrPzZV+7peLSPyGr5hRgTzMd5WiJ9iYZ4ac2z0Nq93GCPFyfe01RTNFdEWX0WwKhkm8voi2HyE/6xhqH7Ou3TNz11zmbAxgJoQRR6FCcdPyaL9aFJP+7/tdt78lEvVfJ8ADi7g6dMY2ybBzxEEVzKtesCWy2dev41n6W4SuOtAidiQKMCrMZfWldeebBHlgdrJat16ryEcZ9byadlD/yjvZzxoRS22w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR08MB5889
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008557.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 687223a6-bd9e-4468-44e5-08df5c34cf25
X-Microsoft-Antispam: BCL:0;ARA:13230040|35042699022|82310400026|14060799003|23010399003|1800799024|376014|36860700016|261022105027099003|11063799006|261026140227099003|261026121527099003|22082099003|18002099003|261028144727099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: ld8ekWLIoIImel7tvA9jyqwyoho9iDeFrfvDSSOteUuHfjk55101S67kBPF/L//l/qNcfI2ZINlAoyyXAjxOjJDSrsneFm2c1iA0LGVdKmZC45Ru9SOFVxj79jxpsU+hEZ8OmAbfNC7GgfFh7vrW2pYrY2lF6+59o9LGL+72FKJ77OfniE7oytPRPM+GibaCgV8AosF524Fkr25Tot0q47kf7YgxntHtLYlrav8d/I9lva/7+MQAG+FG7BXJ6C4Lt7YZcqMSHRxXhkTkAM0/e+bS3WoJjVJJNF9xlEsy4Y7PEd8mWNTMZQCsjP26bQEyB2YHLMWmvpUSksUAR9TGyL+PEws7ihn6mRFeUUVzg36+ZkSE5Ww5sKwbaAKKE+teD0vLlDycpVDlRxAuo8DwQ0Va+oo6gutUlHJv4AqxawkKcaO9ArxdwgpRMSJXF5EizMadoAKiZMlE/dxkzcFm/biL/pxSM5gNTkzINTC3wWoh6PzTW8uWjsfW0UAcCit9aXhm+gpBPX3OW4eVJrOEULowSG+Zdzo+mjOCc4M08tYpwkAJdlmWhdbsXf9JBulXeXbHhX0vAwYhj0okNGrEjeKFD5yCOeoh28AyUP01d5TjMOvszNaEp9rvqifnDvOW7ZxEZrJ6pszLIbUJIKW9Z5esqHLErJBHAOWyvmoSu5d2Rbcd/3R16L0nvMipW1tOhCYj1vDTXhEOOAck3qD9eQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(35042699022)(82310400026)(14060799003)(23010399003)(1800799024)(376014)(36860700016)(261022105027099003)(11063799006)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hfPVf9k7S0yKXM62BoBUlYGn518tJmLILdFxAcKUNK3eI56bgXtVu8CDAxWjPEmrDnUP22nWhKFZENx4kG0pM9wsiMfvyigTxRoN7BtXCSRcZUtmozC1KWpASfbkG8vnzhVwADkHs4RXjjRdoTnBNO79frZmfICuB+qdB3j8lNVThFxBN9xjaHbtXhctFwvSo58h4ilQ+jq6dfrCMvU3Taicf7qN04KFqDpOvsqhQw5TaKjxKQmfOJq+gEVDGclEjRdkpVRFlrsNAfsY9LgTSCKTuEsA1XfGblNrXle6dg763mTNyzvxCdlhP6x6VmPo2o4lSjl7PyiPqZvlN5sepPgPEuv1cYfnsEvzcFNsewUkjW0wCyo+Eu81YFmqrqdFSHx570TCRNQ3FS/swBBrrOnNCGl83refpSc8QsAeJkObf2D9JaJqoDYTjVFhJg6L
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:57:13.8124
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e9eaffa9-401d-4b1c-faee-08df5c34e3cd
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008557.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB6565
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 11:57:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253187

T24gMTEgRGVjIDIwMjYsIGF0IDEzOjQ1LCBPdGF2aW8gU2FsdmFkb3IgdmlhIG9wZW5lbWJlZGRl
ZC1jb3JlIDxvdGF2aW8uc2FsdmFkb3I9Z21haWwuY29tQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+
IHdyb3RlOg0KPiANCj4gK1Vwc3RyZWFtLVN0YXR1czogUGVuZGluZw0KDQpUaGlzIHNob3VsZCBi
ZSBzdWJtaXR0ZWQgdXBzdHJlYW0sIHJpZ2h0PyAgQW55IHJlYXNvbiB3aHkgdGhpcyBoYXNu4oCZ
dCBoYXBwZW5lZD8NCg0KUm9zcw==

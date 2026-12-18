Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.57])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1750.1797555747561217922
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 17:02:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=ogT/Pubj;
 spf=pass (domain: axis.com, ip: 40.107.130.57, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R2Ja754tkIacOju7VIUMLWaPVnOQb0XHmHnemcVy1+GmTKJjGdHQDP5bJZS/UHrpfbvOMmIPjjAY4tlWkQ/7w/Kcgb2NVvk5zgfXquCJ3Vqa19dsL/qTaTjnCGSLNPMe9Qt/L/Zr0egJ/QxicVNIOAF8MRCFQor1MgmrLz1UXSpFLspWySypf09ZC+mb4X2LPZ9IRb2d/0EBXfLB2R0UviJv+1Un7tD1TTLO5J/b04jEVlz7EN4zu5Dbr5DDKSxgWKM7Y1t3s7b/3od+KX+zq9H1PuF0OhagTfsbRg7NbQ3KF8S9TeuMh1B4Hhb0Y+b9Zyk3E+EHdKdHeMj1I8Li+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gXuJD7nrAGQ9239UFtJPcRJMnMiY5vKKc4UNlANKO/E=;
 b=D5u0gTYGN3McZSGyVymxk2NGaCHf8i9BubQH8r9QXesk5nt5kIKQU2D/ohsoKTJMr//XJV+pwlotpBAuPHHAB7XMwWT0nDMBiyqIfbJQLwfu4kHgpUIxIGRUQLSG2dmt3kc8tAdTlmQgGZ8l4+o0KuRfI8gK/kcj8eZC53m/M+kjL67I4YKyI2D0DOLNWLImwhz+Tfd4Dvi2XbTBodF8mMlBDAiiktGzR+QGpeI6JQc1ljf5plcYFsLvgQ8zwzQoQCMRBy0Dra8q0JjC5SRqT97VPPtptJNOmC2W53Cc8iaFVaK4vDktR7rInpoatqamtEdfJnZv/s1vYQvkZLIkew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gXuJD7nrAGQ9239UFtJPcRJMnMiY5vKKc4UNlANKO/E=;
 b=ogT/PubjuTyekgzCMjT/YwvZLOevoYO/JPwyX988iDjH3ya8GNFH2jxgCLt6x2gaGcdcLppQZd3SorV8a7gXlp1AFss3AlMFNbdrxx9dEzXT91J2l3FpUqIUrQQ9pEwEzDgQ9Jm43Qmyy9Eb2rwmCOUyuCrFb72LZwSG5wtxMiQ=
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com (2603:10a6:10:4a8::17)
 by AM9PR02MB6595.eurprd02.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 01:02:23 +0000
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd]) by DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 01:02:21 +0000
From: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
To: "OE Core (openembedded-core@lists.openembedded.org)"
	<openembedded-core@lists.openembedded.org>
Subject: Adding ssh and other fetcher applications to RECIPE_HOSTTOOLS does
 not work as intended
Thread-Topic: Adding ssh and other fetcher applications to RECIPE_HOSTTOOLS
 does not work as intended
Thread-Index: Ad2Oh7s80PkjPKGWTv67sr2aec+89A==
Date: Fri, 18 Dec 2026 01:02:21 +0000
Message-ID: <DB5PR02MB10213FE66B49976A4719C744EEF5C2@DB5PR02MB10213.eurprd02.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-traffictypediagnostic: DB5PR02MB10213:EE_|AM9PR02MB6595:EE_
x-ms-publictraffictype: Email
client-request-id: 7f925f30-c7f1-43fd-b653-28da424ef549
request-id: ca57ef79-f1d1-4dbc-75fd-08df5ca29203
x-ms-office365-filtering-correlation-id: ca57ef79-f1d1-4dbc-75fd-08df5ca29203
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|6133799003|261009223027099003|3023799007|38070700021|18002099003|261022105027099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info: bZrPvT2csS+5bQF7s2SUuNFmA13t4KkMFQj5POYxahXD+GDK2IUwGGNhp3ua7PDxqt635cr1zSNA40fWhwurhsrbLYixTmqHs/kqw9MhQoanHwGJvJwPFR4neQmkMKuGCzApqlCKTj8qgXxGkNOaNhZZ4HFdmOdM4SYzMWaoQYFN8mQelGuYWvv7avpinQLFsrFBOsgxxESyFo0K7rIq4gWAL2aTqxDVhiY1jWmo1Qqiqimwqujvv3EmEKlD4OpJlujUN6IZucnwvW6enVG0ar/ZQq9u9DflHesVjHYP0ZmGqyUoIX2I380hg34a+oJeeamZ5cu8gCxTpZbc/f2yh1KbDuNNJ+EV8bcA3OV8JXCVqrITvw5GaoRXKEqIJiyRunK7zjFLFba5w8ZQU1d4uRA5zBjpt6nNxnP0Oya5fCsgkuV+sQqIbF3DKMjrhFXcf+ksuR7+E9BzqE/5dR7v1uWUu1AtVrzjsIszSHeLAsrAdj6VTzrsNFouQwAkUkqflBS9Dtv29aK2uEpzxDZlSkjeR5IBRFzV1wrrSgZiQH8xpIl5rwkaNGPkXDtIkArCjjsxhKzh2EsdEE/WWfGCiFskNsvVszoaJ1OkaGGI+PoodIdII5uAU5st2ywjpmneAcoKefwHWwAPn0GDMqYlGjoJczOZETIDzBD953yDP6fWArGqeTVevb/0csN8seeI3sKqGRSHVWXhipS1IrLFK4DAj823rJVsYWN/Ah1baZQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(6133799003)(261009223027099003)(3023799007)(38070700021)(18002099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?o8LgFKdeJY43JVxbcNYB2TGc4HgZKX/BjwiObp3U1GVSGbS2LyAjfu/Qr9C1?=
 =?us-ascii?Q?H6y4TETe+gotxS0u/V6zyYf5qddSzNbu3jd+vq8P0BoiXrxpWw60y/wWKId7?=
 =?us-ascii?Q?zrR35iMw0+dmifoitZZSKuWCtMy7HXsSpuLmbwmSwD5ctOPUKKPeVUth5lri?=
 =?us-ascii?Q?JbHJhAiHzG5Qlan7ozPApCHaRVfyKNNVmFOwo5yLVd24SGTtzOlc/fgzPUWE?=
 =?us-ascii?Q?lC1XOH/gjYdPvWBYAX+/znIgF6HOFm8hf1ma5X+UU5H4Xci7wHH+WJcTIX0X?=
 =?us-ascii?Q?NR57Lp/u2biMcdAVTzA4j+uTB4mNnY3bFApyPKg0ZhJjQIFnztPEjoEzzBz0?=
 =?us-ascii?Q?ObfUDTXtvl5vn8Ca/yN8Fxv7aJJUYHhQ7zlI5TEzMoys515YSD0gxh/fpXBp?=
 =?us-ascii?Q?Vk/hje9m1fpO2yLj+kaaHGoWVAaW9j8pKyMRLNaaMlsbe46H8Y+8YeZPqM4z?=
 =?us-ascii?Q?4rTx6mGsa8JC0XT29OegiSrQudWPIBp5RGgzPYgobuDu2erPQNaWZ7TNuK5P?=
 =?us-ascii?Q?yeOP7FiVATjsiod6QDu+73TLdsC5NtYmKPaLTDZPskHO0rvmapIsWMuF4Cna?=
 =?us-ascii?Q?sfHeRbM1xMVOgugNKTqpgmU0nBP5CdHF5w7DzNmXDXVSvtuIWB1GBvB+8QQc?=
 =?us-ascii?Q?iRKNqjRp/A8mjRyZHAvThMj81T3kYfa3ifneuQnhX+2j9x2IyxJlv/KZVhww?=
 =?us-ascii?Q?5Tp08lQyD390mJpIFylGpHIQyYbNJuAoUDZNpVI9eQpCgajo52zEwTThbNS+?=
 =?us-ascii?Q?CbUZK38OvuYfpXze7nnO19ZeeWa1lMLlUQT4FuUppPE1OZlQyvb4WB+RBFOd?=
 =?us-ascii?Q?MnFFPE7jI6w0+VxmNbEZsvfXJMeVQQEKC5hD/CoTtMOUC2czhqxqUgVvItnI?=
 =?us-ascii?Q?muAw98+3r7157JuYhpS6NczvlxI6plY6QZam/0DPUhOQUfTVJo7DqeilIGCH?=
 =?us-ascii?Q?x6PHDiS8IQ2ipWpG3TB6bMoPKnxCVGoLzcWvvsxdNU+QRlzQ1RFyDKfSbl1S?=
 =?us-ascii?Q?F4gtQw+wCKY0y9rm14TggYEHr51O3uG/kt5XxmCl2DHwE79rzsS4ZWdgsKvy?=
 =?us-ascii?Q?GGXYMOluzMFXBZoVflpQWreVEPGf7S/cMkVVRePkUCKckIz606LefddXPzFr?=
 =?us-ascii?Q?tMYX3OcAB9bV8ubIe+3Yq3vQioqIiS68Fp2b+MUHyZQUE7yFPqaMBCMDZmlT?=
 =?us-ascii?Q?VzVLsrr/HjxI750lplQkHeY7VTFtc4EMaQqd3Uveo1ffIXV/W+mb5sF6bgHb?=
 =?us-ascii?Q?t7OFcO0D7kfvf9s+qNTHGIYhifd3+eaYqi9z355vaFmlyPp47vo3hNc2FEL6?=
 =?us-ascii?Q?xU1zBEV7dgVw3lD3qFCBl+wGenW3SyumRLtryM8n98/cXcjmJO5uH5SSoGDT?=
 =?us-ascii?Q?6C3td146qDhx6kG+vUTs6HkZRWcOnOiLWADBwCnBjl/U9mDlHONgsfvRDRec?=
 =?us-ascii?Q?ZR8z9tcxR+4QqgacJXfYFdNCwqxJwSlV9D3yT7Ol5MmntjIQCh8TIMaaM8q4?=
 =?us-ascii?Q?JTXXfCvBeZCvFog4y96AR3wo67opydg43liGrljhyY/z1RPqp+rAtwVGC8bq?=
 =?us-ascii?Q?AYftQ0597ElG9H+jxlBZZvCeojWMB25flMtTzu2rW1tNjKxBM0dqewao68+l?=
 =?us-ascii?Q?aSzcL5sUwb9wb/gwR5347S+eEOL+ToH05AbBRSm5KCtxfKkoACGlkRSeCGfE?=
 =?us-ascii?Q?bOeTfrJ8UENtEgA0cEl16VBaAWY=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB5PR02MB10213.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca57ef79-f1d1-4dbc-75fd-08df5ca29203
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 01:02:21.3698
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Kg1G3fOEqe4EuO7ggerL/31yDLbEnIEB43UD3SPgDUtf/A1pTGhhTtUrkirYsveF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR02MB6595
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 01:02:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253244

In a new build directory, I get errors like this during recipe parsing=20
for all recipes that use ssh to fetch from Git:

  WARNING: .../recipes-devtools/hello/hello_0.3.6.bb: Exception during=20
    build_dependencies for fetcher_hashes_dummyfunc:=20
    ExpansionError('fetcher_hashes_dummyfunc[vardepvalue]',=20
    '${@bb.fetch.get_hashvalue(d)}', FetchError("Fetch command ['git',=20
    '-c', 'gc.autoDetach=3Dfalse', '-c', 'core.pager=3Dcat', '-c',=20
    'safe.bareRepository=3Dall', '-c', 'clone.defaultRemoteName=3Dorigin',=
=20
    'ls-remote', 'ssh://git.example.com/apps/examples/hello.git'] failed=20
    with exit code 128, output:\nerror: cannot run ssh: No such file or=20
    directory\nfatal: unable to fork\n", None))
  WARNING: .../recipes-devtools/hello/hello_0.3.6.bb: Error during=20
    finalise of .../recipes-devtools/hello/hello_0.3.6.bb
  ERROR: ExpansionError during parsing=20
    .../recipes-devtools/hello/hello_0.3.6.bb
  bb.data_smart.ExpansionError: Failure expanding variable=20
    fetcher_hashes_dummyfunc[vardepvalue], expression was=20
    ${@bb.fetch.get_hashvalue(d)} which triggered exception FetchError:=20
    Fetcher failure: Fetch command ['git', '-c', 'gc.autoDetach=3Dfalse',=20
    '-c', 'core.pager=3Dcat', '-c', 'safe.bareRepository=3Dall', '-c',=20
    'clone.defaultRemoteName=3Dorigin', 'ls-remote',=20
    'ssh://git.example.com/apps/examples/hello.git'] failed with exit=20
    code 128, output:
  error: cannot run ssh: No such file or directory
  fatal: unable to fork

  The variable dependency chain for the failure is:=20
    fetcher_hashes_dummyfunc[vardepvalue]

  ERROR: Parsing halted due to errors, see error messages above

The problem is that when bb.fetch.get_hashvalue() is called, the=20
recipe hosttools directories have not been setup yet.

//Peter


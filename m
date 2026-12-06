Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.18])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4126.1796594229236175316
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 13:57:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=ZvITECmB;
 spf=pass (domain: siemens.com, ip: 40.107.162.18, mailfrom: adrian.freihofer@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pCMooq57eWcYSD1Fg/V/3UNs7mXx/iKMeU9UohJU2mxQj/+0LrE8adLUA9qcZxwl8/couO62jngdcb1NC+pW24nwkG1lX9fmgd7NxE8WRM1IUEJOiZ5JaDEYpwk6b5hfe31VpIVPG05Edh0wOfttB0difRhh8HYDNquXSIaUQ63fT39Lc60dR5U/0a9ol1Hw6eGQSImeeJ8WWuYLiiars9ba8/6PdcjjGZg2pNBFqR+Ishx+psOmeQ+IwMUtTzOFkHYzMy+ZfnZFZSkMwJfiOKcTmr4gsekhReMZ1U+LXSAG75zOjm5H/bmrL7OqdLlu9ScmcFsfMp0GQ0lQFVGwow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cl/nJHWU3xXJuJzry0QPBFH1s60pcOuqPgRYJMQ2tWs=;
 b=XnKThoNZu7Vfe6hbmWG8JeZfGoCENtPy9D0Uav7ZAm14W1KRe/fCHJPNDE3hmO6UmoesSmgwYaShsfO7J0CfKo1saFIyg+KTnbEiLEFTucpMWXQ5df6PUjQn1Kug80KFMN0lau+q+LSTfUh8VocHT2GMQxL3vwIdRPK9yv6fRi94XA0ESwfEPZkxXlEnTf0ptb6xYAwoLgyZ7EAWc86n0rAKodMT1Zv3jXGwe6W4NJwogex6NlzOyE75FCt2jU04+0d3PGEVvw4UPUd+/ZfiIfkTdQ3dKYe2q6B6yOpSK6HEJryQTzZkwRnJnOy+PR/eGrYtf5lPpDyjm/oWTDIa6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cl/nJHWU3xXJuJzry0QPBFH1s60pcOuqPgRYJMQ2tWs=;
 b=ZvITECmBhw5qnMMzdV3LEQmpgix0ClmS7DcQe0saLhzet/lCs7mY4rTS/gJN/MkqbNZ/lXmdQtEUHG7wijHXXy6YGrFUaH+2AfItn9AXKi0D3L3RHWC4axbrf4AvL8YKfDrJhELuUfZFeEa6Zc228xiDq4DeYHAbnIaM75LK3ZP/yd1VUY/nfNPgABNGcyizk9+snvGBh6XRFG1bBMtDoROlBdE0IphAxHLGhOA1vr3C5iEtAWtVDqbZFItbY8Zv7OEsfRH26kZ+qWSkInlwPXypZ1fM4hXmtWQhDIn5aBDwi0DNT067iiNC+1o7qQxT2B/Efz80zQyk9X6tktdj4g==
Received: from AM7PR10MB3745.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:14e::19)
 by GV2PR10MB6407.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:bd::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 6 Dec 2026
 21:57:00 +0000
Received: from AM7PR10MB3745.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7576:68aa:ea32:323f]) by AM7PR10MB3745.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7576:68aa:ea32:323f%5]) with mapi id 15.21.0709.005; Sun, 6 Dec 2026
 21:57:00 +0000
From: "Freihofer, Adrian" <adrian.freihofer@siemens.com>
To: "bruce.ashfield@gmail.com" <bruce.ashfield@gmail.com>, Richard Purdie
	<richard.purdie@linuxfoundation.org>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][RFC PATCH 0/8] enhance kernel -devsrc output options
Thread-Topic: [OE-core][RFC PATCH 0/8] enhance kernel -devsrc output options
Thread-Index: AQHdbhTWXEsM7ASrUk+/aJTNteYOardQu55h
Date: Sun, 6 Dec 2026 21:57:00 +0000
Message-ID: <AM7PR10MB37457D60660D24640952648F8E482@AM7PR10MB3745.EURPRD10.PROD.OUTLOOK.COM>
References: <20261106173235.4155305-1-bruce.ashfield@gmail.com>
In-Reply-To: <20261106173235.4155305-1-bruce.ashfield@gmail.com>
Accept-Language: en-US, de-CH
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=True;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-06T21:57:00.366Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=C1
 -
 Restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=1;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM7PR10MB3745:EE_|GV2PR10MB6407:EE_
x-ms-office365-filtering-correlation-id: a879a5b5-1543-49c1-a588-08df53e3db14
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|10070799003|23010399003|366016|39142699007|31052699007|1800799024|376014|5023799004|11063799006|6133799003|22082099003|18002099003|3023799007|8096899003|10067099003|55112099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261021123027099003|261022115727099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: IQpUkbzD64rWc/eViAJLITfBDlmO/WCdZdznMZSB2O/9PzohowDLjL9lbFWvCWBjBCDZoIrtHMTBwGWJmG4/z5RHeUKf4Uzm35zzla0b4nvCPPmQicaaV8eGNdWJYI7VU5K1fABTa7tjZajKwrtdWDd1C2F/tPJeaqmUKyPws+4bjfrK7kvPl8O627ltoL1Mu/AxJzBcXHoSFhn9LNYgeo6Vd1ImeopkOlM9LWl4ida6ug7NQI7C3AVpyjnyqpXbNaVjJWNUCmTV10UHmtlRrv1w03GXNeQw0fBEDLQsWIraSeIxov2hK51+GjE65D8p7kQKDJEUOuILZKeXb3lJpW/Dk/tboAg0/WSjiXkCvNfUx+941G1RC0hu/OUjp/EfEzEVrAONUY+oogLjmYjAUDnSx57s+KeN1rlG2VJ/BLlQ5VxXx4szQWplsymIoXlGuPg/eyxeWgDXk0ZwtjHhks/jPnQY6AhOoz/CmGDZ7O+zrhxfFhJn7y2EefBk3Y2m/2eIw3rYCCorrXgEiaCkyeIeoixTEqmVZnA4glI0tYmGTzb/WH6HH6tkhWLeTYN1WMbuSeRTESBXsFoL0W5T1A/FbAOFqAIXXmsd4S7hBm7OkmtpyTGFcIFKoG5PaamNvc5kxKbp79kBgLJ42BGhw3iiHk9v7HiyzPf/dOgACQcPNzg9ROVe2LMuOevtzsTHpWfI54zvZ94KkD6S/KkA3O1SyaPLAtrKDzD6P1iZqmI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7PR10MB3745.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(39142699007)(31052699007)(1800799024)(376014)(5023799004)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(8096899003)(10067099003)(55112099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022115727099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?68gLcfQwXxFP6wflY1b5MFs33cjaGJ6e/9srxFBaOAeItOhLUD1j8NJhan?=
 =?iso-8859-1?Q?5QFC0tVrhJzpLy5HFBw8Xju302leh9PxAW1ziD5kl6nLIUIVTOaZawuVKS?=
 =?iso-8859-1?Q?ecaegdzBUcz8mSfVu8yHVw25o0TUVwVPeQZXkkoM8eqzJzK/ZyOLYcrIHV?=
 =?iso-8859-1?Q?Q22q30HeDSj4cHsAw5aIwqIN+syjMlFlkgs5fHxZfV9cprkHjH6ZtVBNAz?=
 =?iso-8859-1?Q?d8YgwHVeOBDiNbbXmXTU0pBeDaqVYqRQuxsvAgPP7EDrsJW16JYCCAK1ao?=
 =?iso-8859-1?Q?6ImXGg9iYlfFTqw3iSkhKNPqTHzQK06xHvnKbincCM942XEE68zW+62wEK?=
 =?iso-8859-1?Q?CSBwG41gah9exa6eU+h15v+/sZLyH9PNAFA7lcSbTOWF9pb/UefDaMeal6?=
 =?iso-8859-1?Q?LgfKLwAyNRx3i8X6Vd9gFpYRlJpMWbGJ/UWFr7thMlvoXcJzsMOPhwsnT0?=
 =?iso-8859-1?Q?4QBxlkXyPsMuV15AWJT+XyR8WeZ+/WO1WEJIVfc/E3wiUwSweut9IlQGWp?=
 =?iso-8859-1?Q?FRure75jj3xSnMurLhbKrYIoEsVgJcz3lzVv+vBPZbyoR2G7vawm8TWiZf?=
 =?iso-8859-1?Q?7dZkD4zBn0Y31xSWmlhG+WE1dbGoAQnCQxDVX87hzP53hCz+3zq2heIRTf?=
 =?iso-8859-1?Q?LtyBXpO8pdMi2MP6DWxTnCFo1fNY/YOMOsOEt3/LJgjjVqNDtnUJePXL04?=
 =?iso-8859-1?Q?Ug5+Bt/5+cp9n3wKyu03OK+FUnbXPDl7eI4mvCwBhZx+pnAeUPFAzi8vsR?=
 =?iso-8859-1?Q?bBi7VvvSN/YW7L4rOAvYiZrgi9S0sMNATNt6T941ELIe5KlviT7BSOjc9o?=
 =?iso-8859-1?Q?Va+gpD6SsJyRYy3LQ0Lxvf4iBG4ArAp5xYg+hrBy4jWaE7DQAVx/ZNySmv?=
 =?iso-8859-1?Q?iH6N+euHHH/0hIik18MXkoKe/w3stTCsWQeqahuippZpr+hzxXfQs9uHr7?=
 =?iso-8859-1?Q?LlA7uNU+MNpHusTuMUi8A6I+odwIyw0cZMEk7utyoHmA2+sKCESUvWMexB?=
 =?iso-8859-1?Q?No/95Zuh48PzuBb3Dqtxc10hzine/Hd5cqn0sKnB/5YfJq6fz/rqGlllqP?=
 =?iso-8859-1?Q?b7404scDVR5d0042HJ3xwRTF3vdCKdAC8iUw6UlvM00KCzgdLAKTI2iYFX?=
 =?iso-8859-1?Q?Ym33f68S733rvpxhp4CNf1cBIvcn0/ahZ/ijX9RFh3ciH7QUAL9VprAVL/?=
 =?iso-8859-1?Q?Cf/1KQdDrhpaa7NX9esTtDqxJMQnMY1nbz6T5zD0YiHD4dfMRwsYeI3ok3?=
 =?iso-8859-1?Q?ZK7vrAYjMqaSd+U4E9kuAODPR3xgvyB0twnBfEsFKbwAozBFE97y80kvnk?=
 =?iso-8859-1?Q?xBtY7G6pd3yc6MZ/Qb9vWzAiEbBPXPjmsQVE5ZmXBe3f27KOKsPDuQ08jI?=
 =?iso-8859-1?Q?ymSMmmFkz94dJs5PDJR7JYjBv162+ibztg2JkfnNEvjukmEbmpaZNYIXFm?=
 =?iso-8859-1?Q?jWUTGvEvpBGerKb1zKAnnATs3XDby6sn+aa5/btspsuXRANHPbvHqKb+lQ?=
 =?iso-8859-1?Q?0DjAt2nrX4Q3kGC/YPR9Q15aCK8CBehxzrf9tdgi6pOyXMhMjdTD1xKjkk?=
 =?iso-8859-1?Q?Rs+uLoZETziL+sI+5K3/v3SphhvApDxvmXzpT4AjqCBsDGjEp2YkGxUOx5?=
 =?iso-8859-1?Q?f0+/Di8vXd4srhbs03eKPtpARczDscIWWfE4TWXVRwBLihqoRVnGJmdIGM?=
 =?iso-8859-1?Q?9mYUoIe1Cwv+PtsxjBZUQVlwPPQFWuK7nEUhfjGjinVEX8WqMHO0Hy+pgG?=
 =?iso-8859-1?Q?2cUgYDJucZxU96wWCpECX07F+xkSn/dBaeSvmttXQQ0RtAPFeWZJxP06Qn?=
 =?iso-8859-1?Q?A7cgf+cy0TKsye8ln5Kl6fit4E0eum4huIta+Rccr3zJ5r+psX0SdENILo?=
 =?iso-8859-1?Q?zw?=
x-ms-exchange-antispam-messagedata-1: s+0UnqU8Xgg//A==
Content-Type: multipart/alternative;
	boundary="_000_AM7PR10MB37457D60660D24640952648F8E482AM7PR10MB3745EURP_"
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR10MB3745.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a879a5b5-1543-49c1-a588-08df53e3db14
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 21:57:00.7829
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zItR2idoR9Sn3gae3ElLlPcW552gxneHTETdq8pxUwsGdPC3Qjo2YOBOea6P+uzt/gOM2zYFCpBE52jooiZ9AFu/ORQVDHTkqo7vrEWAgwI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6407
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 21:57:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252141

--_000_AM7PR10MB37457D60660D24640952648F8E482AM7PR10MB3745EURP_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Bruce

Thank you for working on this issue!

I could successfully test these patches with the Lauterbach Debugger.
I think this looks much better than my series.

Regards,
Adrian



________________________________
From: bruce.ashfield@gmail.com <bruce.ashfield@gmail.com>
Sent: Friday, November 6, 2026 18:32
To: Richard Purdie <richard.purdie@linuxfoundation.org>; Freihofer, Adrian =
(SI B PRO TI EAC CCP) <adrian.freihofer@siemens.com>
Cc: openembedded-core@lists.openembedded.org <openembedded-core@lists.opene=
mbedded.org>
Subject: [OE-core][RFC PATCH 0/8] enhance kernel -devsrc output options

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Hi all,

This RFC follows on from the "Fix kernel complementary package
installation" thread with Adrian, and covers the use cases listed there:
debugging a kernel built for a specific MACHINE, from a debug rootfs on
the host (TRACE32 and similar), or on the target.

kernel-devsrc today is what is needed to build out of tree modules on
the target ('make scripts prepare'): headers, Kconfig/Makefiles and
scripts. It has almost no .c files, and installing it pulls in the build
tools (bc, bison, flex, gcc-plugins, openssl-dev, ...), which aren't
wanted in a rootfs-dbg.

Adding another source package just means more maintenance and
complexity.  We can keep the tightly curated kernel-devsrc as the
deafult, and add to it via packageconfigs. kernel-devsrc stays one
package and one tree at /usr/src/kernel, where the debug info points,
and PACKAGECONFIG chooses what goes in it:

  build:   what kernel-devsrc is today, with its RDEPENDS. The default,
           so nothing changes for existing users.
  source:  a curated spine (core directories plus the machine's arch),
           and the rest of the files the kernel build read, from a
           manifest of kbuild's .cmd files that kernel.bbclass now
           stages. No RDEPENDS.
  full:    the whole tree.
  tarball: the whole tree as a tarball, to unpack elsewhere.

They can be combined: "source build" gives both the source and what is
needed to build modules on target. With 'build' and the whole tree, the
tools to build the kernel itself are added to the RDEPENDS.

The package can optionally be versioned (kernel-devsrc-<release>, with
kernel-devsrc holding just the /usr/src/kernel link), so the source of
more than one kernel can be installed side by side.

The patches:

  1:   maps the kernel's build directory to KERNEL_SRC_PATH, so all of
       the kernel's debug source paths are under /usr/src/kernel.
  2:   stages the manifest of the source files the build read.
  3-6: the kernel-devsrc levels, versioning, and a check that at least
       one level is set.
  7-8: two general oe-core fixes, for issues I noticed in the debug
       rootfs while working on this support. They aren't kernel
       specific and don't depend on the rest of the series:
       postinsts of debug only packages being registered against the
       image, and IMAGE_INSTALL_DEBUGFS packages with broken
       dependencies being silently skipped.

With:

  PACKAGECONFIG:pn-kernel-devsrc =3D "source"
  IMAGE_INSTALL_DEBUGFS =3D "kernel-dbg kernel-vmlinux kernel-devsrc"

on qemux86-64 (7.2.13), rootfs-dbg gets the symbols and 254MB of source
at /usr/src/kernel, and no build tools. All 9016 source files named in
the kernel's debug info are there. The only ones missing are the 592
generated files from the build directory. The full tree is 1.5GB.

One thing to know: if the image itself already installs kernel-devsrc,
IMAGE_INSTALL_DEBUGFS won't put it in rootfs-dbg. rootfs-dbg starts from
the image's package database, so it is seen as already installed, and
only the debug files are copied over. That's how the debug rootfs works
in general, but it will need documenting.

Tested on qemux86-64 (7.2.13), core-image-minimal:

  build (default): same content and RDEPENDS as before.
  source build:    the build content plus the source.
  build full:      the image builds, and on target both
                   'make scripts prepare' and a full kernel build work
                   from /usr/src/kernel.
  build tarball:   the tarball unpacks on target, 94915 files.
  source:          in rootfs-dbg via IMAGE_INSTALL_DEBUGFS, as above,
                   with no build tools in either rootfs.
  versioned:       kernel-devsrc-<release> holds the tree, and
                   kernel-devsrc only the /usr/src/kernel link.
  no level set:    the recipe is skipped with an error.

kernel-devsrc package sizes, same build (installed size, and the rpm):

  level             files  installed     rpm  RDEPENDS
  build (default)   13623      79 MB   20 MB  module build tools
  source            17590     254 MB   61 MB  none
  source build      24022     283 MB   69 MB  module build tools
  full              94915    1618 MB  251 MB  none
  build full        94935    1630 MB  253 MB  + kernel build tools
  build tarball     13623     278 MB  217 MB  + kernel build tools,
                  + tarball  (199 MB)           bzip2
  versioned source  17590     254 MB   61 MB  none
                  (kernel-devsrc itself is just the 43 byte link)

'build' has the same files and size (79302094 bytes) as kernel-devsrc
before the series.

Bruce

openembedded-core (8):
  kernel.bbclass: map the kernel build directory to KERNEL_SRC_PATH
  kernel.bbclass: stage a manifest of the source files the build read
  kernel-devsrc: add build and source PACKAGECONFIG levels
  kernel-devsrc: add full and tarball PACKAGECONFIG levels
  kernel-devsrc: optionally version the package
  kernel-devsrc: skip the recipe if no PACKAGECONFIG level is set
  rootfs: don't carry debug rootfs postinst registrations into the image
  rootfs: fail if an IMAGE_INSTALL_DEBUGFS package can't be installed

 openembedded-core:
 meta/classes-recipe/kernel.bbclass         |  47 +++++++
 meta/lib/oe/rootfs.py                      |  19 ++-
 meta/recipes-kernel/linux/kernel-devsrc.bb | 195 ++++++++++++++++++++++++-=
----
 3 files changed, 231 insertions(+), 30 deletions(-)

--
2.43.0

--_000_AM7PR10MB37457D60660D24640952648F8E482AM7PR10MB3745EURP_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
Hi Bruce</div>
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
Thank you for working on this issue!</div>
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
I could successfully test these patches with the Lauterbach Debugger.</div>
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
I think this looks much better than my series.</div>
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
Regards,</div>
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
Adrian</div>
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Arial, Helvetica, sans-=
serif; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Arial, Helvetica, sans-serif; font-size: 10pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div id=3D"divRplyFwdMsg">
<div style=3D"direction: ltr; font-family: Calibri, sans-serif; font-size: =
11pt; color: rgb(0, 0, 0);">
<b>From:</b> bruce.ashfield@gmail.com &lt;bruce.ashfield@gmail.com&gt;<br>
<b>Sent:</b> Friday, November 6, 2026 18:32<br>
<b>To:</b> Richard Purdie &lt;richard.purdie@linuxfoundation.org&gt;; Freih=
ofer, Adrian (SI B PRO TI EAC CCP) &lt;adrian.freihofer@siemens.com&gt;<br>
<b>Cc:</b> openembedded-core@lists.openembedded.org &lt;openembedded-core@l=
ists.openembedded.org&gt;<br>
<b>Subject:</b> [OE-core][RFC PATCH 0/8] enhance kernel -devsrc output opti=
ons</div>
<div style=3D"direction: ltr;">&nbsp;</div>
</div>
<div style=3D"font-size: 11pt;">From: Bruce Ashfield &lt;bruce.ashfield@gma=
il.com&gt;<br>
<br>
Hi all,<br>
<br>
This RFC follows on from the &quot;Fix kernel complementary package<br>
installation&quot; thread with Adrian, and covers the use cases listed ther=
e:<br>
debugging a kernel built for a specific MACHINE, from a debug rootfs on<br>
the host (TRACE32 and similar), or on the target.<br>
<br>
kernel-devsrc today is what is needed to build out of tree modules on<br>
the target ('make scripts prepare'): headers, Kconfig/Makefiles and<br>
scripts. It has almost no .c files, and installing it pulls in the build<br=
>
tools (bc, bison, flex, gcc-plugins, openssl-dev, ...), which aren't<br>
wanted in a rootfs-dbg.<br>
<br>
Adding another source package just means more maintenance and<br>
complexity.&nbsp; We can keep the tightly curated kernel-devsrc as the<br>
deafult, and add to it via packageconfigs. kernel-devsrc stays one<br>
package and one tree at /usr/src/kernel, where the debug info points,<br>
and PACKAGECONFIG chooses what goes in it:<br>
<br>
&nbsp; build:&nbsp;&nbsp; what kernel-devsrc is today, with its RDEPENDS. T=
he default,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; so nothing cha=
nges for existing users.<br>
&nbsp; source:&nbsp; a curated spine (core directories plus the machine's a=
rch),<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; and the rest o=
f the files the kernel build read, from a<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; manifest of kb=
uild's .cmd files that kernel.bbclass now<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; stages. No RDE=
PENDS.<br>
&nbsp; full:&nbsp;&nbsp;&nbsp; the whole tree.<br>
&nbsp; tarball: the whole tree as a tarball, to unpack elsewhere.<br>
<br>
They can be combined: &quot;source build&quot; gives both the source and wh=
at is<br>
needed to build modules on target. With 'build' and the whole tree, the<br>
tools to build the kernel itself are added to the RDEPENDS.<br>
<br>
The package can optionally be versioned (kernel-devsrc-&lt;release&gt;, wit=
h<br>
kernel-devsrc holding just the /usr/src/kernel link), so the source of<br>
more than one kernel can be installed side by side.<br>
<br>
The patches:<br>
<br>
&nbsp; 1:&nbsp;&nbsp; maps the kernel's build directory to KERNEL_SRC_PATH,=
 so all of<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; the kernel's debug source paths are un=
der /usr/src/kernel.<br>
&nbsp; 2:&nbsp;&nbsp; stages the manifest of the source files the build rea=
d.<br>
&nbsp; 3-6: the kernel-devsrc levels, versioning, and a check that at least=
<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; one level is set.<br>
&nbsp; 7-8: two general oe-core fixes, for issues I noticed in the debug<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rootfs while working on this support. =
They aren't kernel<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; specific and don't depend on the rest =
of the series:<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; postinsts of debug only packages being=
 registered against the<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; image, and IMAGE_INSTALL_DEBUGFS packa=
ges with broken<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; dependencies being silently skipped.<b=
r>
<br>
With:<br>
<br>
&nbsp; PACKAGECONFIG:pn-kernel-devsrc =3D &quot;source&quot;<br>
&nbsp; IMAGE_INSTALL_DEBUGFS =3D &quot;kernel-dbg kernel-vmlinux kernel-dev=
src&quot;<br>
<br>
on qemux86-64 (7.2.13), rootfs-dbg gets the symbols and 254MB of source<br>
at /usr/src/kernel, and no build tools. All 9016 source files named in<br>
the kernel's debug info are there. The only ones missing are the 592<br>
generated files from the build directory. The full tree is 1.5GB.<br>
<br>
One thing to know: if the image itself already installs kernel-devsrc,<br>
IMAGE_INSTALL_DEBUGFS won't put it in rootfs-dbg. rootfs-dbg starts from<br=
>
the image's package database, so it is seen as already installed, and<br>
only the debug files are copied over. That's how the debug rootfs works<br>
in general, but it will need documenting.<br>
<br>
Tested on qemux86-64 (7.2.13), core-image-minimal:<br>
<br>
&nbsp; build (default): same content and RDEPENDS as before.<br>
&nbsp; source build:&nbsp;&nbsp;&nbsp; the build content plus the source.<b=
r>
&nbsp; build full:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; the image builds, and on t=
arget both<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 'make scripts prepare' and a full kernel =
build work<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; from /usr/src/kernel.<br>
&nbsp; build tarball:&nbsp;&nbsp; the tarball unpacks on target, 94915 file=
s.<br>
&nbsp; source:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; in roo=
tfs-dbg via IMAGE_INSTALL_DEBUGFS, as above,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; with no build tools in either rootfs.<br>
&nbsp; versioned:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; kernel-devsrc-&lt;rel=
ease&gt; holds the tree, and<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; kernel-devsrc only the /usr/src/kernel li=
nk.<br>
&nbsp; no level set:&nbsp;&nbsp;&nbsp; the recipe is skipped with an error.=
<br>
<br>
kernel-devsrc package sizes, same build (installed size, and the rpm):<br>
<br>
&nbsp; level&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; files&nbsp; installed&nbsp;&nbsp;&nbsp;&nbsp; rpm&nbsp; RDEPENDS<=
br>
&nbsp; build (default)&nbsp;&nbsp; 13623&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 79 M=
B&nbsp;&nbsp; 20 MB&nbsp; module build tools<br>
&nbsp; source&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp; 17590&nbsp;&nbsp;&nbsp;&nbsp; 254 MB&nbsp;&nbsp; 61 MB&nbsp; none<br>
&nbsp; source build&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 24022&nbsp;&nbsp;&nbsp;&n=
bsp; 283 MB&nbsp;&nbsp; 69 MB&nbsp; module build tools<br>
&nbsp; full&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp; 94915&nbsp;&nbsp;&nbsp; 1618 MB&nbsp; 251 MB&nbsp; none<br>
&nbsp; build full&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 94935&nbsp;&nbs=
p;&nbsp; 1630 MB&nbsp; 253 MB&nbsp; + kernel build tools<br>
&nbsp; build tarball&nbsp;&nbsp;&nbsp;&nbsp; 13623&nbsp;&nbsp;&nbsp;&nbsp; =
278 MB&nbsp; 217 MB&nbsp; + kernel build tools,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; + tarball&nbsp; (199 MB)&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; bzip2<br>
&nbsp; versioned source&nbsp; 17590&nbsp;&nbsp;&nbsp;&nbsp; 254 MB&nbsp;&nb=
sp; 61 MB&nbsp; none<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; (kernel-devsrc itself is just the 43 byte link)=
<br>
<br>
'build' has the same files and size (79302094 bytes) as kernel-devsrc<br>
before the series.<br>
<br>
Bruce<br>
<br>
openembedded-core (8):<br>
&nbsp; kernel.bbclass: map the kernel build directory to KERNEL_SRC_PATH<br=
>
&nbsp; kernel.bbclass: stage a manifest of the source files the build read<=
br>
&nbsp; kernel-devsrc: add build and source PACKAGECONFIG levels<br>
&nbsp; kernel-devsrc: add full and tarball PACKAGECONFIG levels<br>
&nbsp; kernel-devsrc: optionally version the package<br>
&nbsp; kernel-devsrc: skip the recipe if no PACKAGECONFIG level is set<br>
&nbsp; rootfs: don't carry debug rootfs postinst registrations into the ima=
ge<br>
&nbsp; rootfs: fail if an IMAGE_INSTALL_DEBUGFS package can't be installed<=
br>
<br>
&nbsp;openembedded-core:<br>
&nbsp;meta/classes-recipe/kernel.bbclass&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; |&nbsp; 47 +++++++<br>
&nbsp;meta/lib/oe/rootfs.py&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; |&nbsp; 19 ++-<br>
&nbsp;meta/recipes-kernel/linux/kernel-devsrc.bb | 195 ++++++++++++++++++++=
++++-----<br>
&nbsp;3 files changed, 231 insertions(+), 30 deletions(-)<br>
<br>
--<br>
2.43.0</div>
</body>
</html>

--_000_AM7PR10MB37457D60660D24640952648F8E482AM7PR10MB3745EURP_--

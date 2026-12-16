Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.40])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7749.1797417401512298811
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 02:36:41 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=IasZKdH/;
 spf=pass (domain: est.tech, ip: 52.101.65.40, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uLTiyrqSiUZuJR7DGN4lKxx4CtyqUHESYBC3eA9wF96Sc0Uk+fPCpFBhkLqvfcrruUNkLkjYv6nPUvHU+krlZ1Z8gACQzMz3VUvpxV74WM40D/e/5A2mgqUBsvCRjRD+Pf7i8riF13h0+wNTUQMxAPDg5CtL2JT4ZqQBQ3da2j8iM1n5gisJeaE/DUuK7HCz6yZwV+WLC19xXWa1XQVBXoTYOAAS+WhSXuZvID6lAfwKJlQDJT6+EDImgDRMJYxMF8kuRE3oGLMaS/snDkyxeca43uYppZH8UkM3YjnA7QA5vtxvRH7tu0FFdJy9B2ePtQ0iMGAoWJaAJhLEniKoRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=06fyy+mXB5jUPhId6RYi6DsDFd2fho5WF3HAXiKceBg=;
 b=ByrZ4VDrqLckpU+dYdMg3SxfXIsAG+IsA11765F3xMXQ3+Lx8l4LAq6GJje3MD+SORDplQsQQiJeQ9yNUTeeworOJg1tiTcjudJ4wsaUoM6zlodP4GebvHapEfVnkVeJDsboztn1xztAbz/WmanCMon/l/rsCtiHcnJPgFEPswUiHNHpN5STPQ8Ujp3dkm4AP4PcaDX7ezM4Eb5LVVKfVPLSXznq09yXTlW2LuJRQqDXB/5scHIfwQpyvJTyBq9pJ+gN6O9Gagi3EkZS+v15Pb+jtL2C0glZWF+lrvL8qQ0JQmz0Xp7xjxedVodtKdJsm4ykWI10z5fSvzts4ilp6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=06fyy+mXB5jUPhId6RYi6DsDFd2fho5WF3HAXiKceBg=;
 b=IasZKdH/ahuVq1LqdFcVr4r8rUUWHn/LI25A9leUyWk17OwYZ6ptBMqyIK123y38TTx2e7qJqIDTMSyfs6y0aF5ui4ZS4zh87MpDtcgMiaDJLQvjr7CC/79kaAfjB7v5gepoNrTVqkxo/xpUZK8QhXFnrayq3n5hANWF0Mxdo7HQKNvHnobEtcLjft5A9TmHQX1ssaMdan0NXftDlWDfCAyg1JG9eU5R9AMMfOItTjD8HCCuHj242xWlMbM8qa2HcIZUoYUF1zIKnji44jd4CX7nmGDxHYHzT6OCeauwnt3Z/RKyB1nNIYdsHQfdTa/qEK88SfuV+PziNjvyT3BB5Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GVXP189MB2680.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 10:36:36 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 10:36:35 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [wrynose][PATCH v4 0/3] Systemd 259.10 upgrade
Date: Wed, 16 Dec 2026 11:36:30 +0100
Message-ID: <20261216103633.20201-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261117115126.14374-1-jaipaul.cheernam@est.tech>
References: <20261117115126.14374-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0266.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::29) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GVXP189MB2680:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5e40a361-d03a-4cb2-8535-6ee88ae034a4
request-id: 8d2831b6-5678-4a04-5072-08df5b607574
X-MS-Office365-Filtering-Correlation-Id: 8d2831b6-5678-4a04-5072-08df5b607574
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|10067099003|11063799006|18002099003|22082099003|56012099006|261009220027099003|261009221227099003|261009223027099003|261009221727099003|261009223327099003|3023799007|261022115727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: kb6nEC+3n6lJKLPtSZadJjDN6/DaQlWkalqFtcDcZnELu+CzAOEgHnkqDzNjkD6es/MtDqvRxD0tYvbv2ZViSj+zcYud4d3FIfiOvdNL0ADr9nLrD4714k5SRx/4ooYnTR3BuUk4Lhww8xAbUoNH6e0AOfnHWaBuBaZdCbxR5CL+VyECafZkXlHJyj3lifGYJD6k3YESgf9q01OFYkuO6I1q/WdLM5ZMpaz8PRdLKwc+ts6jRGk8OmFHXRgx8zS0Q0sK5Q2d9kvB9A8gu4NWYVQnz8odP9QK84IJ3oAdrY3fTeJ/mkufFyCaWNgusrFvj9l9ZjH1MWprtcUZ12r8GRtHqc3/1ZazAqxeLCnzlcW+NJoLBws1i8z3ricmGCQHrnEThaYiifLW3eA4X7gDLq0Z5VJ81Ysh9585km4m7oD+Iy5jxRIiQvAMZTJw3Qdy6nwzaow2at+rsc3NQFFz90e9QqX+puEaUry2A4GQU5YupFhBohnulbtNkL+DcVhi2laX49GPWz+9LQMG9oz8vTURIOVBtk11FvxOHWcRc+ESyQmVDxmkZCJdTUjA+mL7eaWXWJ99oZlbgP//5aopCK/F+mW7G+Nfz/u3wcHt92fiUJQ0NO3doDPfwp2pkyHt3xcdoLyZ8GP7RuquLXHCPKES04d/SGk062Zj7xwSF9k=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10067099003)(11063799006)(18002099003)(22082099003)(56012099006)(261009220027099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009223327099003)(3023799007)(261022115727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8NU3S6ZXme2oJri0bxaxHkZz5twiKB+KFJrxn7OW6t5qg2bDMKqMoKc7Mhy2?=
 =?us-ascii?Q?GdXYs4KlmnVlcbEZvIfGMr9B1eJETILzWyiqeekw1wkLtiHuCvr98QKCsvuT?=
 =?us-ascii?Q?vB/a1PLS5oMcpGACjKzHud15ttlJNuZTRpiAfC0tqrGUyG/lJXOkOtpx/krO?=
 =?us-ascii?Q?ReXVdvWALWRDnxQrb9zbV8DpJJOlnxRXiMn3Cv5w6uyF+Vu+NlZcNPqVfYxD?=
 =?us-ascii?Q?+noWK3fApRRwQf/HgeKPpj3w4FWMlDvFao4I5y2asz+Zl1XpLzDUooLwBeiG?=
 =?us-ascii?Q?S/XeWjaIsREaSmVs3l9oWI9t4GePkGwZtu+mpMPIM8b+FEGlDgVICfckU58S?=
 =?us-ascii?Q?uhOQJbqLofLnzTEWJhdLOJntH8mV3OwyntUefPgI4IEfj4ewH/IkeGapfJMq?=
 =?us-ascii?Q?7clnG+IGzaT6DDbK54BQplSGGduPHb7jAeUKeca3BaqCnHQbxpOzAMfXdFIv?=
 =?us-ascii?Q?veQ0G+AOtDQHzav6YeiavYJGu29bLGECPjYo+ymM6+Wj9aEeqmly8F74Dg/k?=
 =?us-ascii?Q?cphuCd6WIXD32A34RjjS6/PfF8NcOmSGaToGPKi/v7FAc16Fb8xSHUsQ26gm?=
 =?us-ascii?Q?rCwHW6Tx2OpcQKWXH/YyUXZQL7hxYNawyOxSk6sjDhWykGuASkczYLDIwSzt?=
 =?us-ascii?Q?fgqF+Mg29e91JVPHSKjBJFm21IlD4RZqV5u/FbsTk1CYM3nOTJXajGwxeqZb?=
 =?us-ascii?Q?jZvyQjz2m3NXplr/bmQHdH9RKRVrH5JlKA08zPAGLLgOxdvfQ7QTvzoXmLJp?=
 =?us-ascii?Q?05RR2/z5ESBfPi7X9J9gHx1y/8hTcf7vDZT/s3BfKYV9VTHgaZbEYpaP9eKt?=
 =?us-ascii?Q?tEWLEwAq0sbA9+Iwv1194yGZbTfiTF9SHA5QuKWQDgL9FNM6xwPkjDBQJs2H?=
 =?us-ascii?Q?iUuzmMuZwHplvz7L4GUATD224pbgGDu2giLCuVp5Co0FsCpmN4Rn9zF3OdUj?=
 =?us-ascii?Q?D3dzF7vENBvGppayKWUQp0Aq7xubTWbSiLCsGHE14h34VwWcsCdB9R0PC6/6?=
 =?us-ascii?Q?5ZizQJaEVI3ds67chROyppE930jWBa977A2eSavbWmrxPezvyVJ8BMnhKiIK?=
 =?us-ascii?Q?Aeu4uBjWvepKRgiFbCRc1CgxFYatYAAjH8Pr2oemrhkZs/pnoUsfScxCipue?=
 =?us-ascii?Q?16+ZLjo/RbedFyAYYGik4cOGPanS1gkgO4T1Bzc87bZe7qb+lbSYjKFye2XH?=
 =?us-ascii?Q?7uugnL/oxO+qD6+5EjQBr4mdwZRsHi4PrjmIAZP9PpYDAxjii/3I+t8gLu7t?=
 =?us-ascii?Q?/ZcCoJBe2HLSfFknsZjUtU0Ah+SXJeoa9USCHNwh7Qwc+itKm/EJ7lyeFMvj?=
 =?us-ascii?Q?Fxp8onlZDPZAMPd28C6hPuhZATUcToU+Ds3YsAS71tARthJHR5C6MzLBCW3O?=
 =?us-ascii?Q?F+0i7tORs/jkYEFiFcfEk4wSI/xKv81ZJbTxpC1xWCRL1mJSooNZ+o46iVF4?=
 =?us-ascii?Q?pQzkoLtSM/9ZeiW+57HSi1s7OLDzglqdECQfNa1835YuZD7BMYyajotgyPlC?=
 =?us-ascii?Q?HsgjKgF60COPVHucwieU+1wwRTSzlU1jWjV6MSq12ntWzMpck23PvvQkJ7J3?=
 =?us-ascii?Q?Hrnay9mDZjQVL0oKKltFO/mwoS11bnDEJ8NBWGiPGIr0e0Fpiza9jCLElUD2?=
 =?us-ascii?Q?etgh9KMrQFNdSR5gmU4JOWqQUftnnC2UdPfMWocpYVKTlnbtcpLsWQ1Ea86/?=
 =?us-ascii?Q?g8/vDs1Gr1sXOcqgJNXLUAPfVwNKJwEyIfNaeSCeTg73XPcY8OYK7dvHkmNB?=
 =?us-ascii?Q?6izUvtvMsg+HUjVHkztkm9Ovb9I7mgM=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d2831b6-5678-4a04-5072-08df5b607574
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:36:35.7623
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X3RJoN+yNKa0fFEB4uNvmox0xygwQ11ZFJYF/M9k+ayR1r6ZjIYaqJaD9rg+I9L45uBUhSTdWGZuPsPbghg49RyGs6gDUoXjw32WYnFoihs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP189MB2680
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:36:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253079
Content-Type: text/plain; charset="utf-8"

This series upgrades systemd from 259.5 to 259.10 (v259-stable).

The upgrade on its own breaks image creation. With only the
259.10 upgrade applied, core-image-minimal fails in do_rootfs when
the update_udev_hwdb postinst intercept runs systemd-hwdb under
qemu-user:

  Failed to write database /usr/lib/udev/hwdb.bin: Bad address
  ERROR: The postinstall intercept hook 'update_udev_hwdb' failed

The two hwdb backports from master are needed to fix this:

* systemd-systemctl-native: add systemd-hwdb
  Builds a native systemd-hwdb so hwdb.bin can be generated at
  rootfs time without qemu-user. The hwdb.bin format is word-size
  and endian agnostic, so the output is the same.

* systemd: no need to use qemu for hwdb update
  Makes the update_udev_hwdb intercept use the native systemd-hwdb
  instead of running it under qemu-user.

The first patch carries
0001-hwdb-strip-the-root-from-filenames-when-generating-h.patch for
259.5. The upgrade patch drops it again because the fix (a9397de9d2)
is upstream in v259.8 and later.

Changes in v4:
- Drop "keymaps: remove obsolete systemd masking", not needed for 259.10
- Drop "initscripts: remove obsolete systemd masking", not needed for 259.1=
0
- Drop "modutils-initscripts: remove obsolete systemd masking", not needed
  for 259.10
- Drop "systemd: move systemd-systemctl-native PACKAGE_WRITE_DEPS to
  systemd.bb", not needed for 259.10
- Drop "classes/systemd: remove obsolete DEPENDS", not needed for 259.10
- Keep only the two hwdb patches required for the upgrade to build
- Rebase on current wrynose

Changes in v3:
- Drop systemd-systemctl-native rename patches from v1

Testing (qemux86-64, INIT_MANAGER =3D "systemd"):
- Each commit built and tested on its own: bitbake core-image-minimal
  and testimage (ping, ssh, systemd): 10 passed, 2 skipped, 0 failed
- oe-selftest -r bbclasses.Systemd wic.Wic.test_systemd_bootdisk
  uki.UkiTest.test_uki_boot_systemd: 4/4 passed

Jaipaul Cheernam (1):
  systemd: Upgrade 259.5 -> 259.10

Ross Burton (2):
  systemd-systemctl-native: add systemd-hwdb
  systemd: no need to use qemu for hwdb update

 ...259.5.bb =3D> systemd-boot-native_259.10.bb} |  0
 ...d-boot_259.5.bb =3D> systemd-boot_259.10.bb} |  0
 .../systemd-systemctl-native_259.10.bb        | 39 ++++++++++++
 .../systemd/systemd-systemctl-native_259.5.bb | 29 ---------
 meta/recipes-core/systemd/systemd.inc         |  2 +-
 ...use-traffic-from-the-local-host-only.patch | 61 ------------------
 ...il-fix-PCR-bank-guessing-without-EFI.patch | 62 -------------------
 .../{systemd_259.5.bb =3D> systemd_259.10.bb}   |  8 +--
 scripts/postinst-intercepts/update_udev_hwdb  | 18 +++---
 9 files changed, 51 insertions(+), 168 deletions(-)
 rename meta/recipes-core/systemd/{systemd-boot-native_259.5.bb =3D> system=
d-boot-native_259.10.bb} (100%)
 rename meta/recipes-core/systemd/{systemd-boot_259.5.bb =3D> systemd-boot_=
259.10.bb} (100%)
 create mode 100644 meta/recipes-core/systemd/systemd-systemctl-native_259.=
10.bb
 delete mode 100644 meta/recipes-core/systemd/systemd-systemctl-native_259.=
5.bb
 delete mode 100644 meta/recipes-core/systemd/systemd/0001-Revert-resolve-r=
efuse-traffic-from-the-local-host-only.patch
 delete mode 100644 meta/recipes-core/systemd/systemd/0004-tpm2-util-fix-PC=
R-bank-guessing-without-EFI.patch
 rename meta/recipes-core/systemd/{systemd_259.5.bb =3D> systemd_259.10.bb}=
 (99%)


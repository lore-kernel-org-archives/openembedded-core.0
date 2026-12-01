Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.32])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9439.1796127074892015140
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:11:15 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=farO7JRe;
 spf=pass (domain: est.tech, ip: 40.107.130.32, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JEjuP3HHt7oR/2N8YzWWdbtzZr8b59FrEQ9Le6AGJFqD/ml7Gca+Udgaln3uluOjRrlkgIonIIo0OJ4rx3T8q4+BONgDPQQtq8o6vs1PxszIgb/EO1dxUWr6TvX9WvdUEPUWgG1JY38OBj6pCCJz0yypKJT5U+t3c8toCtYtBerNDEazZVJY+tDvewBBOGjtD+TYdSOEMtz9SEc/f5AEP8XCv4e73wJ0XmIA9RGafKL2e2VopnMrIjP2A9JD65OY0QpzgYMzhRO0xwIwsQUWqLWKxmb4cCgHDw5bKNzSdPnT+GEna6+0Em7ZNTgMdRJHYT0eJGV2KSadbjnkQ+InOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Snx2ptWzlf9ivMIiq4XsNFMBeY+YBCppM1Catq0V3UI=;
 b=ghbscuvOfPpbmHD1OFhU/NdAfm5t2mS4r2uvwPPGW/ultgkofTDXqCy5BE+xm5N1M9yuNP41mFAqmDXfd4mEqxWtFPc2U1wMZjz+ckdAWclWuhAK1rMfkGfM7NEbl98kYPG3wO3YjBSw0gUy8D9c9EJC+yMxjhKoV2bm13mr/gHUZI/EUWzRR0N85KwdpHU3qux4zZh9EA243J1PnGrPlkhzMJJ9S9F5JUzi5DoyIhjNEMY2Pcs1licbDKjtl4jNn2MN0zvsTJNon8bcgY7ZArSwfb/4B1XPpj+Vf8DQ+LADcwd9BP58yfy1yoLw4w2PKNOMex5nj1cFnpPOlFBJ1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Snx2ptWzlf9ivMIiq4XsNFMBeY+YBCppM1Catq0V3UI=;
 b=farO7JReegA6XOMWItu0tK0rYx+o7P6FoKv5rUJIkL4TOZ5a1Xv5j2FoZw3e4uuVZ2lMRD2Q39pVy9ZvSnOCngG7CsWaBJOhuO/C/OVYyQq1y+3QrE41c67CPPQ1Zd0htKPVn8Wp8Nnl6So+XrZi4SmMUituyDqNxfjrmp0nEjbqojA21tyj3f3uRlxNdEVD8MRsN8dhEWi+XJh2djNk+1aIUJkymxWrlljQiJejDxPLMMGMTdXIJUfhe6z1XShJnLLnG1v0Sd80yX3BWAee3zYwJ6/OQxnsqELlH6p45hmybfym3TvHR81GTcjAjNA9s75BC5r1URqNn6IPEI2g9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P189MB2535.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:1c1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:11:09 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:11:09 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/7] Upgrades on 1st Dec and recipe updates
Date: Tue,  1 Dec 2026 13:10:59 +0100
Message-ID: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU6P191CA0035.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53f::11) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P189MB2535:EE_
X-MS-Office365-Filtering-Correlation-Id: d80c8403-a606-404c-b853-08df4fa42eb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|10067099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009221727099003|261009223027099003|261009223327099003|261009221227099003|261009220027099003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: rKbptdpgUX498iTVgVWM14YEbCgbt9Q9QD1NzSEmnDr+k0H9OLgznUZmWb0s4JmXPiZX4YSXQc0ToUr+fEx+WzartA6f7mvDUUoMdDyjDsg6SM47VlsPobElhsCboNNWn2Qy3S2vvHpCbFgtIahickptHTn16jCpP4FcuPrOUOXlUh8cwDspvQZaAYQDR29HpVbSfeqYRK/jTb9wiWYfcKvS0M6jH9fgHflkZoMC0+cEho1zauxgHAAf4czaqub9HYsMswjrlntmdvFvJP+aoezjuaEIzqPML4lEF+Te7ZM3hGDnWLJIr1D46AyhI8zRiSQNEehA5M3W811LvuR1t7ujS31NnSJAfk1pV0jVcgcTceS9LN9kV+2XFtMEUvDsxmzfs+9baaFzsg0gmpr70hnsMjSgTmhkG51W/gMRiKgFdSn+oHikfl+l6fOLj+9kwTN0KCQOgwKGp8yrxPxrTQTqmku4vSet0r9gwnR5Yr9dqP+4q7pR5gp9zxbCqx77ROzMKLFe0+h8onAcbQVF5Xk9dgbMJnBMRhCm2EyZqnNJ9wORfteIVkfTWfDICw1IYTcClQ4gFTOTnJClEB8E6UzPuhSGtYJOY9XEIRHy6yUILFhKeEROiGJKUtUmXU15Mc2kZVfa/fl73ujaBFSXcDsbiRHCv83wdTzOn2lX70E=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009220027099003)(11063799006)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Edpn483iR/5MdkbPTN9Kqsfrl0H50AefTHZ9/hHSsY3tMChFZV3suOhDJP39?=
 =?us-ascii?Q?oTYxFvXq8lEM7RY6aJLe2m7pUFze7LUJ2PwagOL08H8cYD9NF9MKhEuO6DFW?=
 =?us-ascii?Q?zaJrFHIjagYCTyMuiQFtHcw7fwHh/Rq5d+k3ffJU94hM171DbJA1sKLLil0U?=
 =?us-ascii?Q?5yKmpTJfvSgjMvj2kEJgniqxqLfZB7gnfE5NJOKPPspFvoxnkaiP4DT2a5+p?=
 =?us-ascii?Q?odumLkOu0OcJplBleUTWgzcvSaNHSJQA0nPzPLbbZITcbl2j56Malxny9w85?=
 =?us-ascii?Q?fYP3ZLw0A63hnZCDiY+KGJkF5Op7KpLFF/f+O8AsJ/P4EP3bauzgjDwNH1es?=
 =?us-ascii?Q?WCBIn0FXdXBUVIv8cSr7s74VefbPvvxyTht3U9m+/mQSnTeh7L2CLA5bTl2r?=
 =?us-ascii?Q?iOEMBDtixHgvPDfxz7wXHjXW2vF3pLe/zpvUObwJyOVOJevaJwQT0KS40Nw8?=
 =?us-ascii?Q?44jk9/oK57C1KNvui1944lE+zBEe+MYHKZwza83hunOXpYNgHi3BkdBNXdtI?=
 =?us-ascii?Q?cVg7i9afhktJII3nKkVGz0PQeigiRK5UFoX/Na8ceWBdfN8MUWtnh9djg1MY?=
 =?us-ascii?Q?gMGvItY0KT+xV5cU4ZsZM0a3kHoXoExxzMrAQIZc0ELaV58RG11SRh9PN6OB?=
 =?us-ascii?Q?OaCY+xQJYj/HwFqk7Cj1OBpn5PSxzuBeK/ZlGeDOEzZLLbz5GMjaMCUzY/HB?=
 =?us-ascii?Q?voyD2KQc6f0CgmCMibyF7sLO9hDqDf2d/5xegaZG0QfVDXavUZXrmCli0u9V?=
 =?us-ascii?Q?ZK+mYj9UUX35UpgbMv+sAQWhg2a8f4zXOgAEKxUSQZzs9/X/mfuAOyKCwBsT?=
 =?us-ascii?Q?jMG+iRw7d+vpx2PetLz7FqPDlp7oPAWGjavF6DyRpuCXzUUJ7p8TWlzGch1O?=
 =?us-ascii?Q?7Z0sWL/5IJ/2x/6keTl72sqNxAphOmhy+Ya6V1OsjtmQMyzK6hjHksN8iyob?=
 =?us-ascii?Q?3pW0h5fyYosfLB2M4uJ/ZqqbPkkR1prWKJT9gky37nv/Gk/3rqFZlzs6fxvD?=
 =?us-ascii?Q?nPV/djdxTvRE1hgelSrAd8AsXj3DbMj4Yguc2qVMuyiKginURiVYhCo+g7dR?=
 =?us-ascii?Q?TNbUPd/zrEzniY5Tzhc1f7ax/hJxxHXK1c8Kli1k4DZVeX0N/Gtddnl9vSIV?=
 =?us-ascii?Q?a+770O2tvMk2RCHm+b8dUElgIkajUlhnYSST7+MttoO+ymBmu8mckQeofFEY?=
 =?us-ascii?Q?shW/6+BQ5RA0UQqj6GbuNIhPGLfn8V2tMsGut8x+d1+IyChaFMhefTdpfsWk?=
 =?us-ascii?Q?5N1nD1AJDQhWgYh3x/gGtceQXHIcDNHcJvKfnqOVZ8OboIFcSb7kgV/fI4N1?=
 =?us-ascii?Q?r4GRAaXTPWowbmpKVvcDWSeUZApwL4WgNWuRLMi9GncR3ZeWAeGAwaaARHZ/?=
 =?us-ascii?Q?6OK9yz+kztxiLEepwzgSAPLm49LEgl+yrPrKXZZOaVPITS6+Vm7sSoYjP7JF?=
 =?us-ascii?Q?Kio/xftEIhAxqITxlARYN2oVyWpteTuqDCpHyZy1eKkROtMgRkFIgbSedAKz?=
 =?us-ascii?Q?6Dbfb5ReiL6T6Ij2QQTpNfroMikCseQ+EUCuEWp1WnlPOs8cvWWIePmPGAQa?=
 =?us-ascii?Q?0f9/quX+CV9QxMfwRUPQDAGJ6gRUWRkOYNn2ftnuBYcHwBcuIXAfJAiMnMBg?=
 =?us-ascii?Q?AAk5565A4o9aQDcF9Cxl4IZTOVcCfSMVQl5DnvtSRffairI3mu3CuqqtrBTM?=
 =?us-ascii?Q?A++rn1A84HwU5w7T3NCi0jeAkphaDfE2gXceelrHmJKY/5RuK/uaMJnzafUU?=
 =?us-ascii?Q?ssqrnzv8Lg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: d80c8403-a606-404c-b853-08df4fa42eb2
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:11:08.9415
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ndi4eq+8H8GtAnkTraaUI4C1ARnpDFl2nAP2xFFSlBN6X6QOFlPorg54kcHTWsRfP1BbHlbwnYfoj2dxw3zHxqqlRkpavVAXFNHoOWqNiqg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P189MB2535
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:11:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251713
Content-Type: text/plain; charset="utf-8"

Jaipaul Cheernam (7):
  dhcpcd: upgrade 10.5.2 -> 10.5.3
  dhcpcd: replace multilib man page patch with sed
  dhcpcd: replace INCLUDEDIR patch with CONFIGUREOPTS:remove
  qemu: Upgrade 11.1.3 -> 11.1.4
  tcf-agent: upgrade 1.11.1 -> 1.11.2
  gtk-doc: upgrade 1.37.0 -> 1.37.1
  gtk-doc: replace no-clobber.patch with submitted upstream fix

 .../{dhcpcd_10.5.2.bb =3D> dhcpcd_10.5.3.bb}    | 14 ++++--
 ...mprove-the-sitation-of-working-with-.patch |  2 +-
 ...-conflict-error-when-enable-multilib.patch | 43 -----------------
 ...e-INCLUDEDIR-to-prevent-build-issues.patch | 42 -----------------
 ...native_11.1.3.bb =3D> qemu-native_11.1.4.bb} |  0
 ...11.1.3.bb =3D> qemu-system-native_11.1.4.bb} |  0
 meta/recipes-devtools/qemu/qemu.inc           |  2 +-
 ...n-environment-space-to-boot-loader-q.patch |  2 +-
 ...ract-sfence_vma_allowed-from-helper_.patch |  2 +-
 ...disable-SDL_HINT_VIDEO_X11_FORCE_EGL.patch |  2 +-
 .../0002-apic-fixup-fallthrough-to-PIC.patch  |  2 +-
 ...rget-riscv-add-helper_tlb_flush_page.patch |  2 +-
 ...-a-targeted-TLB-page-flush-for-sfenc.patch |  2 +-
 ...mu-Do-not-include-file-if-not-exists.patch |  4 +-
 ...er-space-mmap-tweaks-to-address-musl.patch |  2 +-
 .../qemu/0006-qemu-Determinism-fixes.patch    |  2 +-
 ...d-use-relative-path-to-refer-to-file.patch |  2 +-
 ...and-MAP_SHARED_VALIDATE-on-needed-li.patch |  2 +-
 ...gure-lookup-meson-exutable-from-PATH.patch |  2 +-
 ...and-the-python-venv-aren-t-used-for-.patch |  2 +-
 .../qemu/{qemu_11.1.3.bb =3D> qemu_11.1.4.bb}   |  0
 ...cf-agent_1.11.1.bb =3D> tcf-agent_1.11.2.bb} |  0
 ...code-paths-to-perl-python-in-scripts.patch |  2 +-
 ...t-don-t-overwrite-newer-files-in-set.patch | 47 +++++++++++++++++++
 .../gtk-doc/files/no-clobber.patch            | 39 ---------------
 .../gtk-doc/files/pkg-config-native.patch     |  2 +-
 .../{gtk-doc_1.37.0.bb =3D> gtk-doc_1.37.1.bb}  |  4 +-
 27 files changed, 78 insertions(+), 147 deletions(-)
 rename meta/recipes-connectivity/dhcpcd/{dhcpcd_10.5.2.bb =3D> dhcpcd_10.5=
.3.bb} (81%)
 delete mode 100644 meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fi=
x-conflict-error-when-enable-multilib.patch
 delete mode 100644 meta/recipes-connectivity/dhcpcd/files/0001-remove-INCL=
UDEDIR-to-prevent-build-issues.patch
 rename meta/recipes-devtools/qemu/{qemu-native_11.1.3.bb =3D> qemu-native_=
11.1.4.bb} (100%)
 rename meta/recipes-devtools/qemu/{qemu-system-native_11.1.3.bb =3D> qemu-=
system-native_11.1.4.bb} (100%)
 rename meta/recipes-devtools/qemu/{qemu_11.1.3.bb =3D> qemu_11.1.4.bb} (10=
0%)
 rename meta/recipes-devtools/tcf-agent/{tcf-agent_1.11.1.bb =3D> tcf-agent=
_1.11.2.bb} (100%)
 create mode 100644 meta/recipes-gnome/gtk-doc/files/0001-autotools-support=
-don-t-overwrite-newer-files-in-set.patch
 delete mode 100644 meta/recipes-gnome/gtk-doc/files/no-clobber.patch
 rename meta/recipes-gnome/gtk-doc/{gtk-doc_1.37.0.bb =3D> gtk-doc_1.37.1.b=
b} (90%)


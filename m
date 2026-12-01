Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9279.1796127078219381863
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:11:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=oszN+lhx;
 spf=pass (domain: est.tech, ip: 52.101.69.22, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UJ4jsYEDx/0sRttw/+7NE/4fMQV/PekNp2hraVxVsjhEepU9UpL2kpKkztT+WiQ+EXySBIu9zDlM3gOyXQX83ZwVGCKW660eWw8NByQmY+Z620+rUWRMP/dyNHlHDl+5YhJ69pj9h8z07Ft0AYrqCcc74pWgsNJyoMuZuO2mubRw2gDIDxE4YGvOQRnBR5s84bLibbCHl4PBsbVLiVt9nVtwlZbKDKeulY5yGqhMSB1ICXj8s8gZMZJvAS0k8rcvAb0R2kf9YuPDvN4Upb0LDnxrIx/yzx2svy4XBvD4EvP9ton+oKCzfbg5kEWvdVBuNGCcT89OEmEuK8d4S4r7/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FQEam1cdPIQV1VaCFYRZc2R9s5Gxn9d5R7MV5ofSnco=;
 b=qjjOmCfH8CA4dWEquG3zVfVOVJ7G5PoiomBwxCjDiCcRaFfTUVLNpb4U9s/Xd7w1okKXB+Z5BZ29S+560swlyQuKRlEBPpSkbgQv7S4RkdZpJHr/ISG8bCrvCU/bW1LpnpCpRNv3xY2SZI4NLk0OhqArpX//RorLCSEEEjFrppN/FrQ49nnbsjiEnsRURR53dCTKXevG7X21wi/nagefJby0zNW22gBLy8cNmpNsYnTNnuUp+iIwm2DuAoIV1dFCv5Wegd90KUJTTYWbaJhpVDeyA+ti+FUVMgAvOK6HKACZBUIP295+SJLaCmqW6fZxS05iw+5J5rCk6Fke11UCrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FQEam1cdPIQV1VaCFYRZc2R9s5Gxn9d5R7MV5ofSnco=;
 b=oszN+lhx6qJdG9YaE0xZn8K/Y/93gi1zcawp+JsPGvjB16riqOscBFAPeouqzDWjNroDkc/xVDJYf0TofjC15hFE/fh4B9JHuN7CVDgo+uXbjd5VnigRwTZoDehvUVsoQNPotwPGGuZYjgVyD7YcLPynwutZdDUuPU/ASu+hDnkObuzmCOMLeWbYpfwqZGqapmwEigzXv2rV1l2pVxYO2sxqc5GqJqU0CxaAYrl9cfdTDsKZIH1NbLIaZ8Axg9753XQFlM9+y/HAQer/rCyyYNoW0aWNeJ6sPkcwv5NhsgfheDJ6hhWmvWHGGlWH0vvn/MJFmmfZNDXarLV5R7VVBA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P189MB2535.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:1c1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:11:18 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:11:18 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/7] qemu: Upgrade 11.1.3 -> 11.1.4
Date: Tue,  1 Dec 2026 13:11:03 +0100
Message-ID: <20261201121106.51697-5-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
References: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0260.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::8) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P189MB2535:EE_
X-MS-Office365-Filtering-Correlation-Id: ebbe242e-61ed-4fab-6706-08df4fa43410
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|260925022911599003|260925021311599003|260925021911599003|56012099006|10067099003|261022075727099003|261022115727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009221727099003|261009223027099003|261009223327099003|261009221227099003|261009220027099003|11063799006|12006099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: sHydbPEhtYw2Mms/H+C73BY8MEBjkK0kYI8kQlQH3weXnPWQfSR4gtIm3wJKg7pRXH3S+zfYDAO9X3W50+RXBfSzXSgyn3y3XDbNNxkcwuNw9MUstmAsE2X0KPyu6ZV5KI0JD1Po4lZd6PEp4USs0hkbg+B53PQ4uzU2BA7rL0+cG2/OPDeyTKBhSLZwokw6HzVynsfB/0IF4Z3+rdsIQIwiKhCuKH/rOjfdnVJHuKnvogyVYYEd9krukSuPLODeuWVIZJAJdI4V06i/ow0bN4rMMA0ESKfKnwcos+E1ZFrR4PlNq1LcYyq1Owz8PdAkZDVnr+YuNdVNsNdk63D1v5K2aC0u1ynebVPnhsmF900evSBl1T0JV6E6eRo8NzQKkEqNMH/3nR+EJe67cmTG2weYpJ61anGbRpQidGVEs+NsXbUEu+HsHeI8WU2zFnw/k2PTOAa1Ebmn3DWcYj5UQTzd9eauMJEYVoVH5bdXL7Zkp7otH5YMlJ6aIhocUUi0X4AFI0362GKYsCXy/EKWGr+tRlLwf3IziNudnEkfXEo9oDSS15f9NBCwYGfj8zeYzWOzvbS5xqTWSXhG+2JnXbpI6nAv5opkPT3ZKhujqus=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(261022075727099003)(261022115727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009220027099003)(11063799006)(12006099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HslfMJU+7oZVlMWnz77CwsxYWeB5LG0vH/L2CtFxCjeLXL6j/Hpo0F42fkwW?=
 =?us-ascii?Q?HtKLpR5f3JvkXR+V/DgIxvmAfEYNJp+qig1e3Y5GYXtWg/IKCd5tz1SXvYj9?=
 =?us-ascii?Q?f1tkS1gesgGgd63OqEoZZkbgE2xhVMXXZY0PStfZN7mtRPVFzvv+I/Jld/0/?=
 =?us-ascii?Q?ay3ZFe4GTZ2XIFQinCxBZ8uqChNPMXzJI1apy+HE7JF2GucIJe/Se8MgDoQo?=
 =?us-ascii?Q?2viqadxEwh/tGJjtul8ItxdgeUz0tva8nFmtDen3f6rGTemnRYSagH3lyMWw?=
 =?us-ascii?Q?3y6EZjxO02ey5W27teHQ3biFA4vfC+Rv5ziWjauXRY2J5TJn+cp54lCaBtmv?=
 =?us-ascii?Q?HThTUYDETlRyzNMA6n19ma6ELLtFIMVXhqeNXRl1dtGDVl2B6lp0w79w3D4n?=
 =?us-ascii?Q?s8629igcX5QB22gxz6i8z/Mkh5Y3t8Fdg94mbg+HfvANHuhu7Ud5/90Bn/AF?=
 =?us-ascii?Q?4Dj/S5HKIVyycIWFB1VF2HfAB4efoluS5WuJRudJh2I8q67tGLHqTSERp8l9?=
 =?us-ascii?Q?9WvXefT5rXoJOTcLN8evT3fpIg5hP2B/MW+/zZFjprfo70Moc8cutAtfsAis?=
 =?us-ascii?Q?/enxF8e5fcVplgHBqrv4KOd9OEqoRZ4wyxUzDZ4Dtj97ShfzKDPlEMaWDKP6?=
 =?us-ascii?Q?sUsOuu7Urm9brtn/J/Xy1v3lt4DsISdINht7XCikhgYvBAZSKNEeniuqu92o?=
 =?us-ascii?Q?/lVIbg3Y8m2h+707JPwk1CzpYuBhKEoia7p77HPXUKFMmoboNCcKiUKhaCFK?=
 =?us-ascii?Q?fS9LykVKd8uU+Yj84wEQmiZJqWPfk5LGog8/iSJzyEaev6YIp/uST+H3TB1H?=
 =?us-ascii?Q?pVUQoUUjf9vTBygUCOXkh2RMNWtMg49042/8ayDLe7SxJKUukiXFNz2W4N+W?=
 =?us-ascii?Q?pEtvZNeew/liMr/LUQecfLhFkWeJR0gt0XltNf4w9FGIt6w4511J/0uPG0y1?=
 =?us-ascii?Q?V775VAJIu+/ljTZ3Zilknf3pRzK2XLtI2xg5yNFt/XXj2EZwVVrIsMwgeb88?=
 =?us-ascii?Q?EdVd1LBs4qds0SblsRYCZ7m0npuq8vZ8LF6Q3kYmoWGtOAcBuik1Llo4FJ4e?=
 =?us-ascii?Q?PfWJ42GY+W5IvbW7xNAL5/4s7vxu++RtKAx7CfmAyam4F4xE1TUxHW41Olxu?=
 =?us-ascii?Q?1eTN/XxhutRQYUo5WBOYUUefHbgP52FSsWBVQqGU/OqFBas2NE8BnxlhYBV4?=
 =?us-ascii?Q?q7L1ChPoLS9AhVGZZbsli2w/41bc/Dy0xrJXnIUYnBgb6XdT4J5AW5PBXenm?=
 =?us-ascii?Q?aebjtPrC9y6OKlgGWbvPfYnfBQNCDByLxKswhEWiwZjxGSeyrfB2U8TMIURr?=
 =?us-ascii?Q?HBh8l4Ks/SWsiUVYvHpGVrO36UPdXjD1qNpCq65eMuBEI15hJtx8BiiGdmUs?=
 =?us-ascii?Q?QkixI7y7n+jTSSf0e5uewk+2WTuhZVM1V37W5qe2vUPeyOmZVM+xwghnc19A?=
 =?us-ascii?Q?pGnywtYq+LkfmNpgjwnqZNuWl6NcaKxZuxnY1JA2e2QLa4yV9kPv5yc+uebN?=
 =?us-ascii?Q?Dw5EKto7vZWTcxnQb0NQYl1bRh3Lp44LIbQfWzS4Bfpdqnj/epkUIPCIHfh9?=
 =?us-ascii?Q?1DG+B8tCiIxBfmLqczj98f+lxQ3QOktc8aVlE0m91wNSf6oowtHwdzxV9XRR?=
 =?us-ascii?Q?gY7FkM3xc0Z2fVHVJhUQsK3N2ECQad3Q05ql2ZkpngBXPkxt9WBY1x0BwTb5?=
 =?us-ascii?Q?dbxmCHY4ULoRsyejf39FbfthFOpLN3E4RRvkwEIxYV7LHsBUBNz40n7YElZy?=
 =?us-ascii?Q?qjt5xwyq7A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ebbe242e-61ed-4fab-6706-08df4fa43410
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:11:17.9198
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LPjkl5oej9NG2RS2myZl+N6sO/rWXiYjE7qkqDm1CCflY+f7gLwjBHTMdtvjEc3W83J2wlF7ArBhJ9nn3GM1x+WtNZXDxhyaAvI8rO8lBfQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P189MB2535
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:11:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251717
Content-Type: text/plain; charset="utf-8"

CVEs fixed in this release:
CVE-2026-50625, CVE-2026-118594

git log --oneline v11.1.3...v11.1.4
d82d183997 (tag: v11.1.4, origin/staging-11.1, origin/stable-11.1) Update v=
ersion for 11.1.4 release
26935e83be target/ppc: Test CF_NO_GOTO_PTR in cflags, not in TB flags
8567ad917d hw/ppc/amigaone: Invalidate TBs on NVRAM write
9c26c16743 hw/block/pflash_cfi01: Reject out-of-range blk_offset on load
a1dedd2d08 hw/block/pflash_cfi01: Allow zero-count buffer write
0734caf0bb hw/block/pflash_cfi01: Register VM change handler once
7992ce0cfd hw/display/vmware-vga: Check incoming migration width and height
f3fba8146e hw/display/vmware_vga: Reject attempts to set resolution outside=
 VRAM size
e04b72bad6 hw/display/vmware_vga: Check for bogus FIFO_STOP and FIFO_NEXT v=
alues
fd82ed6ae7 hw/display/vmware_vga: Zero-initialize scratch space
7b52779a50 hw/ide/atapi: fix abort on CD-ROM reads past LBA 2^31
ad1bf81115 hw/sd/sdhci: Report Auto CMD12 response timeout in error status
f97229adef hw/sd/sdcard: Reject zero block length (CMD16)
4cb8ef60d0 hw/sd/sdcard: Fill SPI R1 response for rejected commands
adc896b726 hw/sd/sdcard: Validate migrated blk_len in post_load
5f02ea4a98 hw/sd/sdcard: Do not abort when writing DAT lines on invalid cmd=
 state
36a4ed1c63 fdmon-io_uring: avoid idle event loop being accounted as IO wait
06cd7d58ca gitlab-ci: Switch the msys2 job to use ucrt
967babddee hw/intc/arm_gicv5: Fix value of the IRS_DEVARCH register
97ba31f8cc hw/intc/arm_gicv3_cpuif: Don't count a virtual EOI in EOImode 1
522408e194 hw/net/rtl8139: Limit DMA transfers to plain memory
b55cf98a4b net/checksum: Correct handling of checksums when IP options pres=
ent
4fc2fbb145 net/checksum.c: Correct handling of IP header length
671a29b1ca linux-user: do not emulate PI futexes given endianness mismatch
16cdcf1b9a host/include/loongarch64: Fix build with 128-bit LL/SC enabled
3cf984d0ca hw/nvme: advance zone write pointer only once the write is commi=
tted
860d307ecb hw/nvme: bound zrwa flush by the write area and zone write bound=
ary
85e6176d1f hw/nvme: fix open zone zrwa allocation
b549c62ced hw/nvme: fix zone descriptor extension allocation overflow
81a542f288 hw/nvme: report data transfer error on failed dma
714d0390dc linux-user: copy nanosleep's remaining time on EINTR
a44f36f919 qapi/monitor: Handle missing vhost-user protocol features
1920a3ae25 qapi/virtio: Restore backend features in x-query-virtio-status
387f1dec68 nbd/client: Don't leak uninitialized memory on malicious server
7fcfd12509 nbd: Pass back offset/length for all structured read replies
7a4794870a nbd: Refactor structured payload interpretation
ec0e531b6e hw/scsi: validate IU buffer bounds in vscsi_preprocess_desc()
9da5784a4c hw/virtio/virtio-crypto: Drain in-flight operations before unrea=
lizing (CVE-2026-50625)
6fc0b5ad64 virtio-crypto: clean up every data queue
96196238b9 virtio: Reset free_head on shadow virtqueue start
3f54609a1a target/i386/kvm: set VM ioctl KVM_SET_TSC_KHZ to maintain TSC sy=
nchronization
5e86ecc69c tests/tcg: fix load/restore for test-avx and test-mmx
c1fca70d99 target/i386/tcg: fix lea address calculation for CS register
37cd6b845a target/i386/tcg: treat ENTER's size operand as unsigned
bd06466859 target/i386: raise #DE for INT_MIN / -1 in IDIV helpers
328cfbdc4f target/i386/kvm: fix latched INIT lost in kvm_put_vcpu_events()
41cdc7adc2 block/vhdx: Add alignment checks for region tables
8e6ea8599a block/vhdx-log: Improve sanity checks to avoid OOB accesses with=
 bad images
83b86b7f95 hw/i386/amd_iommu: Mask address when calculating large PTE page =
size
68748e0c45 block/bochs: validate bitmap size and compute extent_blocks afte=
r validation
cb0ea83ad2 target/arm: Fix barrier polarity of A32 LDA load-acquire
3391d0d0d8 target/arm: Fix RCsc ordering of store-release instructions
c6ea981001 target/riscv: Fix RCsc ordering of Zalasr store-release
5f8a7907ad target/arm: Get HVC UNDEF cases for Secure mode right
91e10a3b70 hw/virtio/virtio-iommu: Fix IOVA address lookup
c088902399 hw/xen: Mark legacy Xen backends as hotpluggable
afbfee335b hw/block/m25p80: fix write enable latch after WRSR2
225c77c64e hw/usb/dev-mtp: Stop processing SendObjectInfo after an error
1e0319fdd6 hw/usb/dev-mtp: Check length of class control request
c8c03d8c9d hw/usb/dev-mtp: Fix recursive delete of directories
c3c4989c30 hw/usb/u2f: validate ring buffer indices on migration load
a51bfb39c8 tests/tcg/aarch64: Add vector immediate regression tests
e8d928c593 tcg/riscv64: Fix logical vector immediate matching and emission
9be1d79a33 hw/nvme: fix broadcast fdp events handling
d283d7d958 hw/nvme: fix fdp reclaim unit accounting
4c3ba109cb hw/nvme: reject fdp.runs smaller than the lba data size
0813d409ef hw/nvme: verify source and destination lba size for copy
1ba5e7f703 hw/nvme: clear interrupts on controller reset
f63c9ea808 hw/nvme: fix missed CQ updates
405b0a2f19 hw/nvme: prevent cq_pending underflow
ead91b3001 docs/about/deprecated: Add missing "since" marker for OABI/NWFPE
3815b380fe hw/net/eepro100: fix use-after-free on reset after hot-unplug
301fe35972 net: Pad short packets consistently regardless of backend
3e7902ebea tests/qtest: Make netfilter tests accept padded ethernet packets
a451cf2ac6 hw/net/net_rx_pkt: Check for overflow in _net_rx_pkt_calc_l4_csu=
m()
249f1b0490 hw/net/net_tx_pkt: Sanity check L2+L3 header len in net_tx_pkt_p=
arse_headers()
674b725d9a hw/net/net_tx_pkt: Sanity check virt hdr len in net_tx_tcp_fragm=
ent_init
6b6eb93c1d hw/net/net_tx_pkt: Sanity check GSO headers in net_tx_pkt_build_=
vheader()
179340b151 include/net/eth.h: Make eth_get_l2_hdr_length_iov() check protoc=
ol
534ea6aa7b net/eth.c: Tighten size checks in eth_get_l3_proto()
6e5784fb2b net/eth.c: Harden _eth_tcp_has_data() against short lengths
42609f1aa8 net/eth.c: Move the Routing Header Hdr Ext Len check
9b0a1c31e1 net/eth.c: In eth_parse_ipv6_hdr(), fix check of input size
5eb21ccf2b net/eth.c: In eth_get_protocols(), don't report SCTP header off =
end of packet
fd2dfd649e net/eth.c: In eth_get_protocols(), don't report TCP data offset =
off end of packet
f95de9023d net/eth.c: Check for undersized IPv4 headers in eth_get_protocol=
s()
b1bf74c98c net/eth.c: Check for undersized L2 headers in eth_get_protocols(=
)
fa5c62e6b8 hw/net/net_rx_pkt: Handle bogus l4hdr_off when validating SCTP c=
hecksum
2c1ad49616 hw/core/qdev-properties-system.c: Don't leak str in set_drive_he=
lper()
e8fee690bb hw/intc/arm_gicv5: Use correct type for value in lpi_cache_get_h=
ppi()
6b3ae8caea iotests: Add another nbd-robustness test
3acea01a25 nbd/server: Reject rather than assert on non-compliant NBD_OPT_S=
ET_META_CONTEXT
bc9d094ecf iotests: Add new nbd-robustness test
59a9cfd6a4 nbd/server: Reject rather than assert on non-compliant BLOCK_STA=
TUS
b60dd8776f iotests: Refactor python NBD server setup
b09f928e96 docs: Mention security considerations for NBD
d9f56b5742 spapr-vscsi: clamp adapter info DMA write length to struct size
539984108c block/vhdx: Prevent out-of-bounds BAT accesses with malicious vh=
dx files
bd67b62a01 iotests/290: add 'discard' and 'write -z -u' case with a snapsho=
t
d5224415b8 qcow2: fix snapshot data corruption with discard-no-unref=3Don
7fb95b6854 iotests/290: add test case to check 'discard-no-unref' option be=
havior
0c63e83513 block/vmdk: Avoid overflowing multiplication in vmdk_open_vmdk4(=
)
08e154dd4f block/vmdk: Reject a zero cluster_sectors parameter
a73c3aa027 block/vmdk: Use larger types for byte counts in vmdk_read_extent=
()
57c227e91c block/vmdk: Avoid reading off the end of descriptor memory
2f04bd7f78 block/vmdk: Avoid assertion if image file has no extents
2138d3c95f target/riscv: Fix CPU state access on big-endian hosts
c8a1f06a5c target/arm: Clear the local monitor on AArch32 (v8) exception re=
turns
ca14d15ead hw/intc/arm_gic: do not hardcode GICv2 minimum binary point
3746abbaa0 hw/intc/arm_gic: move num-priority-bits check
b8ece73731 arm/cpu: fix GIC v3 flag for a64fx
e9ff981261 target/arm/ptw: check XN for ARMv6 in get_S1prot()
4512871922 virtio-net: validate IHL in virtio_net_rsc_extract_unit4 before =
use
33e3b2667c target/loongarch: Clear PAGE_READ when PTE.NR is set
ac97a85e8e target/loongarch: Fix memory access address with fldle
1a1441fc6c target/i386/tcg: reject VEX.NP for MMX instructions
ec7f5d2f52 pcie_sriov: fix null pointer dereference when initializing PFs i=
n a system with user and device created VFs
0fd737b1ac pcie_sriov: perform additional checks after pci device realizati=
on
7ea5b00371 pci: fix null pointer dereference on pci device registration fai=
lure
11ecc538c5 pcie_sriov: register user created virtual function before realiz=
ing it
8f49ce44d5 tests/qtest/usb-hcd-xhci: test Address Device with an unreadable=
 DCBAA
735d540467 hw/usb/hcd-xhci: fail Address Device when the DCBAA entry is unr=
eadable
27775ff442 usb-host: reset the open retry count after a successful open
ade4ee37c5 target/arm: hold bql when SEV sets the event_register
38bf3bdc5f target/arm: For linux-user, prioritize PC misalignment fault ove=
r insn abort
58cc2b0e31 hw/dma/xlnx_dpdma: Don't allow DMA off end of host buffers
ca1ac0bca1 s390x/pci: Change reset method from legacy to resettable exit
5d85148463 s390x/pci: Free FMB timer on zPCI device unplug
b4d0b32156 qga: set FreeBSD virtio-serial channel to raw mode
8b123e37e9 qed: fix incorrect denominator in qed_bytes_to_clusters() (CVE-2=
026-118594)
66463e0734 accel/tcg: Do not flush and retry in place in tb_gen_code
7fcdad376b target/hppa: Use 32-bit load of PSW in rsm and ssm
17e19e1335 hw/ufs: Check the PRDT size against the transfer length of the C=
DB
2773ed7bac hw/ufs: Pass SYNCHRONIZE CACHE(16) to scsi-hd as SYNCHRONIZE CAC=
HE(10)
91f17cc33d hw/ufs: Fail SCSI commands that move data without a PRDT
b795f61dfe hw/cxl: destroy primary CCI before re-initialization on reset
198700abee qga/vss: fix provider handling of snapshots
86bf4cc374 hw/net/cadence_gem: Check guest-provided queue numbers in screen=
ing registers
86dfb2b66f hw/net/can/flexcan: Fix FLEXCAN_CRCR_MBCRC definition
1ae7603290 hw/pci-host/aspeed_pcie: Fix global MSI setting during class ini=
tialization
585495d235 hw/arm/imx8mm-evk: Fix reference count of SoC object
e061425b79 hw/watchdog/wdt_imx2: Clear WDT lock on reset
94281be842 hw/watchdog/wdt_imx2: Fix handling of write one once WCR bits
fc6781e454 hw/watchdog/wdt_imx2: Preserve own locked bits in WCR
2a2477f04c hw/sd/sdcard: Keep high-capacity memory blocks at 512 bytes
fbcd991c9e hw/pci-host/pnv_phb4: fix guest-triggerable abort on 8-byte conf=
ig access
b5a937568c target/riscv: fix uninitialised upper half in pmu_timer_trigger_=
irq()
900493d1f8 hw/riscv/riscv-iommu: fix entry leak with ioatc-limit=3D0
0c4de34737 linux-user: Use QemuSemaphore to wait for clone child thread
ce0b7658ed s390x/pci: reclaim DMA slots upon IOMMU disable
0570063df5 linux-user/loongarch64: In extframe_alloc, align before subtract=
ing sctx_info size
fa8439a94e target/s390x: mark feats dependent on deprecated feats as deprec=
ated
56129c6b0d target/s390x: externalize feat dependency array

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../qemu/{qemu-native_11.1.3.bb =3D> qemu-native_11.1.4.bb}     | 0
 ...u-system-native_11.1.3.bb =3D> qemu-system-native_11.1.4.bb} | 0
 meta/recipes-devtools/qemu/qemu.inc                           | 2 +-
 ...qemu-Add-addition-environment-space-to-boot-loader-q.patch | 2 +-
 ...target-riscv-extract-sfence_vma_allowed-from-helper_.patch | 2 +-
 ...ui-sdl2.c-force-disable-SDL_HINT_VIDEO_X11_FORCE_EGL.patch | 2 +-
 .../qemu/qemu/0002-apic-fixup-fallthrough-to-PIC.patch        | 2 +-
 .../qemu/0002-target-riscv-add-helper_tlb_flush_page.patch    | 2 +-
 ...target-riscv-use-a-targeted-TLB-page-flush-for-sfenc.patch | 2 +-
 .../qemu/0004-qemu-Do-not-include-file-if-not-exists.patch    | 4 ++--
 ...qemu-Add-some-user-space-mmap-tweaks-to-address-musl.patch | 2 +-
 .../qemu/qemu/0006-qemu-Determinism-fixes.patch               | 2 +-
 ...tests-meson.build-use-relative-path-to-refer-to-file.patch | 2 +-
 ...Define-MAP_SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch | 2 +-
 .../qemu/0010-configure-lookup-meson-exutable-from-PATH.patch | 2 +-
 ...qemu-Ensure-pip-and-the-python-venv-aren-t-used-for-.patch | 2 +-
 meta/recipes-devtools/qemu/{qemu_11.1.3.bb =3D> qemu_11.1.4.bb} | 0
 17 files changed, 15 insertions(+), 15 deletions(-)
 rename meta/recipes-devtools/qemu/{qemu-native_11.1.3.bb =3D> qemu-native_=
11.1.4.bb} (100%)
 rename meta/recipes-devtools/qemu/{qemu-system-native_11.1.3.bb =3D> qemu-=
system-native_11.1.4.bb} (100%)
 rename meta/recipes-devtools/qemu/{qemu_11.1.3.bb =3D> qemu_11.1.4.bb} (10=
0%)

diff --git a/meta/recipes-devtools/qemu/qemu-native_11.1.3.bb b/meta/recipe=
s-devtools/qemu/qemu-native_11.1.4.bb
similarity index 100%
rename from meta/recipes-devtools/qemu/qemu-native_11.1.3.bb
rename to meta/recipes-devtools/qemu/qemu-native_11.1.4.bb
diff --git a/meta/recipes-devtools/qemu/qemu-system-native_11.1.3.bb b/meta=
/recipes-devtools/qemu/qemu-system-native_11.1.4.bb
similarity index 100%
rename from meta/recipes-devtools/qemu/qemu-system-native_11.1.3.bb
rename to meta/recipes-devtools/qemu/qemu-system-native_11.1.4.bb
diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qe=
mu/qemu.inc
index e16fd86c91..0c2a6b7a4b 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -43,7 +43,7 @@ SRC_URI =3D "https://download.qemu.org/${BPN}-${PV}.tar.x=
z \
 UPSTREAM_CHECK_URI =3D "https://www.qemu.org"
 UPSTREAM_CHECK_REGEX =3D "qemu-(?P<pver>\d+(\.\d+)+)\.tar"
=20
-SRC_URI[sha256sum] =3D "5a8289c7940dc77d3873c81a6c29ba3afe1446fc9d36e77fa1=
658cdbecb84b22"
+SRC_URI[sha256sum] =3D "2ec793f6eb71425797906837e05f7539df2ba580810d5bcfcb=
b06f2dc9b07458"
=20
 CVE_STATUS[CVE-2007-0998] =3D "not-applicable-config: The VNC server can e=
xpose host files uder some circumstances. We don't enable it by default."
=20
diff --git a/meta/recipes-devtools/qemu/qemu/0001-qemu-Add-addition-environ=
ment-space-to-boot-loader-q.patch b/meta/recipes-devtools/qemu/qemu/0001-qe=
mu-Add-addition-environment-space-to-boot-loader-q.patch
index 0d86bb0257..3b87de9b7f 100644
--- a/meta/recipes-devtools/qemu/qemu/0001-qemu-Add-addition-environment-sp=
ace-to-boot-loader-q.patch
+++ b/meta/recipes-devtools/qemu/qemu/0001-qemu-Add-addition-environment-sp=
ace-to-boot-loader-q.patch
@@ -1,4 +1,4 @@
-From f6981f9aedd718c2f908a91be70bb58c9473eaa0 Mon Sep 17 00:00:00 2001
+From c08c57bc9bbe6992c94ba4b75834c66481a50731 Mon Sep 17 00:00:00 2001
 From: Jason Wessel <jason.wessel@windriver.com>
 Date: Fri, 28 Mar 2014 17:42:43 +0800
 Subject: [PATCH] qemu: Add addition environment space to boot loader
diff --git a/meta/recipes-devtools/qemu/qemu/0001-target-riscv-extract-sfen=
ce_vma_allowed-from-helper_.patch b/meta/recipes-devtools/qemu/qemu/0001-ta=
rget-riscv-extract-sfence_vma_allowed-from-helper_.patch
index f7442f49d1..83abf1c193 100644
--- a/meta/recipes-devtools/qemu/qemu/0001-target-riscv-extract-sfence_vma_=
allowed-from-helper_.patch
+++ b/meta/recipes-devtools/qemu/qemu/0001-target-riscv-extract-sfence_vma_=
allowed-from-helper_.patch
@@ -1,4 +1,4 @@
-From d8aae0e53cee8810167f7718704e2adcd67b1f0f Mon Sep 17 00:00:00 2001
+From 526adac7781d1a11e38ea2e9b9945a4119ada073 Mon Sep 17 00:00:00 2001
 From: Trevor Gamblin <tgamblin@baylibre.com>
 Date: Mon, 24 Aug 2026 17:54:21 +0000
 Subject: [PATCH] target/riscv: extract sfence_vma_allowed() from
diff --git a/meta/recipes-devtools/qemu/qemu/0001-ui-sdl2.c-force-disable-S=
DL_HINT_VIDEO_X11_FORCE_EGL.patch b/meta/recipes-devtools/qemu/qemu/0001-ui=
-sdl2.c-force-disable-SDL_HINT_VIDEO_X11_FORCE_EGL.patch
index 52dfb2a241..0f22b92578 100644
--- a/meta/recipes-devtools/qemu/qemu/0001-ui-sdl2.c-force-disable-SDL_HINT=
_VIDEO_X11_FORCE_EGL.patch
+++ b/meta/recipes-devtools/qemu/qemu/0001-ui-sdl2.c-force-disable-SDL_HINT=
_VIDEO_X11_FORCE_EGL.patch
@@ -1,4 +1,4 @@
-From b5dd7847f0bd0f527b5ff9c9f69df5cd80108287 Mon Sep 17 00:00:00 2001
+From 628ed6e4a2ae9121171ff3fef90a4507b10b43a9 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Wed, 10 Jun 2026 15:00:26 +0200
 Subject: [PATCH] ui/sdl2.c: force-disable SDL_HINT_VIDEO_X11_FORCE_EGL,
diff --git a/meta/recipes-devtools/qemu/qemu/0002-apic-fixup-fallthrough-to=
-PIC.patch b/meta/recipes-devtools/qemu/qemu/0002-apic-fixup-fallthrough-to=
-PIC.patch
index 846164c835..c1720bf173 100644
--- a/meta/recipes-devtools/qemu/qemu/0002-apic-fixup-fallthrough-to-PIC.pa=
tch
+++ b/meta/recipes-devtools/qemu/qemu/0002-apic-fixup-fallthrough-to-PIC.pa=
tch
@@ -1,4 +1,4 @@
-From 8f0419ee02d265c0c92686b88053f08a99d113bf Mon Sep 17 00:00:00 2001
+From 2c9e240e49a3a42c51e702cd2af3365eef040fcf Mon Sep 17 00:00:00 2001
 From: Mark Asselstine <mark.asselstine@windriver.com>
 Date: Tue, 26 Feb 2013 11:43:28 -0500
 Subject: [PATCH] apic: fixup fallthrough to PIC
diff --git a/meta/recipes-devtools/qemu/qemu/0002-target-riscv-add-helper_t=
lb_flush_page.patch b/meta/recipes-devtools/qemu/qemu/0002-target-riscv-add=
-helper_tlb_flush_page.patch
index 9b29acb973..ba21a36873 100644
--- a/meta/recipes-devtools/qemu/qemu/0002-target-riscv-add-helper_tlb_flus=
h_page.patch
+++ b/meta/recipes-devtools/qemu/qemu/0002-target-riscv-add-helper_tlb_flus=
h_page.patch
@@ -1,4 +1,4 @@
-From a6da8e0d87a06e2ed39e3fe37693fb3335a3bb39 Mon Sep 17 00:00:00 2001
+From d43f3aa4c537e2bbb649cec6ed9fda9f21d0bf9c Mon Sep 17 00:00:00 2001
 From: Trevor Gamblin <tgamblin@baylibre.com>
 Date: Mon, 24 Aug 2026 17:54:45 +0000
 Subject: [PATCH] target/riscv: add helper_tlb_flush_page()
diff --git a/meta/recipes-devtools/qemu/qemu/0003-target-riscv-use-a-target=
ed-TLB-page-flush-for-sfenc.patch b/meta/recipes-devtools/qemu/qemu/0003-ta=
rget-riscv-use-a-targeted-TLB-page-flush-for-sfenc.patch
index a20a19a674..c5cd9f901d 100644
--- a/meta/recipes-devtools/qemu/qemu/0003-target-riscv-use-a-targeted-TLB-=
page-flush-for-sfenc.patch
+++ b/meta/recipes-devtools/qemu/qemu/0003-target-riscv-use-a-targeted-TLB-=
page-flush-for-sfenc.patch
@@ -1,4 +1,4 @@
-From e53b203900cd5d04ac938b1ff4643667b6b63efa Mon Sep 17 00:00:00 2001
+From cc236b32a32c4ad7374c665329ae84381f4ea793 Mon Sep 17 00:00:00 2001
 From: Trevor Gamblin <tgamblin@baylibre.com>
 Date: Mon, 24 Aug 2026 17:55:00 +0000
 Subject: [PATCH] target/riscv: use a targeted TLB page flush for sfence.vm=
a
diff --git a/meta/recipes-devtools/qemu/qemu/0004-qemu-Do-not-include-file-=
if-not-exists.patch b/meta/recipes-devtools/qemu/qemu/0004-qemu-Do-not-incl=
ude-file-if-not-exists.patch
index aef0adbb72..0ea4c4be50 100644
--- a/meta/recipes-devtools/qemu/qemu/0004-qemu-Do-not-include-file-if-not-=
exists.patch
+++ b/meta/recipes-devtools/qemu/qemu/0004-qemu-Do-not-include-file-if-not-=
exists.patch
@@ -1,4 +1,4 @@
-From d0aa68698cf780fac8be2b05a422a85b33b7d57a Mon Sep 17 00:00:00 2001
+From 22780a91b5f681c224494d03a12f38e334eaf5b0 Mon Sep 17 00:00:00 2001
 From: Oleksiy Obitotskyy <oobitots@cisco.com>
 Date: Wed, 25 Mar 2020 21:21:35 +0200
 Subject: [PATCH] qemu: Do not include file if not exists
@@ -16,7 +16,7 @@ Signed-off-by: Sakib Sajal <sakib.sajal@windriver.com>
  1 file changed, 2 insertions(+)
=20
 diff --git a/linux-user/syscall.c b/linux-user/syscall.c
-index 9f454502c..99d433cea 100644
+index 2837835dd..ce2748b16 100644
 --- a/linux-user/syscall.c
 +++ b/linux-user/syscall.c
 @@ -117,7 +117,9 @@
diff --git a/meta/recipes-devtools/qemu/qemu/0005-qemu-Add-some-user-space-=
mmap-tweaks-to-address-musl.patch b/meta/recipes-devtools/qemu/qemu/0005-qe=
mu-Add-some-user-space-mmap-tweaks-to-address-musl.patch
index 76220fa21e..71e28e53ae 100644
--- a/meta/recipes-devtools/qemu/qemu/0005-qemu-Add-some-user-space-mmap-tw=
eaks-to-address-musl.patch
+++ b/meta/recipes-devtools/qemu/qemu/0005-qemu-Add-some-user-space-mmap-tw=
eaks-to-address-musl.patch
@@ -1,4 +1,4 @@
-From b0aea2f36b662c3089f509bfdfcfb526a11a5a8d Mon Sep 17 00:00:00 2001
+From 7dd7689842760563a496fd2143dffc0c50e849e9 Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Fri, 8 Jan 2021 17:27:06 +0000
 Subject: [PATCH] qemu: Add some user space mmap tweaks to address musl 32 =
bit
diff --git a/meta/recipes-devtools/qemu/qemu/0006-qemu-Determinism-fixes.pa=
tch b/meta/recipes-devtools/qemu/qemu/0006-qemu-Determinism-fixes.patch
index d5f5d0ae63..f79f5946db 100644
--- a/meta/recipes-devtools/qemu/qemu/0006-qemu-Determinism-fixes.patch
+++ b/meta/recipes-devtools/qemu/qemu/0006-qemu-Determinism-fixes.patch
@@ -1,4 +1,4 @@
-From a1e90f7dea2ec307ea7e3360ad83cfcb4198e3a9 Mon Sep 17 00:00:00 2001
+From 0e53ddd77f3e643c8fc481a40b9353e4032b506e Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Mon, 1 Mar 2021 13:00:47 +0000
 Subject: [PATCH] qemu: Determinism fixes
diff --git a/meta/recipes-devtools/qemu/qemu/0007-tests-meson.build-use-rel=
ative-path-to-refer-to-file.patch b/meta/recipes-devtools/qemu/qemu/0007-te=
sts-meson.build-use-relative-path-to-refer-to-file.patch
index 681f1b0d28..c27f1cd709 100644
--- a/meta/recipes-devtools/qemu/qemu/0007-tests-meson.build-use-relative-p=
ath-to-refer-to-file.patch
+++ b/meta/recipes-devtools/qemu/qemu/0007-tests-meson.build-use-relative-p=
ath-to-refer-to-file.patch
@@ -1,4 +1,4 @@
-From 87302d3f04a325002cb9af880e49c94bf37855f6 Mon Sep 17 00:00:00 2001
+From 6df80e04b667999912aeb0e29710f9d9213f84a3 Mon Sep 17 00:00:00 2001
 From: Changqing Li <changqing.li@windriver.com>
 Date: Thu, 14 Jan 2021 06:33:04 +0000
 Subject: [PATCH] tests/meson.build: use relative path to refer to files
diff --git a/meta/recipes-devtools/qemu/qemu/0008-Define-MAP_SYNC-and-MAP_S=
HARED_VALIDATE-on-needed-li.patch b/meta/recipes-devtools/qemu/qemu/0008-De=
fine-MAP_SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch
index 8e5b39596d..a3db5585b1 100644
--- a/meta/recipes-devtools/qemu/qemu/0008-Define-MAP_SYNC-and-MAP_SHARED_V=
ALIDATE-on-needed-li.patch
+++ b/meta/recipes-devtools/qemu/qemu/0008-Define-MAP_SYNC-and-MAP_SHARED_V=
ALIDATE-on-needed-li.patch
@@ -1,4 +1,4 @@
-From cfe68e5df5202b55225a607e85d9929835bd52fc Mon Sep 17 00:00:00 2001
+From 25726c315b87e400b32dcadf4f8627fc53dc9290 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Mon, 21 Mar 2022 10:09:38 -0700
 Subject: [PATCH] Define MAP_SYNC and MAP_SHARED_VALIDATE on needed linux
diff --git a/meta/recipes-devtools/qemu/qemu/0010-configure-lookup-meson-ex=
utable-from-PATH.patch b/meta/recipes-devtools/qemu/qemu/0010-configure-loo=
kup-meson-exutable-from-PATH.patch
index 01ce85c4b6..149e87e229 100644
--- a/meta/recipes-devtools/qemu/qemu/0010-configure-lookup-meson-exutable-=
from-PATH.patch
+++ b/meta/recipes-devtools/qemu/qemu/0010-configure-lookup-meson-exutable-=
from-PATH.patch
@@ -1,4 +1,4 @@
-From 98b273b23aa857f10a4c27c1e12ff4d682d6051b Mon Sep 17 00:00:00 2001
+From 99c16c1ac278ea5c54d438963dfdd64be911ac8c Mon Sep 17 00:00:00 2001
 From: =3D?UTF-8?q?Martin=3D20Hundeb=3DC3=3DB8ll?=3D <martin@geanix.com>
 Date: Wed, 22 May 2024 14:02:55 +0200
 Subject: [PATCH] configure: lookup meson exutable from PATH
diff --git a/meta/recipes-devtools/qemu/qemu/0011-qemu-Ensure-pip-and-the-p=
ython-venv-aren-t-used-for-.patch b/meta/recipes-devtools/qemu/qemu/0011-qe=
mu-Ensure-pip-and-the-python-venv-aren-t-used-for-.patch
index 24fae81263..a539f9fdcf 100644
--- a/meta/recipes-devtools/qemu/qemu/0011-qemu-Ensure-pip-and-the-python-v=
env-aren-t-used-for-.patch
+++ b/meta/recipes-devtools/qemu/qemu/0011-qemu-Ensure-pip-and-the-python-v=
env-aren-t-used-for-.patch
@@ -1,4 +1,4 @@
-From 72842f2d3c17a6fbad4b06c4927a7dc9ba637c85 Mon Sep 17 00:00:00 2001
+From a7f1896644a7110b473a007dbddebe1b8ecd2e64 Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Wed, 22 May 2024 13:58:23 +0200
 Subject: [PATCH] qemu: Ensure pip and the python venv aren't used for meso=
n
diff --git a/meta/recipes-devtools/qemu/qemu_11.1.3.bb b/meta/recipes-devto=
ols/qemu/qemu_11.1.4.bb
similarity index 100%
rename from meta/recipes-devtools/qemu/qemu_11.1.3.bb
rename to meta/recipes-devtools/qemu/qemu_11.1.4.bb

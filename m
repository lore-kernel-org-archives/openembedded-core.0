Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.32])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9634.1797597948756244804
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:45:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=NZdIF1Xn;
 spf=pass (domain: est.tech, ip: 52.101.65.32, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OJqEphXdgdra0Jxn3xzkI26eTDMsbMvoZGKI0jdO0ttJxOK+37hgtkSOqbZazRKTWhqcmTjyK0Y6qTrU/xV8OPytaBzfNXB6hdXB3I5YeQUfUFadRN/DFDS+e6eTZ74tbmWS3fi+7bhzoNeVpBZEpeuaO4bwIuXfNpSvY27Hj69H/1W3GTUFc2JKtC62Nc+yp+F8NQHUV2zak5WOGNFSapdPnUtJCfNzEpPd4dY1o74rEK+V4IGX0q0MDs3ktK8m+38zSOcr70kv9Zfp6mbHedyhN43ruH7fdZdsqqimXl7LQYA4AjxvfGnuEdqr3zA7qBCp73qQkVehO1+1RvGIFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5ky9mcsa9TiH2mCx6+BIkkI1PpBQ+coe7t0FsBlBvsc=;
 b=XOdaMIvyDWB8j0Ifz2y6xiXYU6cjbDL/4eO4JYPia0NmifLUihcpzudQiXMQIerZCGWB7hjD2c37Nyh+Zg8bb+GPDDZxyn/cRQ1iH3zGA11qloSaDyI/q0LR4VSc1Czpz5WgzMCPihI5J7WmOuBPE4V8ZN/sGQ3T2UR6yx09FV0P8mxNF03AFz8Zlu5oA3m4ak9lTuw5r5eEuh4uBZpGZyHpyBCoouNRS0GcQVExBYlrcmpvNOd7VwrP4e3wzaJEIzOiPkVo1rDqY/u653l9ly8mAZGkI7RoSwn+uYN2MxaoxWiy0bugU86KSaZsF5ER7tiV7TlHscUyeWrTZ0egIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5ky9mcsa9TiH2mCx6+BIkkI1PpBQ+coe7t0FsBlBvsc=;
 b=NZdIF1XnpQvV+f27P2w+N1BjYBf6I5pBvBHpKy7/bFor9kgYiJEXssMjUYg5kGb+TIJ7+g+K9uV0MY6lL6eyfZ7AY4VDMnlmJCz/tTX4ZxxFkHrLRe2rgeFmtx93Fiz3eeE4DfnqP7EabYb+5ppfJS0UNeCl4wNgZM+B5dxtmps4V6PmCjGdlq4nD4Fk0EL89wV0lh9mcxJcSoyrxKMg/mHjNBwn35qVBBNvJNUw2tjDNLUzMJKfMzI4avTLGY31EI39lWyFo5r46rLVqrqGULy+L7DDsh94DqmSauJWV9mtGwk5c09/u3zDLjPrYabrAg0OpwuTlzUvmZTWnxA5Fw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI0P189MB3149.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 12:45:41 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:45:41 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH 4/8] lttng-tools: upgrade 2.13.13 -> 2.13.15
Date: Fri, 18 Dec 2026 13:45:14 +0100
Message-ID: <20261218124518.54785-5-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
References: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0267.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:37c::7) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI0P189MB3149:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2fc039b3-5f16-4320-b525-676e7effd70a
request-id: 2303ffe7-08de-4fe5-e320-08df5d04d2f1
X-MS-Office365-Filtering-Correlation-Id: 2303ffe7-08de-4fe5-e320-08df5d04d2f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|261022105027099003|10067099003|261028144727099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|56012099006|6133799003|5023799004|12006099003|11063799006;
X-Microsoft-Antispam-Message-Info: 79dnVX2cPoT2Yp/+8IM43mrNHoB9T5UQWGkB5AKZ6pqWQX+kBmR9UENL8y/wW9HincQkjP6BO75uFTSihbQ5/P8vtyPdmx5U80rWUG5853+sg8CVH4ASGdjcpk7i1ayeqmgTEHp9OOeC0uMQoqcSJvZcc5qIW5x41woP1+LYrGbwDCRtooxmUQUTsrBibPZqR+ErYeaNBBRlip2sknB3D1bNGaHXWndkEGHprWJMaqUoSLrEOotr7faCjV0hQ5fwv+QYF6HyhJPF9UihzUjyDQdXp/H/86DSFqscrZznuPfBFF2qr74D7G4ANuTy4ICLLjw2mgPivPAJy1IE1k+qKxshG3ZCPquVjKlKWK7mWjLlzJzjV/rVm96NshxoXWh1WADdxTsDNSXBRkEDEpcQxmOKsFy9Q2b2nCVFhzm+pmDlrcSd44NRUhovMY/dR08h8AP54TJO+pe2hBnaTjV8wnQg/XNSs06EQWteAiPpYpMQ/Su73pzM0GZqMcf+COLkYOq84oyms2c4HexxmWjX0KGPcZlWcYCSE0dEoc2ryEqrac6X1G8AHH1Hrh8N2XLjhVkOniJ94MWJK3WXyQ0nMqn/pZT35lNT2pzH3iE5Xpeb7dDkBHuDgAuYweF4qq6Z
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(261022105027099003)(10067099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(56012099006)(6133799003)(5023799004)(12006099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0gyKGkjNcYpfREyqSNwNkC+I3GWZFdan0Ii+VnZ8WeDbaF9GQdLbTLPQ13sK?=
 =?us-ascii?Q?cdclAgowi/y45ilZuYyyHdzvruo1cVRyUCY6zlPU81Su66Db27nv5U8A5e4M?=
 =?us-ascii?Q?Ae32lbCwT1Upwo5wwA2s8sEzh4yhTbO5lvBEE/ANCUGGdMnxxp24vTgofARd?=
 =?us-ascii?Q?gl7pJKar4eyIpSqyefEA17Vc34dlBNpNAfeb2cHxmsrjCzEYzZEqbUvtS0Hq?=
 =?us-ascii?Q?X+me3MPL/A/LBE4N4fOUjT2mkNZLz/uWGgpKGzjTDeb9Qob83Ek1WUiYXC1R?=
 =?us-ascii?Q?FvAuZwUKoBQ2AVVL39WOL9i8+aXu1MM1KwD1vkaobxTR4e87pkzhlvXJFNQf?=
 =?us-ascii?Q?IQZTKTrpg3u+vL620CkaJLhVJA8nnyZzdS6/Fv1sF5otFaylVwWTlNYJcm7w?=
 =?us-ascii?Q?NlK/C+wJRgc9l9E0VvFD+eE7mK1U9/CT+QkD/qtBcaZuXEtZOMzvNz7FdeBb?=
 =?us-ascii?Q?GVBKtlFkViKc/93BStQ0ZBHGxlzMA/NKBOnUTfdEqtVRRIMkv0EZEwOQnR0K?=
 =?us-ascii?Q?01anh+AdL7BsiNi1uIaVtqkYHQIjH47wKS96KqyaG4kpfVnb5H5hEIWZZeJE?=
 =?us-ascii?Q?ysHtsvzQxnPYF6qNhdWOd+8wd7rWsTUN4eZ03aqozyIPpOJvnUrupPxcOnFf?=
 =?us-ascii?Q?Yry+7bC03XbliUV8AiiwCsvnMb7hytyL/CSh5y1/1AG2YOaqjw5qxsd2LO24?=
 =?us-ascii?Q?TxlMrzf95//QBNrCvtnpCeKOU2PpqN9nNGZ2VsUipLY65wm5oVG11l5PpnFg?=
 =?us-ascii?Q?sDnJsAE3TAQgTdNMLGh8Xvdf39vizffnHIld7UlG09fPtQcM8+BjuAL4/xQ3?=
 =?us-ascii?Q?fP6FvLIpMK6LaP8pczighYWaOi9bt9KF97WGPtIQsepX6c2eaUcyRZklPwbP?=
 =?us-ascii?Q?rpWkQpEwd4yu1UKg1n7muhFGrPoLagrwMZ4nODxxUUR0HGJjIxKVT1CfAOT3?=
 =?us-ascii?Q?ZtpaBigbh0wK905J+8IHlTNoICpGBtP0TPOzdZ6bNdg0+rTR4VEV2y6SB4hp?=
 =?us-ascii?Q?n2XOHO8rYkvJIVahf3fvYypxqjpuLagwk0cB77dsCrkqnCy1jTN6q9DJkmFP?=
 =?us-ascii?Q?wMh+N7E0z+6qpJp2Px/QmTtbetI3auY+MJSGSjOVKFzkCmUASyWKFqOPl9H+?=
 =?us-ascii?Q?MJKpifwVBJtaEUfVbWJcw94cGXqit1ouNZmEHrsbUTywZIPJTBsXYYV43g/a?=
 =?us-ascii?Q?bopD821nzlTTSoGj3lIrpq5OUBnEKQCjn274yZg+A6PAk75ghLr3CO5PTJFX?=
 =?us-ascii?Q?XghIQPgeb7srdcSnB2KL9/0MAeoCHxm2rLxUc9lmNWmm/SfI/K+vjAtb047I?=
 =?us-ascii?Q?uzkyx5tQaLTPEmwtWZPa+WaPoOzk/wz9oF89Z/8NICHphTjwNC3QFcpWHe+v?=
 =?us-ascii?Q?kQfd/uC/Fo/nJFpcCW/uuKyr1ox8TQ+z6RF0YyzFHHaPeyrl1Ygdwbnos9E2?=
 =?us-ascii?Q?rFNilf5QeLxTDiEigZPVpu+O9nXTX0WStnYl/qQWekt87TGSzbG98DEIesbc?=
 =?us-ascii?Q?1LhlwT6flukgRvtyiT1f0tTaDePohrwB/JILmYain0g5pUxhYNjsxWiLZIyj?=
 =?us-ascii?Q?HBHTG8wDfgc5v5ustHaHsJHf27vM3z0PGW+/EpZP5vn7uPf0MQUYZ0kcky2e?=
 =?us-ascii?Q?w/GZkmkv6mbqszRA5flll27E6hk5LlnAN3CSaHPBvWMfOVBmii4QX6jx/xD7?=
 =?us-ascii?Q?JCQa6pVPnBbMRgH/s601MI0NXrQ8c9vkavWcPrj9hiBzAhMbcunGwfoSK2jI?=
 =?us-ascii?Q?czQrnhykXw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2303ffe7-08de-4fe5-e320-08df5d04d2f1
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:45:41.1736
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aPyjuIcpyLNMkb9VwY6kS/huZAUfyK2mM5tzu5VSlBTZVGXQBuv/aF9G820fOt8r1TQ6QcyESMUg4IkOVQJuRaieSoEEk7gBatNfHo8+7FE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3149
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 12:46:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253295
Content-Type: text/plain; charset="utf-8"

Release information: [1]

2025-04-11 lttng-tools 2.13.15
	* Fix: build with urcu 0.15 on 32bit archs with 64bit time_t
	* Tests: Make notifier discard count test more robust
	* Fix: Update lttng-modules load list
	* Fix: sessiond: notification-thread: add to pollset fails silently
	* Fix: path: handle truncation in utils_partial_realpath()
	* Fix: sessiond: assertion on inconsistent filter bytecode and expression
	* Fix: uprobe event-rule: logging mentions pattern instead of name
	* Fix: relayd: leaked socket for live connections
	* Fix: unload all kernel modules on sessiond exit
	* lttng: Warn on session start when client-visible shm path is too small
	* lttng-ctl/lttng: Move enable-channel memory check to client
	* lttng-ctl: Use max possible CPUs for per-CPU memory estimation
	* common: Add helper to get max possible CPU count
	* lttng-ctl: Mark random seed helpers as hidden
	* lttng-ctl: Mark notification-internal symbols as hidden
	* Fix: sessiond: size-based kernel rotation doesn't trigger
	* Fix: Close per-process event notifier error accounting fds on
	  registration

2024-08-22 lttng-tools 2.13.14
	* Fix: Do not null out lttng_consumer_stream channel on deletion
	* Fix: Crash when unregistering UST apps during shutdown
	* lttng-ctl: Hide symbol introduced by fix

[1] https://github.com/lttng/lttng-tools/blob/v2.13.15/ChangeLog

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../lttng/{lttng-tools_2.13.13.bb =3D> lttng-tools_2.13.15.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-kernel/lttng/{lttng-tools_2.13.13.bb =3D> lttng-tools_=
2.13.15.bb} (99%)

diff --git a/meta/recipes-kernel/lttng/lttng-tools_2.13.13.bb b/meta/recipe=
s-kernel/lttng/lttng-tools_2.13.15.bb
similarity index 99%
rename from meta/recipes-kernel/lttng/lttng-tools_2.13.13.bb
rename to meta/recipes-kernel/lttng/lttng-tools_2.13.15.bb
index 174dec036e..236527638e 100644
--- a/meta/recipes-kernel/lttng/lttng-tools_2.13.13.bb
+++ b/meta/recipes-kernel/lttng/lttng-tools_2.13.15.bb
@@ -41,7 +41,7 @@ SRC_URI =3D "https://lttng.org/files/lttng-tools/lttng-to=
ols-${PV}.tar.bz2 \
            file://0001-Fix-rotation-destroy-flush-fix-session-daemon-abort=
-.patch \
            "
=20
-SRC_URI[sha256sum] =3D "ff5f4f00b081dac66092afe8e72b7c790670931cf1c1ee0dea=
a7f80fbc53883e"
+SRC_URI[sha256sum] =3D "96ea42351ee112c19dad9fdc7aae93b583d9f1722b2175664a=
381d2d337703c4"
=20
 inherit autotools ptest pkgconfig useradd python3-dir manpages systemd
=20

Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.63])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.75353.1797256165574728600
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 05:49:25 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Dnug5esQ;
 spf=pass (domain: est.tech, ip: 52.101.84.63, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ILwy3RlzOH3LEy9w7lzLx3+0rXWUTFYsts2ae0m2URznZ7NzpPBEXDYFFewFVvD5jnOcqdEQ4q6FLBiGZE7N6AQDsUf7A3hT7Bj4piZudhHNqiiMIyDEVZgSgxPFxuTDxQM94yI8TU0Gsejp+5xEZEciZaJSeDrkq31Tz23gEygquU+laVwndT/iVwYikWlK771vEwASM11BMmUHCUbxTRt7oBpdu/74PlJ7gpF0Fr0a617yDpNSbgmrATSElzl9Gec6QInvkWH6rQX9omv2sna52CmSeqX1Bmxf9BNYAOpUHSNDaccHmkv205RZLIKVHFtbY+VgQCv/OvMaHGNH5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+E3P5iTfMhVGqInvg9jtWcVK3lqK4jkoW171eBhrKj4=;
 b=CtsROLahe6SQSws8mHKIx0hYpaHc41/G6ncs2g2bCZ742FMYatHSAvF6+pWu9lvoKO0wPRhD91Gf/GrVRkSNhhskYaFYaR+M17DHQ/6kbxV3+mbRu7uFHt+k3+XBjjL2IJWJCNIh7/u8bsZ0QsPywrXLEgPy/KNm4BDb+cIMrD1ci8yVT5Hdl1C86FnO1qqaiq1Z3XTjW72fDN8+VwVN8clFFDIRceWsKzDNkcumuiY1iwE/kpE9uS1/4VKSEF8RR6prNrbihx6t0Oz8qIQy5xBADnrdKsL/pDXq+kRqZcbzJL2V7dF/Krcf01gN7BXo5K222zr02HpxEHLTDSSZMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+E3P5iTfMhVGqInvg9jtWcVK3lqK4jkoW171eBhrKj4=;
 b=Dnug5esQrE25SSBM5cNBZofOUj5T24Os6eecMokw4p82oA5V+gFvVgqyeJpsq90jULV9xvsFtMzXMFuXkTi/oA38dvA9hoW8RRGccN2q9xeZXPtFgc64yHfao2mu7U8i3pNwRima1QcfK2hvdFuVBTIguRf5OTZPYjYwceeG2dWRFOSEfkYpJbdVyWAdNXN2kt+OpPNpuCmNG3kQaOEyNpQCoq9ui1RtOmlkQXo2M6qPKGNJjQX+JGeshuSu7+k2n99R2Hru65MrnZzr+Sq/0tFuLXx/5GwUhxk8ou9QgEmp6xHhBV7oDEWZAktdQA8S0wIv1fRaQ9qenbxrxaQtvw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AM8P189MB1316.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 13:49:11 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:49:11 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Subject: [PATCH 0/6] kea: harden kea DHCP server
Date: Mon, 14 Dec 2026 14:48:36 +0100
Message-ID: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3YzEopTUvPjs1ERdw5RUU7NUc5NEM7M0JaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaABThQ7NuAAAA
X-Change-ID: 20261211-harden_kea-1de56e74a66f
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797256146; l=2215;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=6EPJHU0dJQZsISE/S+CRAm7obVIRhC1ErBy5ucSAv9A=;
 b=UF/LU0Anc63jDp4Dn5o2+3bhHcoNuiqXvmazywSRBUCmu+r2vDV9jpbLrYNW2TJMuiwvAGjT1
 5WBxIJNBo2DDcdZNQnytll63vAqdy3OKlkpOAYOvdU8FFCbuzFzyYgE
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO4P123CA0570.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:276::14) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AM8P189MB1316:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9ed78581-6af2-4a25-b7e4-b901f58c1306
request-id: e22a7474-4fae-4a0f-d6bd-08df59e9086f
X-MS-Office365-Filtering-Correlation-Id: e22a7474-4fae-4a0f-d6bd-08df59e9086f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|10070799003|376014|1800799024|23010399003|366016|56012099006|11063799006|261009223027099003|6133799003|18002099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261022113327099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: KsV46nUrjYtZbfL1i6C3IqREhDjoPi/2AKlqqJq4Vky40mtujBJ3HuPqjfHyt/8810hNXumCDk3ZsbQ3kPUkqSpfE8ZDMVfR/jwg/ivhGihUSehXeuAPzp/UkFHltzFNGJ6n6Vboxi2anCCBAw1rZTx4xOi40d7McUVHd7QLRfkgvMt3W/2dzCrPLwbiv2odIeEFn/2TKT025Vm6NSXw1fcHe3rXfKUfx4k3eYLEpYwwwZgxM152UFD1FrWqwxi9NFmRHeo1dSY8esP+09MRra3udO+gr1mTbzHDzfIGSNfhjGK+jvERFb/oOJJZ9ZLYC9aGn68NN6DpWtME85CmrsxGPmaLqX5lfQXS8jSbHPbJq8dFzdOWOD/yNChyRjHanw5QkKOQxoapKCPNHI36O/TAWYtPcV7LxKxzfc9s8WR2WpAd0tCGbkhSYxURZr4dMS5DwZkfKQQMCHLWFUpQyocQBBOYnoPKxstqAOnmcn3F4WvgVT0cf+RaIrnVuZX/SOt+aoZWkep+PPFZx05389V5tv4BhlJ+QOfU7XalI+14rXMJ9cZmakI4HXn7pV6Uu2/hBOHl33ZFGW3zCrCf4VsTZpQ/bt2FJjQpDhYWf1v6nVlmftdzmRPryQUAothY1f/wuobRY5uZqpf+BdWpT+/DC0z+/XdX9EnKmQp7e9I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022113327099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ubKHkxPndE8LGl90pydzWbK7vJJCLGhQ7jN1mKPPWUS/33dKsGsPiok3YwTr?=
 =?us-ascii?Q?6L89ylo5+YJYxJGZdzbj4BLq6cP2BBUeA6RcTpQXnuF0/r8+uWdK+588Zf3v?=
 =?us-ascii?Q?r+LsACl4kBKEqNizkVhvX/MSaCJKcBAYB5SdvD/houCn1aUpNwds58yZifBN?=
 =?us-ascii?Q?ES6HvJEVD0U1/7xT+9c26IeFoAsco6UWE29Um9DPdbVcdXPgKmiGSxu0Afn3?=
 =?us-ascii?Q?L0VcwjKYKyWYFEt+ugOIJSVq/SD3VlTFIwaMEO/w5x0JmC0rKnAR2gsE7QKc?=
 =?us-ascii?Q?Ke0NzTY9Vl6UXI+RpNC1/fv33lCW6cAxj2mFs8j9zy7qtaHnqQ4cnZ+AdWK/?=
 =?us-ascii?Q?tFNGG6xJFessZrOoldJNxlAX/RNYE4DeNRCNis8idQPKMJfbN07m7y9RujOw?=
 =?us-ascii?Q?KZwGWzBlhuJZHnKUTR7loX+bhc/dOUU9PRD689tyezYfG9bHcnfXowGAQ3Zu?=
 =?us-ascii?Q?wY+3yQrY3UOP5zgeonF9Va9CPUAjSK0g2xX4gfhzufV03U3I6oLRXQGgNB4F?=
 =?us-ascii?Q?hY5zDGKbHfC9pCD1ouD+XMwZJDTfIM7W19NEjKG14rrB8KuVjgr5BWyLUSVJ?=
 =?us-ascii?Q?rOPbwBR49tuO1rlrRhlzw+xo5coOS8EZxsBAVvwQbozhw/tkCuHFpuZX2CIr?=
 =?us-ascii?Q?UBNe72JwslRkQroDQu60A8O8JfcZim8x57nal0SYmg2v5SSiqUUeIrZ/vvTN?=
 =?us-ascii?Q?2P7xoQ9/hd23pVAFWrJ7/BhxdDsSkJoN5aw0+5hMOtGLHJoTWjSuAInWdjoy?=
 =?us-ascii?Q?2ui9u5ITog57Uw3+S6wQxNI6eRYFk33l+Km8UMnS4gT8hp8vRy2K0GY9NfUW?=
 =?us-ascii?Q?v2FlGntLaRblbkwBy7lE6rbEE/t8rk+5qg9R6VVtkZ2nXqhDYAIQNW0vlgWv?=
 =?us-ascii?Q?RAysVUEDA9hqS6yWNMy9HSKMnw1esaWD1nakt79/hYDLj6HvUUuIWZ8j5Ns+?=
 =?us-ascii?Q?uuMl16cfsRi4vGlmt2ZDACmeiqpGK1Pl/idhlIUyE2An+Di5tzKF3bxfAS7e?=
 =?us-ascii?Q?9INZUHGNmGTTfrx3RNXMvhfJZupqaUAKztyUCVhFkMKmrsVgTMUbvLKNh3bx?=
 =?us-ascii?Q?kf6/GpE8mLgru6TT21uLvsZ9c7catcNiRrrYtCF+GKvHg8TM9vp7uYiGwVLx?=
 =?us-ascii?Q?WC/hrY7STGn/CB/MDm+mvT535OgvtIQUPf0tbNh8DDlziDoZVBKhFadlNy2t?=
 =?us-ascii?Q?Zdz5NNFespqj9gB2jbq0bTdvG8G7T1VCsHjiOKxEnZo22m9W3E6RS7lR9sTZ?=
 =?us-ascii?Q?Tzjg1FmNQ7YViQo8W9IvIPHjn3tKiaDqRvUYpKgbMhFpjIcpAqZaB8tckrzM?=
 =?us-ascii?Q?mdC7oRkWY9kH/DtkBoTAlVL52vfk2IiNbsAXxWWkI4e7DwVaBhISgLphfTee?=
 =?us-ascii?Q?Ncev3/FwSya7EocbcizRj41B9lslw7pOOrXUDRW7x33zuxbeCmB1+3B9T8O0?=
 =?us-ascii?Q?NwVFgx5hJ6vlbcjFLVvJB/MuUDwjvmzzj/AZDdrUjiS1mipzeTe2FJZdHX0l?=
 =?us-ascii?Q?ewakTIyYXnx/URzLWDUlrQQkRTxqI4u0US7AhxShHOLNQ8lnjL6tJeYM3Uax?=
 =?us-ascii?Q?UGkm4GOqCBRJsAs9V2LmrxEVFTbyuvAtNuOXVrSpnh0f5ZAQ0hINUEGnBHeO?=
 =?us-ascii?Q?OwQTjXdQqw75PrxZIlBfj5wrQWzD6LJfDGRqajKDwjoTRGNl1vLWtJ7b9b/c?=
 =?us-ascii?Q?FX5PokeVv17bZd4n/8WbsRKnBI+d4wRXdgfAUU6mcIFsxxsJpXurmpQmUdON?=
 =?us-ascii?Q?IvdViOP9mUnq4m7uI12Tb0R64X62DEE+cYMi7BJ30oepGgvYAnzK0Z1dWbsp?=
X-MS-Exchange-AntiSpam-MessageData-1: iUK2J9qMBeikNg==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: e22a7474-4fae-4a0f-d6bd-08df59e9086f
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:49:11.5045
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oRdx1NjwMOtDzzPwNS/d957BwRwE8lfymwmpY5seORNBkZ7S2sokIZy3C1mg1pll4KMR1NvdU0DGSLk9awVZdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB1316
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 13:49:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252796

Start as non-root user, and grant limited default capabilities.

kea has a runtime API allowing daemon config writes, which is
adhered to.

There is also hook plugin architecture. Custom hooks, which might need
to work outside the allowed security policy. Such a bbappend=20
would need to relax the policy according to hook content.

Define the default security policy after the hooks supported by
openembedded via its default PACKAGECONFIG(static in this case)
sysvinit:s policy is limited to user+caps, due to init system
limitations.

Adds syscall filter @sandbox, which would allow the daemon to=20
restrict itself further, like dhcpd is planning to do.

Tested with runqemu (nographic snapshot slirp) for qemuarm64 against a
baseline build: no new failed units, service functional checks, restarts
and clean shutdown unchanged. The server starts, runs as kea with the
expected capabilities and writes its leases, pid files, sockets, logs
and supports config-write.=20

Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
David Nystr=C3=B6m (6):
      kea: fix the sysvinit volatile directories
      kea: run kea-dhcp4 unprivileged and harden the service
      kea: run kea-dhcp6 unprivileged and harden the service
      kea: run kea-dhcp-ddns unprivileged and harden the service
      kea: run the sysvinit daemons unprivileged
      kea: package kea-shell in kea-python

 .../kea/files/kea-dhcp-ddns-server                 | 15 +++++++++-
 .../kea/files/kea-dhcp-ddns.service                | 35 ++++++++++++++++++=
++++
 .../kea/files/kea-dhcp4-server                     | 15 +++++++++-
 .../kea/files/kea-dhcp4.service                    | 35 ++++++++++++++++++=
++++
 .../kea/files/kea-dhcp6-server                     | 15 +++++++++-
 .../kea/files/kea-dhcp6.service                    | 35 ++++++++++++++++++=
++++
 meta/recipes-connectivity/kea/files/kea.volatiles  |  5 ++--
 meta/recipes-connectivity/kea/kea_3.2.1.bb         | 19 ++++++++++--
 8 files changed, 167 insertions(+), 7 deletions(-)
---
base-commit: 3c0c9fea37b22807bc31f92ecfbe89e50ceb0428
change-id: 20261211-harden_kea-1de56e74a66f

Best regards,
-- =20
David Nystr=C3=B6m <david.nystrom@est.tech>


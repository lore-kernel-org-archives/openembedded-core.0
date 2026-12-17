Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.37])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16696.1797497617565254581
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 00:53:37 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=C/S9qVJ5;
 spf=pass (domain: est.tech, ip: 52.101.66.37, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T7M3lJaTdqcdnznecJCwaI/bo8v8hHV909qu5DXDlWYURFUboo8LZCUCE7jlAfIbSLCl1oPxh0SfUVnT9x/QHIAx4dnpmKnTIdFQaWNrBTUSk5TCfQhOh+gxr6jOlY33ERJ8elYmF0m9xNDtpMAhJWo+9d41sdtg0SFl3mNVrv2WvP3Fbxy7a0F5zvl6Fw5FzHxvyNYFuPoDJfQz77f0VbMOr1A+Kys58p41YjJyVP5i0WuqFLf/7il5z05HgvyZF+Zg3kGD47ax/6lQDScY3WyHXOQkwcI8TCkNT4wqz5qu8XnXDqRHBkuzx8rtZwRkVNsEkcjk37YD4NDZ6WFJMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3oyv7nsHoKItmxp47JiTKWRbUMkBPxyyONRqEupxQy8=;
 b=k/fIfD044dCpfWfHaWF3NjkUMeVXc2cgO7XsIrBkKhFvxKWi1h7DHWzZLOO0BOlljuNfz91P6y1fWAvi1i6TU565oPCiJrAhHXnVKr4CmIGqPpOdrpVIm4iaTNdq8BW9cV0dW+Reiv3QoMNOAyuPuY5QABBIloociXXnsQFMc1Bt7YCRYXyjIPyJhMX9Eks2YI/Mb1gHHqbze8PQ+/WlbR1ePqV33iYWL9rqWHGNms4mSaHTFbNB4XXb6cOjQkn00pU92ltGyaEkd0TRTE7R3QKlUc5aVLZw/JQeIJv5a+B943Cp2f4RdZaPqIpYd/vxqSMphBdYrTwm+jgLcDW6VQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3oyv7nsHoKItmxp47JiTKWRbUMkBPxyyONRqEupxQy8=;
 b=C/S9qVJ5JbK59TFnJqEhD/V8gjV2xlXvPhjuOcL17s2tr0s7oYOvCVgElrE/fZzzibUW57UAWzAhZ5CRJKSOD2Ob0vn7uKj2dRiPimalIsJE8PBBI3v0hEkFNNcB21Bfyi0X9Huose0mbkGKVPW+XNModtmYxkdB2U04pZYbLhnSLUgKFxA0KnfMgCqMyajcOdqJyhQqxMDcO4jAJ1jr45lS0BIYmBgI5iCEtnsKhOO+ZQpujNlkwZjbZ99RwN9CKelb3cNRoq6NoERMENGsYWgaharovupKo96Hebb6s1TdlixlKb/reik/Kk30VFIo5OKJTQtc/REXuz6G1KyjlQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by DU4P189MB2791.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 08:53:32 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 08:53:32 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Subject: [PATCH v2 0/7] kea: harden kea DHCP server
Date: Thu, 17 Dec 2026 09:52:41 +0100
Message-ID: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02N3wrCIBxGX2X8rjPUNvtz1XvECHOfaYELNSnG3
 r1tEXR54HznGygheiQ6VANFFJ98HyaQq4qM0+EK5ruJSXKphBSCOR07hPMdmokOjcK21kpZmga
 PCOtfS+zUfjk9LzeYPBdmw/mU+/he3oqYvV+4/g8XwTjTzc7sreSWb3BEyusM46gdx/EDtl9vV
 7UAAAA=
X-Change-ID: 20261211-harden_kea-1de56e74a66f
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797497604; l=2632;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=/0IkbtKcZKEWm521OnO03u8gh+V/aZC14sYn8qIMO1I=;
 b=szx/nUGxGDDtTXjCfbr/2eL8+TehJ7yChec0yZea+hqCJaZAmjDVmmcFt5djNqSky+9KzY34p
 RV0iRhbtSQ9D/xbPSYCuCBAj9nyHkpPfSoBavtifUQiFOXyjXuu2EER
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: DU6P191CA0042.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53f::18) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|DU4P189MB2791:EE_
X-MS-PublicTrafficType: Email
client-request-id: 737a6b7a-3632-4887-909b-1ceaba1b036b
request-id: b5763812-fd74-46e0-3657-08df5c1b3a57
X-MS-Office365-Filtering-Correlation-Id: b5763812-fd74-46e0-3657-08df5c1b3a57
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|56012099006|11063799006|261009223027099003|6133799003|18002099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261022113327099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: bCIg0kof3o0QTXdSo/SapGNVmnw5EmqtGPW3sYub6CGXCFHjrsNLcOY/nbHjFo0pED9WGNGYOpM19thOio+hBUojCph0A0ylxhO3s1sHFG/+DB2K7h6nOpMgC+BA+EFhZdjWwR1IOhh3NMNJKVkTgBYEvGANsmD115vMIpjYKCLLRCqnHO6J2gss8ZOSAAKf7DgRdqer/ZMoOjY2wK+OaKVLhYfrigK/Kva645+SueOgxAHIXJlK4s8NE9jUFg8DLLHL1wOYzA3izRoMGamIvlZ4Vf2PIAeVN2dSsKDZFxqehIwMPREmtqn5Bau4qMbe5JJ1KjnrTW9TKAEpGxqkXL0q/b1xZKoDQYCEIKIXBW/7S2qkpwEmhoouu4VYA2DctWeIKylkiimFQav60Cl4vOXYB3WNI1qAZ01uQvreNMzeGqM0X9d0ucOoqcMa9cCm8uXg8OW3MhjD/ejA/9IZeP9z7BpOyavQhs1Em/2snYIwuaexmUDOruEoW1hmdM0cjQ9kYlsn54ESkkO30aOSDisB+e/UpVpy9SduW+/EM86TccjlGAaeLEKMSDOm/Z8U8cB5IMKh192rlrFD514KVP9jAsUZjmr4y9AioO85OkMMyTaHNSfFKqdCv981t+BS
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261022113327099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Gjvo1hr8vQUwVwM7iJjOwx60pLu0uQmzcirUJtHQLcy5CxK3rmj6dOIg69/5?=
 =?us-ascii?Q?9fhomPPfBqmIRfxsVxIc5sQa5BcSShOC/jP3UjHHM9wo2A5MW1Up2EYS4UhK?=
 =?us-ascii?Q?ThYdeM2ghK8Q3UChICkBLsUIHX9QuLSBUCtrwlyuAnKoDaDs7oGLTcarcsku?=
 =?us-ascii?Q?hWWSQBJiZkWJfA9+2DDoPGCpR6x/rSc0gI8cdyAVloGdD7Kz82btvN9kwunC?=
 =?us-ascii?Q?fZlw68Nv9jCJhzyK18IYVgirlczT8RujUqF473g7mQsLmsH5vP3R9labWWdY?=
 =?us-ascii?Q?8SfEpPm8tVnBRaOAGHbO8UwYDg6/ERPIq5ZRBDiqaLOYib1D3DwRYDO7rxhV?=
 =?us-ascii?Q?XPgQ4RgUkacrAcOA+pZvV6YtIDfT+ULdKQSoVBbh4J1X7iNEnIB09dJ8Vnzh?=
 =?us-ascii?Q?Gfe2Y8NLa6tvRqvnJnBYCRSNzKYkuhr/yywSrImzyvJxFhUCNMV3FBzAdNeH?=
 =?us-ascii?Q?pS+Z1kf2aO4tmyUVTSznr2uwm/trQW98r6gw3Tydokxg5ObdekJcAGNGvhCJ?=
 =?us-ascii?Q?pUN6mDNa2wm9MzJ2wIJ9y2Nx8MGRAdpA/a/bXyNDcoPfGR8eTNvukNgTYI/0?=
 =?us-ascii?Q?2RnaGXHSNcp8BLBiP47YXuHPqndDrkovLNpVwcHeiR8n5TP5uRb+DtyC6PSa?=
 =?us-ascii?Q?8yr06SB8zmpzm4HNXfZ+EQzjyn4pEVhEM5g5wOUWUbksuWDPyLDplV4LrO/S?=
 =?us-ascii?Q?6G3sbD6vPHZ6UzPuDqtE81gRV0uT1gHU/8SWUy6An8znQTPQRGRKrRt2T5l/?=
 =?us-ascii?Q?KzZYmZJQsxSvyJkmBrLk9pIOs+Ic7DN+B2tbgCBkyUYN9Wn0HJJkYo0/sHmR?=
 =?us-ascii?Q?E05/yQy44TE50Dq+8rEQg+mWQnpdxMlPCyyW65Qff9D5rmgw9/NOONTvqoj7?=
 =?us-ascii?Q?qJY4iVBUn9waaDfQT9JflAGKY6GSmGSFLQaDI3bT3mQxqaOF1QT0n7GnWdbI?=
 =?us-ascii?Q?mrAkP96bVQIGxmi2jJTCO/c18I4reF+dc/EUAdaBVhf9BsVQMZG6UvG3lTfw?=
 =?us-ascii?Q?7g8MtiRRfkHRBlhGkEwM771EviTwlpizpFNCig3XOplDDEPrHtSNWZRPGRMe?=
 =?us-ascii?Q?7dmntG2piWhXITaDvZ6+wOEhbyTDlcOwzNwLbUOOP3eKI3dIpFIy9fQF/fSw?=
 =?us-ascii?Q?jHgi3JdHa2kDjE86sDpEVgl73y1Iu1FaRpDyNyeX21MG95UG2XRQZb3S4PE2?=
 =?us-ascii?Q?lZSQoavErlmIher/rnVy5yTlr+eJAMRcs/FZdhb7ExngvitZqvOS/61tpA0P?=
 =?us-ascii?Q?IE8Qp5tufM+oSPrBwJCutN4EPL95t/jcSepRCfk13thH4aAXDTK/gcyySLJW?=
 =?us-ascii?Q?4GqRxXk1XfEtVDqNEbUU9E1i43jN9AtdQH2OVGkYvssAHEquzGgYOFRfDFYf?=
 =?us-ascii?Q?jIKxfxRNM0RpWts0AYBQqmfacfc6nIt/drwokB+MGPtwc475o9dXEYlIDDm6?=
 =?us-ascii?Q?MvWLiDNtuc9+diRvhC0OW8woNwvVpAXTlJ0PBN4mYT5Z05hbgEmABVWbCPyG?=
 =?us-ascii?Q?4JAMnMnXmy1pJAIJWnPYOiC+hzs671YR9eZ0dX6CpOOAnnf9sU9OpWnCvClH?=
 =?us-ascii?Q?GW6wJRe9EbJySCaLYtyDh5cI1TpIYHmqeu04TVxVEU8RL1SOXQgCQ/zJtzOE?=
 =?us-ascii?Q?w4T4aFpqv5jhTd8uVDzgo/hwdQXc/1zuKY8wzQNn6PxwZNtMUzpgeG773VUp?=
 =?us-ascii?Q?f67ggmNXIPy3eQrxBjtt4XHpYtpw3crPYLzeYqRbXl4NjB+a3xJ/Fa1VjMxU?=
 =?us-ascii?Q?X16JLQXQZw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: b5763812-fd74-46e0-3657-08df5c1b3a57
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:53:32.3599
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tIfCrb/bG208YKNf9wIdr6qdBDVk8pROnJLonI2PlAz92Rh6vwNsp72e7zlXx4zrDqJ7gxmkzYDF9v5OcDebNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4P189MB2791
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 08:53:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253155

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
Changes in v2:
- oe_selftests: Add an additional patch for kea GID and UID in static UID/G=
ID tests.
- Other patches in series are unchanged.
- Link to v1: https://patch.msgid.link/20261214-harden_kea-v1-0-a58c9f20f03=
e@est.tech

---
David Nystr=C3=B6m (7):
      kea: fix the sysvinit volatile directories
      kea: run kea-dhcp4 unprivileged and harden the service
      kea: run kea-dhcp6 unprivileged and harden the service
      kea: run kea-dhcp-ddns unprivileged and harden the service
      kea: run the sysvinit daemons unprivileged
      kea: package kea-shell in kea-python
      oe-selftest: Add kea user and group to static test

 meta-selftest/files/static-group                   |  1 +
 meta-selftest/files/static-passwd                  |  1 +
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
 10 files changed, 169 insertions(+), 7 deletions(-)
---
base-commit: bf210b019c507112a26cff9358486f35169d8112
change-id: 20261211-harden_kea-1de56e74a66f

Best regards,
-- =20
David Nystr=C3=B6m <david.nystrom@est.tech>


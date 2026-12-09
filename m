Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9253.1796821004062049978
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 04:56:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=NSrEJOjl;
 spf=pass (domain: est.tech, ip: 52.101.70.42, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HlErDWtJMNjIhGrqFa6jiI0JUZ08CnY1Iq53nDLm2RbVBQYWI02u8La4gH74y1RkEQ3M8uzKy+oSwwAXTSszFIioGOf87RA+BI+YBqKmDM28LRbrnb0qBN9ay/CidECfFvqlfvRk83RcmIrLya+k46jQ0vSJ00lIbYvW4XvUd53WfZ+3KiO3ZvAxu9419cJ38R4RgjbxVcC9xyc8AN8EAHvfoMrVx5yFSDL4kfueZAtCPCw4u971FWDbyo0cA+wVcduodUCjzBJP4yLLNgPGCTuAMyOSrBMFB2ZxfckNjZGPZQqg1vK5X7Pyp2Ais9Nyha4UMR2qM36paFM7Bd8A5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sEugUdeA7kvMlC5MP47gVx9/4VlUqsossMSUUkmIazI=;
 b=vYvuJOZbvhIbXBD3lqVR0UdByQbr6l+oZP0YmeP/c+KbZLJFhxuSRczIkKDO02Gs1E3m4RvxlAvzuMgxfMMLYrSpROLdvkLtdsScY6rRXlq+nMl09FNCTObiZ6yHi6U2IVhSQbpEIwRBl2WWcf2rvvcvJiIXRtRehbBc4QSMo7AWD3zw68Kh7A/Z2MoxI01QoAwVGDTYz6EjV5wcqzDP0m7ToxHhFP1iSGuA8Ahk40P+99ypeTmwIDS+TtL4Bs4WjsIjeZLYKb8XryO+NtNhjVJuZnKojQlq0h1LtRn10mu9noc6r1riuGakDDtEz7zvpKaeeO7hRIYoLsRTUvXLTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sEugUdeA7kvMlC5MP47gVx9/4VlUqsossMSUUkmIazI=;
 b=NSrEJOjlcrbXYsqw8TnIv9u+Sr85nQYdljCwP28HTCe+Yhmz1vOEl9XAFZsxFXpd4udGcgSYbXr1OZ0ZaT2cG4kvmUzhFiKj7Ag+keRlrGlZWxgi/l3y6k/JSzcqnvm7L8jDFd7UoFlbpa3E4PcezI/5HtmBkvSHqIhbDUOFPq+5bfVoaWcOHo2PQpzWxwfBKs3H3PMAMph0ggY0vn6G8CbaDUNXNpN2iKMdonejEE31H7sh1xQOgOZ3SuKosY8t+m8hOlrAtOcF4QHEi9JDN5+BT/j1CSwkgkgZX6IHj9Vy4sjq9x5L5hDvipQfBfL6X7y1W70cZQTjcJ8pMjdI3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PAVP189MB2619.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 12:56:38 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 12:56:38 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/2] dbus: upgrade 1.16.4 -> 1.16.6
Date: Wed,  9 Dec 2026 13:56:35 +0100
Message-ID: <20261209125636.39528-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2P250CA0025.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:231::30) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PAVP189MB2619:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9a4506e5-af4d-4131-93d8-3163a99b46a9
request-id: ce9c4302-43c0-4d93-09d2-08df55f3dcd1
X-MS-Office365-Filtering-Correlation-Id: ce9c4302-43c0-4d93-09d2-08df55f3dcd1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|10067099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022113327099003|261021135927099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|29003799003|12006099003|25016099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: kQzdCJJZnQ3uSVD4xxQHJNbO0KoOb18V8lGavvI55ZnhgEBuB6IdtLU590sdafX9WfRFpYsZx/DevcBy+z1UjYqGpVkQ9I1LPcJ0oZCtFDbbncSs4ngQvfCXncSDbnHf+Psl4POusfgQCFmzw7A0itcad7PJaQDoBfDQiFiQJm89Y6INI2BAArB+yiLEbixRVp5FcyR0ZKYo7Jz7emaJWHesvfFG5tB6mH1394mvNux0ocjYGPeuQKnTMPh9WRULny1h0QNL8yGydTVGcW27BBEUiigtXj9lObkuDZKZCMmVkndlbxPvCasUUEaeIz+v0TchvnEGwFRiyLrfJ5jNwr4xHI/+cpbvpmh7Dk3FA75v4eiofb0+ccnkzbShetGFFJfPv2tWNRy8Oh0/yr1ETCh0UX50krIPmpiww6yH0VyfQOKz4xm0hfmRfQpQjk/UCpVNESnqCa0FobXh5cNm9x/TX98v3pTm/FAi6QqgH3NexXewbTC7F3CfJuLck1dCMmL1JfWgPZXL6I3L0xH60yE4fSwWTI0YTdDqHnyRDgpl4Jmk9J9gx1e6tvG2db6SOYNBVaMDINKoFLfa0+LtQ1grO7yaiq85L518zPVe8/4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022113327099003)(261021135927099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(29003799003)(12006099003)(25016099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qSaK5hXga55mxb1v5adKJa4Q6iJ3l6WPbtI036DA4BYRwmGCoCK9VQ1sJOn9?=
 =?us-ascii?Q?dHTSjFHR5vvGYFQznZZSHcyt+L6IDFWB/TST2xgCkW80Fwtm8brQmM3oxXKg?=
 =?us-ascii?Q?SgE/a3gfO2it9cNEq8oFGQPQ74MY1TtkhIVcV8kJEx8+WuIdB59kKp7Ts1bT?=
 =?us-ascii?Q?lQZBgtq7inCoj0ctqmGhJKh8/0FYD7RNaseMYSGDuQkgyR/I8yfO3N5U/Qwd?=
 =?us-ascii?Q?9ixjqoMkkzKjCCQLpgVEVpKKGNPb/g7keCeTkzVBDzav7h4+ecm3yR25lkEW?=
 =?us-ascii?Q?NckyO6G2dYrFDBX8V8hWvVYDIs9h2Ao+/iUsjx+6O6YADoBRWyDlSj1Bim0t?=
 =?us-ascii?Q?UjruSpukMOXWKfhOlW4R6AYQ0zPdvOwuGEnpI/ZhG71ydaJ3D/jCATCdbVmx?=
 =?us-ascii?Q?Msq6LJuTRoJ/AOursIx4ZO/TyBMlwXjFhf1732EjrnwITnzlWLjqpU9k2PMU?=
 =?us-ascii?Q?e5XoA7FY6d9pPd5EmybrkMPxmRlqVhWlX/L+4noDSd2TJzFK2K14qjCAUIo3?=
 =?us-ascii?Q?0IdXzKfZ5vBPpZSWg051mZ4COi5FXuNTZ3AA69/qfueK9ZyLQ2NvSrL74wsr?=
 =?us-ascii?Q?AUu2pxH4/Qbk4DQeMxGaxgveJHR6GF8enaolSj10XDWtVaZt8l7bMOofBP7o?=
 =?us-ascii?Q?II2nmWeLfKSBsZwaDXD2M0935QRikfWIbDdiFmEbIa/52Zi5TzrO0ri75GyI?=
 =?us-ascii?Q?tXOBpU6JO1c3UXMIqBJyUAsJdJYDpj+Zqc1DceCMnZz7rnTLzS50m5pL6/w2?=
 =?us-ascii?Q?ZFS0xH0CuUmWNP7+9djipsbUWPfavLsEnoKH7iLG1FPqBqq/41JHMWCjBsnd?=
 =?us-ascii?Q?q4dLM7j3P0cP9FM0B9q6d/QG7I8/ODzaW+4BnETzmd51D2r0wE3JpzRxJuc4?=
 =?us-ascii?Q?9n7GChlZZiVwnSy+/LOqiHmGcMPCSh5lqkTJ18xRStkUOZu2XJz1rmfaubbq?=
 =?us-ascii?Q?VlRrcNvCcrsEhThsdEV8F6hDGJxuqcWmppkewjljrwgClm9miyYPsxEP+OmF?=
 =?us-ascii?Q?85owf9kIagflhfj3MFSRUVffNo0WyBR2/G5+Mv+uEZXNbR65z4vguFKBYJ+O?=
 =?us-ascii?Q?qaw01vQ+Teh/yz5mgoLuIdiy3jvSGl8sQC1c6be7KDPPtzyU9GZ4n5fuS5wC?=
 =?us-ascii?Q?nfXftI1PywEBkWixUS5AA7nP9IBWvQba8WuNgOk5PYyNWtQei3P1OTitV/8D?=
 =?us-ascii?Q?3BlKkRZnrnv6evd8OZATqcZMR8PmoO5vLLf5aaXDmjsXkMgUBnmI9Ype2e5R?=
 =?us-ascii?Q?j3FoJJbViZJ9Z8RjFWhJwqbsXZFWe/nMVinyyIO7ZwI4D/eO79EkWohY1cIV?=
 =?us-ascii?Q?84Sgd0+G12RPOA5xZPZdFaVIey+ln9EGfXzmSeM7FaIKwvEqqDDlE1Ep3ZJj?=
 =?us-ascii?Q?uhVvOzJwJEfnP7C3HtLZdH4DPIizwwj2Shito2VmnIFby6xE5YJkGs+zwbwZ?=
 =?us-ascii?Q?zgmA1cvm+KyWPd0T66LvN+2KM6VwT60ixjQ+DpP6g47E9YCKjzbHvBYCULJu?=
 =?us-ascii?Q?BCdtUxWV+MM2fvVpqJLqOdQJDO7ve9+0YSMtFpsuLVyoRKqAkFS33XXgvWke?=
 =?us-ascii?Q?Oqe41vH1KSJgvADoB972EBB9lF4PgPukASTKPTwpKik2Dt7MvS+C0GjkPHIc?=
 =?us-ascii?Q?dDMqIFQ7EeoGMjjbGiCNqaYu8/SzR5dFDd+YMLMR9BOV6H6lj8GSSQTDI2PL?=
 =?us-ascii?Q?NUBSCDF65zW5149dZv6wl5QKD7c/Bpr6b1ict7/0ceE+2HjForBygP8F5QaY?=
 =?us-ascii?Q?JDcTZCf+6IBd97Ciyw9NFP0jPHZ19k0=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ce9c4302-43c0-4d93-09d2-08df55f3dcd1
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:56:38.2299
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zTlhhsVzq5x4NzgcHfuwzi7FMPfn4quw+jzfyFUzbbfCgkuCTGmPC9TCkU9mKrnNlVpGNamJBCOZg8MLLIV7fLwG4ofiuMcQOfIX081Jwiw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVP189MB2619
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 12:56:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252382

dbus 1.16.6 (2026-12-08)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Security fixes:

=E2=80=A2 In libdbus, do not accept signals or method calls as being replie=
s to
  a method call.
  On the system bus, an attacker could send forged replies to a method call
  made by system services that use an older version of libdbus, causing
  authorization bypass (for example bypassing polkit). In some
  system services this was exploitable for root privilege escalation.
  Thanks to Ryosuke Iwahashi, Ikotas Labs.
  (dbus#595, CVE-2026-143951)

Denial-of-service fixes:

=E2=80=A2 In dbus-daemon, also do not accept signals or method calls as bei=
ng
  replies to a method call, related to CVE-2026-143951.
  When `dbus-daemon --system` is used as the system bus, an attacker could
  send forged replies to a method call made by system services
  (even if the system service does not use libdbus itself), causing a
  subsequent legitimate reply to be rejected.
  (dbus#596, CVE-2026-143952)

  =C2=B7 Please note that this change does not affect the session bus, beca=
use
    the session bus is not designed to be a security boundary. If a
    sandboxing framework makes the session bus available to a sandboxed
    application, then it is responsible for preventing the sandboxed
    application from sending unrequested replies, for example by using
    a version of xdg-dbus-proxy that is not vulnerable to CVE-2026-94422.

Other bug fixes:

=E2=80=A2 Fix the Meson build on Solaris derivatives such as illumos
  (dbus#557, dbus#594; Alan Coopersmith, Jonathan Perkins, Niclas Rosenvik)

(dbus#587, CVE-2026-128987, RHEL-239613; David King, Simon McVittie)
  (dbus#588, CVE-2026-129257, RHEL-239934; Simon McVittie, David King)
  (dbus#584, CVE-2026-128885, RHEL-239610; Simon McVittie)
  (dbus#586, CVE-2026-128886, RHEL-239294; David King, Simon McVittie)

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-core/dbus/{dbus_1.16.4.bb =3D> dbus_1.16.6.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-core/dbus/{dbus_1.16.4.bb =3D> dbus_1.16.6.bb} (98%)

diff --git a/meta/recipes-core/dbus/dbus_1.16.4.bb b/meta/recipes-core/dbus=
/dbus_1.16.6.bb
similarity index 98%
rename from meta/recipes-core/dbus/dbus_1.16.4.bb
rename to meta/recipes-core/dbus/dbus_1.16.6.bb
index 153b38c8117..26a4eb02c7c 100644
--- a/meta/recipes-core/dbus/dbus_1.16.4.bb
+++ b/meta/recipes-core/dbus/dbus_1.16.6.bb
@@ -21,7 +21,7 @@ SRC_URI =3D "https://dbus.freedesktop.org/releases/dbus/d=
bus-${PV}.tar.xz \
            file://dbus-1.init \
            "
=20
-SRC_URI[sha256sum] =3D "d08b05526c2cb7966a5fb79210d6112b1aca3d135f315c1b30=
2e14b4b0297dac"
+SRC_URI[sha256sum] =3D "b22886548ec21a2a8347b47f32f0b97ec911c4cac86c421dc1=
e9ac52ed4d354a"
=20
 EXTRA_OEMESON =3D "-Dxml_docs=3Ddisabled \
                  -Ddoxygen_docs=3Ddisabled \

Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.15])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16430.1797497630918616835
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 00:53:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=CRUf3pqd;
 spf=pass (domain: est.tech, ip: 52.101.69.15, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l31tMkGyvJ+d7mwI2mkZBVRpI/JVAfcn7MN/kDID4bbV8lmvwoeZX9PtV3myRSYyMy7Cr+TI9YMx+sLJEHvTMOMZ+WEkw1x6QHXmNQW3dxwyg2V14A29M2g8VL1PqWCalj5u13yomlktWAj5U7e+8jroDoLVFW5xmuNuKtNnUmjwNYlLf/9NHSwdLG+EKqQG/mmr9idVmXQ0iBXE/fnzDlZ5xsDhf1LnzI/UmY7znPu8bwyI5Wy8J1keIDS7XUAZSJ7rbE5c9XMJ6MlE/WaoDBznAqcWsWWbEsXvfVZCpC1CGW094h41CqMA9nHAN/ywpcZeO5nUa9022o+9aqIfJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ICKRysisS46ZdaJZgVd39TyYmpljAE/9wKuD0u4HCGk=;
 b=gFOKBZ+Itqvto/X8TZOXQ4hQtZUIqfhlpuINf5/QkHpLSibwZWxDcoP3H3Xa3DsYUSBlwG3JBU5x7fH5QZmbAHau/oCG+TEghn/rs/xAkSRt0bICVL0vYdn+I/AY2u08Pa0IXOT+1w5J5975i12TvQwAm8TVhKb13O8ekbw48gK85uUaitS5ADd7Gqg+GhyQ+sg4uuvVKGJbBrpguHjp4TTM8WZkGGxicwCp6wzoB+28FlLPv+RONkf0G7NlSjNExOeprndb/RzNbNZ3SkwU4+bOtkNomfwKBXMNGYJn0yXA57spLeO4sfqe7EfoL6fR2dUkIXm0/Zsyfe1tEQEwrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ICKRysisS46ZdaJZgVd39TyYmpljAE/9wKuD0u4HCGk=;
 b=CRUf3pqdkIpweoz14Pc/w9ph55dpXNf0PrHftlGNKqjulN73+nkzUfEpMSzotDc6DmmthSz09Er5N99yrWaucu9m3JMjceWG1neDLu3CmDeiS9I/QmLbYCVoDzrZ/tWAfKvDvIhsNbqDB4i3dRpBTyucoxrC84v8eAth7cgCEbH+m9uOsN5LJr8cv0lyfHrLDse6gYd9MB7uLoiy42dvExRK4Zw7kGP6UwTh53F7yMwmVXss9M36gf08X09Pn8p6Cx3hFGICkIVazpDSCmurW4Y/oinfvfr9mm42ebKvvZrx1S550c/v+eBZlhr1Uulx5jw9NRyAzg07ocvGWR0RJA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by GVXP189MB2032.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 08:53:45 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 08:53:45 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Thu, 17 Dec 2026 09:52:43 +0100
Subject: [PATCH v2 2/7] kea: run kea-dhcp4 unprivileged and harden the
 service
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261217-harden_kea-v2-2-fbce61f52134@est.tech>
References: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
In-Reply-To: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797497604; l=4491;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=Pjdd94/hA+HmqZYZUpE/F2rEuCKpqyz6nP9GbvBLRf0=;
 b=VzxfHJcCvUvAURNzTJMip+xhPooKqHky5/qkxdGxnXtAKY43nOKWNV16MTOElxmD+Le8JesHW
 MTG1fwpXedUBnEOQLKDemCAFmm3FVDaULPndxRCk5Ffd0zZQlE7vPVj
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: DU6P191CA0056.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53e::17) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|GVXP189MB2032:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0f6f7419-cd5d-442f-a550-94dfa7acf602
request-id: 2a43c8ec-2067-44db-4e26-08df5c1b4255
X-MS-Office365-Filtering-Correlation-Id: 2a43c8ec-2067-44db-4e26-08df5c1b4255
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261022113327099003|261022105027099003|261021135927099003|261009223027099003|29003799003|6133799003|25016099003|12006099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: zzLXl5pYuhtKBEYtv9LFca9EpxTsl/jXJ0dcLXuaVhLsCpClN5G75RS57fHuoRaV4NQgCgaOTbUDo3hECItgcV5lQWP3OxHxBzBy0xlbaCNSCUmIjhGcyEvmK7wjMqf1jC9S+tDIi3d5TVjrKRyHdpSddSgymVDLHUyLf9s4BfXsfS7wgRzoGcl5Ee1z1Luejn0OpadjridaagX2TDKtHxMP3VZ5OIxk1d+8VismnzEQ3rTeZ+Sk3NKT2Fvsfui2FVbi3vuPO442bht0vqXvDt0Cc4qAxScapV7TWbvHCjth6Lac12SSsRca6d6/2+lioua78HS7Nwwncq100DZFlxz+OP5UJ5Z/WCskWRmGTMe+DkeSQkfgwhIpZ7cXv/WUCW77olItRXCm+Osk6Asq5M0pcIrDRfsXhMo1UUENa+baUknoSbJwJ20rqRjnlkcO4/Sv1fmjp2oCUjpUFn1hUhREVPj+xWi3rFBC8OJd1jCvzD976ksGUf59kGrsra2P7il1oLBLGzT3DCCAnmJDX2JJL/i1p2P8yXgBb6EejH1XM3Y5RVVhSNn644pw9LXB5fmAOPJ8sGOSXApr7bS+py3bdqCDQ0DRbtVEThDN3N0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021135927099003)(261009223027099003)(29003799003)(6133799003)(25016099003)(12006099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wvgDlk2W8gvyPJTrq7Ipi3y6NShYUASLFW1lXIBpxG2NPyoKCwlvhhy9Efct?=
 =?us-ascii?Q?hXPurSp9fGdesmmogbYtbxBfbxCoFk/y8Hln1YXv14ko8AET92MEgJNoMEAh?=
 =?us-ascii?Q?6q9ohyllJACv6QIn96rF1jqdsRKkOyn85WHYMQ3k6xqm7KjUaLoTyjN3hqLg?=
 =?us-ascii?Q?UE5lMcWjd2vtbIsmMWGWgup4yxDND+JmcLRhBt3lzG48nZoW3mGMPePRfmeE?=
 =?us-ascii?Q?lW2up1wUyu1CNPiI8e/djXqnzzEfqtMS9v6spmBfAUOstSQmWZMac9mk2LzR?=
 =?us-ascii?Q?ecFNLCaALKMqskGVBbClSdf9x6a+P6Zio92BFYCSwPUIj9P1+gEfv85goo0N?=
 =?us-ascii?Q?AgpoO8J7tdruEd+NNbELk4PXjKymT70QwbW3CwQw0EH19iL14ybhuNp6eTgt?=
 =?us-ascii?Q?1INe52v6amicPlUJlDmbtWrad3Hz/p1iblindyZlX+jVfctu9RBYRX4LA8GG?=
 =?us-ascii?Q?GTnsrSEOjE1+3LuxmeEDujUoUuyb2f5ivEzaDgWrGibKWQmea8IYHIvSL/QM?=
 =?us-ascii?Q?abB3rfFv3945hXWYgzT/T63IZbqRslGb2AyYtvplwWNmNycQdDCl4PpOFnjw?=
 =?us-ascii?Q?ROofbItUUK+7nXd1fTakg/Cn2KBaiWQibI6AyCsJs0Zi22SuP0y0BaJufd+2?=
 =?us-ascii?Q?+2hd/zlwDw3M+aBD7r5kTT4T4gkpUULIH1xBc8UsNnFra3D/Y3lzm8bSpKRi?=
 =?us-ascii?Q?U9m2kJvdIWCQXl19f5aQlsBeOvm+uBgrrlR0Nhvy10i6ER3jU3wTP5DBZBb+?=
 =?us-ascii?Q?3iZJ0tubmCZacWP0kAzAlP/aHdXwHFaALzRmzLvCPWkHCg91DG/BKbHfX4fA?=
 =?us-ascii?Q?B3sAjz5FwjuVWnoqK2Sw9aTqJW+xj52L6QaWc798vKuYmqKDIgUXNOvAeJFG?=
 =?us-ascii?Q?cvCeyG79qkDzRul/sQIQLLuIGRqAQ8KSmb5zY42SlaQzURIV2GEfY8gKI+SA?=
 =?us-ascii?Q?slDnCeMJdxnsF5nqgYFSeOZzevAujll1WB9KvfDqgTeQaegPD6U3Wj/g/Lw4?=
 =?us-ascii?Q?4v4ZH2o3BoP+gvfTxYo054Q/HWX7jcPVisuwuYLgSx3RMI0gdmjrpDXl1g5k?=
 =?us-ascii?Q?zYGuraU+gv3WEiLQ02zf+7gIt+TC/0ZdFQjmD7DAwWhXwY7+73EdrfJ21hDu?=
 =?us-ascii?Q?AH8VY0Tu/g9R7w4OyNHflvG1AAWdGgnF31D7MxGDH/cxFnWOeie7lfcbcFCa?=
 =?us-ascii?Q?C9Wr0hP/MZhF26/Hiy9wDv8Tm/u6xxT1jvMwHpNKz03Q5G66MtObq0g+rRS1?=
 =?us-ascii?Q?oSytovG6taH3+uxuNoN51GD+4E8IYTe0t13JLwuAyGOH2aJ9seBig26duU1j?=
 =?us-ascii?Q?Q023kraYKMmI+uAh5cCULDzLp9PzaDoOKPZWlzmAYIGK0u6/j+Y6dD+7hRQm?=
 =?us-ascii?Q?IzJk01UTfHXXkfsG2rHxE3J7F01wzaeARybrBfta3Y6S/NZUB7rCXd1Ls27z?=
 =?us-ascii?Q?4MASj4ccEFQUW9o3CZS1u1wt82w/p66rhm+HASObs64deqE9IHonDBAhVN51?=
 =?us-ascii?Q?8Ef4MsiIESB3+s2S0t7Q4j1upg/3xIl8XzpuWVffLNPlpojBJkdZWYQ69wz5?=
 =?us-ascii?Q?ULPAKZhK1u9THpIg75siVw7ejF7ISKuaZhPbMpeU1RelAgfQNRl+YUN6yL83?=
 =?us-ascii?Q?xgpxSs1g/yFw6smBghXDInIw+ZY4PvrP/rctdlvmEir59a4h4lWrOB5M6RCD?=
 =?us-ascii?Q?Wjv3lnX6DUTz04cUJtdFQzzu2wAYnagWnBtjIqkkqT2jh4p4wbwzy/k2UfPF?=
 =?us-ascii?Q?MWJmC/4d8A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a43c8ec-2067-44db-4e26-08df5c1b4255
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:53:45.8347
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: whkE14PuN/IGPFQGjZT1fp/NHfzRZb0UyrzzIYnozMDcKIeF9q5aVBtAF7dAGnv++qXKtnayIHNxUmcasDLFsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP189MB2032
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 08:53:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253157

Like Debian/Ubuntu, run the server as a dedicated kea system user, added
by the recipe, with only CAP_NET_BIND_SERVICE and CAP_NET_RAW as ambient
capabilities, and use a kea owned log directory. On top of what Ubuntu
does, the capability bounding set is limited and the service gets a
read-only system, private /tmp and /dev, kernel and cgroup protections,
NoNewPrivileges and seccomp restrictions.

The config-write control command writes the configuration to the
directory of the config file, so make /etc/kea writable for the service
and, as the server runs as kea, group owned by kea with group writable
config files. The config files, which can contain database passwords
and TSIG keys, are no longer world readable.

systemd-analyze security exposure: 9.6 -> 1.8.

AI-Generated: Uses Kiro CLI (Claude Opus 5.5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 .../kea/files/kea-dhcp4.service                    | 35 ++++++++++++++++++=
++++
 meta/recipes-connectivity/kea/kea_3.2.1.bb         | 12 +++++++-
 2 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-connectivity/kea/files/kea-dhcp4.service b/meta/r=
ecipes-connectivity/kea/files/kea-dhcp4.service
index ce1256cf26..4db740d034 100644
--- a/meta/recipes-connectivity/kea/files/kea-dhcp4.service
+++ b/meta/recipes-connectivity/kea/files/kea-dhcp4.service
@@ -12,5 +12,40 @@ StateDirectory=3Dkea
 StateDirectoryMode=3D0750
 ExecStart=3D@SBINDIR@/kea-dhcp4 -c @SYSCONFDIR@/kea/kea-dhcp4.conf
=20
+# Run unprivileged, as Debian/Ubuntu do; only the capabilities needed to
+# bind the DHCP ports (and, for DHCPv4, open raw sockets) are kept.
+User=3Dkea
+Group=3Dkea
+AmbientCapabilities=3DCAP_NET_BIND_SERVICE CAP_NET_RAW
+CapabilityBoundingSet=3DCAP_NET_BIND_SERVICE CAP_NET_RAW
+Environment=3D"KEA_LOCKFILE_DIR=3D/run/kea"
+LogsDirectory=3Dkea
+LogsDirectoryMode=3D0750
+NoNewPrivileges=3Dyes
+ProtectSystem=3Dstrict
+# The config-write control command rewrites the configuration in the
+# directory of the active config file
+ReadWritePaths=3D@SYSCONFDIR@/kea
+ProtectHome=3Dyes
+PrivateTmp=3Dyes
+PrivateDevices=3Dyes
+ProtectKernelTunables=3Dyes
+ProtectKernelModules=3Dyes
+ProtectKernelLogs=3Dyes
+ProtectControlGroups=3Dyes
+ProtectClock=3Dyes
+ProtectHostname=3Dyes
+RestrictAddressFamilies=3DAF_UNIX AF_INET AF_INET6 AF_NETLINK AF_PACKET
+RestrictNamespaces=3Dyes
+RestrictRealtime=3Dyes
+RestrictSUIDSGID=3Dyes
+LockPersonality=3Dyes
+MemoryDenyWriteExecute=3Dyes
+SystemCallArchitectures=3Dnative
+SystemCallFilter=3D@system-service
+SystemCallFilter=3D@sandbox
+SystemCallFilter=3D~@privileged
+SystemCallErrorNumber=3DEPERM
+
 [Install]
 WantedBy=3Dmulti-user.target
diff --git a/meta/recipes-connectivity/kea/kea_3.2.1.bb b/meta/recipes-conn=
ectivity/kea/kea_3.2.1.bb
index 814584c920..3d92b6525b 100644
--- a/meta/recipes-connectivity/kea/kea_3.2.1.bb
+++ b/meta/recipes-connectivity/kea/kea_3.2.1.bb
@@ -22,7 +22,7 @@ SRC_URI =3D "https://ftp.isc.org/isc/kea/${PV}/${BP}.tar.=
xz \
            "
 SRC_URI[sha256sum] =3D "3478220be62b3aa361a2c7f97d5d2989b934f7864e82d4bd17=
056e1e208b9735"
=20
-inherit meson pkgconfig systemd update-rc.d upstream-version-is-even pytho=
n3-dir
+inherit meson pkgconfig systemd update-rc.d upstream-version-is-even pytho=
n3-dir useradd
=20
 EXTRA_OEMESON +=3D "-Dcrypto=3Dopenssl -Drunstatedir=3D${runtimedir} -Dkrb=
5=3Ddisabled -Dnetconf=3Ddisabled"
=20
@@ -32,6 +32,10 @@ INITSCRIPT_PARAMS =3D "defaults 30"
 SYSTEMD_SERVICE:${PN} =3D "kea-dhcp4.service kea-dhcp6.service kea-dhcp-dd=
ns.service"
 SYSTEMD_AUTO_ENABLE =3D "disable"
=20
+# The systemd services run the daemons as this unprivileged user
+USERADD_PACKAGES =3D "${PN}"
+USERADD_PARAM:${PN} =3D "--system --home-dir ${localstatedir}/lib/kea --no=
-create-home --shell /bin/false --user-group kea"
+
 DEBUG_OPTIMIZATION:remove:mips =3D " -Og"
 DEBUG_OPTIMIZATION:append:mips =3D " -O"
 BUILD_OPTIMIZATION:remove:mips =3D " -Og"
@@ -77,6 +81,12 @@ do_install:append() {
             ${D}${systemd_system_unitdir}/kea-dhcp*service
     fi
=20
+    # The daemons run as kea and the config-write control command rewrites
+    # the config file, or writes a new one, in ${sysconfdir}/kea
+    chown root:kea ${D}${sysconfdir}/kea ${D}${sysconfdir}/kea/*.conf
+    chmod 0770 ${D}${sysconfdir}/kea
+    chmod 0660 ${D}${sysconfdir}/kea/*.conf
+
     sed -i -e "s:${B}:@abs_top_builddir_placeholder@:g" \
            -e "s:${S}:@abs_top_srcdir_placeholder@:g" \
            ${D}${sbindir}/kea-admin

--=20
2.55.0


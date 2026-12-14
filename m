Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.55])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75410.1797256169783194290
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 05:49:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ODEaQznR;
 spf=pass (domain: est.tech, ip: 40.107.159.55, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sLOCmDO91kRxpmZoSyYbMF+b2vXHJ6w+Q5uvBTSBxETxfn/sVz/O93HMbxDBMANYvZBtZryxZJCVVGj9KDnnCq/1at1y7L66n7DDLWJsRy2HRCGiBTUozf2sU3Z1Z7xFJ4SKJ/l5IqyURnoZDu/ekrG/2LyPozpCI2HkqrQ/AO519q76q4o1dBNBgIGyvwCMhC0Cq72W+3NgSslPgfpezJ8YO1d/eTyms+OqshOR8TuT9BDAEiN+x3jkTJZp9oCda+7ts8UjiUD7ej7/Gxt2AGJb/I64rIZ+ilzCvmEbCXnHbtM6k5IXqN84pjuSwdpvpAZAjI9APVoG6bEvFR4gqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gRuoZmt8D+Wer1I8kScZjpHlhXnkKCS5Jqyu1/9xd+k=;
 b=cYr59B8xRmuaX1YAAxSOUUpzwVqHuLGhZjEIJJhets0ETIEo2wsqBxJThig47Oz3YF+UaJUW5C0MWfLefuISRan43LBAXBblTTejzsEMAdrd4yjFtzh/u1CBLDeRXESs4+WeM/EgsM+MW3EZrM4kJQ6VOa0IGJTqw4vIFHuiwqnci2Ql5Ckf1XeY6LeQYgDjGwluYVYBNMBt2LRbGaZVHBLBkzXhEn3ElCUP3rh5fp6YolGetNWa1jLwBJL8K1/fnJJVgSnkBQyGoSLthSH7OYnKHYKHgzPFXW12RhrIupSoRB/68UlKtviaUgvUncXdAyLVDTJgCAnPdBc3vVa1+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gRuoZmt8D+Wer1I8kScZjpHlhXnkKCS5Jqyu1/9xd+k=;
 b=ODEaQznRhNBnU9J/djJAi1x+wDK7z1xnTqLgJnq2S7mw9RqvF9tGLGwVGHejOEJL1K/zm8m+K+cC/KYpXjD3nsdc1Bud6BJM9IQhcv9ifKWBhA7bOH5ZMiZBYIWzqAHxfj5NNmxCUGx3HH3zWgiXs6795spOTsQhS3sHW+iVGb/1f9QGRzBg9FZ5RACxql/gi0scQuP0r7/Nlaani6hNolu2XUn/Trfbr1S6qlhU5OHxmrG66ng1tdSJzy/22XtpwyvBZ3VSmO3ANOYaLNNfhDr4EIR8a1MJhYdfRcHdHyJgmEBuYGct8S4ozZhj4Fj5EbdK5xlxgBva8ZhzrAQYxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AS8P189MB1207.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 13:49:25 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:49:25 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Mon, 14 Dec 2026 14:48:38 +0100
Subject: [PATCH 2/6] kea: run kea-dhcp4 unprivileged and harden the service
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261214-harden_kea-v1-2-a58c9f20f03e@est.tech>
References: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
In-Reply-To: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797256146; l=4490;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=uyusbWqwxzNn+gDx/vFfdQrVCK/RjzW84WncDCSuO0I=;
 b=bvx3vJ2fEgnKGIZ3oUSoWYYjFTyTBP+twh+pwBnIHgHwCNGzLHgJa7lttNOTi4iahyNZhjfj5
 lcEELjrjO2sD34heMe92EG9FKOjQLpajunGtvdc2BE4BlXa2jygxYlS
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LN2PEPF0002021D.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5fa) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AS8P189MB1207:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9a35d7d1-c1c7-4d49-a365-3afcfc3aacf7
request-id: deb94091-a223-4b83-4d46-08df59e91079
X-MS-Office365-Filtering-Correlation-Id: deb94091-a223-4b83-4d46-08df59e91079
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|10070799003|10067099003|3023799007|6133799003|261022105027099003|261021135927099003|261102123227099003|261028144727099003|261021123027099003|261022075727099003|261022113327099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|11063799006|29003799003|25016099003|12006099003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: k7CUHYCrDqh/X+ITxvBl57KjsdC66ig70WXvpN82EFJ2uj5p/d7CVyKj5dCvQvQrl6+6bYicQINl87TzEWDAFLI9dTRbhrxy+c8igjDX7nCicG5DItaRX4rcza7pj7iwW/1eswAknPswf+nNK3r0Z+QQDv6drN535wfY2K2NFbKMgl5YaGeJ6QsGVhnjQg4aV0KWPW0yKVjQBRNvnC57DR9YB91DhtjQTyz/bXspvEwaA3z4i7Qsgd6NoIgWQWZ/+y0Vlf+WPOgVsmsXMb301V7Hr57sTi4ocXHEMMV9X51F6zCY9PEAU7A+OeDW2ZrU7cDWh+YmwoUUV0SBLLfbWoKTkb+3RsrgE1+5+ZWtR6LZ9SkAmg3AxXPNshQkrt/5GlKqej7bQzCWnBq3sXhOtHWk9ZSTvZ/gfDBIbLFZXmQ51EjkUM7Pb5NAOfAttWydUzaHCwRtV4nhGWGtQ8zWWfkuR5nN4uQukptIQUsmcEsWZ/QV0Pb1e203jW5hs7rmgAJQnozvZ7+ltm9bcvFxTQIKgVufhLyMZhK/+RfVlQkYNF7m6c+E30Jg6uqmkZujrkVYmgO2vXzs0gKMwck2m9l5SLHjL5543L2fFsY75O8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(10070799003)(10067099003)(3023799007)(6133799003)(261022105027099003)(261021135927099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261022113327099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(11063799006)(29003799003)(25016099003)(12006099003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6Oztv2bJNQql0SNRm1XEsoutNArMuwo1Pmu3qkmxcsIRaepGiuXAyyP3kqJu?=
 =?us-ascii?Q?uuEheUpbn/v4RbgUtXI2ZezBW1fzV11nvg+dhnTptnka9BdQqQu8tbpuHOm1?=
 =?us-ascii?Q?YWgAe7Slj+kgToOe7neBEBCH3Rg2TRRJ3M4PE1rSWZegwB33X/iqxOOEwqJ9?=
 =?us-ascii?Q?/mcFRCWGuFXvvk/aajXBn6PL4CK9fThvZkTjbdS2NIX9WspCNk6Up/jomTHt?=
 =?us-ascii?Q?pZflC6QblWnohVyHgAY17kh7/oB74teaELxmY9KctYI5prbxyoxyrA5vmzos?=
 =?us-ascii?Q?4v8HyE1NrrGJckt52bQskNY60gWyR7TSIVTlkdyhyevQXrtIQnxsYphH+59v?=
 =?us-ascii?Q?uQzONFRqdN5zgaBqT2MzHatE5MXqJk4UTcBZVyeKllkYwr+9Og7LASq6wZFa?=
 =?us-ascii?Q?Svhl6heB61cgH611IgePAnVWUMQKaMVOWaShqti2m3T/4iYItwUG7ruwv7uB?=
 =?us-ascii?Q?h76nXoLfbLlGpvnncC2ob8Ys76vEHNlfT7NuibGQDKOe0ZtpCbl9z2ECoALS?=
 =?us-ascii?Q?DPUm+h5wqV4pKAhA/AR8jor5rZfCKJ9QOhgoEU1qyofROIWJpmFlKLN1zZE+?=
 =?us-ascii?Q?U5btWiXh8AIlDmCwJ9jHbds6fBRDa/0j/MATboodj//GbQn9heJvrlnbhGs4?=
 =?us-ascii?Q?FzitkhL3A/EGNNBTOPIt1etK/dXU7K9vp891uyS2dcnguDVgfGhekgiyAC3S?=
 =?us-ascii?Q?KGb3Ym36MnC5YegjlfOH8nRu53HGIQtnwXs6Dt1KQKclKRgYLx6tsMIWYQuD?=
 =?us-ascii?Q?CX5y4cHpdPy7XewWoxMZyIIApFUg8e1rYYv7WgXaC3fw5Kzs4EazM35uoRqe?=
 =?us-ascii?Q?RwK+GmvhKFcjq5hUQXjRZmTsQLarUdJ0JKjmaIoOV/Z5rhjnAPtBuHi6EW5F?=
 =?us-ascii?Q?eoDk3KU5mgwTH8r5Mb6AGsMrYNhkuhXkaPvcq2JY4xWfChrjexIGSl64OPyz?=
 =?us-ascii?Q?d4i5xwOLbYrpi47gbZ8VisxNYskpSnpTLS6mKq9XpGqIiDdbuYR/0FqlkFko?=
 =?us-ascii?Q?z+bpRvGE5jor+i8brvZkbAmVz/p4YYVq4c2TXZR1HhwbUpxjKqJRtSFd9SMi?=
 =?us-ascii?Q?xLKeN+Ir136snPc69bylclKn5wh+/cPqMK3dqIYwiX899mxa/Oksv3k+hTeL?=
 =?us-ascii?Q?kAZLDZCOp5gnrTEs//Rjr2l+r/17T5vrmIm21ftlC8cc6rVMPOvRwBwJSNtT?=
 =?us-ascii?Q?TNOmPDiNqlihKULo9IliY5A278guSL8mxrGsoxB7p4Ry1BlbEY36ndhkUChR?=
 =?us-ascii?Q?bKeTkV8ldWeAVFeiQMJ2NAHf373XhtEm0n1Rbgqn3mpt8lkzlbLVJxfGVCOM?=
 =?us-ascii?Q?J1JrCbyHtBXtkp5LatMuGDwf4guALNBi97H1V5K0p+2NvCc2SIwcUv4IoKRy?=
 =?us-ascii?Q?97ilAsg+efsmPttpubU5qq2WuvHbdLNJPAIQC/hyezBqMtGRfSm5/KS/jWA1?=
 =?us-ascii?Q?5RGsG7M4zbmiYNkh9qbVFdRpFuSsfyoLN+lmazO16Q7K2JCZcgXjN07eXtNz?=
 =?us-ascii?Q?vXgdfgRMbwvkSsQz5vXNcWcPTd30uywr519ypMYErNeNpO2gnRzAyreCyeST?=
 =?us-ascii?Q?hCPCJL3R3vs2fiy3ohI65b9pfLkEYLJLolrZX/Fq3rpQDe18PccuUQbNUUUI?=
 =?us-ascii?Q?nb3Xk743pnH3QuCq9hhIsLi7nfRHVLYq4yxGeRNcw5dqLHhs536OpHg3e2Ib?=
 =?us-ascii?Q?YyGP0Z/re7NVF6Ah7BU+IQukx4mOvet9exnPct0fRgga/65AhrG3S6Bipeuk?=
 =?us-ascii?Q?8lXjpXMU3PBjTYryCwAiGiCrEb6b80sfM+OK7GOJ9/M3su7+5nVhAL+fyCBn?=
X-MS-Exchange-AntiSpam-MessageData-1: W/mdaJeRT+vtVA==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: deb94091-a223-4b83-4d46-08df59e91079
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:49:24.9715
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LH8VWZMzdYqfe9b29tHwFjTpqOkos73RpLGmx/p1p93JhNwER6XsshnnGjFXquUaO9rYMTOkYEuz7iXsEbRzAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB1207
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 13:49:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252797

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
index 3e98e33433..b5d84508d9 100644
--- a/meta/recipes-connectivity/kea/kea_3.2.1.bb
+++ b/meta/recipes-connectivity/kea/kea_3.2.1.bb
@@ -22,7 +22,7 @@ SRC_URI =3D "http://ftp.isc.org/isc/kea/${PV}/${BP}.tar.x=
z \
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
2.53.0


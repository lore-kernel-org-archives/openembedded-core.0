Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.8])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7847.1797417410011771324
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 02:36:50 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=CR9kEU56;
 spf=pass (domain: est.tech, ip: 52.101.70.8, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dOmjTjFQjXnbAtMpmvcLssAR9ZnY48KYvmdkCGp6jwAJjYAv5tJ305WqJk6oGZP/a5PuNaUBghr8QSrYTfQYZ5vCNh8AKIdaMR+9fT/DQceG5qPRg1GqfZ0yzMiN/F9dwOQ8b/jQWU9ERMA+pVz/F3RYtunbN9M4b4ZNpuLTje7WWwzj+TxNgxR/I9cU92rPcJwlALr288Sl1SnldOhyshoX5keKo448aZPxTPDTaK9h6oIFRswv8mgPCdYXHeHHm6ttdCknovwkavunHF6BU0OeZkk0XYx/05W1eW9qD18stgxJ/l6osUrCml/RG0WoEdYbgudUji83QYpLIabFnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2muKaHGixE0KKEH/0yR5GyPM+ozIjyW0wAgxPqSPJqA=;
 b=gYJpDDoaqhYUS4vLn9yx3FaSNxipEu0YWTUMI+NwJ34YoG48933I6iC6GQBhWyHqY0lD2hVba8Y5RvODtzt3dRgtd8TBnmRBheNRU96yNPIGWLYSm7RDTjzCZjaamZYgo4dFi2cOhQl8Asj6feX3q2EVAuqMAH1a8RSxU30iXAjxprbFQED2E0Ta5Rbvpa1lRx41XnNtFWj3BKR4CSq8MooSdeMaCcrQ6KxB3nlLERqLAseOMU5v0GoLx78X1My/+cI/HyJybNBp7NMuVSKU3PRn1tJHt/HNPMNbavOOD51N/YpqwzA6MQEDnb7rFt/9S3OHIzOs8WNhu++eVhPqVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2muKaHGixE0KKEH/0yR5GyPM+ozIjyW0wAgxPqSPJqA=;
 b=CR9kEU5680W2X/Rw2pVB4xO8Mh8iR791KydbRTuYz2xmmzIgXa8qhPxVSSCKzBO9OxNJ84wgMRULv7iy/UXmqSturbneA/kGTzlXQFyz409rvUyLB3aoumsrEiAC9LZPWi8kuPaYPb4q780okCRDQE9RS0qwSepjz5oTK6H2NH1Qqfc+GIuYPr7dUCqf6J6+x4CTTh2GujbFZufjEVWJLVNHNAPN/Il1gxnXyIQG+U1GiBPn9sWZK6yKIm89aKAxdEjd/xPV1csMJAP2rLU+4yIzPrU6bCed996W70REy4uy4fJWskxbPLw1jikdsUEUH455csV1/AeHTl/zNCbDgg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB9P189MB1836.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 10:36:37 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 10:36:37 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [wrynose][PATCH v4 1/3] systemd-systemctl-native: add systemd-hwdb
Date: Wed, 16 Dec 2026 11:36:31 +0100
Message-ID: <20261216103633.20201-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261216103633.20201-1-jaipaul.cheernam@est.tech>
References: <20261117115126.14374-1-jaipaul.cheernam@est.tech>
 <20261216103633.20201-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0122.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::26) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB9P189MB1836:EE_
X-MS-PublicTrafficType: Email
client-request-id: 24bfbbfb-e29f-460c-98ee-561c2177c947
request-id: 87ccbd1d-f736-41ad-c841-08df5b607678
X-MS-Office365-Filtering-Correlation-Id: 87ccbd1d-f736-41ad-c841-08df5b607678
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|4143699003|261009223327099003|261009220027099003|261009221727099003|261009223027099003|6133799003|261009221227099003|13003099007|18002099003|22082099003|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022115727099003|261021121427099003|261102123227099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1aER5cAeljIcntNG8d0eGBXBljyTbZhAI9T63hgwrbVdcqOiEscisNd2Qb++AVPKT397xZP+84dgzPsAf7xODsG6j+H+guchhmmQZ0L1QcL+PzNytAcZmzCo5BwXhuQjAWMOzVSGsbZKjCkA6BZHbjlJVvczmWsuApUx/iIqA8IfN82rNZyhUGv20wSMDHogrxuTN/o+o3pp4IMsLYIyrWDtwr5aTZPE9cPhyjJjliejWKA1k3+obhZ1j1EEzxC+rQOcJtJPoKODd/Bj9LypHyQPQVQ9IouwDnUb/DLssv+ac/QVv/HtiBGsLcEFIxkplEdio/OCqyzzg6iC/uWTCSJovUcLa93tntDNOcE1qWeayGMb1Fk/VWwPX0XfJf40GJxROmN+mUvyd502L6CBaIJIsDInPD5Q8j0kqdEk3OBM1OHbXCAZmqbwFY5C+WcOX6pmTxt1qSVONaJh+Dr+AJ/MB8CGozzfoVUQsi8MpETV/vszewueFXUF3o/nH1zKDjzx3Pv58NnKdu9RSJO2H6gqa3cntynFPY+T+FAoYsOwMSQeDL2GgnV8uFA5se1B3e8G1SsJOD3UlkKrG6BT4OlbkwvZwkUAN3YHMiGHCRINB01hB9+gcv3MsJU4CQhUhnP2MXvH6kB4Q9zY0kcgFNNf2F/op2Z6zj4Mq0ESY7I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(261009223327099003)(261009220027099003)(261009221727099003)(261009223027099003)(6133799003)(261009221227099003)(13003099007)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022115727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zJw0XmFLoYCbU3v3sFYUH2z2ZX3HY0+N6Azb5UMwIBrz9+3b1Rkc88Ki0K3q?=
 =?us-ascii?Q?yA6IIjwfjf9zl3JkCLhLlkUND1mPzQ2IEdNcz5h6/alznQoheSyVgUgWHYDP?=
 =?us-ascii?Q?0eSj2NW74zuCYGAWGA85LYIFxNeYeZZPpJCLV9ke9trR+LYT7OHouwsOCLGv?=
 =?us-ascii?Q?F41UWqDaF4HNjFjBwoJXedVwULWLlX5e8oGTPCK9+2lmP23vP8pMCo9dnort?=
 =?us-ascii?Q?HkLXaaGoZ9IH3my9KAB0HrcCaKODresDd7kDWXrWi5Hmn4ExSaVMqFIR6dQ2?=
 =?us-ascii?Q?EGSdAitDfa1O6L6e5nOFTBkzIWjvY4yg0B79/meRU/YOI/Huxes3/JWnKC8d?=
 =?us-ascii?Q?jueneype2eaMKSHtmNBhZ/D3i+bdQv+Rk5N8jv+MZGEDzGSJw8fjG5z7QDdH?=
 =?us-ascii?Q?22jtcb4086Pnfx5PB9btz54AsQ5lcsiP7fvmsAUMaAPJ7Tef2Ryit9CeqqVu?=
 =?us-ascii?Q?kprEiKlN8bwG2oZjR8xnc3Gvb/nQKss0a92EvYYOSPNfu37kOtXLoLhKEVf3?=
 =?us-ascii?Q?gpP/B25wbp0TY2sDuQXsSZcAyM+6RMWduAtVEKP6SCK6ZDXrdLH9gO0fByfK?=
 =?us-ascii?Q?pqkRGsJbglAGpejZbyhW0qpyzozmxXtLHgi3bGsWXfMhoIRfkXashMFzcGeR?=
 =?us-ascii?Q?oFj16p7qmDEG3t79j0Q7ePqwuBXGlyqaXpoQEz0ZGNc0EIbkGEBGORHjeXyv?=
 =?us-ascii?Q?NhnVLeVlWzEwdTt/YyKGLk1vXIQeFunh6PekIQrSirU67Yz05d3X+L7rDHGE?=
 =?us-ascii?Q?hkS/e/P6gPP2c23lzth2X4fCHWDE3/Rb2AdL4BpQtbT9XFh9KNlwbAMoyyS5?=
 =?us-ascii?Q?FERKpPzWrN2w1dn0tX9foXpJRaWiTp1Sp+QgMvQ1a1vUY/j5uEOGFKPqv/bX?=
 =?us-ascii?Q?jIGmEWgenD6FBkampQ3PbwpBXYi3sfWjNZ0XFEKLo45hhLllYF52yUldIppn?=
 =?us-ascii?Q?aWWE0i11s7Ahvk6oIgLHZe3i7+SYPIHqWc1PbFvNMwzDiinPlhHbMEibDk2P?=
 =?us-ascii?Q?8Uy11UCyHxzi/yv3u6iV1C1hMI7LaiNwmZ5UzaCiv1p2KfOWmummVKNW4L+f?=
 =?us-ascii?Q?DIqFNLPk+9Lzo0ZK9Ddlvq99efAW8QMh2IDG1KhKqzEOwN/I+29swSr9k+wK?=
 =?us-ascii?Q?52PFXt8AKEJ8G85IeqDL5Ei33ipwRmI5KDw4i88xWMqlj7IyViYTAyWqiJPi?=
 =?us-ascii?Q?Fq2dMz49gImlWHD9cxE1aRLhYglEj9SqRi/EPU/mqhfseS4n0LfFIQMQnptA?=
 =?us-ascii?Q?aYvaGCSG0NoBi+pBP+CcSaXbVpYfIYLi3lzNXXYy/mL80/KqSa5oZh/JLfwb?=
 =?us-ascii?Q?Ugqu+BDwtT3kGO4rP97B6/1OGhhVwE48p1wuR8g/NkkwZa8rdPZvoByv7tp9?=
 =?us-ascii?Q?4hhjnK7pn/rgHwniuq8Vn1qW/CGJhlHzLFXMemgPYsk4O3G5Gk5cTFYXwJhI?=
 =?us-ascii?Q?9aU03nk1yxUKLulKEvhlaagcI3xCik3VwqbpHqAPliAeFZdPVSmTY6M9nX6W?=
 =?us-ascii?Q?oQ6eY99aOPEijnPUE872HsENH3930mVxsVkhwpKeeGz2cr7jkhJiClx+xsxV?=
 =?us-ascii?Q?k6++h+aIl0Wv4PUz/7T7MagLeotFtHmNV8KORtp+IsLLpeTt0mvyXSumRB26?=
 =?us-ascii?Q?NlmCefkTloWHaSruHfcTG3HkkSqCDMXov147mJOciGk+l6ZQtJQCTP9ZUcIV?=
 =?us-ascii?Q?e77AA5bKrMtF0gkBRMbVW1/Ife1AIEf+Av652NJc2uwEsHaEw2oIcd3NO6Nl?=
 =?us-ascii?Q?WnBA2Sx3PQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 87ccbd1d-f736-41ad-c841-08df5b607678
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:36:37.4059
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iIi0pcCwTcxUrfJiy9jNqmZ0YvJAt+YgKfaEbj2awlHEVUUYm/JReuRTEoj9Au9YlM7feH2E8HE1HqDvglx6eZXeSgE8HLFlgQ/8ClGTzt0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P189MB1836
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:36:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253081
Content-Type: text/plain; charset="utf-8"

From: Ross Burton <ross.burton@arm.com>

Also build systemd-hwdb so that we can generate hwdb.bin at rootfs time
with native code instead of using qemu-user. I've verified that the
hwdb.bin format is word-size and endian agnosic, so we don't need to use
qemu.

Add a patch so that source file names in the hwdb.bin have the rootfs
prefix stripped, so that build paths don't appear in the final image.

This does mean we have to hardcode prefix=3D/usr sysconfdir=3D/etc as the
target paths, but systemd effectively mandates these so hopefully this
is not a problem in the real world.

Partially based on work by Daniel Turull.

Signed-off-by: Ross Burton <ross.burton@arm.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 2a7c2ddd739db59bc14d781aa919bdd4724b365e)

Note: applied to the wrynose systemd-systemctl-native recipe (not renamed t=
o
systemd-tools-native). Kept our MESON_TARGET ":executable" qualifier,
-Dpam=3Ddisabled and the systemd-sysv-install do_install; DEPENDS is left a=
s-is.
The strip-the-root patch is only needed on 259.5 and is dropped again in th=
e
259.10 uplift, where it is already upstream.
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../systemd/systemd-systemctl-native_259.5.bb | 24 ++++++++---
 ...oot-from-filenames-when-generating-h.patch | 40 +++++++++++++++++++
 2 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 meta/recipes-core/systemd/systemd/0001-hwdb-strip-the-r=
oot-from-filenames-when-generating-h.patch

diff --git a/meta/recipes-core/systemd/systemd-systemctl-native_259.5.bb b/=
meta/recipes-core/systemd/systemd-systemctl-native_259.5.bb
index 3c0dcd35a3..34f64e2eb9 100644
--- a/meta/recipes-core/systemd/systemd-systemctl-native_259.5.bb
+++ b/meta/recipes-core/systemd/systemd-systemctl-native_259.5.bb
@@ -4,20 +4,28 @@ SUMMARY =3D "Systemctl executable from systemd"
=20
 require systemd.inc
=20
+SRC_URI +=3D "file://0001-hwdb-strip-the-root-from-filenames-when-generati=
ng-h.patch"
+
 DEPENDS =3D "gperf-native libcap-native util-linux-native python3-jinja2-n=
ative"
=20
 inherit pkgconfig meson native
=20
-MESON_TARGET =3D "systemctl:executable"
+MESON_TARGET =3D "systemctl:executable systemd-hwdb:executable"
 MESON_INSTALL_TAGS =3D "systemctl"
-EXTRA_OEMESON +=3D "-Dlink-systemctl-shared=3Dfalse"
+
+# Link the binaries statically as we don't install libsystemd-shared.so
+EXTRA_OEMESON +=3D "-Dlink-systemctl-shared=3Dfalse -Dlink-udev-shared=3Df=
alse"
 EXTRA_OEMESON +=3D "-Dsysvinit-path=3D -Dsysvrcnd-path=3D"
 EXTRA_OEMESON +=3D "-Dpam=3Ddisabled"
=20
-# Systemctl is supposed to operate on target, but the target sysroot is no=
t
-# determined at run-time, but rather set during configure
-# More details are here https://github.com/systemd/systemd/issues/35897#is=
suecomment-2665405887
-EXTRA_OEMESON +=3D "--sysconfdir ${sysconfdir_native}"
+# Target-absolute paths that satisfy both tools from one meson configure:
+#  - systemd-hwdb needs prefix=3D/usr so the compiled-in UDEVLIBEXECDIR
+#    (/usr/lib/udev) matches the target rootfs layout, letting
+#    "update --root $D --usr" find hwdb.d sources and write hwdb.bin there=
.
+#  - systemctl needs sysconfdir=3D/etc; it operates on the target rootfs b=
ut the
+#    sysroot is fixed at configure time rather than run time.
+#    See https://github.com/systemd/systemd/issues/35897#issuecomment-2665=
405887
+EXTRA_OEMESON +=3D "--prefix /usr --sysconfdir /etc"
=20
 do_install:append() {
 	# Install systemd-sysv-install in /usr/bin rather than /usr/lib/systemd
@@ -26,4 +34,8 @@ do_install:append() {
 	# with version 259 of systemd and then this, and everything that was
 	# added along with it, should be reverted.
 	install -Dm 0755 ${S}/src/systemctl/systemd-sysv-install.SKELETON ${D}${b=
indir}/systemd-sysv-install
+
+	# Can't install this with a tag "hwdb" also tries to install the hwdb
+	# itself, and there's no separate tag for systemd-hwdb.
+	install ${B}/systemd-hwdb ${D}${bindir}/systemd-hwdb
 }
diff --git a/meta/recipes-core/systemd/systemd/0001-hwdb-strip-the-root-fro=
m-filenames-when-generating-h.patch b/meta/recipes-core/systemd/systemd/000=
1-hwdb-strip-the-root-from-filenames-when-generating-h.patch
new file mode 100644
index 0000000000..f11199c553
--- /dev/null
+++ b/meta/recipes-core/systemd/systemd/0001-hwdb-strip-the-root-from-filen=
ames-when-generating-h.patch
@@ -0,0 +1,40 @@
+From 0031715c560e8138cc320f017a0a2c7160b1f7fe Mon Sep 17 00:00:00 2001
+From: Ross Burton <ross.burton@arm.com>
+Date: Fri, 17 Jul 2026 17:25:31 +0100
+Subject: [PATCH] hwdb: strip the root from filenames when generating hwdb.=
bin
+
+The modern hwdb.bin format contains the filenames of the input data that
+makes up the database.  This is useful but in offline builds where
+--root is used, the filenames are the full build paths including the
+specified root.  This introduces build paths and thus information
+leakage and non-reproducible data.
+
+Solve this by stripping the root prefix off the original path when
+passing to import_file.
+
+Upstream-Status: Backport [https://github.com/systemd/systemd/pull/43062]
+Signed-off-by: Ross Burton <ross.burton@arm.com>
+---
+ src/shared/hwdb-util.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/src/shared/hwdb-util.c b/src/shared/hwdb-util.c
+index b42681a289..5386b4e9f4 100644
+--- a/src/shared/hwdb-util.c
++++ b/src/shared/hwdb-util.c
+@@ -632,9 +632,11 @@ int hwdb_update(const char *root, const char *hwdb_bi=
n_dir, bool strict, bool co
+=20
+         FOREACH_ARRAY(i, files, n_files) {
+                 ConfFile *c =3D *i;
++                char *path_in_root;
+=20
+                 log_debug("Reading file \"%s\" -> \"%s\"", c->original_pa=
th, c->resolved_path);
+-                RET_GATHER(ret, import_file(trie, c->fd, c->original_path=
, file_priority++, compat));
++                path_in_root =3D path_startswith_full(c->original_path, e=
mpty_to_root(root), PATH_STARTSWITH_RETURN_LEADING_SLASH);
++                RET_GATHER(ret, import_file(trie, c->fd, path_in_root, fi=
le_priority++, compat));
+         }
+=20
+         strbuf_complete(trie->strings);
+--=20
+2.43.0
+

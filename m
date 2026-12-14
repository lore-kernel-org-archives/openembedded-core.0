Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.7])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74324.1797252661079391072
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=KYpsAqHS;
 spf=pass (domain: est.tech, ip: 52.101.65.7, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KozbM8hFmTLkBZML3ybFBd3zb7X9/hOrKfNulkgt9jnjnRzwC+8NkyatILnUUUptsAxWogrMrIRtA1/K4HKvFG92r9xivaTYI0n3na3byP8tKkWK5xXvpstC2mZxOQ9JVhUhKVK8XrDBHnfVnqqQChyN7HMkH/SptNHURSDCxgUe3lbPnapxUuEX4EzdP8FHXBy9a0kEf2xHf/0mDvW8y5ZHdG/gcq9v2HkOzT7Vc9OhWcyLec4WKUxjUA9Lt/CRIdTqf+Ufb1xbe4rudAlkEpUqh1nGXSZ7HvlFpUmDPhSSkD7lU9vBlPBjL3RTbHhvHlI49V34tmkmvH3QNzufRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Amq46HSVg/MrqLM/UgxNhTS7pnxxEm7T+oXLY4wYFFs=;
 b=cQOyHD9lVOsyCd5qMgazFmWqzQSTAv20YNjNcRAdtigaamILU/0XIdeWKPG4MTIfYmhSDVlgnFILI7jKRO9+TQPC3zSKWcdFW6IdImpDjFtmpiLRhwoWiTSmMAjtsMMzU44UMO38kagL7tmDaIdNjbhFpxCoUBOvmqb41+BHXXHg5gIKHFBgpyDo3UfVq+QMBOm8Dqcuq9uXxw9jA6IulEIHBpgCLH9hnFgzTHJw1Ofi+Y0PZzyVKHNPd/TiH2fnUu6DgIDGxcfsiDl9ocMVJL+n9shU9icjMAsvYM3dDGlkW4/lgT8YSCPYXIKDyIys0xPtSnZeyaW7z+agVM0leA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Amq46HSVg/MrqLM/UgxNhTS7pnxxEm7T+oXLY4wYFFs=;
 b=KYpsAqHSvO26qsfAJzAjCykADYf5VC/Y4BTjB3aoxMHyhD5+4wLwkU7X6yVedLPW39nv1E+mq4BGReG0FXwMYSUeyy81hU+S8QRyeddNXH1TBUCIJk3h5oxxSFSIrYcqHfZ30t9sczcgBWrMDrd6x2U/i8qNpssNpF2hllZ6DeXoUS1bcy2oIQocBLY/dTbM0f87z+45dW5JFZv5+LveU1WjHOJBkBT3YWYteR13m1smZSLuNL+uzsLXfl9Ymqwt6xbn8mzPHcnp0UEFePN4V6s9DsvjisFPBCYguQ0mKk5rR+G82z8uN5J2jsn4AUooIcetjg6R+kN/MPLQSTsTFg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV4P189MB3558.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:56 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:56 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 17/29] e2fsprogs: drop remove.ldconfig.call.patch
Date: Mon, 14 Dec 2026 13:49:07 +0100
Message-ID: <20261214124919.96271-18-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0323.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:390::11) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV4P189MB3558:EE_
X-MS-PublicTrafficType: Email
client-request-id: 58452771-aed0-4c7e-b45f-9c701852885c
request-id: 09c8219c-5bcf-48b5-fb6c-08df59e0c450
X-MS-Office365-Filtering-Correlation-Id: 09c8219c-5bcf-48b5-fb6c-08df59e0c450
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261021123027099003|261022115727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: G8sqom3TuBrxg9xweRdOyd1f9N1CsOLd53e5SRonUiJqkjXs7FTBMOZFcpVk+v7gPx8NmdsJoNvaVpRkVTYs51rl61sL9MtDhsR4uxGZcPH4vML1Me9hxRuBybmTil06Hkpc0Xqs7CkPCj3+APKrmLcFyR9kmRWbJTRXlmd9btpsN9Ykk6oG0WObyHG4rwGGwT8ElCq+n/RY6f1qL9Kv7/CvsOHP7L5B5c95jCG1TyKRJcIpZCrohsGe3YQFnZJHyZzW6gbbXdrDA60F7cUtT3nP7FcIm9Cr6Egd4yGoiZhN3ukags7AEhtg/VrpqZT+6WeLUtPOHd8pDjzAuvrZs0zl5jAQsThX2BBBeyqCFhloqAUmCHinM6Jm1mgnGA393KW/TqGzkNR73Q4L+HhPM6i43JTjRiuRfGwzNzkukSGDo52pt0XXXvxJ6x4ZK0ZwJnfBdCQlS/Mhrpo+XNVMfJNCwMtylETn36VgMQUqnyFJ2Lp30r9hTHjgEx0x6BaN64joDt/LSGsjixnhocHFW3c1VXHbOny/eJwY6ysawPLYcActnj8sD5OeMQxMskSHjY4OUHF1nwBRfcxoyhGAWcTLFwo+UyvzPfoP9wFiyWhZNsWsXrKkVqmlycBuqtrS4t9pUCS1zFl4hJfFiDK+avSAgVf6nwwPg36C43fy8TE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022115727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+mrD+QYhjmzqYhlXHkG/9Z8yvlLp27dLKDpSsKD8N+B3IUCoETNga8/furCq?=
 =?us-ascii?Q?m+xbF5gU+JsR1xgUX4L2wXvaZXpVHr8flkyEtRnWZhcVXkk+lV3P6iaD88Ab?=
 =?us-ascii?Q?OQHLfLSi8HvszSOm+Z8Hgpwu6iZQUkt5C1aAQuGE1lj+UeEGbnI7tRo4Cj3k?=
 =?us-ascii?Q?zsIOnpFUYiR0Y6zupE3SlwEy57JaTkdPm4wDvlI+pTBAA+hT0jp6iMrLtae7?=
 =?us-ascii?Q?1d95QjR9uxhP+JBfQjpYg6LEpc/uLxnGRSAF166KV0mGYouxyREH8oSeGw2M?=
 =?us-ascii?Q?t9t09dwM97OVMIFBXtigksTeQh/YKdDS7vuxR7YORMQQuXGCqCFOD6vWRlXt?=
 =?us-ascii?Q?4TgIQjVYiiJe5qHuXqguvfa3IGzmY88Pn3wPWQjL6urwPLrt4sdytPxJGgLM?=
 =?us-ascii?Q?eCC71zua+0uLR2nT+dwx6RJhnMQM8bVKCFSwQPubgTo04i80GKud/5qE6TyB?=
 =?us-ascii?Q?4Ol5GPKEF1WHRPqDAN5nWcxA49Wo+js5tZv6Obx+NI4bVhXfTFnqqN6WD4lb?=
 =?us-ascii?Q?LLeV/IbEhMo1zq4owKht/qK1+a2MRPWiNoQsDWhAUxQJ8vVV7G5hgZSqMqbo?=
 =?us-ascii?Q?uptSeaMCydl+sYV+uyA3mwAqFT+Ft358oHPH8DI5z2BSiRzqjnpj8Ktb2la8?=
 =?us-ascii?Q?xnXkT0xJzJ4F6M26e1oggkqbM1axo9CoIv41qDMM362v11Zd4pCnyKZOWgjt?=
 =?us-ascii?Q?s211hLG4+azH1NsQdRDEMmDI+LM0tE66RM3jy/3s9Jz7DQLz5+gkFYRah5wC?=
 =?us-ascii?Q?tcaYtlYsRfZKdhhGI1/m4IEXMuCNXkTNUWTHiO7kPwCXFsk0FhkgT5C/uaTv?=
 =?us-ascii?Q?W7WuaMzt04GMsxJomc1oskx7WqjtmvM9FmXYgqLVfv59RF92NhFMvKaumsPH?=
 =?us-ascii?Q?iyjT8RZEuzzsVVocPaDo0Wsm44NateplpdBPqg87LN4QuaIKQ17t6rJwuq1C?=
 =?us-ascii?Q?W4oAX/gmeEW+hiuHZx9NTCl8fref8kL303OgOmP3Yndj62JF2Ecceez1Vhou?=
 =?us-ascii?Q?vYSLS7gSOWQ6W5xq0YueU7ycuiVHVudblXLAQ9JAa2VrFYtj2V0s0OqrWjVf?=
 =?us-ascii?Q?zZI1So4+u4C4vBZYn1I9MbXsE0BSXcvx+7cIkOTAwGcPS4dcjQ59feq52WRO?=
 =?us-ascii?Q?YbqMN8GegC2kOwKd8A2y9twmz+zrNZjEOurIdg4UvdAxJx9KMumzkwGDJHtO?=
 =?us-ascii?Q?XJaF4OPLYCXkgWB5VbFHujxcuePe1ph8PqSLfarpXRhQfq87A0CzLgJghZoq?=
 =?us-ascii?Q?KCSTO6s0yxp1g8R/cJKRSVOLFIzJ+EwCoNBcJVMB1nEz6L3Rzp676IWk8brA?=
 =?us-ascii?Q?rzjC5Tw1P0lPqd42RxNqhIFFiAofb0MdF4dQw/qUlhcn+ZeE1RmxCpaVlpfo?=
 =?us-ascii?Q?g6OwtrWEqwQFsK0WHOkIjJsfSWMwsrxbvUJ4cGZ6UyIKM5YvzeduLLn0GV1L?=
 =?us-ascii?Q?4P5bioyqInofbFOSbmAqOCXSOB0F48SgRhpfFt5/KGYO3LSryuS03mClc5CL?=
 =?us-ascii?Q?bn66wl0rk9BUqHX2r21JlozhZx+i9JBpIkK2tnDofj00T13FzqOROn7ONdg8?=
 =?us-ascii?Q?rT+LRfSUA6EetzxCzK5Pk8yxrhdSbd6j+RhATmLsNYqbZBGnCZDcXrKuVcPb?=
 =?us-ascii?Q?LXsHPwwjdtcPUy1wH8z00QgafulBp6+C0dZa9eJWN4O2OpvE8X5uHwBozWYh?=
 =?us-ascii?Q?aCCwkAt8cBoe2jCQ5qtEKQTZAE9zrFyTFTcUnANOjYw2iYZGXRyeDvwUbD0f?=
 =?us-ascii?Q?yrpy+FMAHQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 09c8219c-5bcf-48b5-fb6c-08df59e0c450
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:01.2619
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GjZNJAFDb5Aelxp2zu/T8qzQQs1Kn/75EfcLQshMXd3N1U89Nwr33YfPaF4qyh8fw31YfP7JAds/8MI4z2I9RTgq74YBvA6mUiCrJDgWLPs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4P189MB3558
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252783
Content-Type: text/plain; charset="utf-8"

The patch stops make install from running ldconfig on the build host.
Set ac_cv_path_LDCONFIG=3D: instead, and append the native fsverity
setting so it does not override it.

Built and verified  e2fsprogs and e2fsprogs-native.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../e2fsprogs/remove.ldconfig.call.patch      | 41 -------------------
 .../e2fsprogs/e2fsprogs_1.47.4.bb             |  7 ++--
 2 files changed, 4 insertions(+), 44 deletions(-)
 delete mode 100644 meta/recipes-devtools/e2fsprogs/e2fsprogs/remove.ldconf=
ig.call.patch

diff --git a/meta/recipes-devtools/e2fsprogs/e2fsprogs/remove.ldconfig.call=
.patch b/meta/recipes-devtools/e2fsprogs/e2fsprogs/remove.ldconfig.call.pat=
ch
deleted file mode 100644
index 307088d42b4..00000000000
--- a/meta/recipes-devtools/e2fsprogs/e2fsprogs/remove.ldconfig.call.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 972086935d6c7f6e603004fd7f94bd13a65f470c Mon Sep 17 00:00:00 2001
-From: Andrei Dinu <andrei.adrianx.dinu@intel.com>
-Date: Wed, 30 Jan 2013 15:22:04 +0200
-Subject: [PATCH] When /etc/ld.so.cache is writeable by user running bitbak=
e
- then it creates invalid cache (in my case libstdc++.so cannot be found af=
ter
- building zlib(-native) and I have to call touch */libstdc++.so &&
- /sbin/ldconfig to fix it.
-
-So remove ldconfig call from make install-libs
-
-Patch authored by Martin Jansa.
-
-Upstream-Status: Inappropriate [disable feature]
-
-Signed-off-by: Scott Garman <scott.a.garman@intel.com>
-Signed-off-by: Andrei Dinu <andrei.adrianx.dinu@intel.com>
----
- lib/Makefile.elf-lib | 3 ---
- 1 file changed, 3 deletions(-)
-
-diff --git a/lib/Makefile.elf-lib b/lib/Makefile.elf-lib
-index f850f3dd..cc1e6a70 100644
---- a/lib/Makefile.elf-lib
-+++ b/lib/Makefile.elf-lib
-@@ -50,8 +50,6 @@ install-shlibs install:: $(ELF_LIB) installdirs-elf-lib =
$(DEP_INSTALL_SYMLINK)
- 	$(E) "	SYMLINK $(libdir)/$(ELF_IMAGE).so"
- 	$(Q) $(INSTALL_SYMLINK) $(ELF_INSTALL_DIR)/$(ELF_SONAME) \
- 		$(libdir)/$(ELF_IMAGE).so $(DESTDIR)
--	$(E) "	LDCONFIG"
--	$(Q) -$(LDCONFIG)
-=20
- install-strip: install
- 	$(E) "	STRIP-LIB $(ELF_INSTALL_DIR)/$(ELF_LIB)"
-@@ -67,7 +65,6 @@ uninstall-shlibs uninstall::
- 	$(RM) -f $(DESTDIR)$(ELF_INSTALL_DIR)/$(ELF_LIB) \
- 		$(DESTDIR)$(ELF_INSTALL_DIR)/$(ELF_SONAME) \
- 		$(DESTDIR)$(libdir)/$(ELF_IMAGE).so
--	-$(LDCONFIG)
-=20
- clean::
- 	$(RM) -rf elfshared
diff --git a/meta/recipes-devtools/e2fsprogs/e2fsprogs_1.47.4.bb b/meta/rec=
ipes-devtools/e2fsprogs/e2fsprogs_1.47.4.bb
index 2850196e6c5..f9aad7002b1 100644
--- a/meta/recipes-devtools/e2fsprogs/e2fsprogs_1.47.4.bb
+++ b/meta/recipes-devtools/e2fsprogs/e2fsprogs_1.47.4.bb
@@ -1,7 +1,6 @@
 require e2fsprogs.inc
=20
-SRC_URI +=3D "file://remove.ldconfig.call.patch \
-           file://run-ptest \
+SRC_URI +=3D "file://run-ptest \
            file://ptest.patch \
            file://0001-lib-Fix-parallel-library-build-ordering.patch \
            "
@@ -24,8 +23,10 @@ CFLAGS:append:riscv32 =3D " -D_FILE_OFFSET_BITS=3D64"
 PACKAGECONFIG ??=3D ""
 PACKAGECONFIG[fuse] =3D '--enable-fuse2fs,--disable-fuse2fs,fuse'
=20
+# Don't run ldconfig from make install, whether or not the build host has =
it
+CACHED_CONFIGUREVARS +=3D "ac_cv_path_LDCONFIG=3D:"
 # Fix e2fsprogs-native do_compile error with old kernel such as 5.10
-CACHED_CONFIGUREVARS:class-native =3D "ac_cv_header_linux_fsverity_h=3Dno"
+CACHED_CONFIGUREVARS:append:class-native =3D " ac_cv_header_linux_fsverity=
_h=3Dno"
=20
 # make locale rules sometimes fire, sometimes don't as git doesn't preserv=
e
 # file mktime. Touch the files introducing non-determinism to the build

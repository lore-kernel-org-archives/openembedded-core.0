Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9279.1796127078219381863
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:11:25 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=TOC+LorG;
 spf=pass (domain: est.tech, ip: 52.101.69.22, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fi63oB1OxNfaOh47sUiWZdCnoijZWf9yfBQTBKsnzA8vWhy8B5UHH2dvY9QvLunsOX4ocO6+nQAhDLvLKRCBNU37JW7cztylknrt0V1Seos/B67cimbUyhH9bmzKbw2HwL77xWQN/jmIRUV842lpe2RoDsvsg/9jg8Q3FYD4DirkC67B9QcVB6AlT8xXE2bxi6dwbXJIIzQhOs1k9Ce4pLyYZ2YX0dcQvRqHXQQZDp0pHenIf6RIgj7rSrWkctqMsH7uPpthZBfsM+ODHT4+u0QvwzzFIfdxmyYXcL0/TV/exw+7hOOPaMz4b0RQhi5deQkhp2QSKvWhlMwePgb1fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QwcT0gTullfDRe+BINCvx/XPCpNeXIM92/CpmYAGLPs=;
 b=oxpzpCswaODUEkSCdMow76i7hIWpJdZjtPL7Mj2rbRMzWqyojfaIpbPCqcL3Z2pWjQLbT1wrvHSh+PhHORbBPbpvUXsIgJWV/KwXOLJjMeobmziX+ibmFbgguvRkmuSDBtC8voaUAd0/JTdeCwg+qV7IKZsXae6G/z2EK++uVZMVzXt69DWed0YvzJ2swptIfd7UFnn6vOKGVoRXRM1/+i8IGMVPfNiATh/HhxMym6jOBR8eAvOLdb5XLeQPHgnsZMRmtX1lt9/pourax1+Hqyx6xZEtQ07/pDa6/oXpHsItPU88xWnj8+qTHJAW0khIU4smmVcWLgVREWrDadtXaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QwcT0gTullfDRe+BINCvx/XPCpNeXIM92/CpmYAGLPs=;
 b=TOC+LorGs9R2idcDQux7ntu2K1le/zDSipNir2r0DIFQFLarroP28g2zRyQd97I3WvY7ord19CBhbj3Il7EBImwAyyfVWPXvuwsZ+6B0DL74wMOdddcL3QPGZAFnfw8MKWyov/FEBMKcclRUQKuQtSyUzqhW48W1jkz0Rs/E/T4j849FvWl3oJcEpU4htvddYoWvqc+dOe5M2a7GuThS5eJzZsPphxnfvuwfUh/Lc1BwpHLdAMYJcxrC1G0ELkPeSDmBqcX2IDKFzbxl8rXLVy95ujnv7sb/n5k/KNXmaz3uuI/S4zFmjVrXBY24+LGdRvSBso9yUzA3Ucp+/LczdA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P189MB2535.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:1c1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:11:23 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:11:22 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 7/7] gtk-doc: replace no-clobber.patch with submitted upstream fix
Date: Tue,  1 Dec 2026 13:11:06 +0100
Message-ID: <20261201121106.51697-8-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
References: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB8P191CA0014.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:130::24) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P189MB2535:EE_
X-MS-Office365-Filtering-Correlation-Id: e539d612-e174-4cde-ac86-08df4fa4371c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|260925022911599003|260925021311599003|260925021911599003|56012099006|10067099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009221727099003|261009223027099003|261009223327099003|261009221227099003|261009220027099003|11063799006|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: PUjpX2JTzSCiyVy14LRSA3vxKSseCTvj4Xy9beFtCRrP0SUToeWYpPOwWhKIhd/T7CzaH2kgQjUkyTsI0KxrLT/D1nVgGhThvfyCZY+wTC6Jmm/gok+OJzqBa/S7DhAX+7iwr11NjGcqMxiHxi56UkXagVj6hfD2QQCpEb/ZY+ig6rFNZyqhQF3r2Ln5ewd/Kmwk5CTH1LPstDI7op+U//0A3P+WGdNpSuwCNF89EAupu5m1xbnI9Px1y46zVmrKCq8amFuyVkOgR9o8rv5kW6yvUYtpSbdIIuAH5qGGRDZy5+PscviJucNMeiUNWRPk4GHEWm4kPun3q6CBFLiW25U19KJ+22I0r5mIPWylMOUiLztxEYgtLvhJeZX4iE5kUUKlmH4/ViCx7ZwTrbFswuaeEZsTXc4F0Pzh2eDJwbv/P47wRrLLLrZ4ajFt9ZAehcMwlXrN1+LISs/GAG3BVp94airVuUILZmjC5+iKJi57jbG16pUpeFGeq/ZNMPifQUa3ETLfn3XwEagSICAfzPI/abxB9a6RDk9jCt8nGIVJduajIIipn0JYOWTShkeaLD6qmAS5jygK1grtr9YhRU7veYXrGTOc3t914T0tP0zQy5oV+gUhy8HSKqrbi+NV
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009220027099003)(11063799006)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7vQtlqeEouP5l+bzAdWBz6KWc5b5cVkFzrqkHABo+a4HGCoqX8j493ex+pWL?=
 =?us-ascii?Q?Q5QiAm3sLsTOqFkMrSVtO9AgbOszHb4cs4Ch1Yu0X1vFkGyaQEhB1s7w2WBO?=
 =?us-ascii?Q?0G3mETlqJeJGrwIDdy02jOOIg1AoG3RmuUz9fCpWh0vFIA5DtDonTPYlWok7?=
 =?us-ascii?Q?SPevAsDVLX8jKXyLkwXOKudfj6aztgh9Km1I5vP+r8zeW8bRzWffDufKvo6E?=
 =?us-ascii?Q?9/uxLSlB+QymJzlm0PZT2Ea3OHfMB3jd+25SpMPksAKPwj17nnDpIITQgoy/?=
 =?us-ascii?Q?/mt6WGFp0tnJ/Kw9WGLDP6D6kz5G2w5TRwkZaX/TfzrH7nDA6vnUtJGrtEJq?=
 =?us-ascii?Q?AaA3bJ0OJ8Xe9qQVG1j7hea7yvfbp0sAzA7QxCCPT3T1My3YEMIhfsPF9hpa?=
 =?us-ascii?Q?BpcSvOquXc3uuBq//hZisW8cHs7PDZqQZ8Le24W3Tty7o2yUZkIx/CNlhXyb?=
 =?us-ascii?Q?1SNTpKt0O9it6KcKMxBNc8JjyVaR9S2SBzkeR2K05L6a5oJ/6R5o02cm/IUV?=
 =?us-ascii?Q?jUINFGh10YTmsQUlkysR9I2P5vhXT+M4nBdlp1L0FhJa8D3c8pChgA61sp9J?=
 =?us-ascii?Q?nK9eEllFTtCtX5WcHo7HDMTsa/QIYJdmKSUhX14nN62PS3jDDH2u6gFN17ax?=
 =?us-ascii?Q?PIi4Jw1UqnjH86+3tJAfCzLt0gdTD022ztQYzCeU2ycb2FOJwlhKjyYKgo7Q?=
 =?us-ascii?Q?WsPh0HY/i2P86vhx+b3oBvmChKOIjyrJyEK6B/Vv5HB9PZU+xSJME/U1RK7v?=
 =?us-ascii?Q?uU4sE27UbGkj2TUKgx1GdINoS5Mt3hnNvYb2IyrFyhXMZVF3L0oNE8MxI1+c?=
 =?us-ascii?Q?e6WOZ5hF+COHSxtt5Wk9jjzDtmN8mAiW+lq1cwgBTKVbNWYY48fLKF9Z2hcr?=
 =?us-ascii?Q?GCVGMyKIHCKY53wSjvhlGp77xr8lhjc3sm5BuHNGmi2IXbzh7tNKc5QUvBNv?=
 =?us-ascii?Q?EgAdcbVipYNujj1FHVHifdaHqOOYDNv94rhN2zlso4bUoHG/ev5shuqpbO4Z?=
 =?us-ascii?Q?JVnhXIjfGzFdZi80WM+VWjuQC+F/6WpmFGs4pLtDJkVrEFV63A0sb7Y80jP5?=
 =?us-ascii?Q?gGNHYlZU234ulgNsjX42RWEMJq7NHzxWOaNcbOtwxYofyCbqAu6iyLZMRPtb?=
 =?us-ascii?Q?PU+I/ESLeZ47jdvNjQ9dwC4jrjCGr+gfAKK5dF0/Q2gNgilFeHlaZ4QFO6i1?=
 =?us-ascii?Q?6CeH9hK+MRQX3Jo7an9fIC15Gt3mC3vrzkBJVmMaAfQEFbTYcOFHrrlXwXSF?=
 =?us-ascii?Q?Hp19PR6Kku4bjHU1QBYVygHgwmd++thrSibfcYhG3MjBXl0miGCyT98znBHs?=
 =?us-ascii?Q?YuAzuiAYXynNOuy/r/4Hk8eT3bG8WVI1ISF6BkTh+7l0YpWvKjjLwEGS+/pR?=
 =?us-ascii?Q?dAHVlh+JMCC1UdR+JqV7hhbvNHYpVY8mcQUuznXM/+66vCuQfUVuxipFePfK?=
 =?us-ascii?Q?CoP0FyRdVtN+ZGWa/o9MzTPrHuijOmf0DKszvdTxXlwHtew65n6MrwNU6p5+?=
 =?us-ascii?Q?HC5Wv3OMUOXZW1OeczbBDsnUuoQHZI5Ff+pSPFMd7nyiADma0TLYbibMoL7w?=
 =?us-ascii?Q?g+5qfyq8GwUsQz8+ss+43HZ8o823mm5lpUhrescid74vRLSTC2xryQ/rMriM?=
 =?us-ascii?Q?ndcb3Nmq+1uE+hAxoBW3v4vdcLO78Ojr9Ofuy7MHDV/4E+ue65ZbW3rZLGIW?=
 =?us-ascii?Q?xgqnloTxw2OK20mJoI6LG5iv2fmWm+BfNnvtqFcUGjCyPfB4/EaB1G/ciclu?=
 =?us-ascii?Q?0pMFBbN0/w=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: e539d612-e174-4cde-ac86-08df4fa4371c
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:11:22.9422
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VtTN+3O3jsjoton4+4FxPtF1+m6eMn6cI4JGZfdtMiAlrCYurmWS435dg0UNPHVL3WtBWxFuSUK5se9xVCr279vpPtvTfFcEBJSpdFLCMX4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P189MB2535
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:11:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251720
Content-Type: text/plain; charset="utf-8"

The fix only overwrites builddir files that are missing or older than
the srcdir copy, so unlike cp -n, later srcdir edits are still copied.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...t-don-t-overwrite-newer-files-in-set.patch | 47 +++++++++++++++++++
 .../gtk-doc/files/no-clobber.patch            | 39 ---------------
 meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb  |  2 +-
 3 files changed, 48 insertions(+), 40 deletions(-)
 create mode 100644 meta/recipes-gnome/gtk-doc/files/0001-autotools-support=
-don-t-overwrite-newer-files-in-set.patch
 delete mode 100644 meta/recipes-gnome/gtk-doc/files/no-clobber.patch

diff --git a/meta/recipes-gnome/gtk-doc/files/0001-autotools-support-don-t-=
overwrite-newer-files-in-set.patch b/meta/recipes-gnome/gtk-doc/files/0001-=
autotools-support-don-t-overwrite-newer-files-in-set.patch
new file mode 100644
index 0000000000..5303807c1e
--- /dev/null
+++ b/meta/recipes-gnome/gtk-doc/files/0001-autotools-support-don-t-overwri=
te-newer-files-in-set.patch
@@ -0,0 +1,47 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
+Date: Tue, 1 Dec 2026 11:47:20 +0000
+Subject: [PATCH] autotools support: don't overwrite newer files in setup-b=
uild
+
+In out-of-tree builds, setup-build overwrites configure-generated files
+(e.g. version.xml) with older tarball copies, so make install rebuilds
+the docs again. Only copy when the destination is missing or older.
+
+Use test -nt rather than the cp -u suggested in the issue, as -u is
+GNU-only and not available on macOS and the BSDs.
+
+Closes https://gitlab.gnome.org/GNOME/gtk-doc/-/issues/43
+
+Upstream-Status: Submitted [https://gitlab.gnome.org/GNOME/gtk-doc/-/merge=
_requests/106]
+Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
+---
+ buildsystems/autotools/gtk-doc.make         | 2 ++
+ buildsystems/autotools/gtk-doc.no-xslt.make | 2 ++
+ 2 files changed, 4 insertions(+)
+
+diff --git a/buildsystems/autotools/gtk-doc.make b/buildsystems/autotools/=
gtk-doc.make
+index fb2e7e2..a1eb7fb 100644
+--- a/buildsystems/autotools/gtk-doc.make
++++ b/buildsystems/autotools/gtk-doc.make
+@@ -112,6 +112,8 @@ setup-build.stamp:
+ 	      destdir=3D`dirname $(abs_builddir)/$$file`; \
+ 	      test -d "$$destdir" || mkdir -p "$$destdir"; \
+ 	      test -f $(abs_srcdir)/$$file && \
++	        { test ! -f $(abs_builddir)/$$file || \
++	          test $(abs_srcdir)/$$file -nt $(abs_builddir)/$$file; } && \
+ 	        cp -pf $(abs_srcdir)/$$file $(abs_builddir)/$$file || true; \
+ 	    done; \
+ 	  fi; \
+diff --git a/buildsystems/autotools/gtk-doc.no-xslt.make b/buildsystems/au=
totools/gtk-doc.no-xslt.make
+index 5a4b895..18dad69 100644
+--- a/buildsystems/autotools/gtk-doc.no-xslt.make
++++ b/buildsystems/autotools/gtk-doc.no-xslt.make
+@@ -112,6 +112,8 @@ setup-build.stamp:
+ 	      destdir=3D`dirname $(abs_builddir)/$$file`; \
+ 	      test -d "$$destdir" || mkdir -p "$$destdir"; \
+ 	      test -f $(abs_srcdir)/$$file && \
++	        { test ! -f $(abs_builddir)/$$file || \
++	          test $(abs_srcdir)/$$file -nt $(abs_builddir)/$$file; } && \
+ 	        cp -pf $(abs_srcdir)/$$file $(abs_builddir)/$$file || true; \
+ 	    done; \
+ 	  fi; \
diff --git a/meta/recipes-gnome/gtk-doc/files/no-clobber.patch b/meta/recip=
es-gnome/gtk-doc/files/no-clobber.patch
deleted file mode 100644
index f4c33132fb..0000000000
--- a/meta/recipes-gnome/gtk-doc/files/no-clobber.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 900451504bbc149ec0ed5d9c1dce9bb8dd575b65 Mon Sep 17 00:00:00 2001
-From: Ross Burton <ross.burton@intel.com>
-Date: Wed, 21 Mar 2018 14:47:29 +0000
-Subject: [PATCH] gtk-doc: don't regenerate gtk-doc in do_install
-
-In out-of-tree builds gtk-doc's setup-build target copies all the content =
from $srcdir to $builddir.
-
-However, if some of this content is regenerated at configure time this can=
 happen:
-
-1) configure writes new build/version.xml
-2) make compile copies content, including the tarball's src/version.xml
-   to build/version.xml, and generates gtk-doc.
-3) make install notices build/version.xml is older than configure.status,
-   so regenerates gtk-doc.
-
-gtk-doc generation is a slow process at the best of times, so doing it twi=
ce isn't good.
-
-Solve this by changing cp --force to cp --no-clobber, so setup-build only =
copies
-files which don't already exist.
-
-Upstream-Status: Submitted [https://bugzilla.gnome.org/show_bug.cgi?id=3D7=
94571]
-Signed-off-by: Ross Burton <ross.burton@intel.com>
----
- buildsystems/autotools/gtk-doc.make | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/buildsystems/autotools/gtk-doc.make b/buildsystems/autotools/=
gtk-doc.make
-index fb2e7e2..4f6fe2b 100644
---- a/buildsystems/autotools/gtk-doc.make
-+++ b/buildsystems/autotools/gtk-doc.make
-@@ -112,7 +112,7 @@ setup-build.stamp:
- 	      destdir=3D`dirname $(abs_builddir)/$$file`; \
- 	      test -d "$$destdir" || mkdir -p "$$destdir"; \
- 	      test -f $(abs_srcdir)/$$file && \
--	        cp -pf $(abs_srcdir)/$$file $(abs_builddir)/$$file || true; \
-+	        cp -pn $(abs_srcdir)/$$file $(abs_builddir)/$$file || true; \
- 	    done; \
- 	  fi; \
- 	fi
diff --git a/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb b/meta/recipes-gn=
ome/gtk-doc/gtk-doc_1.37.1.bb
index af17353927..9542af7720 100644
--- a/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb
+++ b/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb
@@ -17,7 +17,7 @@ EXTRA_OEMESON =3D "-Dyelp_manual=3Dfalse -Dcheck_runtime_=
deps=3Dfalse"
=20
 SRC_URI[archive.sha256sum] =3D "2dfab35ba4568b979590af2a7694714ed964bffff0=
ae0e22a1b64e8d73ddbae0"
 SRC_URI +=3D "file://0001-Do-not-hardocode-paths-to-perl-python-in-scripts=
.patch \
-           file://no-clobber.patch \
+           file://0001-autotools-support-don-t-overwrite-newer-files-in-se=
t.patch \
            "
 SRC_URI:append:class-native =3D " file://pkg-config-native.patch"
=20

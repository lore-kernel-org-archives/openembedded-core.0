Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10416.1796729181999144791
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=cETqP89B;
 spf=pass (domain: est.tech, ip: 52.101.65.23, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HwFPxWVytj3N2rpzNbhRJzzeQW5/0APh1m5QP4jrun9OdLu2FyATS7RA/t8VKNIZMXEenLPY3+8nDLEmnycDxtKt+ZDA7z9arF+6SVjhvxNpy9ne5SUSDQFt7Todr11Q/j4yJDHXl6T5hTRtl3ZLABcPd8FgWHLAzGe7nxDVdIRTPpr8Yu5YMmdP6JgOA2USli5ibLj6PjFpZuTvbBM4YyDW10kHuErP7Bf92n2SXmLcieH17nfQxCtu+hsQLUtkknJPwf20MeHoMlqaezcTCmi6xIidkkDutN6o7ABibiq367n/mwjfa6egzXqki7m4tfgdWj8x6qGkY2h5Jdcz4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tNuUmu8UNNOka8SxV3Wgds8qtj35jwPy9p0yklrpa8g=;
 b=beP/4GpTlJjCraxvjVWSfdTZTHn/g+hYr4nWAoD2wssmDcY96FnzvSYvCBwcMsNABrKdWEl05tMNisvRGV0XzIojgHUcxl5+bR+ieO09hwEb61zsD4AtLRc0ZAylfMwO2J3esu2pCX14qMvypJNMY6oo1wJAPneSlR86VdzQk1CORGUzDGmwL+kZmsirPLdYmieQJUNakEGgnHnD7QD7X5epSv4IHVw36jBdCDUc7TtrQmbr6ZN09k+p3kxbHckiPlLfZohOUURvDM3jDqJ14LBwHfuO5lzjc2/WEGdTuFORQckRbF9qkl+LPx9Af2g68can3Z+8OBe66VND9YXlRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tNuUmu8UNNOka8SxV3Wgds8qtj35jwPy9p0yklrpa8g=;
 b=cETqP89BwTr3baTirIUYbLQCORxGSIhYpqGbHBgHcLhyQCXppcgtdodX/v+Q6FrObwgcEtEix+lAbKoPBOqyOtkAu1301oyDSjzqlcKL/B5Xo85xmmQOcxzWwg6qYONNsjso1QDWt+21rSbNXHRUj07Xc1ljyUtA464pKykTr8FKe93vju/1wH8IVg8E28n++9xiwnItz7jNR06Gq8Y6siG4gV6k9145AtRIDuXdjuLlO3kZDPjpMGzxAPvBY8S3aFVgJUbgQ80Tb5641tquHObvlTbpaJ72lCTVItasOpMjR9T6E4ucKl3RqoVdvkDub4mcG1x7meqRELsPKj9lzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2362.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:18 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:18 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 07/30] devtool: Strip nested git repos from non-git source trees
Date: Tue,  8 Dec 2026 12:25:37 +0100
Message-ID: <20261208112600.18869-8-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0144.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::26) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2362:EE_
X-MS-PublicTrafficType: Email
client-request-id: 09892521-e2c5-450b-885c-a696b293fa59
request-id: 513868b5-2bac-4ea7-d2df-08df551e13ca
X-MS-Office365-Filtering-Correlation-Id: 513868b5-2bac-4ea7-d2df-08df551e13ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261022113327099003|261026121527099003|261022115727099003|261026130827099003|261026135527099003|261028144727099003|261009223027099003|261021130227099003|261021135927099003|261021121427099003|261021133027099003|261021123027099003|261009220027099003|261009221727099003|261009223327099003|261009221227099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: xMFIso1ym0tbW7gJ7bZvg8AeWbOpcUNpffZkY7fsxuvbjB9syWcl62gqY0nBsUuaAgZ1+iXbJNbZHPYcJLsa/hzKorM2PayjpL0xMU/yvI8s+2iEHXM+7W/ZwEHHnp1WgghtzeErm/jy/AHftWaRWwZqRoz2VesVeCpB9Hg6ILVKdr/Rj5fhERtybSlMUEJFfrK0k7upQWd1/yvlM8aRA1N2GFxyRGZrlUKxPGfmYVGE3b2mmKNABnteO9SjDBV30tbKIunPScTFNqQNA0t/lcmAiCxQLFQFk0iedkNBqU2iXrtaw6wZi0qKYPyjOKcnBUXIKLwiin8ps1Zjhd5DPV57+VU/H3NYE10tW4iSodkrDSLFq2BQa45koyB1BIZEZxtp+Q9ijfgiyKjhCt84ggAi9ljosSEnY7KH38CdRAchVBtLLzkKjieBvB+Cc5Xiaw2gxzFqq7pEU0KE665ZM2BZBcKQb9UttsngbB2smCzyVGKuKupVRJpEIIwYWfmncd07fs1le0lOa0quYP73hEa/QckAAsZli6RactjAPPvhU6rf/H+EtlPJFtUsGPwTIRkO22odIjI7+q4p6VVkpKzrJxL0k7Tqs34dtZ+fyhphAKVkCrjQ0mepJ8lqfwNl3Ofqvw2RqigPiBpCTEmXWwYBVB4c247bPk1YnzQHylY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261022113327099003)(261026121527099003)(261022115727099003)(261026130827099003)(261026135527099003)(261028144727099003)(261009223027099003)(261021130227099003)(261021135927099003)(261021121427099003)(261021133027099003)(261021123027099003)(261009220027099003)(261009221727099003)(261009223327099003)(261009221227099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0NHwnm5dhRBi1Crfl0G9AJcbdObAACkzHmMPczpk0a0g8Ep0lW8cu+k11nPf?=
 =?us-ascii?Q?Zhd6Q2XidgnLQ4EC9Jai7VjpMCzzjWZIU6WuOIqJPlxtCRJJOiH6W7C+wPuH?=
 =?us-ascii?Q?c1mN25PcvQiPTjLzwUw4gkmMs6PLZnlXW/p6FCDNC3eF59XxyHr5c6dkkgf4?=
 =?us-ascii?Q?6uub9lCxVz0ms58iSHFDbyDvJ2y8kWvuCMQXST2h13KtCnXhG7Ats3ZXGs/A?=
 =?us-ascii?Q?P9puiFs5vMk6NDnZQ3cqbGs6FxZZI5nQ8RaHs2SmaFFHHclDlvKN4qa3YS9U?=
 =?us-ascii?Q?D6C+ClZe7dQfkFq7HpUSOf7qXEcu59X7JeXx75SKUueVdOnkikomUBsCT6H7?=
 =?us-ascii?Q?wMZ77ieKVPgPofj12W3wGuzm350uN7jnBVLpdyRKvrHBQco5hwmyPf1LYZ+O?=
 =?us-ascii?Q?r6/1BUq65dIqBtAls/AXzciV1lD5nOZpWlCyYf+xfBqLOn1sEghvTXwPNTSE?=
 =?us-ascii?Q?wo2+i6oQyFDn57p9sMY+lTcJNvJFHPibqxIkv2me/09Ed7zfM3bxg4loZAMB?=
 =?us-ascii?Q?hku5J3fimmQHwNUkvleAVuvoib1bxtVLSQQRG4MSgBvdeB70s5VD7DtLBAh+?=
 =?us-ascii?Q?HRKHfRTGJz4vaT9NtWB+P/OEKTvpQSUFJJQljBBJK+sW28HYV/jj1Po9+DUx?=
 =?us-ascii?Q?Nw+wVUPgs39FEhHaBf+AJ5ubGrafBcyHbDyOjKmhPYeQfbhH2Tt6F+dIrDjT?=
 =?us-ascii?Q?QsFEaILPsnxcOdRw2vPzEgVRZFU7DnfSYEta+q6/fT5lAXKif14mxW4Tx9ih?=
 =?us-ascii?Q?wCRlqqL1Ay023mYtDJWiFtsV6zmu28qkK65GIx3f9H4U56mHjog8GNVaecKS?=
 =?us-ascii?Q?ndRqjItRxlv+iD2tNuyGikwsOvOsX5D6XAJNwrMInY5CtvJOJWM0CUJKEkIx?=
 =?us-ascii?Q?x7w7Zit4vRtMvUF9czqku8Ev/p5efkagM8p3iS2zjRbSNFz49Qf6cvmXlCk1?=
 =?us-ascii?Q?Z4wrNDex6H6H/9BqA35OXJWjce9fkMCLTOkWZChGwtcVSxP3uO/SceVf0zkM?=
 =?us-ascii?Q?m7T/pDGCTYK+tDeDZPnu5ID4Af1BrEJhAdxL7+2aGFiWgmzV/87acEtY8hs2?=
 =?us-ascii?Q?RJmZeVCNCBti6sJnm+D3s9ceFNDfXXsC563OOaoessDGhV0YqczGrquIXNVA?=
 =?us-ascii?Q?1vpzAnCaFtiMyqcFZzJybW13qMgmtTAg4vl3EWYsNHZtqWIJKDUsfbZF8JPH?=
 =?us-ascii?Q?OXDPkEZ9qYL7JetJHLCH3bqoYQdoRXqey7uTAuPfDdZoAkNKh+cQA/JgsIWA?=
 =?us-ascii?Q?Krk/n4SOCLVpcCvV5aSayxwA+qYONNENy0GlM7UIOjqwYZZZYdywUqhCFP+a?=
 =?us-ascii?Q?lAehA++rGg7IVv6iVlJRVWOaKLTKbHuOfEPfS0a7nVPG+nsYqSGznmoSoFjW?=
 =?us-ascii?Q?nIWZ/6x93z66qmJx2V8+YrtN3Qm/ttuEcz/cBXSMiNCpEbYO3dgUZZHBeT8T?=
 =?us-ascii?Q?q0+Y9goZ377W5Ae9u4Z+sGErkmBAdqiL3R3E9+Zx5+dQRq3U2OjA3UsGKB5M?=
 =?us-ascii?Q?KfpOdK1bddq+ogQ4LWSo2l8/9HwiJtFvNHVjgCnWxFkxKpFIpde+ACxy+wtp?=
 =?us-ascii?Q?Fi8LHi3nXkH2+0BmlydjaQyGciQUpEX1CJqwLJv+xfB3+U1Xlp3Y/4Yj3+xg?=
 =?us-ascii?Q?svdQEnaCT3AdKcGbakpcuZOOTWwe2EVeOTfwW0OaebAebvLUr5iqMfgJFBAP?=
 =?us-ascii?Q?3rcTpix4jEZEaQ6fVRQhO9eLX4CROtDzsZ1/7fHtn81cUirMpekmjP7NiEF/?=
 =?us-ascii?Q?vtdfP1zmfg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 513868b5-2bac-4ea7-d2df-08df551e13ca
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:18.2716
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a7igFA3aqp2zvN8rL+BxGL5rmnhJIzTMzpYFU5lo57PlfhO4pJq850BlM2+eswXPbV4WNTvkBcXFXgypExJ1h+eqaYjzHYxXzQXxz+1b718=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2362
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252265
Content-Type: text/plain; charset="utf-8"

vte 0.84.x tarballs ship meson subprojects with their .git dirs. devtool
records these as gitlinks, so their untracked files can't be committed
and "devtool upgrade vte" fails with "Extracting source for vte failed".

Remove such nested git metadata so the content is tracked as plain
files, keeping git/gitsm SRC_URI checkouts intact. Add a selftest.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../devtool/devtool-test-nested-git.bb        |  12 ++++
 .../0001-Modify-nested-file.patch             |  16 +++++
 .../devtool-test-nested-git.tar.gz            | Bin 0 -> 11057 bytes
 meta/lib/oeqa/selftest/cases/devtool.py       |  26 +++++++
 scripts/lib/devtool/__init__.py               |  65 ++++++++++++++++++
 scripts/lib/devtool/upgrade.py                |   3 +-
 6 files changed, 121 insertions(+), 1 deletion(-)
 create mode 100644 meta-selftest/recipes-test/devtool/devtool-test-nested-=
git.bb
 create mode 100644 meta-selftest/recipes-test/devtool/devtool-test-nested-=
git/0001-Modify-nested-file.patch
 create mode 100644 meta-selftest/recipes-test/devtool/devtool-test-nested-=
git/devtool-test-nested-git.tar.gz

diff --git a/meta-selftest/recipes-test/devtool/devtool-test-nested-git.bb =
b/meta-selftest/recipes-test/devtool/devtool-test-nested-git.bb
new file mode 100644
index 00000000000..2d79cf509b6
--- /dev/null
+++ b/meta-selftest/recipes-test/devtool/devtool-test-nested-git.bb
@@ -0,0 +1,12 @@
+SUMMARY =3D "Tarball containing a nested git repository, for devtool tests=
"
+LICENSE =3D "MIT"
+LIC_FILES_CHKSUM =3D "file://${COMMON_LICENSE_DIR}/MIT;md5=3D0835ade698e0b=
cf8506ecda2f7b4f302"
+INHIBIT_DEFAULT_DEPS =3D "1"
+
+SRC_URI =3D "file://devtool-test-nested-git.tar.gz \
+           file://0001-Modify-nested-file.patch \
+           "
+
+S =3D "${UNPACKDIR}/${BPN}"
+
+EXCLUDE_FROM_WORLD =3D "1"
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-nested-git/000=
1-Modify-nested-file.patch b/meta-selftest/recipes-test/devtool/devtool-tes=
t-nested-git/0001-Modify-nested-file.patch
new file mode 100644
index 00000000000..c941f5d6e9d
--- /dev/null
+++ b/meta-selftest/recipes-test/devtool/devtool-test-nested-git/0001-Modif=
y-nested-file.patch
@@ -0,0 +1,16 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Selftest <selftest@example.com>
+Date: Tue, 8 Dec 2026 00:00:00 +0000
+Subject: [PATCH] Modify nested file
+
+Upstream-Status: Inappropriate [oe-selftest]
+---
+ sub/file.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/sub/file.txt b/sub/file.txt
+--- a/sub/file.txt
++++ b/sub/file.txt
+@@ -1 +1 @@
+-Nested repo file
++Patched nested repo file
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-nested-git/dev=
tool-test-nested-git.tar.gz b/meta-selftest/recipes-test/devtool/devtool-te=
st-nested-git/devtool-test-nested-git.tar.gz
new file mode 100644
index 0000000000000000000000000000000000000000..b1866c0684629f96c9212986ab8=
55d9ee98866c3
GIT binary patch
literal 11057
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

literal 0
HcmV?d00001

diff --git a/meta/lib/oeqa/selftest/cases/devtool.py b/meta/lib/oeqa/selfte=
st/cases/devtool.py
index 433a0c79651..d221305ddf9 100644
--- a/meta/lib/oeqa/selftest/cases/devtool.py
+++ b/meta/lib/oeqa/selftest/cases/devtool.py
@@ -1808,6 +1808,32 @@ class DevtoolUpdateTests(DevtoolBase):
         expected_status =3D []
         self._check_repo_status(os.path.dirname(recipefile), expected_stat=
us)
=20
+    def test_devtool_modify_tarball_nested_git(self):
+        # A non-git source (tarball) containing a nested git repository wi=
th
+        # uncommitted content must still extract, patch and be tracked as
+        # plain files rather than as a gitlink
+        testrecipe =3D 'devtool-test-nested-git'
+        recipefile =3D get_bb_var('FILE', testrecipe)
+        self.track_for_cleanup(self.workspacedir)
+        self.add_command_to_tearDown('bitbake-layers remove-layer */worksp=
ace')
+        result =3D runCmd('devtool modify %s' % testrecipe)
+        self.assertIn('Removed nested git metadata: sub/.git', result.outp=
ut)
+        srctree =3D os.path.join(self.workspacedir, 'sources', testrecipe)
+        self.assertNotExists(os.path.join(srctree, 'sub', '.git'))
+        # Nested files must be tracked as ordinary files, not a gitlink
+        result =3D runCmd('git ls-files -s sub', cwd=3Dsrctree)
+        self.assertNotIn('160000', result.output)
+        for fn in ['sub/file.txt', 'sub/untracked.txt']:
+            self.assertIn(fn, result.output)
+        with open(os.path.join(srctree, 'sub', 'file.txt')) as f:
+            self.assertEqual(f.read().rstrip(), 'Patched nested repo file'=
)
+        result =3D runCmd('git status --porcelain', cwd=3Dsrctree)
+        self.assertEqual(result.output.strip(), '')
+        # The existing patch must round-trip unchanged
+        self._add_recipe_cleanup(recipefile)
+        runCmd('devtool update-recipe %s' % testrecipe)
+        self._check_repo_status(os.path.dirname(recipefile), [])
+
     def test_devtool_finish_modify_git_subdir(self):
         # Check preconditions
         testrecipe =3D 'dos2unix'
diff --git a/scripts/lib/devtool/__init__.py b/scripts/lib/devtool/__init__=
.py
index 5a9ac5cd005..7aeb98da37e 100644
--- a/scripts/lib/devtool/__init__.py
+++ b/scripts/lib/devtool/__init__.py
@@ -223,6 +223,70 @@ def use_external_build(same_dir, no_same_dir, d):
         b_is_s =3D False
     return b_is_s
=20
+def _git_unpack_dirs(d):
+    """
+    Return the real paths that git/gitsm SRC_URI entries unpack to
+    (mirrors the destdir logic in bb.fetch.git.Git.unpack()).
+    """
+    import bb.fetch
+    dirs =3D set()
+    if d is None:
+        return dirs
+    unpackdir =3D d.getVar('UNPACKDIR')
+    def_destsuffix =3D d.getVar('BB_GIT_DEFAULT_DESTSUFFIX') or 'git'
+    for uri in (d.getVar('SRC_URI') or '').split():
+        scheme, _, _, _, _, parm =3D bb.fetch.decodeurl(uri)
+        if scheme not in ('git', 'gitsm'):
+            continue
+        destdir =3D unpackdir
+        destsuffix =3D def_destsuffix
+        if parm.get('subpath'):
+            destsuffix =3D os.path.basename(parm['subpath'].rstrip('/'))
+        if parm.get('subdir'):
+            destdir =3D os.path.join(unpackdir, parm['subdir'])
+            destsuffix =3D ''
+        destsuffix =3D parm.get('destsuffix', destsuffix)
+        dirs.add(os.path.realpath(os.path.join(destdir, destsuffix)))
+    return dirs
+
+def remove_nested_git_dirs(repodir, d=3DNone):
+    """
+    Remove nested .git dirs/files below repodir (e.g. bundled subproject
+    clones in tarballs) so git tracks them as plain files, not gitlinks.
+    Checkouts from git/gitsm SRC_URI entries are kept intact.
+    """
+    import shutil
+    removed =3D []
+    keep =3D _git_unpack_dirs(d)
+    toplevel =3D os.path.realpath(repodir)
+    for root, dirs, files in os.walk(repodir):
+        if os.path.realpath(root) in keep:
+            # Fetched git checkout: leave it (and its submodules) alone
+            dirs[:] =3D []
+            continue
+        if '.git' in dirs:
+            # Never descend into any .git directory
+            dirs.remove('.git')
+        elif '.git' not in files:
+            continue
+        if os.path.realpath(root) =3D=3D toplevel:
+            continue
+        gitpath =3D os.path.join(root, '.git')
+        if os.path.isdir(gitpath) and not os.path.islink(gitpath):
+            shutil.rmtree(gitpath)
+        else:
+            os.remove(gitpath)
+        removed.append(os.path.relpath(gitpath, repodir))
+    if removed:
+        msg =3D 'Removed nested git metadata: %s' % ' '.join(sorted(remove=
d))
+        if d is not None:
+            # Visible even when called from within a bitbake task
+            import bb
+            bb.warn(msg)
+        else:
+            logger.warning(msg)
+    return removed
+
 def setup_git_repo(repodir, version, devbranch, basetag=3D'devtool-base', =
d=3DNone):
     """
     Set up the git repository for the source tree
@@ -230,6 +294,7 @@ def setup_git_repo(repodir, version, devbranch, basetag=
=3D'devtool-base', d=3DNone):
     import bb.process
     import oe.patch
     if not os.path.exists(os.path.join(repodir, '.git')):
+        remove_nested_git_dirs(repodir, d)
         bb.process.run('git init', cwd=3Drepodir)
         bb.process.run('git config --local gc.autodetach 0', cwd=3Drepodir=
)
         bb.process.run('git add -f -A .', cwd=3Drepodir)
diff --git a/scripts/lib/devtool/upgrade.py b/scripts/lib/devtool/upgrade.p=
y
index 3b5db4f2bf0..ce6342be6d9 100644
--- a/scripts/lib/devtool/upgrade.py
+++ b/scripts/lib/devtool/upgrade.py
@@ -26,7 +26,7 @@ sys.path =3D sys.path + [devtool_path]
=20
 import oe.recipeutils
 from devtool import standard
-from devtool import exec_build_env_command, setup_tinfoil, DevtoolError, p=
arse_recipe, use_external_build, update_unlockedsigs, check_prerelease_vers=
ion, get_workspace_appends_dir, WORKSPACE_PREFERENCE_LINES
+from devtool import exec_build_env_command, setup_tinfoil, DevtoolError, p=
arse_recipe, use_external_build, update_unlockedsigs, check_prerelease_vers=
ion, get_workspace_appends_dir, WORKSPACE_PREFERENCE_LINES, remove_nested_g=
it_dirs
=20
 logger =3D logging.getLogger('devtool')
=20
@@ -291,6 +291,7 @@ def _extract_new_source(newpv, srctree, no_patch, srcre=
v, srcbranch, branch, kee
=20
         # Copy in new ones
         _copy_source_code(tmpsrctree, srctree)
+        remove_nested_git_dirs(srctree)
=20
         (stdout,_) =3D __run('git ls-files --modified --others')
         filelist =3D stdout.splitlines()

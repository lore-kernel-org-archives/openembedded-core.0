Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.36])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34831.1796216030619788134
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 04:53:54 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=SiFkot7n;
 spf=pass (domain: est.tech, ip: 40.107.130.36, mailfrom: adarsh.jagadish.kamini@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qnUYhNEkp4JL8z5KQtExOwGondrkOBQHPcTZZuA1yR45MRrbZdvdr31dRMunH9HxDscxy0hvysr+bqa3ZpnGgjfUGLxwrPbUT6bOnAxekkxsXbdOHZNBkpwjY4egLXLFL3/LLmlL9Hyca0sUtdpKWSdtAtOYFvsvH2Z2IQ7D7M5yNDEa72WXNJ4M3khGTT20tS34kBDXrS0zjOa3uglikWBV9XbdxN6KKVfrxSm5uOpumr3AK3JH437nr107UORLssMwQ5nEmwdx+RO/63P8bCcrceN72z3R99qnk1dMr+I/VlGSaZ2gt8y0rjBYnVk8BwEDjfC8cIdZfyP3i1/kIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=le+vfMQLSB5MWqqEVBHaFDtQ8WbQZEy5lJe4BvP8Bp4=;
 b=sfTuHjnoaAAtDlPRDd/G1XfCYpZW2Yw+SDEYrVBxmAe10ZhN8x+eUpkkCaPG6yXl5ffIIQtTQLJlPkmewhEQaEfD1ZCPzqRgLJsvtBXaBUIZfGueE3u5zPvZsJe17x7sD7PX/f5iBn8PxULUoi3nRcRIBSkod4OkeWH9LrfxSwsLUz3WyNFO8VqFYSpLZbUbIF3c+Us6ynyNvvEPnLV959BX3BnHG8RS+ljeqEDFZKFZZQKPXd3OS8aB19f7j6LASquuw5dD3gILGQmtpUqmpFkT8koZFsObHbE4KqBAoLDeMyhyVc9Rh3TTVxBka8aiieZc+WRc/Ci9UPZsb6LV1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=le+vfMQLSB5MWqqEVBHaFDtQ8WbQZEy5lJe4BvP8Bp4=;
 b=SiFkot7nhlYKhzJuNmyo7yXrFO0zQErwlLlwjaCSsfNs4IdOr5tGbE/7zQfBID0QRsSEn97UUzhgQwKykUdxgrhzqzhGpinjzq0woaEGK2q9lk/udTb8VWItd8kmS5RtBETkQqEX/0K28niyKJGFwmjjyUOJ0rhBrGy0ECENc1GykQIv2z+xbTzMUPT5Y6dmrr458qFEFQodL9ssWnrVYWL+I57VSeZzT8wrKzV3qqImSvYVuJTa4FSEF06l79pcq/olt1sVE0UwfwOPo5clBFZi1TL+jWLfArQfYpZ2hjgo1K5e22w8b8tQIlAASkXn6t7AyRXRrO1nIpzQfIH9Rg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:396::9)
 by PA1P189MB3489.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:4f9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:53:49 +0000
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff]) by AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:53:49 +0000
From: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 2/2] oeqa: selftest: signing: test parallel signing and GPG_SIGN_SERIALIZE
Date: Wed,  2 Dec 2026 13:53:43 +0100
Message-ID: <20261202125343.310035-3-adarsh.jagadish.kamini@est.tech>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202125343.310035-1-adarsh.jagadish.kamini@est.tech>
References: <20261202125343.310035-1-adarsh.jagadish.kamini@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP195CA0012.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::13) To AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:396::9)
Return-Path: adarsh.jagadish.kamini@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS8P189MB1672:EE_|PA1P189MB3489:EE_
X-MS-Office365-Filtering-Correlation-Id: 98cd90a3-798b-4349-0fc1-08df50734f21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|17002099007|22082099003|18002099003|6133799003|261009223027099003|3023799007|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|11063799006|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: RC9c1HV5qbyKA98aRFqZKzF6+FOlyZUpDbFp4hd5d42o9eLru9nckBxl7M1C1LewgmDaHwd5Ca058G5y+YjkgSX2b9KOPrH5aw7XE9mmh99APQIY1sT7eY7zXeQEWYlGoVAJ4yGuUlbjI+PZyRrCLErFdmYTm+ruu9E2xbikUMXtc34gkwjXXZtOWQMo+Acbyqd1mrG6YG+mc1l8GS/qNrRViwZpwmkaJHAzT6o8qApVnRR86gZNYR+PBZqB7RLsnB5MLjV1CzhGWleS2KVXcPYfUNDYnE5B1h+btWVHSxggac32ZMLNni5+DOguXIcmOKxmb1M2H5gCW/ck51o+3Nyzw6ZHaOF3jhjJQ1eXkjuiXnm29vmCQcWP95a5JCieR+16g5iRgmg2p3cLbEDXEoY+2SLbBZuV0ByBS6Zz30KJUO84fFKzWCb13/x4OpLt/vRydAk8rdTxI53W0F4YMhQH+98nGPk6D0Wnjtr5BVEl+5mPnukq5KOpO1LxoQV4faaJqkim7yZnh34662/u/erLU8kyERAx92IYd/xtY1SvuwMvCSW2Da0vvuYtyBOSQFu1gRDGndG7V5UCulie+5I/6gB48R0bbn4oCW4AKLte4d5si2QrjLg9vNz0JK8RWA475+4ck0goUNlxgdviDC+5XgeSjDWSmzbvL1B89ls=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8P189MB1672.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(17002099007)(22082099003)(18002099003)(6133799003)(261009223027099003)(3023799007)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QYuuITG1mAdl/3rQ4iqbcNjrnGO33Pa62lx++jApWzk6HTeW2ZrRq/UaxxRn?=
 =?us-ascii?Q?Hp4HS01Zh0S8Xp/1sNL29Tg/N5VEJ7n/Qx5uHzS5VUyfjUZULbjXu5WKmO+H?=
 =?us-ascii?Q?B3KXQ+HMHQRpX5ow/HDqlol9YVzocxMiZvekYmIGN/ux/Ihz4XMdufrEBJrl?=
 =?us-ascii?Q?R4Opi/3edJ2GQcnjjotmm3ikw/6sP7qngNg48gC7WJmxufZ4KOamz4WU/U+t?=
 =?us-ascii?Q?dedUJa71WQaFfjItfHx79ELx7hHIxqqf8aR1+YgbD2SRG9pQdJmpC9vQL/Lf?=
 =?us-ascii?Q?U18MimBsXvebX0XQ4PfiOw9dfsSyx3dhogESmnThbcoROfvKezqCYQT+Ntkn?=
 =?us-ascii?Q?lQnryiLO9VJIFvn9vyxgaUIC6KqdgE1DUKrkbSPRnZ3iZdMKXcCEbVlV2Y3m?=
 =?us-ascii?Q?ZEStcO+AyXppQJf9UPXI+li45BqiM2mDKYv+0nM96Z6vquMHDOPUMWHqFFmy?=
 =?us-ascii?Q?IcrHzteqFMZ2/ACUUqiji5Gp1kWkRywS8qT+C0KtcOHqcztSnAUad5GVhmk2?=
 =?us-ascii?Q?Kzj+L3hFNg1XoEYxLShYRSJY7rPJ9zi2jmJeOaooxSdJvmnmlPjmf/+Mx+OE?=
 =?us-ascii?Q?lWh1gPHn/ZIon0m2I/cB5laUwZUZvqyRQo8Jba7j0QRx92B2v1bm1Plw3P5G?=
 =?us-ascii?Q?iGM7NZI5Ou0YizQQ9C0fbFyQ3P5oosEQngnLg+GBcx+FZugSrdNoTJ7KgXyU?=
 =?us-ascii?Q?240lBQjxqSTHXDIVObyZlVIgdgRWzlhgksUXsPU2hRfUDYZak9/yJkrHSbWb?=
 =?us-ascii?Q?/XQgBVfAUNR7UGOJ5/JvXy4Vs3cb+fUxgZculaf3xgtB1h6oUL5/Hq/Pjjiz?=
 =?us-ascii?Q?mNy+lutmlIWj9E/0PCCBXZ1uJmanI4fbjocR9uE8dMqGSYFWs9CfS6K4Ux+W?=
 =?us-ascii?Q?OoJZPQdbt+wB1j1e+XZ92A8Zdwg6V2oRUz7oem0V3LoTwVi9pkiMCbKbarjP?=
 =?us-ascii?Q?EFPt1DKvNHUSaen0uaFJIIL5aqsH5LkJzAaDrebtvaI9bpp5EOhyM9tKwAXD?=
 =?us-ascii?Q?UMA0K7YNGQ2yLdAfCmF/RbPsDDOXike8lj0GsyVulpFqAXk2RBmAZC1AnwX6?=
 =?us-ascii?Q?qn8GjoxZC1hGCSIlykd9LjHL5olO0zEGf7196/M/+wnghoVDJx0cAjTbNi57?=
 =?us-ascii?Q?piAdNCk7PPkArslCPGjbImfocXmRLq0N+0cRHbvpe5e4A58qIF8mbstaLGFH?=
 =?us-ascii?Q?H5dRKfD97U6Fglfd4dPMpEKilBRhVkx4ufZRzZx2fZjXtrZ6svzp3iCEg3/E?=
 =?us-ascii?Q?kotlxr9H9Lsb5O1EJcun1LgU2H2/Bvi7SiPi5n1Li4NTlnDb0AdyCYPkP8a7?=
 =?us-ascii?Q?U3Im9MXT/A4+bOs0C5HbEDC79yDuKaVRNpxhqbE0MKEf+NuyaGkJIVpqeZsQ?=
 =?us-ascii?Q?Y1yDXnO/2m/NFCKDxCd9c2YuvHgMtwb3NPnks/UotS2TQFHC2/MaNWhfrYaC?=
 =?us-ascii?Q?TEwYYwIZhJ/fN4cjUaajblQ5VLZfuNWPceakIrKV5t2Jt/I6t71QwsyKY8Ir?=
 =?us-ascii?Q?Os2/fP3L9Zrh2ZfU6hxRwOrzZ6loDT9H1NXXRimqbrrg0l8/naCnAJ9v+PLm?=
 =?us-ascii?Q?cRL+8556KV9ErKrfcpFSF98TApvu0iLhZUg2E81pGVYpEu9TcP9HPIMtYb36?=
 =?us-ascii?Q?r5vSocr1dxaiRs/W8m22Qq5rR2WE0YROxotizi6BPfv/svYP2vysJsV70TZW?=
 =?us-ascii?Q?qkskX3e23dp16Nykm2MsnQ7BJgZoYM+r/un2ll1lMzS987HDZh4C8avDUHig?=
 =?us-ascii?Q?OHh1atJBNVVpSBwzLhca+l/wSzBvYUL0b5WZ0BaB7/o8kSyJZ185L/kVxjsA?=
X-MS-Exchange-AntiSpam-MessageData-1: KMRuTYvwwtJPr6CdqJJwuAhDmnYidiTnXOw=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 98cd90a3-798b-4349-0fc1-08df50734f21
X-MS-Exchange-CrossTenant-AuthSource: AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:53:49.0062
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: luLVmu457E5a1FV3IzsQVa1+lOKfAR5ixvRD+91RRo7FKtTfLH3n50/roUkl5jpCG8yRCLbNz98EjK5DNg3EK9tapRTGm824Ciw3XlN2prU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P189MB3489
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 12:54:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251831
Content-Type: text/plain; charset="utf-8"

The existing tests enable auto-expand-secmem, so they can't catch
gpg-agent running out of secure memory. Sign 64 files in parallel
against an agent started without it; 44 failed before the previous
commit. Also check that signing waits for a held lock by default but
not with GPG_SIGN_SERIALIZE =3D "0".

[YOCTO #16480]

AI-Generated: Uses Kiro (claude-opus-5.5)
Signed-off-by: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>
---
 meta/lib/oeqa/selftest/cases/signing.py | 98 ++++++++++++++++++++++++-
 1 file changed, 96 insertions(+), 2 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/signing.py b/meta/lib/oeqa/selfte=
st/cases/signing.py
index 6269536d1d..6a86d71bfe 100644
--- a/meta/lib/oeqa/selftest/cases/signing.py
+++ b/meta/lib/oeqa/selftest/cases/signing.py
@@ -16,13 +16,32 @@ from contextlib import contextmanager
 from oeqa.utils.ftools import write_file
=20
=20
+def detach_sign_worker(args):
+    import bb.data
+    import oe.gpg_sign
+
+    gpg_bin, gpg_path, tmpdir, path, serialize =3D args
+    d =3D bb.data.init()
+    d.setVar('GPG_BIN', gpg_bin)
+    d.setVar('GPG_PATH', gpg_path)
+    d.setVar('TMPDIR', tmpdir)
+    if serialize is not None:
+        d.setVar('GPG_SIGN_SERIALIZE', serialize)
+    try:
+        signer =3D oe.gpg_sign.get_signer(d, 'local')
+        signer.detach_sign(path, 'testuser', None, 'test123', armor=3DFals=
e)
+    except Exception as e:
+        return '%s: %s' % (path, repr(e))
+    return None
+
+
 class Signing(OESelftestTestCase):
=20
     gpg_dir =3D ""
     pub_key_path =3D ""
     secret_key_path =3D ""
=20
-    def setup_gpg(self):
+    def setup_gpg(self, agent_conf=3D"auto-expand-secmem\n"):
         bitbake('gnupg-native -c addto_recipe_sysroot')
=20
         self.gpg_dir =3D tempfile.mkdtemp(prefix=3D"oeqa-signing-")
@@ -34,7 +53,7 @@ class Signing(OESelftestTestCase):
         nsysroot =3D get_bb_var("RECIPE_SYSROOT_NATIVE", "gnupg-native")
=20
         with open(os.path.join(self.gpg_dir, "gpg-agent.conf"), "w") as f:
-            f.write("auto-expand-secmem\n")
+            f.write(agent_conf)
=20
         runCmd('gpg --batch --homedir %s --import %s %s' % (self.gpg_dir, =
self.pub_key_path, self.secret_key_path), native_sysroot=3Dnsysroot)
         return nsysroot
@@ -176,6 +195,81 @@ class Signing(OESelftestTestCase):
             # gpg: Good signature from "testuser (nocomment) <testuser@ema=
il.com>"
             self.assertIn('gpg: Good signature from', ret.output, 'Package=
 signed incorrectly.')
=20
+    def test_signing_parallel_existing_agent(self):
+        """
+        Summary:     Test parallel signing with an already running gpg-age=
nt
+        Expected:    All signatures are created even though the running
+                     gpg-agent was started without auto-expand-secmem
+        Product:     oe-core
+        """
+        import multiprocessing
+
+        # No auto-expand-secmem; disable-scdaemon makes the failure reprod=
ucible.
+        # (Test written with AI assistance: Kiro)
+        nsysroot =3D self.setup_gpg(agent_conf=3D"disable-scdaemon\n")
+        gpg_bindir =3D os.path.join(nsysroot, 'usr', 'bin')
+        self.add_command_to_tearDown('%s/gpgconf --homedir %s --kill gpg-a=
gent' % (gpg_bindir, self.gpg_dir))
+        ret =3D runCmd('gpg-connect-agent --homedir %s --no-autostart "GET=
INFO pid" /bye' % self.gpg_dir, native_sysroot=3Dnsysroot)
+        self.assertRegex(ret.output, r'(?m)^D \d+$', 'No gpg-agent running=
 after key import')
+
+        datadir =3D tempfile.mkdtemp(prefix=3D"oeqa-signing-data-")
+        self.track_for_cleanup(datadir)
+        files =3D []
+        for i in range(64):
+            path =3D os.path.join(datadir, 'file%d' % i)
+            with open(path, 'wb') as f:
+                f.write(os.urandom(4096))
+            files.append(path)
+
+        gpg_bin =3D os.path.join(gpg_bindir, 'gpg')
+        tmpdir =3D get_bb_var('TMPDIR')
+        with multiprocessing.get_context('fork').Pool(32) as pool:
+            errors =3D pool.map(detach_sign_worker, [(gpg_bin, self.gpg_di=
r, tmpdir, f, None) for f in files])
+        errors =3D [e for e in errors if e]
+        self.assertEqual(errors, [], '%d of %d parallel signatures failed'=
 % (len(errors), len(files)))
+
+        for f in files:
+            runCmd('gpg --homedir %s --verify %s.sig %s' % (self.gpg_dir, =
f, f), native_sysroot=3Dnsysroot)
+
+    def test_signing_serialize_option(self):
+        """
+        Summary:     Test that GPG_SIGN_SERIALIZE controls the signing loc=
k
+        Expected:    With "0" signing completes while the lock is held; by
+                     default signing waits until the lock is released
+        Product:     oe-core
+        """
+        import multiprocessing
+
+        nsysroot =3D self.setup_gpg()
+        gpg_bindir =3D os.path.join(nsysroot, 'usr', 'bin')
+        self.add_command_to_tearDown('%s/gpgconf --homedir %s --kill gpg-a=
gent' % (gpg_bindir, self.gpg_dir))
+        gpg_bin =3D os.path.join(gpg_bindir, 'gpg')
+
+        tmpdir =3D tempfile.mkdtemp(prefix=3D"oeqa-signing-tmpdir-")
+        self.track_for_cleanup(tmpdir)
+        args =3D {}
+        for serialize in ("0", None):
+            path =3D os.path.join(tmpdir, 'file-%s' % serialize)
+            with open(path, 'wb') as f:
+                f.write(os.urandom(4096))
+            args[serialize] =3D ((gpg_bin, self.gpg_dir, tmpdir, path, ser=
ialize),)
+
+        # Fork the workers before taking the lock so they don't inherit it
+        with multiprocessing.get_context('fork').Pool(2) as pool:
+            lock =3D bb.utils.lockfile(os.path.join(tmpdir, 'gpg-sign.lock=
'))
+            try:
+                optout =3D pool.apply_async(detach_sign_worker, args["0"])
+                optout.wait(timeout=3D60)
+                self.assertTrue(optout.ready(), 'Signing with GPG_SIGN_SER=
IALIZE =3D "0" waited for the lock')
+                self.assertIsNone(optout.get(), 'Signing with GPG_SIGN_SER=
IALIZE =3D "0" failed')
+                default =3D pool.apply_async(detach_sign_worker, args[None=
])
+                default.wait(timeout=3D10)
+                self.assertFalse(default.ready(), 'Default signing did not=
 wait for the lock')
+            finally:
+                bb.utils.unlockfile(lock)
+            default.wait(timeout=3D60)
+            self.assertTrue(default.ready(), 'Default signing did not fini=
sh after the lock was released')
+            self.assertIsNone(default.get(), 'Default signing failed after=
 the lock was released')
=20
 class LockedSignatures(OESelftestTestCase):
=20

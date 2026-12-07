Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.12])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13649.1796640760243475756
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 02:52:40 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Tj8Rd1sX;
 spf=pass (domain: est.tech, ip: 52.101.72.12, mailfrom: adarsh.jagadish.kamini@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XFlAeSwaakoKYAN9P6iqQUmincn6VGQlvwsPV2k9R1OCyj6CqE0+dCJwhhrH7AUn/lA0sI1U7C8rDyWuQAzHSin5E66J3yTzlEZNMtgt3kLAOidRlmeFoMIV/6bM6HWlItDXpg6IVH9AH3p2Hu7lPdvTMIQQm8xYC+YCg1pU6mGq/YAPMZ8uecFwzEkoIW0EI7BWyBHvZU4WXu+fjZx+kpMTujFBlCWROpqmDaS8+d/OTqFUdmS9h9krEFgGywWu67rJ1gZKK9uypFuqvrfxzCjN37uTrGTiU7hlwYEA38KxvcYPZjCwCsepnmd4//oWgyfI8OR6FY6W810+f8HGIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WHcYiZREOD+HwQkrZ09MVZjeZS1lJQlfEL4kU7+k0qo=;
 b=a+eJGHIQqxfvFnOb5ehWpytMmYOAdXKaMdaRs3J0RiwxE3nC3cMYnrzWKTPnnLLdnQqfwZ5P9pbw0W6aAaCmcjxs6rk9MLD3Lxhpvr8cxWQZfVbZ04rVM0qAuycp5x4NF+mqRIrRW7XXjfjDneiI6BD7K1xC4sj1nAOJlZEt1t9CeghdjCycyOoTzQRR+ZCjPUNUsDuR7tAo2alrLzEjOl2Daf9YvMonC51RS1xVaoegtSVZ1SVq9H+jou/2F9wQQ3sE29HoYaKiPbhsKGSaeKaa6H59kkTqSwOAfpFcWQZx42XjNoyiXG9f/gfLjRCQAonT3pJNZIOieIflLD5O6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WHcYiZREOD+HwQkrZ09MVZjeZS1lJQlfEL4kU7+k0qo=;
 b=Tj8Rd1sXGGV6bx9v2L4VmHwMwVxfyGcjiIgSbE+pgqewz28FqCnmOxYP939jNrK4ddBchtZpoIMaza4fS03Hc0nHf8SoOoZ1vGxuIv9BH6K+BaZVXRs9LZBHmggJO/wTyujSPdw6aEyV1EhW0T2pFLm7f+mNKSaCtSnDNeBSU+zJHEuBfCSPMNMYyJW/ADKp0JKmn/lnWv/w0165NBUhv6rk/UhsjqxXwA+g2U+IBQOwaqN69zqJsH7xW0ZkzdZBEV1iEz8rIFJRPR3TTrjwlSDEPNFVdN3oHmm2IaEJ1znhBFQtzv88iEJtpKZuYaOaXWDLLUK9dT7VC06nJcM0AA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:396::9)
 by DU2PPF263DE4200.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec
 2026 10:52:32 +0000
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff]) by AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:52:32 +0000
From: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v3 2/2] oeqa: selftest: signing: test parallel signing and GPG_SIGN_SERIALIZE
Date: Mon,  7 Dec 2026 11:52:28 +0100
Message-ID: <20261207105228.776445-3-adarsh.jagadish.kamini@est.tech>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207105228.776445-1-adarsh.jagadish.kamini@est.tech>
References: <20261207105228.776445-1-adarsh.jagadish.kamini@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP195CA0012.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::13) To AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:396::9)
Return-Path: adarsh.jagadish.kamini@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8P189MB1672:EE_|DU2PPF263DE4200:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4eb7020e-36c2-4e73-842d-723940c7bbbb
request-id: 0b6ca1e3-a873-4e9a-874d-08df545031e1
X-MS-Office365-Filtering-Correlation-Id: 0b6ca1e3-a873-4e9a-874d-08df545031e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|10070799003|1800799024|23010399003|366016|41320700013|17002099007|10067099003|56012099006|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261009223027099003|261022075727099003|261026140227099003|261102123227099003|261028144727099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: KGC4YS14GySh5rR2jyzsOOPIg+2NX7/JmEFBuAhVoQao00X1exSIJn30qESJYxJe474GaOQuLfzK5Y1iZEaDiUOISTX3s3ToFMxre7lUeXC0KF51ziudsFv8jNaXAnNQmzGJ9wA/UpEUWfXXTYAH3aBPKnRkD11/JrIQGYrgfN8m9R9dDH+s4oI8Mg9b3UZHKDBZIq0u1RgjRctYxULCNthrYWnMYX9dnKVqqOJz4nvnwKmN/b/msykw8DIf6w2p0BbpAsodG6vWs/U6P2LRUBnp4dEjhqicUd6lojEkWUSkCcoGXyuEHpF1QKMTF0hXMrXf+Mh42dqEYSdPLNgDR7oMDylFkPFdzoj7AO466Yx6HoAbV8g35330TecHfX4/mDy7s0rP2UOjL0OeRr5MT4OuYSDQpaQrp62WRiebo3XhIU0p1EaoPZsBd6IQRXGLgEFUCcxM2YlZi1c0fOu130f+zHOSfkXlnhpiwi6jlhGdYqWu7E/si+XeM8DzhhRbrypdzRy6lM9UOnQUeE03dJ5cExPDvCr3u8XzpfdxpwUg5tJX0rxYl1UG9nijGWi26OaS5gUoMDV2Q7SqZHVLacNZ53V1JFmO4rtFYczJ50KVK4JGkzvAvqUjnLbpA2XbJqdqQEw3VtC9N4SMM513UDqlQJGTszMlc54Tc6AVqcY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(23010399003)(366016)(41320700013)(17002099007)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261009223027099003)(261022075727099003)(261026140227099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6p6uFqrE4K5BM+833/51WK91TUD25dpgtQHZ9WzJrWfEXOP7Q5adbDL8cGLE?=
 =?us-ascii?Q?q2xQet/Oluzj9ip7AmSY5sK8bEWmsMKGlR6zUBY5w46LOQvIWrlNREFkuTG0?=
 =?us-ascii?Q?sux4JcIs2Bp83eOJmZBIvTNxz/0YbsirfUPan2RsXPNtQD7Dqtl/y2WvY+O2?=
 =?us-ascii?Q?qmy86SNT6f7oafEgXF3OFFaiLV2trWtSMOU8uDCIbJqFnotynWqjJLSGQdMy?=
 =?us-ascii?Q?26cxj4GYAkLG/SOLPsyIkZvRBz8MCqyCvF2200njJLRAFbXzq0SgOpJoowa/?=
 =?us-ascii?Q?CUocBotGaBvXmw39ab3ug6s/2YQ5BgU0PDf90ug0J0MeVfb0+CGCpY224uZO?=
 =?us-ascii?Q?Pkfq/GGpWAmR0roIeWE+8XwRyj4QmAfHOsnsrrtaemTH1Z64ULFM9C274PAQ?=
 =?us-ascii?Q?7vo+vPZBpG+rNsVgq5Yg/DuL9GzF+SorsM8sf5/5M640AF0+hf2K8g0X/kVK?=
 =?us-ascii?Q?XIIlKsZ3OZ6+Adjif8HchhDzZS7+b0UaCGvz+3nZh1JZDPKW6831qOzyo7oE?=
 =?us-ascii?Q?YIAD7CRargQUw72dulB9Ms3cM63JhKtCAH2d8/Kuo/6VYIkBaIcifIapWxl9?=
 =?us-ascii?Q?e9UHRg/W+Hsy4Ln/9KhQkzGPpGfMt0LealzjlznDFfj2lqoT47sPMQvjjdV5?=
 =?us-ascii?Q?6UjeeI5RQ3l7fsXR/FD6p+Th0mskwozLkJbQG/XTDVY4qefIazaqKpeCwo/V?=
 =?us-ascii?Q?wooc+joKOCt0b8aiZyTca0DPRUcrDmYu+FdtMZBwC3F29x1vk3sw0ymQaGID?=
 =?us-ascii?Q?9khGcWa+mL4thKzvTDcIT65uZYxlKx5/6UREirKoYW6+Wekp7BWx4fXzof2B?=
 =?us-ascii?Q?RvKTdEjTJPhhK+PnK7NEGvbKomYNueA0qrbYML5/+tQmAuXSPKVYObnSaStG?=
 =?us-ascii?Q?qQ5jV7R+YWsKWddpk2WDvO+vSNGqAX14wvWqONBelDKtoooe+RUsfAYho350?=
 =?us-ascii?Q?S9GyvAYU++SzDiuo3ij55h3kBDNCFtsKCU8AI4qq+ZgZ7zsEf4N7HacIOiv7?=
 =?us-ascii?Q?3ddpFz9s0XRrZpWNzF2MrtuE1Un1Qgm1wOzeNUEPPIqcaGi54/vMi7B/tgLR?=
 =?us-ascii?Q?M97jJ/PoCjOlygNZHtkl32uMn4Es4dGc8J1tLGnEgzwq6KTLRUPcionlthqa?=
 =?us-ascii?Q?XkRmQ+7aU2hhlPx8z97tRr4K+Xs8ZCv9uxC+5TKbt5YIduHsM5ZSnnY7qU3M?=
 =?us-ascii?Q?ME1KVdt64trCerztLCEfXfE2Dzn/x83+zM6XRU/GusgLzMMkAaLbkntboJ3z?=
 =?us-ascii?Q?hjRVgXClxIFXj4lzydgjTG8lbgVpL2SmOOY1MH6+wOxw+qS7jRpCiWiMDPmB?=
 =?us-ascii?Q?nwda4FnYOe8haePgqcaJ+Tse5d1a8Uq29yG9GcPUCHe2wOo4QGwr9+9Y+NJZ?=
 =?us-ascii?Q?9Q+uOKd2XE9OtE9rnIL03WSc0huCQtvutILEKvacAkec17SRDVslQaqG+7Jp?=
 =?us-ascii?Q?JWuV3tcITR2bXAl6jPGGrz27g+N1IXPj5oEEeei9/XS9NVv+CFD9USE8EXpl?=
 =?us-ascii?Q?OWVXODJIAr00SQTMZbNJlq4VtQ4dTz3oBahQCSjaOqHQTzgHwpjd2NXtR5jD?=
 =?us-ascii?Q?/Cc4Nqc1wL8RRC1KjOoqJqflwn9lbx+/Tw39fZhsgVT06QeR7KFspk/l6jEl?=
 =?us-ascii?Q?IVJZkE8ZfGXGYiu8kN5gBSLTmmRY3Kw05/ZK2Tq27tUZUO8JCFO4BuCQtL5z?=
 =?us-ascii?Q?NSCpphHzbkZTq5Id5+qPmNIRxFf62jQ/euhFBsSX/0c4Gc0N6eEzlO4b8HJV?=
 =?us-ascii?Q?HPHChzhauONQllCDqHuYBXYcpkKibO91t+etwoLurX83O9szeYV/Ts0Ed0Kq?=
X-MS-Exchange-AntiSpam-MessageData-1: 2fJMiGeLZ8L6imcKmWsxElN7sNYaCOmdiMw=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b6ca1e3-a873-4e9a-874d-08df545031e1
X-MS-Exchange-CrossTenant-AuthSource: AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:52:32.1865
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hOyXVp6K1OMnbpnQmvxTZ6HkxeHJpx/nVeiuXmQM9LCb9r16/XDA55fh38CNq74g2Sb9XRMGC/FtFBE6E1C5OIpmpSu6M0h59ekJGMh1JV8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PPF263DE4200
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:52:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252189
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
 meta/lib/oeqa/selftest/cases/signing.py | 95 ++++++++++++++++++++++++-
 1 file changed, 93 insertions(+), 2 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/signing.py b/meta/lib/oeqa/selfte=
st/cases/signing.py
index e36a5cd0f6..b121920ad8 100644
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
         return nsysroot + get_bb_var("bindir_native")
@@ -177,6 +196,78 @@ class Signing(OESelftestTestCase):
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
+        gpg_bindir =3D self.setup_gpg(agent_conf=3D"disable-scdaemon\n")
+        self.add_command_to_tearDown('%s/gpgconf --homedir %s --kill gpg-a=
gent' % (gpg_bindir, self.gpg_dir))
+        ret =3D runCmd('%s/gpg-connect-agent --homedir %s --no-autostart "=
GETINFO pid" /bye' % (gpg_bindir, self.gpg_dir))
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
+            runCmd('%s/gpg --homedir %s --verify %s.sig %s' % (gpg_bindir,=
 self.gpg_dir, f, f))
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
+        gpg_bindir =3D self.setup_gpg()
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

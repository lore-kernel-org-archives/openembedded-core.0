Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13648.1796640757162015203
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 02:52:37 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ja8fAwPf;
 spf=pass (domain: est.tech, ip: 52.101.84.54, mailfrom: adarsh.jagadish.kamini@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V/PwFDMy1yGPpjkonpvCaiTo7OCsBqoZxnSHIQsgTlmNY8lNYt12WgZJ9CUeHIJ+5RMdJpBkSN3ZYfg7G2gTQ1E4w0rDUgMA2hF8imd4b7cEl5K/HHDvdISRgC7JHZ9jh7nuD12fcDWhcSBrWfK1+8GkM7snROY6SDe3OHtXeAA8CInsiE3zCwEHoAQcnO+eVZrOmDMoV2v9g3wp2L9g213ZL7ak9K4yMCUjKtGa94sGR66/tu4ZlpeTdUFmHo0hHKjU/WA4cROrrcKpNDXJ1BKPHkKAaNkEIKcSn+EC+znE3ACRS6YclZuA6n2T8yTUywd8Rxsog5G3jGE6O/M8ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9tZM4U6hYXAoOdnnjzAHTI5Td4kbvrJRTgUn/TgNH0g=;
 b=LIxHk47iDiWEarJmFjgTdxZN2k3VLThx3hXaGZaZGjNO3EU2l17V9gAhXS66aAMHa8CMHch+MZyBZyB6XTvDGNcsg6REhurHSXuh1UA74LYt+Ykrfw7b97WsEoo7LjB/knHvzzvCwMT5Xlu/QF8+XH+yK0t+1tls4Mk5Ifi/EikiPMrI1xD1jadDfsY+22E3ipvLkRFYyuGO4Au4LGSvUFQrFIsHMpxJVPN3wV33zGvBcc96mV6WMh5L4VmbZbUufxEXTtV77jskih8XhjkRbpKxMqTK3GF62aqMIXlGgEIii1y/88ceGbF/qV7Hu+bgdacaVg3VDA5D3bD5TVvhYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9tZM4U6hYXAoOdnnjzAHTI5Td4kbvrJRTgUn/TgNH0g=;
 b=ja8fAwPfzTHeGLtjHZ1O2XUTci8mD70RMAszFUSWm5wtW4EpWI9jV8h7mjcpi+54fY7m+sU0y4eBJGcNwKO3mVXSZnp87XXvzhYjqcLyUsSsz62o6KLGM3R+nZCMGZM/ZokP0BYBv4WTey9kXQhS2j8gIxtif/QY1RepQlNxJqYa8Hu7AquG4rvDBE50T4THt306rKen6XVsZuYVq5KyNmiKf2M3zhwToKNSUnWdqr8y1ZgWbzZQCdhkw8hig7q6zoCeDJyX9dCJzVpGWi06VGvCsDW200/SAMz69GPKQF2cgUSZjnLeE71KX/m/QsrKBOlwlWPMUR57tbUNAk3R+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:396::9)
 by GV1P189MB2930.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 10:52:31 +0000
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff]) by AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:52:30 +0000
From: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v3 1/2] lib/oe/gpg_sign.py: serialize signing instead of passing agent options
Date: Mon,  7 Dec 2026 11:52:27 +0100
Message-ID: <20261207105228.776445-2-adarsh.jagadish.kamini@est.tech>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207105228.776445-1-adarsh.jagadish.kamini@est.tech>
References: <20261207105228.776445-1-adarsh.jagadish.kamini@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP195CA0015.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::26) To AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:396::9)
Return-Path: adarsh.jagadish.kamini@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8P189MB1672:EE_|GV1P189MB2930:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1345f716-7105-4213-a961-e0a8a07762e8
request-id: 012d470a-516e-4ee3-c73a-08df54503118
X-MS-Office365-Filtering-Correlation-Id: 012d470a-516e-4ee3-c73a-08df54503118
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|10070799003|23010399003|1800799024|376014|366016|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261022115727099003|261022075727099003|261021123027099003|261021121427099003|56012099006|261021135927099003|10067099003|11063799006|261009223027099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info: OmaV2TlFVKEc9HQEb/GDFe7Czu2uDlTZbfojjjHtZiDefYP4pP3h1RCy5Dw3UZfKgLZvTGq3qgAE6zC+5T30LgxElti++xi3CLq/QcmG171oDRwTGz9b+AV991jdOwWjQrHBdoLIFuTKORl7jJer+v4VzW0IejLX2qEzxnntJbxZhCEDLVP615Jkuy0fNpXwHvWd3T5MfdZrORPJNAFmRfm9xTSwThlCqUI4ifh0H8I6NE3cVApBXjRxYQa41FNhdXQso+ywe4ZbBK/KO9sCluPDtCc6Oa4nA1ijNt+yR5QIuzw/OVsQJ5JH3XKcCf9fLjqM5OKihFu6ELZMjoS/bxL0EPtviY7h5+odLtNbxKJ/nMDupYfUCQD0hjjpPaOwS5LQqVwKgLUjpqitD+J36kfHrJXJaHYFEGhOVFkcxaisvlIaLCMIbb3wyZBmROzX6FlMJpJGeVa2+YBvfBq6HjkNsZgrtk1Ew2ENWeCKYLQjpzFtlUequ3KZncRuYFIwNZEiZuUKyIIOtF73yKJhTyEZl3rsC1w2g0LQ6YCbfoPXHpY/TKi+xshm592e+ME9M61UL/sJIhHpzUfL/6QcW6pCeKatPKTibEnlOFSsdFiCBiAZJ+VKg6kyeok1nJybyqTj5NNNtbisC/AHhDHTOldvAAuTU3QHBsvT7FfGR38=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(376014)(366016)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021123027099003)(261021121427099003)(56012099006)(261021135927099003)(10067099003)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mtDmNIWRSk7zgBME9x+dAayebWn407o5m++s0eQJL0Xf77YG+3v5GQy0AjVl?=
 =?us-ascii?Q?a7AqOhcVagUG7o5JFl+q96/JVTWpxspFHQftaeEQlCN0oXy1V9e92tqUzF1d?=
 =?us-ascii?Q?v0lMKwoDdR0RmaM7fKaBYRhhMuybE7FH4YZG3fY+m/ofGBF/uYRUrQm/dg1M?=
 =?us-ascii?Q?RDsPoZgyxlHwzLYx78NwKnv2BsDr84nhZohgXEzyX1S2j6usEL0PWc9Agl4+?=
 =?us-ascii?Q?GxHPYhOO+CB4aw6os1LDPkHADI60UDAPdce4v723Qy/WPxtfENcRC7PFHqeh?=
 =?us-ascii?Q?LfLiTKTpvdROvcMhNfi9Pylp3qBHvFWk+f2RDoX36knMqFnETGU8fyh3wB2B?=
 =?us-ascii?Q?OeoUoirhXMqJX0W1R6+ZPxBpaOaw+5BzhP7uzhVAgHdOKL+XB9jB0oQHkuY7?=
 =?us-ascii?Q?JaVjDMrCcZ1Mxh5HC4LR9dTlG5H9CfT6h5tqfWkjCBiQpG43HlN9fVaIXLoy?=
 =?us-ascii?Q?xP4GlZCI9wJ7d5dpZbg2NG6oNpR57MMLlS5vRWA4/G/1LF35o2yphrs5RqzM?=
 =?us-ascii?Q?JiK/jBjlyKuEfWY2cBtnaM1JtAnKRNDvOJBecdXG9883VaBmMzF31dGL0dYL?=
 =?us-ascii?Q?O4qky7JtMo5YK0ROXLaboXXMttgjblbEi+fDR3RJ7ByJyWDGTJJ0Lg3LgLdv?=
 =?us-ascii?Q?xAu3ocqECtVW3qZTb9L6HkGI+Q0tTkL7L5Dicrgm69+qisZr7E8tkI9P6kLd?=
 =?us-ascii?Q?a2aGHajxg8kCpsrh1Z8rFIrj7JT7xhOkOzwEsoW8rw+yg61KQvqHg94qHkoJ?=
 =?us-ascii?Q?QAbrSMOlDBubmEwtZmDnZn9uX6Z0tL4f51cCbjlE7Htahr98CeF+3EyQHVU4?=
 =?us-ascii?Q?271hscxWx08ULjoNvGjBtLkyEiO15E54qeXujjwLFp1/3abMjZrQaMzuD/pz?=
 =?us-ascii?Q?qqZIlhYDaEIQ0Q7Tt6PUtO5+z2Hccdbi/lpmP02AUk2Q1xJsZTziG7mEukIY?=
 =?us-ascii?Q?Ro1aR1+1JoPmw6JB858G4dOHNzxX18SDVid+mYtsBr8yTc0I/Yhweqa3s77P?=
 =?us-ascii?Q?Qu3N4p4Xy7TD1Xx9rCpTxFdFshZQL0FiLU1Q/ZyiZSgeDHSNY7fL/4XEBOeD?=
 =?us-ascii?Q?KIyOLuPqefz9hM4OKz7DB0/flHVP7M63b0R+UTckbuo6zS5ovGCPOTaYSehV?=
 =?us-ascii?Q?bZEV9ugJjP3W6EoQ2qzxfelYDWs05xNo2KtV8RX6p+x5DEcvY/Y4xNfT6m6A?=
 =?us-ascii?Q?vrUhd0ALEQ8RKsHwbs2zWW1+3f/51U3OyB9dSKVgSjIgRTxgAda7ycVL9TXO?=
 =?us-ascii?Q?MsAluzOlynaI5QabKkIgWd/bPMXWmiTsuILwepNauJGfYMzFik+tTab3JkFD?=
 =?us-ascii?Q?r8dJJa7iex6hydBEBZ1iV7wG48jG57x0epPq6eOF2MbTxjGQ8VZ+SMZYvjuv?=
 =?us-ascii?Q?cXa5PuEVWk0+seUq8lnl4OV56kAcd3LGtEaMFMdC9uEEGC14laIETif42aWu?=
 =?us-ascii?Q?CHQRRg4jFbk+//PZo97CFB4896h0ZBbRAt4p1xfM5sIc7+qqRwYjYQJPlWmL?=
 =?us-ascii?Q?pgRQoTgFHckt5pG76gWwBdhPz7PD7fkcnNqStkIZnLoM04kxZsxaJdyFbbb+?=
 =?us-ascii?Q?eTI+PpdwzIaYRzXEQVUTGmKqCVrF1n7H27Hx5iP8ArlHCgswcRcU1QEqa6Wi?=
 =?us-ascii?Q?6JcKk4ePLMQi2mbsVqkpV8J9Ep90njbDKmUtA/q39PPI3s1h6qgvE2P4Obv0?=
 =?us-ascii?Q?SmqKEfJSQ9/CIR00vzFDNdgnAhzyDzkoMDsrhlGiWRk5XtG37Wan53am2aPh?=
 =?us-ascii?Q?9kkvK1B53FDoZWvlYYPVcxYoiehsF0iCA2mx0gQkCfc5QosMyT+EhdXELKVi?=
X-MS-Exchange-AntiSpam-MessageData-1: F1vYpH7nhvUh+N3KucjeoZZDJPRF9lJmpVs=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 012d470a-516e-4ee3-c73a-08df54503118
X-MS-Exchange-CrossTenant-AuthSource: AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:52:30.8660
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +mW9+mrsVjPzkWt6pvtiPu+f5BDskcm5W3Ut3D3+miZjAeoSB6ZRyiykwexc9LR3JT4iGP8VLq0tC9hgHo7SSzF5UBFflb2p179LdceW25k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2930
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:52:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252188
Content-Type: text/plain; charset="utf-8"

The "--agent-program=3Dgpg-agent|--auto-expand-secmem" syntax is what the
gpg manual calls a regression test suite hack, and it has no effect on
an agent that is already running, in which case parallel signing fails
with "Cannot allocate memory". Instead, take a lock in TMPDIR around
signing, which serializes OE signing operations that share a TMPDIR,
including sstate signing. Set GPG_SIGN_SERIALIZE =3D "0" to opt out when
the agent runs with auto-expand-secmem.

In a signed core-image-minimal build with an already running agent,
138 of 141 do_package_write_rpm tasks failed without the lock and none
with it, with no clear slowdown observed. The cost for sstate signing
was not measured. Tested with oe-selftest -r signing, not with TMPDIR
on a network file system.

[YOCTO #16480]

AI-Generated: Uses Kiro (claude-opus-5.5)
Signed-off-by: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>
---
 meta/classes/sign_ipk.bbclass          |  3 +++
 meta/classes/sign_package_feed.bbclass |  3 +++
 meta/classes/sign_rpm.bbclass          |  3 +++
 meta/lib/oe/gpg_sign.py                | 22 ++++++++++++----------
 4 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/meta/classes/sign_ipk.bbclass b/meta/classes/sign_ipk.bbclass
index de11b9f32f..9782bc66c2 100644
--- a/meta/classes/sign_ipk.bbclass
+++ b/meta/classes/sign_ipk.bbclass
@@ -24,6 +24,9 @@
 #           signing.
 # GPG_PATH
 #           Optional variable for specifying the gnupg "home" directory:
+# GPG_SIGN_SERIALIZE
+#           Optional variable; "1" (default) serializes signing operations
+#           that share a TMPDIR, "0" allows parallel signing.
 #
=20
 IPK_SIGN_PACKAGES =3D '1'
diff --git a/meta/classes/sign_package_feed.bbclass b/meta/classes/sign_pac=
kage_feed.bbclass
index d33e850dbc..2077b00668 100644
--- a/meta/classes/sign_package_feed.bbclass
+++ b/meta/classes/sign_package_feed.bbclass
@@ -27,6 +27,9 @@
 #           signing.
 # GPG_PATH
 #           Optional variable for specifying the gnupg "home" directory:
+# GPG_SIGN_SERIALIZE
+#           Optional variable; "1" (default) serializes signing operations
+#           that share a TMPDIR, "0" allows parallel signing.
 #
=20
 PACKAGE_FEED_SIGN =3D '1'
diff --git a/meta/classes/sign_rpm.bbclass b/meta/classes/sign_rpm.bbclass
index 62a5e72475..ac124b8096 100644
--- a/meta/classes/sign_rpm.bbclass
+++ b/meta/classes/sign_rpm.bbclass
@@ -30,6 +30,9 @@
 #           invocation
 # GPG_PATH
 #           Optional variable for specifying the gnupg "home" directory:
+# GPG_SIGN_SERIALIZE
+#           Optional variable; "1" (default) serializes signing operations
+#           that share a TMPDIR, "0" allows parallel signing.
=20
 RPM_SIGN_PACKAGES =3D '1'
 RPM_SIGN_FILES ?=3D '0'
diff --git a/meta/lib/oe/gpg_sign.py b/meta/lib/oe/gpg_sign.py
index ede6186c84..c2debfa968 100644
--- a/meta/lib/oe/gpg_sign.py
+++ b/meta/lib/oe/gpg_sign.py
@@ -18,13 +18,13 @@ class LocalSigner(object):
         self.gpg_bin =3D d.getVar('GPG_BIN') or \
                   bb.utils.which(os.getenv('PATH'), 'gpg')
         self.gpg_cmd =3D [self.gpg_bin]
-        self.gpg_agent_bin =3D bb.utils.which(os.getenv('PATH'), "gpg-agen=
t")
-        # Without this we see "Cannot allocate memory" errors when running=
 processes in parallel
-        # It needs to be set for any gpg command since any agent launched =
can stick around in memory
-        # and this parameter must be set.
-        if self.gpg_agent_bin:
-            self.gpg_cmd +=3D ["--agent-program=3D%s|--auto-expand-secmem"=
 % (self.gpg_agent_bin)]
         self.gpg_path =3D d.getVar('GPG_PATH')
+        # Concurrent signing can exhaust gpg-agent's secure memory unless =
it
+        # runs with auto-expand-secmem, so by default serialize signing
+        # operations that share a TMPDIR. (AI-generated: Kiro)
+        self.sign_lock =3D None
+        if bb.utils.to_boolean(d.getVar('GPG_SIGN_SERIALIZE'), True):
+            self.sign_lock =3D os.path.join(d.getVar('TMPDIR'), 'gpg-sign.=
lock')
         self.rpm_bin =3D bb.utils.which(os.getenv('PATH'), "rpmsign")
         self.gpg_version =3D self.get_gpg_version()
=20
@@ -43,7 +43,7 @@ class LocalSigner(object):
         """Sign RPM files"""
=20
         cmd =3D self.rpm_bin + " --addsign --define '_gpg_name %s'  " % ke=
yid
-        gpg_args =3D '--no-permission-warning --batch --passphrase=3D%s --=
agent-program=3D%s|--auto-expand-secmem' % (passphrase, self.gpg_agent_bin)
+        gpg_args =3D '--no-permission-warning --batch --passphrase=3D%s' %=
 passphrase
         if self.gpg_version > (2,1,):
             gpg_args +=3D ' --pinentry-mode=3Dloopback'
         cmd +=3D "--define '_gpg_sign_cmd_extra_args %s' " % gpg_args
@@ -59,7 +59,8 @@ class LocalSigner(object):
=20
         # Sign in chunks
         for i in range(0, len(files), sign_chunk):
-            subprocess.check_output(shlex.split(cmd + ' '.join(files[i:i+s=
ign_chunk])), stderr=3Dsubprocess.STDOUT)
+            with bb.utils.fileslocked([self.sign_lock]):
+                subprocess.check_output(shlex.split(cmd + ' '.join(files[i=
:i+sign_chunk])), stderr=3Dsubprocess.STDOUT)
=20
     def detach_sign(self, input_file, keyid, passphrase_file, passphrase=
=3DNone, armor=3DTrue, output_suffix=3DNone, use_sha256=3DFalse):
         """Create a detached signature of a file"""
@@ -96,8 +97,9 @@ class LocalSigner(object):
=20
                 cmd +=3D [input_file]
=20
-                job =3D subprocess.Popen(cmd, stdin=3Dsubprocess.PIPE, std=
err=3Dsubprocess.PIPE)
-                (_, stderr) =3D job.communicate(passphrase.encode("utf-8")=
)
+                with bb.utils.fileslocked([self.sign_lock]):
+                    job =3D subprocess.Popen(cmd, stdin=3Dsubprocess.PIPE,=
 stderr=3Dsubprocess.PIPE)
+                    (_, stderr) =3D job.communicate(passphrase.encode("utf=
-8"))
=20
                 if job.returncode:
                     bb.fatal("GPG exited with code %d: %s" % (job.returnco=
de, stderr.decode("utf-8")))

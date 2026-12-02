Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.36])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34831.1796216030619788134
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 04:53:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=eIXU79sQ;
 spf=pass (domain: est.tech, ip: 40.107.130.36, mailfrom: adarsh.jagadish.kamini@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xMOj7VYYNSFJJfd4qgjqEzkb9mYi5QGB4o5PnDcsPeLgDUwomHnBFTwZevRIO10hJVYNQyF9zoBdM8UKf2GE9ct79bgT47RnqovGQsyKsuwlJLX8c0l5LZ8/Om4HVybqs9Dar7ixq+S0FX21zdK+kq6tVblWx9wLHdNnLsYqkdApMXcQLbVgOkubTs8UaCRvTrgD4CGYhW06cTDh+dKSMaj2m16K+G4BEyJDu5AF4a/D6vFoUFHEdC3GurxkHGMj5qGZN5PGXHFXZUBOJNfz/PXDG73eAi49CcbTYAAabYTOms8zd1AtDSOpI6eAVy1Umv49xkldPxTc5v6DFQ0q9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9tZM4U6hYXAoOdnnjzAHTI5Td4kbvrJRTgUn/TgNH0g=;
 b=lioPwaQAdS/0nM3gSSyV8TUFGO+mS40/DIXMb0JyIVuFd5fytoVW5kEkiDBT2Y9d2bVWqh+/AQVGVM0szSLlqTpiakna38LG+LS7bEX50Ka2MiC5QGF+2D+uCnI+u+2SnFRoaYc/HoDJBGwtnauScdck5CVeftuIi9JqUkyLvbE85qX7ZzRrJ1Y8eOkWDi7gr9bQbN/v1ed0B/cGB5Dxl+iAhHGg+D6FfMK+eeJ7Aslvlyl2xULAjAliYjC5VKtPbJElTB7IW7IWE92hIUczGcu3eJPIkPeqUOfwUIqEdlcUwBHFEoznBxH84mGQNIHfcc2I8M6pbnOZtXsLAmM3Eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9tZM4U6hYXAoOdnnjzAHTI5Td4kbvrJRTgUn/TgNH0g=;
 b=eIXU79sQS884GPW2v4HHZiWN7cle/FS67/FXQ3dUo+ayIajqSzG1jxb4Q9yhD/Z/yia9ZuZxVB1upD2EcAzU4rDugEuHBk1cy58ElCYpHmySo4kBTnNfiGgrCd5rvQM6E+LoeSN/5M1sVduwH87884jNKHpS5nJwANxu0XAxmd6c6izuvaFqfGgKN8C3StVrMY1wgicXW8mJBNW29w0414Lzq7zzTqJcq4GLLDXxGOF8PdDmB1u0EoyvN4NbokvGK+dUC+xxOaq+I0OfX/M9RK7kwbJ0m6JHbaGSoMm6VvVjnxLfjzWpHxoCcWlHNCstL9vRQ06VlCdIhCu/6crq/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:396::9)
 by PA1P189MB3489.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:4f9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:53:47 +0000
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff]) by AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:53:47 +0000
From: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 1/2] lib/oe/gpg_sign.py: serialize signing instead of passing agent options
Date: Wed,  2 Dec 2026 13:53:42 +0100
Message-ID: <20261202125343.310035-2-adarsh.jagadish.kamini@est.tech>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202125343.310035-1-adarsh.jagadish.kamini@est.tech>
References: <20261202125343.310035-1-adarsh.jagadish.kamini@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2P250CA0011.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:231::16) To AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:396::9)
Return-Path: adarsh.jagadish.kamini@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS8P189MB1672:EE_|PA1P189MB3489:EE_
X-MS-Office365-Filtering-Correlation-Id: 544124ac-d202-4a01-0eab-08df50734e27
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|22082099003|18002099003|261009223027099003|3023799007|261021121427099003|261021135927099003|261021123027099003|261022115727099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|11063799006|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: +bhlM1hFsBp1KsVLLHk4FMtZ5yfhAlOq+RzA3+a1euiVMcIxFjToYh4qyjbWZm1FQKUZ2kICmiv5LTuRG3GkyaqYumowGV4erTVlR7okZ/nHs2fObXaEZ/V7EcNWcHB4N4iaZcp1POxTccl21oi/o/FTm4sChgTgFT2MyxVAWnRl1cEDlVKpcgaskNJBEAAd2Gqzy0Z2PgikdJcau39kKS+Ldg8bjW71syg3htPitlgvszPM65tuNDZB06/n4B32xLv+FWKevIJQFStjJ1EeZBeuw4eep6HFxpazu133r6mZ0B9W8x+6vT/u0tT/vmE6FoKa5r9cf2WQTruT3M6/NXHQMUqjiQGjdVSN5i6vs+wbK6ry6resDw9gIw6kzGytGPKJlrI3mxhdqxG5/CiwaueD6BMu8rCQnKXAbXUvVoLFwGP6eAyKAS/WDvDwar1AQjQy5+/ppVnpXYOxP7REB+WY2AWSmhkpY0ALMlg39OE25WCQ/i7ywsSH3ZPAflpAzAISNpF+98H4MPSm0Xl17S3aqPWCCa/o1NRCQvKe5+uPyUkCH2Cm4EhejdvgKJpv5YScv+n9cMo1p6nV9rUSkZnfMJhdcyu1040phLmtK4dJNUJqsnDUtKi+TpRZ0IN5YS1YTzLXY2EFt7xQl53ubagtHzPFzCN3qvVxNMHGf04=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8P189MB1672.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(22082099003)(18002099003)(261009223027099003)(3023799007)(261021121427099003)(261021135927099003)(261021123027099003)(261022115727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0L0O8xmFsEh0EaXWTN4LMT2ViEtHY6syU0n3PtWXIamsMiBCKzmIzYeuBAKm?=
 =?us-ascii?Q?6+p9tz3GZFosPBJhdHW8vG6k9Cc2m3Z2GsisSOCuCtsD4XGqDdoVrl0temm6?=
 =?us-ascii?Q?7hN3MCGaFVnUVbmVzOadX3fIj99k06T2Q+ArCdp1gcJB/+sb9b8KZtXeX/B5?=
 =?us-ascii?Q?9xF19+kIMNjJI0zpsy0JNuyEIdkVl1Wcnm+YyjTBvqzHLKab4VUQMqT25w/c?=
 =?us-ascii?Q?jNUIPS91+nmv7qca4dd0NEjQRyb7fnOfM2bCWVExsRIL05TVqMZFiOdqrdRL?=
 =?us-ascii?Q?1VCK0VGXu8XMDXT5v7e99x0CEiJr6GDZYFQzKhkwp1oUy6uAIKUKYGqOLUXQ?=
 =?us-ascii?Q?g/8IHw1/TPxQtFKH+FtxPby0lbq0Kk6pjNCDFAl1u2gEWAjFE+msB9mp6YF6?=
 =?us-ascii?Q?QPxUDmRNhdNBP788nu14b0vtaDGGSKGf13glg6gQtsCLThqssuMqJYPGQWOT?=
 =?us-ascii?Q?ga2Gtf5sk/oz7VII68O+ocvQc89TfVZDnbGPA0sgoUEW/MR/+qATR25kvar+?=
 =?us-ascii?Q?+FsXJmd2KFisLIF6mjRaxHbF9h0B0DfUcu9C5JlnZs5P3RpyZuutVrq8/qyC?=
 =?us-ascii?Q?0nBFtFDSaNCFWUsuICkyrBaFYNOoiYXtr2yV0DkMTgF3V+jTOzguhxfdF3Z2?=
 =?us-ascii?Q?TTL2vXhwo8kob25lckymFW1h6n72qQThnCUabhqTMnqJrL0ulQKSxHlIy0TP?=
 =?us-ascii?Q?2072It4PskpsIFEdmWspgfAu5KxM0wBUbJv16jkHwYRE//izLncFCDANYeny?=
 =?us-ascii?Q?4bwC/tqU/pmOvhwIHHruD+EHJRSThXb2xmv7vXk3G0HBGJMCLsxG20SYiyfv?=
 =?us-ascii?Q?C2+YPZAZ9OFUbOswAN4q/vCXOK7m3G5My8u6W0ecqQP8onfDpSZt8CEgmQxm?=
 =?us-ascii?Q?5W17tLx5pXigsWEFf1rhcnH+0C4scOSpij+QGWJemtl6sjQM2Ofpsx4axUOl?=
 =?us-ascii?Q?sltysqKb1Gh95awuEWapYV6KLAu+uD1Q94SaTcSOsuFDv73RKYWCMTnRvJ5p?=
 =?us-ascii?Q?7q7mwg5oBBErNyhO9j9gi8GhPf8pFL+qwJRl8iSTAYP1u/4dPBbb1NDL+l0f?=
 =?us-ascii?Q?0rV15/l9UXj9XkKUxBhUZuZWRhg9iNunS5QAah3XuwQ/eiVsg9Oi/R5fC+C6?=
 =?us-ascii?Q?qHszgARxXQhJSE1qeWT6wMKX5m+LEnkOYDUA7lJbpP/h6Yn04vqacSOK6NUq?=
 =?us-ascii?Q?Tb9FXG0WfZHA8VOkkGCZ/oc6MzqmkQN+06L5ijblFbKFMBOvzHgUBeIPL5FG?=
 =?us-ascii?Q?5yGuZnQSSVSbq2u+vh6aNypYL6zh8IJZsJuuujQ15r/LquREbMn5JmPpY6Gz?=
 =?us-ascii?Q?ef/Hra2sBs+9CSXl3ijFSUArZbReQHsjbQF7AGhB8OEayDHJjqW8hXhjkxj8?=
 =?us-ascii?Q?gXQDk/G/g9WAW3CIioLubrk83lL+f3DveCTjZw7KXYlDChi2OXdRIigyGfmI?=
 =?us-ascii?Q?b+QD1wbCEe3QDAinfaVD1F/Cri0IeQBB1B5nr8wysLmDlkvRdf1pDwOOjuAN?=
 =?us-ascii?Q?JdfqojWctwesN4I6YYXIJNoRAfgyMOqeYAlm20bqsF13wmA3s4TfnhQcPMBR?=
 =?us-ascii?Q?jLvCcPcpkp26DqZiWR5uP0IQSP0P3RFxMOn8eZ+chnhqINLFjs1kGmpsaqFU?=
 =?us-ascii?Q?CwVBe38PWoJW6dvxhMXaND5cVERydXwNDrAQsXMtnGJx8oMgMxnm/gqR1L8x?=
 =?us-ascii?Q?TQNeCesrZE7CO5LtT9pFiTxcNTzQGBM+J8z7ESj+fzT4k/WqOVatC6uZCYKa?=
 =?us-ascii?Q?Nor6XGbWuiWBV4nLAl6Ny/VHzgk3kLveAPTmDrSROGeFkTJSsUoYgUBefSRW?=
X-MS-Exchange-AntiSpam-MessageData-1: Iik0/eMgQrFZ3hn8dzI7TVSlhiuKZ6Bg224=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 544124ac-d202-4a01-0eab-08df50734e27
X-MS-Exchange-CrossTenant-AuthSource: AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:53:47.3505
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xk1W/hXmWJ2WWjPf1knPoPr3BKMJrbKUPGYIRTF1IwVUFh7dw0ig2YhE3AVSRz9IIIn5HATfvG35d8JUmfvGMr/bFWi24ccmJS3VsOSQZpk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P189MB3489
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 12:53:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251830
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

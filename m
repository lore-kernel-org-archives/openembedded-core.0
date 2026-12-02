Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.69])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35246.1796216009919903886
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 04:53:32 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@prevas.dk header.s=selector1 header.b=hDI5rGdg;
 spf=pass (domain: prevas.dk, ip: 40.107.162.69, mailfrom: rasmus.villemoes@prevas.dk)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iaYlUqhdZOSRAV42cPG6EmKjCV6+xrEs3I9pBQTMZmsGGwNd7ZDaResdIWuogb//zkGQPycRMAE+7/xdpuH/iHTD62orDcHc+FmTMjlrm1YSsdVRAWpTuAwxZTAoCeUq4B+Bmu5cLnGA5klMENQCKlQSkwpRSPm1tT84pA1/oIYJtTL/pX3jF70rRhKeSEK3Gyx5uugBldF8eYBnOpiaLiVtVVr7Huu3OkXDcGPOAwuuj+r7CDVn4IIA1O6WQcdPXUKJm96HYTwpUSEZJRCPwvj0IWdSX6Xk7bbp6oS6JsCCcfMicqL7q0xIRfp0VGQffhUMx4hqGZcC3qB5EfNweA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qLdK3nd0xyJnx1ooDsNDpuwRqNfeMYMxyu1EJdB7Mfk=;
 b=pOllWf8KSXak0t1zkxBihSMhGGR9SMH169MZxpIt5kgUBfQhAM289k+5UG3LHbt1O3hpfClST582L5h0xQefZ+kwMyH7TTLLs/RLSJg+mR/ye+DP96RFPCTSnBG0S8rhXEyEK/rveQI64LPloiYdkVxAkSs3x+HAbLVrr1fNnNisSVSTNjX1lCueicd93lQ508wrCQxi/cjb7oVvFEJmI8i1E8t5OYn11RoCtvOLbt+bkICZXhC6RT50zUl/l7x+qfe7fjHp3Qhbrab+2LlzObwswQg7OFDUwmMPlFc7WCERQAeXOb5Wf1H7riioGNj1B7MNMtIZqWCOZKYgJGLZSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=prevas.dk; dmarc=pass action=none header.from=prevas.dk;
 dkim=pass header.d=prevas.dk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=prevas.dk;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qLdK3nd0xyJnx1ooDsNDpuwRqNfeMYMxyu1EJdB7Mfk=;
 b=hDI5rGdgxgj7BJWBdJkvmDror0/L08KIixstAuesR0LSQ1CrGbPeQfkInzsAkPqvfGhZf/D6klfA3hPDUl3Z1z1+VTzIeIFvm+DJby/jDy7kxEIpwYkrT3cHPq2pcqMzzGI6XLcuA2nY0SHQQk82VJFEfdiqvBG2Nq97Myf6Yyk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=prevas.dk;
Received: from AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:681::18)
 by AS8PR10MB7255.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:618::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:53:23 +0000
Received: from AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ebc6:4e0d:5d6b:95d8]) by AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ebc6:4e0d:5d6b:95d8%5]) with mapi id 15.21.0709.003; Wed, 2 Dec 2026
 12:53:23 +0000
From: Rasmus Villemoes <ravi@prevas.dk>
To: openembedded-core@lists.openembedded.org
CC: Peter Kjellerstedt <peter.kjellerstedt@axis.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Ross Burton <Ross.Burton@arm.com>,
	Rasmus Villemoes <ravi@prevas.dk>
Subject: [PATCH v2] classes/insane: improve HOME checks exceptions more
Date: Wed,  2 Dec 2026 13:53:20 +0100
Message-ID: <20261202125320.3290642-1-ravi@prevas.dk>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: GV3P280CA0013.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:b::34) To AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:681::18)
Return-Path: rasmus.villemoes@prevas.dk
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS5PR10MB8243:EE_|AS8PR10MB7255:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f879145-104e-44e4-000a-08df50733fd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|261021121427099003|261026121527099003|261021123027099003|261022105027099003|261026140227099003|261102123227099003|261028144727099003|10067099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 1vkkDZZSlm4jROEsG+gl/WdwaGko56xL3DFWyD4N6wDv8VDabtXg2ed9YASvc0oHBEYJruy7R3bJrm4ZcZadVWlnPu4/jvRH7J7CDGmcGlj2U3cCiXJk8nQ6fiAMiyGE6VyjYvmSQ+SyAPBLV+GdJztGDiGj7un6vytEf5r86xQ5S7Jyft/258LjWn4jOyIRm7+zx9PSee5HyzyLsE20HePt0TSEwrgUGH9iUhy9eIvO8ZE6Up289773XrBm/X5Kp1D+Y2cbLN5X+kC56nPcVDpsekJG8HvuWRUQ9GIsyb4LH4Beer7Gty7GICPWGbMDBLo5bdQ7jxr9APsttg1ZmwZyiW5cyRpqNFFezua2O9RlcmpgQFxsmOWRhVMCbOADCjp9e/tM2Wu9QJLZQcEdxOaPFVj/IY3C6jSIpndsBDcG6unfb1XuQBNqgHBEWBk683JRBMWS23glB3lSv+ud6abp+LEJxCINEeEzH4PF8zET0TVyaCf7bb0+/lUK+ll4NmdXltgyU4l0Cb9N3w9y0atbA+WSa2ioQq/65T7BBgBd0xTGycJdCLdK0S3qBawP94pn0wEjGBGP4igE229kCy1YAh/Zl7qDGX5nXA3i92VVU1qyMF0F+lt2mS6xhMRTro0lqxlV45x/rtvzsfhP7L5P9MH+cxaEaqoCoPbJsIg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(261021121427099003)(261026121527099003)(261021123027099003)(261022105027099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hktej4Jf1vz/XYk8ikvNoHbLvzDDRtFmMzGApPmCs9GxKUNJ85OT+N6Fz0+N?=
 =?us-ascii?Q?TkUR3g7hWEW/pW75fgWQVpoHvSAHugvAe7oW5BZBX37+mqOEALwUEOOah2P7?=
 =?us-ascii?Q?IzMPggRrN2ZSusH740+OgIoqCS4VWdTX8B+zmvAKs8ysyKyXlYN+zYDBA+xb?=
 =?us-ascii?Q?FgGhAJsVpOgNbVJKLp+ZRvP+CEcaHgpdyNSugMZz51iwvQ6bxvZLb4qtjsMu?=
 =?us-ascii?Q?zWNp1IGYl/K1Pj/uefZG6PvbL+jLnLk24RUqEIeVBIMDyjyn5fIUmUlL+BHO?=
 =?us-ascii?Q?AngwQo++gWH9x/cCgFPhCQx1XweO0/IC9lPEKlHJp0etZd1/a1jy282zFVhk?=
 =?us-ascii?Q?mTfv/NZVVfqzt7K1V8EEKG3qS/SAjRLLrX8TdWXibVh04cn1IdfVfzH7vcVA?=
 =?us-ascii?Q?v3XZWK0CXDqdBONH4M7Z34pAQAHcnhJJkSvD8Q1uUMVVVUYqajGpfYCeDxJX?=
 =?us-ascii?Q?eTs734lWsLH/5LSqXkRKjPaOHZy8NU18H5TQ61iDhZ3/6pUsByP9ALdvprfw?=
 =?us-ascii?Q?Hi0B5GYvi1Z2Y8veWquH7cXS3quADXbTao8rGEozbTtzRTs7Ys86F+UTmhD+?=
 =?us-ascii?Q?1PS5Fue7xATT6s9w5GbSGKKKYNsxB1cwfetbbtZLINhc9sI5W6mKeOc12/Bl?=
 =?us-ascii?Q?9CxmI3VuQJ9sGpRf6gR2CnYcDyYo5/PxfQPILXDzfPlbc8Vw+S/F0mNioWuP?=
 =?us-ascii?Q?yy7ZkZjJSXxAg7bbbJJ85moXNP+cNIs04x44tRJBAnuQKlyRirr+Td+CWPgb?=
 =?us-ascii?Q?MuIl4tLLh3s+8PqKvFr8G7QqD2I4U/GYPgtDF2Jrqaunya9JJbOIttagpMEM?=
 =?us-ascii?Q?E5zbB6fB1xVWKIoX+6HsDc89+mZkzwp88+ZCTRg+GN9HFzfeVwg7cjnVPmUE?=
 =?us-ascii?Q?xScGk8u307erJ1bSezMgn6KOyrD+NTMHsjuO2O0L2odwxJiJx9BRuyEPAEHS?=
 =?us-ascii?Q?IdJcxoxChVmNsVi8C8XzhQbkd0q4UflTi4m3wSxsaou0WLYf6DA35EPdBkrr?=
 =?us-ascii?Q?G7kjoi+lG0l11K+tww/UACrOWFDm2yX9VGHH8f2FsBi7MXtQb2Sau3o/lLS4?=
 =?us-ascii?Q?9eIT7gXMEOHht8AD7vcYGg1Lbw/V/bFZSGLG5vHEUiPqYk/ikyZvlmRrqhww?=
 =?us-ascii?Q?SR4xgbzE/Yo5CEJutYUjRZ/GuToFQ8hv3WSdShHi8ka0b+b/Y1ONFoavroeQ?=
 =?us-ascii?Q?ubtuteJldrdXK/sAP7muBT/VAtVoqESpMz/Tmw4/QiT9fnRav3ewANpPFHjp?=
 =?us-ascii?Q?VJCF4TkaMi6elQtDjYGSm9Ue/lxHdASIx/Zg154iiFMQTS7+amlJUiSjlLzj?=
 =?us-ascii?Q?XI+R5lhj28X6oYuZB05vgVqmSQkMEazYye4w+GWZtCsIe3o8Vw5CfW0+5OlH?=
 =?us-ascii?Q?iq/VtjhhmjB6u2NeAofZkKbjNGnYHAl1x/vtJtUAB0yhi/TFfDa7unBq0PXk?=
 =?us-ascii?Q?S+BdRmZ4S/33oNAhDPtyu0jooqEfaqZ/mw/sIehJ88lXinuohR2A7WjYE0jS?=
 =?us-ascii?Q?vXRvpb4G0PjneUaFzbOBEloXMEGLQ5E1gnclvTTUjejt6WU7LQFnlmJkw/kX?=
 =?us-ascii?Q?o9VysTsJtGPFjwGKk99vpxHWPevSqpdse9JDvW+xvTfpcQBdU4RMEneSDLu8?=
 =?us-ascii?Q?M6C+XZ1bUow7BCXRPTglVoV8Cr+TQ+AFE4fmjgdYsn6PYF+QIVwt6F+2gQ1g?=
 =?us-ascii?Q?QfpVbdLHVUIz1OwJefIIPM8Ogt60jt5y89eN2sGUMWOjyO+vpgSUjc2SsGV+?=
 =?us-ascii?Q?WURJn68krI3EshFFC3/0wJRS7tK8XiM=3D?=
X-OriginatorOrg: prevas.dk
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f879145-104e-44e4-000a-08df50733fd6
X-MS-Exchange-CrossTenant-AuthSource: AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:53:23.6744
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d350cf71-778d-4780-88f5-071a4cb1ed61
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T9Xr184rw1nDrk8NJp2/wlZ1T/jEdW/CxM5K4yo0O2/TSaxitU40X1HTtqL5kfifLbhB6TL/QiZ+gckBYUXwCOfuppsONS+4gLI8GR3WCLs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7255
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 12:53:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251828
Content-Type: text/plain; charset="utf-8"

From: Rasmus Villemoes <ravi@prevas.dk>

Currently, we skip the check if $HOME is a prefix of any of the
OEQA_BUILDPATHS_SKIP. That was done to avoid $HOME=3D/home/build
matching a packaged file containing e.g. /home/buildroot, and the
recipe having added /home/buildroot to OEQA_BUILDPATHS_SKIP.

However, one can avoid such false positives by instead checking that
the homedir actually appears as-is in the file without a following
alphanumeric. Python regexp matching does work for bytes objects, so
we can use a RE matching homedir literally followed by a \b word
boundary check (where, for bytes objects, word characters are ascii
alphanumerics [a-zA-Z0-9_]).

Concretely, what failed for me was sqlite3-src containing /home/user1,
and building in a docker container where $HOME happens to be
/home/user. Of course, one can (and probably should) add /home/user1
to sqlite3's OEQA_BUILDPATHS_SKIP, but let's make the check more
precise anyway to avoid spurious failures.

This essentially reverts f6b9494eac ("classes/insane: improve HOME
checks exceptions") and reimplements that, but in the meantime,
46b77e80ad ("insane.bbclass: Avoid buildpaths QA reporting on HOME if
its in TMPDIR") had come to rely on the prefix checking. So also
reimplement the intention of that commit somewhat more directly: when
the TMPDIR warning has fired, and TMPDIR is indeed under $HOME, just
skip the homedir checking.

Signed-off-by: Rasmus Villemoes <ravi@prevas.dk>
---

v2: Use word-boundary regexp matching instead of splitting on the
homedir substring. Thanks to Ross for pointing out that Python does
allow re matching on bytes objects.

 meta/classes-global/insane.bbclass | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/insan=
e.bbclass
index 350e1f83c2..4e8774719b 100644
--- a/meta/classes-global/insane.bbclass
+++ b/meta/classes-global/insane.bbclass
@@ -430,6 +430,7 @@ def package_qa_check_buildpaths(path, name, d, elf):
     explicitly ignored.
     """
     import stat
+    import re
     # Ignore symlinks/devs/fifos
     mode =3D os.lstat(path).st_mode
     if stat.S_ISLNK(mode) or stat.S_ISBLK(mode) or stat.S_ISFIFO(mode) or =
stat.S_ISCHR(mode) or stat.S_ISSOCK(mode):
@@ -443,8 +444,10 @@ def package_qa_check_buildpaths(path, name, d, elf):
         if tmpdir in file_content:
             path =3D package_qa_clean_path(path, d, name)
             oe.qa.handle_error("buildpaths", "File %s in package %s contai=
ns reference to TMPDIR" % (path, name), d)
-            buildpaths_skip.append(tmpdir.decode())
-        if homedir and homedir in file_content and not any(path.startswith=
(homedir.decode()) for path in buildpaths_skip):
+            # If TMPDIR is inside $HOME and this warning fired, so will th=
e one below. Skip that.
+            if tmpdir.startswith(homedir):
+                homedir =3D b''
+        if homedir and homedir.decode() not in buildpaths_skip and re.sear=
ch(re.escape(homedir) + b'\\b', file_content):
             path =3D package_qa_clean_path(path, d, name)
             oe.qa.handle_error("buildpaths", "File %s in package %s contai=
ns a reference to the build host HOME directory. If upstream hardcodes a di=
rectory path that matches your home, you can set OEQA_BUILDPATHS_SKIP =3D \=
"%s\" in the recipe." % (path, name, homedir.decode()), d)
=20
--=20
2.56.1


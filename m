Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.69])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2291.1798801566591375447
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 03:06:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@leica-geosystems.com header.s=selector1 header.b=F/DjFMh6;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: leica-geosystems.com, ip: 52.101.65.69, mailfrom: johannes.schneider@leica-geosystems.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k+LX0vBoqkqQ2LPsxq5tSZKR3NJGX+78jG/NPQwgC1V3iloqAGIXA1fWoVbHWsuTzFmsBOTNCjcPvFdkHpGV7uHToJCm8yfRW6AVQm1FbxOymEEw2H2oO8q2GhN0bXVfleTKdV3YZYgj3uxJIn+zcNQPYWr280bZAdIoEATsiGhrI2P1UXyF3lWhx0k+pwZ9RES2MNG8FwNPSvmCrDNlCwNtzg7Cgtqg/9C1W2B7VZrGOSX9ImC8yDFq/YVDQRR2joSII2bYrJ4w0fMK15FNyiElHkOV+as5QifM1BDIrc5ezmgdVd5dXyl0e8Df/ieho00Yw1pwEiZ87VzNtH9shA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Il2lZaMAlu8ZS/ZgMn3vaGQC+XAez1DfcGY9DSQYiCQ=;
 b=d+A+wI5vpeR+4EfqzLyRAc9303Oc/+PgoxIZkYtj7fOdd2r70xJxunDbfsh+Lv8A7oN785w9uNUonOOizmT2E75g+gJ8VdmROH2r1Ds08Ep1GWLxXmiPa4HcQAvUPtH0IOFEU6LxOQ4lMiMxQsGObJVeKP5nrkSxMr5zUop+fPYKk97bqsYw4qhsh7HRn/gpnmfuPQV6ONUJL7r1/20GVfUPhTOEfUbCz7uzf4JrY8/Xb66EpOtvitYKQFgcU897f0Ts64jRTPTYL9J5mw8GABrXh23ShHew+DutjqUYSRucH6Jn3UHrPVguTYloBnoxBqDagO8mMvSsfdhCqTBXfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Il2lZaMAlu8ZS/ZgMn3vaGQC+XAez1DfcGY9DSQYiCQ=;
 b=F/DjFMh6qqSnovC+xUtrKTOouzy7MMdiwaWnNeaw0RAcxUEXY8SbIciB8khH8TElIDjK5IdAN/DbetBxCKKP6WC96nC5KLpKla7qUBYzNKSuwep/IFpWf3C2u+2WKU7eUUVGM4x0VLoaDo0cLjwDATzKJ6qx+03qIdZvfacQzhs=
Received: from PR3P193CA0059.EURP193.PROD.OUTLOOK.COM (2603:10a6:102:51::34)
 by VI2PR06MB10657.eurprd06.prod.outlook.com (2603:10a6:800:32b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Fri, 1 Jan 2027
 11:05:59 +0000
Received: from ZR1PEPF0000E6AE.eurprd05.prod.outlook.com
 (2603:10a6:102:51:cafe::3) by PR3P193CA0059.outlook.office365.com
 (2603:10a6:102:51::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.10 via Frontend Transport; Fri, 1
 Jan 2027 11:05:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 ZR1PEPF0000E6AE.mail.protection.outlook.com (10.167.241.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Fri, 1 Jan 2027 11:05:57 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Fri, 1 Jan 2027 12:05:57 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org,
	Andrej Valek <andrej.v@skyrain.eu>
Subject: Re: [PATCH] busybox: restore the sh link before the package manager removes it
Date: Fri,  1 Jan 2027 11:05:57 +0000
Message-ID: <20270101110557.938504-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CANNYZj9XAfusvYd=HKSnBtCCBCmSY-bPBZNcvhRVMtQ-Ap_nSw@mail.gmail.com>
References: <20261222065856.381779-1-johannes.schneider@leica-geosystems.com> <CANNYZj8GO-aR0mCZjO8dX6_dSobXdbatR1wgJ5sf1Dr5-=BTvQ@mail.gmail.com> <20261228061113.2264256-1-johannes.schneider@leica-geosystems.com> <CANNYZj9XAfusvYd=HKSnBtCCBCmSY-bPBZNcvhRVMtQ-Ap_nSw@mail.gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: johannes.schneider@leica-geosystems.com
X-OriginalArrivalTime: 01 Jan 2027 11:05:57.0800 (UTC) FILETIME=[13FC2A80:01DD99E0]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6AE:EE_|VI2PR06MB10657:EE_
X-MS-Office365-Filtering-Correlation-Id: ee3c98d3-27d5-4edd-1bab-08df67f73680
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|261223233116899003|82310400026|1800799024|23010399003|36860700016|56012099006|11063799006|5023799004|4143699003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022075727099003|261022115727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: mZV+nQQcFNzBWEKbQvG2MfK4Sya/V9+ELj5YuTrKSDInQzMyVur93kd0DCe8rGJTSQGQlEb5raGYWhHLElDWsJqgfBtd27JxvTrB4hBD2yKtW35rkWnOkqzCOZdBV5E+MNzEkRNuydSDA/ftgUfRU2dmvZHKDmrhnhCnUXM5m13Zw+UMKO+ZMM0c2L+I8btZNHCfiNJnj/sR256Kj7v5I8iJOn/ruMAmECTmth8vJ8TvgB5v8PtDYZAmrRxBMAhO3wFc3uQ6gwtHtGf3FI/z9k45/MUxP+RO3oRJ4J2lMxXmsd7wE7Aie75QpYeuTTso8y80Vw6mrXNgVmmKJsnKrZ8Odu+XEF/qY64Ki6KosOYGIQOH8f9L2FlAT0zRtNiBJBx8vqvetPu1Dq9CTd+vzJevxUFLhY97khFTHtbBakOpkXExAtKnaI9ZuD+0uXekgWF4KV6VhzgzkbqwELwajP0QTRpADTuyPbQ4Nn20CE688pqf1VKeVtETHneyNs6JXiiQ8mV+AysimMp0Bi3/UUWVRbSCZETzM+EA4Dy5LSCb1NnHPcJVHUIZLNhuUuDEO9hp1cRi3HP+mGtD1eELUX3sigxndF9+x8vc5lzP8SNIy56ZyIieL9S868gIum3uw+k5EcY7O5/QTUk2KHCgxbB6lCDLRnzGDyMETOGYmMbEmvcOz6e994z66nzd4ToMXaI75WXeHO/rCADDvkJZHg==
X-Forefront-Antispam-Report: CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(82310400026)(1800799024)(23010399003)(36860700016)(56012099006)(11063799006)(5023799004)(4143699003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022115727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: o5uy1AH4wuQxKo6XNQ2jVrAdJwSQq56tZ4TGecJNpbo4bzhOXvVzRWTXYGd7tGb8FkQUDHM6Do7oogXdEvzITruocKx2yiwXea/LZELlqE7RczunOjqZdG3CLlD5N5Fjwbp4Pi9fvkSFAvjwSRf1vN6V/sOF2Wh24WS6opp3WFXs4JnK2A/92YSnBxmtUw4qfFAdn6eRlbKWpkwNX8rInaM6IIdUX3ISMuyB/WLcyyk0SQ2Hp/ve18utrShEVQfns9X659kjImwI/RqqYkxUINaGk0C+//wmiHfI1srV+0y2LEhcyz045QSkNn056oO8TZZBZ9CSD3mzfGZx2PQx8Y6GGFpn/XEY3DhoiqLbgVbAsl3YHzn/DxHgwXbVmrfIxwHBBRp0p9I4Aw5Od6OtWg3pXcCdhlFL3ZDR89ZXhBzh2dzjvSJwP6ML6F+7cZYk
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 11:05:57.8735
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ee3c98d3-27d5-4edd-1bab-08df67f73680
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6AE.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR06MB10657
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 11:06:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253909
Content-Type: text/plain; charset="utf-8"

On Wed, 30 Dec 2026 at 12:01, Alexander Kanavin wrote:
> I'm still not entirely sure what happens here, but removing something,
> then restoring it, then removing it again just looks wrong, especially
> because it can race with other processes that need that something.

Agreed, I dropped the restore.

> Shouldn't update-alternatives avoid removing the only remaining
> alternative? It cannot possibly know if something else needs it, so
> either it should atomically substitute another available alternative, or
> do nothing.

For a link the package ships: yes, see below. Most links are not
packaged though, e.g. /usr/bin/readlink from busybox. Only
update-alternatives removes those, so doing nothing would leave them
dangling.

> It would help if you lay out the exact sequence of who does what and why,
> or a way for me to observe it.

To observe it, in local.conf:

  PACKAGE_CLASSES = "package_rpm"
  FORCE_RO_REMOVE = "1"
  ROOTFS_RO_UNNEEDED:append = " busybox"

then "bitbake core-image-minimal -c rootfs" and look at log.do_rootfs:

1. rpm runs the busybox %preun
2. pkg_prerm from busybox.inc: "readlink -f /bin/sh", to register a copy
   of busybox in /tmp as fallback for sh. In do_rootfs this looks at the
   shell of the build host, so there is no fallback
3. generated by update-alternatives.bbclass: "update-alternatives
   --remove sh /usr/bin/busybox.nosuid". No alternative is left, so it
   deletes the link
4. rpm removes the files of the package, which include the link:
   "warning: file /usr/bin/sh: remove failed: No such file or directory"

On target step 2 finds busybox, so step 3 points sh to the copy in /tmp
and the link never goes away.

Proposal for v2, two patches:
- opkg-utils: "update-alternatives --remove <name> <path> --keep-link"
  still switches to another alternative, but leaves the link alone if
  there is none
- update-alternatives.bbclass: pass --keep-link if the link is packaged.
  In my build that is sh from busybox, and halt, poweroff, reboot and
  shutdown from systemd

An update-alternatives without the patch ignores the extra argument, so
new packages still work on an older target.

Tested with ipk, rpm and deb: no warning in do_rootfs, /bin/sh stays
across on-target upgrades of busybox, and the package manager removes it
together with busybox.

1. Is this split between opkg-utils and the class ok for you?
2. The switch to another alternative is "ln -snf", which is not atomic
   with the ln from busybox. Should I change that too, as a separate
   patch?

Andrej: thanks for the review. With this, busybox.inc needs no change,
so there is no link to read and put back anymore.

Johannes

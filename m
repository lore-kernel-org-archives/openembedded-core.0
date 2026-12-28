Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25546.1798438280030565392
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:11:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@leica-geosystems.com header.s=selector1 header.b=Ag0p1AD3;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: leica-geosystems.com, ip: 52.101.70.50, mailfrom: johannes.schneider@leica-geosystems.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aHbeGH+6WNAe1Tu2kDWu95gStxHpm4kTHKvbmjmjFAMIrLzY9TnATmWDcBqLXQpMCzY5kZ9oBScGlLHfOSaCkPAGO6Ic0MhrsV/KX4N5McUhWnyFHQyAqCl+cVKdpEWhjbP9WKYvK03AFmaRhLPLBedo7ui2ul93lxfiOXZqfRCPhEwKFg3r0IfXZDFyAxcMg4VprOqI91/Tt9Kmsikkrx+dxdiFZZcspw80jnm2Z4h/wBP7bRaIcy5cz/87bBcRFv8TBzAxgD9hfFDYGc4QBPET3nCWH2b00hGRKyD9hIB/TSVk/w9WTh31K9zSdoLQoqbunhDtL4sscnIsuynjlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jkEjODWdKqEp+DzOPynWL0412Ei5uwfVR6nmwQB6Yew=;
 b=xiShx7FewKMop/zh6HYcThDt3r29ul/AJTiFSykmrfH/brihLNx4WCjarinE+QPymCwBIVf3HDNbo3WToEKOcIbsr2oK2Nu9/xczMi1TgBQmBFNCAf0TekkCOSz1z5+xdr6nMERMQSSBCQ7FHmSfg0VJDAR0j4kPSiDhHkMLSeBiCgA7BU2hiZmZ4DhwycEUJS17az56POwWInCkm4teqPnEFniC8IlJzT+fsuYyWS0qto+iGSKLCk+cY5Wzg14G3GGWjWwoixXbU+aKdFu/oUSL9GxwzgLCKUEZuID9xOid2KijMNuSnFvf1N5dsS+EB+c6o8d/eYjcprxCB9hp8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jkEjODWdKqEp+DzOPynWL0412Ei5uwfVR6nmwQB6Yew=;
 b=Ag0p1AD3SF+2DzaQC0MlTdY8r5XM19IND/ICLd2vJrPTNRLF0ObfoGrs2ejwvnoEmaBaZJMBisVphK+IHGhqpmIR8TzpASx2COmhWRQF3enzhB1Fkht+S+d93WHXHmu1CkLvih/VnKRd2LP+/xiadiVjjI8tQEDGLIh9VA38B7M=
Received: from DBBPR09CA0033.eurprd09.prod.outlook.com (2603:10a6:10:d4::36)
 by VI0PR06MB9747.eurprd06.prod.outlook.com (2603:10a6:800:21c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 06:11:15 +0000
Received: from MAD0EPF000008B0.eurprd04.prod.outlook.com
 (2603:10a6:10:d4:cafe::8d) by DBBPR09CA0033.outlook.office365.com
 (2603:10a6:10:d4::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 06:11:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 MAD0EPF000008B0.mail.protection.outlook.com (10.167.241.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 06:11:13 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Mon, 28 Dec 2026 07:11:13 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org,
	Andrej Valek <andrej.v@skyrain.eu>
Subject: Re: [PATCH] busybox: restore the sh link before the package manager removes it
Date: Mon, 28 Dec 2026 06:11:13 +0000
Message-ID: <20261228061113.2264256-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CANNYZj8GO-aR0mCZjO8dX6_dSobXdbatR1wgJ5sf1Dr5-=BTvQ@mail.gmail.com>
References: <20261222065856.381779-1-johannes.schneider@leica-geosystems.com> <CANNYZj8GO-aR0mCZjO8dX6_dSobXdbatR1wgJ5sf1Dr5-=BTvQ@mail.gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: johannes.schneider@leica-geosystems.com
X-OriginalArrivalTime: 28 Dec 2026 06:11:13.0168 (UTC) FILETIME=[3D787900:01DD9692]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B0:EE_|VI0PR06MB9747:EE_
X-MS-Office365-Filtering-Correlation-Id: 7be12561-bc05-4fe7-23cc-08df64a9602c
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|261223233116899003|82310400026|22082099003|18002099003|10067099003|261028144727099003|261021123027099003|261021121427099003|261022115727099003|261026121527099003|261022075727099003|261022105027099003|261102123227099003|261026140227099003|11063799006|4143699003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: BuNToPgcgNm3KHkEQ51rzd+J04Y41BlNxeZwYb7ak2VRTYUHeSCbcrI2zgIKUC3awJ6Jw7JzqAL0/Nf5Vcd+BmDVugqr+XTR2hNnSpUKqoW8fQwiEUjf3QxNvq7aMKES8URuukAHdxhMWvnaR2TBcgcjwgBY8e4jCX5GvsyXTJqq47t5pt8aQcV3o+fIHoR7sBYkEnHqwXtD0EIA6C6mIlhspJIEXT00JehXAYJV80x3Dz9zgPfXQGXoiNWVTz41gtKJJYP7jOyTMGn7DkKd7JWnLNnjl6XX885eqxVUsRSU2XT2uZ4DYmFRVtP7k6Vuesb7kuE1Og0cEiGnMoGvebUMPAgY106+G2o1nOs8+j3p9L3LfC7ODKXCH1isEmkORQRDyIKl5YqmED0WfYG74JrVmLW4tV8saFFo4vH1H1z1/driQRUw3HDTIFGMhh0/n3GbAzsmoD3l+EUN5kBrktTrZEnvocTQU49rWSjp8PnvWo20Y/FUlI5GHjnM7yshqgsPpu3gRH2jzUxIAofGyo3xGoMwUEAGbJTLAL97f7YyQmwNrkYQvpfdzNK+2hl0rtZuBWC6qFDS+LNAfWZX1kI3eNLoCVTcfJOxVsQKZnP0OzDnBzjQGBDR2dR2LrOHwQkpvmVwD49Fu0TY8UoDOhz6XjdxOoC8wLW5xkmIKFIjOvzZr0q291N3KSDIBmGIrkcPNl/WWfNF6JVhCH07zA==
X-Forefront-Antispam-Report: CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022115727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026140227099003)(11063799006)(4143699003)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jyU8JxIESnH5YP7dD6oeS3Y0V32zAQRjnRHdQyuGFp3VQbwciwWUKv7n12Zg4rp9dJjxq7l5LwbEft5UHKbX2xHNupj+sjjpE+0NNS+oCXXaiDGbXPqV105UCk4A3mu4qqUwF+qMfp33Laf7x+N/pE3zwTI8xZJIHt9GGTmb3vY4LgVAFW2ndLGE8/xqywkf4vl5ZRRDm9YHkIT3qrTh3FYLQ88bCIlLOW+kSXMd1wn5nxD55liAsb31+nZgBjye3OIZRy0Fs8XK34SB14NOdDmY4ybKJ4HS7YcpfyBB/iM+eDAlV+NdDzWoYPClboJPW49Ws0TYqLaKU8uiyaURq/+PzLZHSwZjzJorLMJKhXwz6YGaWKO3p+HdUzJzSx/FgwxDSKr/xBo16PeJN5niUWK9wk0Nqmio+1YMIt1EJEF5wcPem0hAw8ZxMv/fIJl0
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 06:11:13.5031
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7be12561-bc05-4fe7-23cc-08df64a9602c
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008B0.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR06MB9747
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 06:11:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253738
Content-Type: text/plain; charset="utf-8"

On Wed, 23 Dec 2026 at 11:29, Alexander Kanavin wrote:
> This feels like a work-around for something that I don't quite understand.
> Why is the file removed twice by two different programs in the first place?
> Shouldn't we rather ensure that only one or the other does it, by setting
> clear ownership?

Context: the warning comes from building systemd-sysext extension
images as a delta to their base image. The extension rootfs is
installed complete - to satisfy all dependencies - then the packages
the base image already has are removed again with the package
manager.
Removing busybox there warns with rpm: "file /usr/bin/sh: remove
failed: No such file or directory".

Why there are two owners:
- busybox ships ${base_bindir}/sh "so the postinst script can run"
  (613d0275a59b): the package manager needs /bin/sh for every scriptlet
- busybox.links registers sh as an alternative (fbbc96aed508), so that
  bash, dash, mksh or zsh can take /bin/sh over

Leaving it to update-alternatives alone does not work: I tested busybox
without the packaged link with ipk, rpm and deb. After the first
on-target upgrade from the current busybox /bin/sh is gone; opkg and
dpkg remove it as an obsolete file before the new postinst runs, rpm
after %post, and no scriptlet can repair that.

Handing the link to a separate busybox-sh package - like other
distributions do - works, but then every sh provider in oe-core and
meta-oe needs such a package.

It is not busybox only: systemd ships halt, poweroff, reboot and
shutdown and registers them as alternatives as well.
update-alternatives.bbclass renames a target that has the name of its
link, but does nothing about a package that ships its own link.

So a v2 could move the fix into the class, with one rule: the package
manager owns a link its package ships, update-alternatives only
retargets it. For such links the generated prerm restores the link after
update-alternatives --remove if it is gone, so only the package manager
removes it.

Tested with ipk, rpm and deb: the delta image builds without the
warning, and upgrading busybox on target keeps /bin/sh.

One case stays as it is today: if bash provides /bin/sh and busybox is
removed, rpm and dpkg still delete /bin/sh, as busybox still owns that
file. Only a busybox-sh package as above would fix that.

1. Is the rule in update-alternatives.bbclass acceptable for v2, instead
   of the busybox-only prerm?
2. Should the class also warn when a package ships its own alternative
   link?

Johannes

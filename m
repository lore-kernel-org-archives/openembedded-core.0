Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.61])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11832.1796296577334355865
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=jv3cYDXx;
 spf=pass (domain: axis.com, ip: 52.101.69.61, mailfrom: ola.x.nilsson@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dsf5kdjGYq+r9IrCPLVpf3XRz/wGADC+meC+2Dk6GAih9F2RmuKPyK0uyGe6MMs8BNATN7hmojSh8sEHbBBN4+1NJwrWxjud1+ta90/ze0G6/xpcORlZIZ1Zw0VxFxXSucwHSDGuaZRMnWxoT8GzWi9VSJvzgtg3u7Ib1uQ7E1PYLguR4dS1SnH0SS1f/OcZxFBhPx/6TGnkP/6oAsiGE/ByFFq81gmw5hzWbw07UTPy9uE8Xp/H3tgoblKZMoJ7b89Vu5RGssc+Ii0McA2UDRm8YvncUzBbGSWoFrBuyggMXH+Z4OcyAQpqR6ACV7FAPlbWha8Sr9qaNIrOGuWwbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lyzrfGbRHrDlva++UxCj/u0+yQeJqaIpeHzqI9jVgDY=;
 b=rTuscqKX0rgPAN0FpQhn+nmVz7p1KFPvooZgynFbjeNGpCtv6x0tJTKXGNWfwTAqtqR2wNrkR99LTDznCo8HrpcC2AoW2GVng7u1ZdinsbmcfdwmAyPRxjxT5L7l/jW47k9pA2glniWsZe1c0Pdy99LDJz98ddh48YJqxnMniq5ezPFXLyyUTU9LYpTdZp7zkCvkpSooCNEjoG2b6HxJVm1Ss765tlfPs+BcijLUHyld954diOj+ypTa3oxj95xEx8Z+trTYneqWQtlWB6GLTGLn93uXx4sPfWRRxqZ6BKsWSVYEE8R3mhZ7TxSTmk5xMYHrDGJhVo1SUg+5CwndfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lyzrfGbRHrDlva++UxCj/u0+yQeJqaIpeHzqI9jVgDY=;
 b=jv3cYDXxcXkTwnt77aIvc0GzPh+HYxWF5qw59fVD+1Qc7rXvMLzA7yAI4PqdgUzE5YIWgw5H0ksGAASeQc6siaf/Q3ywwzEDy4NUhR8xJsUPFjgovliCtMvrvUyi2agKRpuoP4rGJw4R3LLC6MwLmlDwycmtZXFno+j71pAOnnI=
Received: from PR3P189CA0018.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:52::23)
 by BR0PR02MB390536.eurprd02.prod.outlook.com (2603:10a6:2c8:3f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:16:12 +0000
Received: from ZR1PEPF0000E462.eurprd04.prod.outlook.com
 (2603:10a6:102:52:cafe::85) by PR3P189CA0018.outlook.office365.com
 (2603:10a6:102:52::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 11:16:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 ZR1PEPF0000E462.mail.protection.outlook.com (10.167.241.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 11:16:10 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Thu, 3 Dec
 2026 12:16:09 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Thu, 3 Dec
 2026 12:16:09 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 3 Dec 2026 12:16:09 +0100
Received: from pc58073-2410 (pc58073-2410.se.axis.com [10.88.67.1])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id A4B3E4924;
	Thu,  3 Dec 2026 12:16:09 +0100 (CET)
From: Ola x Nilsson <ola.x.nilsson@axis.com>
To: <olani@axis.com>
CC: <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] gstreamer1.0-plugins-base: Set explicit
 OpenGL Meson selectors
In-Reply-To: <20261203095132.1758043-1-olani@axis.com>
References: <20261203095132.1758043-1-olani@axis.com>
User-Agent: mu4e 1.12.13; emacs 32.0.50
Date: Thu, 3 Dec 2026 12:16:09 +0100
Message-ID: <jwqecbywr5y.fsf@axis.com>
MIME-Version: 1.0
Return-Path: Ola.x.Nilsson@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E462:EE_|BR0PR02MB390536:EE_
X-MS-Office365-Filtering-Correlation-Id: b86c1313-fd07-4477-58bb-08df512ed586
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|4022899009|10067099003|56012099006|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: Jdchag1bhUk6mnXKK4lltPZyGTFKbdvwJmlg3UEMEdOlCCqm0r6vJcNnHmPKpDHs8L15Q9h/YcAmbX2uBJLtvrUUWw0BCLFy465M/kdXdgkJG/Xqp5WaQKJ2BVM1Vc3SMoMEDYZfP1UaD6h9whZteIwA1r6zwHbMuDCd6mKlfz4zFP3DEwMe2yK8h6SZYKINfNJQNirxd9Y8pJiSAobZfPLWPECbrj40wRCK41yaR4Hl87QE2mSuuG+8CQlvmE/ZwZ95Y9xhzKZNyLDrlLfIsbjGjOegpkP6mJ8UUUYAMfiO7dHe+zNqBlZt1BXWgaMIIJbfWJ02JLZyciHf+hMyMRal0ROqjPJa2hbnc43W0z8vizMSzQDoU2LgF8bReIV+oZgRGRSkQrMftqx6St1OSX0WyalC52puhoa4c7CK1oeXUuqTvdFQvX+K48DDDp2uMNRIRqcKXV7AAv4rdc/8nt9sdKHMSfuXp1AqQ73XpF3Wimi9TDiPWko6U0K+D0rTS4UI7uaRJ9XrJxv4WXYJ2M+87jT1YHEXSPTWn5dgl7ejnSBDIaetdgNm9Uq9VNpVr+AA7YTmTpcHbsp4UycDdn4yC3ddxdxVBbJo/RH7oPg+5vbjnB7FrBsUwA1PBrO/xhEVbOwaSw2bu/fB3C1lUQ==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(4022899009)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YUf8J+t/OJQzNdUnjkxuDVyeVulUmKRaTYYnAifBuegiAKxCag8I9Dln2KFJeSDPwmlgoapYmlKOIvem3WJVptWizxY8EPXwqBef4oTGKFYtizEV97RRai9LSBEfRZyp4q1iwOAkj0VluFdowPw35IeN1GDWXejxt2ELaVURmYFoZPWNAWQ9PC7Mzei9kGnZx0BZ7742Pmd8/0BBSigJoF73TQ2AFb+BoxVjI4Hcc6sigQ7WCkIhsvnRTeWypsTzz63Xqpay7pKImyKxc/hby+uFoavFYvQQ1r4tSQxUxJwW6Dy2Isy3CpIgiLlwarBZ3MsqJY4Ze83DlkTbIfiBByVh3E76lLyIOdDpEYSjiqFdJqnIPdIaDlMlIWJ67l/VYZemsrXkB2YfEp3HkQuGTip7QZsdEAZyzk6q2adzYAJV9L5YcYK0MnONJlK4faco
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:16:10.2098
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b86c1313-fd07-4477-58bb-08df512ed586
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E462.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR02MB390536
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251885
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit


I must admit I have not done any meaningful testing on this apart from
building.  It should maybe have been an RFC.

I ran into problems where downstream recipes would not compile because
the generated pc-files would refer to libdrm which was not included in
their sysroot.  Not sure how that could happen.

I'd say that having deterministic configuration is the right thing.
gstreamer1.0-plugin-base has a lot of options that default to 'auto',
and the PACKAGECONFIGs interact in complicated ways.

I do not have access to any autobuilder instance, but any tips on how I
can do further testing on this change would be appreciated.

/Ola

On Thu, Dec 03 2026, Ola x Nilsson via openembedded-core wrote:

> From: Ola x Nilsson <olani@axis.com>
>
> The x11 and opengl PACKAGECONFIGs pulls more or less the same
> dependencies.  When -Dgl_api, -Dgl_platform and -Dgl_winsys are left
> unset, Meson may autodetect and enable OpenGL support even if only x11
> PACKAGECONFIG is selected.
>
> Pass explicit empty selector lists for GL API, platform and winsys
> when none are configured, so Meson does not autodetect them.
>
> This may disable GL integration in configurations where it was
> previously enabled via autodetection.
>
> AI-Generated: Uses GitHub Copilot
> Signed-off-by: Ola x Nilsson <olani@axis.com>
> ---
>  .../gstreamer/gstreamer1.0-plugins-base_1.28.9.bb            | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
>
> diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb
> index 0f7044b7ad..66d1c0c0ca 100644
> --- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb
> +++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb
> @@ -88,9 +88,6 @@ def get_opengl_cmdline_list(switch_name, options, d):
>          for option in options.split():
>              if bb.utils.contains('PACKAGECONFIG', option, True, False, d):
>                  selected_options += [option]
> -    if selected_options:
> -        return '-D' + switch_name + '=' + ','.join(selected_options)
> -    else:
> -        return ''
> +    return '-D' + switch_name + '=' + ','.join(selected_options)
>  
>  CVE_PRODUCT += "gst-plugins-base"
>
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251881): https://lists.openembedded.org/g/openembedded-core/message/251881
> Mute This Topic: https://lists.openembedded.org/mt/122570714/3618480
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [ola.x.nilsson@axis.com]
> -=-=-=-=-=-=-=-=-=-=-=-

Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.34])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14444.1797002982504565245
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:29:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=osNc+uut;
 dkim=pass header.i=@arm.com header.s=selector1 header.b=osNc+uut;
 spf=pass (domain: arm.com, ip: 52.101.84.34, mailfrom: ross.burton@arm.com)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=Hjq5r30nb+UjJEng4jHpQtwF64NvDCRNRwP/MNoQfJAvDgGhbDALFDa0NdzVZ94CKFxF2evYblvY003t5Sx+0YhtKuUNOiWHJ/FfFXYMAnenCOWoAW1W8dk56CZBJwIevsPoma5YFMkev9pxuvORh1I3I/pmvBs+wDrmDPiGCGudCK0aXSVJOiCodz84UHZlRNiel9I0Y24oQVVm70lJsAview53+VoeSg3R4DQNWTXvJn3e1TpXdhyBWh3zgHW5jIRQ1/pUhkHd2Fe0K1v48SAsNI5ODEU0T83jqvEg6kpiw2BCwWqr+UW+7Phlr7uCmhlRMOTfcsnMZcqQKlXDhw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z6Z3LjfgNYr29HMuQ1dywbgD+3Uk1W1N24Q+2GlRoT0=;
 b=eexO9+Smome10utzXYq4Oj2AfCuwE44BIXaHfh0GC/LYdVc8FK89PofDlHisE/gBfq6Kg3c38P7psZGMSU/blWo2LLf6a3+buoSZLITJBmUo7wgZ3bD/xXBPTVw/t0ktIm5C2p3HQZwkqcYvqcKKha3dELM7G9PzZqSH/4XeJiCnAc/+ogEQ2+jACfgIlMFwjRlo5Yetx9SPHQo7qoKalFIJg+iGtNYxUvIzjCrzH/NosAobthwbYck6OlXxNaMD1DFiZwcQyjmnbCvH+idyRdw98t/B0f6+oJDXFaQDEreb9Ggss8UNwnTVDYUYSpYZJOnF5+SWSaj+WVomirZrIw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=gmail.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z6Z3LjfgNYr29HMuQ1dywbgD+3Uk1W1N24Q+2GlRoT0=;
 b=osNc+uutILEjciBsUrVirimedp78u0M4EXuOxWoelcwah1Ln/b48V5NoXeoD+DQLNNqJxouCDJIfDb5d8WXYAqMz0PTNIRSgXffVaLwY5PwClU0Ym7F6FxGUS5TNWG2VpNjrBJLF1QCiGfv2ep8/UJY4l97cDsz7jJcapn7rU9k=
Received: from AS4P191CA0007.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:5d5::7)
 by VI1PR08MB5469.eurprd08.prod.outlook.com (2603:10a6:803:132::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:29:38 +0000
Received: from CPH1EPF00000523.eurprd05.prod.outlook.com
 (2603:10a6:20b:5d5:cafe::4) by AS4P191CA0007.outlook.office365.com
 (2603:10a6:20b:5d5::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 15:29:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF00000523.mail.protection.outlook.com (10.167.241.134) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 15:29:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UGh3mvX2uigUCNJMuiunJlyCH0Hvlk1t6mJlPL7HeSrQXuxXhA4sF/OBiWi1xLLhMKhUkqIFozSYdfXNvrTwi8tke+9ftP1vquCvFjfMPvicNHUJd1ng3aSsAMcZaDlN7GqJm8fk/LL5vwDKOlo/FwJm5Q2TGk77waQ8BGWmkGlz3Tfc90GTcj3J3O+AdzqwGZuxdFl5DlIjEwh8WcgT8/aof2N60ZuMSMrmum6mY/eCRTAk/Nyq8oam3m7w0XRFc11zwhgUVgiIxO6SDAz71/NhRu/MiyzJn7/ys/4oVtguVkt7DA3/DWqDoO589O+qwHZzJykFBboLjBneHHN0vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z6Z3LjfgNYr29HMuQ1dywbgD+3Uk1W1N24Q+2GlRoT0=;
 b=kf6NcnPNb1IkGsnYX8XmEec4NK011a5SCFIIcnHJ+kdAx/zRP43l7TsZRqPxQJE1g2jX9rXIWRpjOE32TcjoNzSz6hbIhmtd0+OH4rQvqp26lcel6uoXR/IsKyzJx4c7U+lSBA28F5lYJHT+ewalsM1+cDNTLQVmh7g+ZokP4BqNy4dLrSF0XWJ2nlFdeKlQ98C1PQKiUALeFcQoqDpoYqt81NLejBiyXCdc5jFAXONUM50Ig7i8CfPastMFZoVITZS904azIYsBz2Sr04+rpMsj5JWkJ3uOCrbaJDnZNYl82oJUA+p3sMZnkjS/TTya3Rj625nP8rnkgZvxuAxsxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z6Z3LjfgNYr29HMuQ1dywbgD+3Uk1W1N24Q+2GlRoT0=;
 b=osNc+uutILEjciBsUrVirimedp78u0M4EXuOxWoelcwah1Ln/b48V5NoXeoD+DQLNNqJxouCDJIfDb5d8WXYAqMz0PTNIRSgXffVaLwY5PwClU0Ym7F6FxGUS5TNWG2VpNjrBJLF1QCiGfv2ep8/UJY4l97cDsz7jJcapn7rU9k=
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com (2603:10a6:20b:5a9::13)
 by GV2PR08MB8124.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 15:28:51 +0000
Received: from AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb]) by AS8PR08MB9410.eurprd08.prod.outlook.com
 ([fe80::1f2c:bae7:a4d3:fefb%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 15:28:51 +0000
From: Ross Burton <Ross.Burton@arm.com>
To: "alex.kanavin@gmail.com" <alex.kanavin@gmail.com>
CC: Richard Purdie <richard.purdie@linuxfoundation.org>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] pipewire: Drop spurious RDEPENDS
Thread-Topic: [OE-core] [PATCH] pipewire: Drop spurious RDEPENDS
Thread-Index: AQHdiYKbc5+ED9bSCkqJq2YF98H9vbdX80YAgAACTQA=
Date: Fri, 11 Dec 2026 15:28:51 +0000
Message-ID: <3ABC7D15-4AD4-45D1-B33C-2363299ADC3D@arm.com>
References: <20261211151614.2737788-1-richard.purdie@linuxfoundation.org>
 <CANNYZj-hJiRsd8=KzDAc2exF2KX_0aXAdS61dMw9acVe8hjY9Q@mail.gmail.com>
In-Reply-To: <CANNYZj-hJiRsd8=KzDAc2exF2KX_0aXAdS61dMw9acVe8hjY9Q@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3901.200.71.1.16)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS8PR08MB9410:EE_|GV2PR08MB8124:EE_|CPH1EPF00000523:EE_|VI1PR08MB5469:EE_
client-request-id: fa075341-e039-4dd3-920f-fb6aedbfbf25
request-id: 02f6d95c-fd31-4863-734b-08df579b7570
X-MS-Office365-Filtering-Correlation-Id: fd4fbcac-1c0b-4541-e10d-08df579b8ff8
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|18002099003|22082099003|38070700021|3023799007|10067099003|56012099006|261022075727099003|261021121427099003|261102123227099003|261026121527099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info-Original: vts7r+S99X2CKL20tOLlj3dvghtiOUAsJLQ7DmVxnh5iSZGTQ1+vYRiIVXzMG173O3oBbm08fEcOYNdmeZqkGWQBJNa2OtQ0tSc9mbKAJyB/e6LxRaHLvCWmUK0lTwmkLWQWj4FxtTfIPJL0kCRS15875rgEHplTeIZ7yPL60u61nv1hdRXSX70HJq3y6c0++py2iZB6fYdVjiGYu/O6VvxJ13wDpFJq9TRAF/k89jKwZ1nsz4O71kdLmJt1/9Z/dosWWxMm2hcSYmoK0B5bS3OCUiNmmb1m9QP8R26OvQY3Mw7O7WOKbkWce8sVCClB80OKwYpUl8JI8sRdKgPhqGQBJCkXRn8aB8vDaHDirNhf+vzooHUkA2OJSebdQiBhTbfDYmAo0jgXoOvh2XX0gb9febpgS8rLFrkjxizjjhzBKaHyAr8UoYXNxBe7K9XL5vEv0bIEbGtS/LJWzcHKeXojPzo27tCEQSIqKnI+2de2+3p/9IqZ0Hx7Dg6e/PJl/kMfYtkac1Oj53jvUbhHjPIh/NAObgqn3V4Bn4Fht36cxWnkPpLwHdsa8jTsLJjL9cUVMl1EW089a+9to1+KzD7gp+h7E7KoCoLNsF9XMqkbeQMrXKk7MiojdjKVRMySd7TxfSNEKJMsvrXIM0jECHMvdmKb0Qc0TWoonX0J5nHMXiYNvlj1oNbf489nbpS4hfyWNIzB/w+PPpQJKIzbw6CQEJmovF8kfNBDm3bVsxY=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(38070700021)(3023799007)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-ID: <FAA9EDF3C62CFF439B4BA2385B6DF8F5@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: f1xsJPK5akZ+6RyGr45DCy+OdE7MjIPfv2sKsEfulNcavaDu1TOXzk4V1TXOYhxVWLm9dGGU8YeGjdBTM8wKcgrabOuFKxCLFWjpJHktxWjGXTs29vKQSFLWiLw0ra9zjwaymoixlCMGclOd1xpFh5vbv66H4+jPLX6Om71PMIzr8FpX6H+jhwIBVaL2mv/ARlpMdYg6rVKyedhDWdL47+2ypCwY62drB8HpvCVfwXFhb4786vHk3E11nvwjIBLUev1VmiI9dadIYHQ5KSnWME9uk5bjUJAXiFpJQZ4cdVSzMVtIlCu1ceVJ+RqG9jY4elMbzifHjeI6FVsTpF/weA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB8124
Return-Path: Ross.Burton@arm.com
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF00000523.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 02f6d95c-fd31-4863-734b-08df579b7570
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|35042699022|14060799003|82310400026|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|10067099003|261022075727099003|261026121527099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: zqauyaPS37tkl2cdytFKGzPfNJ8jQ2ooJx8GXOZgGUZRs5RScwEySvU5FRGFF5aQYK8upkoRZOLseLHOOM90+6wNh26LcSJSS/202mtIKiZkHRQVBdU+Yclp40jTeeGv3OJ23waEiMqCgbxmET9hz5/7667FwLiY77i5MzGoke97KnIGQmbG9rNjbOsaR0QGVUSFmojAORQpOKIC+5aKJ/4fhTVPmuWpIxba107WVPVju9Jhn84NHMq7gW5iB4mZk/j9unurpYC7ffNEAOPiy9P43XuEE6pL5r23zqZFUgNImyZCZhUw19+HXRu3s910DKzeadkqs/Soaz5ltrITXvvZbWjdYGisDAWqXcyzMIDoh7bslGb6fgsnagp+gGP+mlvtrVDrgVG7SCAacXiGIlSqeMMvp769Sbk4kKoBi2qiTckq+UsSOA9U+egnfy7hj93tbvljOO3V792T6Y51OVN65if5+s6q3KdjRuj9MbUEpGJQlMM3BHEzcqtZcs/YlMJu6SYCAeLDuip2GIb1nhFCMdpbZj5J+SohFoWySPWIUrBOz3OWEZeq1MWTNeH5Yza7NIV8my8BB/kE85No2JcPe8X67mcMthlg3ghUC0zsZge5aG7oIT/id6WZB+0/+7l7KtSVM3DCHV7YsKhkp1wV0Nt1GCnM+Nsa90r9gSGRjORhMBtHtCREnia0s3GCr4P/onUC6dvuRZ9459jRfg==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(35042699022)(14060799003)(82310400026)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(10067099003)(261022075727099003)(261026121527099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ua7zOtsdeMhBp6LjY5BSYX1xTE5F0Ai9yhra/r37sLllexmlY1zepPdNppVVmqfIN0ibnvhDRLVTpDoFBJh8E0pPldtqATJB6w+mVo4mW56zblhQCfO/OSjMKLzzbaNC/NBKsWPgstbZhb8Byj+T+ra2Ef9Jhc0WIJGFg8ubNKzH2XnETnseeWA54TdWZbpXHPcrlHw1dlHqN21M1LZfz+pvVrDqe0zhAFIA40RouiHG/byu0WMD8NXD7ApUYW17yAMaMWBN4OsFcbON3ILkWWVHtz4EehY9/EudF3AReM48Fhd0gL2UENYiaLBceN0FRfnIlKTftSSWC3r9tWH9moGENsKHfy++zjeZoZ8/IiiVl/FLHQuTZiGE11dZadEOocyE3a+BITicZuFNku693sP+H6cIj6+PqdVny0QcYzl6hZX707GnofDz2DIicGrQ
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:29:35.5421
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fd4fbcac-1c0b-4541-e10d-08df579b8ff8
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000523.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB5469
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:29:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252642

On 11 Dec 2026, at 15:20, Alexander Kanavin via openembedded-core <alex.kan=
avin=3Dgmail.com@lists.openembedded.org> wrote:
>=20
> This is not a native recipe! From memory (and that memory may not be corr=
ect), this is a target module that has an unfortunate -native suffix in its=
 name.

Do we need to rename these to pipewire-[foo]-protocol instead?

Ross=

Received: from TYPPR03CU001.outbound.protection.outlook.com (TYPPR03CU001.outbound.protection.outlook.com [52.101.126.122])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8827.1797594186741684671
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 03:43:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@processmission.com header.s=selector1 header.b=CHHT5nvK;
 spf=pass (domain: processmission.com, ip: 52.101.126.122, mailfrom: kai.liu@processmission.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EBbtDbOdMNOhu6I/pPE7/L8lM3K59ENXZIw1rRoRkVt34ZeC1xvdHPax0X1A/9/063UzGzRClN+P5MkIxI7VU3hdlICGffvNvC9cUGIsIIgjZdYcl9388RL3MSqTjIIB5og4AgIeCJlEvsFx1Rc5vnqpC7XzvbwFjzdFRP7/YEq8Nl/9KRiqszh0NDz6ervdONfVYui66zdOpI/165OimlS1jchohUFdlSzZJb5jCTanFa1y+8+RUXfIS2AnPBfzZfckxdByDxIIPqOz0oNjcIeuGTRuUAMNuF1G9888ipod3oXBGQAYU8QCZObNHtszZ1mASex3/BP8t0vBxY5epw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xYoH8Dq9Z1i45qKmuHse/nXy2fJO+w1Lrgh+bm8FsDo=;
 b=JYGaKC0aDXfI9KdJMvpz1zQzAT3f1jBhGukqf2ykCxleFiOEuQqX3W5U/RTY8YvL13GOh6IM71WDqmviOo8qFITZKEqnErkrmFTmp+y2i8UWSqdrBgaeBYW6Et+hYC8ZkFnw8MOnl7oChcLxtjjNzPX7yl9J9QNqD4y/o7+WcZkQUaiqOt0RkDcV+rWO7WkQiIAta0J84jFZmy0uWCO/ksYUMp0s7YSia1eUHpVoaqIrOQPu4aTzDC2H7CZb4L9s9xBDC6e5dAqI3hJbKs3CJLWd5GVdYRl2Igq1XcBQC9/MT9cRpuxM7owjHbRo0BJR75HEUcAS77xHzeFzDUJfog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xYoH8Dq9Z1i45qKmuHse/nXy2fJO+w1Lrgh+bm8FsDo=;
 b=CHHT5nvKOiMum8q0KlElvhyuVRy/UbSr7Ur3ureBhl8NUyjKd8ET8whLI0dNi94rhf2YHPSJyQZ2ou6PzV6nCMaHT+wS/1NB6hyJNmZ8hfWA+9EKpMWwYHGztHaEzyiU1BhvvEgpeneoATqfuZ4TEZ3uYpVk4KUjHu8mCCm8brLGfN+1Pd8mxRrUWEMnlf2Z4+v9VRV3TjdKwC8VbH9QyEL7m/hjRIieJEKpDBKE8RmY3cbauLaFKGeN89EmZvbNx0RaDlQXy+l91KW+smc4pnqEhZOp7k822JlccSlI0+EwDNMEJetRAK/EBASpIxqEnCdFVz+z1BptlYfSZ7PC1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com (2603:1096:101:335::22)
 by SEZPR02MB5543.apcprd02.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 11:42:59 +0000
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99]) by SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:42:59 +0000
From: Kai Liu <kai.liu@processmission.com>
Date: Fri, 18 Dec 2026 19:42:47 +0800
Subject: [PATCH v2 2/2] qemuriscv: set default
 PREFERRED_PROVIDER_virtual/sbi
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-opensbi-virtual-sbi-v2-2-030ff567cbb2@processmission.com>
References: <20261218-opensbi-virtual-sbi-v2-0-030ff567cbb2@processmission.com>
In-Reply-To: <20261218-opensbi-virtual-sbi-v2-0-030ff567cbb2@processmission.com>
To: openembedded-core@lists.openembedded.org
Cc: Thomas Perrot <thomas.perrot@bootlin.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Khem Raj <raj.khem@gmail.com>, 
 Kai Liu <kai.liu@processmission.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1167;
 i=kai.liu@processmission.com; h=from:subject:message-id;
 bh=/Gd79qrCykBkDRkiXbNUe9VX4H2UwMiRfdiUdYtJmqs=;
 b=owEBbQGS/pANAwAKAWBXMZtP2OAMAcsmYgBrJRw+plKbD1+Ryi+c/R9hJ6R6hO39mOTa+A53H
 Hv7oVcmiJ6JATMEAAEKAB0WIQSYMi7N3rMN+edA/hVgVzGbT9jgDAUCayUcPgAKCRBgVzGbT9jg
 DHRICACcyu+ODuUG01Kb2jt1bRs+NQMZaz2pCArSCQRnOlh57U0TxX/YkBl5MyyjO4gT3Xc89g1
 3IIJbDRgcEib+m5T7eSmQKr+/0nclqN9Qagm3d7bS/MFjPkpVmLQ05HYFWuA7tZ7BbY4Q1yO4a3
 Ba/biRnOfeeHcombNs7UY/Y5f0tWPeVvtfA+2TF8e0Nb3RtgRsqrinEeuPH2G4fi3CmiKJl6LYf
 Z6K6e8xa0DBpbh+oHS5BY5vD3QheL2lp1zD1J1Q2ZuCe9bQcUY3A6GxM1XmbtYs+Wcyc6KQzZDt
 Uqex36MYB1aFQ0Z8FKOL0U1PfBL16wk8nw79R3W3I0ziEH+2
X-Developer-Key: i=kai.liu@processmission.com; a=openpgp;
 fpr=98322ECDDEB30DF9E740FE156057319B4FD8E00C
X-ClientProxiedBy: TY4P286CA0076.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d::10) To SE3PR02MB9514.apcprd02.prod.outlook.com
 (2603:1096:101:335::22)
Return-Path: kai.liu@processmission.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SE3PR02MB9514:EE_|SEZPR02MB5543:EE_
X-MS-PublicTrafficType: Email
client-request-id: ce520dc3-4535-4c41-b7ee-2cb97c9aa056
request-id: e775c65d-0c84-446f-1feb-08df5cfc10fc
X-MS-Office365-Filtering-Correlation-Id: e775c65d-0c84-446f-1feb-08df5cfc10fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|42112799006|1800799024|23010399003|376014|366016|56012099006|18002099003|22082099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261022115727099003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: hsoK8vN+wecUEO5dYp2nRT+86i8tgcx52sSOECF3AEFqPVklbb8de9SOPAR1uLhyu8RI6+XkViq7LBd5JTQ2i7AlBYikumkEViJJ3j+1vZxtJAHUgKpLDsBlCWHpEMN7dL5VXDehkLNEo6jJUOHt1/irC6mRrUgLpXB+i0vHFJJLKRnz2PNNkyPydZNVBBQh6mgBeRHRP5QNBuJ0SVXqKiPlfJJhKHYCdTxBWnJBajtfqrhObk5tNsrYhUtBZdzRplPP/jqF7S22kaghvAiH8WRro2WA93TIXlNB2bYXTkp0YlIT6/4o4HVXiVQYZ+E57Kyj3uTu3y9mrhGNbSJUkQwV+aqTLYHb5ffBHRN/FIns+SUV5NoraSsit+Fn0RvotkxCMm3L3WxTFyokFcU+CTRjt09rZx7sc7qZjEaRlQD9Xk2ry/PzjuY3RDOHjc3hWULTTCR/7k3+X7mW+CvPN7XI9YOvq1sARAx37cGK9Sxului23wfWdLWUdDkGAcJ6BEq6Hatg6yWrattJ0UjWpynroeY6mbmzz9S0LHJconS2vQhmvXWMKsp7RGzYyyK3CuNPCt+fO9fHrcoRZ8mOQ3s6QowUeDvYc0+0AhQpYFxOHaoxGHs6cZbCP786R6Iu5B98XhhXC8EdvOQPC1jRrisAqr53u8XafWTCCiXTVFE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(1800799024)(23010399003)(376014)(366016)(56012099006)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261022115727099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eTVKQldkTmJlZTRTU1VWNCtzcWZqZTVjOWtnVDJNeGtCbnhNanJKTzJmYytr?=
 =?utf-8?B?cUJTaXQrd25BTkNjWGNiVlo3Y2JwYWdYRzM5d0FTVFFId0RMb0hmWmRvQ0g4?=
 =?utf-8?B?UGRJMmtkUVhoVDY3Wkd3QWRlS2sySE9hVVo5Z1cvTktvNGFGSnJzaFRUcm50?=
 =?utf-8?B?emZ2amxqdkFFYS82R2pvcW9wRFlldGxGSUd2dUJvLytvL1E3dll6eDA5R1pX?=
 =?utf-8?B?a3cybkROaGN6eGNCdEdxZFowMkRKWFdwZklLZXl3NW1EZEpEUEFXcFNUcFBX?=
 =?utf-8?B?MTJWZ1JEMDVaRWhsNVVFRzBQTk44VXhYRWIyOTdDU0RhZ0dyVWN6UzFjUTU3?=
 =?utf-8?B?Z2JoYVFzK3ZOcXZuVjVjckhnLzlOQTJrUlVmNHQzQm9PTGtWNHJLdkF1UzhG?=
 =?utf-8?B?T2NRZjFOdUNmZVVGOXNNbnBMT2dMM3kzWWlSMmt4V1g4RHpzQ1pkVzVka0dW?=
 =?utf-8?B?WlBrdVVxY0V5eW9QU3JsVFBpaTVyZFljNytISzVCcWpsT2lWU01QR3I0M3hz?=
 =?utf-8?B?NWtmN1FWZUp2NGFMNzVaQUpBM2tJU3dYT25SeURPLzZ2bndzb285WTFuaW1K?=
 =?utf-8?B?M012SkRkdkI0MkVzV0Z4MVU0cVNJQ3VwZU9QMTFJakFyc3VkdWp5Ui9sem1H?=
 =?utf-8?B?WmRZYnU4amo4WmtKeXI5VnBvdTFuRVhpSktDUURoNGRSUnNNb0J0K3BHWkZz?=
 =?utf-8?B?YlJVeldlM2xOVWFyWWxPOFplRWM1ZnU3RFNPTGdmaGRNbEZOSHkyMXM5T0No?=
 =?utf-8?B?T2tlaWFrZUJQMnQreGRQTkQ4Tlp3R3UwR1pJTGRKcUdVVmREdEhVR3BwYTIv?=
 =?utf-8?B?dkFJazAvN2I3WHhpOW41bHF3R1lXYmxnRVd0bTNuMTJBeDZFWCtCaVhDYVdB?=
 =?utf-8?B?aUQzUnRkaTVaYnhjc3ZDRUFoN2x4NjFKaVVTaFQ4Y2k2RzBSVDN1MXAzb3Zz?=
 =?utf-8?B?bG1yS2h0NTROR2xKTFMvbkU5aUJOSzdDUEFDNlZoeWlwQTlBRVlucjVqVTdN?=
 =?utf-8?B?L0xJM1FZOGFscXZIK0NhazI2ZUZKcFZmdG5jWThJVU9URmZoTW4vRjY3OUhS?=
 =?utf-8?B?SUozS21DOGhWYkJIRndFZ0MwS0hDS2JNMmIxY1lVK0h4UXRvMXpsb293YXdO?=
 =?utf-8?B?U2piaUNHWXJITFhOWHRhR0FSbW1vQVA1c21xQnhpRVhlR1RZMml4bXY4U3A2?=
 =?utf-8?B?L25UTVg0c1poMXIyY3NjMzFTeGlzR1E5T0NPVmtsMHdPNUZZc2pkd1hsN20x?=
 =?utf-8?B?N2ZGeWd4TWo2NGJZNkRwQWhSQmgzUGlGQ0ZQTm9IaEc2Qjg4eVQ3TnQ1Zm9Z?=
 =?utf-8?B?MEhTd3Z3ZTlFTlRDajVWbHpoYzJvRjJKUkNCQUhJSWIwVkxQUEliMUdtNTF6?=
 =?utf-8?B?RjBaLzdKOGlBcmJoa05CSHZDN0N5VnQ2NnZ1N2ppVW9GanE3UjZOVnRSSGF2?=
 =?utf-8?B?Z2FLbU92VnpmaUtJTmMxblpQbjB6bmFrWHhzbWtKcUlQYzB5OFZ0T09CVkFz?=
 =?utf-8?B?TmtKdmdDYWlqalpEOGR4bklVSVMzSzBSZkZiQTNCV3Q5eXNBYzJxRmF0aEFk?=
 =?utf-8?B?Y21PbmZUSDF4Wk13ekpneGk2bkNZMTlTQ2VTb3lxWUVQRUIyd2tqakgxaWZU?=
 =?utf-8?B?OHhuUTNyYkJOWDdHUkZMeU1Icm15TzlBUmxqcmtwZlUvWnlHTFZXWkRadXpK?=
 =?utf-8?B?d2U4SkM3NlFVckNkbDVoWHNrektNaHVsTm1NTy9qbFRSSlhSVFJxRnpwZ3dS?=
 =?utf-8?B?ZXVhbGR5QzdWUDRYSUd4L0t4QXVNWFVOV1pmRDJ1NmUwVWJ3dVZiQ2Z6WnNJ?=
 =?utf-8?B?SFlPSTRjT1NJREF1cGZydFFuMCtYWllheS9RdmNDVDdvZHBDVk00RG16V3k2?=
 =?utf-8?B?T3JDVUNRVUdrMDE3Q0h0ajBBcnhSOXAxbTArc0FhQlY4T2M5aVhRS0owV2pk?=
 =?utf-8?B?b21mSkRqVWpCYWRjbGhmWVNOcWRrb2xoS0EyRmYvS1kzZFJ0SEtGN3pMNmNY?=
 =?utf-8?B?UkIrVVBwSkJiVkZWSVVTYWI4RW1Jc0plZjNrSUlOK1drc05NVWZyZWV6MW9F?=
 =?utf-8?B?Qm9rM3gyL2tuYWZzQjJTRHk5UXVWUlFVNkhmcWNkbzRNRy9XN1ZoQzlWejN4?=
 =?utf-8?B?WUpnYmdPeGNJNmxTTnNTdVU1bzN3U3VONEFwTGZMZ3lOZEVzU2FRUjRDandU?=
 =?utf-8?B?ZlNTNlk4dWNRTlYyczJ5bWlqRlNHQXUyam5zVTNrQ0Q4QWlac2p1Rmx0ZEZw?=
 =?utf-8?B?bE5ZUUV3Z3lMdGdjODI5RkdTdFo5aFZHNEdUam03eHA2ek94RExPVUNMUVZ2?=
 =?utf-8?B?eGdpdDhicGdydHpuMHJkcjdMeTFMNUdaM2FYeFhIZVc4TWJMNGZxTnlHNXBl?=
 =?utf-8?Q?vmeok3gn/gMmMbL0=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e775c65d-0c84-446f-1feb-08df5cfc10fc
X-MS-Exchange-CrossTenant-AuthSource: SE3PR02MB9514.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:42:59.6800
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oUCPXb1e2ZivNylJZUZuu88X4hzmTH+Q7D7GMGjd/ftZapBjoJ7+Njz0BiirWmQXQlfCbJvNH/LgDkzn8RXQIEV7C4N7v3lAyijrfSMIBx0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR02MB5543
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 11:43:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253290

Set PREFERRED_PROVIDER_virtual/sbi ?= "opensbi" in qemuriscv.inc so
qemuriscv machines have an explicit default provider when layers with
alternative SBI recipes (such as RustSBI) are enabled.

And switch EXTRA_IMAGEDEPENDS to virtual/sbi accordingly.

Signed-off-by: Kai Liu <kai.liu@processmission.com>
---
 meta/conf/machine/include/riscv/qemuriscv.inc | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/conf/machine/include/riscv/qemuriscv.inc b/meta/conf/machine/include/riscv/qemuriscv.inc
index 5b9ec6b026..614790ecf3 100644
--- a/meta/conf/machine/include/riscv/qemuriscv.inc
+++ b/meta/conf/machine/include/riscv/qemuriscv.inc
@@ -1,4 +1,5 @@
 PREFERRED_PROVIDER_virtual/bootloader ?= "u-boot"
+PREFERRED_PROVIDER_virtual/sbi ?= "opensbi"
 
 require conf/machine/include/qemu.inc
 require conf/machine/include/riscv/tune-riscv.inc
@@ -17,7 +18,7 @@ WKS_FILE ?= "qemuriscv.wks"
 
 MACHINE_EXTRA_RRECOMMENDS += " kernel-modules"
 
-EXTRA_IMAGEDEPENDS += "opensbi"
+EXTRA_IMAGEDEPENDS += "virtual/sbi"
 RISCV_SBI_PLAT ?= "generic"
 RISCV_SBI_PAYLOAD ?= "${KERNEL_IMAGETYPE}-${MACHINE}.bin"
 

-- 
2.56.1


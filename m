Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39019.1796227357461073210
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 08:02:37 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@axis.com header.s=selector1 header.b=kzKVYxJR;
 spf=pass (domain: axis.com, ip: 40.107.130.46, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mHcrMV3peUVFNinsI8wyoxqJAuql5eGY6FJUxPHP0+Mq7pGRBpwMEVMLC2EbJfPEF5V+O/HaQb0oZPVbtxLmaH+RyO/JeG7JMgZ2ENmAYbmRneCu8DBQels/aaBZI4OzVB1VBSGSIhhDOPOzgRPAqhMn3UDFR+TdEy+nAOU1vNr1YQB9uwuXKDe8snnFoL904dc1mXJ4WqXjOxzHJTSBFrspUKVBp14bKZ4s4klnKu4CQSCaIVu3CucyAXgbXKhGr6183gK0hpT0tG14K96eOie+W+gxvxeRGpE+9MhqzMOCCL63jBQ7oetKAqjgiOkhooXIbu3/Jc3JY5oc3XlIJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ID6tLpVH5G9/rG+B45JisgatJtFyeSCy5lWiJG77M9o=;
 b=a6FI57BDdIEd2vgKXueSYhIMiH/GigU2Q5GsTue+RpAUAe99wdTRI5WzKGyWFMAHov+l8WBHBaR5DOJZFaosQMruQPL35nkKlFzdtT+/UJcYhIlifJMlKn6p3DpNJni2GYfU5d7JlcOEMehA+hOYmBuqEoXM4tvil/8s9TwB4nUuQi8iJJJgr9jNbXvN2Om3r7d0ZcHtCvGEg1hu2IBkNZH8WgD7vGpzygGdwGrD5R2k6+t+MUpp6HGdFjKJ0h5WO4N1xo8a8pSUZ/3F8DcmtVTCyHajJmI+NUy05zn7Z5H1sFHNhf1rCiN5ZHRkhXVQK1tFfu3UMfaw8GQr6HvgRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ID6tLpVH5G9/rG+B45JisgatJtFyeSCy5lWiJG77M9o=;
 b=kzKVYxJR94ytGzHk3wzupTt4DkpRSDWpRU30wGUnNq1UmkZNVmaxx31uoFpQe15LZyOkYDVmRrQVAjTJHZu76Rgk57beydI46odfuZu/hwCZGuZER157QeiUB+bFzkMkCsIoooUc+/SzWaEqL5hJOSoyh6GMi8L4xsujfdBfrwc=
Received: from AM5PR10CA0025.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:206::34) by
 BR0PR02MB138592.eurprd02.prod.outlook.com (2603:10a6:2c8:55::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:02:31 +0000
Received: from AM2PEPF00070CF3.eurprd02.prod.outlook.com
 (2603:10a6:206:0:cafe::8b) by AM5PR10CA0025.outlook.office365.com
 (2603:10a6:206::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.12 via Frontend Transport; Wed, 2
 Dec 2026 16:02:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 AM2PEPF00070CF3.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 16:02:30 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Wed, 2 Dec
 2026 17:02:27 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Wed, 2 Dec
 2026 17:02:27 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 2 Dec 2026 17:02:27 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 6B0DD4692
	for <openembedded-core@lists.openembedded.org>; Wed,  2 Dec 2026 17:02:27 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 611AA122631; Wed,  2 Dec 2026 17:02:27 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
To: <openembedded-core@lists.openembedded.org>
Subject: [PATCH] libsoup: Add a package feature for zstd
Date: Wed, 2 Dec 2026 17:02:21 +0100
Message-ID: <20261202160221.1757731-1-pkj@axis.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF3:EE_|BR0PR02MB138592:EE_
X-MS-Office365-Filtering-Correlation-Id: 91758983-e78b-4776-fe31-08df508dab92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|56012099006|10067099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: z4bXflbSWlN2/L1TFYVXsMwD9ZVZa+QhCug0rP+jrOh9ksKmkLN43R5o7M244trZYWlZevy3gmrKewJml8reUHV6FnkWa6m/L7218gyO3fP4fLjbV3CPT3X2EcyJU1us/bpqCnOeYxsP4tBgkhI1ZP+FIeh06cVOvY7kxOupB7in9HLeswLlW0/ifY+C5KxnM5+3d32Tb4OawaLXhzidVPO5aL5gbc1Wu8KapsxZl0Sp4DbjEziFIP2Uhsj70gUWUt32UyFO4WT7w/Dgj6Xrtd4BtB167/oC8wHpCuefIOoTv44e51Ik/Zn4DgDClY2lyp6WD44OsMBrEL+ACDb8E5NhNwlgq7wRJsQGfSgXSZEafVejTRjfJIviQAhvXVVnHa3eUoOX6vKXVuWI+UOKfBFKoMH+JyhEOjrrADCnnQQEBqoroXmMOKUJD0H6FSnU8H5XnFOPdAN8px3Un7Aekof9DLMc1XQRVnzHkCv8thRBWXnm9RPeDGk6nRhbSEch5u7jf5xVGXbdBkkMriX22JWrDCivgoI5YXxDh1D2YrCzDnqsG52nZCngO+deUATj+QVGCIsMQC7fB12DARk0V2kBZiu8yBbgrNcxK01PG883u/brM3GQtSItSRZmwaQzG8s7begbTlh1I+P4oo5z6xZvCUoTlXrY7U4hi4gdOFGrGkpqHvUKKYyYy1yXSBM6hPDCYXDqWklnolSLmIf6Gg==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cBXutyqDpglAzRyke2RhZB6OIOHcX1nDjbUn0tEfAnBlF5Bj284PK8BCDs9448+RNZDOQtTwUGTQC43Kvn/rEzPg54Sp3j79u88/tkRUq7er3gcMQ2J09mo+sHoH3FE8arIcV4StS23UAZ+2pZkW6xgBtHIXDqPvreKW3z+NLdMhz87+LUS8Omg7KahhQP+RI0NGAElvK8S10eP4r3OZ8iTCRpGzci5i1oll5IkPlEJut7/15tjlgn4Ek14x4i9AiI5GAFwh8kKIf9CVIYrus5mAw3xzQiIe4ypsY3kP/NjnelcNFjqvOsilv50Xu2S2WrzBQ8f8RCD0bIWU0OmxWeA5SvNPo6N3KDczE8qzXKPzTiHEeIhyhoQFAQY4tuQUe3H0R0x50+QNDU9DowXC43GVC5C0wAX0ULABrSqi2AzrcdkE0QKl5Z5jwvMCTc5/
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:02:30.3338
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 91758983-e78b-4776-fe31-08df508dab92
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF3.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR02MB138592
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 16:02:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251843
Content-Type: text/plain; charset="utf-8"

Support for zstd was introduced in 3.7.1, and was implicitly enabled in
case zstd is in the recipe specific sysroot.

This adds a PACKAGECONFIG for zstd. It is not enabled by default to
match the previous behavior.

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
 meta/recipes-support/libsoup/libsoup_3.8.1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-support/libsoup/libsoup_3.8.1.bb b/meta/recipes-s=
upport/libsoup/libsoup_3.8.1.bb
index c2af4d6632..073a76bd7c 100644
--- a/meta/recipes-support/libsoup/libsoup_3.8.1.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
@@ -28,6 +28,7 @@ PACKAGECONFIG[gssapi] =3D "-Dgssapi=3Denabled,-Dgssapi=3D=
disabled,krb5"
 PACKAGECONFIG[ntlm] =3D "-Dntlm=3Denabled,-Dntlm=3Ddisabled"
 PACKAGECONFIG[sysprof] =3D "-Dsysprof=3Denabled,-Dsysprof=3Ddisabled,syspr=
of"
 PACKAGECONFIG[tests] =3D "-Dtests=3Dtrue -Dinstalled_tests=3Dtrue,-Dtests=
=3Dfalse -Dinstalled_tests=3Dfalse"
+PACKAGECONFIG[zstd] =3D "-Dzstd=3Denabled,-Dzstd=3Ddisabled,zstd"
=20
 # Tell libsoup where the target ntlm_auth is installed
 do_write_config:append:class-target() {

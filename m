Received: from relay-p24-hz12.hornetsecurity.com (relay-p24-hz12.hornetsecurity.com [94.100.139.224])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6474.1796111217109786588
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 23:46:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@witekio.com header.s=selector1 header.b=ABZj/8aE;
 spf=permerror, err=parse error for token &{10 18 spf.hornetsecurity.com}: limit exceeded (domain: witekio.com, ip: 94.100.139.224, mailfrom: hsimeliere@witekio.com)
ARC-Authentication-Results: i=2; mx-gate117-hz12.hornetsecurity.com 1;
 spf=pass reason=mailfrom (ip=40.107.162.118, headerfrom=witekio.com)
 smtp.mailfrom=witekio.com
 smtp.helo=pa4pr04cu001.outbound.protection.outlook.com; dkim=pass
 header.d=witekio.com header.s=selector1 header.a=rsa-sha256; dmarc=pass
 header.from=witekio.com orig.disposition=pass
ARC-Message-Signature: a=rsa-sha256;
 bh=HEz4tZ7lR69mZZfj1owrA8UkYb8lZUftYa+Xp5McsqM=; c=relaxed/relaxed;
 d=hornetsecurity.com; h=from:to:date:subject:mime-version; i=2; s=hse1;
 t=1796111213;
 b=BHDE9kZUrmw7dvEBg8qLNV05pvrT3cfOzX4aD0R7BdAUjzCTYJi6paFtVxoJqcD4KAr+6938
 GETAzf1bw7Zf+3ehWAdc0LZSpAx5WgNhHgGCc4AUQq7SaSglCtojJaJy7su1HfjR48Alub+gGbc
 L448+6OjbY33uZDqz/k7hyZAF2oVl8I6lMYiNlhiJwLqlLQ+tQCwPheRkwWD76dPvcwWUPTdog2
 WIKhjokScshb5EJJcBoMkMzbRUhtS1i7hbfT1CLUX4MtnZo8LJjEecT33sXFh4xI7p6B6UCrcS0
 L29+oDpw0jlHZbhP7vOiLlsSBoYpPmOEZMb9YG+8kIWng==
ARC-Seal: a=rsa-sha256; cv=pass; d=hornetsecurity.com; i=2; s=hse1;
 t=1796111213;
 b=UDEfdUIlQMQRhi1IjXj4csSKFa/U4YoVngNm0oRezAjLT4eDcFgqYbOx5MfrFwp27Yx74dP+
 pqhp1fJT1S8i4nMazGLpJINwfKulo/dxk4VhjuqIgBnc+8ij+THAEyxOm6kEyReV6PmBlayH9mz
 42nUM6l6uD9saaETLvQ7Rp0gEHNJxz7sPeHcRfEl7gRx9SQs9sMejGUYj00eE7V608r0HcFE+kA
 ZH6gcAfB1YdTg7H6PLI0uIELvmJT3VuhU+YhcHBxD8t805EnTENdvhbfXPiVxp+3DZLZO3IfUtO
 UJ49yozI39/BtmapKcNw7fysnTRly68cURkjCSCg6CxDg==
Return-Path: <hsimeliere@witekio.com>
Received: from mail-francecentralazon11023118.outbound.protection.outlook.com ([40.107.162.118]) by mx-gate117-hz12;
 Tue, 01 Dec 2026 08:46:53 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LS8KgS1JbVt8z8dWg5sMRpqCzlUXPQPqKqGaPV9Lu8eec5JMQUrkwMez2TuWO4kLhfRcTzYVA+YHxkgGV+5GpyiSaPMJ8AsefDftzmGVhmWJMhdB6M4whyFzB1t+BCyEWUq0rSNKHv8LHSkyGM+rlo5Y8ihW60F+1GJeyGMg4L+lhwI4RWelzU3ZP/61YbKpNbr61JUCOzwnqedOZfqvzrRkLXzuCqXchV4Ekiskosj9CM3XsXlNyf6/OmFy/a9Ug2S5bNdnRx6bevOLADYXSzbJwc8Y1A945Q7xzYz0ro3EYIZzpl/DOtEd+hFe7BVR6TJbR63ComPDBdUGMtNeiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HEz4tZ7lR69mZZfj1owrA8UkYb8lZUftYa+Xp5McsqM=;
 b=zBExfk9pgkwd5FpEEOf8Us4vKcr67WwmHT1HCQSyWapq6ya8oq0MlH5EJtf4bq1a7F7BF9M3S2+iyhEQLXk3gRL+q0urSygWBIrPO5gjFaTkQlr07rNsk9MpLtx4eZiymxgpT5Kgz5XlU4tMwl9sGg5gEcZ10787uSpXVCuS57j2owOoVqps8kYbPzuVcg4yC28famkWAp31tQQOcwikjFTaHICrOfQ1ALx5l+Vy+IBM1XdFetNMl28DBBOzhhU251bqkCj4pQnzMLG64QCkzLPa0n1kXdtDzOHzGUL4cTiNAVB0OmaJLrwlnq7aPcPL7Ph6xSFYC0nMAe39qB0jAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=witekio.com; dmarc=pass action=none header.from=witekio.com;
 dkim=pass header.d=witekio.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=witekio.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HEz4tZ7lR69mZZfj1owrA8UkYb8lZUftYa+Xp5McsqM=;
 b=ABZj/8aEfa/24b6LmjNYnNNd9CDC+Im58wchhJxcSTCcALopARrl4vt2h+efZKUJrWB3/BProucLY6Yynk3qcqcC+fMdKJH9Yn+EZgTq1OmtYiZHnQ1vG0LtPv1q7puUC7fHeBK7pyZXQmzoxGhZoLUEkapxT48z1CsWQqJHV9vt21+Y4lXqXrHSK5uIF/DYs56GE/DZCt+bHysRRZq06g26J/UmDVYyrKzVU+M43bsnQIDGs9xh3cNNrR4D/rJau9xvoO4H3jGEQRolgfOhsb84y/5XrhyDqWSTIwLs+lifzFBtqrj2gnB1iWpJhROB+4xYXNomYFDFIJc9JlxAbA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=witekio.com;
Received: from MRWP192MB3504.EURP192.PROD.OUTLOOK.COM (2603:10a6:501:87::6) by
 AM9P192MB0982.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 1 Dec 2026
 07:46:45 +0000
Received: from MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
 ([fe80::e437:672a:5abc:a0f4]) by MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
 ([fe80::e437:672a:5abc:a0f4%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 07:46:45 +0000
From: hsimeliere.opensource@witekio.com
To: openembedded-core@lists.openembedded.org
Cc: "Hugo SIMELIERE (Schneider Electric)" <hsimeliere.opensource@witekio.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [wrynose][PATCH] efibootmgr: backport get_entry() fix to return entry once found
Date: Tue,  1 Dec 2026 08:46:37 +0100
Message-ID: <20261201074637.4131463-1-hsimeliere.opensource@witekio.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0492.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:3dc::15) To MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:501:87::6)
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MRWP192MB3504:EE_|AM9P192MB0982:EE_
X-MS-PublicTrafficType: Email
client-request-id: 020a589e-ae9c-4c82-8b76-b5943d6309c7
request-id: 94f7791a-4e29-48f2-405b-08df4f7f3f78
X-MS-Office365-Filtering-Correlation-Id: 94f7791a-4e29-48f2-405b-08df4f7f3f78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|10070799003|366016|23010399003|1800799024|261009223027099003|18002099003|3023799007|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: Of4jL4ecUtboF8hLhsYK/AKoEJeK+f0iIdzfbbm9wr7xvBdks4a3Geas/kYBLz+y1IoLod4r5AA+uUkRWC733cn5ftD0ekLuhbjlyHG1qy2sZh4Ax/L2hShuEonHIEC9oY04iVXnt451aB6q60ag1jK9C9m7xtzpr0VpYqRfidD9w/uTyjHQN6kONQ6qJut0/fmFBcaHxSEvwMIYSNC3tNrru/f2sMqJ1j2YmWhS9Fis+1k1PikW5qVuA8pJHAfT7DJFdMD8OlPaKaZxesUX7erPGK8EmOIRLH97MLidLHgKzjGGvGm5Rp5vjwscE79ZzezD+zj1IwodpI1oIdz4+DTVFNGMUYh7beHJfOD+B0+za+P5EOQUBQK5wdErSl9VJbp48oeLUqAYTtT/v+Uoreq9VqvXHiUyw5G5jnRpmqeRN3vYFBTTQH+2P6db5fDwLoypAHtTYKpWNqx3TG53Ancy/ondFcsV2yL/i69MWGY8IN41fniDc9fG/l3nxwTq+HyTFSHqGvuAlFSo0tZA2rnob1bNxyjsl0P9cAMbT4L7l0lF1+h4dYXZTPdlrgCju4MHzh/im0HU4+WMBLHOpYl4FYr8+Ktay1eGEvmSa8JoDsLgtu+8LRXHwJDavSs8XzjxCW87B1khX3g2TBXp3DsQxaY27gZFxn1BzA/MByA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(366016)(23010399003)(1800799024)(261009223027099003)(18002099003)(3023799007)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tEVWdhfoZsbWmNt7h6+FSyD7h8NcqgGC1GCrOmZKsj8BtK2RVfTPOr07bfjM?=
 =?us-ascii?Q?yvClpcIfTnjMdWVy4q9GZ+ZVDyDwRybE0IYce+f5/1JjxroSjDAQO7lypYg2?=
 =?us-ascii?Q?czp6uzN1ERvhNeTt7OPceZFIrzbOgi0s4UFUa4M9lzejlZW6/k6BWhujVLN/?=
 =?us-ascii?Q?Cb/Tj4YKJkb/eDYJaP7rOKosIauKeS7q8PE/DWmvnuDU8u+G2kitqJC2uVvL?=
 =?us-ascii?Q?ymTaGvdnXINh/qSe1H6lsXgJUGortYRRq1euehX/iVFw1RX3OhMZCx0hwcri?=
 =?us-ascii?Q?WcvdOXjPYCxFRundsyHhA28vcTcdi3f6LYBGN93Qt+y90yuuPT9qsiOx7J3L?=
 =?us-ascii?Q?xNPTQ+ZzolEyd3KKG16jQA5hwpzLRIS+GcpyOzqG9/UBwikH1m6VckSMA18q?=
 =?us-ascii?Q?+ZUfrYdc9az9kERG0RtyHKExs0j/DnAjIedQlXoGdgdCsBx6o5XXB2BLBi5u?=
 =?us-ascii?Q?M8wQSsegIVSg5LLJS31BPnaXHkyKmFFYh5qjVWtFzQhhf7ycysxWFhNSLFVO?=
 =?us-ascii?Q?ewKKNXmoPNRgHPcB7L3xS46sM/GJk5jhR9tJbziDZDeJ2wAkbu8tHjS9V+Ce?=
 =?us-ascii?Q?HagOMv5Ye6VWNSpmQ8ndQitNAH2lq0UptnZm/d7GkRUFFcz+9wn9r96YDr/h?=
 =?us-ascii?Q?/LeNkfWceWspSFv6FHnWwgvJPVXOVlaWoTuyJZh3rN4cK4CVkilcA0P4atvy?=
 =?us-ascii?Q?Lp6JRiT44hRS2JZkQcMLbKPECEYWYjFgSD3jYspgyIhA2HZ8wjUi6eNKNAqz?=
 =?us-ascii?Q?Niro0JtCEd1sBSBtv7mrXF0y7s8/gXXV620h6wfstaKEidUG19U6e4a4WFIq?=
 =?us-ascii?Q?Gqcn37lGP8BbysSSxR9yhPml+j19S/VXgBmugX7TtzxiE4LOS9t9UcbMfSfT?=
 =?us-ascii?Q?9aG1afzrGDsOOvk/EeZvrDHIMBo/WYz7ceAbiFypLT7C6PrBhftMAVZqgQ7U?=
 =?us-ascii?Q?hsGbSDQJTz9WD5o23nN41HPwGf/+WnYL5mIBoW+G141w2M7ApsNryFOnj8jk?=
 =?us-ascii?Q?O5M6pOajqLz7d7lKhpweHfAXJAtc9jCK/qCmZw4SHwVpzz/L5tuu/8XupMr1?=
 =?us-ascii?Q?tVIzMQCDmDmT1o4fiuMoL2cUwmmSCXa5FM+BIbkMuXXDQhKyTMLU1SOgd/0W?=
 =?us-ascii?Q?Pp0MqvufX08PYS8sPwn7Qw3of8qIdIX6PqxE972OT9MdO9w8OGw5EQO+USWk?=
 =?us-ascii?Q?jshNoVKbKOXTmOTo84Xz+bfg0hIwUhuR/FMJ1NTZIqIbQtPBCyI8bbg7fJeR?=
 =?us-ascii?Q?AyuxvdTIEoSZujwAT544mj/qB4V/dvgq4KRyUYszijbOxJPbTwtOsMqp3ToI?=
 =?us-ascii?Q?0JFglxNVF+7C9uxX9Gpkcqwapej0R2ma2zFVcB/V4gr0SBxbTyB3Z0aOk4/I?=
 =?us-ascii?Q?vKCSzjCZnIlTYNhrMw0KQWkOlMS++SXTaf9J040BvWE7UlZOtc1IPiR6FJEd?=
 =?us-ascii?Q?vRY2ydIESa3ewIvPZg93K/PXLvfG+FPHf847BjFTQOAxo7kizbbrEngx42bz?=
 =?us-ascii?Q?/TkGcb+8qVN+R32M7xS8lMWuGoBK4ysLyU82Jrp8C9221DS1rmompBwXG4nx?=
 =?us-ascii?Q?4tF/WhDBrIMXs/IrM0Sn53ngQZhmSVwLjAIB79ndTAsjxfBBrAS9cjezZrwV?=
 =?us-ascii?Q?p990iHTx3KG8mMQhdOFO43J0Tg8tEBH2bptziwTguotQrtL8wSDIbaSMwRtP?=
 =?us-ascii?Q?pijAwv9SLCSOfGNAVmW4ySn5DdXP6sIEtJIBTUlO4a7gmHIAeLohxPa0cNpj?=
 =?us-ascii?Q?Xy4lY7jc8SY0+9+N5ykfI6xaPCAXWRJbPAbuYh/CSOPXubjCq1mv1cunxUvJ?=
X-MS-Exchange-AntiSpam-MessageData-1: D2QUcSShGYo4cQ==
X-Exchange-RoutingPolicyChecked: W1uMELxsDq0ynV8wbBf9n7EYv5jeoiaVZCzosEKeFa8QxbRDxewGco39rBdFU+kVZPZfipL5+LnV6JYc/a9+UyQ9mun0stp5ws0lEKYLKw5/RCDajR6c4n02mFjLYpYBTeV2+VAZnySgUwo08UlaLgD8JmsB6tN2XkDR7MGTIn2ENPhZJtE9h8ArhxyGlAVNab0kddU/457fTXRIQkaNG1DtJkcU9ahYqvTSDyh3zc0WtxFt32Ll+brvz9RKoqnhmWQoV74DckU6g1PorCp0AUQvJ2BLJZ2TNU2Ol3E/W4RAovm2CMji5YAtFUmj2JOqvdN760cn2E0BxNdsbfWe5g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: bVQrDrCH85A+9bNHlhVJpy6kALduOjFFz2pDvjnce5ZxJy2wrBkMU2nu8LLCbKVAGbp6CgXj4CsBfnSkNVcCsZFe0nfSJ4uRGIb2MvAHcVs45Qa0S776fTiCk7unFn6bGehb7Cs3CoRDDd0/XI03uMOdtrAhDmqBEnEsQQ7LUsy+LxvF1AQSEwEuyqGzFNTgI274fy8O9/p6hIOsSfY11C1Pba6Gk6JZm1HBF9oZKQsI5UMIp0t12KgpTSO/ySWhm5bxHqvVnXberwaQspZhslWZUTKcvN3WoqpLF3oUz9GniqgjD/xQjtctSurqYu6VaBP1OU6grGJh1n0w5fFY8slf865KzYZqRWTv5rOc9hDIOWUzuy07Y1kKrHk4QGAGJwrckXf4RmIzaya6RTT1VbyBtcvhD4B4MRJ9sQQWU6CTDA9Ea/zxm2YU7TqDt5Q1CuADh+VM2Vcn3W9LLdgRw1/BpO6+IRlq4p3/HDgbWlV3xLUTtxnguOaXxM28C3yIHt4rOvhpIdW+Nv5PoqmcDvi+FpeuYZAzYHFLnT9Ilv63H2bmFx51f1kRAMpuXja7K1iAJ36ntklVP8Z9HKvR2gJbCt02gLcXyo2LQIAHaXlNhspF4Rm7aj5o3GPtnqPY
X-OriginatorOrg: witekio.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94f7791a-4e29-48f2-405b-08df4f7f3f78
X-MS-Exchange-CrossTenant-AuthSource: MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:46:45.5541
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 317e086a-301a-49af-9ea4-48a1c458b903
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IOED4NEcT87wKS2xmGu5jI9/jO15bqgGqzP7Eq810rrb8E0Wv1MhfzcdBwQR9yC/zh1K3qdWr3qLMZGjkZHtxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P192MB0982
X-cloud-security-sender: hsimeliere@witekio.com
X-cloud-security-recipient: openembedded-core@lists.openembedded.org
X-cloud-security-crypt: load encryption module
X-cloud-security-Mailarchiv: E-Mail archived for: hsimeliere.opensource@witekio.com
X-cloud-security-Mailarchivtype: outbound
X-cloud-security-Virusscan: CLEAN
X-cloud-security-disclaimer: This E-Mail was scanned by E-Mailservice on mx-gate117-hz12 with 4jdtJ92XKQz4cNN7
X-cloud-security-connect: mail-francecentralazon11023118.outbound.protection.outlook.com[40.107.162.118], TLS=1, IP=40.107.162.118
X-cloud-security-Digest: 737b1516c413538ea9756af3f7a3888d
X-cloud-security: scantime:1.137
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 07:46:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251694
Content-Type: text/plain; charset="utf-8"

From: "Hugo SIMELIERE (Schneider Electric)" <hsimeliere.opensource@witekio.com>

get_entry() does not stop when the requested entry is found and keeps
iterating over the list, overwriting the result. It only returns a
valid entry when the requested one is the last of the list.

As a consequence, every command relying on it fails for the other
entries, e.g. activating or deactivating a boot entry:

  $ efibootmgr -A -b 0005
  efibootmgr: Boot entry 5 not found
  Could not set active state for Boot0005: No such file or directory

The fix was merged upstream in 2022 but is not part of any release yet,
so backport it.

Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 240b76752421983ef0c07c1becad4a3217b019a6)
Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
---
 .../efibootmgr/0001-Update-efibootmgr.c.patch | 31 +++++++++++++++++++
 meta/recipes-bsp/efibootmgr/efibootmgr_18.bb  |  4 ++-
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch

diff --git a/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch b/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch
new file mode 100644
index 0000000000..6727498dd8
--- /dev/null
+++ b/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch
@@ -0,0 +1,31 @@
+From 6e85adb6ac0dbab5e1aefe8e262c8260f60b2cd3 Mon Sep 17 00:00:00 2001
+From: kmicki <1463619+kmicki@users.noreply.github.com>
+Date: Tue, 15 Nov 2022 14:37:25 +0100
+Subject: [PATCH] Update efibootmgr.c
+
+get_entry: return entry if it was found before reaching the end of the list
+
+Upstream-Status: Backport [https://github.com/rhboot/efibootmgr/commit/3eac27c5fccf93d2d6e634d6fe2a76d06708ec6e]
+
+Signed-off-by: kmicki <1463619+kmicki@users.noreply.github.com>
+(cherry picked from commit 3eac27c5fccf93d2d6e634d6fe2a76d06708ec6e)
+Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
+---
+ src/efibootmgr.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/efibootmgr.c b/src/efibootmgr.c
+index b980bcd..4b15d6d 100644
+--- a/src/efibootmgr.c
++++ b/src/efibootmgr.c
+@@ -1192,6 +1192,7 @@ get_entry(list_t *entries, uint16_t num)
+ 			entry = NULL;
+ 			continue;
+ 		}
++		return entry;
+ 	}
+ 
+ 	return entry;
+-- 
+2.56.1
+
diff --git a/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb b/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
index 6f4178216b..906579c6c7 100644
--- a/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
+++ b/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
@@ -10,7 +10,9 @@ DEPENDS = "efivar popt"
 
 COMPATIBLE_HOST = "(i.86|x86_64|arm|aarch64).*-linux"
 
-SRC_URI = "git://github.com/rhinstaller/efibootmgr.git;protocol=https;branch=main"
+SRC_URI = "git://github.com/rhinstaller/efibootmgr.git;protocol=https;branch=main \
+           file://0001-Update-efibootmgr.c.patch \
+           "
 SRCREV = "c3f9f0534e32158f62c43564036878b93b9e0fd6"
 
 inherit pkgconfig
-- 
2.56.1


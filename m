Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13986.1798632241049919785
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 04:04:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=LBlSSoVM;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=78243641f9=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU7bBI13298301
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 12:04:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=/kW6l9f8y
	6j7ZV0FD0T0LNm/JS/+8sBQD5VNsXZyzoU=; b=LBlSSoVMqQaN5VuHqmcbVvar7
	bDipNrCyZnX8Vp6fq+tvRT6hYDyL89aW2hDIL0KSPsxL4/tA9gH+qoFAiJ5NDyxC
	OekiP2D8mEGJyeQxo6mGU5owFnEFiHBB/10c/T1MyJp8cBXbby6TtnSa+eAAoDqA
	DLayYovaO+7k1r/B811r+AtQyyS5KyD460Ium/hhyaa8oXP3xHs0+FfWNwkeTLvd
	AANDGaztRuEzOPgfgsdxxVhOc1mQJbmKS/YKm0sR9oqrwIJTaE+YhD8WDcrP13hg
	rA/JONPAqKJYi9sKHbnjAnBjZI2cc7QxfpaK5haquUCGnkIC3piQ4cssQGHew==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023122.outbound.protection.outlook.com [40.93.196.122])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jv54m9jn7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 12:03:59 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ho5yUUp6Ii6U0pHhWVkTLtyybrGU62W3uFPEExTMrBNCTqIRhXMF5+KNoEXPjTbT+5d1o4jTj02Jut51oQmEPm823YZlTcM0XJwTSvDTtD7MPkkRTnkGIIgrouINbAIrPR1yR6k5Oz3/BtWnEW8h/wU9xZcAJg3CnhwuEGzG2IRxhltU3bkhLcPntIGPRZmVHDeOvXcdf8aUG1TonCGr/HHfoSu8o2wUf/E21fAbTEkdkyR6d7CX/fTssUPllqkivXS19NX5yJXJ4nnDqil2YMFmrB0zuw4i7UYovsOBQTj7uxsA5ehltP08DqcAqV025K86HFZWQRLpu0ZsoFjsdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/kW6l9f8y6j7ZV0FD0T0LNm/JS/+8sBQD5VNsXZyzoU=;
 b=FMBaQluc0eZ5iBteU/y5wxZsKpeqKiSDT/T6dH0eysgKQTjMVmptn+4ALaeTfL8hswJpvrb8fRaPRXWgn5YHMtip4Elk5a6ZKDLriNYe/oa+X2OxbTfxX5iAWrDBygl6SZ7r53IM74HKIjU3ckfLvD0YlHZYRBMnGdhu4ACMONeFvry11FAiQSFwDPb3KlEZc1IK72nzpudTfypfrTb4SRPfMsYdb5tAYsnjcPsTy1ZL5Q8krTVN4XjcjG4r5ShXO6MmzMRYfyk6KviD/O1684vBh5Z1v4gpf/6AhwhMKvPutU7EOgs5cw96/MwdZZx+Sxb5l1/Ww24D2Qz4PnyYsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by IA1PR11MB7367.namprd11.prod.outlook.com
 (2603:10b6:208:421::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 12:03:53 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%7]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 12:03:53 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Sundeep.Kokkonda@windriver.com
Subject: [PATCH] binutils-cross-canadian: package gprofng separately
Date: Wed, 30 Dec 2026 04:03:29 -0800
Message-ID: <20261230120329.2387389-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR05CA0151.namprd05.prod.outlook.com
 (2603:10b6:a03:339::6) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|IA1PR11MB7367:EE_
X-MS-Office365-Filtering-Correlation-Id: db5ee6ca-d566-461e-46d1-08df666cf957
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|261223233116899003|23010399003|1800799024|366016|11063799006|56012099006|6133799003|3023799007|18002099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261102130727099003|261102123227099003|261009223027099003|38350700014|261021121427099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: FTNGKOwxKMx1PE+e7fvAK59X+2DTrDDJ31k21Ov2GqPqFAhE5K6pcL4vXYVjT4zx3C3j7ImMzjIn9TOGUfYy6H0pk2lgQ2IHuiV1IvkQAxRIbYiG+5q7BP+O0RknITLqAoP3qtzx9WEWyIquI6gbvEcGqpy1+2equgLXO2LAGInmNdkZbvznA5Ybh69JgaR7z7smAzBS46153ONoushRnyfmflDOeiwj4nUZYIoEhUWbOwhdwXL64pZQPJeazo1M6kJ3ocDzCE4TUC5YS8etKaCj41KT1VDkCX8Fn1IRJc00zc85T4w7C0IghbVknZAKi5w35uGnFT8+zAoYIcmutok2QfND9bMzw3ZkweH0xKMn58YCBFhkYgQGYa6Fk6GyX0c/OCeg4Cjea+YGCYTtzFe8fplpZS1wlGIhEIvHW3SWSqiBBgvrvadywL4U6X98EeKjN74u+nEvSrou4FnZQqq/I2d3QUvtIJv3j1ExU0sSQIuT8s0ZJ5c3z+f0RTyVBFnYr+uog+VlM8TMoMG4Y1UP9fnZtfA7fEnVmC1QfV1MP4/LN2NgMmgWTKn6UFNS3eLeHSiVnRw/Ku77B1Ya2eBx3S9/hJAqAHCjaAonjaUtRyCUab/+uvTxgN8NduAoDndkLnaJeGqcm/bQUKq3gq4h/9UjQVApM9hdXzCkmUk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(261223233116899003)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261102130727099003)(261102123227099003)(261009223027099003)(38350700014)(261021121427099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/PtO+SKx3Z7+03FrWMHKRB+F/ba7ZoISCRr2ATFzHu7ZK8xiOlEmBY+J3gBZ?=
 =?us-ascii?Q?1DbhHSIzGdfg6XewbO27V+xHD31KWTXrxfyZDKzt0ElMD7V9cekjWGEsksh0?=
 =?us-ascii?Q?m2CmK23oTzpK88uiYW0YsCBZrXbn+OWUoLTyEl4Dp8NLvHFlsxXsUGDwO2Uu?=
 =?us-ascii?Q?ViAZCeonKEUVsa7WfeCnU1UQFXw6Qfda3EOEONFoX08c4YxkVb3zSSmP5jmK?=
 =?us-ascii?Q?s+KBA8PQh8KecxWAfoMpx9p+6rTKmllNG20iwEMW+LhdhxwuqYoQoP6p4OXF?=
 =?us-ascii?Q?hRFMo+TOvYfE8RPA15/WAOaavtpCxVGGKduJBp2YQo1s07LhERHgxmkyMuDv?=
 =?us-ascii?Q?Oop2N9AKPaJv9/7DfAbQ1nOPKh+aNnif18oNKpFHMEqAglbeh/R5CIextYQB?=
 =?us-ascii?Q?JCipdVe8VkUddI4wf9fnbUQpMaOoA72E72oPCyp9pQmYdfH7MGKL3KWmG+c3?=
 =?us-ascii?Q?Ll+7m1G7bWi+7VzfXIUkMY7xsgfXxnXzecKTw1r4XU70wvBwdV6lRpikWlaB?=
 =?us-ascii?Q?Ln66u4jncSncD55CQQy000G/IbtatH7QSJOGf+emFIuPxnpUt4o31t/mrP9E?=
 =?us-ascii?Q?Z8Hrp4XGK2gIhiFi8zyZk6Ar7OHlayggFVN0qC/VIsls4rR8xFuvZfFT3zfl?=
 =?us-ascii?Q?YsAcGWyYfTRTwPzxyrJd6c1895nLEma5M4LHS5xv2ELZVErdak8/5AVFQfT/?=
 =?us-ascii?Q?AJHSqI3KjDEsOjKqYVyhvk9u/0bfcHEFtVHETXj5ZyNx1v0OlMt24P/yHt8r?=
 =?us-ascii?Q?oSBGXoUiHRG6zdMNHItTyCW8qCeL5ZzKnaLDLn8BAfVYGnnnuL/Bn6ZACmWE?=
 =?us-ascii?Q?+wtRealVVE23jJlC84YzcGyMV23UIDfbKQ9FknS+ZbSEY7iLeCw3kFyXBedf?=
 =?us-ascii?Q?BPnG0dJYCQbVfxz2NDcDMuKWQEwJZVzimTntqhzB/7q2c408xh91fQXAdiId?=
 =?us-ascii?Q?XzdMfwMDq0dIx9KtFCw++hZs0X+bIT3l7Ex14qVnKkAZpOy5oLRBIyzIaGxd?=
 =?us-ascii?Q?k92ydgo/vIACxn6ZzM9NHl2TRp+0idBc68NUbD3C99kNHd8gkP94iaI5bubA?=
 =?us-ascii?Q?8KS/YXAjfUkW5RVXBrpIejYFBay8MTdLs6CZDfL+pt//5L46kKKMmdEcw0FY?=
 =?us-ascii?Q?4EOgalKundQIj+PUfWJe+0Qxt6zG6Zn79KUfErjqURYgil877/0RWk2B9lMy?=
 =?us-ascii?Q?wRYKA8XsnavkA1f54lr3+naHjNSy0rKKYpbdOk/PciowboczH+XgfFtahKgG?=
 =?us-ascii?Q?fTel6qdVVZwlFzHsvHNexpC/qnHOawXZJV+Ajza/VKMaLmFzizfFPmcW/Lta?=
 =?us-ascii?Q?XF84V+PWWtyU80fICV2HTgiYKFRisPODlSJizWCSxIDL1h7H2/1i5fyjqpj6?=
 =?us-ascii?Q?ad9sTLItZqRaLM0ZeyuQxjz9YfvP/6W8/eDHefF6QDiWFUk5VvQkn62TEqut?=
 =?us-ascii?Q?dwzMaWx6eEZS5e41ol2rNGm4qb+9csAreceXeLZUyYZ5cWIK4s6QEGQVPZ77?=
 =?us-ascii?Q?o2YjZYZPa4AwdFsM3d1E7Pjnvk9/mfF8gZ53mJh1EKFRYHMpluHDuJ7rITdO?=
 =?us-ascii?Q?P3r0lMBIuI229xCQ6Xyl7E/JivabSabUB24gisePmHSkJdjHqnH+KiL1obqi?=
 =?us-ascii?Q?e2x30jYSNMuySo2H6ilq12AK0JcVc5f3joAwQY8f6v1Ub6YjL/M94RR/sL6i?=
 =?us-ascii?Q?2tAd1utu39zLOu41XvJVUFznGjp0fyfRPe0aWLNSOfZQ+32ul4FucWLP+9cQ?=
 =?us-ascii?Q?lR2X6syADEUqNzgKhm5PEKf4JjkMEX4=3D?=
X-Exchange-RoutingPolicyChecked: SSdYh8UqM0RIMg3cGfRh/oYCAAUXNHJ7nAK+069nrHRe1Y7ARU57fd5IXaTY5IyApRpZhATTiMO6Rtd/dCY8ryjyYk8aeDqao+QbtGqupORjhgo1iXqtnDQBWSvak+J7scIw1aRLWOUzQiz1ChKRDzZ+fEk4M3EbTu6Up3wd1ylLuJrWey03LWdzBiX0QySghv0E98tqjbCOu7K5BUurhLnHDUeTTFBgjkxm50ZtqzhVoTi0zb7Jx0R3Bik6RJRPkK2Lcd/PLl0Nqrr5uoR1N1l7BK836hbscc0L9WIWZDqsxS0MJV64mcdrDKFoM3KUUlc/CwpIMB5cVxO4/mdPLQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db5ee6ca-d566-461e-46d1-08df666cf957
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 12:03:53.6308
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sNZfT79S+9xmsLx5hKy2nxTI8q7dp3CKOh3GWXV4vQlRnjzb0JtAeIlpZ1Qth7XHPtSjuQm941pVvvMAf9GiDimvbN0DAIFGpiussRP07Pk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7367
X-Authority-Analysis: v=2.4 cv=ebGo7LEH c=1 sm=1 tr=0 ts=6b34f32f cx=c_pps
 a=+8ozu11IBk2Dcx/W9SapsQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=Q4-j1AaZAAAA:8
 a=t7CeM3EgAAAA:8 a=W2wYPlqFBXXlvj-4jjoA:9 a=9H3Qd4_ONW2Ztcrla5EB:22
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: Qt-3k8hVBw42t0K1rSy7VoN8Taeq0oX9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0NSBTYWx0ZWRfX+G5UBqreRzHr
 eSu4eyQFqtrbJRtaVv3rAOyoiueA959Iklip7DAFKYLDpdhmXJkHFdPb2lwdtRYPNBXlUgOq0gA
 QThsvYXeJCXi84Rdy05B4FTieflCSvc1759IgmcFDR6Utt+Rs9ox
X-Proofpoint-GUID: Qt-3k8hVBw42t0K1rSy7VoN8Taeq0oX9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0NSBTYWx0ZWRfXyKufklrpvmM0
 8QBMPI5ORMh9LEpLUriC8TdIa64taeX5rngoRQ2MeK/c+kaMBu435A2CwQjWKtQpW7mjIZ1zOJF
 rcyfYumk7DzgoAMAgkYNMg86tf+uqxB94L3BuxRBF2oL9E5X93LzKYv9bvGV8YKmE2MY05GaIgR
 qQ/fzZuIvixmgXL9+vT1sYuugbW+bg+ZOejHG7OAz9T5OYe0KSvC8Mjs76leSgNxFDBVbQn0cpj
 hK1adJ9Og/iXuckVFGkFUYefhism9egWNFVyM51p6mqZi4MXx5d2TrLSM3mOtrX2ZpjtjFm2UaE
 6z8MQ8PckWpwqmcg00GMUbKBPSCMhDuuXlbZeb5lGRiCrAI2rpV3NsV//KZ1qQ9O6vQfNb/H7m4
 HtsfVtrGLkW9w8y07JYwgMW74vtzeyLRWJQJq457nnKBbAjIKewSRebKDgLaOg0agFEIeXNMMiy
 kI+sV8ERBGXpcjDsXjA==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12010
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 spamscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300045
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 12:04:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253852
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

Split the gprofng tools and their collector libraries
(${libdir}/gprofng/libgp-*.so)into a separate ${PN}-gprofng
package so they are not pulled into the SDK by default.
Add the package explicitly when it is needed, e.g.:

  TOOLCHAIN_HOST_TASK:append = " binutils-cross-canadian-<arch>-gprofng"

Stop removing ${sysconfdir}/gprofng.rc and ship it in ${PN}-gprofng, as
the gprofng tools read their default settings and library search paths
from it.

gprofng-display-html is a perl script and needs the bignum, bigint and
Math::BigInt perl modules at runtime, so add the matching nativesdk perl
modules to RDEPENDS:${PN}-gprofng.

gprofng does not yet locate its files in a relocated SDK. After
sourcing the SDK environment script, set:

  export GPROFNG_SYSCONFDIR=$OECORE_NATIVE_SYSROOT/etc
  export GPROFNG_PRELOAD_LIBDIRS=$OECORE_NATIVE_SYSROOT/usr/lib/<target-sys>/gprofng

where <target-sys> is e.g. x86_64-poky-linux.

Discussion link:
https://lists.openembedded.org/g/openembedded-core/topic/115512852?msg=234347#msg234347

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 .../binutils/binutils-cross-canadian.inc           | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-devtools/binutils/binutils-cross-canadian.inc b/meta/recipes-devtools/binutils/binutils-cross-canadian.inc
index d28dcaf402..57813d4d41 100644
--- a/meta/recipes-devtools/binutils/binutils-cross-canadian.inc
+++ b/meta/recipes-devtools/binutils/binutils-cross-canadian.inc
@@ -29,10 +29,20 @@ do_install () {
 	rm -f ${D}${libdir}/libiberty*
 	rm -f ${D}${libdir}/libopcodes*
 	rm -f ${D}${includedir}/*.h
-	rm -f ${D}${sysconfdir}/gprofng.rc
-	rmdir ${D}${sysconfdir} || :
 
 	cross_canadian_bindirlinks
 }
 
+PACKAGE_BEFORE_PN += "${PN}-gprofng"
+FILES:${PN}-gprofng = "\
+    ${exec_prefix}/bin/${TARGET_ARCH}*/${TARGET_ARCH}*-gprofng* \
+    ${exec_prefix}/bin/${TARGET_ARCH}*/${TARGET_ARCH}*-gp-* \
+    ${libdir}/gprofng/libgp-*.so \
+    ${sysconfdir}/gprofng.rc \
+    "
+
+RDEPENDS:${PN}-gprofng += "nativesdk-perl-module-bignum \
+                           nativesdk-perl-module-bigint \
+                           nativesdk-perl-module-math-bigint"
+
 BBCLASSEXTEND = ""
-- 
2.49.0


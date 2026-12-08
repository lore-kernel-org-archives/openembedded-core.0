Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10237.1796729175774020096
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:16 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=m8JB53It;
 spf=pass (domain: est.tech, ip: 52.101.83.46, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jC3Uw4kWryxcrfC2fwSMhgOtPHzhdSEUyR8gd//IOTRJkkp4+G2q6BvdiIfNLE1TrF97/CNttGEBQmkwsN4s3Gu6m8IebFw2vXxgEZMGEj+8kg2yr/Ax8iXV5ikxQzo4F4G3eHvIszsw3A8iAeSPw0BecxdceUnuGdq+2PYidc+pc9Dc4Qiht+TY5J4XGUUHCkDx6eD/jo/ErHJsayTEGvHZVPcytSRX9qt+t9wSk84hsL0JO26FvgJxA2H5b5ayuFxbzZWE/WfBr7yvX1AAy7XvHc01Ju11ytFZ/hCGFhA7xjCgJ8Dn/OtRpTZo3NOOtUJgsws2fNFPIICiqqu7CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OJI3pREqBNqlj5KzAnmBCA33++sWSLZFi86hAKrphnE=;
 b=HO30BUbLCLcGbA9wNTHvXqyWEpJC0Yeur+2HT7RDPADNeuzXyrThQEnNcmjsLLn77TagjQcjjaF7Mvw0rUPMzVxlerzgmaNKXK78mVBHcSImt2l8vDjD8pQtEYi+cHMQsW0CDopiyd6gl+UO4Z3uwoU5H+xYT74+e7EwugoTpp+B4tpgbE2pLrPuksiO5m7tvYeRrr6gGCudI+D3CIwPdy9q2ChrSghz8DcXL7u0DweNX0Qvbi5mPf0WU9+vnFUwxZPkR1KfP468h5fpMfSqnrJADDzUIz/+Ak3DKPt7rB98L5MfSM6WYmCVGrnQSB/0Ac9qa9yq9nzWXY/ygfvS6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OJI3pREqBNqlj5KzAnmBCA33++sWSLZFi86hAKrphnE=;
 b=m8JB53It7SCWrUqS7JbcKAadmVVy/VUz6/kH/BgNdWpWHO1+luwBEEgIVV/IiS/XEhfc8QXIg/75Belk9Y2JFUHlfM2U5plW7OIn2gr3AY1cPxKSFouHp21w/25euqrPOrX89JQ3S8004ngP9aSP2tgJt42TgV4hYPMbVh4K7tCTnKsbBNc5NJHUdbqV+Uld5TE/LUhE0atcHTgufm6stBy0uAjU8whve4gOISdVe1Hdmc2aoh6kfyzVOAgX/m0n9lrhwPfY2eQPnr7GKkTi2FRNHn7sW/zZpeTOsoQgenJWjMsujm0faP+sGs38ITIavZJMQZGs+P3Eg2PBeXEypg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB4P189MB2488.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:11 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:11 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 04/30] python3-xmltodict: upgrade 1.0.4 -> 1.1.0
Date: Tue,  8 Dec 2026 12:25:34 +0100
Message-ID: <20261208112600.18869-5-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU6P191CA0027.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53f::27) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB4P189MB2488:EE_
X-MS-PublicTrafficType: Email
client-request-id: f2702efa-bcc1-48fd-8093-6661887e2aa2
request-id: 2a60a611-e283-42b3-43e5-08df551e0fa4
X-MS-Office365-Filtering-Correlation-Id: 2a60a611-e283-42b3-43e5-08df551e0fa4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: H/ipUSEPzAufae7fA+Cx1SwtfG0WiAcB4MgA3tsK0jA+YUNOU/bJpm4ylOqAqbgs07bVysXEbAAa5o70qqSoZVe/iXKefd9FZMMUIPiKcWGrVo+PcG9tImOjmP1cw0wYEhoLiz708kSJSQM7FHWNG6Rp8zz0PPPpsw/9s4SBOQy1Prmq9oCEAG+huOQ51nb6mC0D/WOfoPQHrwHXqt9jqtOh7GyuVUNwaWMeBmUJJMbKtQM8KhyXF9rqoG+TTbcbcQsoOBP+IL/KqzUwAzvo+VVAWGDmdVUDMqYm4ijXIPzBxH02kPOOu6iHFHMI5RuqjetWl8qLXGzxLIBn1bJdjp4Mpe61h7qX2qWW9kfX7Y8bPnWXILT0bjXSYIW4hlzyKvosCz5cgckNv7WealnBYVLRpI0LLSv43XoKL9DZPrqb9wQ9k5U6cDt/H0PcrdLt6LDKcEMmw8xFMsRHoV8S8YiVOgd1YbND4h4i6lkXpOoPqDfZZ1dYJTa+DJ4dFUVkaCVzfX+tZKV39w+FLUCQ78sAraphJuuq7nGUx2YG/5ChCEXqwr5/Tj4+Wpy6zYFDKe/YIrJZRawb4spcc3d3vv4X5l0GY24i7pxcOh4GXzeQQjgJQxMDS7k7JXT8yM/etZnG023tpvUnP5bsNSOOg7g+0MwHQFLs8pd3MU5wOQ4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KA0gC37pLST/6YWHVxKcOgh20S8EnMssS7RxhqKSOGsGXD/MyZ8gNSUA2Iu+?=
 =?us-ascii?Q?InmI8HDGxYxKDto/TDQ98y8mkI4D25wrbmEBnjpL096GktkSMBYf1xTVVI7l?=
 =?us-ascii?Q?PMtNz4SrGv6fX/zAXgiL0kKmX4qSea1ebTLYQb5NCArq2u4isJm4MU8Go9hA?=
 =?us-ascii?Q?orrA/2Pd6RlesUvd9cFJgmEg8CQ81YXVsevPgzXwATySZJRs1aHjq6s2jAk2?=
 =?us-ascii?Q?Ln2l1iLcdapEFNkNhhsd9VQ+rLa9uXUPQWF8l29GwBaQytRQryBarHo52WZl?=
 =?us-ascii?Q?amkJfmbJ/Pg4pqrmZecaBipRssB09f6F1Wer7xYTWGQ7wJHQ1W/XPiOxQqB3?=
 =?us-ascii?Q?Id6poQexlk5qLBNsV9DHpDBiAUOHWIepBlN+zMWOQw2dyNvo4pgYETcmDolr?=
 =?us-ascii?Q?0YI+MmijJkN8VToo5NyYQyRmfNlgRVCXnHfFERgFkfNa/xVUhcLiG3190s0Q?=
 =?us-ascii?Q?czqhDzmk7dO5TnbTM6CHYt5F0gx4uT8waeFloUbQFnw6vbNU8s7o/9PHEFz3?=
 =?us-ascii?Q?PlNShs062uhmDnd+O89lInkagugplM8NaAGjMo9G2n49DywHQdZztvA9Su+0?=
 =?us-ascii?Q?8Wyw2G9kz5eLi3hN25ckiXqdWtbp0le/vduOkduV+tfIDYKd1NkB8pcWbc+0?=
 =?us-ascii?Q?826THUqC1akU1kpCDHf8y8KMiexv06oYyvHA3PYTU1ffKfnSuvVgHi6JmTzD?=
 =?us-ascii?Q?+Keyrn6QXl1N+MORfcofjg/vOxdDYceuPEJHlNBZdvLCKdpFpXzA5xzEA1aD?=
 =?us-ascii?Q?uyQ+qfDaScqVnAJ1/09Ie5NdoxTuuhV0P/Y/5ZdznYK41LlW36X1AxHmKWk8?=
 =?us-ascii?Q?12GHUOHA75Nw6Wp0jsVM4N4fsS9thXR0xItIlYNeGzHAs0ID7eTBi5QFZmBl?=
 =?us-ascii?Q?QSufa7y2/UD3dbwXsUgGIDl+t5IsoyH4fkWDG/Y5IFlxhj720LHGlohbGRiS?=
 =?us-ascii?Q?ATEZ3uJyekuAqoIvDbF7gXPp3rd/M+nVV8QYy5S9Uzg9Uw+/TOk9riBlADnV?=
 =?us-ascii?Q?6dQaDmtet9zB3jzqstwjwj8zOCR9ekQvD9stDEE4485LMp8VL2xs/DmLGf/5?=
 =?us-ascii?Q?76j5sMpr2VfSGIwTX0n1VVVUD4til4rYKvBzlsLWuNgOwUMqaEN//vnr6g8Q?=
 =?us-ascii?Q?ZHhjQK/Xfk4ygtBOjQOJsRRnKXVhWaM9nrQlbE/Uud9C0lnC0dJm1JPWD89P?=
 =?us-ascii?Q?lVOcSXLCPmVmojaq2zqjUXfLzWf1mlqGE3ASHrwZ2HBe8uXi5VEyn91OfDvA?=
 =?us-ascii?Q?nlrK3ttuVxW541eA7Qvbcw7bWDuVjFx9bMxux0woZ7wh4AylBrN5wlGEERbX?=
 =?us-ascii?Q?QiCe4bbhjxgmzOBCx1RZVd67bilYas/7PefCXNPUBkO/Jm2ZLCcYZRxdd7NF?=
 =?us-ascii?Q?8XyLq61sydjVANqIY+XqeXQ9HjUkvBQwhii53fyPSyvf9jbdt0naX9Qy+bMa?=
 =?us-ascii?Q?fllkWoIjLtpFF4tEXDrBT6te5Ht8swAsID5ZhCuqIiUbQ744BMQYYyuWK6cC?=
 =?us-ascii?Q?8NUkVIsqgOjOgXfUSq7VoV4zsvvLlRvBPKLrAa5D5ZgYcHYU/PN3Iju3LXjs?=
 =?us-ascii?Q?kkTETuZCPABUduifjjDtq2jwz7J4nedDnMtvE1/PHgqumb03e1Ijm1Bbqa1b?=
 =?us-ascii?Q?h0bfL7ePYyETkoPui8WduvUBK3TZyqtSxs36uWn6evCpkLzRHnIxS/Tm7X7u?=
 =?us-ascii?Q?z69e8mwwIBZ3AFGhelwoYHT2WcEC5MMLJE8VBe0191bjI/NQehT3GEHJGOLg?=
 =?us-ascii?Q?u/+j6wsY7g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a60a611-e283-42b3-43e5-08df551e0fa4
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:11.2342
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OPV1MbRbEW/JhdyN2bIgr7CSkFLYiPOUCigsVeIx32E7lUju/vU9b7HPPa9Lak7UTukLUrt4FfgFvyCgMXiM6QfwEEWAlkSxQ8dCXbu8mKE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4P189MB2488
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252262
Content-Type: text/plain; charset="utf-8"

ChangeLog: https://github.com/martinblech/xmltodict/blob/v1.1.0/CHANGELOG.m=
d
CompareLog: https://github.com/martinblech/xmltodict/compare/v1.0.4...v1.1.=
0

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../{python3-xmltodict_1.0.4.bb =3D> python3-xmltodict_1.1.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-xmltodict_1.0.4.bb =3D> pytho=
n3-xmltodict_1.1.0.bb} (82%)

diff --git a/meta/recipes-devtools/python/python3-xmltodict_1.0.4.bb b/meta=
/recipes-devtools/python/python3-xmltodict_1.1.0.bb
similarity index 82%
rename from meta/recipes-devtools/python/python3-xmltodict_1.0.4.bb
rename to meta/recipes-devtools/python/python3-xmltodict_1.1.0.bb
index fae85b583fe..1edd154f3d3 100644
--- a/meta/recipes-devtools/python/python3-xmltodict_1.0.4.bb
+++ b/meta/recipes-devtools/python/python3-xmltodict_1.1.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE =3D "https://github.com/martinblech/xmltodict"
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D01441d50dc74476db58a41ac10cb9fa=
2"
=20
-SRC_URI[sha256sum] =3D "6d94c9f834dd9e44514162799d344d815a3a4faec913717a9e=
cbfa5be1bb8e61"
+SRC_URI[sha256sum] =3D "5e4286de30b4379722733b782c6e2aa9f18aa5194abef49cd2=
c11e7f65246a35"
=20
 CVE_PRODUCT =3D "xmltodict:xmltodict"
=20

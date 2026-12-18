Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14992.1797613414353956359
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 09:03:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=vzsVA4iv;
 spf=pass (domain: est.tech, ip: 52.101.66.41, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LhyOv3UUia3Y3/aMYtI6cc/o8I0QEMlOewK82/2cDFHgVebTRovVC98SAF8YNtYJb+lk1s1M3oJoF87rU3Dwgf4ouEDxLmsysQMi7PKSEiEUDCTj5POrUXl8YwN2ZOHXaEewWCw3ayZfScdePKfTU2ldnlZpb8A9Fj+PVLj1fUdmztEkbDJiATStcIBvj/aOljRQQldM2uP4btiTEgRdL5TU7RqSFa6yIrHH0GBdhfe7t0lIafWGdqd4W8a4Bc425F2iDFrrvaGe/ZCtWIAEJg9NFJEfqeVBDYOEZT+/Qu5XVU8RAAuiFOyzsJ6MS2x7mgv4ErukDFU9Iy+BUqWR9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Ngwuju2d5KeutPm4fKmDAMymUGiVziABY6PIRvJ69A=;
 b=TkmZOpv17R5FqJ66MzF/YzMIohPKvAdIDPp5AUuPpyU4LHUMQlfn+sfQdazkuMBRkmwOk3GcuKm5klQ0+nD4T8wrm21jjV6ZZ/q6iLojzLiwZ4pLpai0KfcD9LzgNX5VFS9xi6TppDMH1frig9xw3dUOX2vvABco6NhHXF5ofxwNmmA4lbcLR3HMfDGVZXFH4g8okqxELgLdOWfj4XWyrVdAFoN0it2bd+ZYWHYVF7Gjfg1T8XCFG4up4zJM1puBydmZBtXkGxKiEVUWKWlduadjf76WKaCujcWaZ1En8dgVo4M6ibh9HWrxBJmVxw1nmkfbn6f8YYVdsO7M0dAB5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5Ngwuju2d5KeutPm4fKmDAMymUGiVziABY6PIRvJ69A=;
 b=vzsVA4ivChpAanjoyrSEAWF46gCH9qwiogtEjKnvRZao2vYWJToGUPBxdTZp+CRewl+rasRt/VXE71DHIi6JQXHo1Ktxr2NFJkISPnwBZYHJ8a6NRIZKR1IFyqothbRJNcmavr5WgVNbeX26PpSFLoZGGzN1xO4sKUEpEjeKhvqOoHwkr3htuuOj9ribdDrQLuj8jQe0ZjHN5KtuEkVJ2mJzk6n0pGajr6deOXicyvzmT6hbVktUxKdFSECBDX+iCE57+P/APOZWqzOzBfZBvjVTuPq8S/gQoEt0C53Dl12SLX/voewAiAXF2qw+YrczvSte1oYZqIOXmvU3cm6nAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by FRZP189MB2805.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 17:03:29 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:03:27 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/2] bind upgrade and cleanup
Date: Fri, 18 Dec 2026 18:03:23 +0100
Message-ID: <20261218170325.60107-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0628.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:294::6) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|FRZP189MB2805:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8c6bb3a2-4f20-4516-b5db-42dca3ccf2e4
request-id: 0db2212c-becb-4476-3311-08df5d28d5c5
X-MS-Office365-Filtering-Correlation-Id: 0db2212c-becb-4476-3311-08df5d28d5c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261009221227099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: gBtf9h1TSRTVDwyVLqeA+QYUDzB0/YtdIB1Qd4hFuvd4FUmb+k6prrDTJ1Jwed+m4FLU8fYOx6LpjHFMfRUyKe66coxxNFy6ymtCXyUdVr+PULl7KPW/qAXdBoaQNTUnn0/cu0YH3DnUTeQdyeyx56uvl/VkQXTChWbyTJbBsVYU6cjfDJY8AtiNu3sYVOCHnC/6kplKGwxRfufL387z+W9dWClKRvgFEYAj1Dwkc0k0vmCXCA/Ng9Ok5+H9H6kmL85xT3I93+Rc4l7ajT6a6RN7RCGZrNq3sOnpxJE7t/HzBWfQmBjO/f6AHzeFX18E72KtPL6Mrw5G5ZIP0livnA8hBtcDeGcOVm+zMHWHgU1c18dtBjUK3ENnOoN6TgEiXI62QgfzUaOfQhIqlr3okcrsHNGfhbLjXUv95WsN8n0HhfI4KhBmOlvpH2fQ7F4U0wmT6b0dIYe+Tfn5uwAG7m1PaJNOUdCscThLe9GvM9hfvf/gCVZAvbJ4IzCW6e3Ukvh3/EbnslubSFhriKW/SKb+9iNzqWkDKB+9nAQngerUzCzjAVjKRvrfdgDbJsXQCzGjOKLaGwDh/Sh0sMA4P2tr3EEnRFwMsh5Ou4O8ar0KKz5cin8xsICGVLb0q/vs7oEXRzxYhssAsXLGc1M8PDqw6LE2YnXEVq0Vh2ArYcQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261009221227099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UbpsO2FcqHn2RGLiFCZfmYfbDfieGvLi061FKIHWYMGKQpSEcXWB5vEqLBPX?=
 =?us-ascii?Q?ZvT5ohkFhWpTToWkYEIpp1/6gb4MQAtfRpaOqLglDrRKSoRHRzeBczy/uhqL?=
 =?us-ascii?Q?XzB83RN7Tn5u2Kgh8+ulDevnqd0rK9fFaXhzqtWmH3OfTXnw1fdaLGJDF1X1?=
 =?us-ascii?Q?kmEbpawqHB34HV3rMaLdDzZR0rtpeyiA7snhxEQLV2EVjoK2+/UD9n30J2ey?=
 =?us-ascii?Q?z8zzxR/968YCySamIq5uOW2CGbVNflqW+0vJ0hMnlW/OjAqGvTVDxpgsTRVT?=
 =?us-ascii?Q?fdOqjtCNeW4z1xWlQr4JdAdLC3KBt/ln1qp8pRwcnVY3mkf7AGV86fa+lJcK?=
 =?us-ascii?Q?IJyR0f2dFq15DH9RMQb0jFSYmouT5KGOPy87X3Q31jo0apAJ644mcEfFDb2+?=
 =?us-ascii?Q?FN9Ss1PouH/LLvdHfFnUpVkLnvbrBnqtUz7SQDAVbkCsYEC1UXKS7nTBVUvh?=
 =?us-ascii?Q?Pf0JSDRAfOn/n/gzfpDzSykcTuMPBZD9wgeaTMPJoffpHBPvd+QJIeM1vM+d?=
 =?us-ascii?Q?aa6UxQ3oYsJ+gqWzyBDNfOo+owvBK4IUTeCsv1LURPLNKh5CHmOGtSEJGXxb?=
 =?us-ascii?Q?/5d5nlX64iUsh6AenMA+pv1SVwweNA1kImOtaDhRsIUCnD79LC6ZITHun38X?=
 =?us-ascii?Q?G7x2MrXCJ0wSvFrgjbkVkGh3M+w5Yhbi2NHrHY5dsLhvDa4PAZ7RGQD1OMLM?=
 =?us-ascii?Q?QcRC5y5eLsMnAENVBDu6cRAsul+nVqpMYtAZQNgB20xKyaskEK5DNjr8TvLR?=
 =?us-ascii?Q?qoHbj6wkW0iZqfrEBYNXaXbugg/RuaHA6XsYeFwwWh9q/7eciun0th1oE51x?=
 =?us-ascii?Q?hJWFCQRL+dsvOxS8oJOIDDQxCXkGSeg3sme671Qp1o3Ts5DeHEJfgTfa76Nd?=
 =?us-ascii?Q?pEljEZOv2ecqOltWCgZvn/GNFPI2QLuKY5iTbXOZqw2EHbiQZi8UKxJV+xGs?=
 =?us-ascii?Q?GtnHsnvbwrnj8gtVRHw7sXKfwByxdEwbgd7cd5V7hG+hAjxcnxUPlCVwqaTx?=
 =?us-ascii?Q?5aSt+EkaPluMsK17Qh1V5OHyg1OYIX1POZjSrZqXsmOjRcuiyME0+KaAGxEI?=
 =?us-ascii?Q?eJmWciyf4tFuQVkmxGYVj/bAoG8Xq2y66dwfegJiAb1HQxqI8kKL2B09tq61?=
 =?us-ascii?Q?kpMN8v5PcSzILs0knQNXhjhlO6ySnrtd5pkXP456RhPsW0+rtEBQWUCeIgVE?=
 =?us-ascii?Q?IjLmTsDhoWjsXsbfZUdVwzeDVOLZjTPfp+e3oGWoaM3hvKlragL1k6g8if5B?=
 =?us-ascii?Q?aIlijry8blpcPZgGhqS2UxAcrsF16o/+Bc1zK7GP1t1RyRKCBUZIw36kBzlq?=
 =?us-ascii?Q?oQedazx0K/EWRia5Wl3je+R42vhwWS0MH/eLl6u3xJKj1AOofh4gSlh2oDO0?=
 =?us-ascii?Q?7B92buFUpn+QJEnwVdqBj7lja3yqQsLmhy9k4NgF+U59kDGDo2PfxiD67q3H?=
 =?us-ascii?Q?4//BeVA5KPy45cJAdvpCvh0ICy20w0vjI1RR9GfJ7YPXBlpe5EvRKW0shQV9?=
 =?us-ascii?Q?A2+JkZk48Q24XW5oPYsC7YckTaFSbztR0yHuYxDckNUZGfWBdLJpNf++HXsD?=
 =?us-ascii?Q?gZTFcEIS+aKlkAZGcjJP10C7L9QRIIyb7OYG8DxDn6tG39G/PcgxVK2yBEdG?=
 =?us-ascii?Q?MhnSI8haKi/6O4+M3gAGqGzbxt1HDuMS/SfHAANTyvm7ywKSrY/33CSDdJWB?=
 =?us-ascii?Q?RvcI9hwd8g6ejRqf9dQALaqnGaxzwxHGQ4RCf5C99UsZyO+tq9wabhrAv1Hp?=
 =?us-ascii?Q?UAJ+eJL/Gj05LC4iEzJ0wnwRN+Wuqls=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 0db2212c-becb-4476-3311-08df5d28d5c5
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:03:27.7911
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5SuxH4iTwnFYZ3j3SQ2EzKHGECg7MNAG8RVnyGnwVZNaOH2ITOdAHAmlVM64QuX5bcB0Pk24y/5GRnKI3VscgS2RXXuDmoa/jAiWzH/hZew=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRZP189MB2805
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 17:03:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253327

One last upgrade before vacation.

Jaipaul Cheernam (2):
  bind: upgrade 9.20.31 -> 9.20.32
  bind: drop bind-ensure-searching-for-json-headers-searches-sysr.patch

 ...1-avoid-start-failure-with-bind-user.patch |  2 +-
 ...kport-ax_prog_cc_for_build.m4-macros.patch |  2 +-
 ...d-V-and-start-log-hide-build-options.patch |  4 +-
 ...ching-for-json-headers-searches-sysr.patch | 46 -------------------
 .../recipes-connectivity/bind/bind/conf.patch |  2 +-
 ...t.d-add-support-for-read-only-rootfs.patch |  2 +-
 .../bind/make-etc-initd-bind-stop-work.patch  |  2 +-
 .../bind/{bind_9.20.31.bb =3D> bind_9.20.32.bb} |  3 +-
 8 files changed, 8 insertions(+), 55 deletions(-)
 delete mode 100644 meta/recipes-connectivity/bind/bind/bind-ensure-searchi=
ng-for-json-headers-searches-sysr.patch
 rename meta/recipes-connectivity/bind/{bind_9.20.31.bb =3D> bind_9.20.32.b=
b} (96%)


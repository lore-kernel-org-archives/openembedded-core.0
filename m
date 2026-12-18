Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.8])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11433.1797603242216926863
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 06:14:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=QWn7cPyN;
 spf=pass (domain: est.tech, ip: 52.101.72.8, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I8A8eVHa/G6k1N11up9b49aALS+wUbYc9GzZOoIBRkEwzU0Ji8bZRxyQ3r6EC0FDARI5V62ojf5xBslFYOZvzcPCborD2JCdm/OLdzYsTZgjBSMmhd+KqYmlEwy6YD80ESbmmi5e3VpAHOmGbRNfpD6rE7CDcrkD9jedXLFMBCq3alwxbYJSdAnVbML3QxcCzRKc1BIVUUNhkUSqgU+pDI243Mh9iDApIlAzNwcV91E3SzmrhIifX9CgryJTo9syenrwwFyy/1J8IhCMVkE9VdNUvUYQE7iX8bQ25k8p4yLJtqXL1WJrBXe9Ey95vegn7L63LzMo9QfFqwwFIOehmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sw5yT2C9JkFuaUfGgG0u4rsdMe5goffpwgsbQN3XVPo=;
 b=hQV76TRW20bXjFXQG65Vn8x/U8w7MxGcTul9tVrovYg/Ul/lwJzV0hCpGcXSXXSXRU1jtIcrX0QD9JR4QjpEGb3hqt3SLtJeuY5ymFyTRvE4vtQgbTOq5ucg39knO7mQklIe1OQ0VQAyvjBBz+ldZGeuYc5seXUUaQnh+IBfGTeeO5Va6WSRCa3oc2kpzv5bU31+DaSRG1N2sXukT4Jn1L1obTvP5ugU4jW/Iu580oIWxm0/v+49HPliwIwvnmrBnaW/GqwJfc8yGxPVXcFD5cedd9KAIs/vDD2cVJD7UPQaT1SbuHpWJMEKQvP1AcJ0BZQGvCPb1veDSVpPthR7Fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sw5yT2C9JkFuaUfGgG0u4rsdMe5goffpwgsbQN3XVPo=;
 b=QWn7cPyNUQaGz9PzNpa9tNBKPrUVIz8afZobdbuNYcguKpNBPw8x4V5KrK8ZmDL87fa7SFQ1iFtqdAh/+n49ZyCUG/HiUANNmVo2dxGVCX1OzuEgh3zLT5GNvzq4BccQqgNY/JGTwl3ehhnLreUbd4GoDgJ6kCoWL2MvneZ+2mfD0ywM36+EIt+OKZJoQ9znoLfH9E9HZ5F4iOdSvxwV3+OY5NigPK1+RAR9u91wlI7q1YbzdwvKzmtG3oCHE++yoi5SmXztJhJ6FtUX8QeUOLm/DFIiTcWJtUwSIxKpaYO9QgdN67+shysTObg3wmGRIRHB8646QXsp8RZ8Y7tHAA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV1P189MB3049.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 14:13:54 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 14:13:54 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [blacksail][PATCH 0/2] apr-util: stable upgrade to 1.6.6
Date: Fri, 18 Dec 2026 15:13:50 +0100
Message-ID: <20261218141352.57000-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0044.eurprd04.prod.outlook.com
 (2603:10a6:10:234::19) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV1P189MB3049:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8b88ec25-7aaa-4ccb-8811-6bbaad6a9a0d
request-id: fb2d338e-3ff0-4caf-b785-08df5d1125e0
X-MS-Office365-Filtering-Correlation-Id: fb2d338e-3ff0-4caf-b785-08df5d1125e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: gZbD+oYed7Z8KbWjWYCx/cXNzKSuH3ENLm64kWliXBgZnf5QDeY1+juVCzyHAHJP26xGOhRrcbMtlUzZwCwclfGKCTuPKLABPpifdCnZjYgMkUpxvW9tVHle9hVR3I1MlHF7NoJoQisMHAgXXEvZlyCdwKUXC4E1Oc/4NMW1qUgW57M/600JRmUPiw3IEDxZBmagEnkzKmTv0gz2+XGTZQh1jgkxAmLfFbL5uVNLC8BIv64ODSr+LqSDFYBdaWuX/wrhs6DPau7+O4R3Q9icFqJwGaKHRy5jCQ9T+LMcr6qph50tYv533A0IMeVYzQfjvlRQabGg24J9qWItSh48VVV+ghLXLQxLE2d3yi0EMk6lxhF7M58BRk7paiK/yjNsXlbvPiA4h0osfvaoe3ocQUMuQVacCNtqxaGzpxjbHFBSpwemO4qJjvx6nPErxwW+So+KqPOrlklx1aCoNr/faSFC3S27o8JaYCKu1+4011sDB/KQSL4nB8l3GHCaHBCvGtmx886pWwqpC1jjPUK5CZnctNTA4VC5ooOf4UY9GDXTYMgxTeQnELXw7MYzNrgkBQJ0Jaa697+dhiiOS33NurgfOWpTTWbjc6LmFFDOau3Zk5oiZiRDXKlabdZbavUXROM8uR84QGxd2da++JlXCIB3r6IWEdmBOdpaPXomdes=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:da;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wLewnhcVtOU21x7R8HKsuIYjkwMigJWFSlxCgEuAFzdeg0s9P/09fzQbdRtV?=
 =?us-ascii?Q?M2z3bw/N3ERcUiwWgd+XtKjDuCN0W6EhOoY/wXDzIgUHj04oSeH2hi58zIOc?=
 =?us-ascii?Q?X0tZTBMiGcpowVMDiWwf8PNElaGtnZjyu50V5WOcU20NPlz349zukGN4Q+BC?=
 =?us-ascii?Q?Iy+OiG7FHrq7iWGrVUU49RiNwRMgZl5igAIm1361XAxfQBwUCJKlh0B6JUI0?=
 =?us-ascii?Q?3KUmzt/122qMbYQNpIM2wlBZPZXN2V2OW6qh35bWNYnrwco56oWDBdyLCRgS?=
 =?us-ascii?Q?nSJHufLL0zy8QgAA8ggWkSbPFd72ee9Qja/aoxdK8u5S0EVZPZem2oG54hcc?=
 =?us-ascii?Q?xM5J4AqYGZ3tWsFMbfYMyym0ygGC670nnm+obQj1S/fut72WdEGvdMRHQqK0?=
 =?us-ascii?Q?83SiXj22qRQi6c43dVkVE0KnEHKaJMojno5YIEWJPzd3p2KetqouEkhIVDut?=
 =?us-ascii?Q?e3mnQLxEc3ANLVkWNOoZuZcO3FqZvj3pH+0dH1xFDnvrWivnMnWisAHV9wtu?=
 =?us-ascii?Q?8yPV0bos94OVleICBNvBMy/bRL+HQDlUd3lxzi11D0TN6zgqmtxmTkOmFYUn?=
 =?us-ascii?Q?ABm5urTMywzn44vPyCRqSlj4VaNvxbkDUvzC35DF1r7+38XhcpIc8TfZZZx/?=
 =?us-ascii?Q?s8gBkuEFAqk1m7OO7tun0n3AOtSmzz+sRM3UG9PhoZCWZ/l9Q/tWcHQMviqQ?=
 =?us-ascii?Q?tzVHy9hM5Cc9BzbG5ZAfS9My9mCaznTKVOCLCn5EYyDeeyZT0Z8XACELuHhq?=
 =?us-ascii?Q?YMLR25G0LidZCQVZFMrD5V2dEvQK+BvBuxVPhRzwOFCpxGyxGXfV/0IvnJjT?=
 =?us-ascii?Q?j7xzqEVd7Vi1ntgSEfep0Ws7+EjEphl55x+XTQHvYGAroAA/Xx4UmHdAQrEa?=
 =?us-ascii?Q?LoSY1JqFjducb5qw+WWVj7W2lOuDxFFC3b5s8nfDXrFATwpbNLs002osW86x?=
 =?us-ascii?Q?hpggcgi/96UCtwLhC8xPE7DwDflfE83MLrf2UtsNlQva/blW/1c6wJNlPfZP?=
 =?us-ascii?Q?2vLdg/vw3YP1HmLPGyy2zRBVuu0ddogwEY6dFo9ne7bNOzNYoPmwL2JqLOeQ?=
 =?us-ascii?Q?770JuiPkMccgXcqt6UOwHobEFN/O+0I9gNlIWV99GgmYjlvaxXYQ6frWboI+?=
 =?us-ascii?Q?hQ+kER/T52Lc+YJZfqWMjtZOtVpM94fMKkiCGujWrXnev1gI/BsSuyMgloSy?=
 =?us-ascii?Q?Tci7F4udRL8f+mMAdqcMeS+wIfCScDbyjAQ7rA7xVZg/UInWVrRyMNMpjcnM?=
 =?us-ascii?Q?sBGFkzCrK7Q7vmQOyZd0zk9UloXpCO9ZP/kyIF/T50kqJ6G4A7E3ePwprh7q?=
 =?us-ascii?Q?tFt5UkJARWrKdIDy5dxgAASLjVO2k7KrCmSyoXU624hNV9mLmJxZ6kUCGWhs?=
 =?us-ascii?Q?FeH+V3nHiyfcKcKIaKonP5HWfiCwO66bCnn+am8I12p6SKzTv++2bSDC/zYZ?=
 =?us-ascii?Q?YU1YErWGoUnPJ3UkAp81QZTzXCLIyfCGOSX/U5t6EKK2gZCpqm2kLm2WOD4S?=
 =?us-ascii?Q?Exc1T4+0gV0M8jOr4aOa0CJf9xh7NrMJYgyi1vKwzO/YSmETGuDVA70dlH+M?=
 =?us-ascii?Q?CO0S0wZ9iKn8KttUJL/UUxqPOltDfyQ0WGb6Cfox9SC/i7EfKZuKyQhUxrgq?=
 =?us-ascii?Q?EpojmXUa0ei7X4wYWa3ZOS1IkQB7WB4lt1xXYD7UoOwIS9U7Be1SktKbRArR?=
 =?us-ascii?Q?EPBUNyXgv3j+5GfplD1RRq35NvNQZDaffg/eR+NTszFAYc1g2rt8hgE1GOv2?=
 =?us-ascii?Q?nd4bjbVPqA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: fb2d338e-3ff0-4caf-b785-08df5d1125e0
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:13:54.2213
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V1U1CpR1bHFNg8/w8ZKKQAuAisMrQxOiQQHDJsYhsp0/9DkVdDOPxNb+cmN4xEV3ELIn6rsiK9QvIv4ZVsdTnP3GsPIjG3Lu8HNU0iSan30=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB3049
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 14:14:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253314
Content-Type: text/plain; charset="utf-8"

Mark apr-util for stable point release upgrades and upgrade it to
1.6.6.

Jaipaul Cheernam (2):
  apr-util: inherit upstream-stable-release-point
  apr-util: upgrade 1.6.5 -> 1.6.6

 .../apr/{apr-util_1.6.5.bb =3D> apr-util_1.6.6.bb}              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-support/apr/{apr-util_1.6.5.bb =3D> apr-util_1.6.6.bb}=
 (95%)


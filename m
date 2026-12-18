Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.62])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9788.1797597931471524787
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:45:32 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=bxs5vtEp;
 spf=pass (domain: est.tech, ip: 52.101.83.62, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UcvvCf88IW21SOi/TFFe/IkhHYI5XNQWEGdk0pLWpFa307iCFkf5VjsOhgNdKOiidlF9hxCaVozayi1MLeLcs9+AjbeogZGNvbHLAxzJEWZJAAeoUKaeGlJtMVojKsCax0RYyfBq9kBHBstFGLEEJw6MScZsEVXNuHbccUXHTPyfVwrHTjwIamINRU7VHG1ddttUMPpfYum9nX0DdfPQ3uWjGp2KMDILsNcItOZBg43w0h7Ry0jEwguTQ/s/ZLIDRcUiQlx5k10516nd31c/rKtuhwrnZmLwrrtI8H4DQc5zqa+EeQEfFdJ7wLg4cwbxa6gYnlF4ib5UMWvHFI1vbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/0vnS5NZf5GlXQqE2SS0O4SiOSZJUyxYjH56e1XWMq4=;
 b=lSkNGxrogCp2H+51E3D1ynJq3cqCuMRzwvkEV07808WyBBMJbXWUgfPrrdQC3m2CV1NUBgqf3XaujaRRVFoJc9uPQRg0/i/7hNHjzbLOC7weDQlD7tgfd5RW9t+GfbyYhU2K5rGobUQJIk393Ih2NkUyUJOaJ1lmEzsFvrki+g/rjGFzkSTkjnjsNZRNuwbwYLNfBMyFEzD/kzgTnvKRqMv+oITZfJkRYDTxRQfON6xmztegK2eCjtZtAFIttBRl10xFX1vRpRrodih/Hl5YDcc/FIBteHESTXLQIeJOtxVtcIEg9jvXTVKYgIewoAj5s+q3k4/zRno8TKUQFK/hEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/0vnS5NZf5GlXQqE2SS0O4SiOSZJUyxYjH56e1XWMq4=;
 b=bxs5vtEp3p4UI8Nk2Ar/L/wqHNBErldh7heU9HyVNE6LBmVAm4Sd8n5lxFSzHSgIjepQPMxIBOqyS1OBYubARxWd1eEmBHN1fGoaQRGI8ZU6oZIwLRHG6WZ9hKpRAj9VZL2ifaZU829M4qX5ln5l7NSkzHBYDMfINg5bZGlsjAhHNbFwaso1LFaVHad7KebBVKPlWlljlWgnJInglGbRMo6C0yBqDhCym653E/nImkWz5p1YOb22DAEspa01g0gfg3COZnl2hYBiiDJTfdkt2Te5JLemPXM13pW+yNEZiYrLhtb8lxGU1RlkXCxklvtyCVspcGM+11Y7YVhwn3+SbQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI0P189MB3318.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 12:45:26 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:45:26 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH 2/8] libsoup: upgrade 3.4.4 -> 3.4.5
Date: Fri, 18 Dec 2026 13:45:12 +0100
Message-ID: <20261218124518.54785-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
References: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P302CA0009.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:2c2::17) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI0P189MB3318:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1974a402-0ce0-4304-aa48-786f212f0c7b
request-id: 5c86ef32-f2b6-4dd6-850a-08df5d04c9e2
X-MS-Office365-Filtering-Correlation-Id: 5c86ef32-f2b6-4dd6-850a-08df5d04c9e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261021121427099003|261026121527099003|261022115727099003|261021135927099003|261022113327099003|261022105027099003|261026135527099003|261021133027099003|261022075727099003|261026140227099003|3023799007|261026130827099003|261021123027099003|261021130227099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|56012099006|261102123227099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2JNXylwUMoSaFKD6JgKpucI88ay7E4Ilw4wP94lBsXzDAVyd8duNqcoI7dL6P7viu7vbgsOi7nNSZVxMUW3wGVGva1FxETbRB8CNY3LactiDh+VtKHwpABFJglkt7Xu1b3rq4HxSfj1gyOCQeBPm3H4lZbTiI6/wgZ0UEc7ifnDA3lfZ/ESwOI9ojsAwHua0lx9NYs5FXt1+ypqwF8sDo85JIdK7gQJ6GfvvrYUfPt9nZYmK69nj2ZR46s/1eF0KJxm5Za3DLUzJOk86Gm0tESn2kqePVQjH7xzuDYpJO7wX+5vGlEilV0OyVuWGi7wIxwwMlH7m4LaDoi18IdvN2Hvzz3B7U0eRKv2AW50+yLxbtqqxwAXeKtAzkVeWbuQG5+cU38wN6ayJrLTzs++dwzI7USLfbAOPB17+r/HihbWarAc05GKeASKyAZwTeuxUJ8tTmAzMM9yWrtT0UzYiiX+sCAAedtXmg2chM3g7rvvJO1FU4eq92IDWtJbZggsZGBkNwZPjzvrZ8g/MClUhiA14LeNNt/edTdrGk/Qi/qWhDik87LAuatroQcm3x8yq0LAlwxotNQXH9HfcKP8PXqxuFKwkPOv2WDmgqC+ZLfDpKAj7riivJ8Qb+Uux9sCm
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261021121427099003)(261026121527099003)(261022115727099003)(261021135927099003)(261022113327099003)(261022105027099003)(261026135527099003)(261021133027099003)(261022075727099003)(261026140227099003)(3023799007)(261026130827099003)(261021123027099003)(261021130227099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0XybuC3ToI5cEEUNv0ArWbC6Rz4ho3tJ96A/kFjGrL5mONI39tyt1H2ZMhjK?=
 =?us-ascii?Q?5np0QsFZjuIN+Ej7u1vs2EIAqSzYzASk0Xr0wZ05FKSgh3clvuSRdXbpEja7?=
 =?us-ascii?Q?KQnHiv4rLKp3PvQnQc5jHbmJhcgSkjCMGRoFT61b6JVoBhthCg2ZB8l2TdKf?=
 =?us-ascii?Q?LXT+L2HQ7oVwPTsKhcv/ZIrzikoYGSglG+HhjVd7y5JnH600FCjRUyRUGuy5?=
 =?us-ascii?Q?eM4CkAZUDYmq0jhIJy5a1l4urqmqrV0fstpFRTYzrbyPTrvVjqQn4Iu9p8X0?=
 =?us-ascii?Q?QAqWW3TRyn8LXjFSEJ9Obk10MdYW72tLZ9F801if4GirnqH8aS9RYam/dGmF?=
 =?us-ascii?Q?3P0RpgtXJB4LorrcNhhm7MqTIpODdwo6bfpDIyGONOnSLaf5rb/bQmvQmEwT?=
 =?us-ascii?Q?HJ+Q/9U93O26iT6z1JJcYy2HXJq/03nMYONNv3T7+oTjpkdNMW4s4etHpZaS?=
 =?us-ascii?Q?kn5dqYQPLIckKIMVKzP4aHUzbO4XCMDRq/cTF5xkM+wfhZ3J/HXiY1qz1PRr?=
 =?us-ascii?Q?ZgQoykD8ggcqW56mWI0jD5AgyI14o1cMGALeYNt+CRu0a7keSxghSnXiLy6g?=
 =?us-ascii?Q?k1P5CPTOD7V34KprYeLPuYp7iccWfppiEnKwY5UhYPD4YQrLNIzLQIH0xYAM?=
 =?us-ascii?Q?I02wDppqwQ4rmdf6aSKwQIcuOUHxGp+dPg50760xiNxDQZFuWbr6KIeqSRh5?=
 =?us-ascii?Q?LA1akanf/U9IY2mFOWfR2x/42NmDneAkC0MnZsO2cfVfPG1zhrI1/zU8HVlw?=
 =?us-ascii?Q?sFjTbkzfCwHQb7MI8ozOfHQ20EC7vNhxLhgSiN9l/rPhGu0Zbd/JeJa3MdRB?=
 =?us-ascii?Q?VOU24B+0BJ9DV+mGbaxHmzeUHryaVfUcqnmIeN1LSz4uXF3f3vgjH9/XYVBS?=
 =?us-ascii?Q?HDByK2AjrlyB6PyyyquwUYPBlAbOKgDE2bw8XhhASCND0pdDoF29apYvLut2?=
 =?us-ascii?Q?Nl5PIKxZfhuyQ1lyqYC1AHbHnIwowajqmhhKawHxsbXY0Ru27B9spTcmwcol?=
 =?us-ascii?Q?QESWa5ByR0VVJe/ha67vWR4xHOZb0zVhRsKIQkZ18Z5hIL4rwZRma6U6q2xQ?=
 =?us-ascii?Q?ghimzrgsY7YEhJupFqpRr1vNEvWQmVZmOPI/ldofREacSJGu/8iuPvqIT/2J?=
 =?us-ascii?Q?bQTJbetfUU42L74+/2sXvZruj6BRiBouzAeoZVUCb78Hm/SpZ7S1aYPTvg6X?=
 =?us-ascii?Q?CuTPNnSxoCDlxlrZW02NkCzNO9XGwZ1EaEujgLmkK+b3u5PGyLepc0oI8N3S?=
 =?us-ascii?Q?IPykczWgE2Dmh+pYtKCd1EC2rDVnkQl1sYiF1SdIjY5SNaVvsu4zmmr6XAsK?=
 =?us-ascii?Q?b8KR6VIErfMEFDx6zQypoM8ONxfMPZCgofAMSD2uhdAbWnDawVY1NAafJVK3?=
 =?us-ascii?Q?yMbkrgcvM5sXkoqiHwWN0OI6DPM4mFyaozyN0yclUGrApZ8YWjPOVY7I8gm8?=
 =?us-ascii?Q?gMpREzJHS4aJZNIWuNnJrtkFHW6B9Ol+hLzJa/DYqgRuSkPMT8IzhAJcoe7f?=
 =?us-ascii?Q?wXy1nVkEhqHmkyYVomDs+fDnyMRhS034Xgj9Oa58AR0lLsyc+kus8UFXpEk1?=
 =?us-ascii?Q?xQn0zlfnc29ts6RL29UMmF72lRh/W12Ynj7ogSBDmpaXrUAHn6dWY0Ng2WgF?=
 =?us-ascii?Q?tLNQZx/nkQVyD44xeU/fVjMt9EqHRvBpXQG7XbxQcWiuezyWbKVeqQpL7rP5?=
 =?us-ascii?Q?6XmZQJYKBChVNLyuSnr73bqEjr4GHrPuUd9xV1XWZvsOcGjqV00sJ58CERX9?=
 =?us-ascii?Q?JaocWqgLKQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c86ef32-f2b6-4dd6-850a-08df5d04c9e2
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:45:26.0286
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 29vTuWcgKQdzpuJWA1VYXhPNG4ki8MI9H7KgL778VXya6SzgeSw5wio25F73nWzYgLAFLogLBWu4TC+mVMWgJB+0tdmbHqfG0ZijmANsRek=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3318
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 12:45:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253294
Content-Type: text/plain; charset="utf-8"

Drop patches included in the release:
  - CVE-2024-52531-3.patch
  - CVE-2024-52532-0001.patch
  - CVE-2024-52532-0002.patch
  - CVE-2025-32050.patch
  - CVE-2025-32051-1.patch
  - CVE-2025-32051-2.patch
  - CVE-2025-32052.patch
  - CVE-2025-32053.patch

Release information: [1]

Changes in libsoup from 3.4.4 to 3.4.5:

* Fix possible NULL deref in `soup_uri_decode_data_uri()`
* Fix possible overflow in `SoupContentSniffer`
* Fix assertion in `soup_uri_decode_data_uri()` on URLs with a path
  starting with `//`
* websocket: Fix possibility of being stuck in a read loop

[1] https://gitlab.gnome.org/GNOME/libsoup/-/blob/3.4.5/NEWS

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../libsoup-3.4.4/CVE-2024-52531-3.patch      | 136 ------------------
 .../libsoup-3.4.4/CVE-2024-52532-0001.patch   |  42 ------
 .../libsoup-3.4.4/CVE-2024-52532-0002.patch   |  36 -----
 .../libsoup-3.4.4/CVE-2025-32050.patch        |  29 ----
 .../libsoup-3.4.4/CVE-2025-32051-1.patch      |  29 ----
 .../libsoup-3.4.4/CVE-2025-32051-2.patch      |  57 --------
 .../libsoup-3.4.4/CVE-2025-32052.patch        |  31 ----
 .../libsoup-3.4.4/CVE-2025-32053.patch        |  40 ------
 .../CVE-2024-52530.patch                      |   0
 .../CVE-2024-52531-1.patch                    |   0
 .../CVE-2024-52531-2.patch                    |   0
 .../CVE-2025-11021.patch                      |   0
 .../CVE-2025-12105.patch                      |   0
 .../CVE-2025-14523.patch                      |   0
 .../CVE-2025-2784.patch                       |   0
 .../CVE-2025-32049-1.patch                    |   0
 .../CVE-2025-32049-2.patch                    |   0
 .../CVE-2025-32049-3.patch                    |   0
 .../CVE-2025-32049-4.patch                    |   0
 .../CVE-2025-32906-1.patch                    |   0
 .../CVE-2025-32906-2.patch                    |   0
 .../CVE-2025-32907-1.patch                    |   0
 .../CVE-2025-32907-2.patch                    |   0
 .../CVE-2025-32908-1.patch                    |   0
 .../CVE-2025-32908-2.patch                    |   0
 .../CVE-2025-32909.patch                      |   0
 .../CVE-2025-32910-1.patch                    |   0
 .../CVE-2025-32910-2.patch                    |   0
 .../CVE-2025-32910-3.patch                    |   0
 .../CVE-2025-32911_CVE-2025-32913-1.patch     |   0
 .../CVE-2025-32911_CVE-2025-32913-2.patch     |   0
 .../CVE-2025-32912-1.patch                    |   0
 .../CVE-2025-32912-2.patch                    |   0
 .../CVE-2025-32914.patch                      |   0
 .../CVE-2025-4476.patch                       |   0
 .../CVE-2025-46420.patch                      |   0
 .../CVE-2025-46421.patch                      |   0
 .../CVE-2025-4945.patch                       |   0
 .../CVE-2025-4948.patch                       |   0
 .../CVE-2025-4969.patch                       |   0
 .../CVE-2026-2369.patch                       |   0
 .../{libsoup_3.4.4.bb =3D> libsoup_3.4.5.bb}    |  10 +-
 42 files changed, 1 insertion(+), 409 deletions(-)
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-525=
31-3.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-525=
32-0001.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-525=
32-0002.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-320=
50.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-320=
51-1.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-320=
51-2.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-320=
52.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-320=
53.patch
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2024-52530.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2024-52531-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2024-52531-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-11021.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-12105.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-14523.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-2784.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32049-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32049-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32049-3.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32049-4.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32906-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32906-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32907-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32907-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32908-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32908-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32909.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32910-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32910-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32910-3.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32911_CVE-2025-32913-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32911_CVE-2025-32913-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32912-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32912-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32914.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-4476.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-46420.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-46421.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-4945.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-4948.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-4969.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2026-2369.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup_3.4.4.bb =3D> libsoup_3.4.5.b=
b} (89%)

diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52531-3.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52531-3.patch
deleted file mode 100644
index a47c8747c5..0000000000
--- a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52531-3.patch
+++ /dev/null
@@ -1,136 +0,0 @@
-From a35222dd0bfab2ac97c10e86b95f762456628283 Mon Sep 17 00:00:00 2001
-From: Patrick Griffis <pgriffis@igalia.com>
-Date: Tue, 27 Aug 2024 13:53:26 -0500
-Subject: [PATCH] headers: Be more robust against invalid input when parsin=
g
- params
-
-If you pass invalid input to a function such as soup_header_parse_param_li=
st_strict()
-it can cause an overflow if it decodes the input to UTF-8.
-
-This should never happen with valid UTF-8 input which libsoup's client API
-ensures, however it's server API does not currently.
-
-CVE: CVE-2024-52531
-Upstream-Status: Backport
-[https://gitlab.gnome.org/GNOME/libsoup/-/merge_requests/407/diffs?commit_=
id=3Da35222dd0bfab2ac97c10e86b95f762456628283]
-
-Signed-off-by: Changqing Li <changqing.li@windriver.com>
-
----
- libsoup/soup-headers.c | 46 ++++++++++++++++++++++--------------------
- 1 file changed, 24 insertions(+), 22 deletions(-)
-
-diff --git a/libsoup/soup-headers.c b/libsoup/soup-headers.c
-index f30ee467..613e1905 100644
---- a/libsoup/soup-headers.c
-+++ b/libsoup/soup-headers.c
-@@ -646,8 +646,9 @@ soup_header_contains (const char *header, const char *=
token)
- }
-=20
- static void
--decode_quoted_string (char *quoted_string)
-+decode_quoted_string_inplace (GString *quoted_gstring)
- {
-+	char *quoted_string =3D quoted_gstring->str;
- 	char *src, *dst;
-=20
- 	src =3D quoted_string + 1;
-@@ -661,10 +662,11 @@ decode_quoted_string (char *quoted_string)
- }
-=20
- static gboolean
--decode_rfc5987 (char *encoded_string)
-+decode_rfc5987_inplace (GString *encoded_gstring)
- {
- 	char *q, *decoded;
- 	gboolean iso_8859_1 =3D FALSE;
-+	const char *encoded_string =3D encoded_gstring->str;
-=20
- 	q =3D strchr (encoded_string, '\'');
- 	if (!q)
-@@ -696,14 +698,7 @@ decode_rfc5987 (char *encoded_string)
- 		decoded =3D utf8;
- 	}
-=20
--	/* If encoded_string was UTF-8, then each 3-character %-escape
--	 * will be converted to a single byte, and so decoded is
--	 * shorter than encoded_string. If encoded_string was
--	 * iso-8859-1, then each 3-character %-escape will be
--	 * converted into at most 2 bytes in UTF-8, and so it's still
--	 * shorter.
--	 */
--	strcpy (encoded_string, decoded);
-+	g_string_assign (encoded_gstring, decoded);
- 	g_free (decoded);
- 	return TRUE;
- }
-@@ -713,15 +708,17 @@ parse_param_list (const char *header, char delim, gb=
oolean strict)
- {
- 	GHashTable *params;
- 	GSList *list, *iter;
--	char *item, *eq, *name_end, *value;
--	gboolean override, duplicated;
-=20
- 	params =3D g_hash_table_new_full (soup_str_case_hash,=20
- 					soup_str_case_equal,
--					g_free, NULL);
-+					g_free, g_free);
-=20
- 	list =3D parse_list (header, delim);
- 	for (iter =3D list; iter; iter =3D iter->next) {
-+		char *item, *eq, *name_end;
-+		gboolean override, duplicated;
-+		GString *parsed_value =3D NULL;
-+
- 		item =3D iter->data;
- 		override =3D FALSE;
-=20
-@@ -736,19 +733,19 @@ parse_param_list (const char *header, char delim, gb=
oolean strict)
-=20
- 			*name_end =3D '\0';
-=20
--			value =3D (char *)skip_lws (eq + 1);
-+			parsed_value =3D g_string_new ((char *)skip_lws (eq + 1));
-=20
- 			if (name_end[-1] =3D=3D '*' && name_end > item + 1) {
- 				name_end[-1] =3D '\0';
--				if (!decode_rfc5987 (value)) {
-+				if (!decode_rfc5987_inplace (parsed_value)) {
-+					g_string_free (parsed_value, TRUE);
- 					g_free (item);
- 					continue;
- 				}
- 				override =3D TRUE;
--			} else if (*value =3D=3D '"')
--				decode_quoted_string (value);
--		} else
--			value =3D NULL;
-+			} else if (parsed_value->str[0] =3D=3D '"')
-+				decode_quoted_string_inplace (parsed_value);
-+		}
-=20
- 		duplicated =3D g_hash_table_lookup_extended (params, item, NULL, NULL);
-=20
-@@ -756,11 +753,16 @@ parse_param_list (const char *header, char delim, gb=
oolean strict)
- 			soup_header_free_param_list (params);
- 			params =3D NULL;
- 			g_slist_foreach (iter, (GFunc)g_free, NULL);
-+			if (parsed_value)
-+				g_string_free (parsed_value, TRUE);
- 			break;
--		} else if (override || !duplicated)
--			g_hash_table_replace (params, item, value);
--		else
-+		} else if (override || !duplicated) {
-+			g_hash_table_replace (params, item, parsed_value ? g_string_free (pars=
ed_value, FALSE) : NULL);
-+		} else {
-+			if (parsed_value)
-+				g_string_free (parsed_value, TRUE);
- 			g_free (item);
-+		}
- 	}
-=20
- 	g_slist_free (list);
---=20
-2.25.1
-
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52532-0001=
.patch b/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52532-0001.pat=
ch
deleted file mode 100644
index 272abb3abf..0000000000
--- a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52532-0001.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From 29b96fab2512666d7241e46c98cc45b60b795c0c Mon Sep 17 00:00:00 2001
-From: Ignacio Casal Quinteiro <qignacio@amazon.com>
-Date: Wed, 2 Oct 2024 11:17:19 +0200
-Subject: [PATCH] websocket-test: disconnect error copy after the test ends
-
-Otherwise the server will have already sent a few more wrong
-bytes and the client will continue getting errors to copy
-but the error is already !=3D NULL and it will assert.
-
-Upstream-Status: Backport [https://gitlab.gnome.org/GNOME/libsoup/-/commit=
/29b96fab2512666d7241e46c98cc45b60b795c0c]
-CVE: CVE-2024-52532
-Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
----
- tests/websocket-test.c | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/tests/websocket-test.c b/tests/websocket-test.c
-index b954b01..9b37780 100644
---- a/tests/websocket-test.c
-+++ b/tests/websocket-test.c
-@@ -1489,8 +1489,9 @@ test_receive_invalid_encode_length_64 (Test *test,
- 	GError *error =3D NULL;
- 	InvalidEncodeLengthTest context =3D { test, NULL };
- 	guint i;
-+	guint error_id;
-=20
--	g_signal_connect (test->client, "error", G_CALLBACK (on_error_copy), &er=
ror);
-+	error_id =3D g_signal_connect (test->client, "error", G_CALLBACK (on_err=
or_copy), &error);
- 	g_signal_connect (test->client, "message", G_CALLBACK (on_binary_message=
), &received);
-=20
- 	/* We use 127(\x7f) as payload length with 65535 extended length */
-@@ -1503,6 +1504,7 @@ test_receive_invalid_encode_length_64 (Test *test,
- 	WAIT_UNTIL (error !=3D NULL || received !=3D NULL);
- 	g_assert_error (error, SOUP_WEBSOCKET_ERROR, SOUP_WEBSOCKET_CLOSE_PROTOC=
OL_ERROR);
- 	g_clear_error (&error);
-+        g_signal_handler_disconnect (test->client, error_id);
- 	g_assert_null (received);
-=20
-         g_thread_join (thread);
---=20
-2.25.1
-
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52532-0002=
.patch b/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52532-0002.pat=
ch
deleted file mode 100644
index a1690a9980..0000000000
--- a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52532-0002.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From 6adc0e3eb74c257ed4e2a23eb4b2774fdb0d67be Mon Sep 17 00:00:00 2001
-From: Ignacio Casal Quinteiro <qignacio@amazon.com>
-Date: Wed, 11 Sep 2024 11:52:11 +0200
-Subject: [PATCH] websocket: process the frame as soon as we read data
-
-Otherwise we can enter in a read loop because we were not
-validating the data until the all the data was read.
-
-Fixes #391
-
-Upstream-Status: Backport [https://gitlab.gnome.org/GNOME/libsoup/-/commit=
/6adc0e3eb74c257ed4e2a23eb4b2774fdb0d67be]
-CVE: CVE-2024-52532
-Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
----
- libsoup/websocket/soup-websocket-connection.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/libsoup/websocket/soup-websocket-connection.c b/libsoup/webso=
cket/soup-websocket-connection.c
-index 2f7d920..df8f67d 100644
---- a/libsoup/websocket/soup-websocket-connection.c
-+++ b/libsoup/websocket/soup-websocket-connection.c
-@@ -1165,9 +1165,9 @@ soup_websocket_connection_read (SoupWebsocketConnect=
ion *self)
- 		}
-=20
- 		priv->incoming->len =3D len + count;
--	} while (count > 0);
-=20
--	process_incoming (self);
-+		process_incoming (self);
-+	} while (count > 0 && !priv->close_sent && !priv->io_closing);
-=20
- 	if (end) {
- 		if (!priv->close_sent || !priv->close_received) {
---=20
-2.25.1
-
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32050.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32050.patch
deleted file mode 100644
index e5a4d747a1..0000000000
--- a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32050.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 30c86c9a284cf6f366ac87df0bca3e18a5de8671 Mon Sep 17 00:00:00 2001
-From: Patrick Griffis <pgriffis@igalia.com>
-Date: Mon, 28 Oct 2024 12:29:48 -0500
-Subject: [PATCH] Fix using int instead of size_t for strcspn return
-
-CVE: CVE-2025-32050
-Upstream-Status: Backport [https://gitlab.gnome.org/GNOME/libsoup/-/commit=
/9bb0a55de55c6940ced811a64fbca82fe93a9323]
-
-Signed-off-by: Changqing Li <changqing.li@windriver.com>
----
- libsoup/soup-headers.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/libsoup/soup-headers.c b/libsoup/soup-headers.c
-index 5fb32c2..52ef2ec 100644
---- a/libsoup/soup-headers.c
-+++ b/libsoup/soup-headers.c
-@@ -906,7 +906,7 @@ append_param_quoted (GString    *string,
- 		     const char *name,
- 		     const char *value)
- {
--	int len;
-+	gsize len;
-=20
- 	g_string_append (string, name);
- 	g_string_append (string, "=3D\"");
---=20
-2.34.1
-
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32051-1.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32051-1.patch
deleted file mode 100644
index efeda48b11..0000000000
--- a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32051-1.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From dc5db30989f385303c79ec3188c52e33f6f5886e Mon Sep 17 00:00:00 2001
-From: Ar Jun <pkillarjun@protonmail.com>
-Date: Sat, 16 Nov 2024 11:50:09 -0600
-Subject: [PATCH 1/2] Fix possible NULL deref in soup_uri_decode_data_uri
-
-CVE: CVE-2025-32051
-Upstream-Status: Backport [https://gitlab.gnome.org/GNOME/libsoup/-/commit=
/0713ba4a719da938dc8facc89fca99cd0aa3069f]
-
-Signed-off-by: Changqing Li <changqing.li@windriver.com>
----
- libsoup/soup-uri-utils.c | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/libsoup/soup-uri-utils.c b/libsoup/soup-uri-utils.c
-index be2b79b..0251279 100644
---- a/libsoup/soup-uri-utils.c
-+++ b/libsoup/soup-uri-utils.c
-@@ -303,6 +303,8 @@ soup_uri_decode_data_uri (const char *uri,
-=20
-         uri_string =3D g_uri_to_string (soup_uri);
-         g_uri_unref (soup_uri);
-+        if (!uri_string)
-+                return NULL;
-=20
-         start =3D uri_string + 5;
-         comma =3D strchr (start, ',');
---=20
-2.34.1
-
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32051-2.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32051-2.patch
deleted file mode 100644
index 24c184bb86..0000000000
--- a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32051-2.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From 7d1557a60145927806c88d321e8322a9d9f49bb2 Mon Sep 17 00:00:00 2001
-From: Patrick Griffis <pgriffis@igalia.com>
-Date: Fri, 22 Nov 2024 13:39:51 -0600
-Subject: [PATCH 2/2] soup_uri_decode_data_uri(): Handle URIs with a path
- starting with //
-
-CVE: CVE-2025-32051
-Upstream-Status: Backport [https://gitlab.gnome.org/GNOME/libsoup/-/commit=
/79cfd65c9bd8024cd45dd725c284766329873709]
-
-Signed-off-by: Changqing Li <changqing.li@windriver.com>
----
- libsoup/soup-uri-utils.c | 8 ++++++++
- tests/uri-parsing-test.c | 2 ++
- 2 files changed, 10 insertions(+)
-
-diff --git a/libsoup/soup-uri-utils.c b/libsoup/soup-uri-utils.c
-index 0251279..1ff11cd 100644
---- a/libsoup/soup-uri-utils.c
-+++ b/libsoup/soup-uri-utils.c
-@@ -286,6 +286,7 @@ soup_uri_decode_data_uri (const char *uri,
-         gboolean base64 =3D FALSE;
-         char *uri_string;
-         GBytes *bytes;
-+        const char *path;
-=20
-         g_return_val_if_fail (uri !=3D NULL, NULL);
-=20
-@@ -301,6 +302,13 @@ soup_uri_decode_data_uri (const char *uri,
-         if (content_type)
-                 *content_type =3D NULL;
-=20
-+        /* g_uri_to_string() is picky about paths that start with `//` an=
d will assert. */
-+        path =3D g_uri_get_path (soup_uri);
-+        if (path[0] =3D=3D '/' && path[1] =3D=3D '/') {
-+                g_uri_unref (soup_uri);
-+                return NULL;
-+        }
-+
-         uri_string =3D g_uri_to_string (soup_uri);
-         g_uri_unref (soup_uri);
-         if (!uri_string)
-diff --git a/tests/uri-parsing-test.c b/tests/uri-parsing-test.c
-index 1f16273..418391e 100644
---- a/tests/uri-parsing-test.c
-+++ b/tests/uri-parsing-test.c
-@@ -141,6 +141,8 @@ static struct {
-         { "data:text/plain;base64,aGVsbG8=3D", "hello", "text/plain" },
-         { "data:text/plain;base64,invalid=3D", "", "text/plain" },
-         { "data:,", "", CONTENT_TYPE_DEFAULT },
-+        { "data:.///", NULL, NULL },
-+        { "data:/.//", NULL, NULL },
- };
-=20
- static void
---=20
-2.34.1
-
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32052.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32052.patch
deleted file mode 100644
index 78b712070b..0000000000
--- a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32052.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 779bcb279b1dc4eb8bcb22c5e727b1174630c3fc Mon Sep 17 00:00:00 2001
-From: Patrick Griffis <pgriffis@igalia.com>
-Date: Sat, 16 Nov 2024 12:07:30 -0600
-Subject: [PATCH] Fix heap buffer overflow in soup_content_sniffer_sniff
-
-Co-Author: Ar Jun <pkillarjun@protonmail.com>
-
-CVE: CVE-2025-32052
-Upstream-Status: Backport [https://gitlab.gnome.org/GNOME/libsoup/-/commit=
/f182429e5b1fc034050510da20c93256c4fa9652]
-
-Signed-off-by: Changqing Li <changqing.li@windriver.com>
----
- libsoup/content-sniffer/soup-content-sniffer.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/libsoup/content-sniffer/soup-content-sniffer.c b/libsoup/cont=
ent-sniffer/soup-content-sniffer.c
-index 23d5aaa..aeee2e2 100644
---- a/libsoup/content-sniffer/soup-content-sniffer.c
-+++ b/libsoup/content-sniffer/soup-content-sniffer.c
-@@ -529,7 +529,7 @@ sniff_unknown (SoupContentSniffer *sniffer, GBytes *bu=
ffer,
- 			guint index_pattern =3D 0;
- 			gboolean skip_row =3D FALSE;
-=20
--			while ((index_stream < resource_length) &&
-+			while ((index_stream < resource_length - 1) &&
- 			       (index_pattern <=3D type_row->pattern_length)) {
- 				/* Skip insignificant white space ("WS" in the spec) */
- 				if (type_row->pattern[index_pattern] =3D=3D ' ') {
---=20
-2.34.1
-
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32053.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32053.patch
deleted file mode 100644
index 93fa69e06c..0000000000
--- a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32053.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From 819dbc0fcf174b8182cdb279f7be15ea1cde649f Mon Sep 17 00:00:00 2001
-From: Ar Jun <pkillarjun@protonmail.com>
-Date: Mon, 18 Nov 2024 14:59:51 -0600
-Subject: [PATCH] Fix heap buffer overflow in
- soup-content-sniffer.c:sniff_feed_or_html()
-
-CVE: CVE-2025-32053
-Upstream-Status: Backport
-[https://gitlab.gnome.org/GNOME/libsoup/-/commit/eaed42ca8d40cd9ab63764e3d=
63641180505f40a]
-
-Signed-off-by: Changqing Li <changqing.li@windriver.com>
----
- libsoup/content-sniffer/soup-content-sniffer.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/libsoup/content-sniffer/soup-content-sniffer.c b/libsoup/cont=
ent-sniffer/soup-content-sniffer.c
-index 2351c3f..23d5aaa 100644
---- a/libsoup/content-sniffer/soup-content-sniffer.c
-+++ b/libsoup/content-sniffer/soup-content-sniffer.c
-@@ -646,7 +646,7 @@ skip_insignificant_space (const char *resource, int *p=
os, int resource_length)
- 	       (resource[*pos] =3D=3D '\x0D')) {
- 		*pos =3D *pos + 1;
-=20
--		if (*pos > resource_length)
-+		if (*pos >=3D resource_length)
- 			return TRUE;
- 	}
-=20
-@@ -709,7 +709,7 @@ sniff_feed_or_html (SoupContentSniffer *sniffer, GByte=
s *buffer)
- 		do {
- 			pos++;
-=20
--			if (pos > resource_length)
-+			if ((pos + 1) > resource_length)
- 				goto text_html;
- 		} while (resource[pos] !=3D '>');
-=20
---=20
-2.34.1
-
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52530.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2024-52530.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52530.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2024-52530.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52531-1.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2024-52531-1.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52531-1.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2024-52531-1.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52531-2.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2024-52531-2.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-52531-2.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2024-52531-2.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-11021.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-11021.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-11021.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-11021.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-12105.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-12105.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-12105.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-12105.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-14523.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-14523.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-14523.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-14523.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-2784.patch=
 b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-2784.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-2784.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-2784.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32049-1.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32049-1.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32049-1.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32049-1.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32049-2.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32049-2.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32049-2.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32049-2.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32049-3.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32049-3.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32049-3.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32049-3.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32049-4.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32049-4.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32049-4.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32049-4.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32906-1.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32906-1.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32906-1.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32906-1.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32906-2.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32906-2.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32906-2.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32906-2.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32907-1.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32907-1.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32907-1.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32907-1.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32907-2.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32907-2.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32907-2.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32907-2.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32908-1.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32908-1.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32908-1.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32908-1.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32908-2.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32908-2.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32908-2.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32908-2.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32909.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32909.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32909.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32909.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32910-1.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32910-1.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32910-1.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32910-1.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32910-2.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32910-2.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32910-2.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32910-2.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32910-3.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32910-3.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32910-3.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32910-3.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32911_CVE-=
2025-32913-1.patch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32=
911_CVE-2025-32913-1.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32911_CVE-2=
025-32913-1.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32911_CVE-202=
5-32913-1.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32911_CVE-=
2025-32913-2.patch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32=
911_CVE-2025-32913-2.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32911_CVE-2=
025-32913-2.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32911_CVE-202=
5-32913-2.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32912-1.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32912-1.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32912-1.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32912-1.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32912-2.pa=
tch b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32912-2.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32912-2.pat=
ch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32912-2.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32914.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32914.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-32914.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-32914.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-4476.patch=
 b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-4476.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-4476.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-4476.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-46420.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-46420.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-46420.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-46420.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-46421.patc=
h b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-46421.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-46421.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-46421.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-4945.patch=
 b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-4945.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-4945.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-4945.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-4948.patch=
 b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-4948.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-4948.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-4948.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-4969.patch=
 b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-4969.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-4969.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2025-4969.patch
diff --git a/meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2026-2369.patch=
 b/meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2026-2369.patch
similarity index 100%
rename from meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2026-2369.patch
rename to meta/recipes-support/libsoup/libsoup-3.4.5/CVE-2026-2369.patch
diff --git a/meta/recipes-support/libsoup/libsoup_3.4.4.bb b/meta/recipes-s=
upport/libsoup/libsoup_3.4.5.bb
similarity index 89%
rename from meta/recipes-support/libsoup/libsoup_3.4.4.bb
rename to meta/recipes-support/libsoup/libsoup_3.4.5.bb
index 15164d940c..b9846276a5 100644
--- a/meta/recipes-support/libsoup/libsoup_3.4.4.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.4.5.bb
@@ -12,12 +12,9 @@ DEPENDS =3D "glib-2.0 glib-2.0-native libxml2 sqlite3 li=
bpsl nghttp2"
 SHRT_VER =3D "${@d.getVar('PV').split('.')[0]}.${@d.getVar('PV').split('.'=
)[1]}"
=20
 SRC_URI =3D "${GNOME_MIRROR}/libsoup/${SHRT_VER}/libsoup-${PV}.tar.xz \
-           file://CVE-2024-52532-0001.patch \
-           file://CVE-2024-52532-0002.patch \
            file://CVE-2024-52530.patch \
            file://CVE-2024-52531-1.patch \
            file://CVE-2024-52531-2.patch \
-           file://CVE-2024-52531-3.patch \
            file://CVE-2025-32910-1.patch \
            file://CVE-2025-32910-2.patch \
            file://CVE-2025-32910-3.patch \
@@ -36,11 +33,6 @@ SRC_URI =3D "${GNOME_MIRROR}/libsoup/${SHRT_VER}/libsoup=
-${PV}.tar.xz \
            file://CVE-2025-32908-2.patch \
            file://CVE-2025-32907-1.patch \
            file://CVE-2025-32907-2.patch \
-           file://CVE-2025-32053.patch \
-           file://CVE-2025-32052.patch \
-           file://CVE-2025-32051-1.patch \
-           file://CVE-2025-32051-2.patch \
-           file://CVE-2025-32050.patch \
            file://CVE-2025-46421.patch \
            file://CVE-2025-4948.patch \
            file://CVE-2025-2784.patch \
@@ -54,7 +46,7 @@ SRC_URI =3D "${GNOME_MIRROR}/libsoup/${SHRT_VER}/libsoup-=
${PV}.tar.xz \
            file://CVE-2025-11021.patch \
            file://CVE-2026-2369.patch \
 "
-SRC_URI[sha256sum] =3D "291c67725f36ed90ea43efff25064b69c5a2d1981488477c05=
c481a3b4b0c5aa"
+SRC_URI[sha256sum] =3D "b7ac0ad53b596d1c4c50752bbf6ba302fd0797d54dc809c1ac=
32a0326bdddfa2"
=20
 PROVIDES =3D "libsoup-3.0"
 CVE_PRODUCT =3D "libsoup"

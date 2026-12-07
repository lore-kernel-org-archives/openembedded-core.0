Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10852.1796625153443188530
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:32:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=YqkSaj9D;
 spf=pass (domain: est.tech, ip: 52.101.66.28, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JhFE5fa4hxZHfyhjq0CSGfD9HzQxiABGx0El/uTqQmGpiZ/qCPR/rzuCg3RKyJnDGz4Doe2jP34iRQDGM0pr92Se1fYZuPA/nsv8VBwnB6Xw0AzBIdxcy2d+1/iD2OarUPBY4Bi89b2fVrkSGzJIvV3bplCJn+j/T27NStaftbOgR0ZNGL8YNCuvEZwz8H0oZnQnnMJUuVMvn/9yD9mHlOk76FyH954b/HQ7Reg7dKAcl3i+G0Go53CxpcuzSkySFv4j/4BLgN0TU6PbYCuEREYkmbYikpqoiXnHRXeGyYW5xjGkaZlaZtMlNa8kWImuO7sKqR5maqXX2kqD/Y4G4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fKHJ1EmBlZl17C5Uqx8ZGhinaPMCObowIZ8z/yExZ1k=;
 b=hz/4089+oYMJ5bMB0epb0sHDXLCiyB3laxOo/f6iB+pCLoJMKuKxQqpi1x1c60xlORFWYi0Eol+/TiMzQcK9APPGD6CcmbS41uNINCLqx2Tp1R5oYpy5car9Z+tsx/2Tx753UmM3KUei/HS21Ym8Z00s4aZJfQ1BAlRs47DzlixF1RBOF/6Mga1YJe5NhH8ik0P8tvCx0ZnG5P2sDejzCRj2CuMkg8rAxdnJbYiByvOXnww0FoCvVS/I3nAAAT1UEz22BIwf7HrRbvrczMpfrGYm9ArYAzcyLo3rRS+/kgKFURVjUUDzIXgZIwi4ZkcImjeLqiIRk3xBrmoLCqzEjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fKHJ1EmBlZl17C5Uqx8ZGhinaPMCObowIZ8z/yExZ1k=;
 b=YqkSaj9DfG3O7CGVkYMz/Np08Wgzc3ULwH9LWa/9uD2CBAGam2qyxScweioxjoA5PtA5H3qQu/MRXxrwuf+LfR9oB2WUDzqcuAJqXSlzc77vL4HI7bww4UOUH5qzKuSsqQ0pUOxAl1v+KarExlMYceQ3yIWCkZTElBnUX3XCLnt1LfakZKHea/JwS02FR4bON75ykpo157mel7jxiPrDE2jwrK9FNrOqzu4OC2BAYpqPHqIBFmf8h4eQWIB2+RNtApouU5Cx1oGLuI81RGxaWevljaLve7jy8MNSCKwB/1Sda1i/ZVWYmzoM3Gzb6U1I8nCjLn1B6noGGSm87fWqlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV1P189MB2084.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 06:32:28 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:32:28 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 6/9] puzzles: upgrade to 8291b0109dbc5d67042dea5b280dbb9905466bc1
Date: Mon,  7 Dec 2026 07:32:11 +0100
Message-ID: <20261207063214.5535-7-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
References: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0351.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::12) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV1P189MB2084:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0ee6a280-7b0d-4b93-8a09-4b980130c17d
request-id: f0c6ea86-9729-4636-ff06-08df542bdd3a
X-MS-Office365-Filtering-Correlation-Id: f0c6ea86-9729-4636-ff06-08df542bdd3a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|11063799006|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: qVovNObeeg8W+Kk7Z3apYK9p8p9Roq+HyjP1+Oqko75GHf5heH5hcT6laXP5WRCAOeu8lbkDOyCS2rZi+Dkl9FxN1HpiS368v1BBk0dGfkWS5D3eY4ls/u50uY7RZHPhYg8Mctu4/uJV/R3TaggurHAEfp8M5UVjFJ3TCLjaizh7p3PHWd7dQtA92hEJm0abRh+42oe8jiaEoV2YujEAF4feBJ76FttziguprvED3UgDVTvfQJUKF0ttIRIYhSY4c4csGDWGhcg+FZ5+N3xFVf/CXqFPXptfKwemVa/h0Zlr5a2/1Vt+izUly6ka7NnlZGn4NMdrddygSRxd0tXWM4SrpH1+vViFQ+o3oCjNfNgNUoHBMmxCLShpWX7iPsqe8Z/eHOKpz6OIYwUekrDTM5z8ym92OUGwEut2INKU7FINiBR0KfGFpVzOzmSIH01qcgDxpJ9ihKir4dwuH6M6UXtfs68nFT4mUvMoKSOVpZ4IHHPKuzYdQ8Er0IAbStNeDtrRa12Bad8jewXQ/wVPBUZfn0FsKXvWFBxyfvleuh82C/0M9yIkvaaAKrehxQl20m5Gxd8IEcDqC8sNAEz1Yvryw/J67BJYhrURF5gII+OubG2FRuV4FIcmGkyvw+v0ICATWLTK1p2Z/WNY5AwJOGTJZlTVXic22Wzt1YH9fcQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/7ei3mcI+giI3/UGPTb6RuNw2L9HjPSOpqe+5YyScvMhucpyh3gdWmq/F3aa?=
 =?us-ascii?Q?qJR8XmJqWLCOGYFa331/hFM6vasJGLl/dbqk2WzqHyqe7mI+PIDPhiYW3d7B?=
 =?us-ascii?Q?xAkMktQPIeq6oOgmZm7svpFyKHflIZHKsZ0HrjobzisdT0g0RQgmFX6S6QO4?=
 =?us-ascii?Q?v/W8LLbvapouLR7jS/wAV3QfBWuP7E/QfP2zQd7hrHWHh2WYk/nPrrVM9Sc7?=
 =?us-ascii?Q?PZDNtyNiTnU5oNckPU4u3sD6NvNOrI5mtNTd4j7q4+airlYRECpJj3iM4Zn8?=
 =?us-ascii?Q?6KNfZXqhKqNdCptOC3CObGKnFNFx/Tf6Z6vZdMh6NxeTZle1FWHuYyawFHbb?=
 =?us-ascii?Q?RgSP3kXQ5ms+lWnhXKos7tozl5dvMXFNgd3aivX6UXi9/mgVeqC9t1b2V8lS?=
 =?us-ascii?Q?rRp2C4CRYe2QMUZbRnKYkfBtzHjhVsIkU6Jmy5Xni2YwCxtN3WwVVEe8i/RX?=
 =?us-ascii?Q?esikyhuRlJSBjH24gvVlLg6mNblQq8LF/s/bpwUCdG8ETzHuhvYV+9MuL3Ro?=
 =?us-ascii?Q?128nYbgWwnzzGMXygWBiyS9GrS6LW/A/cD85oEXEJDsBaLs12JCmsWQq4YOP?=
 =?us-ascii?Q?6aovxAqonty1nu9Ri7kUZ2M4pQ8UdIqbNAOlQyWSvIrksPAIqYoKrsfJr4Hd?=
 =?us-ascii?Q?0FosX/M/LhBwjgGMHmxnkd0CvTI3ocnvKobCNy/aVqnban8WxCANqxZbu+Lt?=
 =?us-ascii?Q?ta03UEUkLMpPFPQZrr168tNelBFcItsaS+3vKmQUaJJD3B43Mya3dbQo/J77?=
 =?us-ascii?Q?2CoZeIyjKMaYw18vHvxV0yTZrieMJDgXtjFeZgcfJYiahR4bqvPCA6dq6+JL?=
 =?us-ascii?Q?4KOW8h98/bXDQtrs9Ch9gs+Bhmkv1r76h2VRXj8dHbQXfvG6un2eD58V290P?=
 =?us-ascii?Q?xm5f+CSQpUcFWPnVmu/Bxy4xmmw8o2UIvl+/oRPiOb0FQKMN6ZwZkSKOuutL?=
 =?us-ascii?Q?UHa0k+Jjga64clq3SuFtX4der92yevxnBAm7dj8F3+lIGVR5PnsO99FRrVkL?=
 =?us-ascii?Q?UwNQRjahKwWkkdmCoZ0SmGN7dFqbTylIFIpVrtBE6abo6YuPqWRGAP6xPDar?=
 =?us-ascii?Q?28A0y29NhkhtuloYibquMX3YkePB3+TK2HKYJa2piQnld89PuLATDiZ/HJmx?=
 =?us-ascii?Q?Qh0GnHslOXkFPweKtxWCyROaq2It/QyOJ/rMfJw4zOzFI1q271J+OKxWtO69?=
 =?us-ascii?Q?J33qoYk3IL6mbXde4QliVd2FoVNIhDhVyPCjhF8hi9zacVRGcnGeytQoHoYF?=
 =?us-ascii?Q?qhiNbRicCMqjbjaOKWK1qR49SC6FZwhFGQTXTs1VM/D5p4mH+K2TiJ6efWAN?=
 =?us-ascii?Q?GgmJlyvk3cFh1VBmH3u3eFkk+Td0OCO11eeNOmq5gabj8zBGUsqlngL68WDK?=
 =?us-ascii?Q?mT3UQE/NwCkQlsdV7MTz7dtrnqFpPQMS4MycJ1cKRBL+uu7biPw/dFBLjWGC?=
 =?us-ascii?Q?ebBUfT+KEIckqNz8SgwBg5tp6C/DAO5BVJS1lEGABBxoOl3Zou1aeveKJkg8?=
 =?us-ascii?Q?Ho85b39vQh+teRlhIoG9QOjxJ00Mkan6sEc8/4/ww0kiyoyrKyQqnBdQChM7?=
 =?us-ascii?Q?Lf/iTN74AocCkFsssJUZmyxLojzGj6w80DfreeswivT4sMSRAAUx9x+stD6Z?=
 =?us-ascii?Q?HppdBsl09wi17737ynY91xV+bl3VGx8f2ie0MZIMXWZhifHNo6XaRzWu5nEm?=
 =?us-ascii?Q?BSf3D2cVcHPUnleuKPuVrBKxpqbMZYH5phoHwcb+OV6XrCACwOfr9X1hgLWB?=
 =?us-ascii?Q?SGvFFGnNLw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f0c6ea86-9729-4636-ff06-08df542bdd3a
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:32:28.3927
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jlY1q5dWEoyg8NPQ0qIT9sKlQZ2c6o1kw3Je+MjCevjop+Dj2HEsqbJXSCY/rz24gcsa0A/vdbc9Jg53NJBcVYzjpGLMWWpGeFa93McoZo8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2084
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 06:32:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252171

Merge minor fixes from Jonas K=C3=B6lker.
Fix a grammar nit in interpret_move() documentation.
Document bounds of `\S{backend-fetch-preset}` a shade more precisely
Test `midend_text_format` from `fuzzpuzz.c`
Fix compile error when including `matching.h` before `puzzles.h`
Fix a "correctly spelled" wrong word in a comment in `solo.c`
Fix memory leaks in `newgame_undo_deserialise_check` in `midend.c`
Fix memory leak in `gtk.c` when failing to load preferences
Fix `MOVE_UNUSED` vs. `MOVE_NO_EFFECT` documentation in `devel.but`

Mines: add a user preference for question marks.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-sato/puzzles/puzzles_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-sato/puzzles/puzzles_git.bb b/meta/recipes-sato/p=
uzzles/puzzles_git.bb
index d707cdb0c2..34d7a3e34b 100644
--- a/meta/recipes-sato/puzzles/puzzles_git.bb
+++ b/meta/recipes-sato/puzzles/puzzles_git.bb
@@ -10,7 +10,7 @@ REQUIRED_DISTRO_FEATURES =3D "x11"
 SRC_URI =3D "git://git.tartarus.org/simon/puzzles.git;branch=3Dmain;protoc=
ol=3Dhttps"
=20
 UPSTREAM_CHECK_COMMITS =3D "1"
-SRCREV =3D "ea09098d71db949351437eba1920033d3a08f491"
+SRCREV =3D "8291b0109dbc5d67042dea5b280dbb9905466bc1"
 PE =3D "2"
 PV =3D "0.0+git"
=20

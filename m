Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.22])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10851.1796625151070225238
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:32:31 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=YeWObPjx;
 spf=pass (domain: est.tech, ip: 52.101.66.22, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dkqu/lzs6Tz3TMXQRLmKaYg18vilLnz+nqZEVwwQ+s85ULo4glxYOy/laAmlntkHN4lhDK/d/Vhm353svWBPN9ZVh1TPZqNxmZGBuTPvF9XClCAoa7OfaycCox8qQ/8A08H5KE9MSXvuxmc4HlMKQNDiu64Z8dFQC7HwFI1lwyK+yYO3MoJnYMDPOTAEXXP4//Cu+71XM/aGxY2BCTMafhjIf966kOZGYMnChUSnA5Yh3cQ9liVaL6kORJ5kK3kdcq7a3BDYhOQpHwbp4MvG1fS5I/FjxAJwp93TZlZLXN8ejTOrSjbCaoGJtfxQZhlynB0o2UykC1Hn/+YVy0h+qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hOABWJNt/bxQKf/23YmtjB3FEVt7t3Ui4vB5qU09Mzo=;
 b=Nj7eCbhzH0Ufy/2oWp82OnvBDxMvTIXT6O8Ql9bLiotA9GDXSKfXHEQtR0x4Ik+LcFKexe3H09KRIdVVsDrlfvCCl3JcVVsvCxLKvYaH5dud5zRZs9HMIJXCKEwVq/0Y5F4HZK/tu7HI85kctFHyGJkyC7ZEiGOtmoy5ASuhGL1Xhc7ss4wmHmholrCGhtwSll6Ggpq4aB3AfoHz9D0oG9rSyx5e4A75i/0dhQ9eMgfM4bguI9tkl8Zk4p9dnOLqTI3+cXSleTX/IsBtbBNnG9PUWMUvWuNVCtXU8GfF5kQ7fu6LSynyWIt85MAx+3NUwjEuE33bYpjZLoMKw8qH0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hOABWJNt/bxQKf/23YmtjB3FEVt7t3Ui4vB5qU09Mzo=;
 b=YeWObPjx7dgyvESsy6Ln5h75jtpuHmLL8mJakv3tVRF223gUb5gBSYV100C3ljHpM9jYUah/XPzG69ofFL+UtEi9ejbh9WftD+VAdMpd4mPay5QdnXFzR4hu2YQfveYtgzu+gx9nLGKLH2VH57fBaaWLq2zU+DWe9GnHk7KswNQXJo8FCspc4wD39xGFUBA8Vg+RWbP+ax/uxQKwxzU9PD2TLa60ja+5Dn0xgwdkXjho73xfJQ/yCK8Wfe0YGxaE+StEt0AYRLAMt0Cp4NXQnsB/EB+uPz3BgI0VjeL3IInavL9mBx/rUFnl7C3sp9TE8MGhxqC32jajqowSEtifSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI6PPF501072069.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec
 2026 06:32:26 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:32:26 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 5/9] libksba: upgrade 1.8.1 -> 1.9.1
Date: Mon,  7 Dec 2026 07:32:10 +0100
Message-ID: <20261207063214.5535-6-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
References: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2P251CA0006.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:10:230::7) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI6PPF501072069:EE_
X-MS-PublicTrafficType: Email
client-request-id: 90c359dc-f477-4baa-aec6-871344cdb6d6
request-id: 6d228cf6-0892-4aad-2f5f-08df542bdc49
X-MS-Office365-Filtering-Correlation-Id: 6d228cf6-0892-4aad-2f5f-08df542bdc49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|6133799003|22082099003|18002099003|3023799007|10067099003|56012099006|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261102124527099003|261102123227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: wlpvqFBCBv9UJRuc42+bXw/1bJnlAtBHYSGx4za1AGar+4XbrIPcnzGp6/93Oo37PaXXGzs7Qb3h459xVr2+3O3KTwxVnkiOI+0f67b27Zp/BmSTN7osOSvSVDYMtBJjbQVhDpcgAB8yBFuy/F3HHwa3wgr+ru5BVXo4KJot1Z/os9YJDzdTKwN3CDAE+erKmdU0pEdwUS3J4iSiHmSLWUaqj9jALvacciZxvFTvRWJUmi2PkG+qV9FzZHVaB/0pQEy3CdcWdzMl77l0Ur/gmFg/lW/Mj4XyCkMz1PScBaWqaDW7ezKjqKl6gakUqmAvsVincEJxvLlRk+aXl9xYeE95PAad9LLLgUtOKJrXmxHnnED5DAn7elf8AaIgx82bGqMqpADoNR7fHeMkJQYvEtPjZAJJDYLWxxYGcQa1ylSykL6ke4VJsxN5bY4nkejaUlpQOJiKKafZ1DYeHjorJCiSipjZQjAjvYMS+pq2hEdJPhekM3ICXvM4l9/5uuGxJhVxHLhwGj/hwSXuP4l2I71nDCx6/bLwHFLjr0UT97cAQ8KnSxRL+ZlH+Hxai0V1ZjH/HOyBqJgKhL1K+Dh/6jnsEJssgNyJDPz960GlkCQUaCRI/i/qMAGr/7i9uZot
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102124527099003)(261102123227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mAfvGLouqiJSssaejwSHsj1jYgInpzG9Wiscu0WZcsxeY/WMbGzJxyO3Pdmz?=
 =?us-ascii?Q?H6rUtGFZByZDMPPVkjjzp6d1k4JoBKfYMCAn/tHnBnOo5M2g4/Zfv3uahy5E?=
 =?us-ascii?Q?5rr+EWkVSngCKguvNAtU7ROvnhZTAWz/BP430ltPgt8sHvxEi8wRbQDFbG8f?=
 =?us-ascii?Q?5rzbo7RCBfF7edyFWHzE3EB+GqO5O+iFBLxWH0fPlEyqGVuezyu8sn7V1p++?=
 =?us-ascii?Q?2LOKITPcZ8new3qbd2iQao2cteS3U/bU72LrEJb70KDiYGGoeYplyt83EG0l?=
 =?us-ascii?Q?Ms4HCuDDMrclLbMB0ylXqxqTIeB1mICL+S7WxRiv1yyCiFdBeB2T+6VgWNdS?=
 =?us-ascii?Q?vUvJTxeUeSwA2OLYq+vsvrugD5B4lkadXuF3+NPnK2k/FECoKIz8LB5xWUHB?=
 =?us-ascii?Q?koKddaDaLwrAMe4k0Lbki/f/sdjVuF4lvLzyDEPu9RDs9yDQBDb6HNCd1f72?=
 =?us-ascii?Q?1M1iZ1jOLGYXglqfSNLM5/ozx3NtiSdy2am6xdsZWxzLF3IYX6/AcKV53SRM?=
 =?us-ascii?Q?boRqFLL/ejX7GWjQ8IqhJVnXGsiGOZwzHUc/4F8KEW4gVRiiaAAwN74q8ALV?=
 =?us-ascii?Q?uhHR2z9P4O06C2vGTUoiAiusQn2cruwufTalvhIURC2r/BooOOkmyaR+JCLO?=
 =?us-ascii?Q?4zYTsKFKfPnejXxpQcopPwhbdj2kwvCGV0kNzd1Ue1ElRJ2f1ZF+wIS5aZZw?=
 =?us-ascii?Q?Hyv7h7BrR4zmQ5cFbITwyfywVgjvDdglupC7yDc9hW23R5dfGqb1p8AvVB0e?=
 =?us-ascii?Q?LrU50anM154sCacZVi/VR7WneEWfuJEVdX5Y+POavCxSUsibn+K0OhZqL2pi?=
 =?us-ascii?Q?mIxTs8pXEQ5j9Tn/ldbGdBDF6tLKBWzapqr7BggwoOzLLOaJEM9o2rrVoPe0?=
 =?us-ascii?Q?gPizBZeVwwqHMiXpMVlxDu0mMGGeApn09dbJp72tJqwZ+fJoAXTrtiUY8CZc?=
 =?us-ascii?Q?hZnquY8T+nd2a+Yqisq8neM4WJ7NVg9ptkDywmNcP/RKn+Tnhu7uv5tXIBeS?=
 =?us-ascii?Q?gSQ4jpbv15vc7K2lHV/wPMT246BD/4SC9gZvXmhUIND4e/AVDbPZY1P/q5eS?=
 =?us-ascii?Q?3iKmP8CPrzfn1eVCaP1gD1gNas8jEQMtcN8hSwAqbjaD9Wc1H+ngWhd7xG1j?=
 =?us-ascii?Q?YrqaB0IExnuAip7PjLFP5ahi90iwXdHptrI3qLTWlE8sCdw7umxRJkYwskDU?=
 =?us-ascii?Q?BM9pIjjOocJlR8UbRzG8gBez7kNVhIhUE3A1NQ6T/yDQwjsEykSfhZPigsBN?=
 =?us-ascii?Q?5bUmpQ+0xfT6HjBm6QsoC/yLw7+OBK+zcqLcw56LkYTs3TLfeZaf3ghXfyw+?=
 =?us-ascii?Q?QvAWYjdmxzUol4aMRKJGwOGNSPUKwxDQ73pR7ftGrV8MsPU+jI8q3lE1gWc6?=
 =?us-ascii?Q?zNP7wkuXHQC6NNvXEdg5uMAq7w2IO41M291Tj3O9J4gNx5clUMW2yrAgd9DQ?=
 =?us-ascii?Q?9TuF0+4s3P1D+8O3XKRGoJRe6WqjDssg1vPm3sBG62AcDJDwNg5xiwm1bQBF?=
 =?us-ascii?Q?nwgZVJdlYxUyq6QFWnHboERTmAVkvdEuMQgLZPXbeBamUdxO6exV2KCpeajr?=
 =?us-ascii?Q?2//t42zIc1Rmz9K6IFB5cLqVYt6v/M1ljPr63HXD+bBWeWdOm24Id/EkpVSN?=
 =?us-ascii?Q?RTzfmVM5H/QufUEFA/FkHCBAyAkgUbhHKSgicfFLXennY4AXGFJvTwcbyLN0?=
 =?us-ascii?Q?JGu0ncE2gqFtsdURan3aU4Y3AnhftlDz5n1v54wEtMwFYBRwN7HnZAx/qfFr?=
 =?us-ascii?Q?GOWZlgICgQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d228cf6-0892-4aad-2f5f-08df542bdc49
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:32:26.7389
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9TCE9ngKRD8HG9GrACn/Z0hd6FR+qYAAV7EkwO3SFvLkVVURQuSH++DipL7d3UAM3MrFDeQwcebBLptR3r6q7R5rHTNT3gQ2Iz2BoZHz6oo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPF501072069
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 06:32:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252170
Content-Type: text/plain; charset="utf-8"

Release 1.9.1.
Release 1.9.0.
Add support to create a composite ML-KEM certificate.
Add a sample certificate for Composite ML-KEM.
Add flags to Ed25519 and Curve25519 public keys.
Fix append_ucs2_value.
Support writing composite ML-KEM enrypted data.
Make the new DN parser usable for non-standalone DNs.
Improve the DN parser.
New function ksba_parser_get_tag.
Minor code refactoring for the DN parser.
Fix getting composite ML-KEM keyinfo.
Fix an assertion failure in parsing an OCSP response.
New function ksba_cms_verbosity.
New API ksba_cms_get_recp_ident and support composite ML-KEM.
Add new helper functions and replace some code.
New set of public functions to parse DER data.
Allow ML-DSA CMS signature creation.
Add support ML-DSA as specified by RFC-9881.
Fix _ksba_asn_expand_tree with cache table.
Fix cleanup with release_ocsp_extensions.
Fix attribute to string for UCS4 and UCS2.
Fix attribute to string OOB for UCS2 and UCS4.
Fix attribute to string for UCS2 and UCS4 for a space at the end.
Fix attribute to string for escaping a space at the end.

w32: Fix debug format strings.  Fix typo in libksba.def.
build: Use @FGREP@ by configure for ksba-config.

- Update HOMEPAGE

ptest summary:
PASS: cert-basic
PASS: t-cms-parser
PASS: t-crl-parser
PASS: t-der-builder
PASS: t-dnparser
OCSP request of length 105 created
PASS: t-ocsp
PASS: t-oid
PASS: t-reader

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../libksba/libksba/ksba-add-pkgconfig-support.patch          | 2 +-
 .../libksba/{libksba_1.8.1.bb =3D> libksba_1.9.1.bb}            | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)
 rename meta/recipes-support/libksba/{libksba_1.8.1.bb =3D> libksba_1.9.1.b=
b} (92%)

diff --git a/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-suppor=
t.patch b/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.p=
atch
index 1ba19e5c75..2cd8effe76 100644
--- a/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
+++ b/meta/recipes-support/libksba/libksba/ksba-add-pkgconfig-support.patch
@@ -1,4 +1,4 @@
-From 1d1feec71e364aba1fe9e2608f422e8970bd9e9e Mon Sep 17 00:00:00 2001
+From 68044b8c19b4ce165d832f4cba2303e2206b01a9 Mon Sep 17 00:00:00 2001
 From: Chen Qi <Qi.Chen@windriver.com>
 Date: Mon, 3 Dec 2012 18:17:31 +0800
 Subject: [PATCH] libksba: add pkgconfig support
diff --git a/meta/recipes-support/libksba/libksba_1.8.1.bb b/meta/recipes-s=
upport/libksba/libksba_1.9.1.bb
similarity index 92%
rename from meta/recipes-support/libksba/libksba_1.8.1.bb
rename to meta/recipes-support/libksba/libksba_1.9.1.bb
index ce08fe4426..8f66bb2329 100644
--- a/meta/recipes-support/libksba/libksba_1.8.1.bb
+++ b/meta/recipes-support/libksba/libksba_1.9.1.bb
@@ -4,7 +4,7 @@ CMS data and related objects more easy. It provides a highl=
evel interface to \
 the implemented protocols and presents the data in a consistent way. The \
 library does not rely on another cryptographic library but provides \
 hooks for easy integration with Libgcrypt. "
-HOMEPAGE =3D "http://www.gnupg.org/related_software/libksba/"
+HOMEPAGE =3D "https://www.gnupg.org/software/libksba/index.html"
 LICENSE =3D "GPL-3.0-or-later AND (GPL-2.0-or-later OR LGPL-3.0-or-later)"
 LICENSE:${PN} =3D "GPL-2.0-or-later OR LGPL-3.0-or-later"
 LICENSE:${PN}-doc =3D "GPL-3.0-or-later"
@@ -28,7 +28,7 @@ SRC_URI =3D "${GNUPG_MIRROR}/${BPN}/${BPN}-${PV}.tar.bz2 =
\
            file://run-ptest \
            "
=20
-SRC_URI[sha256sum] =3D "c2f84393011827219ae117131dba8e7684c2bed0961eed11b0=
642c2acba440b5"
+SRC_URI[sha256sum] =3D "9afdd398b4a076735e1e7fd29c7f6e7670b6c382aee2d3a55a=
a937b283f43e5b"
=20
 do_configure:prepend () {
 	# Else these could be used in preference to those in aclocal-copy

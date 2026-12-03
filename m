Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.1])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14747.1796307541759927494
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 06:19:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=W955Xkny;
 spf=pass (domain: est.tech, ip: 52.101.70.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cnwheZvTqrlW4iQ09xpkw4DAqyllV34H0u4QN3yFrOzD0uA0qHN0Q+pc6PrI60T4JV6curCs7KFp+rNJl5aGKWH0RsRJFD6N3ipKF90KotmggSA7aTJLphGxOWihbjG4CPsSAkQMM+EivcjLCud2QVe21Iv/wczgRuLldbQRQM3nclWtTxDWWI//ikAJjH7GFUr4JR5YiRbk9MJlPfzrFSgPI/g00+FJGi6FgNEAcuHges53jH/mgbJB9kbYIO5YpgIgjfHn8i/OZcO+4itpR1hOkYyvyoqVUUnKYpnusLEqZ8gxVfTuzDtQz4bH4yG+7mh/LQZZJCCQWElZ2AzZjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DkYS9Sfy8SUCTptjPp6DG14GKuGb8/+o2raoTLl+MO4=;
 b=dJbpO1OZSv+1FHCX9ldGLOBWmLoPju8szZmfmS07sUtKrTHuveWxmcjNgHNCmAjrOAJ3+NfTq0X47OAuCU7HerD3X9oXKwlDIQfehisZ0zJD+miOm9XupVJsWaorZPdAFDUF24GvAAwpF2t+HjP1Ky3EC8jlapVSc7mTWxIp1fdgRjcASr2Y/YAO5rtfL6t6IyqPQ+4oZnSx3w0sLtmWpwpK+zeEtxopEyvJc59BQO02N/5vXiIaTvBY4NX/6HQ7x55OpGbEY4DuIIU7ARAO0Sto1lMN23pdtqHCKIDR/5YG2M1eERsKXLRkFNlTzqiSyySxQMbGBy6Z0Q2Z4bdBMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DkYS9Sfy8SUCTptjPp6DG14GKuGb8/+o2raoTLl+MO4=;
 b=W955XknygD3rvxRJR+pZs4KizBctOggHogOjNZAo8tcJT/XkYarFjukP0k+juGrlGfLG4g3IWZQrr2SQbAqfvyb5pU01lXQ/8SLF+a0c+03S8Mj6HJgVbJ99Ic5mT4oa+jIPelq4Goi6vw9XY45/O+z26L0CmhjeSKSt5iMrml2VCgYxhVaR/OOJOF0XrdXrWwvpFj+QtqQ7lLAhNsSPOZVvpUSA3AyiY+ju3TO73hOqXcy/k1bbyWIKadaCBpnwlv38vkNcQzOezcnG0uKIXP+PFp8taa9nnrYjfobUfs8nVYbyY5y14NUyRMBeisXa5NuOfDflqh6YCxZ15vD84g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DBBP189MB1178.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:1ec::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 14:18:57 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:18:51 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/4] ptest: common PTEST_SKIP mechanism
Date: Thu,  3 Dec 2026 15:18:45 +0100
Message-ID: <20261203141849.81105-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0468.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1aa::23) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DBBP189MB1178:EE_
X-MS-Office365-Filtering-Correlation-Id: 4932ace8-f20d-4fc8-5077-08df51485af8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|18002099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261022115727099003|261022075727099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: dslOZkFXapbEvFFAnpjFTMUaz+TJ4a4J4j4QeGFwZhUYYRvaWTKC8tIAriNr0v1uuRsFANUbaIZ5Mlw02crVMZSFzmQfOfHizLxT0AF44v24UAWdoSjiu+1k3enF/H+ttqFZHACNmiVynm8/EehINZxqz3DMgl0hEtadrD7Rz+DiW0xEsKT3xtcRfPuI3XEE8WePHV4hp1ggSkv2KSRa1dObjuP/HeinUkS01cY+KsnPkc1O692O4Pvb4pamuuSf5C4g0xLcs3bAUEfILW0tC7YdHdNaPDCEOBplvCVJPj+ilIipO4WMH1fUA5sM+akwr6w/mZzHcJiBilJTeIC6637q/OEX8sJwANui94VLZ+QWhq3WmxEhK7AqwvIzLU/I6XR7sXklH2utyg8y+L6wkV0t0e9YZP3g9gpnkWiJ6ZzMgMjMF/cs61LIUMoKk/zq4XcAwd4PPSgc+Ym+5GDuP+WadWTqANGeUZ3fILL1+/S6zF57m4n/iqtE+ICcaJ6rt4kAA1hM8PaVIQFnMORWvDX4xwmV/h4l3u8HeVkuWrnmv9G+G/DKOyvdvEPRgbDO+tMYjLOy6ry5yaWdLUYnB2fPjcG9YMqwkF9EGU0N9pGe6S+iui/84J/zTyoOort1ZNd7GbauHMbV2hsqJcaRC/ecC8IUPtWVqgBAAlUF+Bs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261022115727099003)(261022075727099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LRDARqGw2glfD+tdhRjW2oXZMeb9l93r3zoiCVSsQo3h4wCgbw+2wzoEX/LD?=
 =?us-ascii?Q?Q1EpAPk0Fz4Q1ObpsDELFFLLNgMlDa0a4wZ23QmPa0WGovtAGJV2YGvpwXsN?=
 =?us-ascii?Q?R65LcA2+lBfgZ5EIFXki+JvnmZRNFwQM/Fp/64eZHb/y3n185OliQW7M4B2P?=
 =?us-ascii?Q?OB0gzUJPVLByjmY8EHQRzybcRKyuWAd58YLivU4shodvGYhC9VK9RBb73RQK?=
 =?us-ascii?Q?A5Cl62J0o3hB/jEztH+8brgBaOF5iomW98i/lOO4PhyNYLV5uIauAkyChkYP?=
 =?us-ascii?Q?VAmELEOuS1kOiNuq6hn4WKCTG25yidQqGaIg8psFQioqsCzfUWKexvPfpRqW?=
 =?us-ascii?Q?N7YrXUEyEYE1XLgIElDxFn3oRs9T7q4jKqUQsQ0v6lASMfRm3b6gsYuIn4JC?=
 =?us-ascii?Q?iV94H9z4BsNL9cjUV4sDXBD3OklbKr2uoAbji9joPZsUrQtPF7NnAiBjHOUb?=
 =?us-ascii?Q?BidbcZfwNXXGTfjXw5eiJilQN+KQVc9YoUfsdeVwEdKfnuF2GbsN8qgljeHy?=
 =?us-ascii?Q?YIowFmg2TPHaG0u7K/uX2509jDD3bzhj5evR4i8FUsw/pdxUZizeJxG42ku9?=
 =?us-ascii?Q?zCNKiwDwJofQayxXXVpFDufNAfy1rhsrUOZc3xKmB42onHhUazBPKVNabB0e?=
 =?us-ascii?Q?qcqEX5Bd5K5NJSmXaElKdpDBNyw7cGO4/VUEPi70bTlEF+LTN0TGNZIp5SR5?=
 =?us-ascii?Q?CEAX5jROxsdyJpuMMhbS9t0vrDiFKoxOxIVSyguQXFOhc9gwCe/tk43x4J3p?=
 =?us-ascii?Q?e/gEc5dBlBX6sWoLKOJ5VAlfjOxROZdzrmrLd/oZMvpzSgH5GPVr6DjNgGJp?=
 =?us-ascii?Q?oYqT4U8dOyZhV0lIs0UKais3N0+CaVwcox4KZ0K2L3/tLd97yg5TepU3Ud12?=
 =?us-ascii?Q?ct5DTgy6tYZAdhmiJ84IhBAHtj2fUmeY+1qGHL+FpTnqZDKSIoeFH7utL0+z?=
 =?us-ascii?Q?dGvfjdoaI8tetsNdg9V9o1+4rf9F/KfrumvPTQ9qRNOhMf3Rh8VZqHZgoXiI?=
 =?us-ascii?Q?RkFxz5kN4TETE/e5huP6BRvhvK/Mlq7j4rmy3lreAGe6+TxL5sjUXGfT5kSp?=
 =?us-ascii?Q?efeJyKG2jq/rBi7FYmZoWAHQ0ZNl5KTayEMwSh4jS1oakP7JsWoju2sScZIu?=
 =?us-ascii?Q?s3vTzuLNKifiPxSUIt75qr5Z4SBiWyqCxK1QAy63/1iMio3X/m8RhuP/Ytyr?=
 =?us-ascii?Q?o9qsvICLmIzVUzoIzC4gYhQ6AoASCS6oLNH3oMyTV510VZPG1EplD9MCHRRY?=
 =?us-ascii?Q?bBnJeW35bki/V6zrPFUVjjgQ2xugu9GwFsQcJB7Qg8CRrNnvhnSaWjAS4mW4?=
 =?us-ascii?Q?gBIofAbP2p2l32R1ZQGnxXbOdloWb5oQTDuEWyrvajXfr1nX9/IAvLGBVajC?=
 =?us-ascii?Q?3f4Pf6l6UyNRiXI6ub9/7GFotH4JRJzZeOcJ1kn7Q+F7xfx/Y2JYfKym5OE3?=
 =?us-ascii?Q?rfZjv3lKA8tXJdg4LXBAdvLKTmq3f/BukcrpVEvWBrl7TC7NjKjI9HtYg0yW?=
 =?us-ascii?Q?AB1mZP4ts7nYWhx/0z+OuiUHqxXo88EiWgMaX2wIMIb0uAKsOBe56trtgL9u?=
 =?us-ascii?Q?rqP7Lcs5DVBkBjFLGMbbZFP6Ht/ugwZ7jtjUuh0Kx6l6LhLx4nN3hDUrPCIV?=
 =?us-ascii?Q?CkC+gdhUh3mtRusXrG/CQdIWHXG9MNWKs9bE7TVhTRgaV0VKNy3UmiNkIhvM?=
 =?us-ascii?Q?R6WDjgX8JepH6OxtZ2cQhBQeUGBgKVVyarXclmxOsK/tu2qFYM+HV0wfGIJe?=
 =?us-ascii?Q?FdmCBq/4Ig=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 4932ace8-f20d-4fc8-5077-08df51485af8
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:18:51.7414
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O60BnAezxvLt4KAWBu/V6qynvqqCBQAGpT/mJUvs4MxyLlPtDoeG7zn54L/Py+mgm05nfjyyBt8Rk2IZUVFoFF1zPK+E2cXT6p0sNzZ0EWs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP189MB1178
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 14:19:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251892
Content-Type: text/plain; charset="utf-8"

Recipes skip unreliable ptests each their own way (sed loops, deleting
tests, patches); the reason is only a comment and skips silently break
when a test is renamed. This adds PTEST_SKIP[<test>] =3D "<reason>" and
converts strace, elfutils and libsoup. Skipped tests report SKIP with
their reason; a missing test fails the build.
 =20
testimage on qemux86-64:
   strace    PASSED 1173  SKIPPED 352  FAILED 0
   elfutils  PASSED  262  SKIPPED  46  FAILED 0
   libsoup   PASSED   35  SKIPPED   3  FAILED 0

Jaipaul Cheernam (4):
  ptest.bbclass: add PTEST_SKIP to skip individual tests
  strace: use PTEST_SKIP for the skipped ptests
  elfutils: use PTEST_SKIP for run-stackprof-system.sh
  libsoup: use PTEST_SKIP for the skipped ptests

 meta/classes-recipe/ptest.bbclass             | 43 +++++++++++++
 .../elfutils/elfutils_0.197.bb                | 11 +---
 .../strace/strace/skip-load.patch             | 62 -------------------
 meta/recipes-devtools/strace/strace_7.3.bb    | 19 +++---
 meta/recipes-support/libsoup/libsoup_3.8.1.bb | 34 +++++-----
 5 files changed, 68 insertions(+), 101 deletions(-)
 delete mode 100644 meta/recipes-devtools/strace/strace/skip-load.patch


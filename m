Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.7])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7751.1797417418539657777
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 02:36:58 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=wf5ISXlG;
 spf=pass (domain: est.tech, ip: 52.101.83.7, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bAKtt+mmh36o1hqIihberBTwbnZBXBPnFSeGkFIYOXeuPikqCPT8EMq/n3el1csrZPLxsUw7EQL5/kKY2pQe3TMe3ItE3in9py+tw6dwz8OJgxAgjMqIpHAV4ZJ81wmzXsOpwXQnS9LbE9UBAhU9tU4KzBDqRz+tdIyqSOhYtULoUy3JlJb/H3b25pvpo5ebaR6n2pqOO0yLqcgqp1WfWP6fivkmQ/Li29UvhsS7XnfujTpb4eMo/0ONry6n0rnml8tC1AjzLPAwXT9L06t0lglgBk8aFyrHMYzDoXU/GyQZtfZjsp3VL/5cJDyGuQUilm1gghOHH/5I3vBJOmKwqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vrqKnq4KCgKK9wkWHIAS009WZvelq6ehvwFZ9esItaY=;
 b=d07fGB08FqGcmqeZKDVJ2ygvToNhwi1EvOnru6GrE+wFhfRMjwMBCoUts1icPZtlNcREvrKQnDj/Mp6hhpORs/tuYbfOGOs7dNXM4ZNpzs1NPILcrGETCu0bdu8fuX08EkKh9PHAmo9JIVczrje+s9aD7Vc4S7l3g54zn5uf9TjVUSHwokwftjAK3ydXRzz2KRGM60stmY/WfPqPylMk6WI7qn9UiN519D00tGnWfRqZCrzQLEzH35bWNaFv8r3DrYZnvXjjcQ5zE9Kq5qjl7k2okW1VbdPFM4FWua0CKIq98gEhkhxiu74GzDyB5La74d/xojllZSa6AxsGpns/qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vrqKnq4KCgKK9wkWHIAS009WZvelq6ehvwFZ9esItaY=;
 b=wf5ISXlGmTc+Hoq6Ad8eJc3aU9wf3th5aGKFUA6c2yfvSlUL32x1kdcmmyl6DQJDRurdUeiWG0fDYyCWhnDJcM0mlw7s/JMkCg7GTyv/+sB8T03hdmK56xe1o1m6nDdJU3cqGgBiiCcPTMiIBgAYhN4+VWwqND7y7DDcWVgRNqyKXp4XzkutQX/a2GsTWcXXV8HdCuJ34AHmEP+buUK9Vjdnkes91uGW0QDRylOmN+rNFB+aQjOltjnsNwk6hHYxATrAHgyNmFScGzftMYPDPsw8LKrzhFfPwDvd5NeKQw4TbRjgdOPyS/pXLbnlAp4c9NUC4RlvCNh/2HeNxaFjgg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB9P189MB3525.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 10:36:39 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 10:36:39 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [wrynose][PATCH v4 2/3] systemd: no need to use qemu for hwdb update
Date: Wed, 16 Dec 2026 11:36:32 +0100
Message-ID: <20261216103633.20201-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261216103633.20201-1-jaipaul.cheernam@est.tech>
References: <20261117115126.14374-1-jaipaul.cheernam@est.tech>
 <20261216103633.20201-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB9PR01CA0017.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::22) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB9P189MB3525:EE_
X-MS-PublicTrafficType: Email
client-request-id: c697db86-887b-402c-8c08-77254a5e5886
request-id: 3a9404ad-715a-472d-d885-08df5b60779b
X-MS-Office365-Filtering-Correlation-Id: 3a9404ad-715a-472d-d885-08df5b60779b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|6133799003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|22082099003|18002099003|56012099006|261009223327099003|261009223027099003|261009220027099003|261009221727099003|261009221227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: jOrk79cmz3d8FiXIE6eHiawaRsottVOa6Gr3CW8DwakMowGohIDiCHv4yD/ejowwyZW83hta2NhD/Bf1eEZNU2gXLiwidOaZBFq1dN7438FvykUT6jBUq23Ip+n5fu5LnjPdHcauvds/f7wiXDiZ2d/giVapONVPmx/q/Mt8sKOp+t3JYO7YAvt2H+qRCyZoDnYpjAI43qnaLekCOtNlj/LX1FrymyVgFWOrXalNmC+k26Er0MZWbIS+A45ysVYbSSbejDxd3nqYaZidupGMtSI/Ruw+yapAb97o8UuaAdonA/NVOmHFhUBmJroHNm28DW0QK+Imu3RdOMXzhJQ/ll8brpSmW62mb55HnOtOfXNTTzhJfNgS0JsFxGo4beq+vlZ0sqAnsLuadRwlXY6qy9SAsvL18cv7MZPNhDQoQjglovB5eZjCkECxsT/cDpAmdy16Zx2I1URBY7/nG1HlQ83cNgsaKoOklbTdR1xKnQt3R2+h1GH+YnEwd4MN/s7+mOtHCVpcCklWwCTFDsTAqYzfyL3jB2tYRvyzBPoMbZyaoUwILqDfwWIZ40LFhIBcIBVrqYNQI7FMAiQOtonxgkIbpPrL8yNCn/bzttrHwRqLyL+qodtTp1scWyMeBifsSnNaQez05J+nyNgY/UiBqqQxlaYwO342TUPyPXYjLgE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(22082099003)(18002099003)(56012099006)(261009223327099003)(261009223027099003)(261009220027099003)(261009221727099003)(261009221227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ei6YLNuNWfUb9xe2z3fhizEgRkGGqSiwtAwwOuGzT0gBX6v4fM61tU3SCPXu?=
 =?us-ascii?Q?GwuhqRwE9X8hJ4C8Xv2Vh+mVpczZ1GXYN9Fat+3F362vo+W8ZFGvqNg6QLdk?=
 =?us-ascii?Q?3+TeiHUVCVmgTH8ckN/qiANzs25ug1/q3JBwGxRogKuw1kJu0d1eXHwCzt8n?=
 =?us-ascii?Q?LpMl6aa3ze4tth52kBNDZl+bpjpsIuHwfq/pHpnLFneG95h9ZMoqVxTgob2p?=
 =?us-ascii?Q?Vb6KgELA889FLLWbOp167vB88tXzOByGVATfxPMcNBAHkXXsQFi/8I0UX3kk?=
 =?us-ascii?Q?oWhrGsga4j2h5sQ6+JtRGUYJiefAzWCKI2Mqm7awCCO5eiZsDnKWV4P6C5Kn?=
 =?us-ascii?Q?SwEY4NP7a2HaBEjNmJk4F11b8glAk1fa4RZMEZccyq0+GV7Ls0PRqNfcQ8XG?=
 =?us-ascii?Q?e/BBmkXoF7F/YxeaQuDBN+YsYuSGW2PJqkuWjkKUd94Hk1mKqheXhtfZgOUf?=
 =?us-ascii?Q?J2wbJR52+25XgS/IVEQWvK9HmURug9fOyI9D5AiYX4EzB0MntTIh/RlJd7iJ?=
 =?us-ascii?Q?gSsd8O9jeTwqESsnXhtdbq2FpvBzFtFlkEVKgpdNDPAW9LlQGXDC9D398S0e?=
 =?us-ascii?Q?JDUZCpFETMJZnXRwlN4fhFBEMfuN/ddPIA7RjJXv3SuHsrKfFhJ61J/p9xOk?=
 =?us-ascii?Q?fQ1LW4HE+8nSfJhLQ9CevVfY1gtxOJ1t9ScQslMyET6E9ZOwoM4H7hkpftuA?=
 =?us-ascii?Q?bS15hHfODg/Nxp51DVHXE79nfO+Fmh+7qp6hiwTAf30Z8O/6W5q1tCShK6kS?=
 =?us-ascii?Q?iC5HVemE83vlXTpBWJUMADI8zg0yzoYEIdXUaeod6g40Zmu1DCWf9W02ineu?=
 =?us-ascii?Q?seNP6Siz0vMLdy+xerUI1aAHY0JwrLTrfJRdBdp+wqoWDqmecrs0ay1jPhM5?=
 =?us-ascii?Q?4xqKvTSQ/dfT9A6adZXfc+fswR7WpeI6qa0Wz4u+JUM9x4nyXyBCnnpH/pRZ?=
 =?us-ascii?Q?jkg/6LCfTh7+6IvGJOLrM7C8/ff92EkNiG97yWPt8/O+HSSo8WroYRUDQhsP?=
 =?us-ascii?Q?0XzcYcfRkeJytR/w50DiJZ3DJWqMvQ57ukcCOh6KN6zJLoTMLaIgPtEFhAdq?=
 =?us-ascii?Q?Khjg/jBb5ySH/P3BMdOhic00cS6Y3JyKqXUWfdKRJszNc2pr9OYjVFE4SKzk?=
 =?us-ascii?Q?/APg8evH/K2cBDOvBn9uWB4yanUBTmizs35tqkaDSyLznK1geX+lVU01u7Iu?=
 =?us-ascii?Q?fB03rf3fkGA142LwlH0etpwl7NYTrhAXDCbu16wIRkrU3Wya74kFsYFnFm/j?=
 =?us-ascii?Q?uWuPRAVS5oEnkqdB2ApH5sj5hSeCHAQ3IxibyUbtHCIzL61n4o/C2U3FkDbt?=
 =?us-ascii?Q?T3fCnBryopjAKzF3t5iOlv518RiVH0rZzhEqYsPG/kvSmgT6rOAYchpF1ECZ?=
 =?us-ascii?Q?cc8JCAYW02oju6pf9qxslu4FOo3PSVynx4zlb1NlSYgolH3jNmpkaz4EG9up?=
 =?us-ascii?Q?ACD22a4A+RMGsFzd/jfk2Wt378Hmm96eZtXAGKKzM37WhTN0WhpXF7k6uZJa?=
 =?us-ascii?Q?JHcirym5ZqLfYNBBtGVVDE0K5A05DHFAmFASeHYIRSVGEMm2XJtnq+VP2C4c?=
 =?us-ascii?Q?9frbbSHBvQAy/hV8qaDQeKO6GLw25QVv5Dl990rB1KV40Tcnpnf96jpFpVMU?=
 =?us-ascii?Q?ohTAr8rlmGRILcDYgcEtChoRtlGd/iRINzMYzG53wHvC5kszL61rEZDGxDrb?=
 =?us-ascii?Q?PMMoM8gPjDYya0YCTfFgXywt+im9S33EvnZnnyaFGwmL2YaWNa8yiGHHEIDP?=
 =?us-ascii?Q?u/athWMezA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a9404ad-715a-472d-d885-08df5b60779b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:36:39.2993
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KBGrTVZsEjf7mF5Yg+4oN+5Bwn0BVytoXyDWtRxLayA8ndiwzxCpubJ3YeM5WzRdtR/4LxudpYL8DMyLa/zxEDFNsbD5xWd3HwEPwSSdD1k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P189MB3525
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:37:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253082
Content-Type: text/plain; charset="utf-8"

From: Ross Burton <ross.burton@arm.com>

Now that systemd-tools-native gives us a native systemd-hwdb, and the
database format is known to be hardware-agnostic, we can simply run
systemd-hwdb directly instead of running it inside qemu-user if we're
using systemd instead of eudev.

Signed-off-by: Ross Burton <ross.burton@arm.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 7807da168dc097081623b1609fb818e32ac54ae8)

Note: on wrynose the native systemd-hwdb is provided by
systemd-systemctl-native (not renamed to systemd-tools-native).
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-core/systemd/systemd_259.5.bb   |  6 ++----
 scripts/postinst-intercepts/update_udev_hwdb | 18 +++++++++---------
 2 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/meta/recipes-core/systemd/systemd_259.5.bb b/meta/recipes-core=
/systemd/systemd_259.5.bb
index 3c74754532..32bf6dc40d 100644
--- a/meta/recipes-core/systemd/systemd_259.5.bb
+++ b/meta/recipes-core/systemd/systemd_259.5.bb
@@ -912,12 +912,10 @@ pkg_prerm:${PN}:libc-glibc () {
 	fi
 }
=20
-PACKAGE_WRITE_DEPS +=3D "qemuwrapper-cross"
-
 pkg_postinst:udev-hwdb () {
 	if test -n "$D"; then
-		$INTERCEPT_DIR/postinst_intercept update_udev_hwdb ${PKG} mlprefix=3D${M=
LPREFIX} binprefix=3D${MLPREFIX} \
-			rootlibexecdir=3D"${nonarch_libdir}" PREFERRED_PROVIDER_udev=3D"${PREFE=
RRED_PROVIDER_udev}" base_bindir=3D"${base_bindir}"
+		$INTERCEPT_DIR/postinst_intercept update_udev_hwdb ${PKG} mlprefix=3D${M=
LPREFIX} \
+			PREFERRED_PROVIDER_udev=3D"${PREFERRED_PROVIDER_udev}"
 	else
 		systemd-hwdb update
 	fi
diff --git a/scripts/postinst-intercepts/update_udev_hwdb b/scripts/postins=
t-intercepts/update_udev_hwdb
index 8b3f5de791..5b84adfe87 100644
--- a/scripts/postinst-intercepts/update_udev_hwdb
+++ b/scripts/postinst-intercepts/update_udev_hwdb
@@ -7,19 +7,19 @@ set -e
=20
 case "${PREFERRED_PROVIDER_udev}" in
 	systemd)
-		UDEV_EXTRA_ARGS=3D"--usr"
-		UDEVLIBDIR=3D"${rootlibexecdir}"
-		UDEVADM=3D"${base_bindir}/udevadm"
+		echo Updating HWDB with native systemd-hwdb...
+		systemd-hwdb update --root $D --usr
 		;;
=20
 	*)
-		UDEV_EXTRA_ARGS=3D""
+		echo Updating HWDB with udevadm...
+
 		UDEVLIBDIR=3D"${sysconfdir}"
 		UDEVADM=3D"${bindir}/udevadm"
+
+		rm -f $D${UDEVLIBDIR}/udev/hwdb.bin
+		PSEUDO_UNLOAD=3D1 ${binprefix}qemuwrapper -L $D $D${UDEVADM} hwdb --upda=
te --root $D ||
+			PSEUDO_UNLOAD=3D1 qemuwrapper -L $D $D${UDEVADM} hwdb --update --root $=
D
+		chown root:root $D${UDEVLIBDIR}/udev/hwdb.bin
 		;;
 esac
-
-rm -f $D${UDEVLIBDIR}/udev/hwdb.bin
-PSEUDO_UNLOAD=3D1 ${binprefix}qemuwrapper -L $D $D${UDEVADM} hwdb --update=
 --root $D ${UDEV_EXTRA_ARGS} ||
-	PSEUDO_UNLOAD=3D1 qemuwrapper -L $D $D${UDEVADM} hwdb --update --root $D =
${UDEV_EXTRA_ARGS}
-chown root:root $D${UDEVLIBDIR}/udev/hwdb.bin

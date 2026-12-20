Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.60])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38710.1797803066991482794
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 13:44:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=ZWfTeT3R;
 spf=pass (domain: axis.com, ip: 40.107.162.60, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xQ44XNfdLLgu4V7QpATBuCHIe3Lr1iDva55/KxwS03Qkug94vmn5qYhD41kLsxypjo/qVKRTOUVVXY7jhgAhK2KGYldkeNBsZ05vpr6Q2whsuzdbWuMGp6ptsM6P+v47YViqjAInuXDG9NQJldnjz3LRwx8Kx0sznEnFTbrvezHEb0WfKa9FcD/cvaeSOjlTgh177L7bnZbDwvHpNqFd+vuk6kk7czGMen2sgrG19l64bEybIySTMIX1grfRaHPv4XiYGk+HMISoI9TsvxNmk1KZjsQ9sUPfcyZ2i7qIp4IhSAknczDsO06K+0KqMlLry/en4GICeJtJp1G5SyGqTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qGyQieBxFCQBunuF9xoB3oep1ZGZhhU5ww7182/P5lw=;
 b=kJLnzY0mOSsTJV9f2/TIYXvXlQJ1dArDYMK1mZu4rwi4x+z1bArwyA9td/Gjdf3o6udXF+bNrSmgsi1ihr8//O0FVgAoRNsJRDyuD2RJHe5BokeGtH8tKZjjYVAMBkSjBZyw5BlpeuxS4KkEh9htNtiZzBFkRNbRfaPI8au7txTN8Jpgf15K3SeJOgTyutcNFugBXENz6NzY0aRTytWf8Y/pFERIJmqfdVlTZ3lqD3JPOMdqGlkAuNzkENMeVUOpUiHNCg8W9iCIJo1Qv2E90iRZoNOuNi5SdYzFm0Lhwp1qT/X0jU1PUJaPEEy2G6lZRtWonlDwanq61u4inph5hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qGyQieBxFCQBunuF9xoB3oep1ZGZhhU5ww7182/P5lw=;
 b=ZWfTeT3R5qSqWMteJ8VWXjLGpxW1LLO568MNh7Bs/Q6CY+q6MpkceM3jkNYkTifDeeeKLcTwQiZ+pO1m2cM/PFwDiro9V6v4DGO0eIF5EBj040S6uG1Xc/3T0v+JaAFeyvepsfpPWq7I/A5iYAJjY1Q15rN6HJsMRoKfgsSSFTg=
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com (2603:10a6:10:4a8::17)
 by DB9PR02MB7033.eurprd02.prod.outlook.com with HTTP via P2P; Sun, 20 Dec
 2026 21:44:22 +0000
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd]) by DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 21:44:22 +0000
From: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
To: "bruce.ashfield@gmail.com" <bruce.ashfield@gmail.com>, Richard Purdie
	<richard.purdie@linuxfoundation.org>, Adrian Freihofer
	<adrian.freihofer@siemens.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: RE: [OE-core][RFC PATCH 02/08] kernel.bbclass: stage a manifest of
 the source files the build read
Thread-Topic: [OE-core][RFC PATCH 02/08] kernel.bbclass: stage a manifest of
 the source files the build read
Thread-Index: AQHdbhTogq9ZmfH+W0a6mPsJA68piLdmtSag
Date: Sun, 20 Dec 2026 21:44:22 +0000
Message-ID: <DB5PR02MB10213E71C3431FFC2C134399DEF5A2@DB5PR02MB10213.eurprd02.prod.outlook.com>
References: <20261106173235.4155305-1-bruce.ashfield@gmail.com>
 <20261106173235.4155305-3-bruce.ashfield@gmail.com>
In-Reply-To: <20261106173235.4155305-3-bruce.ashfield@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-traffictypediagnostic: DB5PR02MB10213:EE_|DB9PR02MB7033:EE_
x-ms-publictraffictype: Email
client-request-id: c8d2862f-702e-47fa-a4ca-a7cda25ac8f5
request-id: d9449e3e-23ce-4e56-ec42-08df5ee268be
x-ms-office365-filtering-correlation-id: d9449e3e-23ce-4e56-ec42-08df5ee268be
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261102130727099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261026140227099003|38070700021|10067099003;
x-microsoft-antispam-message-info: KVoyx6YyEmw96zsUG6eTo67BZONhJCxayplKZ2bg0QpMPh1BhpjQNANvijtRaFb0SlvH8P48CDuaNlCXNRaVL72EplyCForTVjYs7ojAAYsq8/xTm1mz5A8WJVfzly4Im33560jq4V/6xFvPkdW4mpziQmn0SDi1nhDyxlh+vRupXAoSVX5GCYnskQsE6+g6/riUJvOvjWuYzwErfek52OpYVaKYZtuT5F6cWmEyf8Qk28Vs8INadbObZxw03UNMQaV6PnGwiIiP+QP6UETf8J9WcgFR14koY9WsYogC05x8luI7swHjq6uZyDWZ/XYD5e0xHngegceZqblEEAJE/Im4Htu5sYcxroz7gPXwFFyil5lwwmcy1R5XRyoXdNM9PHiJghdBP1uRN9lkFNhlIx7rJW8QkYvGPt0LwUCWmTkpND231z93qFXHlEDlfmnWadUx0hcJEdvtTW4VGH9lOgkQSq6TtR5zxYPHoywfBDdDxfXimTSFw+0i29gY15YLymFggMVvOfemq+SYoN45zhsCDqF9HIq1JnuiUUv2yZce9Q2bBd2ZeQrhc6zf6FRKrhd8HLLiu9lZQBrmibCo1xwjP/z3WcYylMepkjLFon/N40L7PsrWCHo+KDbpWhiU3mE6NZFYL7w4OOrzl/GxXwL/cMTfk/Bv179onQU7LAJnhyKG5H5Akawq7iYkcx1K8mieuwO7trJZHSXD9BCFCCbRgmUXwZsMwuzF8WRsLuI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261102130727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026140227099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?8ByCSlKLdlzk3UJ4d0KCk8fgCyO1tZeSM38nulGmTS+4QIJDADbYweFTb0AS?=
 =?us-ascii?Q?uPOl9uuYvXemz/cLP/CfpubGALyKno89GuatRxENt/9VynS5HTUicbNYN0a8?=
 =?us-ascii?Q?9n/k5WNLO0i4NnGKOUA4JMO9SRolxJD4wKT9m/B5lpTU5Zk5q9gG8pIuTpQ3?=
 =?us-ascii?Q?kMvSKJc2lB4yc3nrTQYk3mU8p2VokqGOKj42+JUC+Ilrvv/Rt/qbxgsoNbwq?=
 =?us-ascii?Q?4eYknZxC5s4O03cMzpws8QzYIWds4dVgpdIoj+MviAAuj4pkcWYi1trtH+Mq?=
 =?us-ascii?Q?dZ7u+CJ361FeQeDqT53MX6IIXUT5vRo7Y4bThJfWXjx/FQ7p82T/1W8m5w4i?=
 =?us-ascii?Q?PtGeYyk+/h7i41N7e2PIfi5/MbbZc5Ty4OQG30pZe/LvL1OfA1MCrt3gKtqk?=
 =?us-ascii?Q?1qwTfgx1A/gsp9MXC3q7xaY1pcKrS9ZbUp6Usl9eLGMuO9nOuoQIAa/SwtVm?=
 =?us-ascii?Q?V2sydwcFkfy9mR53ho1XXE7rs8QhLNp+nKwWwY5t27J48CtDINVEx1m9rYSA?=
 =?us-ascii?Q?7GRMvWLiViFQcg/YmrFWXIXA4llhj1t/9Rvqh07gP9QlTSuAHp1SYinowIsi?=
 =?us-ascii?Q?Yx3MW4UWPeyDVWWKTRau6dPSDvCAnr8n40U5nBwwez4k/fxlUyL5vgBDfRZT?=
 =?us-ascii?Q?3TNsi/lwpW6WJVlfJyV92ia4p3K/J4aZACYv+W53tpcaRDy0EAn0eW2freUb?=
 =?us-ascii?Q?PgV/hJBECR/SO5q4BP8LbNas03al1dODCFsP25ObIKTgEkk1oWOubhHJD6MC?=
 =?us-ascii?Q?DDUlGDl8MOSNDfPcM4y70ccRaKrtIn6XtVw72To1yOS7j6Z5xqzdXzQZCbNl?=
 =?us-ascii?Q?oRT+/mrIzCiOeHGD+51v0zl/i05zI6Oh4/IagSF2XfXMBG6+aLT6jL8juc4+?=
 =?us-ascii?Q?4eCaF3HSvEO1/ukJZomMPDV9vtYh+tilPHdvCyvY9VQRHfsYUGK/J5LsWOer?=
 =?us-ascii?Q?fT8Ns4ybblNpXSRmlfAFpsqXgM5vjJtaESPaEKOvBKnA87KrQTLkrmMkFlC7?=
 =?us-ascii?Q?c+xCjjMo3d8CVkeoDQ6JVJqwnmKvVulA3v4zJk9USvK8C9DqnKssfb5MoZ9I?=
 =?us-ascii?Q?ljNLuGgbfvg/odYp3EXyjGMrC1tKUxej4fpkHWuvPEpLaAXjuOzYOkHeozqK?=
 =?us-ascii?Q?z9ConCwnFgD1p8hsa+/hgMongjeLmoBVU+n18T7AsJ6+ID6orE+u9HdGI57R?=
 =?us-ascii?Q?PeybhorR2SY+aLsvST8KNZ74pnW/mcQTeOKv0B3FYw5/tRrBkEsyBM6Y2ZO3?=
 =?us-ascii?Q?Pd5dQOm9eAjAk37vtv38knMWG6SZ9AEvpwsNXcb881nwrTO+oPLeloDn5MjR?=
 =?us-ascii?Q?ttM7mOLYdMpPFfK28KFD+RsV7wFdCR1wtYMkLTz7F0LJWsh8Nl19brvYXZRT?=
 =?us-ascii?Q?9YQqmzixgcW8CDKoT5cTGakSLGFyefBTvE8+ET0+T6nHBAZRFfRS6i2YZEyL?=
 =?us-ascii?Q?LDGo+O7ZhE+ncBdhWFpjy8yB3i3PoQlaNAwclEoqzib/E2ni+L920LeTqsYl?=
 =?us-ascii?Q?Ou5EB5XUBH5A9vVb2QDkhZ7c3zhKfAEj03U6nnYolkDRUcME7nz91jCkGi06?=
 =?us-ascii?Q?1FpK29xu2Pasm1kkTClmtMWAMCdh9gGn6IABgSwm0McPAsWQOFNa07Nl3lvZ?=
 =?us-ascii?Q?r9TCk3pMAbciMJjZxNTgvbfZ8ZQLyHMLEDbFKn7PVU+7XRLhBqAElveQl6cQ?=
 =?us-ascii?Q?KfJuRnZfuqnWDlv498yOToULfVE=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB5PR02MB10213.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9449e3e-23ce-4e56-ec42-08df5ee268be
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 21:44:22.2518
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UYOQAyhgAwfbMncZWXq9t3t7tAvvrN8hQJ2dww+GSVok59YGced0XjiatnC0Lv9f
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR02MB7033
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 21:44:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253420

> -----Original Message-----
> From: Bruce Ashfield via openembedded-core <bruce.ashfield=3Dgmail.com@li=
sts.openembedded.org>
> Sent: den 6 november 2026 18:32
> To: Richard Purdie <richard.purdie@linuxfoundation.org>; Adrian Freihofer=
 <adrian.freihofer@siemens.com>
> Cc: openembedded-core@lists.openembedded.org
> Subject: [OE-core][RFC PATCH 02/08] kernel.bbclass: stage a manifest of t=
he source files the build read
>=20
> From: Bruce Ashfield <bruce.ashfield@gmail.com>
>=20
> kernel-devsrc packages from the shared work directories and can't see the
> kernel's ${B}, so it has no way to know which parts of the tree the
> kernel for a given MACHINE was built from. kbuild already records that:
> every .cmd file lists the source and headers the compiler read for its
> object.
>=20
> Collect those paths (relative to ${S}) in do_shared_workdir, after the
> build, into kernel-source-files in STAGING_KERNEL_BUILDDIR. kernel-devsrc
> can then package the source needed to debug a kernel built for a specific
> MACHINE, without copying the whole tree.
>=20
> The new kernel_source_manifest function does it in three steps, and leave=
s
> each intermediate list in the recipe's temporary directory, so a wrong
> manifest can be traced back:
>=20
>   - the .cmd files whose savedcmd starts with ${HOST_PREFIX} (the target
>     compiler, optionally through ccache). Host programs (scripts/mod,
>     scripts/kconfig, objtool) are built with the host compiler, and are
>     not part of the kernel.
>   - every path under ${S} those files name.
>   - the paths normalized with realpath, since some sources are included
>     with ../ (kernel/bpf includes tools/lib/bpf), and kept only if they
>     are regular files in ${S}.
>=20
> Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
> ---
>  meta/classes-recipe/kernel.bbclass | 41 ++++++++++++++++++++++++++++++
>  1 file changed, 41 insertions(+)
>=20
> diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/ker=
nel.bbclass
> index ab064bb085..f7910fbdee 100644
> --- a/meta/classes-recipe/kernel.bbclass
> +++ b/meta/classes-recipe/kernel.bbclass
> @@ -538,6 +538,44 @@ emit_depmod_pkgdata() {
>=20
>  PACKAGEFUNCS +=3D "emit_depmod_pkgdata"
>=20
> +# Print, relative to ${S}, the source files the target compiler read, fr=
om
> +# kbuild's .cmd files. The intermediate lists are left in ${T}.
> +kernel_source_manifest() {
> +	(
> +		cd ${B}
> +		# The .cmd files hold millions of lines: a UTF-8 locale is ~40x slower
> +		export LC_ALL=3DC
> +
> +		cmds=3D${T}/kernel-source-cmds
> +		paths=3D${T}/kernel-source-paths
> +
> +		# The .cmd files of objects built with the target compiler, matching:
> +		#   savedcmd_kernel/fork.o :=3D x86_64-poky-linux-gcc -fuse-ld=3Dbfd .=
..
> +		#   savedcmd_kernel/fork.o :=3D ccache x86_64-poky-linux-gcc ...
> +		target_cc=3D"^savedcmd_[^ ]+ :=3D ([^ ]*ccache)?${HOST_PREFIX}"

This does not work with kernels older than 6.3, since that is when=20
cmd was renamed to savedcmd. We still use 5.15 and 6.1 for some of our=20
machines, and then this fails with:

  + cd .../build
  + export LC_ALL=3DC
  + cmds=3D.../temp/kernel-source-cmds
  + paths=3D.../temp/kernel-source-paths
  + target_cc=3D^savedcmd_[^ ]+ :=3D ([^ ]*ccache )?aarch64-poky-linux-
  + find . -name .*.cmd -exec grep -l -E ^savedcmd_[^ ]+ :=3D ([^ ]*ccache =
)?aarch64-poky-linux- {} +
  + bb_sh_exit_handler
  + ret=3D1
  + [ 1 !=3D 0 ]
  + echo WARNING: exit code 1 from a shell command.
  + WARNING: exit code 1 from a shell command.
  exit 1

I tried replacing the regexp in target_cc with:

		target_cc=3D"^(saved)?cmd_[^ ]+ :=3D ([^ ]*ccache )?${HOST_PREFIX}"

and that avoided the error. However, I have no idea if it is still doing=20
what it is supposed to do.

Bruce, do you want me to send a patch with the above change, or do you want=
=20
to look into this yourself?

> +		find . -name '.*.cmd' -exec grep -l -E "$target_cc" {} + > $cmds
> +
> +		# Every path under ${S} they name, matching (dedup before the regex):
> +		#   source_kernel/fork.o :=3D ${S}/kernel/fork.c
> +		#     ${S}/include/linux/types.h
> +		#   ... -I${S}/include -include ${S}/include/linux/kconfig.h ...
> +		# Directories and other non-files are dropped below.
> +		xargs -r grep -hF "${S}/" < $cmds | sort -u | \
> +			grep -o "${S}/[^ ]*" | sort -u > $paths
> +
> +		# Normalized relative to ${S}, for example:
> +		# ${S}/arch/x86/boot/compressed/../../../../lib/ctype.c -> lib/ctype.c
> +		# and kept only if they are regular files inside ${S}.
> +		xargs -r realpath -m --relative-to=3D${S} < $paths | \
> +			grep -v '^\.\./' | sort -u | \
> +			while read f; do
> +				if [ -f "${S}/$f" ]; then
> +					echo "$f"
> +				fi
> +			done
> +	)
> +}
> +
>  do_shared_workdir[cleandirs] +=3D " ${STAGING_KERNEL_BUILDDIR}"
>  do_shared_workdir () {
>  	cd ${B}
> @@ -605,6 +643,9 @@ do_shared_workdir () {
>  		fi
>  	fi
>=20
> +	# The source files this kernel was built from, for kernel-devsrc
> +	kernel_source_manifest > $kerneldir/kernel-source-files
> +
>  	# When building with CONFIG_MODVERSIONS=3Dy and CONFIG_RANDSTRUCT=3Dy w=
e need
>  	# to copy the build assets generated for the randstruct seed to
>  	# STAGING_KERNEL_BUILDDIR, otherwise the out-of-tree modules build will
> --
> 2.43.0

//Peter


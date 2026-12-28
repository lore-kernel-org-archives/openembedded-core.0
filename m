Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.65])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34542.1798478182185144513
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 09:16:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=o5TpL1I6;
 spf=pass (domain: axis.com, ip: 40.107.162.65, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U+J4ow5Baqs6q+WPz0vfg09TxgLTTA414i15TOBmGCJkgd1VyVK5nT0QOXQwiFcz6uKoNUpqhKeKvYwa0+RDijTZ3XoIRFnc/EJ+X1KCGzUwRdpwxyx/7arcFDkS5RRaXikPj4zGbK1RqpbQ6/vSuTDxFb5WfWnjdT6vMMMpf/Ku5ajt9L/Nu+5JdyH8spGC9EdaPg6eZjtwABZWEvRI0jcXhKA5NUlcgFOEIS9b3koCJddCPFVRonnUC68aMykOBG8/q3KxA2t9o84s3Dqi8N6hNasHRK7Y4ahtOonWvwekZa5vTKjWEqnLcGcbcReAXzzjSXFFvNIxQsI8tBYDbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mKDHz2oRPpqR5zTYx354u7AW8bMdAG3j7MusGmczocc=;
 b=UEbgj/pgc+EzcvyTdqVP5ECJBIij8Hok7F+aDkqFL8ay76VyzQvGlQtMudWuuuS9rdhvCCJ5V3Q6H2cNOkcRVC3ltEGZ/m3QYJ3kRNwKpXebUviyrOjOd6JZ9sUyYI+3Vg4n49icMHh17I/OSdUs03Vl+NB8PH3FJDDyYUWl7c6VyFEhxqTqtRCOPZ4xUy9nylaDGhj3eehr/YuWhRLGEDergUY7pfYLvoUrKFmKPdueKKwUvrK4lwkVQpX5O9zhke+Q9Z0E+YdUTPgTRyGN8KpAH3XUQbWev2yO5mQRYcpNa3MBQXIZq3aEaOGA+DjENcgB6hzs+5W3n6BYQPNdIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mKDHz2oRPpqR5zTYx354u7AW8bMdAG3j7MusGmczocc=;
 b=o5TpL1I6JgVxWC5OfVhEfhHBF3KOQqIypapOUEsKxfTdyPrYZuq1pqrfDJ0Hd4ee/BfXdEaXcfcAEfzAwK3wHxd+VXA1aubnoBXerQs5FNxHIlbdtaQnd+K9k13H1SZGXv1l8atjmlU/4QU5J++bGMsfJGVa+QILL5SoLUr+jPQ=
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com (2603:10a6:10:4a8::17)
 by DU7PPFC1908D2E2.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 17:16:18 +0000
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd]) by DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 17:16:18 +0000
From: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
To: "yamane07ynct@gmail.com" <yamane07ynct@gmail.com>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: RE: [OE-core] [PATCH 3/8] rpm: allow rpm-native to use libgomp of the
 build host
Thread-Topic: [OE-core] [PATCH 3/8] rpm: allow rpm-native to use libgomp of
 the build host
Thread-Index: AQHdlrYbEzaIGMl7JkO34fwtV6BYYbdyrmlQ
Date: Mon, 28 Dec 2026 17:16:18 +0000
Message-ID: <DB5PR02MB10213257662B861CA35D4A2EAEF22A@DB5PR02MB10213.eurprd02.prod.outlook.com>
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
 <20261228102700.758394-4-yamane07ynct@gmail.com>
In-Reply-To: <20261228102700.758394-4-yamane07ynct@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-traffictypediagnostic: DB5PR02MB10213:EE_|DU7PPFC1908D2E2:EE_
x-ms-publictraffictype: Email
client-request-id: 86464f68-da5c-446b-89e6-e6bda503ac00
request-id: 25067645-06ad-47a6-190c-08df65064925
x-ms-office365-filtering-correlation-id: 25067645-06ad-47a6-190c-08df65064925
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|23010399003|261223233116899003|1800799024|11063799006|56012099006|4143699003|6133799003|3023799007|38070700021|22082099003|18002099003|261028144727099003|261026130827099003|261026135527099003|261026140227099003|261026121527099003|261021135927099003|261021130227099003|261021133027099003|261021123027099003|261009223027099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261102123227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: J9nFnFnZ5eXF4lFwJX1aTv9SP5QWBlT4/8om5JVlG6KaaO5WcpOHHXaJ1BPcZa/ODV7bVzayMz9bfDAhca5UEDSZTdH5CBbtOPV0YVAClEWNRdd/LxZ//OxfCpfmDJuSTHqKqtR4s5YxMwKTC8wt0E0QYElaowYIlG9l8oJ5q26MrvLoBk41bf6urq4iuzKR9tDe5Zth7CJjYX4NXguQ93GdhIO907wq/PHwwjmoxZXQ+r+7nxhLYkPWRHmYKsTsgAsDAytIV3CHrvMhdZWYuPZBOTUDaMUQsFtUQgtMnjpMs4vNxpjjrIUZmlvt1dPRZo4xGH3nVJH57EFXKWp/YxcAGNx0xjfXgppY8t3JLWaYFPOzzNpEfw++UhnKrtbBSWV1bXvCxdyQpLXeW+lzaVWZxQvWGWxyX3dXoIgufvFJZNFjBBJ+ZtBWfIk15hyznNxtLQnRHqgslLOnItQNrnSYQZiOIeNypTxiOTwIT5jkBLtYWD7YaZH0UuCK4x1TlYvVPjZe82Y5ekVHLEs2t9TzEy+jYTdGLQ+HQpHZUXyLy5WKtAHt8he0rLWEFgNnhmAic5UR4CL8CNmTuWjioAwS5uJjVcqkizfo2M936/du7Ktr5D0iACCcqlasNIMxhpC1B0ENngUf6Ph4PZCEB5z7PjWkQJ4FVrJ1EnJ0xCmqG0n9+4WANB1xCpyDch+6A4YNTZnQHUoJ3WZ+TvXu5RW9HgdnRQ9twSscot6K+Zo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(261223233116899003)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(261028144727099003)(261026130827099003)(261026135527099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021130227099003)(261021133027099003)(261021123027099003)(261009223027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?dXdV/H/EHPrIbRVzQLTm9on23GUZjovjbImXpJVlM6OQMMieh2PYuxTMajRz?=
 =?us-ascii?Q?LIJGEjoCwqJ+Ip4foo7xeIva3rDNLkUJbdFR0Loz7Z+mtxvH9xNOOKB/NBwQ?=
 =?us-ascii?Q?Feta667UCW6NP20C+eW7eEuyL7bZugpxcS5PxCRuJ2hZMihZdaYruT5CDhBk?=
 =?us-ascii?Q?1ZP8b/CYLQj2RsyuvXim47aAplyqh5Cd8F71VT3wkx1zEc7zEMJAPIoBEInn?=
 =?us-ascii?Q?sZtPXEvhpvrTBkjHNsz8+MhJuCiZS5YmtWWHMUvChTGL545Vf6KvX+dpodCu?=
 =?us-ascii?Q?iKGs9olarkOaZNEEx/ViqHAKVrTsRg+r2nUL0v5EKtWLR9U3caTeUiLIvDHb?=
 =?us-ascii?Q?BhGDIhukBnEZQaqpU7T8/uIk+0YqpBlyhHo6PXJPmyeastpWHa4urgzH/VHq?=
 =?us-ascii?Q?zNXWA8wkkr3CWuVbVXVWWgItsx3EibLVbAZWC/mvGYZ4I9AjfdwVg5beHDJE?=
 =?us-ascii?Q?hiQ79W8jWn5i9E2MLa3yNHs3cXL3BUSrrRciG3kQ8MkqbGmlD5/Yep3KAqrq?=
 =?us-ascii?Q?ua9HVzO/MOcKR9f4fzoSstugX2as6GHYIpDfqaOev3yX2FLiv5IelIO5NV07?=
 =?us-ascii?Q?sK1BWE+MFxSi1Enn4PHNy9ZGiAzWg7dipzHOLJMtweyey2XqVxeJv6hgkQRs?=
 =?us-ascii?Q?42H6N9h19QGtvh7JrZK5z0FboS2kVcnN8Y2JfFgSRThWMJsfNHREKzIQPkIv?=
 =?us-ascii?Q?Rcs966P1JuaWpjtylJasJVNAdwjyTl8eUNHyrgV8j5F51aaj79E+80kkwobc?=
 =?us-ascii?Q?I6q+PS8XnM3rEkVYghmh3684nZNbQzp7OaCIcBu/oAv/duEclDpaBvjphIGd?=
 =?us-ascii?Q?i8eNX0FRQS15fUfTPAAga7oblAHfL9Y9zrNxWSQh5q20F+Ik2jvwGjnkvynF?=
 =?us-ascii?Q?9BsGArhCYnjFX80p8PmaTO4GgRjXTU1SON3i3PThUhwq1TJECz0GI+hic75B?=
 =?us-ascii?Q?wCd3sjxj9cmln30yC8pFwyIBlsKufXElPGVhkFKwmsbDAcTWTjZ1Sd1SGpbs?=
 =?us-ascii?Q?id3VinndlO/a7EnMa9lbCV/oKOW3PJRfqYYJmDPTmkJJcJx1zojUB6TTTAqB?=
 =?us-ascii?Q?fU2w0qV2/TrcaUEdDEanxUO3BIINayqZ9LIw//phTamtVnNCse3STKQMk24C?=
 =?us-ascii?Q?tZb8p0G9x0TNMW9mfvUB2MVyokyc0/avgfJb/5DM5l+gmcNlC9D+m8F2Cxua?=
 =?us-ascii?Q?ckkNnO/4cngdF1QFAdek1Q8jI83kcyweuaKN46QNj1e7FMWcXZvU8EoJeKVo?=
 =?us-ascii?Q?LZ/mgWHmpv54kpqr9Lndxffde9ZUGsfFM1BSrLqzVKWuBQNkWYDpw/slkekV?=
 =?us-ascii?Q?Fc9jMCnJHajira018xsvvVZ9oJvQZxCTKzfUmCYIUY7FUPC3qWX6y7lCRf3G?=
 =?us-ascii?Q?ZwH9qxdJXzaHitvzB6MprfNmnYyFUnOFhQ4ZeNNbCCVUP4hW6BquOKChDsMh?=
 =?us-ascii?Q?Hsk8NbEkcCwgDlsTRFK9PDsMYmx5DHeucCyRHiP9xH8k+GZYIxldBLdfN+vL?=
 =?us-ascii?Q?7zfsQwvLN8+T5sxXSDvURRufcVqohw68QA5K9AG4o3Q6aZGSHrOUowlS8Gt6?=
 =?us-ascii?Q?hlOY8S80KibfAxxJayM6yOSzJF+8SRRURj4SAg6nc9owmrGKVdmxRUaVt1v/?=
 =?us-ascii?Q?l113GxoBdBVYtSU/RC0smpBwOImczPkb/8D77KFS92q9CpjOZZ9aHS5Pz7Sf?=
 =?us-ascii?Q?YaLbEgr4gqFoHaOZNHiZJuFEZLw=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB5PR02MB10213.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 25067645-06ad-47a6-190c-08df65064925
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 17:16:18.0704
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gwjjrBdjUvaq2NfD/Uv50+JQFEHMVZhYT0YpQmz1/gZ5kC7TFQ38bKYERjqVz3iS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU7PPFC1908D2E2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:16:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253765

> -----Original Message-----
> From: Daisuke Yamane via openembedded-core <yamane07ynct=3Dgmail.com@list=
s.openembedded.org>
> Sent: den 28 december 2026 11:27
> To: openembedded-core@lists.openembedded.org
> Cc: Daisuke Yamane <yamane07ynct@gmail.com>
> Subject: [OE-core] [PATCH 3/8] rpm: allow rpm-native to use libgomp of th=
e build host
>=20
> rpmbuild uses OpenMP to work in parallel, so librpmbuild needs libgomp,
> which is not in uninative and has no native recipe. It is installed with
> gcc on the build host. Tell the host-libs QA check that this is intended,
> rather than turning OpenMP off. As before, rpmbuild and the other users o=
f
> librpmbuild do not run on a host without libgomp.
>=20
> AI-Generated: Uses Claude Code (Claude Opus 5.6)
> Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
> ---
>  meta/recipes-devtools/rpm/rpm_6.1.1.bb | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/meta/recipes-devtools/rpm/rpm_6.1.1.bb b/meta/recipes-devtoo=
ls/rpm/rpm_6.1.1.bb
> index a5d10d9173..f8afbcc3ae 100644
> --- a/meta/recipes-devtools/rpm/rpm_6.1.1.bb
> +++ b/meta/recipes-devtools/rpm/rpm_6.1.1.bb
> @@ -53,6 +53,10 @@ DEPENDS:append:class-native =3D " file-replacement-nat=
ive"
>  EXTRA_OECMAKE:append =3D " -D__CURL:FILEPATH=3Dcurl"
>  EXTRA_OECMAKE:append:libc-musl =3D " -DENABLE_NLS=3DOFF -DENABLE_OPENMP=
=3DOFF"
>=20
> +# rpmbuild uses OpenMP to work in parallel. libgomp comes with the gcc o=
f the build host,
> +# and is needed on every host which uses the sstate of rpm-native.
> +QA_HOST_LIBS_ALLOWED:append:class-native =3D " libgomp.so.1"

Since the QA check is only executed for native and cross recipes, it=20
is unnecessary to use an override here:

QA_HOST_LIBS_ALLOWED +=3D "libgomp.so.1"

> +
>  # --sysconfdir prevents rpm from attempting to access machine-specific c=
onfiguration in sysroot/etc; we need to have it in rootfs
>  # --localstatedir prevents rpm from writing its database to native sysro=
ot when building images
>  EXTRA_OECMAKE:append:class-native =3D " -DCMAKE_INSTALL_SYSCONFDIR:PATH=
=3D/etc -DCMAKE_INSTALL_LOCALSTATEDIR:PATH=3D/var"
> --
> 2.43.0

//Peter


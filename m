Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.59])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28467.1796027995155535025
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:39:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=Fmt7V9FJ;
 spf=pass (domain: siemens.com, ip: 40.107.159.59, mailfrom: peter.marko@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b+5ckugBL5sxb6c7NE0Y9dQ3O5gZh+pPF9oYvt08Djp8vDgmLMN9czBPumi2lnns/eE5geQxed31p8OXD2fYOdmsywow3y47vRxqpp5vi7oiv3zCUEHBMr8+QFzKF14xNZGJ92UJjPvfsLP0aN50uVUcwHrBbdKgZya+0ajHZfz5ZLZOEu8RNFt7PH5ZKKPNAXMoCLrFsWbmcMWb+kIyMmzoiHiFJpSKLLX2e9qshrQcjproWIn0XmfQfaTEUy3C3admGsaN8c/UzoXf9QPX/dZYQXraUUi6ehFK/2m6bWNuwb1Pi7i6mT7wlpdMwI870RcK7XR0MXuP6Z8zS2fGqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tGCAo+hGLJ5IDFm6BoaAJZtxc6iRHP+DIPRwIO0H/x8=;
 b=exBVJ+fgWVPkcrFF0JFQk6SujA9fQLBk+MfldhIwafT5Mltn+aSdiA71pxx+2gagtwjOpW4ReArnHbbYjvRI0maJNkS2ZGPErZw3kDPGe4hHuSHSNfJqXaGoDAkJLyK/+rB8u5m9JtgXBcQJ4UB2KlJ3IINdbUBPzY5On9wOr8YXnl8rejgHsXjnHsm5EmCOeiyKfMI3GNH2oZYxeI8b10+IIzV8neuiyMJS7ScGDR4CluUjZtNgoU4xK3xtb/W0v6umtIC+1LSeb28Y8iGsBHn9lVVk+c3XKpqbycSuKUyj7Hl05uG2E1cskZzLswpsGn9x8KZQ+XfhEi71bTY5NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tGCAo+hGLJ5IDFm6BoaAJZtxc6iRHP+DIPRwIO0H/x8=;
 b=Fmt7V9FJ1FpfhpRRK/sf3Zz2VIleOh0x12iG2gnFnaTyZHE4EGAQ9EoSryrKtGlJ4rKeRsAY2u/GL2aQ0clal9cxxPlAypmxTTZrIHz01zXcL3s58l8SkiR+zcHFBuxqOAUduLAzIQj1r3zoTVlgbiaY75x84Z5RQ1BwSlC0tP+IsT3fViZJZSitr4zYIKGjt95Y7Z6NwfZkf2um1czcaYtLJDzLlg0JuLTl7ujicOpkSLMQh0Z6B87C44VPQ1rOi7SjH4lyejtjwI5jkwQRRKVyXERsPEI6QvOX/3Z+tH3W9DuA4pEuaFtCHruL0D1mh/D4kI2xr1JSRo8lMPz/DQ==
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:420::16)
 by BESPR10MB992179.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:b10:109::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Mon, 30 Nov
 2026 08:39:50 +0000
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008]) by AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008%6]) with mapi id 15.21.0688.008; Mon, 30 Nov 2026
 08:39:50 +0000
From: "Marko, Peter" <Peter.Marko@siemens.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, Sana Kazi
	<Kazi.S@bmwtechworks.in>
CC: Yogita Urade <yogita.urade@windriver.com>, Steve Sakoman
	<steve@sakoman.com>, "UpStream_IP-SK@bmwtechworks.in"
	<UpStream_IP-SK@bmwtechworks.in>
Subject: RE: [OE-core] [poky][scarthgap][PATCH] python3-urllib3: fix
 CVE-2025-50182
Thread-Topic: [OE-core] [poky][scarthgap][PATCH] python3-urllib3: fix
 CVE-2025-50182
Thread-Index: AQHdgKN34wgcML18ek6fwZ+ikhTSgrdGSmXA
Date: Mon, 30 Nov 2026 08:39:50 +0000
Message-ID: <AS8PR10MB50732F0962488C5074815F6DFD4E2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
References: <20261130074946.1088788-1-UpStream_IP-SK@bmwtechworks.in>
In-Reply-To: <20261130074946.1088788-1-UpStream_IP-SK@bmwtechworks.in>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=1a1b2268-4131-4925-98ba-653f73a38c6e;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-11-30T08:36:04Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8PR10MB5073:EE_|BESPR10MB992179:EE_
x-ms-office365-filtering-correlation-id: 52a0bd08-0bdc-4302-3db9-08df4ebd7fa8
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|22082099003|18002099003|261009223027099003|6133799003|55112099003|3023799007|13003099007|261022115727099003|261022113327099003|10067099003|56012099006|261022105027099003|11063799006|261021133027099003|261102123227099003|261026130827099003|261021130227099003|261022075727099003|261026121527099003|261026140227099003|261021123027099003|261028144727099003|261026135527099003|261021135927099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: bcOTDPiV9Ziv/hm5aACnuQKRkp/F1T/5XItK0uLatbh1QpUHpE/1jUd4w7SxsRD5Eq8iMSGH7e3FCPionovOW++sxvAFXaPXKGYljNykLL6tid2Kq10jfPrA0JUx8WGbFI3gzBse/1N3dLpZmLKVr+7oOmVX/PPhubfab9ulgrWjhnA1u3U97eyCu7H0rSAm2iZPQGIAAj/jQdR+QKxaUjveyRiLu/taMr+iflv2zxNwxLyCFT8KMXM+nPtaQojXavBtvsx5FEaogdhlZPmNd6h4CKakKOS46AOrOUmVVYIbbM25eiGYFrli2+xRfSlBkIySiOmXkwOr8RwekuoU/5aK9E/Nsmw7iHh/cyXw4QhGl9GKktxi3nG5sPC/753isTIhdhyHGQ5vxcOWWkcfvLgN6WyIgyn4hFmBT6ECFxQKn5N/ozSU6R9GDoX7tvOTvtsskf03eb7c9jixi/2TB2Tr+EBjIqR+Qt2YnyTrLp5xM5u46ILBk2TGlfgqyjg4MEcsDwEX6rQN6bAgpbjNJzVzc41kboIOnDrf93WaGMsqOsfpNiark7dwOzdKS5LMs2nDWDbeY/YkLZ1ciYkj2TOOF56MZuKWN5WdBydqAp+I1LUaMSMO6FEIAC++tksKUQu7Cab1J0lr9L8raqL7Hus6zJKbIebDf1VCSHC/1Fs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(261009223027099003)(6133799003)(55112099003)(3023799007)(13003099007)(261022115727099003)(261022113327099003)(10067099003)(56012099006)(261022105027099003)(11063799006)(261021133027099003)(261102123227099003)(261026130827099003)(261021130227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261026135527099003)(261021135927099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Lw/8ZetiQ72ypeErRASQo6qWiy8QYXlgWcKkL3cUW+Tvge8hclAgNflipYpZ?=
 =?us-ascii?Q?d0R+BIZqvAXXnM5H2mE2gkyJI7/P5rjn47Z14yQcpLT+45eq+5mokmf+B1Kl?=
 =?us-ascii?Q?oHT42iNaOK+twoUGu9kNj4L+0Dz8qxB+Rylqrqk8UbLYd8jj7OYfqfqdstAk?=
 =?us-ascii?Q?cEw1DcSjHGvrRKJOOXcnudraczeoSDw2SvvptJzfGd1RycJVN8j1IgWkNj7k?=
 =?us-ascii?Q?ybR1cQBp0qt6jP2wsMWHTpLD46A0pHk2xESGMP0WnyBFKHhnSqN9ZTE/kqNx?=
 =?us-ascii?Q?OYdTM8prea2PUsXuS5La9T8OGInObXqcLCoFt6u8WdkzlmRxhvSOmDqJNpwm?=
 =?us-ascii?Q?0ZPdJrCl8Xaf/UQzxd06O4weYYVY5juvK/v60Qohhb6+mevo46MTqjrNg68g?=
 =?us-ascii?Q?sNVumHDshy8CzR8BYq5bMDGjGrQgNFVbCB0DDIjhYH8IOC13ASH8xfYn/cyG?=
 =?us-ascii?Q?cAbWD9bWM9iMtTMnDjzkU2fX5wf7WiwqmTn9vkxzsTr9hlZMMMVqRBbLKP5A?=
 =?us-ascii?Q?y4W3SzUiH0I2Uw3ypfoMdi07JBjoDzfpfPAYm4Yr0GWcPipu62hrPbykHpUJ?=
 =?us-ascii?Q?k4aHxg+vs8jlim/QvuSz8TylzzMYfhnX0yi5/1+7wUw6XWhjAcKxI2XIWXO9?=
 =?us-ascii?Q?JYEaSMs7O33f8gaLS3dL0+EvNEZbq6LbxQkc3x0OJfDD6jL+F2QUhyQ0Ikns?=
 =?us-ascii?Q?DRjVTtWGAW1fm4swuSHd9PBffuCJVou7r4WBkzuvHXS71cIOUgpsXe04hHHr?=
 =?us-ascii?Q?YfNv2s2qegzsAiiW39MtAUyTDiQzQNpigBcnuns+XEHxwTkGBGPsT4Q83mtq?=
 =?us-ascii?Q?7edYJOkUIhSF9MqaTrHyRdtJwYS4Tak8OkOJsIMJ72XB293OGL1XJIM+RI8S?=
 =?us-ascii?Q?ImWC4nQeuAWL61fV08uP1OFvYsKHfR2xmAKRh6TmRRudb79xwAj9jrZAfKgI?=
 =?us-ascii?Q?S7v0DUTtpqUsKEE58ATXvK7xnk4h+2SdUX2UcCmOnjsZLqTAR81cqWDYSXEy?=
 =?us-ascii?Q?sgTAAKU17+BfEj9ywaW65XKzkZ3mwcSfgGEYIlzJlTuFxzt++7Kmle+dJ3kL?=
 =?us-ascii?Q?bu8Ww3r3VQ9F0V5d/vKgfIqCzQzOuh0gFsvayqT0mxTUM7JtV2V0aMgSuB/w?=
 =?us-ascii?Q?BCSRNcs8WnRAuY2KaBOarDmrtMxx4iKN2M0WmbtDR8/DFovoXj2REmZQJfM4?=
 =?us-ascii?Q?813/mTLiuaa0H/cP9qCy8G2wwpFWcFXV8Whjl+VlLgXxRtz08gtdyRdF8qah?=
 =?us-ascii?Q?A8RsgEZORzDpvMnLwWsZ9csIoORjjAnpRa5aY7FoRpU8+SGMoQWT05nfrR0M?=
 =?us-ascii?Q?of/xv/c5WDdhxRtWyVXg5RKCuZd4qa/sf5N+t1vSexLtXjCYA/9k3FXMr8/e?=
 =?us-ascii?Q?zdvCcOLxdu5BWW0tm+tnPm7JEeGKCvmvVx3xa2hKJNTmPf5Yogu+GnUtwcc6?=
 =?us-ascii?Q?xvNP0xI4T8pIdm2i8fA/BrfDDSfaDwoWRSdJ75L0rN1NWZiwq+kN1sqa6tLc?=
 =?us-ascii?Q?5fFK4kp9Lcx+ibPa8b+O6k7Efqs7nq9QJ44OWP+Fci2mDUvcRY9rF5lXqz0S?=
 =?us-ascii?Q?0kpa5DLmroE8jprdqBgoEnMvYwfhrp8gTql1qAIrLZXd9pVHxNAZUfwbJLWb?=
 =?us-ascii?Q?/sPg3tw/LZ+Qaj3tpJJkvmhcS7KESa3dG3+ZR8EMpd4R6czXU460njxk+YaC?=
 =?us-ascii?Q?OVnLLcBotmcBZOV48InMcCKu8G8xO/oz9Q4Uub2aSyW/H23RGfcziMxsvb9B?=
 =?us-ascii?Q?8bLe8Qg8NQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 52a0bd08-0bdc-4302-3db9-08df4ebd7fa8
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 08:39:50.6415
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SNYcJaduplarsWcY8sP/D9bU3a6zkR+tryF7qOx2o40tFMe/jmL882EgOjzkY0DPQjU1bzrvcpx11qOae0GUFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR10MB992179
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 08:40:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251584

This patch is introducing an unused function because hunk which used it was=
 removed (probably due to a conflict).
So it is not fixing anything on its own.

Also please read https://lists.openembedded.org/g/openembedded-core/message=
/220031
This CVE seems to be unfixable in version 2.2.2

Peter

> -----Original Message-----
> From: Sana Kazi via openembedded-core <UpStream_IP-
> SK=3Dbmwtechworks.in@lists.openembedded.org>
> Sent: Monday, November 30, 2026 8:50 AM
> To: openembedded-core@lists.openembedded.org
> Cc: Yogita Urade <yogita.urade@windriver.com>; Steve Sakoman
> <steve@sakoman.com>; Sana Kazi <Kazi.S@bmwtechworks.in>
> Subject: [OE-core] [poky][scarthgap][PATCH] python3-urllib3: fix CVE-2025=
-50182
>=20
> From: Yogita Urade <yogita.urade@windriver.com>
>=20
> urllib3 is a user-friendly HTTP client library for Python. Prior
> to 2.5.0, urllib3 does not control redirects in browsers and
> Node.js. urllib3 supports being used in a Pyodide runtime utilizing
> the JavaScript Fetch API or falling back on XMLHttpRequest. This
> means Python libraries can be used to make HTTP requests from a
> browser or Node.js. Additionally, urllib3 provides a mechanism to
> control redirects, but the retries and redirect parameters are
> ignored with Pyodide; the runtime itself determines redirect
> behavior. This issue has been patched in version 2.5.0.
>=20
> Reference:
> https://nvd.nist.gov/vuln/detail/CVE-2025-50182
>=20
> Upstream patch:
> https://github.com/urllib3/urllib3/commit/7eb4a2aafe49a279c29b6d1f0ed0f42=
e97
> 36194f
>=20
> Signed-off-by: Yogita Urade <yogita.urade@windriver.com>
> Signed-off-by: Steve Sakoman <steve@sakoman.com>
> (cherry picked from commit 082b865d9814e7e7aca4466551a035199aa8b563)
> Signed-off-by: Sana Kazi <Kazi.S@bmwtechworks.in>
> ---
>  .../python3-urllib3/CVE-2025-50182.patch      | 112 ++++++++++++++++++
>  .../python/python3-urllib3_2.2.2.bb           |   1 +
>  2 files changed, 113 insertions(+)
>  create mode 100644 meta/recipes-devtools/python/python3-urllib3/CVE-2025=
-
> 50182.patch
>=20
> diff --git a/meta/recipes-devtools/python/python3-urllib3/CVE-2025-50182.=
patch
> b/meta/recipes-devtools/python/python3-urllib3/CVE-2025-50182.patch
> new file mode 100644
> index 00000000000..3c0efec1196
> --- /dev/null
> +++ b/meta/recipes-devtools/python/python3-urllib3/CVE-2025-50182.patch
> @@ -0,0 +1,112 @@
> +From 7eb4a2aafe49a279c29b6d1f0ed0f42e9736194f Mon Sep 17 00:00:00
> 2001
> +From: Illia Volochii <illia.volochii@gmail.com>
> +Date: Wed, 18 Jun 2025 16:30:35 +0300
> +Subject: [PATCH] Merge commit from fork
> +
> +CVE: CVE-2025-50182
> +Upstream-Status: Backport
> [https://github.com/urllib3/urllib3/commit/7eb4a2aafe49a279c29b6d1f0ed0f4=
2e97
> 36194f]
> +
> +Signed-off-by: Yogita Urade <yogita.urade@windriver.com>
> +---
> + docs/reference/contrib/emscripten.rst      |  2 +-
> + src/urllib3/contrib/emscripten/fetch.py    | 20 ++++++++++
> + test/contrib/emscripten/test_emscripten.py | 46 ++++++++++++++++++++++
> + 3 files changed, 67 insertions(+), 1 deletion(-)
> +
> +diff --git a/docs/reference/contrib/emscripten.rst
> b/docs/reference/contrib/emscripten.rst
> +index a8f1cda..4670757 100644
> +--- a/docs/reference/contrib/emscripten.rst
> ++++ b/docs/reference/contrib/emscripten.rst
> +@@ -68,7 +68,7 @@ Features which are usable with Emscripte
> + * Timeouts
> + * Retries
> + * Streaming (with Web Workers and Cross-Origin Isolation)
> +-* Redirects (determined by browser/runtime, not restrictable with urlli=
b3)
> ++* Redirects (urllib3 controls redirects in Node.js but not in browsers =
where
> behavior is determined by runtime)
> + * Decompressing response bodies
> +
> + Features which don't work with Emscripten:
> +diff --git a/src/urllib3/contrib/emscripten/fetch.py
> b/src/urllib3/contrib/emscripten/fetch.py
> +index a514306..6695821 100644
> +--- a/src/urllib3/contrib/emscripten/fetch.py
> ++++ b/src/urllib3/contrib/emscripten/fetch.py
> +@@ -403,6 +403,21 @@ def send_request(request: EmscriptenRequ
> +             raise _RequestError(err.message, request=3Drequest)
> +
> +
> ++def _is_node_js() -> bool:
> ++    """
> ++    Check if we are in Node.js.
> ++
> ++    :return: True if we are in Node.js.
> ++    :rtype: bool
> ++    """
> ++    return (
> ++        hasattr(js, "process")
> ++        and hasattr(js.process, "release")
> ++        # According to the Node.js documentation, the release name is a=
lways
> "node".
> ++        and js.process.release.name =3D=3D "node"
> ++    )
> ++
> ++
> + def streaming_ready() -> bool | None:
> +     if _fetcher:
> +         return _fetcher.streaming_ready
> +diff --git a/test/contrib/emscripten/test_emscripten.py
> b/test/contrib/emscripten/test_emscripten.py
> +index 5eaa674..fbf89fc 100644
> +--- a/test/contrib/emscripten/test_emscripten.py
> ++++ b/test/contrib/emscripten/test_emscripten.py
> +@@ -964,6 +964,51 @@ def test_redirects(
> +         selenium_coverage, testserver_http.http_host, testserver_http.h=
ttp_port
> +     )
> +
> ++@pytest.mark.with_jspi
> ++def test_disabled_redirects(
> ++    selenium_coverage: typing.Any, testserver_http: PyodideServerInfo
> ++) -> None:
> ++    """
> ++    Test that urllib3 can control redirects in Node.js.
> ++    """
> ++
> ++    @run_in_pyodide  # type: ignore[misc]
> ++    def pyodide_test(selenium_coverage: typing.Any, host: str, port: in=
t) -> None:
> ++        import pytest
> ++
> ++        from urllib3 import PoolManager, request
> ++        from urllib3.contrib.emscripten.fetch import _is_node_js
> ++        from urllib3.exceptions import MaxRetryError
> ++
> ++        if not _is_node_js():
> ++            pytest.skip("urllib3 does not control redirects in browsers=
.")
> ++
> ++        redirect_url =3D f"http://{host}:{port}/redirect"
> ++
> ++        with PoolManager(retries=3D0) as http:
> ++            with pytest.raises(MaxRetryError):
> ++                http.request("GET", redirect_url)
> ++
> ++            response =3D http.request("GET", redirect_url, redirect=3DF=
alse)
> ++            assert response.status =3D=3D 303
> ++
> ++        with PoolManager(retries=3DFalse) as http:
> ++            response =3D http.request("GET", redirect_url)
> ++            assert response.status =3D=3D 303
> ++
> ++        with pytest.raises(MaxRetryError):
> ++            request("GET", redirect_url, retries=3D0)
> ++
> ++        response =3D request("GET", redirect_url, redirect=3DFalse)
> ++        assert response.status =3D=3D 303
> ++
> ++        response =3D request("GET", redirect_url, retries=3D0, redirect=
=3DFalse)
> ++        assert response.status =3D=3D 303
> ++
> ++    pyodide_test(
> ++        selenium_coverage, testserver_http.http_host, testserver_http.h=
ttp_port
> ++    )
> ++
> +
> + @install_urllib3_wheel()
> + def test_insecure_requests_warning(
> +--
> +2.40.0
> diff --git a/meta/recipes-devtools/python/python3-urllib3_2.2.2.bb b/meta=
/recipes-
> devtools/python/python3-urllib3_2.2.2.bb
> index 95667d3fd85..498c4709948 100644
> --- a/meta/recipes-devtools/python/python3-urllib3_2.2.2.bb
> +++ b/meta/recipes-devtools/python/python3-urllib3_2.2.2.bb
> @@ -15,6 +15,7 @@ SRC_URI +=3D "file://CVE-2025-50181.patch \
>             file://CVE-2026-97689.patch \
>             file://CVE-2026-97687_p1.patch \
>             file://CVE-2026-97687_p2.patch \
> +           file://CVE-2025-50182.patch \
>             "
>=20
>  RDEPENDS:${PN} +=3D "\
> --
> 2.43.0


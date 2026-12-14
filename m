Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.22])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77556.1797261740551054631
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nokia.com header.s=selector1 header.b=qoc0xDKp;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: nokia.com, ip: 52.101.84.22, mailfrom: jakub.szczudlo@nokia.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dKOsmfmVqsQwbZ7O3qdsqfpdHMuAUnfbHRxuIdSXEUYJsyn480OkBD/xo75hiFt+4co85wc63Lv3TvN9G7Jf2bjecrlLydc/HSnBFQ/jOVEeqNX/xG8NcVlS2U68D4/FZuvikhqdDmx7L4LrSS7RcdMq/w35UlLRnJdUgwTXRBE3aCDpeeFbHs9GFFVGvFb97W5E3H7lEVBXx1IESv2sOkfZ8IjSONACJbpddRnG7F0H011lkzvBGQ15oDEHXfvtIhF+bMiWy5Wx8UBneay501G+EjoHEgsJ+MwCPzynWAWLplVz9+je5rUPMPVrSleujgEChaX60THWMebPxivqig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ozrgOenLUCym2mgVh8thmZ7ACNovEPIvT+/f9EFSUzE=;
 b=N1V/6byC8QkNALnZYG+KKsYQ+UcabIQVrFK1PJWW2IdGJhy2xbk1GMyhj7psJnpiT/n58gD4SdtL+OcFell0gFqtl/nfnW5FXT2kc42xRzLqr+BZBcaQi8RwG9dPzK92asHMAiwnZ5TZHAXVNQTPTlcGEMaQXdGgIcKblGmZkTZdmi7yz+QrEIiHgo74JlFigCzgPhY/hqiCjbLTlPelQlOx0NvrBQilbxRHbfIJLDrUg0fr9CIItaWNlIgwuh3JvSf6il4JB+K0Np1SNW0qSHR/17+w9f4kfoWnsLJTORstlGT+gV2BxOv9wgpCHqnpC0SZyDIKzPvyoZqF+m3fFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ozrgOenLUCym2mgVh8thmZ7ACNovEPIvT+/f9EFSUzE=;
 b=qoc0xDKpH0Dmh44aPncNk+i/KQXl/sm0DOKhJP7PfqARgiWfho3m535JkAh2DnbRFZTnohT0lZXhRZvaDJSwDZqkHEJMlTeD/vyRNCBMawt6H92aO5GVZajK59RkLskZnxWiF668Xy9xbG0Q6DSZHtvZLPg/V9qjx6uoYZIsok56DMtOJdGkqTFgjBv25x7hf3MsAcSNMuFc9h0kZZu+dyuMyWVe/2hifyOZ7icvMghzCJABXkRCEJIdlvTPz7h4hxf0Yan7Fz8toX3gQ8LvVqcwCyzjuurxkUcFBZsygRE+2l4fj1KpX5nLlcGDYFbd3AJkh8I6FjH9JMRoWoi84g==
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 (2603:10a6:150:357::20) by VI0PR07MB12386.eurprd07.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 15:22:16 +0000
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680]) by GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 15:22:16 +0000
From: "Jakub Szczudlo (Nokia)" <jakub.szczudlo@nokia.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "yoann.congal@smile.fr" <yoann.congal@smile.fr>, "Jakub Szczudlo (Nokia)"
	<jakub.szczudlo@nokia.com>
Subject: [scarthgap][PATCH 2/2] sqlite3: fix CVE-2026-50813
Thread-Topic: [scarthgap][PATCH 2/2] sqlite3: fix CVE-2026-50813
Thread-Index: AQHdi97mEqjVDgI9fEiY1IqDeoTTUA==
Date: Mon, 14 Dec 2026 15:22:16 +0000
Message-ID: <20261214152208.26233-2-jakub.szczudlo@nokia.com>
References: <20261214152208.26233-1-jakub.szczudlo@nokia.com>
In-Reply-To: <20261214152208.26233-1-jakub.szczudlo@nokia.com>
Accept-Language: en-US, en-150
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
x-ms-traffictypediagnostic: GV2PR07MB11919:EE_|VI0PR07MB12386:EE_
x-ms-publictraffictype: Email
client-request-id: 259b8ff2-18a7-4bbc-869c-4aae256c363f
request-id: f89b6089-7f13-4f10-ec3b-08df59f60934
x-ms-office365-filtering-correlation-id: f89b6089-7f13-4f10-ec3b-08df59f60934
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|12006099003|13003099007|38070700021|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: 83PX3sAPP45i23ZpiHUoqnT3jhVIrWKkjYMV/RSyZgNszjVWS2/JCGzJCvgR3stkzIEbcsTq6paO94zjcZ8RJpdc+WLPYvsb9Zu6kAk5ouls5uoDhEyre5lu5MK84Uy83UCyAGqFEZoj7R6YvcLj1uqS8vV1Sr0IHadrvMlFyfmZgURFqF4URs3ywCFg23LXv+yNIhPGcJI6IpE8hE3Q2mY4SQZfCVWCtdXG/C83UZoi1ahGrxFeuYEXDpSR3AZBaSGacJvQo6S4oYo9QRRitszbZ6fy+WEwOJPIvPFaKlRp5P81Mc0HNBJ0zJUgyPXTi4YHwFmeX3Y/fRq6GD7UA/nHULnxUEjFjuGEIzoIOk4XaOyAkq/i0RT6MqQ547EPUvXzDJp0TiW5ynph9iQ1QDVLyoQIvUl2q2i12i6uPbQZGsYVyBPbv3QLr1LuR3iJuGuXFprCW+rakeZ5FUtva/6rgvWnTXxA7ZUHGtpWRto5krG10hZBw02cD42XfIdd4R8KjElRZrb2NkurnrBBhsr9lS01orE1INFGIGxRzOV1+GIspWfASSER3f2mZ0gE60VLZ2szueaLPD+BvkA7DI95tIJB2mmTvAnq+Ip1ytNPtYgjZPJOMe7VmCLUAXybaBGPMOQElWIVqAwYKJY068BRI74rATgDX1+TVmjHw/F9LtpIy1BG6tXQ97Nwc2QX
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(12006099003)(13003099007)(38070700021)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?vRG6cegS4F9C284wgM3O50COGtNtldZItYPJcvyjWY6FYFdgIaBaIZ04Pq?=
 =?iso-8859-1?Q?dPLcGQsNva5HnW4V25FBtOxq8Q3l3quEMciKyzX03YRFYk1+7Fs24w7ZAy?=
 =?iso-8859-1?Q?TBrHR3L/lAerc/JL1tA47UrNstmujsOk8tDKxJtsvhohkeoNeNecaChjf6?=
 =?iso-8859-1?Q?i2pYVPyw/Ye/1t2qlyP7x23aGVjhSTcB21uJqy8vTfeFPf5UNgUfP/4x5V?=
 =?iso-8859-1?Q?RtkGAsmQD6PLwGa9c5xbDWmyAXlkxiQAW0YFjC5snp6SzndCzHBZUfj3N4?=
 =?iso-8859-1?Q?OYUpXDWZ5TsamrmAznRjLmadvGT1yLj/bWaDcm20rj2l+VA19/9cAy7TsX?=
 =?iso-8859-1?Q?ykMImPudtnq60P7q+8+mZjsCFanaiLKVSxFoiChn/JH052ga1biYKWSRIU?=
 =?iso-8859-1?Q?mHZrNS2aPPZ5by72+DlbmYQEim14x0N9azP7BpraSgeRrldfPEME5KTn/y?=
 =?iso-8859-1?Q?ftrlYvhz0b1h7Uua8JaUPXp0iOudBDgx3nTQRL/6NTXM8xrd1ctMWooF3v?=
 =?iso-8859-1?Q?nu6pomLXe3UQUQDpBGCAUVxIXGCdOIY557Otf+ICsB5Arz3s9yA2GriEZ+?=
 =?iso-8859-1?Q?UszqvhCD13cknI3hIHNeQcsok16jN+H96OzR+GpRA8QP3g9wQl4L6V99W/?=
 =?iso-8859-1?Q?iqjL8VOxkA4WknTwAPpkD9DWpLNBqATtvhV3UzHeQHK7JouINil25LbLy5?=
 =?iso-8859-1?Q?II/XyK6S20ctn29Tmqzg1QaUwbv2d7lzAq7slMFZk7iNnpIrfyDtUkzHR+?=
 =?iso-8859-1?Q?ZoiwfZcBx/YwqXWUEJeqJsmKMRiLBDr8WEyu0ibJRUvPFOv0Hbr2T+FflA?=
 =?iso-8859-1?Q?mP35PO6VsI0Ux8Fzs9juc40hdfz7/aDt/V1QU8ho8TzoHRMRJJAZyNkwul?=
 =?iso-8859-1?Q?rQCf6BWtuC124TzDvdOfU02dl/qL2cmnp4lwfxODaAt31f1ziQwksi2Ze2?=
 =?iso-8859-1?Q?SFYtgPIiOD/eSUnIjKcEXxI/l60rCcHQHd8ibgTmb7pxWQF+CHris+Yilu?=
 =?iso-8859-1?Q?HO0CsJOiWGYnLAxrrSuxas4UezPdDbKIhT7TFqjXfd6Yl+copioLMO+tsx?=
 =?iso-8859-1?Q?DgkB3U2WZ0dQsbvEyBHsHE8ju1x/5xi1T3gvQ1H45AFm3uWR1FBUpWwIFS?=
 =?iso-8859-1?Q?xpQWe2R7bA9mJL6+xsVubZJMpvgcTg3lhBkfxJSOkAKHFtRrg7MSFzJA56?=
 =?iso-8859-1?Q?Wtuln2fEoTC1H7FNiYHKYSdpIhi0U1HkukOKmn1zgbCeQyVVzEoMbQ7JOt?=
 =?iso-8859-1?Q?9iJArOTnka2eqWZ88IaKJhv38E5rMXPRIgjZF9RoN1rAFs7+v1RTbzkiA1?=
 =?iso-8859-1?Q?kvhFMLYmZrTTKhY696q6P+LjUnYujWBxagiysdsxuzvEgJsnu4y2D0I2Jz?=
 =?iso-8859-1?Q?riHYi03M/XbVXqcQ1PZasTWsPbLP4yArkTgrkIurRq1uBJdFSZGh0kgNbF?=
 =?iso-8859-1?Q?xUTBao5uLBdvGUNTaWzgEIJYUZGcQdJ+FQzwhQJ7FBbO1RZ+ozrDTwW/3y?=
 =?iso-8859-1?Q?TWfc2bGShL0tFnGF7O88eBnpHglV8CdYao1tdvY7n005F7E5qdmA1RVGY6?=
 =?iso-8859-1?Q?y1Qgh/MBhYa4EILIGrZEAixAp5WNTP4jjAjyr5iZyd9N6vG7Rp41Ndcosu?=
 =?iso-8859-1?Q?3PS04hibiEJcrzyCT9f1lIkK5KCS6DYRidcMixdydmBpDdlL1tZ/c6roI4?=
 =?iso-8859-1?Q?XqA3CKBF4pNiMGmCs28remLroeFWjMOPYXplcUT0K9rQiGZNABfqZEoEY3?=
 =?iso-8859-1?Q?XwhDzHnAvG+Nod9Yn4RYAel9ssP6qmnLoFuIlvOFWciiXbTr/HNqFG+Mym?=
 =?iso-8859-1?Q?P/C1t5ldeQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR07MB11919.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f89b6089-7f13-4f10-ec3b-08df59f60934
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 15:22:16.0592
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hW9Wa3LOO324UftEc9y9z4Mhq6Fe/fcLWZOxYHti6ZKIRkxmAa3CWnxBpXMj0P6vY47NJbdWcSr0faD5jOdecXrWbhaHsulLF46IsjTUfz0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR07MB12386
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252828

Backport patch to fix CVE-2026-50813.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-50813

Upstream fix:
  https://github.com/sqlite/sqlite/commit/c597ed79d1bd03f57198d10d1f431adda=
293cf2e

Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
---
 .../sqlite/sqlite3/CVE-2026-50813.patch       | 38 +++++++++++++++++++
 meta/recipes-support/sqlite/sqlite3_3.45.3.bb |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patc=
h

diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch b/met=
a/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch
new file mode 100644
index 0000000000..e71bf78cf0
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch
@@ -0,0 +1,38 @@
+From c597ed79d1bd03f57198d10d1f431adda293cf2e Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Thu, 21 May 2026 14:58:36 +0000
+Subject: [PATCH] Fix a buffer overread in the session module that could oc=
cur when
+ processing a corrupt changeset.
+
+FossilOrigin-Name: 869a51ae84dfaaf824c872e4b3024f35eea7fa67bb584759a2d42eb=
f8404ef6e
+
+CVE: CVE-2026-50813
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/c597ed7=
9d1bd03f57198d10d1f431adda293cf2e]
+
+Backport Changes:
+- Omitted the sessionVarintGetSafe() hunk (getVarint32() ->
+  sessionVarintGet()) because that function does not exist in SQLite
+  3.45.3; it was added later (3.52.0).
+- Omitted ext/session/sessionC.test, manifest and manifest.uuid because
+  the autoconf tarball does not carry them
+
+Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
+---
+ sqlite3.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletions(-)
+
+diff --git a/sqlite3.c b/sqlite3.c
+index 08c593e55..8abc159a1 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -223580,7 +223580,9 @@
+ ** bytes read.
+ */
+ static int sessionVarintGet(const u8 *aBuf, int *piVal){
+-  return getVarint32(aBuf, *piVal);
++  int ret =3D getVarint32(aBuf, *piVal);
++  *piVal =3D (*piVal & 0x7FFFFFFF);
++  return ret;
+ }
+=20
+ /* Load an unaligned and unsigned 32-bit integer */
diff --git a/meta/recipes-support/sqlite/sqlite3_3.45.3.bb b/meta/recipes-s=
upport/sqlite/sqlite3_3.45.3.bb
index 30c872cee5..5a2607979e 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.45.3.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.45.3.bb
@@ -25,6 +25,7 @@ SRC_URI =3D "http://www.sqlite.org/2024/sqlite-autoconf-$=
{SQLITE_PV}.tar.gz \
            file://CVE-2026-119371.patch \
            file://CVE-2026-119591.patch \
            file://CVE-2026-50812.patch \
+           file://CVE-2026-50813.patch \
           "
 SRC_URI[sha256sum] =3D "b2809ca53124c19c60f42bf627736eae011afdcc205bb48270=
a5ee9a38191531"
=20
--=20
2.45.0


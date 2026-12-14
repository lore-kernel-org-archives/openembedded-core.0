Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.8])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77553.1797261724535081451
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nokia.com header.s=selector1 header.b=mJ7PGsbH;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: nokia.com, ip: 40.107.162.8, mailfrom: jakub.szczudlo@nokia.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CsiKlUaNLUYoDwCZa71trq0evjO+al6HSFZD99Dy5PIfTUUEGprVZpb3ZarvfmmnbFJC9Zmesa0LWLQr1jfRH9E/eGcjZbIMnRIVU2oPGlvNGLyvBH4+7lL/N/5QLJKF4oBiIJyNR1oXDltE7eAZlKCgrF5FmpED8wfwsEycuX62gk1Cf3RP3SPAOwYqx4lm18i3jgULf+HPkmx//U0TPsz3XzUfi4xZ38ENDv7fLRp5n5VzjzZhA51OtqAh4iXEMvERYtnk9hjFEptEbByChtqwap2czUlPukAWDaBOxdB61xaUx5I+eMtDRSJWKCNjs7yT6+pO0WlbJLM+jgB2qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pIs40MHMp1Zn8KkufWkL4mOymyP9zIvlwJ9k9hclL4E=;
 b=RabUi52ohcS+LxS/cFWMGhuZeQucdOP55GNq1irYn2P13H1mDXxUS5oKOKzj0rBDo10RaLrVeXqH0WnEJZmQ/lJcTf9A6esseY8ktIo1kzNy6HYdkhm9E19b7TFm/ek/grFyweHfA7jV3YwRCQxI5FjprzmgKA7JFfrWR6UqlawCVs8YeBQyBNrqXL20awuWMIDzg6bsUI3FQX1KDEzOG6dWyA/u+oD1mSQhAo+u47XRf5/+vxWcgWZP5QyuIzpkbY931PWnwbIV2wjRNTrKw2g+j4Zs0zJSENk5eO1n46LS7oguxoGU7FzjRFxdHzJiLUcnucDz8mMkwzueSwww0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pIs40MHMp1Zn8KkufWkL4mOymyP9zIvlwJ9k9hclL4E=;
 b=mJ7PGsbHpVEwZCC6xJ4/Hr7vQm6gtnp3iuCjVeSlakaOihJdYcFQt4gK3OoM2d5gglLSF1keDKLpdDeQNSQu6Ux7xdKnXKWBSIsZ6/fpzlKWkskNM3thHSP0dCa109MHe/nOH0s8DxeeQglxn60ChJt/hRpUDaXpQG75kWC+cd7XWRu+RyM7IG6CvPX3AtQ/CrqZzpTGlInd5pJ40PZ/Y5pbtHPfiUjy7sx6fPonaLiLCmgUirZLb1np6Hjv8GHN2tn/MH1TNxoPPAmtrsCBt3OKHlyJVKoTVmesNGCe0aF1p47DhsbF4OCHa9SOu07qG+G8dDvBZTD0/n+MDtwDpQ==
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 (2603:10a6:150:357::20) by AS8PR07MB7688.eurprd07.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 15:22:01 +0000
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680]) by GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 15:22:01 +0000
From: "Jakub Szczudlo (Nokia)" <jakub.szczudlo@nokia.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "yoann.congal@smile.fr" <yoann.congal@smile.fr>, "Jakub Szczudlo (Nokia)"
	<jakub.szczudlo@nokia.com>
Subject: [wrynose][PATCH 2/2] sqlite3: fix CVE-2026-50813
Thread-Topic: [wrynose][PATCH 2/2] sqlite3: fix CVE-2026-50813
Thread-Index: AQHdi97dI2Phd7vONEqyauXz5yymDg==
Date: Mon, 14 Dec 2026 15:22:00 +0000
Message-ID: <20261214152154.26060-2-jakub.szczudlo@nokia.com>
References: <20261214152154.26060-1-jakub.szczudlo@nokia.com>
In-Reply-To: <20261214152154.26060-1-jakub.szczudlo@nokia.com>
Accept-Language: en-US, en-150
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
x-ms-traffictypediagnostic: GV2PR07MB11919:EE_|AS8PR07MB7688:EE_
x-ms-publictraffictype: Email
client-request-id: 3192a17b-fd97-4205-b170-9db636efb787
request-id: 7007921b-b88a-4535-e0e0-08df59f60039
x-ms-office365-filtering-correlation-id: 7007921b-b88a-4535-e0e0-08df59f60039
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|13003099007|38070700021|18002099003|22082099003|260925021311599003|260925022911599003|260925021911599003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: 6SY6IrwhLpkHwWv+TnatoSm7tobNQ8ak4Si4WUxzgcajgCdF7hDWtC0EORZi7yt/s58xBZPnYoAl07t3ZfmVBvwKvl5SQc+23JKMec+CZIGUs0NNQzVGVpIal+n36WqFL5BafJQnF3yrQLaM3eCQGKQ2jYabYU/ifHlqtSslr0smIqsiSqLm1jzioxtxcxvgoPsDmAJzE9zEhZ+VxZ+jrxDbABo6ZmX2fNst8pdwhGzY/2NSBOeuh39KlGATnHsQSFgKRbT4rI1fSG+yeA7N+4bXemdvY780eTPscdXzK+NsTXe2ddV+5UkovyEaxpy6YosJiyaJOOHI7rW7EK0k2tB+ch66HGQtN8ztiR0qFIhej2wqaBBK4UqY7VroPaIoZeegcED1nemP31Zt0/g+h+sv77YlTRImQ3UNdEjcm7C14WPOsQk4crbEfqbuwQ4gG2PU2gLMhqkqOA72u19++uIg1eR8OmfzS0j4heWHeINJV3wHOm5JaM17A9Qu48mT11HNjUhhXHxIiCc1HdczRsDAG+v2VwcyiCdSCk8hPjeQgPTQi39o0vU8VIEhKoxZVld1bfMA6ukRE1oOS61n7nREXX4C7osdX7lKIbLVbYlq1CIMuAYL1F+2IDz2Mjnp2cSG0M8dN2KOkveTtwiwfOFfxpPlAQEMl0zaLJYGbe1wYQyizRDJxkSG1/oLeT4/HzgE9svdBrkL+DEAbqJ2ZgsTd8YIojpbfkWaiQXWZY4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(13003099007)(38070700021)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?fhzK/XIu3XvzuQJ/6/GPu10gFDkblNbYtzqCIcJMJ0RRaV6tHi5bmfNRRe?=
 =?iso-8859-1?Q?leATs03MAoKGprBPHh5LPdMmVRV67SqaF2p+WugviEsuPNdTyln3JJeDmL?=
 =?iso-8859-1?Q?i5J7YmiDj2AJFYxnba2qj6SM5emT6u9JLvBiKP0YhGaOKCkf7DKTLGvXGP?=
 =?iso-8859-1?Q?/AVdjCGdx5cd0bKWPWkFAjuy3CYFRWdf4qln9Lbxabmzl3eLieKjpereW7?=
 =?iso-8859-1?Q?y/bbIC4KaIHePVgReUMYVDh7yyEu8IWJd3ErigoH/IMw/LFwvVAFfnpsJ9?=
 =?iso-8859-1?Q?FUfCBK2obN/e1+RQBvf7mHH9M0seyahv4w17WFpyI4fEpYYJ67o3EACMxl?=
 =?iso-8859-1?Q?u9xBVQ1AhWYOLzdak3yTl7lpAbkF8JPhAZhz+vLFRFS98Cm8CuKxhsPE+T?=
 =?iso-8859-1?Q?wDBf8D316ZVORvpodDab7nEBkwsmkjoDdm+wRENNybgDp58a93cftDAPyp?=
 =?iso-8859-1?Q?n2siQ+OIzlb5z/hMJXasw5Vybj8dN6fkjipi6LnENZSyr6Dy0fZotPJH4o?=
 =?iso-8859-1?Q?3NqSu8d+Fs6PeL9sm0sB8qybTLjpIruSh3g4c66FJ89ko3U92VoB28/7Sk?=
 =?iso-8859-1?Q?qDnu4TEs5+UirV/apOAme5DnbRyHqt+NaELWhKPBnS4mO1tcMGomv3tZ6k?=
 =?iso-8859-1?Q?UC5k4t/dBnbG5aSfurNs64Ed7h2lVOfv6KKXidUHep5q3n5wg7NnuVlrje?=
 =?iso-8859-1?Q?us9TCuyWl3nzy0ftEs2FXI5Yz1KlA2w3CxB+lO1X+A0oPEPZDHk/N1Gsxd?=
 =?iso-8859-1?Q?3t2Ccd6ysvLQj/HknwrUX/CRLZI4Kurh8kfa4F7rToChm9KwIPE0PMJjaH?=
 =?iso-8859-1?Q?nYYS6oJnmXFbfYsG0WDd4qBSL851kpZly1o8ADnzaN5XWSt5NMWkg/1ibl?=
 =?iso-8859-1?Q?E8L14MsFDvt+clexqyJe36GyZb3cWiwKN/v8/VFg1FZkl4i6nKU3JpAp+S?=
 =?iso-8859-1?Q?73feekhlX46k+/ySqWiQqOPEyE9nP9XhHUlSyTa+ymJ4VM34l9bjQfANkj?=
 =?iso-8859-1?Q?lnoJTI3a7GVcSIzxZElUz8eqiJO3gxCNkBjdKwBhuNyptkGD28dm5Ais/j?=
 =?iso-8859-1?Q?LYJYv452xCXzlrXtaQ78sH9RmYISZnAkySRsOD3tEkiRooCX9KMMpCarOv?=
 =?iso-8859-1?Q?nocJm8GKJ9zDxYgdDnkUBaw089ZYHqG6q2xffuyH4RoHx1WktjFiBnPvmj?=
 =?iso-8859-1?Q?e3cU7sFgnIe3lE2+zz9zddj1Rn/9/BU0AndDscmJ5O/CmnljBTYujZkrmy?=
 =?iso-8859-1?Q?wVbXhKk1tm0sANYqDohEtgutV93zho3xHox0bvyymwAvqSzIKzOfeULOAN?=
 =?iso-8859-1?Q?eEKVMzBXimE59dLDwL2hvgpjWFDLEGcMecvy1VCMoGYf2wwoKhy3EZHlBX?=
 =?iso-8859-1?Q?QwHT6s+QAyDtrhRov8W+T6zgaDt6Ev6o3xXYmW+q6soczMMKKTtx7hhW0/?=
 =?iso-8859-1?Q?18YnHHH6y8cM1bHRDakCLzpDIMOgIt0tza8FBr4rZ9Tde+8hMtKcbUHpe6?=
 =?iso-8859-1?Q?KVE583dxFfumM52mvOiePP9jPbTraplaWNublCYD9tDNiJnm6LqVM3sk9p?=
 =?iso-8859-1?Q?ilHLkZOHog3Fd/5ruRuBpdLLoLuacEMPI2UmTup9ru3vIkXnVnMreu8l5v?=
 =?iso-8859-1?Q?KCDx9SPfMKdj9KZVrpWN/DsuOQTlrtY064wPTxERap7Ltpc67Jy6wITOIB?=
 =?iso-8859-1?Q?WdQWn+URxPS0cN1/2C/7ySkH0gmy4l+1yqVe62mBQWQ8pO6SdXMgRAVJ4h?=
 =?iso-8859-1?Q?5uLzBz6VKMWdR/he+33HIzs2C1F/pHWX1kZ4lAGwZOP2jvJ7bch6R4dMcO?=
 =?iso-8859-1?Q?7U15OFjf1g=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR07MB11919.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7007921b-b88a-4535-e0e0-08df59f60039
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 15:22:00.9980
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NcbNDHqWUNl+fK0MJTF3pa9ybzXJNnpBEcz8BSb+k6Sq+xAuKY94tF19XxjYXgEa0OWo0K4tK4Y9pgVzoQWtpKoToL0G1T2dzSJQG8y3Kgo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR07MB7688
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252817

Backport patch to fix CVE-2026-50813.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-50813

Upstream fix:
  https://github.com/sqlite/sqlite/commit/c597ed79d1bd03f57198d10d1f431adda=
293cf2e

Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
---
 .../sqlite/sqlite3/CVE-2026-50813.patch       | 38 +++++++++++++++++++
 meta/recipes-support/sqlite/sqlite3_3.51.3.bb |  1 +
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
diff --git a/meta/recipes-support/sqlite/sqlite3_3.51.3.bb b/meta/recipes-s=
upport/sqlite/sqlite3_3.51.3.bb
index 68cee4033b..5c51c6f06c 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.51.3.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.51.3.bb
@@ -24,4 +24,5 @@ SRC_URI +=3D "\
 	file://CVE-2026-119371.patch \
 	file://CVE-2026-119591.patch \
 	file://CVE-2026-50812.patch \
+	file://CVE-2026-50813.patch \
 "
--=20
2.45.0


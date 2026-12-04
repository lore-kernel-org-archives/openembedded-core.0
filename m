Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3062.1796407242742658592
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=gJHdLrpy;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=fUlcLSuO;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2423750a2-b73a36f5-0179-424b-bc3e-cacea42c26a3-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407251;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=2Kfc+f1sEyB76Z9obdtDx8GLFvKMsSGbTYbQVGux2kw=;
	b=gJHdLrpylcZc2ibBwooqGucA7qtC/Y65lEY0UgdXhQZGicSR80kn7x4aX8+khUyo
	oV1axNvJseQIPwYTbi+lv3eNPUoB5ay0jz3FTBwaWkj/ZhMskJGmiOVKQEwS/aiIdDg
	Hnw1b7/5Jq8q/JhDNhUVT9CE3sczodEljconS+0g=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407251;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=2Kfc+f1sEyB76Z9obdtDx8GLFvKMsSGbTYbQVGux2kw=;
	b=fUlcLSuOnnlCRkqHp9XQJJy3QjyXc/O7WphDrM4gsF8lwsubOkld7ZnjbXvlCk2q
	uNeEKi/HXkp5YIrhVte62qdrYXUHUgLb8KN35/3VM7N8TlxVu02vg2PMm3f7VjEpYN7
	Wp4ZUdOEbdYjw9wQ/F33zU6UGz1PoPMTdUh6VlnQ=
Content-Type: multipart/mixed; boundary="===============2924223868094201764=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Sumanth Gavini <sumanth.gavini@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] less: upgrading to 710 SUCCEEDED
Message-ID: <010101a2423750a2-b73a36f5-0179-424b-bc3e-cacea42c26a3-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:51 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252066

--===============2924223868094201764==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *less* to *710* has Succeeded.

Next steps:
    - apply the patch: git am 0001-less-upgrade-704-710.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 882e04e35f199d51900d05fc8f0a8044d8b4cd0f Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:26:44 +0000
Subject: [PATCH] less: upgrade 704 -> 710

======================================================================
Major changes between "less" versions 704 and 710
---
 meta/recipes-extended/less/{less_704.bb => less_710.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/less/{less_704.bb => less_710.bb} (94%)

diff --git a/meta/recipes-extended/less/less_704.bb b/meta/recipes-extended/less/less_710.bb
similarity index 94%
rename from meta/recipes-extended/less/less_704.bb
rename to meta/recipes-extended/less/less_710.bb
index dc841a9ae6..f3f5ebd6a1 100644
--- a/meta/recipes-extended/less/less_704.bb
+++ b/meta/recipes-extended/less/less_710.bb
@@ -29,7 +29,7 @@ SRC_URI = "http://www.greenwoodsoftware.com/${BPN}/${BPN}-${PV}.tar.gz \
            file://run-ptest \
            "
 
-SRC_URI[sha256sum] = "20a0b0a2bb2525fa53c7eee9beb854b4c9cf172eabb209af7020743547bfe9fb"
+SRC_URI[sha256sum] = "d1008fb78dcae1323ddab664bcb352a61f022b1b131bd8018548e021d975ec7a"
 
 UPSTREAM_CHECK_URI = "http://www.greenwoodsoftware.com/less/download.html"
 
-- 
2.47.1


--===============2924223868094201764==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="less-changelog.txt"

======================================================================
Major changes between "less" versions 704 and 710

--===============2924223868094201764==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/less: PV changed from "704" to "710"
packages/x86-64-v3-poky-linux/less: SRC_URI changed from "http://www.greenwoodsoftware.com/less/less-704.tar.gz file://run-ptest" to "http://www.greenwoodsoftware.com/less/less-710.tar.gz file://run-ptest"
packages/x86-64-v3-poky-linux/less: PKGV changed from 704 [default] to 710 [default]
packages/x86-64-v3-poky-linux/less/less-dbg: PV changed from "704" to "710"
packages/x86-64-v3-poky-linux/less/less-dbg: PKGSIZE changed from 982408 to 1024616 (+4%)
packages/x86-64-v3-poky-linux/less/less-dbg: FILELIST: removed "/usr/bin/.debug/lesskey /usr/bin/.debug/less.less /usr/libexec/.debug/lessecho", added "/usr/libexec/.debug/lessecho_t /usr/bin/.debug/less_t"
packages/x86-64-v3-poky-linux/less/less-dbg: PKGV changed from 704 [default] to 710 [default]
packages/x86-64-v3-poky-linux/less/less-dev: PV changed from "704" to "710"
packages/x86-64-v3-poky-linux/less/less-dev: RRECOMMENDS: removed "update-alternatives-opkg-dev"
packages/x86-64-v3-poky-linux/less/less-dev: PKGV changed from 704 [default] to 710 [default]
packages/x86-64-v3-poky-linux/less/less-doc: PV changed from "704" to "710"
packages/x86-64-v3-poky-linux/less/less-doc: PKGSIZE changed from 131257 to 135750 (+3%)
packages/x86-64-v3-poky-linux/less/less-doc: FILELIST: removed "/usr/share/man/man1/lesskey.1", added "/usr/share/man/man5/lesskey.5"
packages/x86-64-v3-poky-linux/less/less-doc: PKGV changed from 704 [default] to 710 [default]
packages/x86-64-v3-poky-linux/less/less-locale: PV changed from "704" to "710"
packages/x86-64-v3-poky-linux/less/less-locale: PKGV changed from 704 [default] to 710 [default]
packages/x86-64-v3-poky-linux/less/less-ptest: PV changed from "704" to "710"
packages/x86-64-v3-poky-linux/less/less-ptest: PKGSIZE changed from 11603240 to 11927302 (+3%)
packages/x86-64-v3-poky-linux/less/less-ptest: FILELIST: added "/usr/lib/less/ptest/lt/osc8-hilite.lt"
packages/x86-64-v3-poky-linux/less/less-ptest: PKGV changed from 704 [default] to 710 [default]
packages/x86-64-v3-poky-linux/less/less-src: PV changed from "704" to "710"
packages/x86-64-v3-poky-linux/less/less-src: PKGSIZE changed from 940404 to 955595 (+2%)
packages/x86-64-v3-poky-linux/less/less-src: FILELIST: directory renamed /usr/src/debug/less/704/lesstest -> /usr/src/debug/less/710/lesstest, removed "/usr/src/debug/less/704/decode.c /usr/src/debug/less/704/input.c /usr/src/debug/less/704/lesskey.h /usr/src/debug/less/704/lesskey.c /usr/src/debug/less/704/jump.c /usr/src/debug/less/704/less.h /usr/src/debug/less/704/linenum.c /usr/src/debug/less/704/lsystem.c /usr/src/debug/less/704/mark.c /usr/src/debug/less/704/cvt.c /usr/src/debug/less/704/main.c /usr/src/debug/less/704/lang.h /usr/src/debug/less/704/evar.c /usr/src/debug/less/704/brac.c /usr/src/debug/less/704/lesskey_parse.c /usr/src/debug/less/704/lessecho.c /usr/src/debug/less/704/line.c /usr/src/debug/less/704/edit.c /usr/src/debug/less/704/ifile.c /usr/src/debug/less/704/screen.c /usr/src/debug/less/704/xbuf.c /usr/src/debug/less/704/xbuf.h /usr/src/debug/less/704/output.c /usr/src/debug/less/704/charset.c /usr/src/debug/less/704/command.c /usr/src/debug/less/704/filename.
 c /usr/src/debug/less/704/forwback.c /usr/src/debug/less/704/funcs.h /usr/src/debug/less/704/help.c /usr/src/debug/less/704/pattern.c /usr/src/debug/less/704/version.c /usr/src/debug/less/704/option.c /usr/src/debug/less/704/optfunc.c /usr/src/debug/less/704/signal.c /usr/src/debug/less/704/option.h /usr/src/debug/less/704/opttbl.c /usr/src/debug/less/704/os.c /usr/src/debug/less/704/ch.c /usr/src/debug/less/704/prompt.c /usr/src/debug/less/704/cmdbuf.c /usr/src/debug/less/704/search.c /usr/src/debug/less/704/position.c /usr/src/debug/less/704/ttyin.c /usr/src/debug/less/704/tags.c", added "/usr/src/debug/less/710/decode.c /usr/src/debug/less/710/input.c /usr/src/debug/less/710/lmsg.c /usr/src/debug/less/710/lesskey.h /usr/src/debug/less/710/lmsg.h /usr/src/debug/less/710/linenum.c /usr/src/debug/less/710/jump.c /usr/src/debug/less/710/less.h /usr/src/debug/less/710/lsystem.c /usr/src/debug/less/710/mark.c /usr/src/debug/less/710/cvt.c /usr/src/debug/less/710/main.c /usr/src/debug/l
 ess/710/lang.h /usr/src/debug/less/710/evar.c /usr/src/debug/less/710/brac.c /usr/src/debug/less/710/lesskey_parse.c /usr/src/debug/less/710/lessecho.c /usr/src/debug/less/710/line.c /usr/src/debug/less/710/edit.c /usr/src/debug/less/710/ifile.c /usr/src/debug/less/710/screen.c /usr/src/debug/less/710/xbuf.c /usr/src/debug/less/710/xbuf.h /usr/src/debug/less/710/output.c /usr/src/debug/less/710/charset.c /usr/src/debug/less/710/command.c /usr/src/debug/less/710/filename.c /usr/src/debug/less/710/forwback.c /usr/src/debug/less/710/funcs.h /usr/src/debug/less/710/help.c /usr/src/debug/less/710/pattern.c /usr/src/debug/less/710/version.c /usr/src/debug/less/710/option.c /usr/src/debug/less/710/optfunc.c /usr/src/debug/less/710/signal.c /usr/src/debug/less/710/option.h /usr/src/debug/less/710/opttbl.c /usr/src/debug/less/710/os.c /usr/src/debug/less/710/ch.c /usr/src/debug/less/710/prompt.c /usr/src/debug/less/710/cmdbuf.c /usr/src/debug/less/710/search.c /usr/src/debug/less/710/positio
 n.c /usr/src/debug/less/710/ttyin.c /usr/src/debug/less/710/tags.c"
packages/x86-64-v3-poky-linux/less/less-src: PKGV changed from 704 [default] to 710 [default]
packages/x86-64-v3-poky-linux/less/less-staticdev: PV changed from "704" to "710"
packages/x86-64-v3-poky-linux/less/less-staticdev: PKGV changed from 704 [default] to 710 [default]
packages/x86-64-v3-poky-linux/less/less: RDEPENDS: removed all items "update-alternatives-opkg"
packages/x86-64-v3-poky-linux/less/less: PV changed from "704" to "710"
packages/x86-64-v3-poky-linux/less/less: PKGSIZE changed from 317987 to 328211 (+3%)
packages/x86-64-v3-poky-linux/less/less: FILELIST: removed "/usr/libexec/lessecho /usr/bin/less.less /usr/bin/lesskey", added "/usr/bin/less_t /usr/libexec/lessecho_t"
packages/x86-64-v3-poky-linux/less/less: PKGV changed from 704 [default] to 710 [default]
packages/x86-64-v3-poky-linux/less/less: pkg_postinst cleared:
  @@ -1,3 +0,0 @@
  -#!/bin/sh
  -set -e
  -	update-alternatives --install /usr/bin/less less /usr/bin/less.less 100
  --
packages/x86-64-v3-poky-linux/less/less: pkg_prerm cleared:
  @@ -1,3 +0,0 @@
  -#!/bin/sh
  -set -e
  -	update-alternatives --remove  less /usr/bin/less.less
  --

--===============2924223868094201764==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/less/less-dev: RRECOMMENDS: removed "update-alternatives-opkg-dev"
packages/x86-64-v3-poky-linux/less/less-doc: FILELIST: removed "/usr/share/man/man1/lesskey.1", added "/usr/share/man/man5/lesskey.5"
packages/x86-64-v3-poky-linux/less/less-ptest: FILELIST: added "/usr/lib/less/ptest/lt/osc8-hilite.lt"
packages/x86-64-v3-poky-linux/less/less: FILELIST: removed "/usr/bin/lesskey /usr/libexec/lessecho /usr/bin/less.less", added "/usr/bin/less_t /usr/libexec/lessecho_t"
packages/x86-64-v3-poky-linux/less/less: RDEPENDS: removed all items "update-alternatives-opkg"
packages/x86-64-v3-poky-linux/less/less: pkg_postinst cleared:
  @@ -1,3 +0,0 @@
  -#!/bin/sh
  -set -e
  -	update-alternatives --install /usr/bin/less less /usr/bin/less.less 100
  --
packages/x86-64-v3-poky-linux/less/less: pkg_prerm cleared:
  @@ -1,3 +0,0 @@
  -#!/bin/sh
  -set -e
  -	update-alternatives --remove  less /usr/bin/less.less
  --

--===============2924223868094201764==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="0001-less-upgrade-704-710.patch"

RnJvbSA4ODJlMDRlMzVmMTk5ZDUxOTAwZDA1ZmM4ZjBhODA0NGQ4YjRjZDBmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNToyNjo0NCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxl
c3M6IHVwZ3JhZGUgNzA0IC0+IDcxMAoKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQpNYWpvciBjaGFuZ2VzIGJldHdl
ZW4gImxlc3MiIHZlcnNpb25zIDcwNCBhbmQgNzEwCi0tLQogbWV0YS9yZWNpcGVzLWV4dGVuZGVk
L2xlc3Mve2xlc3NfNzA0LmJiID0+IGxlc3NfNzEwLmJifSB8IDIgKy0KIDEgZmlsZSBjaGFuZ2Vk
LCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1leHRl
bmRlZC9sZXNzL3tsZXNzXzcwNC5iYiA9PiBsZXNzXzcxMC5iYn0gKDk0JSkKCmRpZmYgLS1naXQg
YS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvbGVzcy9sZXNzXzcwNC5iYiBiL21ldGEvcmVjaXBlcy1l
eHRlbmRlZC9sZXNzL2xlc3NfNzEwLmJiCnNpbWlsYXJpdHkgaW5kZXggOTQlCnJlbmFtZSBmcm9t
IG1ldGEvcmVjaXBlcy1leHRlbmRlZC9sZXNzL2xlc3NfNzA0LmJiCnJlbmFtZSB0byBtZXRhL3Jl
Y2lwZXMtZXh0ZW5kZWQvbGVzcy9sZXNzXzcxMC5iYgppbmRleCBkYzg0MWE5YWU2Li5mM2Y1ZWJk
NmExIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvbGVzcy9sZXNzXzcwNC5iYgor
KysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvbGVzcy9sZXNzXzcxMC5iYgpAQCAtMjksNyArMjks
NyBAQCBTUkNfVVJJID0gImh0dHA6Ly93d3cuZ3JlZW53b29kc29mdHdhcmUuY29tLyR7QlBOfS8k
e0JQTn0tJHtQVn0udGFyLmd6IFwKICAgICAgICAgICAgZmlsZTovL3J1bi1wdGVzdCBcCiAgICAg
ICAgICAgICIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjIwYTBiMGEyYmIyNTI1ZmE1M2M3ZWVl
OWJlYjg1NGI0YzljZjE3MmVhYmIyMDlhZjcwMjA3NDM1NDdiZmU5ZmIiCitTUkNfVVJJW3NoYTI1
NnN1bV0gPSAiZDEwMDhmYjc4ZGNhZTEzMjNkZGFiNjY0YmNiMzUyYTYxZjAyMmIxYjEzMWJkODAx
ODU0OGUwMjFkOTc1ZWM3YSIKIAogVVBTVFJFQU1fQ0hFQ0tfVVJJID0gImh0dHA6Ly93d3cuZ3Jl
ZW53b29kc29mdHdhcmUuY29tL2xlc3MvZG93bmxvYWQuaHRtbCIKIAotLSAKMi40Ny4xCgo=

--===============2924223868094201764==--

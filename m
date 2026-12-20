Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27340.1797743388706437933
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 21:09:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=lnBymBmO;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=VXgNAgoI;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a291db24f7-56ef5aeb-d270-48c9-8ac9-1595e5c13ac9-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797743388;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=CxbyM5GmyRIu/9U+zCf/U4z7g3oQYYNyHDoxUL4aTXY=;
	b=lnBymBmOs8TD+fmsdxkX+/TbZcLSvcjoEVq6bxleIOV1OKpXYal5uplZkA6KzuNH
	/qIbwmtVb7dduAx4/i0Hbi66mz6YXX6XfNifYWe4lASbUSbmNd1B2GQM95YKXgsWHnO
	fsivOFaMsd9cFG1T8h2ZOXgypxpNwAaOnzQiZn+w=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797743388;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=CxbyM5GmyRIu/9U+zCf/U4z7g3oQYYNyHDoxUL4aTXY=;
	b=VXgNAgoI+zW0Ox97Rn4QSL5oosazfDBg06CteSWLrbNDRT/bDYhXajHhvMFDCsnm
	YpZIHmYXsds2bWUpjExkN+TJRI1AfFtpZyvFdV1RMI5w8Y6qSNlf7VFgtAVzWEGT/5B
	ek93STOPbCBGZ7gKVh4jlRHYcZgTgU0rZkX2JwBA=
Content-Type: multipart/mixed; boundary="===============6194541999542820902=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Sumanth Gavini <sumanth.gavini@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] man-pages: upgrading to 6.21 SUCCEEDED
Message-ID: <010101a291db24f7-56ef5aeb-d270-48c9-8ac9-1595e5c13ac9-000000@us-west-2.amazonses.com>
Date: Sun, 20 Dec 2026 05:09:47 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.20-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 05:09:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253411

--===============6194541999542820902==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *man-pages* to *6.21* has Succeeded.

Next steps:
    - apply the patch: git am 0001-man-pages-upgrade-6.20-6.21.patch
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
From 62544b379cc437baf172c943c8320f57708cf337 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sun, 20 Dec 2026 05:08:18 +0000
Subject: [PATCH] man-pages: upgrade 6.20 -> 6.21

==================== Changes in man-pages-6.21 ====================

Released: 2026-12-20, Aldaya
lman.1

man2/
file_getattr.2
file_setattr.2
man2const/
F_CREATED_QUERY.2const
F_DUPFD_QUERY.2const
git-bisect-rebase.1
--onto=
   -  Swap effects of the 'build' and 'build-all' targets.
   -  Add target 'dist-sign' (part of 'dist').
   -  Add target 'dist-push'.
-  man/
   -  Address copyright issues reported by Fedora.
   -  Prepare for migration to MR macro.
-  scripts/
   -  Add colorful_papers.
---
 .../man-pages/{man-pages_6.20.bb => man-pages_6.21.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/man-pages/{man-pages_6.20.bb => man-pages_6.21.bb} (96%)

diff --git a/meta/recipes-extended/man-pages/man-pages_6.20.bb b/meta/recipes-extended/man-pages/man-pages_6.21.bb
similarity index 96%
rename from meta/recipes-extended/man-pages/man-pages_6.20.bb
rename to meta/recipes-extended/man-pages/man-pages_6.21.bb
index c506a650a3..7c5d58939c 100644
--- a/meta/recipes-extended/man-pages/man-pages_6.20.bb
+++ b/meta/recipes-extended/man-pages/man-pages_6.21.bb
@@ -20,7 +20,7 @@ LIC_FILES_CHKSUM = "file://README;md5=494f3aa5d486baf2068b41eb1eec4570 \
 SRC_URI = "${KERNELORG_MIRROR}/linux/docs/${BPN}/${BP}.tar.gz \
            "
 
-SRC_URI[sha256sum] = "46f325713f2fd75c8d1f4fa42748153526a44846806d37028fab85cd0143de46"
+SRC_URI[sha256sum] = "3f6861ca2474b8e06264f3c9474a6bf06f6a8e55e3d95ac1227ce7d00cf3aa82"
 
 inherit manpages lib_package
 
-- 
2.47.1


--===============6194541999542820902==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/man-pages: PKGV changed from 6.20 [default] to 6.21 [default]
packages/x86-64-v3-poky-linux/man-pages: SRC_URI changed from "https://cdn.kernel.org/pub/linux/docs/man-pages/man-pages-6.20.tar.gz" to "https://cdn.kernel.org/pub/linux/docs/man-pages/man-pages-6.21.tar.gz"
packages/x86-64-v3-poky-linux/man-pages: PV changed from "6.20" to "6.21"
packages/x86-64-v3-poky-linux/man-pages/man-pages-bin: FILELIST: added "/usr/bin/git-bisect-rebase--iteration /usr/bin/lman"
packages/x86-64-v3-poky-linux/man-pages/man-pages-bin: PKGV changed from 6.20 [default] to 6.21 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-bin: PKGSIZE changed from 18421 to 19668 (+7%)
packages/x86-64-v3-poky-linux/man-pages/man-pages-bin: PV changed from "6.20" to "6.21"
packages/x86-64-v3-poky-linux/man-pages/man-pages-dbg: PKGV changed from 6.20 [default] to 6.21 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-dbg: PV changed from "6.20" to "6.21"
packages/x86-64-v3-poky-linux/man-pages/man-pages-dev: PKGV changed from 6.20 [default] to 6.21 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-dev: PV changed from "6.20" to "6.21"
packages/x86-64-v3-poky-linux/man-pages/man-pages-doc: PKGV changed from 6.20 [default] to 6.21 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-doc: PV changed from "6.20" to "6.21"
packages/x86-64-v3-poky-linux/man-pages/man-pages-locale: PKGV changed from 6.20 [default] to 6.21 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-locale: PV changed from "6.20" to "6.21"
packages/x86-64-v3-poky-linux/man-pages/man-pages-src: PKGV changed from 6.20 [default] to 6.21 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-src: PV changed from "6.20" to "6.21"
packages/x86-64-v3-poky-linux/man-pages/man-pages-staticdev: PKGV changed from 6.20 [default] to 6.21 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-staticdev: PV changed from "6.20" to "6.21"
packages/x86-64-v3-poky-linux/man-pages/man-pages: FILELIST: added "/usr/share/man/man1/lman.1 /usr/share/man/man2/file_getattr.2 /usr/share/man/man2/file_setattr.2 /usr/share/man/man2const/F_DUPFD_QUERY.2const /usr/share/man/man2const/F_CREATED_QUERY.2const"
packages/x86-64-v3-poky-linux/man-pages/man-pages: PKGV changed from 6.20 [default] to 6.21 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages: PKGSIZE changed from 7907073 to 7926949 (+0%)
packages/x86-64-v3-poky-linux/man-pages/man-pages: PV changed from "6.20" to "6.21"

--===============6194541999542820902==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="man-pages-changelog.txt"

==================== Changes in man-pages-6.21 ====================

Released: 2026-12-20, Aldaya
lman.1

man2/
file_getattr.2
file_setattr.2
man2const/
F_CREATED_QUERY.2const
F_DUPFD_QUERY.2const
git-bisect-rebase.1
--onto=
   -  Swap effects of the 'build' and 'build-all' targets.
   -  Add target 'dist-sign' (part of 'dist').
   -  Add target 'dist-push'.
-  man/
   -  Address copyright issues reported by Fedora.
   -  Prepare for migration to MR macro.
-  scripts/
   -  Add colorful_papers.

--===============6194541999542820902==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/man-pages/man-pages-bin: FILELIST: added "/usr/bin/lman /usr/bin/git-bisect-rebase--iteration"
packages/x86-64-v3-poky-linux/man-pages/man-pages: FILELIST: added "/usr/share/man/man2/file_getattr.2 /usr/share/man/man2/file_setattr.2 /usr/share/man/man1/lman.1 /usr/share/man/man2const/F_DUPFD_QUERY.2const /usr/share/man/man2const/F_CREATED_QUERY.2const"

--===============6194541999542820902==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-man-pages-upgrade-6.20-6.21.patch"

RnJvbSA2MjU0NGIzNzljYzQzN2JhZjE3MmM5NDNjODMyMGY1NzcwOGNmMzM3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFN1biwgMjAgRGVjIDIwMjYgMDU6MDg6MTggKzAwMDAKU3ViamVjdDogW1BBVENIXSBt
YW4tcGFnZXM6IHVwZ3JhZGUgNi4yMCAtPiA2LjIxCgo9PT09PT09PT09PT09PT09PT09PSBDaGFu
Z2VzIGluIG1hbi1wYWdlcy02LjIxID09PT09PT09PT09PT09PT09PT09CgpSZWxlYXNlZDogMjAy
Ni0xMi0yMCwgQWxkYXlhCmxtYW4uMQoKbWFuMi8KZmlsZV9nZXRhdHRyLjIKZmlsZV9zZXRhdHRy
LjIKbWFuMmNvbnN0LwpGX0NSRUFURURfUVVFUlkuMmNvbnN0CkZfRFVQRkRfUVVFUlkuMmNvbnN0
CmdpdC1iaXNlY3QtcmViYXNlLjEKLS1vbnRvPQogICAtICBTd2FwIGVmZmVjdHMgb2YgdGhlICdi
dWlsZCcgYW5kICdidWlsZC1hbGwnIHRhcmdldHMuCiAgIC0gIEFkZCB0YXJnZXQgJ2Rpc3Qtc2ln
bicgKHBhcnQgb2YgJ2Rpc3QnKS4KICAgLSAgQWRkIHRhcmdldCAnZGlzdC1wdXNoJy4KLSAgbWFu
LwogICAtICBBZGRyZXNzIGNvcHlyaWdodCBpc3N1ZXMgcmVwb3J0ZWQgYnkgRmVkb3JhLgogICAt
ICBQcmVwYXJlIGZvciBtaWdyYXRpb24gdG8gTVIgbWFjcm8uCi0gIHNjcmlwdHMvCiAgIC0gIEFk
ZCBjb2xvcmZ1bF9wYXBlcnMuCi0tLQogLi4uL21hbi1wYWdlcy97bWFuLXBhZ2VzXzYuMjAuYmIg
PT4gbWFuLXBhZ2VzXzYuMjEuYmJ9ICAgICAgICAgIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEg
aW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWV4dGVuZGVk
L21hbi1wYWdlcy97bWFuLXBhZ2VzXzYuMjAuYmIgPT4gbWFuLXBhZ2VzXzYuMjEuYmJ9ICg5NiUp
CgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL21hbi1wYWdlcy9tYW4tcGFnZXNf
Ni4yMC5iYiBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9tYW4tcGFnZXMvbWFuLXBhZ2VzXzYuMjEu
YmIKc2ltaWxhcml0eSBpbmRleCA5NiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWV4dGVuZGVk
L21hbi1wYWdlcy9tYW4tcGFnZXNfNi4yMC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWV4dGVu
ZGVkL21hbi1wYWdlcy9tYW4tcGFnZXNfNi4yMS5iYgppbmRleCBjNTA2YTY1MGEzLi43YzVkNTg5
MzljIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvbWFuLXBhZ2VzL21hbi1wYWdl
c182LjIwLmJiCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9tYW4tcGFnZXMvbWFuLXBhZ2Vz
XzYuMjEuYmIKQEAgLTIwLDcgKzIwLDcgQEAgTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vUkVB
RE1FO21kNT00OTRmM2FhNWQ0ODZiYWYyMDY4YjQxZWIxZWVjNDU3MCBcCiBTUkNfVVJJID0gIiR7
S0VSTkVMT1JHX01JUlJPUn0vbGludXgvZG9jcy8ke0JQTn0vJHtCUH0udGFyLmd6IFwKICAgICAg
ICAgICAgIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiNDZmMzI1NzEzZjJmZDc1YzhkMWY0ZmE0
Mjc0ODE1MzUyNmE0NDg0NjgwNmQzNzAyOGZhYjg1Y2QwMTQzZGU0NiIKK1NSQ19VUklbc2hhMjU2
c3VtXSA9ICIzZjY4NjFjYTI0NzRiOGUwNjI2NGYzYzk0NzRhNmJmMDZmNmE4ZTU1ZTNkOTVhYzEy
MjdjZTdkMDBjZjNhYTgyIgogCiBpbmhlcml0IG1hbnBhZ2VzIGxpYl9wYWNrYWdlCiAKLS0gCjIu
NDcuMQoK

--===============6194541999542820902==--

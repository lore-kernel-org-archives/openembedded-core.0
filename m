Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3176.1796407238320736170
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=FS5OAQ6f;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=hXsVAWGg;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a242375c64-b501b665-4ff8-4b56-bbd6-9b5debd1094f-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407254;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=rk9u8B5Lc5Lven5K8zG9RfwKGazxqoVgsTsmLY0aOJE=;
	b=FS5OAQ6f6yuINCtjN3aqPqAiz4JO8EcgC3aDjvQPf8eUPHBia+16qLUzLQZYyDzD
	UTNy/WgN4QNyahuG0z8uYLqol7u+E6Lo5LCwX5J81rMKc5mSzuVCqTT9Uw3XgPCMH1H
	oVED90InM5gK+JwefvnyXBc7Q5YN7cqaYZFROQdc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407254;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=rk9u8B5Lc5Lven5K8zG9RfwKGazxqoVgsTsmLY0aOJE=;
	b=hXsVAWGg3GOWzq5GIGi8ykxcrPSkYYMHmyTAGtQb1cv7d7HOYIwJIgRPbWq7Bdvd
	KgijdBjltCBiNnSynFzN9+hTs2M3JnFdsDj/r6dCcgC15OQ3m7i3zCkjaOAB7b02T4m
	PqNBMUtE8pxyo32zflMqT83pxm+fghycr6qcuAhI=
Content-Type: multipart/mixed; boundary="===============2711540599560477390=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Peyman Jahangirlou <peyman.jahangirlou@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] kmod: upgrading to 34.4 SUCCEEDED
Message-ID: <010101a242375c64-b501b665-4ff8-4b56-bbd6-9b5debd1094f-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:54 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252078

--===============2711540599560477390==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *kmod* to *34.4* has Succeeded.

Next steps:
    - apply the patch: git am 0001-kmod-upgrade-34.3-34.4.patch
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
From 288d3a30403c40778993e8db7f3d9c204219fb16 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 16:26:48 +0000
Subject: [PATCH] kmod: upgrade 34.3 -> 34.4

---
 meta/recipes-kernel/kmod/{kmod_34.3.bb => kmod_34.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-kernel/kmod/{kmod_34.3.bb => kmod_34.4.bb} (97%)

diff --git a/meta/recipes-kernel/kmod/kmod_34.3.bb b/meta/recipes-kernel/kmod/kmod_34.4.bb
similarity index 97%
rename from meta/recipes-kernel/kmod/kmod_34.3.bb
rename to meta/recipes-kernel/kmod/kmod_34.4.bb
index 435ab4f47c..e4913a988f 100644
--- a/meta/recipes-kernel/kmod/kmod_34.3.bb
+++ b/meta/recipes-kernel/kmod/kmod_34.4.bb
@@ -18,7 +18,7 @@ inherit bash-completion gtk-doc manpages meson pkgconfig update-alternatives
 SRC_URI = "https://www.kernel.org/pub/linux/utils/kernel/${BPN}/${BP}.tar.xz \
            file://depmod-search.conf \
            "
-SRC_URI[sha256sum] = "985554de49c21a58abd68c6cda2251384e1e5bb08b3b14c7f02b51f4c90c2958"
+SRC_URI[sha256sum] = "4c7942dda4793d08f975270322db582c9701438afd4d76ed9e6e7cf4094cb967"
 
 EXTRA_OEMESON += "\
     -Ddistconfdir=${nonarch_base_libdir} \
-- 
2.47.1


--===============2711540599560477390==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="0001-kmod-upgrade-34.3-34.4.patch"

RnJvbSAyODhkM2EzMDQwM2M0MDc3ODk5M2U4ZGI3ZjNkOWMyMDQyMTlmYjE2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNjoyNjo0OCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGtt
b2Q6IHVwZ3JhZGUgMzQuMyAtPiAzNC40CgotLS0KIG1ldGEvcmVjaXBlcy1rZXJuZWwva21vZC97
a21vZF8zNC4zLmJiID0+IGttb2RfMzQuNC5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMta2VybmVsL2tt
b2Qve2ttb2RfMzQuMy5iYiA9PiBrbW9kXzM0LjQuYmJ9ICg5NyUpCgpkaWZmIC0tZ2l0IGEvbWV0
YS9yZWNpcGVzLWtlcm5lbC9rbW9kL2ttb2RfMzQuMy5iYiBiL21ldGEvcmVjaXBlcy1rZXJuZWwv
a21vZC9rbW9kXzM0LjQuYmIKc2ltaWxhcml0eSBpbmRleCA5NyUKcmVuYW1lIGZyb20gbWV0YS9y
ZWNpcGVzLWtlcm5lbC9rbW9kL2ttb2RfMzQuMy5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWtl
cm5lbC9rbW9kL2ttb2RfMzQuNC5iYgppbmRleCA0MzVhYjRmNDdjLi5lNDkxM2E5ODhmIDEwMDY0
NAotLS0gYS9tZXRhL3JlY2lwZXMta2VybmVsL2ttb2Qva21vZF8zNC4zLmJiCisrKyBiL21ldGEv
cmVjaXBlcy1rZXJuZWwva21vZC9rbW9kXzM0LjQuYmIKQEAgLTE4LDcgKzE4LDcgQEAgaW5oZXJp
dCBiYXNoLWNvbXBsZXRpb24gZ3RrLWRvYyBtYW5wYWdlcyBtZXNvbiBwa2djb25maWcgdXBkYXRl
LWFsdGVybmF0aXZlcwogU1JDX1VSSSA9ICJodHRwczovL3d3dy5rZXJuZWwub3JnL3B1Yi9saW51
eC91dGlscy9rZXJuZWwvJHtCUE59LyR7QlB9LnRhci54eiBcCiAgICAgICAgICAgIGZpbGU6Ly9k
ZXBtb2Qtc2VhcmNoLmNvbmYgXAogICAgICAgICAgICAiCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAi
OTg1NTU0ZGU0OWMyMWE1OGFiZDY4YzZjZGEyMjUxMzg0ZTFlNWJiMDhiM2IxNGM3ZjAyYjUxZjRj
OTBjMjk1OCIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICI0Yzc5NDJkZGE0NzkzZDA4Zjk3NTI3MDMy
MmRiNTgyYzk3MDE0MzhhZmQ0ZDc2ZWQ5ZTZlN2NmNDA5NGNiOTY3IgogCiBFWFRSQV9PRU1FU09O
ICs9ICJcCiAgICAgLURkaXN0Y29uZmRpcj0ke25vbmFyY2hfYmFzZV9saWJkaXJ9IFwKLS0gCjIu
NDcuMQoK

--===============2711540599560477390==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/kmod/kmod-bash-completion: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/kmod-bash-completion: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod/kmod-dbg: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/kmod-dbg: PKGSIZE changed from 1065144 to 1065808 (+0%)
packages/x86-64-v3-poky-linux/kmod/kmod-dbg: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod/kmod-dev: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/kmod-dev: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod/kmod-doc: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/kmod-doc: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod/kmod-fish-completion: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/kmod-fish-completion: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod/kmod-locale: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/kmod-locale: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod/kmod-src: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/kmod-src: FILELIST: directory renamed /usr/src/debug/kmod/34.3/libkmod -> /usr/src/debug/kmod/34.4/libkmod, directory renamed /usr/src/debug/kmod/34.3/shared -> /usr/src/debug/kmod/34.4/shared, directory renamed /usr/src/debug/kmod/34.3/tools -> /usr/src/debug/kmod/34.4/tools
packages/x86-64-v3-poky-linux/kmod/kmod-src: PKGSIZE changed from 405446 to 405847 (+0%)
packages/x86-64-v3-poky-linux/kmod/kmod-src: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod/kmod-staticdev: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/kmod-staticdev: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod/kmod-zsh-completion: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/kmod-zsh-completion: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod/kmod: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/kmod: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod: PKGV changed from 34.3 [default] to 34.4 [default]
packages/x86-64-v3-poky-linux/kmod: SRC_URI changed from "https://www.kernel.org/pub/linux/utils/kernel/kmod/kmod-34.3.tar.xz file://depmod-search.conf" to "https://www.kernel.org/pub/linux/utils/kernel/kmod/kmod-34.4.tar.xz file://depmod-search.conf"
packages/x86-64-v3-poky-linux/kmod/libkmod: PV changed from "34.3" to "34.4"
packages/x86-64-v3-poky-linux/kmod/libkmod: PKGV changed from 34.3 [default] to 34.4 [default]

--===============2711540599560477390==--

Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14239.1798044375303141889
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=j89NJYW/;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=H4/j4ewE;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a2a3cbd632-c7af3306-8f3d-485b-89ae-edc987b45bba-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044374;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=VTJ2vADnziE8V4zKhsOf7UfBxvZYE/b9h0zc4G8GFA4=;
	b=j89NJYW/I0cNyvP/ku8zwz3v3yBYdimwRH5c4gU7stKEUwVZxQ3vBUtOCWg8qdLl
	RD5nL2rKkLVNoL669ev6z7dx+JuAgGjyCe5wvYu+t4mtNvKVzu3MRGxKg5ymJ48YoS8
	/9eYy4L9t+vrWdiZ94+XuBRcbN+uHjJ+9enjO+TA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044374;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=VTJ2vADnziE8V4zKhsOf7UfBxvZYE/b9h0zc4G8GFA4=;
	b=H4/j4ewEnkXEoRu5xnT5+8slboMIO8CjwYj/9CLVzXfKQR8fxk+1jwQfjIA0lFl7
	kSybQjJEwWVAA8sxZTob8/jfjYAY1mF3j6r8fWO54FktmNR6s20JYar8CNT9bq8F97U
	NSwAHRFbjtlFbb7VHBRbl1tbKtk6pMNe7bWgZDSY=
Content-Type: multipart/mixed; boundary="===============0590487781223895219=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ahmed Merdan <ahmed.merdan@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] debianutils: upgrading to 5.25 SUCCEEDED
Message-ID: <010101a2a3cbd632-c7af3306-8f3d-485b-89ae-edc987b45bba-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:14 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253627

--===============0590487781223895219==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *debianutils* to *5.25* has Succeeded.

Next steps:
    - apply the patch: git am 0001-debianutils-upgrade-5.24-5.25.patch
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
From a7b325a6148d4d7b675edc344cb8120b817b06aa Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 23 Dec 2026 16:43:26 +0000
Subject: [PATCH] debianutils: upgrade 5.24 -> 5.25

debianutils (5.25) unstable; urgency=medium
  [ wangzhaohui ]
  [ Bjarni Ingi Gislason ]

 -- Ileana Dumitrescu <ileanadumitrescu95@gmail.com>  Mon, 21 Dec 2026 19:18:08
 +0200
---
 ...ebianutils_5.24.bb => debianutils_5.25.bb} | 41 ++++++++++++++++++-
 1 file changed, 39 insertions(+), 2 deletions(-)
 rename meta/recipes-support/debianutils/{debianutils_5.24.bb => debianutils_5.25.bb} (51%)

diff --git a/meta/recipes-support/debianutils/debianutils_5.24.bb b/meta/recipes-support/debianutils/debianutils_5.25.bb
similarity index 51%
rename from meta/recipes-support/debianutils/debianutils_5.24.bb
rename to meta/recipes-support/debianutils/debianutils_5.25.bb
index 89522eb82d..fe849a0f2d 100644
--- a/meta/recipes-support/debianutils/debianutils_5.24.bb
+++ b/meta/recipes-support/debianutils/debianutils_5.25.bb
@@ -1,3 +1,40 @@
+# FIXME: the LIC_FILES_CHKSUM values have been updated by 'devtool upgrade'.
+# The following is the difference between the old and the new license text.
+# Please update the LICENSE value if needed, and summarize the changes in
+# the commit message via 'License-Update:' tag.
+# (example: 'License-Update: copyright years updated.')
+#
+# The changes:
+#
+# --- debian/copyright
+# +++ debian/copyright
+# @@ -154,9 +154,8 @@
+#   .
+#     5. If you wish to incorporate parts of SMAIL into other free
+#   programs whose distribution conditions are different, write to Landon
+# - Curt Noll & Ronald S. Karr via the Free Software Foundation at 51
+# - Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.  We have not yet
+# - worked out a simple rule that can be stated here, but we will often
+# + Curt Noll & Ronald S. Karr via the Free Software Foundation.  We have not
+# + yet worked out a simple rule that can be stated here, but we will often
+#   permit this.  We will be guided by the two goals of preserving the
+#   free status of all derivatives of our free software and of promoting
+#   the sharing and reuse of software.
+# @@ -164,9 +163,8 @@
+#   Your comments and suggestions about our licensing policies and our
+#   software are welcome!  This contract was based on the contract made by
+#   the Free Software Foundation.  Please contact the Free Software
+# - Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301,
+# - USA, or call (617) 542-5942 for details on copylefted material in
+# - general.
+# + Foundation, Inc. or call (617) 542-5942 for details on copylefted
+# + material in general.
+#   .
+#                           NO WARRANTY
+#   .
+# 
+#
+
 SUMMARY = "Miscellaneous utilities specific to Debian"
 DESCRIPTION = "Provides a number of small utilities which are used \
 primarily by the installation scripts of Debian packages, although \
@@ -6,12 +43,12 @@ HOMEPAGE = "https://packages.debian.org/sid/debianutils"
 BUGTRACKER = "https://bugs.debian.org/cgi-bin/pkgreport.cgi?pkg=debianutils;dist=unstable"
 SECTION = "base"
 LICENSE = "GPL-2.0-only AND SMAIL-GPL"
-LIC_FILES_CHKSUM = "file://debian/copyright;md5=4b667f30411d21bc8fd7db85d502a8e9"
+LIC_FILES_CHKSUM = "file://debian/copyright;md5=68a71d0343c320440de349506f6d815f"
 
 SRC_URI = "git://salsa.debian.org/debian/debianutils.git;protocol=https;branch=master;tag=debian/${PV} \
            "
 
-SRCREV = "015efec85971f1ce0fcfe6e26180f574846036ca"
+SRCREV = "a592bf6b39b5aedae6b9212dce4b4df36b49e18f"
 
 inherit autotools update-alternatives
 
-- 
2.47.1


--===============0590487781223895219==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-debianutils-upgrade-5.24-5.25.patch"

RnJvbSBhN2IzMjVhNjE0OGQ0ZDdiNjc1ZWRjMzQ0Y2I4MTIwYjgxN2IwNmFhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTY6NDM6MjYgKzAwMDAKU3ViamVjdDogW1BBVENIXSBk
ZWJpYW51dGlsczogdXBncmFkZSA1LjI0IC0+IDUuMjUKCmRlYmlhbnV0aWxzICg1LjI1KSB1bnN0
YWJsZTsgdXJnZW5jeT1tZWRpdW0KICBbIHdhbmd6aGFvaHVpIF0KICBbIEJqYXJuaSBJbmdpIEdp
c2xhc29uIF0KCiAtLSBJbGVhbmEgRHVtaXRyZXNjdSA8aWxlYW5hZHVtaXRyZXNjdTk1QGdtYWls
LmNvbT4gIE1vbiwgMjEgRGVjIDIwMjYgMTk6MTg6MDgKICswMjAwCi0tLQogLi4uZWJpYW51dGls
c181LjI0LmJiID0+IGRlYmlhbnV0aWxzXzUuMjUuYmJ9IHwgNDEgKysrKysrKysrKysrKysrKysr
LQogMSBmaWxlIGNoYW5nZWQsIDM5IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiByZW5h
bWUgbWV0YS9yZWNpcGVzLXN1cHBvcnQvZGViaWFudXRpbHMve2RlYmlhbnV0aWxzXzUuMjQuYmIg
PT4gZGViaWFudXRpbHNfNS4yNS5iYn0gKDUxJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMt
c3VwcG9ydC9kZWJpYW51dGlscy9kZWJpYW51dGlsc181LjI0LmJiIGIvbWV0YS9yZWNpcGVzLXN1
cHBvcnQvZGViaWFudXRpbHMvZGViaWFudXRpbHNfNS4yNS5iYgpzaW1pbGFyaXR5IGluZGV4IDUx
JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtc3VwcG9ydC9kZWJpYW51dGlscy9kZWJpYW51dGls
c181LjI0LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtc3VwcG9ydC9kZWJpYW51dGlscy9kZWJp
YW51dGlsc181LjI1LmJiCmluZGV4IDg5NTIyZWI4MmQuLmZlODQ5YTBmMmQgMTAwNjQ0Ci0tLSBh
L21ldGEvcmVjaXBlcy1zdXBwb3J0L2RlYmlhbnV0aWxzL2RlYmlhbnV0aWxzXzUuMjQuYmIKKysr
IGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvZGViaWFudXRpbHMvZGViaWFudXRpbHNfNS4yNS5iYgpA
QCAtMSwzICsxLDQwIEBACisjIEZJWE1FOiB0aGUgTElDX0ZJTEVTX0NIS1NVTSB2YWx1ZXMgaGF2
ZSBiZWVuIHVwZGF0ZWQgYnkgJ2RldnRvb2wgdXBncmFkZScuCisjIFRoZSBmb2xsb3dpbmcgaXMg
dGhlIGRpZmZlcmVuY2UgYmV0d2VlbiB0aGUgb2xkIGFuZCB0aGUgbmV3IGxpY2Vuc2UgdGV4dC4K
KyMgUGxlYXNlIHVwZGF0ZSB0aGUgTElDRU5TRSB2YWx1ZSBpZiBuZWVkZWQsIGFuZCBzdW1tYXJp
emUgdGhlIGNoYW5nZXMgaW4KKyMgdGhlIGNvbW1pdCBtZXNzYWdlIHZpYSAnTGljZW5zZS1VcGRh
dGU6JyB0YWcuCisjIChleGFtcGxlOiAnTGljZW5zZS1VcGRhdGU6IGNvcHlyaWdodCB5ZWFycyB1
cGRhdGVkLicpCisjCisjIFRoZSBjaGFuZ2VzOgorIworIyAtLS0gZGViaWFuL2NvcHlyaWdodAor
IyArKysgZGViaWFuL2NvcHlyaWdodAorIyBAQCAtMTU0LDkgKzE1NCw4IEBACisjICAgLgorIyAg
ICAgNS4gSWYgeW91IHdpc2ggdG8gaW5jb3Jwb3JhdGUgcGFydHMgb2YgU01BSUwgaW50byBvdGhl
ciBmcmVlCisjICAgcHJvZ3JhbXMgd2hvc2UgZGlzdHJpYnV0aW9uIGNvbmRpdGlvbnMgYXJlIGRp
ZmZlcmVudCwgd3JpdGUgdG8gTGFuZG9uCisjIC0gQ3VydCBOb2xsICYgUm9uYWxkIFMuIEthcnIg
dmlhIHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24gYXQgNTEKKyMgLSBGcmFua2xpbiBTdCwg
RmlmdGggRmxvb3IsIEJvc3RvbiwgTUEgMDIxMTAtMTMwMSwgVVNBLiAgV2UgaGF2ZSBub3QgeWV0
CisjIC0gd29ya2VkIG91dCBhIHNpbXBsZSBydWxlIHRoYXQgY2FuIGJlIHN0YXRlZCBoZXJlLCBi
dXQgd2Ugd2lsbCBvZnRlbgorIyArIEN1cnQgTm9sbCAmIFJvbmFsZCBTLiBLYXJyIHZpYSB0aGUg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLiAgV2UgaGF2ZSBub3QKKyMgKyB5ZXQgd29ya2VkIG91
dCBhIHNpbXBsZSBydWxlIHRoYXQgY2FuIGJlIHN0YXRlZCBoZXJlLCBidXQgd2Ugd2lsbCBvZnRl
bgorIyAgIHBlcm1pdCB0aGlzLiAgV2Ugd2lsbCBiZSBndWlkZWQgYnkgdGhlIHR3byBnb2FscyBv
ZiBwcmVzZXJ2aW5nIHRoZQorIyAgIGZyZWUgc3RhdHVzIG9mIGFsbCBkZXJpdmF0aXZlcyBvZiBv
dXIgZnJlZSBzb2Z0d2FyZSBhbmQgb2YgcHJvbW90aW5nCisjICAgdGhlIHNoYXJpbmcgYW5kIHJl
dXNlIG9mIHNvZnR3YXJlLgorIyBAQCAtMTY0LDkgKzE2Myw4IEBACisjICAgWW91ciBjb21tZW50
cyBhbmQgc3VnZ2VzdGlvbnMgYWJvdXQgb3VyIGxpY2Vuc2luZyBwb2xpY2llcyBhbmQgb3VyCisj
ICAgc29mdHdhcmUgYXJlIHdlbGNvbWUhICBUaGlzIGNvbnRyYWN0IHdhcyBiYXNlZCBvbiB0aGUg
Y29udHJhY3QgbWFkZSBieQorIyAgIHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24uICBQbGVh
c2UgY29udGFjdCB0aGUgRnJlZSBTb2Z0d2FyZQorIyAtIEZvdW5kYXRpb24sIEluYy4sIDUxIEZy
YW5rbGluIFN0LCBGaWZ0aCBGbG9vciwgQm9zdG9uLCBNQSAwMjExMC0xMzAxLAorIyAtIFVTQSwg
b3IgY2FsbCAoNjE3KSA1NDItNTk0MiBmb3IgZGV0YWlscyBvbiBjb3B5bGVmdGVkIG1hdGVyaWFs
IGluCisjIC0gZ2VuZXJhbC4KKyMgKyBGb3VuZGF0aW9uLCBJbmMuIG9yIGNhbGwgKDYxNykgNTQy
LTU5NDIgZm9yIGRldGFpbHMgb24gY29weWxlZnRlZAorIyArIG1hdGVyaWFsIGluIGdlbmVyYWwu
CisjICAgLgorIyAgICAgICAgICAgICAgICAgICAgICAgICAgIE5PIFdBUlJBTlRZCisjICAgLgor
IyAKKyMKKwogU1VNTUFSWSA9ICJNaXNjZWxsYW5lb3VzIHV0aWxpdGllcyBzcGVjaWZpYyB0byBE
ZWJpYW4iCiBERVNDUklQVElPTiA9ICJQcm92aWRlcyBhIG51bWJlciBvZiBzbWFsbCB1dGlsaXRp
ZXMgd2hpY2ggYXJlIHVzZWQgXAogcHJpbWFyaWx5IGJ5IHRoZSBpbnN0YWxsYXRpb24gc2NyaXB0
cyBvZiBEZWJpYW4gcGFja2FnZXMsIGFsdGhvdWdoIFwKQEAgLTYsMTIgKzQzLDEyIEBAIEhPTUVQ
QUdFID0gImh0dHBzOi8vcGFja2FnZXMuZGViaWFuLm9yZy9zaWQvZGViaWFudXRpbHMiCiBCVUdU
UkFDS0VSID0gImh0dHBzOi8vYnVncy5kZWJpYW4ub3JnL2NnaS1iaW4vcGtncmVwb3J0LmNnaT9w
a2c9ZGViaWFudXRpbHM7ZGlzdD11bnN0YWJsZSIKIFNFQ1RJT04gPSAiYmFzZSIKIExJQ0VOU0Ug
PSAiR1BMLTIuMC1vbmx5IEFORCBTTUFJTC1HUEwiCi1MSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6
Ly9kZWJpYW4vY29weXJpZ2h0O21kNT00YjY2N2YzMDQxMWQyMWJjOGZkN2RiODVkNTAyYThlOSIK
K0xJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL2RlYmlhbi9jb3B5cmlnaHQ7bWQ1PTY4YTcxZDAz
NDNjMzIwNDQwZGUzNDk1MDZmNmQ4MTVmIgogCiBTUkNfVVJJID0gImdpdDovL3NhbHNhLmRlYmlh
bi5vcmcvZGViaWFuL2RlYmlhbnV0aWxzLmdpdDtwcm90b2NvbD1odHRwczticmFuY2g9bWFzdGVy
O3RhZz1kZWJpYW4vJHtQVn0gXAogICAgICAgICAgICAiCiAKLVNSQ1JFViA9ICIwMTVlZmVjODU5
NzFmMWNlMGZjZmU2ZTI2MTgwZjU3NDg0NjAzNmNhIgorU1JDUkVWID0gImE1OTJiZjZiMzliNWFl
ZGFlNmI5MjEyZGNlNGI0ZGYzNmI0OWUxOGYiCiAKIGluaGVyaXQgYXV0b3Rvb2xzIHVwZGF0ZS1h
bHRlcm5hdGl2ZXMKIAotLSAKMi40Ny4xCgo=

--===============0590487781223895219==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="debianutils-changelog.txt"

debianutils (5.25) unstable; urgency=medium
  [ wangzhaohui ]
  [ Bjarni Ingi Gislason ]

 -- Ileana Dumitrescu <ileanadumitrescu95@gmail.com>  Mon, 21 Dec 2026 19:18:08
 +0200

--===============0590487781223895219==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/debianutils/debianutils-dbg: PKGSIZE changed from 98248 to 98384 (+0%)
packages/x86-64-v3-poky-linux/debianutils/debianutils-dbg: PKGV changed from 5.24 [default] to 5.25 [default]
packages/x86-64-v3-poky-linux/debianutils/debianutils-dbg: PV changed from "5.24" to "5.25"
packages/x86-64-v3-poky-linux/debianutils/debianutils-dev: PKGV changed from 5.24 [default] to 5.25 [default]
packages/x86-64-v3-poky-linux/debianutils/debianutils-dev: PV changed from "5.24" to "5.25"
packages/x86-64-v3-poky-linux/debianutils/debianutils-doc: PKGSIZE changed from 14911 to 14949 (+0%)
packages/x86-64-v3-poky-linux/debianutils/debianutils-doc: PKGV changed from 5.24 [default] to 5.25 [default]
packages/x86-64-v3-poky-linux/debianutils/debianutils-doc: PV changed from "5.24" to "5.25"
packages/x86-64-v3-poky-linux/debianutils/debianutils-locale: PKGV changed from 5.24 [default] to 5.25 [default]
packages/x86-64-v3-poky-linux/debianutils/debianutils-locale: PV changed from "5.24" to "5.25"
packages/x86-64-v3-poky-linux/debianutils/debianutils-run-parts: PKGV changed from 5.24 [default] to 5.25 [default]
packages/x86-64-v3-poky-linux/debianutils/debianutils-run-parts: PV changed from "5.24" to "5.25"
packages/x86-64-v3-poky-linux/debianutils/debianutils-src: PKGSIZE changed from 35391 to 35644 (+1%)
packages/x86-64-v3-poky-linux/debianutils/debianutils-src: FILELIST: directory renamed /usr/src/debug/debianutils/5.24 -> /usr/src/debug/debianutils/5.25
packages/x86-64-v3-poky-linux/debianutils/debianutils-src: PKGV changed from 5.24 [default] to 5.25 [default]
packages/x86-64-v3-poky-linux/debianutils/debianutils-src: PV changed from "5.24" to "5.25"
packages/x86-64-v3-poky-linux/debianutils/debianutils-staticdev: PKGV changed from 5.24 [default] to 5.25 [default]
packages/x86-64-v3-poky-linux/debianutils/debianutils-staticdev: PV changed from "5.24" to "5.25"
packages/x86-64-v3-poky-linux/debianutils/debianutils: PKGSIZE changed from 49436 to 49498 (+0%)
packages/x86-64-v3-poky-linux/debianutils/debianutils: PKGV changed from 5.24 [default] to 5.25 [default]
packages/x86-64-v3-poky-linux/debianutils/debianutils: PV changed from "5.24" to "5.25"
packages/x86-64-v3-poky-linux/debianutils: SRC_URI changed from "git://salsa.debian.org/debian/debianutils.git;protocol=https;branch=master;tag=debian/5.24" to "git://salsa.debian.org/debian/debianutils.git;protocol=https;branch=master;tag=debian/5.25"
packages/x86-64-v3-poky-linux/debianutils: PKGV changed from 5.24 [default] to 5.25 [default]
packages/x86-64-v3-poky-linux/debianutils: PV changed from "5.24" to "5.25"

--===============0590487781223895219==--

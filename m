Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6475.1796970920451337653
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 22:35:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=lTg5v+Uj;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=WVbqWR9+;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a263d0433e-3aa788f9-0e8c-454e-90d6-66a27d1f5c3a-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796970922;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=qTEKpX1xCgp+x6mPDSpbotDuB1dfrLmqZ9sS29IB2wA=;
	b=lTg5v+UjK+jbsY9Fnh+a4dri3RRcIWNHfThB0GBQRx2FctzfwMEgc+ah34N7E4h+
	ZxSsWj475q52znDRnpT+Rssr1FF2i5KxtGTXO11nTDuZpuDhTVnRQ0R45tLHcZW5UqR
	JgWc+3ZHWsLcakgnZaFr4aqIWoPugDsYDjBGd+M8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796970922;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=qTEKpX1xCgp+x6mPDSpbotDuB1dfrLmqZ9sS29IB2wA=;
	b=WVbqWR9+M/7PMK49cFTus0HhmqEgROi64ItPbdH/oSps/+xVwr8erwsEoV0Wax5R
	VHaI4W5NP/Gf8bhmWmEzVmN3cd7kwkdDYYX829Xi0ejc+vFj2BXJN0fOmP3M92q3D/+
	9e+d/s52Nd1/92xV76Fbr+BVPQVFrdEwOgGgVwIE=
Content-Type: multipart/mixed; boundary="===============5114717044115542515=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] procps: upgrading to 4.0.8 SUCCEEDED
Message-ID: <010101a263d0433e-3aa788f9-0e8c-454e-90d6-66a27d1f5c3a-000000@us-west-2.amazonses.com>
Date: Fri, 11 Dec 2026 06:35:22 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:35:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252595

--===============5114717044115542515==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *procps* to *4.0.8* has Succeeded.

Next steps:
    - apply the patch: git am 0001-procps-upgrade-4.0.7-4.0.8.patch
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
From de329dd57a9efa425f5fe57cfab3552377ee8ff9 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 11 Dec 2026 05:58:45 +0000
Subject: [PATCH] procps: upgrade 4.0.7 -> 4.0.8

procps-ng-4.0.8
---------------
---
 ...estsuite-skip-pgrep-full-process-name-match-test.patch | 4 ++--
 .../0001-testsuite-skip-signal-based-kill-tests.patch     | 8 ++++----
 .../procps/{procps_4.0.7.bb => procps_4.0.8.bb}           | 2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)
 rename meta/recipes-extended/procps/{procps_4.0.7.bb => procps_4.0.8.bb} (99%)

diff --git a/meta/recipes-extended/procps/procps/0001-testsuite-skip-pgrep-full-process-name-match-test.patch b/meta/recipes-extended/procps/procps/0001-testsuite-skip-pgrep-full-process-name-match-test.patch
index 7c2a4ea3c5..4a8f13283d 100644
--- a/meta/recipes-extended/procps/procps/0001-testsuite-skip-pgrep-full-process-name-match-test.patch
+++ b/meta/recipes-extended/procps/procps/0001-testsuite-skip-pgrep-full-process-name-match-test.patch
@@ -1,4 +1,4 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From e1db38409d5bd4d9e1f4ebde02fbeba45ba885bf Mon Sep 17 00:00:00 2001
 From: Pratik Farkase <pratik.farkase@est.tech>
 Date: Mon, 17 Aug 2026 10:00:00 +0000
 Subject: [PATCH] testsuite: skip pgrep full process name match test
@@ -21,7 +21,7 @@ Signed-off-by: Pratik Farkase <pratik.farkase@est.tech>
  1 file changed, 3 insertions(+), 3 deletions(-)
 
 diff --git a/testsuite/pgrep.test/pgrep.exp b/testsuite/pgrep.test/pgrep.exp
-index 54e75df..66edbaa 100644
+index df970968..0524e796 100644
 --- a/testsuite/pgrep.test/pgrep.exp
 +++ b/testsuite/pgrep.test/pgrep.exp
 @@ -35,9 +35,9 @@ set test "pgrep with : delimiter"
diff --git a/meta/recipes-extended/procps/procps/0001-testsuite-skip-signal-based-kill-tests.patch b/meta/recipes-extended/procps/procps/0001-testsuite-skip-signal-based-kill-tests.patch
index 6d28f5c36a..46ddb7b36c 100644
--- a/meta/recipes-extended/procps/procps/0001-testsuite-skip-signal-based-kill-tests.patch
+++ b/meta/recipes-extended/procps/procps/0001-testsuite-skip-signal-based-kill-tests.patch
@@ -1,4 +1,4 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From 32e5bc7ef557a18343eb27686f421c64de58f833 Mon Sep 17 00:00:00 2001
 From: Pratik Farkase <pratik.farkase@est.tech>
 Date: Mon, 17 Aug 2026 08:00:00 +0000
 Subject: [PATCH] testsuite: skip signal-based kill tests
@@ -17,11 +17,11 @@ https://bugzilla.yoctoproject.org/show_bug.cgi?id=16263
 Upstream-Status: Inappropriate [upstream ticket: https://gitlab.com/procps-ng/procps/-/issues/423]
 Signed-off-by: Pratik Farkase <pratik.farkase@est.tech>
 ---
- testsuite/kill.test/kill.exp | 21 +++++++--------------
- 1 file changed, 7 insertions(+), 14 deletions(-)
+ testsuite/kill.test/kill.exp | 24 ++++++------------------
+ 1 file changed, 6 insertions(+), 18 deletions(-)
 
 diff --git a/testsuite/kill.test/kill.exp b/testsuite/kill.test/kill.exp
-index 49bac96..30a602f 100644
+index 49bac966..30a602f5 100644
 --- a/testsuite/kill.test/kill.exp
 +++ b/testsuite/kill.test/kill.exp
 @@ -45,21 +45,9 @@ set test "kill convert signal number to name with space"
diff --git a/meta/recipes-extended/procps/procps_4.0.7.bb b/meta/recipes-extended/procps/procps_4.0.8.bb
similarity index 99%
rename from meta/recipes-extended/procps/procps_4.0.7.bb
rename to meta/recipes-extended/procps/procps_4.0.8.bb
index 9b66e78848..e1e8fd90ab 100644
--- a/meta/recipes-extended/procps/procps_4.0.7.bb
+++ b/meta/recipes-extended/procps/procps_4.0.8.bb
@@ -18,7 +18,7 @@ SRC_URI = "git://gitlab.com/procps-ng/procps.git;protocol=https;branch=master;ta
            file://0001-testsuite-skip-pgrep-full-process-name-match-test.patch \
            file://run-ptest \
            "
-SRCREV = "66b48a3720d46f304f0fa76f720ca925fa48d97e"
+SRCREV = "6ff6549fe68d1d1211570f0784e29a4de35b478b"
 
 # Upstream has a custom autogen.sh which invokes po/update-potfiles as they
 # don't ship a po/POTFILES.in (which is silly).  Without that file gettext
-- 
2.47.1


--===============5114717044115542515==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="procps-changelog.txt"

procps-ng-4.0.8
---------------

--===============5114717044115542515==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/procps: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps: SRC_URI changed from "git://gitlab.com/procps-ng/procps.git;protocol=https;branch=master;tag=v4.0.7 file://sysctl.conf file://0001-testsuite-skip-signal-based-kill-tests.patch file://0001-testsuite-skip-pgrep-full-process-name-match-test.patch file://run-ptest" to "git://gitlab.com/procps-ng/procps.git;protocol=https;branch=master;tag=v4.0.8 file://sysctl.conf file://0001-testsuite-skip-signal-based-kill-tests.patch file://0001-testsuite-skip-pgrep-full-process-name-match-test.patch file://run-ptest"
packages/x86-64-v3-poky-linux/procps/procps-dbg: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps-dbg: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps-dbg: FILELIST: removed "/usr/lib/.debug/libproc2.so.1.0.2", added "/usr/lib/.debug/libproc2.so.1.0.3"
packages/x86-64-v3-poky-linux/procps/procps-dbg: PKGSIZE changed from 2804576 to 2809856 (+0%)
packages/x86-64-v3-poky-linux/procps/procps-dev: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps-dev: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps-doc: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps-doc: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps-doc: PKGSIZE changed from 255908 to 256382 (+0%)
packages/x86-64-v3-poky-linux/procps/procps-lib: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps-lib: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps-lib: FILELIST: removed "/usr/lib/libproc2.so.1.0.2", added "/usr/lib/libproc2.so.1.0.3"
packages/x86-64-v3-poky-linux/procps/procps-locale: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps-locale: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps-ps: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps-ps: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps-ptest: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps-ptest: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps-ptest: FILELIST: added "/usr/lib/procps/ptest/src/pidof /usr/lib/procps/ptest/testsuite/pidof.test/pidof.exp"
packages/x86-64-v3-poky-linux/procps/procps-ptest: PKGSIZE changed from 300624 to 303534 (+1%)
packages/x86-64-v3-poky-linux/procps/procps-src: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps-src: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps-src: FILELIST: directory renamed /usr/src/debug/procps/4.0.7/src/top -> /usr/src/debug/procps/4.0.8/src/top, directory renamed /usr/src/debug/procps/4.0.7/testsuite/ps.test -> /usr/src/debug/procps/4.0.8/testsuite/ps.test, directory renamed /usr/src/debug/procps/4.0.7/src/ps -> /usr/src/debug/procps/4.0.8/src/ps, directory renamed /usr/src/debug/procps/4.0.7/local -> /usr/src/debug/procps/4.0.8/local, directory renamed /usr/src/debug/procps/4.0.7/library/include -> /usr/src/debug/procps/4.0.8/library/include, directory renamed /usr/src/debug/procps/4.0.7/src -> /usr/src/debug/procps/4.0.8/src, directory renamed /usr/src/debug/procps/4.0.7/src/tests -> /usr/src/debug/procps/4.0.8/src/tests, directory renamed /usr/src/debug/procps/4.0.7/library -> /usr/src/debug/procps/4.0.8/library, directory renamed /usr/src/debug/procps/4.0.7/library/tests -> /usr/src/debug/procps/4.0.8/library/tests
packages/x86-64-v3-poky-linux/procps/procps-src: PKGSIZE changed from 1503090 to 1506449 (+0%)
packages/x86-64-v3-poky-linux/procps/procps-staticdev: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps-staticdev: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps-sysctl: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps-sysctl: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/procps/procps: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/procps/procps: PKGSIZE changed from 705624 to 705656 (+0%)
Changes to packages/x86-64-v3-poky-linux/procps (sysroot):
  /usr/lib/libproc2.so.1 changed symlink target from libproc2.so.1.0.2 to libproc2.so.1.0.3
  /usr/lib/libproc2.so changed symlink target from libproc2.so.1.0.2 to libproc2.so.1.0.3
  /usr/lib/libproc2.so.1.0.2 moved to /usr/lib/libproc2.so.1.0.3

--===============5114717044115542515==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/procps/procps-lib: FILELIST: removed "/usr/lib/libproc2.so.1.0.2", added "/usr/lib/libproc2.so.1.0.3"
packages/x86-64-v3-poky-linux/procps/procps-ptest: FILELIST: added "/usr/lib/procps/ptest/src/pidof /usr/lib/procps/ptest/testsuite/pidof.test/pidof.exp"
Changes to packages/x86-64-v3-poky-linux/procps (sysroot):
  /usr/lib/libproc2.so.1 changed symlink target from libproc2.so.1.0.2 to libproc2.so.1.0.3
  /usr/lib/libproc2.so changed symlink target from libproc2.so.1.0.2 to libproc2.so.1.0.3
  /usr/lib/libproc2.so.1.0.2 moved to /usr/lib/libproc2.so.1.0.3

--===============5114717044115542515==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-procps-upgrade-4.0.7-4.0.8.patch"

RnJvbSBkZTMyOWRkNTdhOWVmYTQyNWY1ZmU1N2NmYWIzNTUyMzc3ZWU4ZmY5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTEgRGVjIDIwMjYgMDU6NTg6NDUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
cm9jcHM6IHVwZ3JhZGUgNC4wLjcgLT4gNC4wLjgKCnByb2Nwcy1uZy00LjAuOAotLS0tLS0tLS0t
LS0tLS0KLS0tCiAuLi5lc3RzdWl0ZS1za2lwLXBncmVwLWZ1bGwtcHJvY2Vzcy1uYW1lLW1hdGNo
LXRlc3QucGF0Y2ggfCA0ICsrLS0KIC4uLi8wMDAxLXRlc3RzdWl0ZS1za2lwLXNpZ25hbC1iYXNl
ZC1raWxsLXRlc3RzLnBhdGNoICAgICB8IDggKysrKy0tLS0KIC4uLi9wcm9jcHMve3Byb2Nwc180
LjAuNy5iYiA9PiBwcm9jcHNfNC4wLjguYmJ9ICAgICAgICAgICB8IDIgKy0KIDMgZmlsZXMgY2hh
bmdlZCwgNyBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVjaXBl
cy1leHRlbmRlZC9wcm9jcHMve3Byb2Nwc180LjAuNy5iYiA9PiBwcm9jcHNfNC4wLjguYmJ9ICg5
OSUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3Byb2Nwcy9wcm9jcHMvMDAw
MS10ZXN0c3VpdGUtc2tpcC1wZ3JlcC1mdWxsLXByb2Nlc3MtbmFtZS1tYXRjaC10ZXN0LnBhdGNo
IGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3Byb2Nwcy9wcm9jcHMvMDAwMS10ZXN0c3VpdGUtc2tp
cC1wZ3JlcC1mdWxsLXByb2Nlc3MtbmFtZS1tYXRjaC10ZXN0LnBhdGNoCmluZGV4IDdjMmE0ZWEz
YzUuLjRhOGYxMzI4M2QgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1leHRlbmRlZC9wcm9jcHMv
cHJvY3BzLzAwMDEtdGVzdHN1aXRlLXNraXAtcGdyZXAtZnVsbC1wcm9jZXNzLW5hbWUtbWF0Y2gt
dGVzdC5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcHJvY3BzL3Byb2Nwcy8wMDAx
LXRlc3RzdWl0ZS1za2lwLXBncmVwLWZ1bGwtcHJvY2Vzcy1uYW1lLW1hdGNoLXRlc3QucGF0Y2gK
QEAgLTEsNCArMSw0IEBACi1Gcm9tIDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIGUxZGIzODQwOWQ1YmQ0ZDllMWY0
ZWJkZTAyZmJlYmE0NWJhODg1YmYgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBQcmF0
aWsgRmFya2FzZSA8cHJhdGlrLmZhcmthc2VAZXN0LnRlY2g+CiBEYXRlOiBNb24sIDE3IEF1ZyAy
MDI2IDEwOjAwOjAwICswMDAwCiBTdWJqZWN0OiBbUEFUQ0hdIHRlc3RzdWl0ZTogc2tpcCBwZ3Jl
cCBmdWxsIHByb2Nlc3MgbmFtZSBtYXRjaCB0ZXN0CkBAIC0yMSw3ICsyMSw3IEBAIFNpZ25lZC1v
ZmYtYnk6IFByYXRpayBGYXJrYXNlIDxwcmF0aWsuZmFya2FzZUBlc3QudGVjaD4KICAxIGZpbGUg
Y2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQogCiBkaWZmIC0tZ2l0IGEv
dGVzdHN1aXRlL3BncmVwLnRlc3QvcGdyZXAuZXhwIGIvdGVzdHN1aXRlL3BncmVwLnRlc3QvcGdy
ZXAuZXhwCi1pbmRleCA1NGU3NWRmLi42NmVkYmFhIDEwMDY0NAoraW5kZXggZGY5NzA5NjguLjA1
MjRlNzk2IDEwMDY0NAogLS0tIGEvdGVzdHN1aXRlL3BncmVwLnRlc3QvcGdyZXAuZXhwCiArKysg
Yi90ZXN0c3VpdGUvcGdyZXAudGVzdC9wZ3JlcC5leHAKIEBAIC0zNSw5ICszNSw5IEBAIHNldCB0
ZXN0ICJwZ3JlcCB3aXRoIDogZGVsaW1pdGVyIgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWV4
dGVuZGVkL3Byb2Nwcy9wcm9jcHMvMDAwMS10ZXN0c3VpdGUtc2tpcC1zaWduYWwtYmFzZWQta2ls
bC10ZXN0cy5wYXRjaCBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9wcm9jcHMvcHJvY3BzLzAwMDEt
dGVzdHN1aXRlLXNraXAtc2lnbmFsLWJhc2VkLWtpbGwtdGVzdHMucGF0Y2gKaW5kZXggNmQyOGY1
YzM2YS4uNDZkZGI3YjM2YyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3Byb2Nw
cy9wcm9jcHMvMDAwMS10ZXN0c3VpdGUtc2tpcC1zaWduYWwtYmFzZWQta2lsbC10ZXN0cy5wYXRj
aAorKysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcHJvY3BzL3Byb2Nwcy8wMDAxLXRlc3RzdWl0
ZS1za2lwLXNpZ25hbC1iYXNlZC1raWxsLXRlc3RzLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJv
bSAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwIE1vbiBTZXAgMTcgMDA6
MDA6MDAgMjAwMQorRnJvbSAzMmU1YmM3ZWY1NTdhMTgzNDNlYjI3Njg2ZjQyMWM2NGRlNThmODMz
IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogUHJhdGlrIEZhcmthc2UgPHByYXRpay5m
YXJrYXNlQGVzdC50ZWNoPgogRGF0ZTogTW9uLCAxNyBBdWcgMjAyNiAwODowMDowMCArMDAwMAog
U3ViamVjdDogW1BBVENIXSB0ZXN0c3VpdGU6IHNraXAgc2lnbmFsLWJhc2VkIGtpbGwgdGVzdHMK
QEAgLTE3LDExICsxNywxMSBAQCBodHRwczovL2J1Z3ppbGxhLnlvY3RvcHJvamVjdC5vcmcvc2hv
d19idWcuY2dpP2lkPTE2MjYzCiBVcHN0cmVhbS1TdGF0dXM6IEluYXBwcm9wcmlhdGUgW3Vwc3Ry
ZWFtIHRpY2tldDogaHR0cHM6Ly9naXRsYWIuY29tL3Byb2Nwcy1uZy9wcm9jcHMvLS9pc3N1ZXMv
NDIzXQogU2lnbmVkLW9mZi1ieTogUHJhdGlrIEZhcmthc2UgPHByYXRpay5mYXJrYXNlQGVzdC50
ZWNoPgogLS0tCi0gdGVzdHN1aXRlL2tpbGwudGVzdC9raWxsLmV4cCB8IDIxICsrKysrKystLS0t
LS0tLS0tLS0tLQotIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDE0IGRlbGV0aW9u
cygtKQorIHRlc3RzdWl0ZS9raWxsLnRlc3Qva2lsbC5leHAgfCAyNCArKysrKystLS0tLS0tLS0t
LS0tLS0tLS0KKyAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAxOCBkZWxldGlvbnMo
LSkKIAogZGlmZiAtLWdpdCBhL3Rlc3RzdWl0ZS9raWxsLnRlc3Qva2lsbC5leHAgYi90ZXN0c3Vp
dGUva2lsbC50ZXN0L2tpbGwuZXhwCi1pbmRleCA0OWJhYzk2Li4zMGE2MDJmIDEwMDY0NAoraW5k
ZXggNDliYWM5NjYuLjMwYTYwMmY1IDEwMDY0NAogLS0tIGEvdGVzdHN1aXRlL2tpbGwudGVzdC9r
aWxsLmV4cAogKysrIGIvdGVzdHN1aXRlL2tpbGwudGVzdC9raWxsLmV4cAogQEAgLTQ1LDIxICs0
NSw5IEBAIHNldCB0ZXN0ICJraWxsIGNvbnZlcnQgc2lnbmFsIG51bWJlciB0byBuYW1lIHdpdGgg
c3BhY2UiCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcHJvY3BzL3Byb2Nwc180
LjAuNy5iYiBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9wcm9jcHMvcHJvY3BzXzQuMC44LmJiCnNp
bWlsYXJpdHkgaW5kZXggOTklCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1leHRlbmRlZC9wcm9j
cHMvcHJvY3BzXzQuMC43LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcHJvY3Bz
L3Byb2Nwc180LjAuOC5iYgppbmRleCA5YjY2ZTc4ODQ4Li5lMWU4ZmQ5MGFiIDEwMDY0NAotLS0g
YS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcHJvY3BzL3Byb2Nwc180LjAuNy5iYgorKysgYi9tZXRh
L3JlY2lwZXMtZXh0ZW5kZWQvcHJvY3BzL3Byb2Nwc180LjAuOC5iYgpAQCAtMTgsNyArMTgsNyBA
QCBTUkNfVVJJID0gImdpdDovL2dpdGxhYi5jb20vcHJvY3BzLW5nL3Byb2Nwcy5naXQ7cHJvdG9j
b2w9aHR0cHM7YnJhbmNoPW1hc3Rlcjt0YQogICAgICAgICAgICBmaWxlOi8vMDAwMS10ZXN0c3Vp
dGUtc2tpcC1wZ3JlcC1mdWxsLXByb2Nlc3MtbmFtZS1tYXRjaC10ZXN0LnBhdGNoIFwKICAgICAg
ICAgICAgZmlsZTovL3J1bi1wdGVzdCBcCiAgICAgICAgICAgICIKLVNSQ1JFViA9ICI2NmI0OGEz
NzIwZDQ2ZjMwNGYwZmE3NmY3MjBjYTkyNWZhNDhkOTdlIgorU1JDUkVWID0gIjZmZjY1NDlmZTY4
ZDFkMTIxMTU3MGYwNzg0ZTI5YTRkZTM1YjQ3OGIiCiAKICMgVXBzdHJlYW0gaGFzIGEgY3VzdG9t
IGF1dG9nZW4uc2ggd2hpY2ggaW52b2tlcyBwby91cGRhdGUtcG90ZmlsZXMgYXMgdGhleQogIyBk
b24ndCBzaGlwIGEgcG8vUE9URklMRVMuaW4gKHdoaWNoIGlzIHNpbGx5KS4gIFdpdGhvdXQgdGhh
dCBmaWxlIGdldHRleHQKLS0gCjIuNDcuMQoK

--===============5114717044115542515==--

Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.68894.1797225620145067108
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 21:20:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=dde6OOR/;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=viL+DOcq;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a272fe9ed2-b8e75369-eb40-4224-8273-adff9f5cf1b6-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797225619;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=M3WdOsZNTMiRiuKIQ3YVh5QBaJmZtCagcD/IsQ7bFNY=;
	b=dde6OOR/LcwZcWm2G/1BLQOoiFAqYMiDNNDRNl7N5q1t5xRIy8zjhae4oPVxCYET
	wri9wRU9cntxDPxfLb2XvObSjg8SlwUtEwzNfz18TpMAbHWIY/iX0d9GdJcn4wqZ57O
	JqpMWSo4I9TKMW/Uk9uRblNNW7WbUsN5BHuRC37w=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797225619;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=M3WdOsZNTMiRiuKIQ3YVh5QBaJmZtCagcD/IsQ7bFNY=;
	b=viL+DOcqe7wc0JNSmzV7P4L2WO9y89KJaKm0/V/ffslqNtIapJL6DAG3aCa7tTx7
	qoU7i/6vYM+qZtY4aigPbrboMsgjmyrXXU54CYtq5igKDJfccfrSb5DvBFoE4QR3MYu
	WNY3ZLXAuqwTlgK3nd9aBC0aSUa4h49Oz6b72VYo=
Content-Type: multipart/mixed; boundary="===============6821628648005077855=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Joshua Watt <JPEWhacker@gmail.com>, Joshua Watt <JPEWhacker@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pycryptodome,python3-pycryptodomex: upgrading to
 4.8.0,3.24.2 FAILED
Message-ID: <010101a272fe9ed2-b8e75369-eb40-4224-8273-adff9f5cf1b6-000000@us-west-2.amazonses.com>
Date: Mon, 14 Dec 2026 05:20:19 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.14-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 05:20:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252736

--===============6821628648005077855==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pycryptodome,python3-pycryptodomex* to *4.8.0,3.24.2* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-python3-pycryptodome-python3-pycryptodomex-upgrade-3.patch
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
From e7b0f17cf21914595ced9d1fb2f60ad0f2e45950 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Mon, 14 Dec 2026 05:07:20 +0000
Subject: [PATCH] python3-pycryptodome,python3-pycryptodomex: upgrade 3.24.1 ->
 4.8.0,3.24.1 -> 3.24.2

4.8.0 (13 December 2026)

New features
------------

Resolved issues
---------------

4.7.0 (30 November 2026)

New features
------------

Resolved issues
---------------

Other changes
-------------

4.6.0 (22 November 2026)

New features
------------

Breaking changes
----------------

Resolved issues
---------------

4.5.0 (15 November 2026)

New features
------------

Breaking changes
----------------

Resolved issues
---------------

4.4.0 (7 November 2026)

New features
------------

Resolved issues
---------------

4.3.0 (2 November 2026)

New features
------------

Other changes
-------------

Resolved issues
---------------

4.2.0 (24 October 2026)

New features
------------

4.1.0 (19 October 2026)

New features
------------

Resolved issues
---------------

4.0.1 (17 October 2026)

New features
------------

4.0.0 (14 October 2026)

Breaking changes
----------------

Deprecations
------------

Resolved issues
---------------

New features
------------

3.24.2 (5 November 2026)
This release is only for ``pycryptodomex``.

Resolved issues
---------------

Other changes
-------------

3.24.2 (5 November 2026)
This release is only for ``pycryptodomex``.

Resolved issues
---------------

Other changes
-------------
---
 .../python/python3-pycryptodome_3.24.1.bb     |  6 ---
 .../python/python3-pycryptodome_4.8.0.bb      | 47 +++++++++++++++++++
 ...4.1.bb => python3-pycryptodomex_3.24.2.bb} |  2 +-
 3 files changed, 48 insertions(+), 7 deletions(-)
 delete mode 100644 meta/recipes-devtools/python/python3-pycryptodome_3.24.1.bb
 create mode 100644 meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb
 rename meta/recipes-devtools/python/{python3-pycryptodomex_3.24.1.bb => python3-pycryptodomex_3.24.2.bb} (76%)

diff --git a/meta/recipes-devtools/python/python3-pycryptodome_3.24.1.bb b/meta/recipes-devtools/python/python3-pycryptodome_3.24.1.bb
deleted file mode 100644
index 0aa53559d6..0000000000
--- a/meta/recipes-devtools/python/python3-pycryptodome_3.24.1.bb
+++ /dev/null
@@ -1,6 +0,0 @@
-require python-pycryptodome.inc
-inherit python_setuptools_build_meta
-
-SRC_URI[sha256sum] = "3f9e74444c0ecbec7af232a95d282c74b114d53212ce075ed17b7fd7dca32bb3"
-
-CVE_PRODUCT = "pycryptodome:pycryptodome"
diff --git a/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb b/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb
new file mode 100644
index 0000000000..67d0df2b0b
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb
@@ -0,0 +1,47 @@
+# FIXME: the LIC_FILES_CHKSUM values have been updated by 'devtool upgrade'.
+# The following is the difference between the old and the new license text.
+# Please update the LICENSE value if needed, and summarize the changes in
+# the commit message via 'License-Update:' tag.
+# (example: 'License-Update: copyright years updated.')
+#
+# The changes:
+#
+# --- LICENSE.rst
+# +++ LICENSE.rst
+# @@ -3,6 +3,10 @@
+#  
+#  In either case, there are minimal if no restrictions on the redistribution,
+#  modification and usage of the software.
+# +
+# +Files that do not include the license text refer to it with an SPDX tag:
+# +``SPDX-License-Identifier: BSD-2-Clause`` for the BSD license below
+# +(``SPDX-FileCopyrightText`` gives the copyright notice).
+#  
+#  Public domain
+#  =============
+# @@ -59,3 +63,16 @@
+#  CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
+#  OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
+#  OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
+# +
+# +Third-party code
+# +================
+# +
+# +The directory ``src/mldsa-native`` contains code from mldsa-native
+# +(https://github.com/pq-code-package/mldsa-native), available under
+# +the Apache-2.0 license OR the ISC license OR the MIT license.
+# +See ``src/mldsa-native/LICENSE`` for the full text of the licenses.
+# +
+# +The directory ``src/mlkem-native`` contains code from mlkem-native
+# +(https://github.com/pq-code-package/mlkem-native), available under
+# +the Apache-2.0 license OR the ISC license OR the MIT license.
+# +See ``src/mlkem-native/LICENSE`` for the full text of the licenses.
+# 
+#
+
+require python-pycryptodome.inc
+inherit python_setuptools_build_meta
+
+SRC_URI[sha256sum] = "5b3f2e89b0c2850ece98c8df35aac1b7b5fece17a48bf09b2cab04c64662c562"
+
+CVE_PRODUCT = "pycryptodome:pycryptodome"
diff --git a/meta/recipes-devtools/python/python3-pycryptodomex_3.24.1.bb b/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb
similarity index 76%
rename from meta/recipes-devtools/python/python3-pycryptodomex_3.24.1.bb
rename to meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb
index b24e047a19..29e3d600a5 100644
--- a/meta/recipes-devtools/python/python3-pycryptodomex_3.24.1.bb
+++ b/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb
@@ -1,7 +1,7 @@
 require python-pycryptodome.inc
 inherit python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "09081666ffc599976c0b8b29caf2cf82212c0f05bed233c8f8ed53e4f6e1d356"
+SRC_URI[sha256sum] = "e4dbc29e2575365d15e272f769329106277649aea081e2119cf43d66950f8f8f"
 
 CVE_PRODUCT = "pycryptodome:pycryptodome pycryptodome:pycryptodomex"
 
-- 
2.47.1


--===============6821628648005077855==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pycryptodome-changelog.txt"

4.8.0 (13 December 2026)

New features
------------

Resolved issues
---------------

4.7.0 (30 November 2026)

New features
------------

Resolved issues
---------------

Other changes
-------------

4.6.0 (22 November 2026)

New features
------------

Breaking changes
----------------

Resolved issues
---------------

4.5.0 (15 November 2026)

New features
------------

Breaking changes
----------------

Resolved issues
---------------

4.4.0 (7 November 2026)

New features
------------

Resolved issues
---------------

4.3.0 (2 November 2026)

New features
------------

Other changes
-------------

Resolved issues
---------------

4.2.0 (24 October 2026)

New features
------------

4.1.0 (19 October 2026)

New features
------------

Resolved issues
---------------

4.0.1 (17 October 2026)

New features
------------

4.0.0 (14 October 2026)

Breaking changes
----------------

Deprecations
------------

Resolved issues
---------------

New features
------------

3.24.2 (5 November 2026)
This release is only for ``pycryptodomex``.

Resolved issues
---------------

Other changes
-------------

--===============6821628648005077855==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="python3-pycryptodomex-changelog.txt"

3.24.2 (5 November 2026)
This release is only for ``pycryptodomex``.

Resolved issues
---------------

Other changes
-------------

--===============6821628648005077855==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pycryptodome-python3-pycryptodomex-upgrade-3.patch"

RnJvbSBlN2IwZjE3Y2YyMTkxNDU5NWNlZDlkMWZiMmY2MGFkMGYyZTQ1OTUwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IE1vbiwgMTQgRGVjIDIwMjYgMDU6MDc6MjAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXB5Y3J5cHRvZG9tZSxweXRob24zLXB5Y3J5cHRvZG9tZXg6IHVwZ3JhZGUgMy4yNC4x
IC0+CiA0LjguMCwzLjI0LjEgLT4gMy4yNC4yCgo0LjguMCAoMTMgRGVjZW1iZXIgMjAyNikKCk5l
dyBmZWF0dXJlcwotLS0tLS0tLS0tLS0KClJlc29sdmVkIGlzc3VlcwotLS0tLS0tLS0tLS0tLS0K
CjQuNy4wICgzMCBOb3ZlbWJlciAyMDI2KQoKTmV3IGZlYXR1cmVzCi0tLS0tLS0tLS0tLQoKUmVz
b2x2ZWQgaXNzdWVzCi0tLS0tLS0tLS0tLS0tLQoKT3RoZXIgY2hhbmdlcwotLS0tLS0tLS0tLS0t
Cgo0LjYuMCAoMjIgTm92ZW1iZXIgMjAyNikKCk5ldyBmZWF0dXJlcwotLS0tLS0tLS0tLS0KCkJy
ZWFraW5nIGNoYW5nZXMKLS0tLS0tLS0tLS0tLS0tLQoKUmVzb2x2ZWQgaXNzdWVzCi0tLS0tLS0t
LS0tLS0tLQoKNC41LjAgKDE1IE5vdmVtYmVyIDIwMjYpCgpOZXcgZmVhdHVyZXMKLS0tLS0tLS0t
LS0tCgpCcmVha2luZyBjaGFuZ2VzCi0tLS0tLS0tLS0tLS0tLS0KClJlc29sdmVkIGlzc3Vlcwot
LS0tLS0tLS0tLS0tLS0KCjQuNC4wICg3IE5vdmVtYmVyIDIwMjYpCgpOZXcgZmVhdHVyZXMKLS0t
LS0tLS0tLS0tCgpSZXNvbHZlZCBpc3N1ZXMKLS0tLS0tLS0tLS0tLS0tCgo0LjMuMCAoMiBOb3Zl
bWJlciAyMDI2KQoKTmV3IGZlYXR1cmVzCi0tLS0tLS0tLS0tLQoKT3RoZXIgY2hhbmdlcwotLS0t
LS0tLS0tLS0tCgpSZXNvbHZlZCBpc3N1ZXMKLS0tLS0tLS0tLS0tLS0tCgo0LjIuMCAoMjQgT2N0
b2JlciAyMDI2KQoKTmV3IGZlYXR1cmVzCi0tLS0tLS0tLS0tLQoKNC4xLjAgKDE5IE9jdG9iZXIg
MjAyNikKCk5ldyBmZWF0dXJlcwotLS0tLS0tLS0tLS0KClJlc29sdmVkIGlzc3VlcwotLS0tLS0t
LS0tLS0tLS0KCjQuMC4xICgxNyBPY3RvYmVyIDIwMjYpCgpOZXcgZmVhdHVyZXMKLS0tLS0tLS0t
LS0tCgo0LjAuMCAoMTQgT2N0b2JlciAyMDI2KQoKQnJlYWtpbmcgY2hhbmdlcwotLS0tLS0tLS0t
LS0tLS0tCgpEZXByZWNhdGlvbnMKLS0tLS0tLS0tLS0tCgpSZXNvbHZlZCBpc3N1ZXMKLS0tLS0t
LS0tLS0tLS0tCgpOZXcgZmVhdHVyZXMKLS0tLS0tLS0tLS0tCgozLjI0LjIgKDUgTm92ZW1iZXIg
MjAyNikKVGhpcyByZWxlYXNlIGlzIG9ubHkgZm9yIGBgcHljcnlwdG9kb21leGBgLgoKUmVzb2x2
ZWQgaXNzdWVzCi0tLS0tLS0tLS0tLS0tLQoKT3RoZXIgY2hhbmdlcwotLS0tLS0tLS0tLS0tCgoz
LjI0LjIgKDUgTm92ZW1iZXIgMjAyNikKVGhpcyByZWxlYXNlIGlzIG9ubHkgZm9yIGBgcHljcnlw
dG9kb21leGBgLgoKUmVzb2x2ZWQgaXNzdWVzCi0tLS0tLS0tLS0tLS0tLQoKT3RoZXIgY2hhbmdl
cwotLS0tLS0tLS0tLS0tCi0tLQogLi4uL3B5dGhvbi9weXRob24zLXB5Y3J5cHRvZG9tZV8zLjI0
LjEuYmIgICAgIHwgIDYgLS0tCiAuLi4vcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9kb21lXzQuOC4w
LmJiICAgICAgfCA0NyArKysrKysrKysrKysrKysrKysrCiAuLi40LjEuYmIgPT4gcHl0aG9uMy1w
eWNyeXB0b2RvbWV4XzMuMjQuMi5iYn0gfCAgMiArLQogMyBmaWxlcyBjaGFuZ2VkLCA0OCBpbnNl
cnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQogZGVsZXRlIG1vZGUgMTAwNjQ0IG1ldGEvcmVjaXBl
cy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weWNyeXB0b2RvbWVfMy4yNC4xLmJiCiBjcmVhdGUg
bW9kZSAxMDA2NDQgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y3J5cHRv
ZG9tZV80LjguMC5iYgogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhv
bjMtcHljcnlwdG9kb21leF8zLjI0LjEuYmIgPT4gcHl0aG9uMy1weWNyeXB0b2RvbWV4XzMuMjQu
Mi5iYn0gKDc2JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMtcHljcnlwdG9kb21lXzMuMjQuMS5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRo
b24vcHl0aG9uMy1weWNyeXB0b2RvbWVfMy4yNC4xLmJiCmRlbGV0ZWQgZmlsZSBtb2RlIDEwMDY0
NAppbmRleCAwYWE1MzU1OWQ2Li4wMDAwMDAwMDAwCi0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy1weWNyeXB0b2RvbWVfMy4yNC4xLmJiCisrKyAvZGV2L251bGwKQEAg
LTEsNiArMCwwIEBACi1yZXF1aXJlIHB5dGhvbi1weWNyeXB0b2RvbWUuaW5jCi1pbmhlcml0IHB5
dGhvbl9zZXR1cHRvb2xzX2J1aWxkX21ldGEKLQotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjNmOWU3
NDQ0NGMwZWNiZWM3YWYyMzJhOTVkMjgyYzc0YjExNGQ1MzIxMmNlMDc1ZWQxN2I3ZmQ3ZGNhMzJi
YjMiCi0KLUNWRV9QUk9EVUNUID0gInB5Y3J5cHRvZG9tZTpweWNyeXB0b2RvbWUiCmRpZmYgLS1n
aXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9kb21lXzQu
OC4wLmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y3J5cHRvZG9t
ZV80LjguMC5iYgpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAwLi42N2QwZGYy
YjBiCi0tLSAvZGV2L251bGwKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRo
b24zLXB5Y3J5cHRvZG9tZV80LjguMC5iYgpAQCAtMCwwICsxLDQ3IEBACisjIEZJWE1FOiB0aGUg
TElDX0ZJTEVTX0NIS1NVTSB2YWx1ZXMgaGF2ZSBiZWVuIHVwZGF0ZWQgYnkgJ2RldnRvb2wgdXBn
cmFkZScuCisjIFRoZSBmb2xsb3dpbmcgaXMgdGhlIGRpZmZlcmVuY2UgYmV0d2VlbiB0aGUgb2xk
IGFuZCB0aGUgbmV3IGxpY2Vuc2UgdGV4dC4KKyMgUGxlYXNlIHVwZGF0ZSB0aGUgTElDRU5TRSB2
YWx1ZSBpZiBuZWVkZWQsIGFuZCBzdW1tYXJpemUgdGhlIGNoYW5nZXMgaW4KKyMgdGhlIGNvbW1p
dCBtZXNzYWdlIHZpYSAnTGljZW5zZS1VcGRhdGU6JyB0YWcuCisjIChleGFtcGxlOiAnTGljZW5z
ZS1VcGRhdGU6IGNvcHlyaWdodCB5ZWFycyB1cGRhdGVkLicpCisjCisjIFRoZSBjaGFuZ2VzOgor
IworIyAtLS0gTElDRU5TRS5yc3QKKyMgKysrIExJQ0VOU0UucnN0CisjIEBAIC0zLDYgKzMsMTAg
QEAKKyMgIAorIyAgSW4gZWl0aGVyIGNhc2UsIHRoZXJlIGFyZSBtaW5pbWFsIGlmIG5vIHJlc3Ry
aWN0aW9ucyBvbiB0aGUgcmVkaXN0cmlidXRpb24sCisjICBtb2RpZmljYXRpb24gYW5kIHVzYWdl
IG9mIHRoZSBzb2Z0d2FyZS4KKyMgKworIyArRmlsZXMgdGhhdCBkbyBub3QgaW5jbHVkZSB0aGUg
bGljZW5zZSB0ZXh0IHJlZmVyIHRvIGl0IHdpdGggYW4gU1BEWCB0YWc6CisjICtgYFNQRFgtTGlj
ZW5zZS1JZGVudGlmaWVyOiBCU0QtMi1DbGF1c2VgYCBmb3IgdGhlIEJTRCBsaWNlbnNlIGJlbG93
CisjICsoYGBTUERYLUZpbGVDb3B5cmlnaHRUZXh0YGAgZ2l2ZXMgdGhlIGNvcHlyaWdodCBub3Rp
Y2UpLgorIyAgCisjICBQdWJsaWMgZG9tYWluCisjICA9PT09PT09PT09PT09CisjIEBAIC01OSwz
ICs2MywxNiBAQAorIyAgQ0FVU0VEIEFORCBPTiBBTlkgVEhFT1JZIE9GIExJQUJJTElUWSwgV0hF
VEhFUiBJTiBDT05UUkFDVCwgU1RSSUNUIExJQUJJTElUWSwKKyMgIE9SIFRPUlQgKElOQ0xVRElO
RyBORUdMSUdFTkNFIE9SIE9USEVSV0lTRSkgQVJJU0lORyBJTiBBTlkgV0FZIE9VVCBPRiBUSEUg
VVNFCisjICBPRiBUSElTIFNPRlRXQVJFLCBFVkVOIElGIEFEVklTRUQgT0YgVEhFIFBPU1NJQklM
SVRZIE9GIFNVQ0ggREFNQUdFLgorIyArCisjICtUaGlyZC1wYXJ0eSBjb2RlCisjICs9PT09PT09
PT09PT09PT09CisjICsKKyMgK1RoZSBkaXJlY3RvcnkgYGBzcmMvbWxkc2EtbmF0aXZlYGAgY29u
dGFpbnMgY29kZSBmcm9tIG1sZHNhLW5hdGl2ZQorIyArKGh0dHBzOi8vZ2l0aHViLmNvbS9wcS1j
b2RlLXBhY2thZ2UvbWxkc2EtbmF0aXZlKSwgYXZhaWxhYmxlIHVuZGVyCisjICt0aGUgQXBhY2hl
LTIuMCBsaWNlbnNlIE9SIHRoZSBJU0MgbGljZW5zZSBPUiB0aGUgTUlUIGxpY2Vuc2UuCisjICtT
ZWUgYGBzcmMvbWxkc2EtbmF0aXZlL0xJQ0VOU0VgYCBmb3IgdGhlIGZ1bGwgdGV4dCBvZiB0aGUg
bGljZW5zZXMuCisjICsKKyMgK1RoZSBkaXJlY3RvcnkgYGBzcmMvbWxrZW0tbmF0aXZlYGAgY29u
dGFpbnMgY29kZSBmcm9tIG1sa2VtLW5hdGl2ZQorIyArKGh0dHBzOi8vZ2l0aHViLmNvbS9wcS1j
b2RlLXBhY2thZ2UvbWxrZW0tbmF0aXZlKSwgYXZhaWxhYmxlIHVuZGVyCisjICt0aGUgQXBhY2hl
LTIuMCBsaWNlbnNlIE9SIHRoZSBJU0MgbGljZW5zZSBPUiB0aGUgTUlUIGxpY2Vuc2UuCisjICtT
ZWUgYGBzcmMvbWxrZW0tbmF0aXZlL0xJQ0VOU0VgYCBmb3IgdGhlIGZ1bGwgdGV4dCBvZiB0aGUg
bGljZW5zZXMuCisjIAorIworCityZXF1aXJlIHB5dGhvbi1weWNyeXB0b2RvbWUuaW5jCitpbmhl
cml0IHB5dGhvbl9zZXR1cHRvb2xzX2J1aWxkX21ldGEKKworU1JDX1VSSVtzaGEyNTZzdW1dID0g
IjViM2YyZTg5YjBjMjg1MGVjZTk4YzhkZjM1YWFjMWI3YjVmZWNlMTdhNDhiZjA5YjJjYWIwNGM2
NDY2MmM1NjIiCisKK0NWRV9QUk9EVUNUID0gInB5Y3J5cHRvZG9tZTpweWNyeXB0b2RvbWUiCmRp
ZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9k
b21leF8zLjI0LjEuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHlj
cnlwdG9kb21leF8zLjI0LjIuYmIKc2ltaWxhcml0eSBpbmRleCA3NiUKcmVuYW1lIGZyb20gbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y3J5cHRvZG9tZXhfMy4yNC4xLmJi
CnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9k
b21leF8zLjI0LjIuYmIKaW5kZXggYjI0ZTA0N2ExOS4uMjllM2Q2MDBhNSAxMDA2NDQKLS0tIGEv
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y3J5cHRvZG9tZXhfMy4yNC4x
LmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weWNyeXB0b2Rv
bWV4XzMuMjQuMi5iYgpAQCAtMSw3ICsxLDcgQEAKIHJlcXVpcmUgcHl0aG9uLXB5Y3J5cHRvZG9t
ZS5pbmMKIGluaGVyaXQgcHl0aG9uX3NldHVwdG9vbHNfYnVpbGRfbWV0YQogCi1TUkNfVVJJW3No
YTI1NnN1bV0gPSAiMDkwODE2NjZmZmM1OTk5NzZjMGI4YjI5Y2FmMmNmODIyMTJjMGYwNWJlZDIz
M2M4ZjhlZDUzZTRmNmUxZDM1NiIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICJlNGRiYzI5ZTI1NzUz
NjVkMTVlMjcyZjc2OTMyOTEwNjI3NzY0OWFlYTA4MWUyMTE5Y2Y0M2Q2Njk1MGY4ZjhmIgogCiBD
VkVfUFJPRFVDVCA9ICJweWNyeXB0b2RvbWU6cHljcnlwdG9kb21lIHB5Y3J5cHRvZG9tZTpweWNy
eXB0b2RvbWV4IgogCi0tIAoyLjQ3LjEKCg==

--===============6821628648005077855==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the qemux86_64 sysroot...done.
Removing 1 recipes from the x86-64-v3 sysroot...done.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-3c0c9fea37b22807bc31f92ecfbe89e50ceb0428"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:3c0c9fea37b22807bc31f92ecfbe89e50ceb0428"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 395 Local 369 Mirrors 0 Missed 26 Current 348 (93% match, 96% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 657 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-setuptools_84.2.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 676 of 743 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running task 412 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_recipe_qa)
NOTE: Running task 413 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_recipe_qa)
NOTE: Running task 489 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_create_recipe_spdx)
NOTE: Running task 490 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_create_recipe_spdx)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_recipe_qa: Started
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 690 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-build_1.6.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 692 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-setuptools_84.2.1.bb:do_recipe_qa_setscene)
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_recipe_qa: Succeeded
NOTE: Running task 491 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_fetch)
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_fetch: Started
NOTE: recipe python3-build-native-1.6.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_fetch: Succeeded
NOTE: Running task 492 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_unpack)
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_recipe_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_recipe_qa unihash changed to 33b7db1bb4fe6583665b776f489b7b818fdb63bec25cce50f38caf7c58f97f92
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_unpack: Started
NOTE: recipe python3-build-native-1.6.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running setscene task 688 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyproject-hooks_1.3.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 689 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-build_1.6.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 691 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_populate_sysroot_setscene)
NOTE: Running task 496 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_fetch)
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_unpack: Succeeded
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_fetch: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_fetch: Succeeded
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-build-native-1.6.1-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 497 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_unpack)
NOTE: recipe python3-packaging-native-26.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-build-native-1.6.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_unpack: Started
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 698 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyproject-hooks_1.3.3.bb:do_recipe_qa_setscene)
NOTE: recipe python3-packaging-native-26.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 699 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-installer_1.1.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 701 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_recipe_qa_setscene)
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_unpack: Succeeded
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-installer-native-1.1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-packaging-native-26.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-packaging-native-26.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-installer-native-1.1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 703 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-installer_1.1.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 704 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-flit-core_4.2.0.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-installer-native-1.1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-flit-core-native-4.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 706 of 743 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 707 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 708 of 743 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-installer-native-1.1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libmpc-native-1.4.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-flit-core-native-4.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 712 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-flit-core_4.2.0.bb:do_recipe_qa_setscene)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-flit-core-native-4.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libmpc-native-1.4.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 713 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 715 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_recipe_qa_setscene)
NOTE: recipe python3-flit-core-native-4.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libmpc-native-1.4.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe mpfr-native-4.2.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 717 of 743 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 720 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.6.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libmpc-native-1.4.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_recipe_qa_setscene: Started
NOTE: recipe mpfr-native-4.2.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe flex-native-2.6.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 726 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_recipe_qa_setscene)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe mpfr-native-4.2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe flex-native-2.6.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 728 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.6.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 734 of 743 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4-native_1.4.21.bb:do_populate_sysroot_setscene)
NOTE: recipe mpfr-native-4.2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe m4-native-1.4.21-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe flex-native-2.6.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe flex-native-2.6.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe m4-native-1.4.21-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 736 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gnu-config/gnu-config_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 738 of 743 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4-native_1.4.21.bb:do_recipe_qa_setscene)
NOTE: recipe m4-native-1.4.21-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gnu-config-native-20260629+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe m4-native-1.4.21-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gnu-config-native-20260629+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 740 of 743 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/quilt/quilt-native_0.69.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 741 of 743 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gnu-config/gnu-config_git.bb:do_recipe_qa_setscene)
NOTE: recipe quilt-native-0.69-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gnu-config-native-20260629+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gnu-config-native-20260629+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe quilt-native-0.69-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 743 of 743 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/quilt/quilt-native_0.69.bb:do_recipe_qa_setscene)
NOTE: recipe quilt-native-0.69-r0: task do_recipe_qa_setscene: Started
NOTE: recipe quilt-native-0.69-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1613 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_patch)
NOTE: Running task 1614 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_patch)
NOTE: Running task 1670 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1671 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_patch: Started
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_patch: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_patch: Succeeded
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_patch: Succeeded
NOTE: Running task 1881 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_deploy_source_date_epoch)
NOTE: Running task 1882 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_populate_lic)
NOTE: Running task 1883 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1884 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_populate_lic)
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_populate_lic: Started
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_populate_lic: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_deploy_source_date_epoch unihash changed to 55513496629af1f922f738888267fbe4ec6231d75cde74d5599d7873f858b9bc
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_populate_lic: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_populate_lic unihash changed to 38ae46b028853c3022d46b5e3f2b0aa53cae8094182f5ba15cb4ebf45190669a
NOTE: Setscene tasks completed
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1885 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_configure)
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1886 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_configure)
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_configure: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_configure: Started
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_configure: Succeeded
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_configure: Succeeded
NOTE: Running task 1887 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_compile)
NOTE: Running task 1888 of 1910 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_compile)
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_compile: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_compile: Started
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_populate_lic: Failed
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_compile: Succeeded
NOTE: recipe python3-pycryptodome-4.8.0-r0: task do_compile: Succeeded
NOTE: Tasks Summary: Attempted 1888 tasks of which 1868 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261214050633.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261214050633.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_populate_lic
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-pycryptodome/4.8.0/temp/log.do_populate_lic.2462430
Summary: There were 2 ERROR messages, returning a non-zero exit code.
ERROR: python3-pycryptodome-4.8.0-r0 do_populate_lic: QA Issue: python3-pycryptodome: The LIC_FILES_CHKSUM does not match for file://LICENSE.rst;md5=29242a70410a4eeff488a28164e7ab93
python3-pycryptodome: The new md5 checksum is a514b4a7ad24677ae50f3becb03404e3
python3-pycryptodome: Here is the selected license text:
vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
The source code in PyCryptodome is partially in the public domain
and partially released under the BSD 2-Clause license.

In either case, there are minimal if no restrictions on the redistribution,
modification and usage of the software.

Files that do not include the license text refer to it with an SPDX tag:
``SPDX-License-Identifier: BSD-2-Clause`` for the BSD license below
(``SPDX-FileCopyrightText`` gives the copyright notice).

...

The directory ``src/mldsa-native`` contains code from mldsa-native
(https://github.com/pq-code-package/mldsa-native), available under
the Apache-2.0 license OR the ISC license OR the MIT license.
See ``src/mldsa-native/LICENSE`` for the full text of the licenses.

The directory ``src/mlkem-native`` contains code from mlkem-native
(https://github.com/pq-code-package/mlkem-native), available under
the Apache-2.0 license OR the ISC license OR the MIT license.
See ``src/mlkem-native/LICENSE`` for the full text of the licenses.
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3-pycryptodome: Check if the license information has changed in /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-pycryptodome/4.8.0/sources/pycryptodome-4.8.0/LICENSE.rst to verify that the LICENSE value "BSD-2-Clause AND Unlicense" remains valid [license-checksum]
ERROR: python3-pycryptodome-4.8.0-r0 do_populate_lic: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-pycryptodome/4.8.0/temp/log.do_populate_lic.2462430
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb:do_populate_lic) failed with exit code '1'

--===============6821628648005077855==--

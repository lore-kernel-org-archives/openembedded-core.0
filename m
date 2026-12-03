Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7753.1796275672473904865
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 21:27:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=EEKhRQvM;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=nfhXOpbj;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a23a5f90fa-101eb0a9-db54-438b-9b0f-114f623ffa65-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796275671;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=P1BdUGS61aMyr9XpQJGXa4EHKsMPu4dpohx+bxyKIEw=;
	b=EEKhRQvM8E80fD2B3AAwOL9cBzRulKtIlxTFSZQ1cpFN9uGmjWZEhVOPs/dqICab
	Zqu5Ftkpr2TMwr7PJ0auwL73NeImutduEC/OxcgTyzHnMI/thc9Xt+Is4LXlkFxTZBB
	dzdffyrdXrJanEWE1EQ3SRPtreZlyFmqokpRRXnY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796275671;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=P1BdUGS61aMyr9XpQJGXa4EHKsMPu4dpohx+bxyKIEw=;
	b=nfhXOpbjZsk5HVCDZTiqlcO8rT7vHceaKJtrHRfHlaMSQdk9FThLtvqD/Gh1wvi9
	w98QGbUKdEO1VuCBqYzKJeVq7+oaKkgCRywX9FMZC18EWXgGNvs96rcwV2PGdP+lwp5
	RVWSXjbMQldlfVvTFZuEpUJo5bZ19TEGwipYSRQs=
Content-Type: multipart/mixed; boundary="===============0500216148619849655=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Joshua Watt <JPEWhacker@gmail.com>, Joshua Watt <JPEWhacker@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pycryptodome,python3-pycryptodomex: upgrading to
 4.7.0,3.24.2 FAILED
Message-ID: <010101a23a5f90fa-101eb0a9-db54-438b-9b0f-114f623ffa65-000000@us-west-2.amazonses.com>
Date: Thu, 3 Dec 2026 05:27:51 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.03-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 05:28:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251867

--===============0500216148619849655==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pycryptodome,python3-pycryptodomex* to *4.7.0,3.24.2* has Failed(do_compile).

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
From 8909c30417592f8d09ef66ceca8b084a9e6e5bd7 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 3 Dec 2026 05:09:48 +0000
Subject: [PATCH] python3-pycryptodome,python3-pycryptodomex: upgrade 3.24.1 ->
 4.7.0,3.24.1 -> 3.24.2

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
 .../python/python3-pycryptodome_4.7.0.bb      | 47 +++++++++++++++++++
 ...4.1.bb => python3-pycryptodomex_3.24.2.bb} |  2 +-
 3 files changed, 48 insertions(+), 7 deletions(-)
 delete mode 100644 meta/recipes-devtools/python/python3-pycryptodome_3.24.1.bb
 create mode 100644 meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb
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
diff --git a/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb b/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb
new file mode 100644
index 0000000000..beb2f844e6
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb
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
+SRC_URI[sha256sum] = "64bca4827d2cd3aa068645da98195797283b0ff5a1a4171576539bb537ccda55"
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


--===============0500216148619849655==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pycryptodome-changelog.txt"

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

--===============0500216148619849655==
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

--===============0500216148619849655==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pycryptodome-python3-pycryptodomex-upgrade-3.patch"

RnJvbSA4OTA5YzMwNDE3NTkyZjhkMDllZjY2Y2VjYThiMDg0YTllNmU1YmQ3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMyBEZWMgMjAyNiAwNTowOTo0OCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtcHljcnlwdG9kb21lLHB5dGhvbjMtcHljcnlwdG9kb21leDogdXBncmFkZSAzLjI0LjEg
LT4KIDQuNy4wLDMuMjQuMSAtPiAzLjI0LjIKCjQuNy4wICgzMCBOb3ZlbWJlciAyMDI2KQoKTmV3
IGZlYXR1cmVzCi0tLS0tLS0tLS0tLQoKUmVzb2x2ZWQgaXNzdWVzCi0tLS0tLS0tLS0tLS0tLQoK
T3RoZXIgY2hhbmdlcwotLS0tLS0tLS0tLS0tCgo0LjYuMCAoMjIgTm92ZW1iZXIgMjAyNikKCk5l
dyBmZWF0dXJlcwotLS0tLS0tLS0tLS0KCkJyZWFraW5nIGNoYW5nZXMKLS0tLS0tLS0tLS0tLS0t
LQoKUmVzb2x2ZWQgaXNzdWVzCi0tLS0tLS0tLS0tLS0tLQoKNC41LjAgKDE1IE5vdmVtYmVyIDIw
MjYpCgpOZXcgZmVhdHVyZXMKLS0tLS0tLS0tLS0tCgpCcmVha2luZyBjaGFuZ2VzCi0tLS0tLS0t
LS0tLS0tLS0KClJlc29sdmVkIGlzc3VlcwotLS0tLS0tLS0tLS0tLS0KCjQuNC4wICg3IE5vdmVt
YmVyIDIwMjYpCgpOZXcgZmVhdHVyZXMKLS0tLS0tLS0tLS0tCgpSZXNvbHZlZCBpc3N1ZXMKLS0t
LS0tLS0tLS0tLS0tCgo0LjMuMCAoMiBOb3ZlbWJlciAyMDI2KQoKTmV3IGZlYXR1cmVzCi0tLS0t
LS0tLS0tLQoKT3RoZXIgY2hhbmdlcwotLS0tLS0tLS0tLS0tCgpSZXNvbHZlZCBpc3N1ZXMKLS0t
LS0tLS0tLS0tLS0tCgo0LjIuMCAoMjQgT2N0b2JlciAyMDI2KQoKTmV3IGZlYXR1cmVzCi0tLS0t
LS0tLS0tLQoKNC4xLjAgKDE5IE9jdG9iZXIgMjAyNikKCk5ldyBmZWF0dXJlcwotLS0tLS0tLS0t
LS0KClJlc29sdmVkIGlzc3VlcwotLS0tLS0tLS0tLS0tLS0KCjQuMC4xICgxNyBPY3RvYmVyIDIw
MjYpCgpOZXcgZmVhdHVyZXMKLS0tLS0tLS0tLS0tCgo0LjAuMCAoMTQgT2N0b2JlciAyMDI2KQoK
QnJlYWtpbmcgY2hhbmdlcwotLS0tLS0tLS0tLS0tLS0tCgpEZXByZWNhdGlvbnMKLS0tLS0tLS0t
LS0tCgpSZXNvbHZlZCBpc3N1ZXMKLS0tLS0tLS0tLS0tLS0tCgpOZXcgZmVhdHVyZXMKLS0tLS0t
LS0tLS0tCgozLjI0LjIgKDUgTm92ZW1iZXIgMjAyNikKVGhpcyByZWxlYXNlIGlzIG9ubHkgZm9y
IGBgcHljcnlwdG9kb21leGBgLgoKUmVzb2x2ZWQgaXNzdWVzCi0tLS0tLS0tLS0tLS0tLQoKT3Ro
ZXIgY2hhbmdlcwotLS0tLS0tLS0tLS0tCgozLjI0LjIgKDUgTm92ZW1iZXIgMjAyNikKVGhpcyBy
ZWxlYXNlIGlzIG9ubHkgZm9yIGBgcHljcnlwdG9kb21leGBgLgoKUmVzb2x2ZWQgaXNzdWVzCi0t
LS0tLS0tLS0tLS0tLQoKT3RoZXIgY2hhbmdlcwotLS0tLS0tLS0tLS0tCi0tLQogLi4uL3B5dGhv
bi9weXRob24zLXB5Y3J5cHRvZG9tZV8zLjI0LjEuYmIgICAgIHwgIDYgLS0tCiAuLi4vcHl0aG9u
L3B5dGhvbjMtcHljcnlwdG9kb21lXzQuNy4wLmJiICAgICAgfCA0NyArKysrKysrKysrKysrKysr
KysrCiAuLi40LjEuYmIgPT4gcHl0aG9uMy1weWNyeXB0b2RvbWV4XzMuMjQuMi5iYn0gfCAgMiAr
LQogMyBmaWxlcyBjaGFuZ2VkLCA0OCBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQogZGVs
ZXRlIG1vZGUgMTAwNjQ0IG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weWNy
eXB0b2RvbWVfMy4yNC4xLmJiCiBjcmVhdGUgbW9kZSAxMDA2NDQgbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3B5dGhvbi9weXRob24zLXB5Y3J5cHRvZG9tZV80LjcuMC5iYgogcmVuYW1lIG1ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtcHljcnlwdG9kb21leF8zLjI0LjEuYmIgPT4g
cHl0aG9uMy1weWNyeXB0b2RvbWV4XzMuMjQuMi5iYn0gKDc2JSkKCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9kb21lXzMuMjQuMS5iYiBi
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weWNyeXB0b2RvbWVfMy4yNC4x
LmJiCmRlbGV0ZWQgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwYWE1MzU1OWQ2Li4wMDAwMDAwMDAw
Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weWNyeXB0b2RvbWVf
My4yNC4xLmJiCisrKyAvZGV2L251bGwKQEAgLTEsNiArMCwwIEBACi1yZXF1aXJlIHB5dGhvbi1w
eWNyeXB0b2RvbWUuaW5jCi1pbmhlcml0IHB5dGhvbl9zZXR1cHRvb2xzX2J1aWxkX21ldGEKLQot
U1JDX1VSSVtzaGEyNTZzdW1dID0gIjNmOWU3NDQ0NGMwZWNiZWM3YWYyMzJhOTVkMjgyYzc0YjEx
NGQ1MzIxMmNlMDc1ZWQxN2I3ZmQ3ZGNhMzJiYjMiCi0KLUNWRV9QUk9EVUNUID0gInB5Y3J5cHRv
ZG9tZTpweWNyeXB0b2RvbWUiCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0
aG9uL3B5dGhvbjMtcHljcnlwdG9kb21lXzQuNy4wLmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3B5dGhvbi9weXRob24zLXB5Y3J5cHRvZG9tZV80LjcuMC5iYgpuZXcgZmlsZSBtb2RlIDEwMDY0
NAppbmRleCAwMDAwMDAwMDAwLi5iZWIyZjg0NGU2Ci0tLSAvZGV2L251bGwKKysrIGIvbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y3J5cHRvZG9tZV80LjcuMC5iYgpAQCAt
MCwwICsxLDQ3IEBACisjIEZJWE1FOiB0aGUgTElDX0ZJTEVTX0NIS1NVTSB2YWx1ZXMgaGF2ZSBi
ZWVuIHVwZGF0ZWQgYnkgJ2RldnRvb2wgdXBncmFkZScuCisjIFRoZSBmb2xsb3dpbmcgaXMgdGhl
IGRpZmZlcmVuY2UgYmV0d2VlbiB0aGUgb2xkIGFuZCB0aGUgbmV3IGxpY2Vuc2UgdGV4dC4KKyMg
UGxlYXNlIHVwZGF0ZSB0aGUgTElDRU5TRSB2YWx1ZSBpZiBuZWVkZWQsIGFuZCBzdW1tYXJpemUg
dGhlIGNoYW5nZXMgaW4KKyMgdGhlIGNvbW1pdCBtZXNzYWdlIHZpYSAnTGljZW5zZS1VcGRhdGU6
JyB0YWcuCisjIChleGFtcGxlOiAnTGljZW5zZS1VcGRhdGU6IGNvcHlyaWdodCB5ZWFycyB1cGRh
dGVkLicpCisjCisjIFRoZSBjaGFuZ2VzOgorIworIyAtLS0gTElDRU5TRS5yc3QKKyMgKysrIExJ
Q0VOU0UucnN0CisjIEBAIC0zLDYgKzMsMTAgQEAKKyMgIAorIyAgSW4gZWl0aGVyIGNhc2UsIHRo
ZXJlIGFyZSBtaW5pbWFsIGlmIG5vIHJlc3RyaWN0aW9ucyBvbiB0aGUgcmVkaXN0cmlidXRpb24s
CisjICBtb2RpZmljYXRpb24gYW5kIHVzYWdlIG9mIHRoZSBzb2Z0d2FyZS4KKyMgKworIyArRmls
ZXMgdGhhdCBkbyBub3QgaW5jbHVkZSB0aGUgbGljZW5zZSB0ZXh0IHJlZmVyIHRvIGl0IHdpdGgg
YW4gU1BEWCB0YWc6CisjICtgYFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiBCU0QtMi1DbGF1c2Vg
YCBmb3IgdGhlIEJTRCBsaWNlbnNlIGJlbG93CisjICsoYGBTUERYLUZpbGVDb3B5cmlnaHRUZXh0
YGAgZ2l2ZXMgdGhlIGNvcHlyaWdodCBub3RpY2UpLgorIyAgCisjICBQdWJsaWMgZG9tYWluCisj
ICA9PT09PT09PT09PT09CisjIEBAIC01OSwzICs2MywxNiBAQAorIyAgQ0FVU0VEIEFORCBPTiBB
TlkgVEhFT1JZIE9GIExJQUJJTElUWSwgV0hFVEhFUiBJTiBDT05UUkFDVCwgU1RSSUNUIExJQUJJ
TElUWSwKKyMgIE9SIFRPUlQgKElOQ0xVRElORyBORUdMSUdFTkNFIE9SIE9USEVSV0lTRSkgQVJJ
U0lORyBJTiBBTlkgV0FZIE9VVCBPRiBUSEUgVVNFCisjICBPRiBUSElTIFNPRlRXQVJFLCBFVkVO
IElGIEFEVklTRUQgT0YgVEhFIFBPU1NJQklMSVRZIE9GIFNVQ0ggREFNQUdFLgorIyArCisjICtU
aGlyZC1wYXJ0eSBjb2RlCisjICs9PT09PT09PT09PT09PT09CisjICsKKyMgK1RoZSBkaXJlY3Rv
cnkgYGBzcmMvbWxkc2EtbmF0aXZlYGAgY29udGFpbnMgY29kZSBmcm9tIG1sZHNhLW5hdGl2ZQor
IyArKGh0dHBzOi8vZ2l0aHViLmNvbS9wcS1jb2RlLXBhY2thZ2UvbWxkc2EtbmF0aXZlKSwgYXZh
aWxhYmxlIHVuZGVyCisjICt0aGUgQXBhY2hlLTIuMCBsaWNlbnNlIE9SIHRoZSBJU0MgbGljZW5z
ZSBPUiB0aGUgTUlUIGxpY2Vuc2UuCisjICtTZWUgYGBzcmMvbWxkc2EtbmF0aXZlL0xJQ0VOU0Vg
YCBmb3IgdGhlIGZ1bGwgdGV4dCBvZiB0aGUgbGljZW5zZXMuCisjICsKKyMgK1RoZSBkaXJlY3Rv
cnkgYGBzcmMvbWxrZW0tbmF0aXZlYGAgY29udGFpbnMgY29kZSBmcm9tIG1sa2VtLW5hdGl2ZQor
IyArKGh0dHBzOi8vZ2l0aHViLmNvbS9wcS1jb2RlLXBhY2thZ2UvbWxrZW0tbmF0aXZlKSwgYXZh
aWxhYmxlIHVuZGVyCisjICt0aGUgQXBhY2hlLTIuMCBsaWNlbnNlIE9SIHRoZSBJU0MgbGljZW5z
ZSBPUiB0aGUgTUlUIGxpY2Vuc2UuCisjICtTZWUgYGBzcmMvbWxrZW0tbmF0aXZlL0xJQ0VOU0Vg
YCBmb3IgdGhlIGZ1bGwgdGV4dCBvZiB0aGUgbGljZW5zZXMuCisjIAorIworCityZXF1aXJlIHB5
dGhvbi1weWNyeXB0b2RvbWUuaW5jCitpbmhlcml0IHB5dGhvbl9zZXR1cHRvb2xzX2J1aWxkX21l
dGEKKworU1JDX1VSSVtzaGEyNTZzdW1dID0gIjY0YmNhNDgyN2QyY2QzYWEwNjg2NDVkYTk4MTk1
Nzk3MjgzYjBmZjVhMWE0MTcxNTc2NTM5YmI1MzdjY2RhNTUiCisKK0NWRV9QUk9EVUNUID0gInB5
Y3J5cHRvZG9tZTpweWNyeXB0b2RvbWUiCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9kb21leF8zLjI0LjEuYmIgYi9tZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9kb21leF8zLjI0LjIuYmIKc2ltaWxhcml0
eSBpbmRleCA3NiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRo
b24zLXB5Y3J5cHRvZG9tZXhfMy4yNC4xLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtcHljcnlwdG9kb21leF8zLjI0LjIuYmIKaW5kZXggYjI0ZTA0N2Ex
OS4uMjllM2Q2MDBhNSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9w
eXRob24zLXB5Y3J5cHRvZG9tZXhfMy4yNC4xLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy1weWNyeXB0b2RvbWV4XzMuMjQuMi5iYgpAQCAtMSw3ICsxLDcgQEAK
IHJlcXVpcmUgcHl0aG9uLXB5Y3J5cHRvZG9tZS5pbmMKIGluaGVyaXQgcHl0aG9uX3NldHVwdG9v
bHNfYnVpbGRfbWV0YQogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiMDkwODE2NjZmZmM1OTk5NzZj
MGI4YjI5Y2FmMmNmODIyMTJjMGYwNWJlZDIzM2M4ZjhlZDUzZTRmNmUxZDM1NiIKK1NSQ19VUklb
c2hhMjU2c3VtXSA9ICJlNGRiYzI5ZTI1NzUzNjVkMTVlMjcyZjc2OTMyOTEwNjI3NzY0OWFlYTA4
MWUyMTE5Y2Y0M2Q2Njk1MGY4ZjhmIgogCiBDVkVfUFJPRFVDVCA9ICJweWNyeXB0b2RvbWU6cHlj
cnlwdG9kb21lIHB5Y3J5cHRvZG9tZTpweWNyeXB0b2RvbWV4IgogCi0tIAoyLjQ3LjEKCg==

--===============0500216148619849655==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 962 .bb files complete (0 cached, 962 parsed). 2014 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the qemux86_64 sysroot...done.
Removing 1 recipes from the x86-64-v3 sysroot...done.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-73216413e23c280ce9accd5e740134b4084c2851"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:73216413e23c280ce9accd5e740134b4084c2851"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 374 Local 348 Mirrors 0 Missed 26 Current 374 (93% match, 96% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 700 of 748 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 712 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-setuptools_84.2.1.bb:do_populate_sysroot_setscene)
NOTE: Running task 1025 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_recipe_qa)
NOTE: Running task 1026 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_recipe_qa)
NOTE: Running task 1183 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_create_recipe_spdx)
NOTE: Running task 1184 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_create_recipe_spdx)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_recipe_qa: Started
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_recipe_qa: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 722 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-build_1.6.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 724 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-setuptools_84.2.1.bb:do_recipe_qa_setscene)
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-build-native-1.6.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_recipe_qa: Succeeded
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1185 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_fetch)
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_recipe_qa: Succeeded
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1191 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_fetch)
NOTE: recipe python3-build-native-1.6.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 726 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyproject-hooks_1.3.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 727 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 728 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-build_1.6.1.bb:do_recipe_qa_setscene)
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_fetch: Started
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_fetch: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_fetch: Succeeded
NOTE: Running task 1192 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_unpack)
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_fetch: Succeeded
NOTE: Running task 1193 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_unpack)
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-build-native-1.6.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-packaging-native-26.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_unpack: Started
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_unpack: Started
NOTE: recipe python3-build-native-1.6.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_unpack: Succeeded
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1199 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_patch)
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_unpack: Succeeded
NOTE: Running setscene task 730 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyproject-hooks_1.3.3.bb:do_recipe_qa_setscene)
NOTE: Running task 1200 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_patch)
NOTE: recipe python3-packaging-native-26.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 732 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-installer_1.1.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 733 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_recipe_qa_setscene)
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_patch: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_patch: Started
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-installer-native-1.1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-packaging-native-26.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-packaging-native-26.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_patch: Succeeded
NOTE: Running task 1211 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1212 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_populate_lic)
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_patch: Succeeded
NOTE: Running task 1213 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_deploy_source_date_epoch)
NOTE: Running task 1214 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_populate_lic)
NOTE: recipe python3-installer-native-1.1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 734 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-flit-core_3.12.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 736 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-installer_1.1.0.bb:do_recipe_qa_setscene)
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_populate_lic: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_populate_lic: Started
NOTE: recipe python3-flit-core-native-3.12.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-installer-native-1.1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 738 of 748 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 739 of 748 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe python3-installer-native-1.1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-flit-core-native-3.12.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 742 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/unzip/unzip_6.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 744 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-flit-core_3.12.0.bb:do_recipe_qa_setscene)
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe unzip-native-1_6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-flit-core-native-3.12.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-flit-core-native-3.12.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_populate_lic: Succeeded
NOTE: recipe unzip-native-1_6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 746 of 748 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/unzip/unzip_6.0.bb:do_recipe_qa_setscene)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 748 of 748 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_recipe_qa_setscene)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_recipe_qa_setscene: Started
NOTE: recipe unzip-native-1_6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe unzip-native-1_6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1747 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1748 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1894 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_configure)
NOTE: Running task 1895 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_configure)
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_configure: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_configure: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_configure: Succeeded
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_configure: Succeeded
NOTE: Running task 1896 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_compile)
NOTE: Running task 1897 of 1919 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodomex_3.24.2.bb:do_compile)
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_compile: Started
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_compile: Started
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_populate_lic: Failed
NOTE: recipe python3-pycryptodomex-3.24.2-r0: task do_compile: Succeeded
NOTE: recipe python3-pycryptodome-4.7.0-r0: task do_compile: Succeeded
NOTE: Tasks Summary: Attempted 1897 tasks of which 1877 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261203050902.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261203050902.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_populate_lic
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-pycryptodome/4.7.0/temp/log.do_populate_lic.1811823
Summary: There were 2 ERROR messages, returning a non-zero exit code.
ERROR: python3-pycryptodome-4.7.0-r0 do_populate_lic: QA Issue: python3-pycryptodome: The LIC_FILES_CHKSUM does not match for file://LICENSE.rst;md5=29242a70410a4eeff488a28164e7ab93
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
python3-pycryptodome: Check if the license information has changed in /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-pycryptodome/4.7.0/sources/pycryptodome-4.7.0/LICENSE.rst to verify that the LICENSE value "BSD-2-Clause AND Unlicense" remains valid [license-checksum]
ERROR: python3-pycryptodome-4.7.0-r0 do_populate_lic: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/python3-pycryptodome/4.7.0/temp/log.do_populate_lic.1811823
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb:do_populate_lic) failed with exit code '1'

--===============0500216148619849655==--

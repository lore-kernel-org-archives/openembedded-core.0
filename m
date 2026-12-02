Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31394.1796196167563641935
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 23:22:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=lRNQw8vN;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=YVp6G+9r;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a235a26c32-ec499e0d-1da7-4eaa-b6c5-4c7013f3e7b4-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796196166;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=dGxz+CMoJ2/Bym8qYtvxZcQouY0QspwTIUKKQX43mRc=;
	b=lRNQw8vNC715pya8Mv1mRqwLG1q6q6n0wZhDQBqoAI4NoDuQgbdwvZchmUhYgWUS
	m9h78NCKA4BwYzD8gfYVDSSGvB9nIO81qSt6JuepXa9q1A3ftf6wvUuQ5jlgXKFbO1x
	C96iMjSl/zxypxlNHAMi0uCUNt9K3yqXOWUyeHN0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796196166;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=dGxz+CMoJ2/Bym8qYtvxZcQouY0QspwTIUKKQX43mRc=;
	b=YVp6G+9rLk37r+QpHXCrEOWsnNvxzjGIO9Xm7sSlDQIsGuuDzvGcHPo/fPoyNDS/
	46EfY2PLBZ34fFRmvAkEN1dUWekCoHrtKaS96Tt2gswgtpGiajjfB0GU43H04BwJZsg
	hUo5Y6WM6dFcg9IH/YYB0nze8/4b5ZloYLtcOJnk=
Content-Type: multipart/mixed; boundary="===============3645592205700246652=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pyopenssl: upgrading to 26.5.1 SUCCEEDED
Message-ID: <010101a235a26c32-ec499e0d-1da7-4eaa-b6c5-4c7013f3e7b4-000000@us-west-2.amazonses.com>
Date: Wed, 2 Dec 2026 07:22:46 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.02-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 07:22:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251797

--===============3645592205700246652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pyopenssl* to *26.5.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pyopenssl-upgrade-26.4.0-26.5.1.patch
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
From 51743ae227c61eed547beebe2643fd02dca3e80c Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 2 Dec 2026 06:01:11 +0000
Subject: [PATCH] python3-pyopenssl: upgrade 26.4.0 -> 26.5.1

26.5.1 (2026-12-02)
-------------------

Backward-incompatible changes:
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Deprecations:
^^^^^^^^^^^^^

Changes:
^^^^^^^^

- Fixed invalid markup in the changelog that prevented 26.5.0 from being
  uploaded to PyPI. There are no other changes from 26.5.0.

26.5.0 (2026-12-02)
-------------------

Backward-incompatible changes:
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

- ``OpenSSL.crypto.X509.set_serial_number()`` now raises ``ValueError`` for a
  negative serial number, which
  `RFC 5280 section 4.1.2.2
  <https://datatracker.ietf.org/doc/html/rfc5280#section-4.1.2.2>`_ does not
  permit.
  Passing one previously crashed the interpreter.
  [`#1534 < >`_]

Deprecations:
^^^^^^^^^^^^^

Changes:
^^^^^^^^

- Fixed a race in which an exception raised by a verify, ALPN selection, OCSP,
  or DTLS cookie callback for one ``Connection`` could be raised on an unrelated
  ``Connection`` created from the same ``Context`` and used concurrently from
  another thread. Exceptions from these callbacks are now tracked per
  ``Connection``. Discovered and reported by SecDim Security Research.
- Fixed exceptions raised by a verify callback registered with
  ``Connection.set_verify`` being swallowed instead of being propagated to the
  caller.
- ``Connection.master_key()`` now returns ``None`` for TLS 1.3 connections,
  which have no master secret, instead of raising ``OpenSSL.SSL.Error``.
- Maximum supported ``cryptography`` version is now 51.x.
---
 ...m-master_key-for-TLS-1.3-connections.patch | 66 -------------------
 ..._26.4.0.bb => python3-pyopenssl_26.5.1.bb} |  4 +-
 2 files changed, 2 insertions(+), 68 deletions(-)
 delete mode 100644 meta/recipes-devtools/python/python3-pyopenssl/0001-Return-None-from-master_key-for-TLS-1.3-connections.patch
 rename meta/recipes-devtools/python/{python3-pyopenssl_26.4.0.bb => python3-pyopenssl_26.5.1.bb} (81%)

diff --git a/meta/recipes-devtools/python/python3-pyopenssl/0001-Return-None-from-master_key-for-TLS-1.3-connections.patch b/meta/recipes-devtools/python/python3-pyopenssl/0001-Return-None-from-master_key-for-TLS-1.3-connections.patch
deleted file mode 100644
index 0942cbdc56..0000000000
--- a/meta/recipes-devtools/python/python3-pyopenssl/0001-Return-None-from-master_key-for-TLS-1.3-connections.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-From a0d7c02047a991ad2bd32621ac5f1b57062dc296 Mon Sep 17 00:00:00 2001
-From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
-Date: Thu, 29 Oct 2026 07:44:15 +0000
-Subject: [PATCH] Return None from master_key() for TLS 1.3 connections
-
-TLS 1.3 has no master secret, so SSL_SESSION_get_master_key() reports a
-length of 0. master_key() asserted length > 0 and raised
-OpenSSL.SSL.Error([]) for TLS 1.3 connections; return None instead,
-matching the existing bytes | None return type.
-
-Fixes https://github.com/pyca/pyopenssl/issues/1544
-
-Upstream-Status: Submitted [https://github.com/pyca/pyopenssl/pull/1545]
-
-Note: Exclude ChangeLog change for backport
-
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- src/OpenSSL/SSL.py | 7 +++++--
- tests/test_ssl.py  | 8 +++++++-
- 2 files changed, 12 insertions(+), 3 deletions(-)
-
-diff --git a/src/OpenSSL/SSL.py b/src/OpenSSL/SSL.py
-index b7d5887..15ac4ab 100644
---- a/src/OpenSSL/SSL.py
-+++ b/src/OpenSSL/SSL.py
-@@ -2803,14 +2803,17 @@ class Connection:
-         """
-         Retrieve the value of the master key for this session.
- 
--        :return: A string representing the state
-+        :return: The master key, or :obj:`None` if there is no session or the
-+            connection uses TLS 1.3, which has no master secret.
-         """
-         session = _lib.SSL_get_session(self._ssl)
-         if session == _ffi.NULL:
-             return None
- 
-         length = _lib.SSL_SESSION_get_master_key(session, _ffi.NULL, 0)
--        _openssl_assert(length > 0)
-+        # TLS 1.3 has no master secret, so the length is 0.
-+        if length == 0:
-+            return None
-         outp = _no_zero_allocator("unsigned char[]", length)
-         _lib.SSL_SESSION_get_master_key(session, outp, length)
-         return _ffi.buffer(outp, length)[:]
-diff --git a/tests/test_ssl.py b/tests/test_ssl.py
-index a551fc7..085ab35 100644
---- a/tests/test_ssl.py
-+++ b/tests/test_ssl.py
-@@ -4259,8 +4259,13 @@ class TestMemoryBIO:
-         # speaking any more.
-         assert interact_in_memory(client_conn, server_conn) is None
- 
--        # Now that the handshake is done, there should be a key and nonces.
--        assert server_conn.master_key() is not None
-+        # Now that the handshake is done, there should be nonces. For TLS <=
-+        # 1.2 there is also a master secret; TLS 1.3 has none, so master_key()
-+        # may be None there (it is with OpenSSL 4.1+) and must not raise.
-+        if server_conn.get_protocol_version() < TLS1_3_VERSION:
-+            assert server_conn.master_key() is not None
-+        else:
-+            server_conn.master_key()
-         assert server_conn.client_random() is not None
-         assert server_conn.server_random() is not None
-         assert server_conn.client_random() == client_conn.client_random()
diff --git a/meta/recipes-devtools/python/python3-pyopenssl_26.4.0.bb b/meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb
similarity index 81%
rename from meta/recipes-devtools/python/python3-pyopenssl_26.4.0.bb
rename to meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb
index 500027fa25..ed3dbf57b3 100644
--- a/meta/recipes-devtools/python/python3-pyopenssl_26.4.0.bb
+++ b/meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb
@@ -5,8 +5,8 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
 DEPENDS += "openssl python3-cryptography"
 
-SRC_URI += "file://0001-Return-None-from-master_key-for-TLS-1.3-connections.patch"
-SRC_URI[sha256sum] = "28dfcce0162b9211413e26dfbfdf1d24317fbeba18fc93c12400a1856b2a0bc7"
+SRC_URI += "${PYPI_SRC_URI}"
+SRC_URI[sha256sum] = "390635a570ced549027a8cad18315b2a08c6c6fa06a71d6ad0cd3bb40bb1fcaa"
 
 inherit pypi setuptools3 ptest-python-pytest
 
-- 
2.47.1


--===============3645592205700246652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2014 targets, 66 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-a6f5d5c3ca0c9a9e0cb1f4b8275d875fc6d3afbd"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:a6f5d5c3ca0c9a9e0cb1f4b8275d875fc6d3afbd"
meta-yocto-bsp       
meta-poky            = "master:6ee74fbbe3a36dabb7f8f85ee10691eaf8aa3252"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 611 Local 580 Mirrors 0 Missed 31 Current 431 (94% match, 97% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 440 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 445 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 447 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 449 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 466 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb:do_package_qa_setscene)
NOTE: Running setscene task 468 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_package_qa_setscene)
NOTE: Running setscene task 475 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_qa_setscene)
NOTE: Running setscene task 480 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_create_spdx_setscene)
NOTE: Running setscene task 489 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 502 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 503 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 506 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 507 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_qa_setscene)
NOTE: Running setscene task 515 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb:do_populate_lic_setscene)
NOTE: Running setscene task 516 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 517 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_ipk_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_package_qa_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_package_write_deb_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_populate_lic_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 518 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: Running setscene task 521 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_package_qa_setscene)
NOTE: Running setscene task 524 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 525 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 526 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 529 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb:do_package_write_ipk_setscene)
NOTE: recipe python3-pretend-1.0.9-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: Running setscene task 532 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_package_write_ipk_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 534 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 536 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 543 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 545 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_packagedata_setscene)
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_populate_lic_setscene: Succeeded
NOTE: Running setscene task 554 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_package_write_deb_setscene)
NOTE: recipe python3-3.15.2-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 556 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-psutil_7.2.2.bb:do_packagedata_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_deb_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-psutil-7.2.2-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-hypothesis-6.170.12-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 557 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 561 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest-subtests_0.15.0.bb:do_packagedata_setscene)
NOTE: recipe python3-pretend-1.0.9-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 562 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 564 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iso8601_2.1.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 566 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 568 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-bcrypt_5.0.0.bb:do_packagedata_setscene)
NOTE: recipe python3-pretend-1.0.9-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 571 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cffi_2.1.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 573 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: recipe python3-3.15.2-r0: task do_package_write_deb_setscene: Succeeded
NOTE: Running setscene task 576 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 582 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.0.bb:do_create_spdx_setscene)
NOTE: recipe python3-pytest-9.2.0-r0: task do_package_write_deb_setscene: Succeeded
NOTE: Running setscene task 585 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.2-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 588 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_packagedata_setscene)
NOTE: recipe python3-psutil-7.2.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 590 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pygments_2.21.0.bb:do_packagedata_setscene)
NOTE: recipe python3-pytest-9.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-pytest-subtests-0.15.0-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-hypothesis-6.170.12-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 592 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-colorama_0.4.6.bb:do_packagedata_setscene)
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-iso8601-2.1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-cffi-2.1.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libstd-rs-1.100.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-bcrypt-5.0.0-r0: task do_packagedata_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 593 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-iniconfig_2.3.1.bb:do_packagedata_setscene)
NOTE: recipe python3-packaging-26.4-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-pygments-2.21.0-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 594 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pluggy_1.7.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 597 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-colorama-0.4.6-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-pytest-subtests-0.15.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 598 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_spdx_setscene)
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 604 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 605 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 606 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_packagedata_setscene)
NOTE: recipe python3-iso8601-2.1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 607 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_spdx_setscene)
NOTE: recipe libstd-rs-1.100.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 611 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: recipe python3-cffi-2.1.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 613 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-pretend-1.0.9-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 619 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_create_spdx_setscene)
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/python3-bcrypt/5.0.0/temp/log.do_packagedata_setscene.1115803
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-bcrypt_5.0.0.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Running setscene task 622 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-packaging-26.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 623 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb:do_recipe_qa_setscene)
NOTE: recipe python3-pygments-2.21.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 624 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-colorama-0.4.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 625 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-bcrypt_5.0.0.bb:do_package_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libstd-rs-1.100.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcxx-23.1.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-pytest-9.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe python3-iniconfig-2.3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-pluggy-1.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-pytest-9.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libstd-rs-1.100.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libcxx-23.1.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 626 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 627 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 630 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 631 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 632 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pycparser_3.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 633 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 634 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 637 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 638 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 639 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 642 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 643 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 648 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pretend_1.0.9.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 650 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-locales_git.bb:do_packagedata_setscene)
NOTE: Running setscene task 651 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcxx-23.1.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-pycparser-3.12-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-pretend-1.0.9-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 652 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe libcxx-23.1.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-pretend-1.0.9-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 654 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/unzip/unzip_6.0.bb:do_packagedata_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 656 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 657 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 659 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 660 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_packagedata_setscene)
NOTE: Running setscene task 661 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: recipe python3-pycparser-3.12-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 662 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 663 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 665 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 666 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_packagedata_setscene)
NOTE: Running setscene task 667 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe unzip-1_6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 668 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_create_spdx_setscene)
NOTE: Running setscene task 669 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 683 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 698 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 705 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_packagedata_setscene)
NOTE: recipe unzip-1_6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 708 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 709 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 715 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 717 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: Running setscene task 727 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe compiler-rt-23.1.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe compiler-rt-23.1.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 733 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 738 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_packagedata_setscene)
NOTE: recipe python3-pytest-9.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 745 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 746 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 747 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 748 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 749 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 750 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 751 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe python3-bcrypt-5.0.0-r0: task do_package_setscene: Started
NOTE: Running setscene task 752 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 753 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 754 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 755 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe compiler-rt-23.1.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 758 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe compiler-rt-23.1.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 759 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 762 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 764 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 766 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 776 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 780 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_packagedata_setscene)
NOTE: Running setscene task 782 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_packagedata_setscene)
NOTE: Running setscene task 785 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_packagedata_setscene)
NOTE: Running setscene task 786 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 787 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_packagedata_setscene)
NOTE: Running setscene task 788 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_packagedata_setscene)
NOTE: Running setscene task 789 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-legacy-error.bb:do_packagedata_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 794 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Started
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Started
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-bcrypt-5.0.0-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 795 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 796 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 798 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-bcrypt_5.0.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 799 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 800 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_packagedata_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 804 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 805 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 815 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_packagedata_setscene)
NOTE: Running setscene task 817 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/curl/curl_8.23.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 823 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_packagedata_setscene)
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libstd-rs-1.100.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libstd-rs-1.100.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 835 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-bcrypt-5.0.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 837 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Started
NOTE: recipe curl-8.23.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-bcrypt-5.0.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 838 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libstd-rs-1.100.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 840 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running task 993 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_recipe_qa)
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 843 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_packagedata_setscene)
NOTE: recipe curl-8.23.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libcxx-23.1.5-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 847 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpsl/libpsl_0.23.3.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running task 1095 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb:do_recipe_qa)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 851 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 854 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: Running task 1151 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 864 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_packagedata_setscene)
NOTE: recipe python3-cryptography-50.0.2-r0: task do_recipe_qa: Started
NOTE: Running setscene task 866 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 868 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 869 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libcxx-23.1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_recipe_qa: Started
NOTE: Running setscene task 871 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_packagedata_setscene)
NOTE: Running setscene task 873 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 874 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 875 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running setscene task 876 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 877 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libseccomp-2.6.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe compiler-rt-23.1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 878 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 879 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 880 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 881 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe python3-cryptography-50.0.2-r0: task do_recipe_qa: Succeeded
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 882 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libseccomp-2.6.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 883 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 885 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 886 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libstd-rs-1.100.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe compiler-rt-23.1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 887 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 888 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 889 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_populate_sysroot_setscene)
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 891 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 894 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 895 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 897 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_populate_sysroot_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 898 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 899 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 900 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata_setscene)
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 901 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 903 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_populate_sysroot_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe libcxx-23.1.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 904 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 905 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 909 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 916 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: Running setscene task 921 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_recipe_qa_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 922 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 927 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 930 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libidn/libidn2_2.3.8.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 932 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_packagedata_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 933 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libstd-rs-1.100.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 939 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 943 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 947 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 948 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_recipe_qa_setscene)
NOTE: recipe libstd-rs-1.100.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 950 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 954 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 955 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 957 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 959 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 960 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 961 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 963 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 964 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 969 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_recipe_qa_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1299 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_fetch)
NOTE: Running setscene task 971 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libunistring/libunistring_1.5.bb:do_packagedata_setscene)
NOTE: recipe libcxx-23.1.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 973 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_recipe_qa_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 974 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_populate_sysroot_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1346 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb:do_fetch)
NOTE: Running task 1353 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1357 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libcxx-23.1.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe compiler-rt-23.1.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-cryptography-50.0.2-r0: task do_fetch: Started
NOTE: recipe openssl-4.1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_fetch: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1521 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_recipe_qa)
NOTE: Running setscene task 979 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 981 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 982 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: recipe python3-cryptography-50.0.2-r0: task do_fetch: Succeeded
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_fetch: Succeeded
NOTE: recipe libcxx-23.1.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1550 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_unpack)
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running task 1560 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb:do_unpack)
NOTE: Running task 1578 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1642 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_create_recipe_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_recipe_qa: Started
NOTE: recipe compiler-rt-23.1.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 994 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_unpack: Started
NOTE: recipe python3-cryptography-50.0.2-r0: task do_unpack: Started
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_unpack: Succeeded
NOTE: Running task 1802 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb:do_patch)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: Running task 1809 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1007 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: recipe python3-cryptography-50.0.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe compiler-rt-23.1.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1009 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1010 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe compiler-rt-23.1.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_patch: Started
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_recipe_qa: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: Running task 1812 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: Running task 1813 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_patch: Succeeded
NOTE: Running task 1819 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 1820 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb:do_check_backend)
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_fetch: Started
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_fetch: Succeeded
NOTE: Running task 1822 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_unpack)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: Running setscene task 1012 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_check_backend: Started
NOTE: recipe python3-cryptography-50.0.2-r0: task do_unpack: Succeeded
NOTE: Running task 1823 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: Running task 1824 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_patch)
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_check_backend: Succeeded
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_unpack: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe python3-cryptography-50.0.2-r0: task do_patch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-cryptography-50.0.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running setscene task 1014 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: Running task 1825 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyopenssl_26.5.1.bb:do_create_recipe_spdx)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1015 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1017 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1019 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 1020 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 1021 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-cryptography-50.0.2-r0: task do_patch: Succeeded
NOTE: Running task 1828 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_deploy_source_date_epoch)
NOTE: Running task 1829 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_rust_gen_targets)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1023 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1024 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: recipe python3-cryptography-50.0.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-cryptography-50.0.2-r0: task do_rust_gen_targets: Started
NOTE: recipe python3-pyopenssl-26.5.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1830 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe python3-cryptography-50.0.2-r0: task do_rust_gen_targets: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 1831 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1028 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1029 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1030 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1036 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1038 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1040 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: recipe python3-cryptography-50.0.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1042 of 1042 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_unpack: Succeeded
NOTE: Running task 1869 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_patch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_patch: Started
NOTE: Running task 2079 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2396 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2482 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-bcrypt_5.0.0.bb:do_packagedata)
NOTE: recipe python3-cryptography-50.0.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_patch: Succeeded
NOTE: Running task 2521 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_deploy_source_date_epoch)
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-bcrypt-5.0.0-r0: task do_packagedata: Started
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-bcrypt-5.0.0-r0: task do_packagedata: Succeeded
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2522 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_configure)
NOTE: recipe python3-cryptography-50.0.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2523 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_rust_create_wrappers)
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_configure: Started
NOTE: recipe python3-cryptography-50.0.2-r0: task do_rust_create_wrappers: Started
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_configure: Succeeded
NOTE: recipe python3-cryptography-50.0.2-r0: task do_rust_create_wrappers: Succeeded
NOTE: Running task 2524 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_compile)
NOTE: Running task 2525 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_configure)
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_compile: Started
NOTE: recipe python3-cryptography-50.0.2-r0: task do_configure: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: recipe python3-cryptography-50.0.2-r0: task do_configure: Succeeded
NOTE: Running task 2526 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: Running task 2527 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_configure_ptest_base)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe python3-cryptography-50.0.2-r0: task do_configure_ptest_base: Started
NOTE: recipe python3-cryptography-50.0.2-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2528 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography.bb:do_compile)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: recipe python3-cryptography-50.0.2-r0: task do_compile: Started
NOTE: Setscene tasks completed
NOTE: Running task 2531 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_compile: Succeeded
NOTE: Running task 2541 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_install)
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_install: Started
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_install: Succeeded
NOTE: Running task 2542 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_package)
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_package: Started
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_package: Succeeded
NOTE: Running task 2543 of 2571 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_packagedata)
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_packagedata: Started
NOTE: recipe python3-cryptography-vectors-50.0.2-r0: task do_packagedata: Failed
NOTE: recipe python3-cryptography-50.0.2-r0: task do_compile: Succeeded
NOTE: Tasks Summary: Attempted 2543 tasks of which 2501 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261202060031.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261202060031.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/python3-cryptography-vectors/50.0.2/temp/log.do_packagedata.1123108
Summary: There were 17 ERROR messages, returning a non-zero exit code.
ERROR: python3-bcrypt-5.0.0-r0 do_packagedata_setscene: QA Issue: Package version for package python3-bcrypt-src went backwards which would break package feeds (from 0:5.1.0-r0 to 0:5.0.0-r0) [version-going-backwards]
ERROR: python3-bcrypt-5.0.0-r0 do_packagedata_setscene: QA Issue: Package version for package python3-bcrypt-dbg went backwards which would break package feeds (from 0:5.1.0-r0 to 0:5.0.0-r0) [version-going-backwards]
ERROR: python3-bcrypt-5.0.0-r0 do_packagedata_setscene: QA Issue: Package version for package python3-bcrypt-ptest went backwards which would break package feeds (from 0:5.1.0-r0 to 0:5.0.0-r0) [version-going-backwards]
ERROR: python3-bcrypt-5.0.0-r0 do_packagedata_setscene: QA Issue: Package version for package python3-bcrypt-staticdev went backwards which would break package feeds (from 0:5.1.0-r0 to 0:5.0.0-r0) [version-going-backwards]
ERROR: python3-bcrypt-5.0.0-r0 do_packagedata_setscene: QA Issue: Package version for package python3-bcrypt-dev went backwards which would break package feeds (from 0:5.1.0-r0 to 0:5.0.0-r0) [version-going-backwards]
ERROR: python3-bcrypt-5.0.0-r0 do_packagedata_setscene: QA Issue: Package version for package python3-bcrypt-doc went backwards which would break package feeds (from 0:5.1.0-r0 to 0:5.0.0-r0) [version-going-backwards]
ERROR: python3-bcrypt-5.0.0-r0 do_packagedata_setscene: QA Issue: Package version for package python3-bcrypt-locale went backwards which would break package feeds (from 0:5.1.0-r0 to 0:5.0.0-r0) [version-going-backwards]
ERROR: python3-bcrypt-5.0.0-r0 do_packagedata_setscene: QA Issue: Package version for package python3-bcrypt went backwards which would break package feeds (from 0:5.1.0-r0 to 0:5.0.0-r0) [version-going-backwards]
ERROR: python3-bcrypt-5.0.0-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.
ERROR: python3-cryptography-vectors-50.0.2-r0 do_packagedata: QA Issue: Package version for package python3-cryptography-vectors-src went backwards which would break package feeds (from 0:51.0.0-r0 to 0:50.0.2-r0) [version-going-backwards]
ERROR: python3-cryptography-vectors-50.0.2-r0 do_packagedata: QA Issue: Package version for package python3-cryptography-vectors-dbg went backwards which would break package feeds (from 0:51.0.0-r0 to 0:50.0.2-r0) [version-going-backwards]
ERROR: python3-cryptography-vectors-50.0.2-r0 do_packagedata: QA Issue: Package version for package python3-cryptography-vectors-staticdev went backwards which would break package feeds (from 0:51.0.0-r0 to 0:50.0.2-r0) [version-going-backwards]
ERROR: python3-cryptography-vectors-50.0.2-r0 do_packagedata: QA Issue: Package version for package python3-cryptography-vectors-dev went backwards which would break package feeds (from 0:51.0.0-r0 to 0:50.0.2-r0) [version-going-backwards]
ERROR: python3-cryptography-vectors-50.0.2-r0 do_packagedata: QA Issue: Package version for package python3-cryptography-vectors-doc went backwards which would break package feeds (from 0:51.0.0-r0 to 0:50.0.2-r0) [version-going-backwards]
ERROR: python3-cryptography-vectors-50.0.2-r0 do_packagedata: QA Issue: Package version for package python3-cryptography-vectors-locale went backwards which would break package feeds (from 0:51.0.0-r0 to 0:50.0.2-r0) [version-going-backwards]
ERROR: python3-cryptography-vectors-50.0.2-r0 do_packagedata: QA Issue: Package version for package python3-cryptography-vectors went backwards which would break package feeds (from 0:51.0.0-r0 to 0:50.0.2-r0) [version-going-backwards]
ERROR: python3-cryptography-vectors-50.0.2-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/python3-cryptography-vectors/50.0.2/temp/log.do_packagedata.1123108
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-cryptography-vectors.bb:do_packagedata) failed with exit code '1'

--===============3645592205700246652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pyopenssl-changelog.txt"

26.5.1 (2026-12-02)
-------------------

Backward-incompatible changes:
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Deprecations:
^^^^^^^^^^^^^

Changes:
^^^^^^^^

- Fixed invalid markup in the changelog that prevented 26.5.0 from being
  uploaded to PyPI. There are no other changes from 26.5.0.

26.5.0 (2026-12-02)
-------------------

Backward-incompatible changes:
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

- ``OpenSSL.crypto.X509.set_serial_number()`` now raises ``ValueError`` for a
  negative serial number, which
  `RFC 5280 section 4.1.2.2
  <https://datatracker.ietf.org/doc/html/rfc5280#section-4.1.2.2>`_ does not
  permit.
  Passing one previously crashed the interpreter.
  [`#1534 < >`_]

Deprecations:
^^^^^^^^^^^^^

Changes:
^^^^^^^^

- Fixed a race in which an exception raised by a verify, ALPN selection, OCSP,
  or DTLS cookie callback for one ``Connection`` could be raised on an unrelated
  ``Connection`` created from the same ``Context`` and used concurrently from
  another thread. Exceptions from these callbacks are now tracked per
  ``Connection``. Discovered and reported by SecDim Security Research.
- Fixed exceptions raised by a verify callback registered with
  ``Connection.set_verify`` being swallowed instead of being propagated to the
  caller.
- ``Connection.master_key()`` now returns ``None`` for TLS 1.3 connections,
  which have no master secret, instead of raising ``OpenSSL.SSL.Error``.
- Maximum supported ``cryptography`` version is now 51.x.

--===============3645592205700246652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pyopenssl: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/pyopenssl/pyopenssl-26.4.0.tar.gz file://0001-Return-None-from-master_key-for-TLS-1.3-connections.patch" to "https://files.pythonhosted.org/packages/source/p/pyopenssl/pyopenssl-26.5.1.tar.gz https://files.pythonhosted.org/packages/source/p/pyopenssl/pyopenssl-26.5.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-pyopenssl: PKGV changed from 26.4.0 [default] to 26.5.1 [default]
packages/x86-64-v3-poky-linux/python3-pyopenssl: PV changed from "26.4.0" to "26.5.1"
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-dbg: PKGV changed from 26.4.0 [default] to 26.5.1 [default]
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-dbg: PV changed from "26.4.0" to "26.5.1"
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-dev: PKGV changed from 26.4.0 [default] to 26.5.1 [default]
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-dev: PV changed from "26.4.0" to "26.5.1"
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-doc: PKGV changed from 26.4.0 [default] to 26.5.1 [default]
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-doc: PV changed from "26.4.0" to "26.5.1"
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-locale: PKGV changed from 26.4.0 [default] to 26.5.1 [default]
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-locale: PV changed from "26.4.0" to "26.5.1"
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-ptest: PKGSIZE changed from 314542 to 318023 (+1%)
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-ptest: PKGV changed from 26.4.0 [default] to 26.5.1 [default]
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-ptest: PV changed from "26.4.0" to "26.5.1"
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-src: PKGV changed from 26.4.0 [default] to 26.5.1 [default]
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-src: PV changed from "26.4.0" to "26.5.1"
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-staticdev: PKGV changed from 26.4.0 [default] to 26.5.1 [default]
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-staticdev: PV changed from "26.4.0" to "26.5.1"
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-tests: PKGV changed from 26.4.0 [default] to 26.5.1 [default]
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl-tests: PV changed from "26.4.0" to "26.5.1"
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl: PKGSIZE changed from 497751 to 498354 (+0%)
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pyopenssl-26.4.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/pyopenssl-26.5.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/pyopenssl-26.4.0.dist-info -> /usr/lib/python3.15/site-packages/pyopenssl-26.5.1.dist-info
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl: PKGV changed from 26.4.0 [default] to 26.5.1 [default]
packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl: PV changed from "26.4.0" to "26.5.1"
Changes to packages/x86-64-v3-poky-linux/python3-pyopenssl (sysroot):
  /usr/lib/python3.15/site-packages/pyopenssl-26.4.0.dist-info moved to /usr/lib/python3.15/site-packages/pyopenssl-26.5.1.dist-info

--===============3645592205700246652==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pyopenssl-upgrade-26.4.0-26.5.1.patch"

RnJvbSA1MTc0M2FlMjI3YzYxZWVkNTQ3YmVlYmUyNjQzZmQwMmRjYTNlODBjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAwNjowMToxMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtcHlvcGVuc3NsOiB1cGdyYWRlIDI2LjQuMCAtPiAyNi41LjEKCjI2LjUuMSAoMjAyNi0x
Mi0wMikKLS0tLS0tLS0tLS0tLS0tLS0tLQoKQmFja3dhcmQtaW5jb21wYXRpYmxlIGNoYW5nZXM6
Cl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXgoKRGVwcmVjYXRpb25zOgpeXl5eXl5eXl5e
Xl5eCgpDaGFuZ2VzOgpeXl5eXl5eXgoKLSBGaXhlZCBpbnZhbGlkIG1hcmt1cCBpbiB0aGUgY2hh
bmdlbG9nIHRoYXQgcHJldmVudGVkIDI2LjUuMCBmcm9tIGJlaW5nCiAgdXBsb2FkZWQgdG8gUHlQ
SS4gVGhlcmUgYXJlIG5vIG90aGVyIGNoYW5nZXMgZnJvbSAyNi41LjAuCgoyNi41LjAgKDIwMjYt
MTItMDIpCi0tLS0tLS0tLS0tLS0tLS0tLS0KCkJhY2t3YXJkLWluY29tcGF0aWJsZSBjaGFuZ2Vz
OgpeXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl4KCi0gYGBPcGVuU1NMLmNyeXB0by5YNTA5
LnNldF9zZXJpYWxfbnVtYmVyKClgYCBub3cgcmFpc2VzIGBgVmFsdWVFcnJvcmBgIGZvciBhCiAg
bmVnYXRpdmUgc2VyaWFsIG51bWJlciwgd2hpY2gKICBgUkZDIDUyODAgc2VjdGlvbiA0LjEuMi4y
CiAgPGh0dHBzOi8vZGF0YXRyYWNrZXIuaWV0Zi5vcmcvZG9jL2h0bWwvcmZjNTI4MCNzZWN0aW9u
LTQuMS4yLjI+YF8gZG9lcyBub3QKICBwZXJtaXQuCiAgUGFzc2luZyBvbmUgcHJldmlvdXNseSBj
cmFzaGVkIHRoZSBpbnRlcnByZXRlci4KICBbYCMxNTM0IDwgPmBfXQoKRGVwcmVjYXRpb25zOgpe
Xl5eXl5eXl5eXl5eCgpDaGFuZ2VzOgpeXl5eXl5eXgoKLSBGaXhlZCBhIHJhY2UgaW4gd2hpY2gg
YW4gZXhjZXB0aW9uIHJhaXNlZCBieSBhIHZlcmlmeSwgQUxQTiBzZWxlY3Rpb24sIE9DU1AsCiAg
b3IgRFRMUyBjb29raWUgY2FsbGJhY2sgZm9yIG9uZSBgYENvbm5lY3Rpb25gYCBjb3VsZCBiZSBy
YWlzZWQgb24gYW4gdW5yZWxhdGVkCiAgYGBDb25uZWN0aW9uYGAgY3JlYXRlZCBmcm9tIHRoZSBz
YW1lIGBgQ29udGV4dGBgIGFuZCB1c2VkIGNvbmN1cnJlbnRseSBmcm9tCiAgYW5vdGhlciB0aHJl
YWQuIEV4Y2VwdGlvbnMgZnJvbSB0aGVzZSBjYWxsYmFja3MgYXJlIG5vdyB0cmFja2VkIHBlcgog
IGBgQ29ubmVjdGlvbmBgLiBEaXNjb3ZlcmVkIGFuZCByZXBvcnRlZCBieSBTZWNEaW0gU2VjdXJp
dHkgUmVzZWFyY2guCi0gRml4ZWQgZXhjZXB0aW9ucyByYWlzZWQgYnkgYSB2ZXJpZnkgY2FsbGJh
Y2sgcmVnaXN0ZXJlZCB3aXRoCiAgYGBDb25uZWN0aW9uLnNldF92ZXJpZnlgYCBiZWluZyBzd2Fs
bG93ZWQgaW5zdGVhZCBvZiBiZWluZyBwcm9wYWdhdGVkIHRvIHRoZQogIGNhbGxlci4KLSBgYENv
bm5lY3Rpb24ubWFzdGVyX2tleSgpYGAgbm93IHJldHVybnMgYGBOb25lYGAgZm9yIFRMUyAxLjMg
Y29ubmVjdGlvbnMsCiAgd2hpY2ggaGF2ZSBubyBtYXN0ZXIgc2VjcmV0LCBpbnN0ZWFkIG9mIHJh
aXNpbmcgYGBPcGVuU1NMLlNTTC5FcnJvcmBgLgotIE1heGltdW0gc3VwcG9ydGVkIGBgY3J5cHRv
Z3JhcGh5YGAgdmVyc2lvbiBpcyBub3cgNTEueC4KLS0tCiAuLi5tLW1hc3Rlcl9rZXktZm9yLVRM
Uy0xLjMtY29ubmVjdGlvbnMucGF0Y2ggfCA2NiAtLS0tLS0tLS0tLS0tLS0tLS0tCiAuLi5fMjYu
NC4wLmJiID0+IHB5dGhvbjMtcHlvcGVuc3NsXzI2LjUuMS5iYn0gfCAgNCArLQogMiBmaWxlcyBj
aGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDY4IGRlbGV0aW9ucygtKQogZGVsZXRlIG1vZGUgMTAw
NjQ0IG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weW9wZW5zc2wvMDAwMS1S
ZXR1cm4tTm9uZS1mcm9tLW1hc3Rlcl9rZXktZm9yLVRMUy0xLjMtY29ubmVjdGlvbnMucGF0Y2gK
IHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLXB5b3BlbnNzbF8y
Ni40LjAuYmIgPT4gcHl0aG9uMy1weW9wZW5zc2xfMjYuNS4xLmJifSAoODElKQoKZGlmZiAtLWdp
dCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weW9wZW5zc2wvMDAwMS1S
ZXR1cm4tTm9uZS1mcm9tLW1hc3Rlcl9rZXktZm9yLVRMUy0xLjMtY29ubmVjdGlvbnMucGF0Y2gg
Yi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHlvcGVuc3NsLzAwMDEtUmV0
dXJuLU5vbmUtZnJvbS1tYXN0ZXJfa2V5LWZvci1UTFMtMS4zLWNvbm5lY3Rpb25zLnBhdGNoCmRl
bGV0ZWQgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwOTQyY2JkYzU2Li4wMDAwMDAwMDAwCi0tLSBh
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weW9wZW5zc2wvMDAwMS1SZXR1
cm4tTm9uZS1mcm9tLW1hc3Rlcl9rZXktZm9yLVRMUy0xLjMtY29ubmVjdGlvbnMucGF0Y2gKKysr
IC9kZXYvbnVsbApAQCAtMSw2NiArMCwwIEBACi1Gcm9tIGEwZDdjMDIwNDdhOTkxYWQyYmQzMjYy
MWFjNWYxYjU3MDYyZGMyOTYgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCi1Gcm9tOiBKYWlwYXVs
IENoZWVybmFtIDxqYWlwYXVsLmNoZWVybmFtQGVzdC50ZWNoPgotRGF0ZTogVGh1LCAyOSBPY3Qg
MjAyNiAwNzo0NDoxNSArMDAwMAotU3ViamVjdDogW1BBVENIXSBSZXR1cm4gTm9uZSBmcm9tIG1h
c3Rlcl9rZXkoKSBmb3IgVExTIDEuMyBjb25uZWN0aW9ucwotCi1UTFMgMS4zIGhhcyBubyBtYXN0
ZXIgc2VjcmV0LCBzbyBTU0xfU0VTU0lPTl9nZXRfbWFzdGVyX2tleSgpIHJlcG9ydHMgYQotbGVu
Z3RoIG9mIDAuIG1hc3Rlcl9rZXkoKSBhc3NlcnRlZCBsZW5ndGggPiAwIGFuZCByYWlzZWQKLU9w
ZW5TU0wuU1NMLkVycm9yKFtdKSBmb3IgVExTIDEuMyBjb25uZWN0aW9uczsgcmV0dXJuIE5vbmUg
aW5zdGVhZCwKLW1hdGNoaW5nIHRoZSBleGlzdGluZyBieXRlcyB8IE5vbmUgcmV0dXJuIHR5cGUu
Ci0KLUZpeGVzIGh0dHBzOi8vZ2l0aHViLmNvbS9weWNhL3B5b3BlbnNzbC9pc3N1ZXMvMTU0NAot
Ci1VcHN0cmVhbS1TdGF0dXM6IFN1Ym1pdHRlZCBbaHR0cHM6Ly9naXRodWIuY29tL3B5Y2EvcHlv
cGVuc3NsL3B1bGwvMTU0NV0KLQotTm90ZTogRXhjbHVkZSBDaGFuZ2VMb2cgY2hhbmdlIGZvciBi
YWNrcG9ydAotCi1TaWduZWQtb2ZmLWJ5OiBKYWlwYXVsIENoZWVybmFtIDxqYWlwYXVsLmNoZWVy
bmFtQGVzdC50ZWNoPgotLS0tCi0gc3JjL09wZW5TU0wvU1NMLnB5IHwgNyArKysrKy0tCi0gdGVz
dHMvdGVzdF9zc2wucHkgIHwgOCArKysrKysrLQotIDIgZmlsZXMgY2hhbmdlZCwgMTIgaW5zZXJ0
aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKLQotZGlmZiAtLWdpdCBhL3NyYy9PcGVuU1NML1NTTC5w
eSBiL3NyYy9PcGVuU1NML1NTTC5weQotaW5kZXggYjdkNTg4Ny4uMTVhYzRhYiAxMDA2NDQKLS0t
LSBhL3NyYy9PcGVuU1NML1NTTC5weQotKysrIGIvc3JjL09wZW5TU0wvU1NMLnB5Ci1AQCAtMjgw
MywxNCArMjgwMywxNyBAQCBjbGFzcyBDb25uZWN0aW9uOgotICAgICAgICAgIiIiCi0gICAgICAg
ICBSZXRyaWV2ZSB0aGUgdmFsdWUgb2YgdGhlIG1hc3RlciBrZXkgZm9yIHRoaXMgc2Vzc2lvbi4K
LSAKLS0gICAgICAgIDpyZXR1cm46IEEgc3RyaW5nIHJlcHJlc2VudGluZyB0aGUgc3RhdGUKLSsg
ICAgICAgIDpyZXR1cm46IFRoZSBtYXN0ZXIga2V5LCBvciA6b2JqOmBOb25lYCBpZiB0aGVyZSBp
cyBubyBzZXNzaW9uIG9yIHRoZQotKyAgICAgICAgICAgIGNvbm5lY3Rpb24gdXNlcyBUTFMgMS4z
LCB3aGljaCBoYXMgbm8gbWFzdGVyIHNlY3JldC4KLSAgICAgICAgICIiIgotICAgICAgICAgc2Vz
c2lvbiA9IF9saWIuU1NMX2dldF9zZXNzaW9uKHNlbGYuX3NzbCkKLSAgICAgICAgIGlmIHNlc3Np
b24gPT0gX2ZmaS5OVUxMOgotICAgICAgICAgICAgIHJldHVybiBOb25lCi0gCi0gICAgICAgICBs
ZW5ndGggPSBfbGliLlNTTF9TRVNTSU9OX2dldF9tYXN0ZXJfa2V5KHNlc3Npb24sIF9mZmkuTlVM
TCwgMCkKLS0gICAgICAgIF9vcGVuc3NsX2Fzc2VydChsZW5ndGggPiAwKQotKyAgICAgICAgIyBU
TFMgMS4zIGhhcyBubyBtYXN0ZXIgc2VjcmV0LCBzbyB0aGUgbGVuZ3RoIGlzIDAuCi0rICAgICAg
ICBpZiBsZW5ndGggPT0gMDoKLSsgICAgICAgICAgICByZXR1cm4gTm9uZQotICAgICAgICAgb3V0
cCA9IF9ub196ZXJvX2FsbG9jYXRvcigidW5zaWduZWQgY2hhcltdIiwgbGVuZ3RoKQotICAgICAg
ICAgX2xpYi5TU0xfU0VTU0lPTl9nZXRfbWFzdGVyX2tleShzZXNzaW9uLCBvdXRwLCBsZW5ndGgp
Ci0gICAgICAgICByZXR1cm4gX2ZmaS5idWZmZXIob3V0cCwgbGVuZ3RoKVs6XQotZGlmZiAtLWdp
dCBhL3Rlc3RzL3Rlc3Rfc3NsLnB5IGIvdGVzdHMvdGVzdF9zc2wucHkKLWluZGV4IGE1NTFmYzcu
LjA4NWFiMzUgMTAwNjQ0Ci0tLS0gYS90ZXN0cy90ZXN0X3NzbC5weQotKysrIGIvdGVzdHMvdGVz
dF9zc2wucHkKLUBAIC00MjU5LDggKzQyNTksMTMgQEAgY2xhc3MgVGVzdE1lbW9yeUJJTzoKLSAg
ICAgICAgICMgc3BlYWtpbmcgYW55IG1vcmUuCi0gICAgICAgICBhc3NlcnQgaW50ZXJhY3RfaW5f
bWVtb3J5KGNsaWVudF9jb25uLCBzZXJ2ZXJfY29ubikgaXMgTm9uZQotIAotLSAgICAgICAgIyBO
b3cgdGhhdCB0aGUgaGFuZHNoYWtlIGlzIGRvbmUsIHRoZXJlIHNob3VsZCBiZSBhIGtleSBhbmQg
bm9uY2VzLgotLSAgICAgICAgYXNzZXJ0IHNlcnZlcl9jb25uLm1hc3Rlcl9rZXkoKSBpcyBub3Qg
Tm9uZQotKyAgICAgICAgIyBOb3cgdGhhdCB0aGUgaGFuZHNoYWtlIGlzIGRvbmUsIHRoZXJlIHNo
b3VsZCBiZSBub25jZXMuIEZvciBUTFMgPD0KLSsgICAgICAgICMgMS4yIHRoZXJlIGlzIGFsc28g
YSBtYXN0ZXIgc2VjcmV0OyBUTFMgMS4zIGhhcyBub25lLCBzbyBtYXN0ZXJfa2V5KCkKLSsgICAg
ICAgICMgbWF5IGJlIE5vbmUgdGhlcmUgKGl0IGlzIHdpdGggT3BlblNTTCA0LjErKSBhbmQgbXVz
dCBub3QgcmFpc2UuCi0rICAgICAgICBpZiBzZXJ2ZXJfY29ubi5nZXRfcHJvdG9jb2xfdmVyc2lv
bigpIDwgVExTMV8zX1ZFUlNJT046Ci0rICAgICAgICAgICAgYXNzZXJ0IHNlcnZlcl9jb25uLm1h
c3Rlcl9rZXkoKSBpcyBub3QgTm9uZQotKyAgICAgICAgZWxzZToKLSsgICAgICAgICAgICBzZXJ2
ZXJfY29ubi5tYXN0ZXJfa2V5KCkKLSAgICAgICAgIGFzc2VydCBzZXJ2ZXJfY29ubi5jbGllbnRf
cmFuZG9tKCkgaXMgbm90IE5vbmUKLSAgICAgICAgIGFzc2VydCBzZXJ2ZXJfY29ubi5zZXJ2ZXJf
cmFuZG9tKCkgaXMgbm90IE5vbmUKLSAgICAgICAgIGFzc2VydCBzZXJ2ZXJfY29ubi5jbGllbnRf
cmFuZG9tKCkgPT0gY2xpZW50X2Nvbm4uY2xpZW50X3JhbmRvbSgpCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHlvcGVuc3NsXzI2LjQuMC5iYiBiL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1weW9wZW5zc2xfMjYuNS4xLmJiCnNp
bWlsYXJpdHkgaW5kZXggODElCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRo
b24vcHl0aG9uMy1weW9wZW5zc2xfMjYuNC4wLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2
dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHlvcGVuc3NsXzI2LjUuMS5iYgppbmRleCA1MDAwMjdmYTI1
Li5lZDNkYmY1N2IzIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMtcHlvcGVuc3NsXzI2LjQuMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0
aG9uL3B5dGhvbjMtcHlvcGVuc3NsXzI2LjUuMS5iYgpAQCAtNSw4ICs1LDggQEAgTElDX0ZJTEVT
X0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9M2I4M2VmOTYzODdmMTQ2NTVmYzg1NGRkYzNj
NmJkNTciCiAKIERFUEVORFMgKz0gIm9wZW5zc2wgcHl0aG9uMy1jcnlwdG9ncmFwaHkiCiAKLVNS
Q19VUkkgKz0gImZpbGU6Ly8wMDAxLVJldHVybi1Ob25lLWZyb20tbWFzdGVyX2tleS1mb3ItVExT
LTEuMy1jb25uZWN0aW9ucy5wYXRjaCIKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICIyOGRmY2NlMDE2
MmI5MjExNDEzZTI2ZGZiZmRmMWQyNDMxN2ZiZWJhMThmYzkzYzEyNDAwYTE4NTZiMmEwYmM3Igor
U1JDX1VSSSArPSAiJHtQWVBJX1NSQ19VUkl9IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjM5MDYz
NWE1NzBjZWQ1NDkwMjdhOGNhZDE4MzE1YjJhMDhjNmM2ZmEwNmE3MWQ2YWQwY2QzYmI0MGJiMWZj
YWEiCiAKIGluaGVyaXQgcHlwaSBzZXR1cHRvb2xzMyBwdGVzdC1weXRob24tcHl0ZXN0CiAKLS0g
CjIuNDcuMQoK

--===============3645592205700246652==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pyopenssl/python3-pyopenssl: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pyopenssl-26.4.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/pyopenssl-26.5.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/pyopenssl-26.4.0.dist-info -> /usr/lib/python3.15/site-packages/pyopenssl-26.5.1.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-pyopenssl (sysroot):
  /usr/lib/python3.15/site-packages/pyopenssl-26.4.0.dist-info moved to /usr/lib/python3.15/site-packages/pyopenssl-26.5.1.dist-info

--===============3645592205700246652==--

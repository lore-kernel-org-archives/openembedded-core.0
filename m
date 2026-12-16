Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5349.1797404081592897863
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ciQPYMLt;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=lDgrFaE+;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a27da1b9ef-41d98d0e-7691-4bb0-bbd4-e5191f016f4e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404080;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=xk2hJmEt2vd8kj/rqV51vX+q02e3KKYTsK6mpWr4vvg=;
	b=ciQPYMLt/rdQ+XP/jL9VnDf2nSAFyj5ToKUlvJWLpoZV/fyaGpt+ViR43lkH9nQr
	Yfc37hGg8S5scRAqV3lsxBbuli6RHfZnDZ1bwnYqZ3taFIisIXzqDGzYGEfwQdnyBcO
	SwZ3mLJK10lZmXeULF/UuelN2yPVaCLEsUSKiLsg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404080;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=xk2hJmEt2vd8kj/rqV51vX+q02e3KKYTsK6mpWr4vvg=;
	b=lDgrFaE+1WENtYFVJr0hetpZkKn4ai+AumqzxiJIX3/jIl8udc1yZblFtRQGChfs
	Dvln1jk+ItzzuJCNgH8uB5xsuLNd8ZF141dCf1bHgrQK+uwgtxO7+8MCkwCMBPN/Vpb
	VsiPN4RqnQow1K1MGwADM5aBHdh0IC1JqPPg58Kk=
Content-Type: multipart/mixed; boundary="===============6578386367695128982=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-urllib3: upgrading to 2.8.1 SUCCEEDED
Message-ID: <010101a27da1b9ef-41d98d0e-7691-4bb0-bbd4-e5191f016f4e-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:40 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253044

--===============6578386367695128982==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-urllib3* to *2.8.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-urllib3-upgrade-2.8.0-2.8.1.patch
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
From 2f95670fdeadca94ed462e20c8e90a552d8e19dd Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 05:38:20 +0000
Subject: [PATCH] python3-urllib3: upgrade 2.8.0 -> 2.8.1

2.8.1 (2026-12-15)
==================

Security
--------

Fixed the following security issues:

- Sensitive proxy headers disclosed through tunnels in low-level redirects.
  (High severity,
  `GHSA-rhw4-jf8v-p749
  <https://github.com/urllib3/urllib3/security/advisories/GHSA-
  rhw4-jf8v-p749>`__,
  CVE-2026-141412)
- Multi-member gzip streaming can repeat data and exhaust memory.
  (High severity,
  `GHSA-8qhf-47q9-4g2j
  <https://github.com/urllib3/urllib3/security/advisories/GHSA-8qhf-47q9-
  4g2j>`__,
  CVE-2026-141413)
- Denial of service when reading chunked responses with negative chunk sizes.
  (High severity,
  `GHSA-3964-798m-7ccq
  <https://github.com/urllib3/urllib3/security/advisories/GHSA-3964-798m-
  7ccq>`__,
  CVE-2026-141414)
- Chunked Brotli streaming with brotlicffi can enter an infinite loop.
  (Medium severity,
  `GHSA-c576-wqhc-7pm8
  <https://github.com/urllib3/urllib3/security/advisories/GHSA-c576-wqhc-
  7pm8>`__,
  CVE-2026-141415)

.. attention::

    We have moved private vulnerability reporting from Tidelift to
    `GitHub Security Advisories
    <https://github.com/urllib3/urllib3/security/advisories>`__.

Bugfixes
--------

- Tightened numeric validation of response framing fields. ``Content-Length``
  values such as ``1_000`` are now ignored when tracking response length, and
  chunk sizes such as ``0x5`` are now rejected when streaming chunked
  responses.
  (`#5083 < >`__)
- Fixed ``PoolManager.urlopen()`` using the proxy's origin to decide when to
  apply ``remove_headers_on_redirect``. The ``Host`` header is now updated on
  cross-origin redirects.
  (`#5126 < >`__)
- Fixed response header values keeping a raw CR or LF when a server uses
  bare-LF line endings. Such a line break is not an obsolete line fold, so each
  CR, LF or NUL left in a value is now replaced with a space and leading and
  trailing whitespace is trimmed, as required by RFC 9110.
  (`#5177 < >`__)
- Fixed concurrent HTTP/2 probes leaving waiting connection threads blocked
  after the probe result was cached.
  (`#5206 < >`__)
- Fixed a regression where unbracketed scoped IPv6 addresses passed to
  ``HTTPConnectionPool`` or ``HTTPSConnectionPool`` were rejected or
  incorrectly normalized. Preserved the case of IPv6 zone identifiers so
  distinct interface names use distinct connection pools and are compared as
  different hosts. Fixed a regression where repeated normalization of IPv6 zone
  identifiers in ``ProxyManager`` caused the forwarded request target to
  disagree with the ``Host`` header. Fixed repeated normalization of IPv6 zone
  identifiers when retrying requests after connection errors or retryable
  responses.
  (`#5260 < >`__)
- Prevented a suppressed ``GzipDecoder`` decompression error caused by invalid
  trailing data from resurfacing during ``flush()`` on newer Python versions.
  (`#5268 < >`__)
- Fixed ``SSLTransport.recv()`` and ``SSLTransport.read()`` returning the
  integer ``0`` instead of an empty ``bytes`` object when a TLS-in-TLS
  connection was closed without a ``close_notify`` alert and
  ``suppress_ragged_eofs`` was enabled.
  (`#5279 < >`__)
- Fixed an ``OverflowError`` in retry backoff after many consecutive failures,
  including when exponential backoff was disabled.
  (`#5305 < >`__)
- Fixed ``Retry.parse_retry_after()`` raising ``ValueError`` or
  ``OverflowError`` for a ``Retry-After`` date outside the supported range. It
  now raises ``InvalidHeader`` like other invalid values.
  (`#5310 < >`__)
- Fixed ``HTTPResponse.read(amt)`` and ``HTTPResponse.stream(amt)`` not
  flushing the decoder at EOF, which truncated raw deflate bodies and let a
  truncated zstd body end without ``DecodeError``.
  (`#5316 < >`__)
- Fixed ``PoolManager`` to honor the ``Retry-After`` header on redirects,
  matching ``HTTPConnectionPool``. Previously the header was ignored when
  ``PoolManager`` followed a redirect.
  (`#5330 < >`__)
- Fixed rejected decoding-mode switches in ``HTTPResponse.read()`` consuming or
  returning response data before raising ``RuntimeError``.
  (`#5344 < >`__)
- Fixed ``PoolManager`` replacing its cached pool key with the key of each new
  request to the same host.
  (`#5346 < >`__)

Performance
-----------

- Improved performance of single-value header handling in
  ``HTTPConnection.putheader()``.
  (`#5287 < >`__)
- Improved performance of the common single-output gzip decompression path.
  (`#5304 < >`__)
- Improved performance of ``parse_url()`` for URLs with an ASCII host and no
  dot segments in the path.
  (`#5314 < >`__)

Documentation
-------------

- Added guidance on streaming file uploads and tuning ``blocksize`` for upload
  performance.
  (`#5269 < >`__)
- Documented best practices for configuring ``Retry.backoff_factor`` and
  ``backoff_jitter`` in production environments.
  (`#3677 < >`__)
- Corrected the custom JSON request example to set the ``Content-Type`` header.
  (`#5331 < >`__)

Tests
-----

- Enabled parallel execution of the test suite w

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 .../{python3-urllib3_2.8.0.bb => python3-urllib3_2.8.1.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-urllib3_2.8.0.bb => python3-urllib3_2.8.1.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-urllib3_2.8.0.bb b/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-urllib3_2.8.0.bb
rename to meta/recipes-devtools/python/python3-urllib3_2.8.1.bb
index 4aafe2d63d..8e5a5cd095 100644
--- a/meta/recipes-devtools/python/python3-urllib3_2.8.0.bb
+++ b/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/urllib3/urllib3"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=52d273a3054ced561275d4d15260ecda"
 
-SRC_URI[sha256sum] = "63bf2ead4c879426ebf22ef2a781eeb4aa3b4ae798a0435506f8687fd5bb9b63"
+SRC_URI[sha256sum] = "e7d3300530d62cdca7358781619e2d9ec169098e948ec0a2c5bef45b652f6b95"
 
 inherit pypi python_hatchling
 
-- 
2.47.1


--===============6578386367695128982==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-urllib3: PKGV changed from 2.8.0 [default] to 2.8.1 [default]
packages/x86-64-v3-poky-linux/python3-urllib3: PV changed from "2.8.0" to "2.8.1"
packages/x86-64-v3-poky-linux/python3-urllib3: SRC_URI changed from "https://files.pythonhosted.org/packages/source/u/urllib3/urllib3-2.8.0.tar.gz" to "https://files.pythonhosted.org/packages/source/u/urllib3/urllib3-2.8.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-dbg: PKGV changed from 2.8.0 [default] to 2.8.1 [default]
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-dbg: PV changed from "2.8.0" to "2.8.1"
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-dev: PKGV changed from 2.8.0 [default] to 2.8.1 [default]
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-dev: PV changed from "2.8.0" to "2.8.1"
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-doc: PKGV changed from 2.8.0 [default] to 2.8.1 [default]
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-doc: PV changed from "2.8.0" to "2.8.1"
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-locale: PKGV changed from 2.8.0 [default] to 2.8.1 [default]
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-locale: PV changed from "2.8.0" to "2.8.1"
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-src: PKGV changed from 2.8.0 [default] to 2.8.1 [default]
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-src: PV changed from "2.8.0" to "2.8.1"
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-staticdev: PKGV changed from 2.8.0 [default] to 2.8.1 [default]
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3-staticdev: PV changed from "2.8.0" to "2.8.1"
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3: PKGV changed from 2.8.0 [default] to 2.8.1 [default]
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3: PKGSIZE changed from 993163 to 1004191 (+1%)
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3: PV changed from "2.8.0" to "2.8.1"
packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3: FILELIST: directory renamed /usr/lib/python3.15/site-packages/urllib3-2.8.0.dist-info -> /usr/lib/python3.15/site-packages/urllib3-2.8.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/urllib3-2.8.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/urllib3-2.8.1.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-urllib3 (sysroot):
  /usr/lib/python3.15/site-packages/urllib3-2.8.0.dist-info moved to /usr/lib/python3.15/site-packages/urllib3-2.8.1.dist-info

--===============6578386367695128982==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2018 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-f5ef43c88972f0057e274714ed8f3d22e9ac3342"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:f5ef43c88972f0057e274714ed8f3d22e9ac3342"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 503 Local 475 Mirrors 0 Missed 28 Current 348 (94% match, 96% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 372 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_qa_setscene)
NOTE: Running setscene task 393 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 394 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 442 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 463 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 473 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_populate_lic_setscene)
NOTE: Running setscene task 490 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 492 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 500 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 504 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 506 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 507 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_recipe_qa_setscene)
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_populate_lic_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-idna-3.21-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libstd-rs-1.100.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libstd-rs-1.100.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-idna-3.21-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-urllib3-2.8.1-r0: task do_populate_lic_setscene: Succeeded
NOTE: recipe python3-3.15.3-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe python3-unittest-automake-output-0.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-pytest-9.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libstd-rs-1.100.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 516 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 517 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 518 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 519 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 520 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 521 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 522 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 523 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 524 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: Running setscene task 525 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 526 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 527 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: recipe libcxx-23.1.7-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe python3-3.15.3-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: Running setscene task 528 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_spdx_setscene)
NOTE: Running setscene task 529 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-3.15.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcxx-23.1.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 531 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 532 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-3.15.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 533 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 534 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 535 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 536 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 537 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 538 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 539 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 540 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 541 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe compiler-rt-23.1.7-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libffi-3.8.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 542 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 543 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 544 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe compiler-rt-23.1.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 545 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-3.15.3-r0: task do_package_write_deb_setscene: Succeeded
NOTE: Running setscene task 547 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 548 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_packagedata_setscene)
NOTE: Running setscene task 549 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_packagedata_setscene)
NOTE: Running setscene task 550 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 551 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 552 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-locales_git.bb:do_packagedata_setscene)
NOTE: Running setscene task 553 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 554 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 555 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 556 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/unzip/unzip_6.0.bb:do_packagedata_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Started
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 557 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Started
NOTE: recipe libstd-rs-1.100.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 558 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 560 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/libstd-rs_1.100.1.bb:do_recipe_qa_setscene)
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe unzip-1_6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_packagedata_setscene: Started
NOTE: Running task 1022 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_fetch)
NOTE: Running task 1043 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_fetch)
NOTE: Running task 1092 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_recipe_qa)
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 561 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 569 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcxx-23.1.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libstd-rs-1.100.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe unzip-1_6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 571 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: recipe python3-idna-3.21-r0: task do_fetch: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_recipe_qa: Started
NOTE: recipe python3-idna-3.21-r0: task do_fetch: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_fetch: Started
NOTE: Running setscene task 573 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: recipe libstd-rs-1.100.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 576 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1093 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_unpack)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 584 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_packagedata_setscene)
NOTE: Running setscene task 585 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 592 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_packagedata_setscene)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_fetch: Succeeded
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1096 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_unpack)
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 599 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 603 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe python3-3.15.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 607 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: Running setscene task 608 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 609 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 610 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-idna-3.21-r0: task do_unpack: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-idna-3.21-r0: task do_unpack: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 611 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 612 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_recipe_qa: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 613 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_populate_sysroot_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 614 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 615 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.3.bb:do_recipe_qa_setscene)
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 616 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_packagedata_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 617 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 618 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 619 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 625 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 630 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_packagedata_setscene)
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 633 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 634 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 638 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_packagedata_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 640 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-legacy-error.bb:do_packagedata_setscene)
NOTE: Running setscene task 643 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_populate_sysroot_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcxx-23.1.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 644 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 645 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-3.15.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 646 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_packagedata_setscene)
NOTE: recipe libffi-3.8.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 655 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_packagedata_setscene)
NOTE: Running setscene task 657 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_packagedata_setscene)
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.55.0-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 658 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_packagedata_setscene)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_unpack: Succeeded
NOTE: Running setscene task 659 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/libcxx_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 665 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: Running setscene task 667 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 668 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Started
NOTE: recipe compiler-rt-23.1.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Started
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Started
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 669 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 671 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 672 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 674 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Started
NOTE: recipe libcxx-23.1.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 676 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 677 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 678 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 688 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_packagedata_setscene)
NOTE: recipe libcxx-23.1.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 691 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 692 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 694 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/curl/curl_8.24.0.bb:do_packagedata_setscene)
NOTE: recipe compiler-rt-23.1.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 697 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_packagedata_setscene)
NOTE: Running setscene task 706 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 708 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.55.0.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 711 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/clang/compiler-rt_git.bb:do_recipe_qa_setscene)
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 718 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libffi-3.8.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 721 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 722 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: recipe curl-8.24.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Started
NOTE: Running task 1303 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_patch)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 723 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: Running task 1341 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_patch)
NOTE: recipe libffi-3.8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe compiler-rt-23.1.7-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 725 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 727 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_packagedata_setscene)
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 728 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 730 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_packagedata_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 732 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_populate_sysroot_setscene)
NOTE: recipe sqlite3-3_3.55.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 733 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-idna-3.21-r0: task do_patch: Started
NOTE: recipe compiler-rt-23.1.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 734 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe curl-8.24.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 737 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 738 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_packagedata_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 739 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpsl/libpsl_0.23.3.bb:do_packagedata_setscene)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_patch: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 741 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_populate_sysroot_setscene)
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 743 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 745 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 754 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 758 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.2.bb:do_packagedata_setscene)
NOTE: recipe python3-idna-3.21-r0: task do_patch: Succeeded
NOTE: Running setscene task 760 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 762 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_patch: Succeeded
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: Running task 1422 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_deploy_source_date_epoch)
NOTE: Running task 1427 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_fetch)
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libseccomp-2.6.2-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1430 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1432 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_rust_gen_targets)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 768 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 771 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 774 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 777 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libidn/libidn2_2.3.8.bb:do_packagedata_setscene)
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1439 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_deploy_source_date_epoch)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-urllib3-2.8.1-r0: task do_fetch: Started
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe python3-idna-3.21-r0: task do_deploy_source_date_epoch: Started
NOTE: Running setscene task 783 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_fetch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libseccomp-2.6.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1493 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_unpack)
NOTE: Running task 1502 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1508 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 788 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 790 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_rust_gen_targets: Started
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_rust_gen_targets: Succeeded
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1561 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_create_recipe_spdx)
NOTE: Running setscene task 797 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_packagedata_setscene)
NOTE: Running task 1567 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_create_recipe_spdx)
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 801 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_recipe_qa_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_unpack: Started
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_unpack: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running task 1583 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_patch)
NOTE: Running task 1584 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-urllib3-2.8.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-idna-3.21-r0: task do_create_recipe_spdx: Started
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 803 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libunistring/libunistring_1.5.bb:do_packagedata_setscene)
NOTE: recipe python3-idna-3.21-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_patch: Started
NOTE: Running setscene task 809 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_deploy_source_date_epoch unihash changed to 1b0b0ff1badfe80bae5c7cf49745bff12092064486d6db7392335df68cf2bfc8
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-urllib3-2.8.1-r0: task do_patch: Succeeded
NOTE: Running task 1606 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_deploy_source_date_epoch unihash changed to dd3e787a23cdcaffe020ec1f6bce3f1dfb18f92b0ac329534034b69f6e3187f6
NOTE: recipe python3-urllib3-2.8.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 818 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 819 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running task 1622 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_deploy_source_date_epoch)
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: recipe python3-idna-3.21-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1624 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: Running task 1625 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-urllib3-2.8.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 822 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 823 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 824 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 827 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 828 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 829 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 832 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 833 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 834 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: Running task 1631 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 835 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 836 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 837 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 841 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 848 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 849 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 851 of 851 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1938 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2010 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2055 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe python3-idna-3.21-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-idna-3.21-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2186 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_configure)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2187 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_configure)
NOTE: recipe python3-idna-3.21-r0: task do_configure: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_configure: Started
NOTE: recipe python3-idna-3.21-r0: task do_configure: Succeeded
NOTE: Running task 2188 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_configure_ptest_base)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_configure: Succeeded
NOTE: recipe python3-idna-3.21-r0: task do_configure_ptest_base: Started
NOTE: Running task 2189 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_compile)
NOTE: recipe python3-idna-3.21-r0: task do_configure_ptest_base: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2190 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_rust_create_wrappers)
NOTE: Running task 2191 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_compile)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_compile: Started
NOTE: recipe python3-idna-3.21-r0: task do_compile: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_rust_create_wrappers: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_rust_create_wrappers: Succeeded
NOTE: Running task 2192 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_configure)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_configure: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_configure: Succeeded
NOTE: Running task 2193 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_configure_ptest_base)
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: Running task 2194 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_configure_ptest_base: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2195 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_compile)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_compile: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to ff2f3a31469fe7e3dfb263cf1242c09603fc78e7fc47e09b8bfcc03a7455ecb7
NOTE: recipe python3-idna-3.21-r0: task do_compile: Succeeded
NOTE: Running task 2202 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_compile_ptest_base)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_compile: Succeeded
NOTE: Running task 2203 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_install)
NOTE: recipe python3-idna-3.21-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_install: Started
NOTE: recipe python3-idna-3.21-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2204 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_install)
NOTE: recipe python3-idna-3.21-r0: task do_install: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_install: Succeeded
NOTE: Running task 2205 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_package)
NOTE: Running task 2206 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_populate_sysroot)
NOTE: recipe python3-idna-3.21-r0: task do_install: Succeeded
NOTE: Running task 2207 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_install_ptest_base)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_package: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_populate_sysroot: Started
NOTE: recipe python3-idna-3.21-r0: task do_install_ptest_base: Started
NOTE: recipe python3-idna-3.21-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2208 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_package)
NOTE: Running task 2209 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_populate_sysroot)
NOTE: recipe python3-idna-3.21-r0: task do_populate_sysroot: Started
NOTE: recipe python3-idna-3.21-r0: task do_package: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_populate_sysroot: Succeeded
NOTE: recipe python3-idna-3.21-r0: task do_populate_sysroot: Succeeded
NOTE: recipe python3-urllib3-2.8.1-r0: task do_package: Succeeded
NOTE: Running task 2210 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_packagedata)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_packagedata: Started
NOTE: recipe python3-idna-3.21-r0: task do_package: Succeeded
NOTE: Running task 2211 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_packagedata)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_packagedata: Succeeded
NOTE: recipe python3-idna-3.21-r0: task do_packagedata: Started
NOTE: Running task 2212 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_create_spdx)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_create_spdx: Started
NOTE: recipe python3-idna-3.21-r0: task do_packagedata: Succeeded
NOTE: Running task 2213 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-idna_3.21.bb:do_create_spdx)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_create_spdx: Succeeded
NOTE: Running task 2214 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_package_write_ipk)
NOTE: Running task 2215 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_package_write_deb)
NOTE: Running task 2216 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_package_write_rpm)
NOTE: Running task 2217 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_package_qa)
NOTE: recipe python3-idna-3.21-r0: task do_create_spdx: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_package_write_ipk: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_package_write_deb: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_package_write_rpm: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_package_qa: Started
NOTE: recipe python3-idna-3.21-r0: task do_create_spdx: Succeeded
NOTE: Running task 2218 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb:do_create_package_spdx)
NOTE: recipe python3-urllib3-2.8.1-r0: task do_create_package_spdx: Started
NOTE: recipe python3-urllib3-2.8.1-r0: task do_package_qa: Succeeded
NOTE: recipe python3-urllib3-2.8.1-r0: task do_package_write_ipk: Succeeded
NOTE: recipe python3-urllib3-2.8.1-r0: task do_package_write_rpm: Succeeded
NOTE: recipe python3-urllib3-2.8.1-r0: task do_package_write_deb: Succeeded
NOTE: recipe python3-urllib3-2.8.1-r0: task do_create_package_spdx: Succeeded
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_compile: Succeeded
NOTE: Running task 2219 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_compile_ptest_base)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2220 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_install)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_install: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_install: Succeeded
NOTE: Running task 2221 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_install_ptest_base)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_install_ptest_base: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2222 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_package)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_package: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_package: Succeeded
NOTE: Running task 2223 of 2228 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_packagedata)
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_packagedata: Started
NOTE: recipe python3-hypothesis-6.170.33-r0: task do_packagedata: Failed
NOTE: Tasks Summary: Attempted 2223 tasks of which 2164 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261216053744.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261216053744.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/python3-hypothesis/6.170.33/temp/log.do_packagedata.1286150
Summary: There were 9 ERROR messages, returning a non-zero exit code.
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-src went backwards which would break package feeds (from 0:6.176.1-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-dbg went backwards which would break package feeds (from 0:6.176.1-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-ptest went backwards which would break package feeds (from 0:6.176.1-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-staticdev went backwards which would break package feeds (from 0:6.176.1-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-dev went backwards which would break package feeds (from 0:6.176.1-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-doc went backwards which would break package feeds (from 0:6.176.1-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis-locale went backwards which would break package feeds (from 0:6.176.1-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: QA Issue: Package version for package python3-hypothesis went backwards which would break package feeds (from 0:6.176.1-r0 to 0:6.170.33-r0) [version-going-backwards]
ERROR: python3-hypothesis-6.170.33-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/python3-hypothesis/6.170.33/temp/log.do_packagedata.1286150
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb:do_packagedata) failed with exit code '1'

--===============6578386367695128982==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-urllib3-upgrade-2.8.0-2.8.1.patch"

RnJvbSAyZjk1NjcwZmRlYWRjYTk0ZWQ0NjJlMjBjOGU5MGE1NTJkOGUxOWRkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDU6Mzg6MjAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXVybGxpYjM6IHVwZ3JhZGUgMi44LjAgLT4gMi44LjEKCjIuOC4xICgyMDI2LTEyLTE1
KQo9PT09PT09PT09PT09PT09PT0KClNlY3VyaXR5Ci0tLS0tLS0tCgpGaXhlZCB0aGUgZm9sbG93
aW5nIHNlY3VyaXR5IGlzc3VlczoKCi0gU2Vuc2l0aXZlIHByb3h5IGhlYWRlcnMgZGlzY2xvc2Vk
IHRocm91Z2ggdHVubmVscyBpbiBsb3ctbGV2ZWwgcmVkaXJlY3RzLgogIChIaWdoIHNldmVyaXR5
LAogIGBHSFNBLXJodzQtamY4di1wNzQ5CiAgPGh0dHBzOi8vZ2l0aHViLmNvbS91cmxsaWIzL3Vy
bGxpYjMvc2VjdXJpdHkvYWR2aXNvcmllcy9HSFNBLQogIHJodzQtamY4di1wNzQ5PmBfXywKICBD
VkUtMjAyNi0xNDE0MTIpCi0gTXVsdGktbWVtYmVyIGd6aXAgc3RyZWFtaW5nIGNhbiByZXBlYXQg
ZGF0YSBhbmQgZXhoYXVzdCBtZW1vcnkuCiAgKEhpZ2ggc2V2ZXJpdHksCiAgYEdIU0EtOHFoZi00
N3E5LTRnMmoKICA8aHR0cHM6Ly9naXRodWIuY29tL3VybGxpYjMvdXJsbGliMy9zZWN1cml0eS9h
ZHZpc29yaWVzL0dIU0EtOHFoZi00N3E5LQogIDRnMmo+YF9fLAogIENWRS0yMDI2LTE0MTQxMykK
LSBEZW5pYWwgb2Ygc2VydmljZSB3aGVuIHJlYWRpbmcgY2h1bmtlZCByZXNwb25zZXMgd2l0aCBu
ZWdhdGl2ZSBjaHVuayBzaXplcy4KICAoSGlnaCBzZXZlcml0eSwKICBgR0hTQS0zOTY0LTc5OG0t
N2NjcQogIDxodHRwczovL2dpdGh1Yi5jb20vdXJsbGliMy91cmxsaWIzL3NlY3VyaXR5L2Fkdmlz
b3JpZXMvR0hTQS0zOTY0LTc5OG0tCiAgN2NjcT5gX18sCiAgQ1ZFLTIwMjYtMTQxNDE0KQotIENo
dW5rZWQgQnJvdGxpIHN0cmVhbWluZyB3aXRoIGJyb3RsaWNmZmkgY2FuIGVudGVyIGFuIGluZmlu
aXRlIGxvb3AuCiAgKE1lZGl1bSBzZXZlcml0eSwKICBgR0hTQS1jNTc2LXdxaGMtN3BtOAogIDxo
dHRwczovL2dpdGh1Yi5jb20vdXJsbGliMy91cmxsaWIzL3NlY3VyaXR5L2Fkdmlzb3JpZXMvR0hT
QS1jNTc2LXdxaGMtCiAgN3BtOD5gX18sCiAgQ1ZFLTIwMjYtMTQxNDE1KQoKLi4gYXR0ZW50aW9u
OjoKCiAgICBXZSBoYXZlIG1vdmVkIHByaXZhdGUgdnVsbmVyYWJpbGl0eSByZXBvcnRpbmcgZnJv
bSBUaWRlbGlmdCB0bwogICAgYEdpdEh1YiBTZWN1cml0eSBBZHZpc29yaWVzCiAgICA8aHR0cHM6
Ly9naXRodWIuY29tL3VybGxpYjMvdXJsbGliMy9zZWN1cml0eS9hZHZpc29yaWVzPmBfXy4KCkJ1
Z2ZpeGVzCi0tLS0tLS0tCgotIFRpZ2h0ZW5lZCBudW1lcmljIHZhbGlkYXRpb24gb2YgcmVzcG9u
c2UgZnJhbWluZyBmaWVsZHMuIGBgQ29udGVudC1MZW5ndGhgYAogIHZhbHVlcyBzdWNoIGFzIGBg
MV8wMDBgYCBhcmUgbm93IGlnbm9yZWQgd2hlbiB0cmFja2luZyByZXNwb25zZSBsZW5ndGgsIGFu
ZAogIGNodW5rIHNpemVzIHN1Y2ggYXMgYGAweDVgYCBhcmUgbm93IHJlamVjdGVkIHdoZW4gc3Ry
ZWFtaW5nIGNodW5rZWQKICByZXNwb25zZXMuCiAgKGAjNTA4MyA8ID5gX18pCi0gRml4ZWQgYGBQ
b29sTWFuYWdlci51cmxvcGVuKClgYCB1c2luZyB0aGUgcHJveHkncyBvcmlnaW4gdG8gZGVjaWRl
IHdoZW4gdG8KICBhcHBseSBgYHJlbW92ZV9oZWFkZXJzX29uX3JlZGlyZWN0YGAuIFRoZSBgYEhv
c3RgYCBoZWFkZXIgaXMgbm93IHVwZGF0ZWQgb24KICBjcm9zcy1vcmlnaW4gcmVkaXJlY3RzLgog
IChgIzUxMjYgPCA+YF9fKQotIEZpeGVkIHJlc3BvbnNlIGhlYWRlciB2YWx1ZXMga2VlcGluZyBh
IHJhdyBDUiBvciBMRiB3aGVuIGEgc2VydmVyIHVzZXMKICBiYXJlLUxGIGxpbmUgZW5kaW5ncy4g
U3VjaCBhIGxpbmUgYnJlYWsgaXMgbm90IGFuIG9ic29sZXRlIGxpbmUgZm9sZCwgc28gZWFjaAog
IENSLCBMRiBvciBOVUwgbGVmdCBpbiBhIHZhbHVlIGlzIG5vdyByZXBsYWNlZCB3aXRoIGEgc3Bh
Y2UgYW5kIGxlYWRpbmcgYW5kCiAgdHJhaWxpbmcgd2hpdGVzcGFjZSBpcyB0cmltbWVkLCBhcyBy
ZXF1aXJlZCBieSBSRkMgOTExMC4KICAoYCM1MTc3IDwgPmBfXykKLSBGaXhlZCBjb25jdXJyZW50
IEhUVFAvMiBwcm9iZXMgbGVhdmluZyB3YWl0aW5nIGNvbm5lY3Rpb24gdGhyZWFkcyBibG9ja2Vk
CiAgYWZ0ZXIgdGhlIHByb2JlIHJlc3VsdCB3YXMgY2FjaGVkLgogIChgIzUyMDYgPCA+YF9fKQot
IEZpeGVkIGEgcmVncmVzc2lvbiB3aGVyZSB1bmJyYWNrZXRlZCBzY29wZWQgSVB2NiBhZGRyZXNz
ZXMgcGFzc2VkIHRvCiAgYGBIVFRQQ29ubmVjdGlvblBvb2xgYCBvciBgYEhUVFBTQ29ubmVjdGlv
blBvb2xgYCB3ZXJlIHJlamVjdGVkIG9yCiAgaW5jb3JyZWN0bHkgbm9ybWFsaXplZC4gUHJlc2Vy
dmVkIHRoZSBjYXNlIG9mIElQdjYgem9uZSBpZGVudGlmaWVycyBzbwogIGRpc3RpbmN0IGludGVy
ZmFjZSBuYW1lcyB1c2UgZGlzdGluY3QgY29ubmVjdGlvbiBwb29scyBhbmQgYXJlIGNvbXBhcmVk
IGFzCiAgZGlmZmVyZW50IGhvc3RzLiBGaXhlZCBhIHJlZ3Jlc3Npb24gd2hlcmUgcmVwZWF0ZWQg
bm9ybWFsaXphdGlvbiBvZiBJUHY2IHpvbmUKICBpZGVudGlmaWVycyBpbiBgYFByb3h5TWFuYWdl
cmBgIGNhdXNlZCB0aGUgZm9yd2FyZGVkIHJlcXVlc3QgdGFyZ2V0IHRvCiAgZGlzYWdyZWUgd2l0
aCB0aGUgYGBIb3N0YGAgaGVhZGVyLiBGaXhlZCByZXBlYXRlZCBub3JtYWxpemF0aW9uIG9mIElQ
djYgem9uZQogIGlkZW50aWZpZXJzIHdoZW4gcmV0cnlpbmcgcmVxdWVzdHMgYWZ0ZXIgY29ubmVj
dGlvbiBlcnJvcnMgb3IgcmV0cnlhYmxlCiAgcmVzcG9uc2VzLgogIChgIzUyNjAgPCA+YF9fKQot
IFByZXZlbnRlZCBhIHN1cHByZXNzZWQgYGBHemlwRGVjb2RlcmBgIGRlY29tcHJlc3Npb24gZXJy
b3IgY2F1c2VkIGJ5IGludmFsaWQKICB0cmFpbGluZyBkYXRhIGZyb20gcmVzdXJmYWNpbmcgZHVy
aW5nIGBgZmx1c2goKWBgIG9uIG5ld2VyIFB5dGhvbiB2ZXJzaW9ucy4KICAoYCM1MjY4IDwgPmBf
XykKLSBGaXhlZCBgYFNTTFRyYW5zcG9ydC5yZWN2KClgYCBhbmQgYGBTU0xUcmFuc3BvcnQucmVh
ZCgpYGAgcmV0dXJuaW5nIHRoZQogIGludGVnZXIgYGAwYGAgaW5zdGVhZCBvZiBhbiBlbXB0eSBg
YGJ5dGVzYGAgb2JqZWN0IHdoZW4gYSBUTFMtaW4tVExTCiAgY29ubmVjdGlvbiB3YXMgY2xvc2Vk
IHdpdGhvdXQgYSBgYGNsb3NlX25vdGlmeWBgIGFsZXJ0IGFuZAogIGBgc3VwcHJlc3NfcmFnZ2Vk
X2VvZnNgYCB3YXMgZW5hYmxlZC4KICAoYCM1Mjc5IDwgPmBfXykKLSBGaXhlZCBhbiBgYE92ZXJm
bG93RXJyb3JgYCBpbiByZXRyeSBiYWNrb2ZmIGFmdGVyIG1hbnkgY29uc2VjdXRpdmUgZmFpbHVy
ZXMsCiAgaW5jbHVkaW5nIHdoZW4gZXhwb25lbnRpYWwgYmFja29mZiB3YXMgZGlzYWJsZWQuCiAg
KGAjNTMwNSA8ID5gX18pCi0gRml4ZWQgYGBSZXRyeS5wYXJzZV9yZXRyeV9hZnRlcigpYGAgcmFp
c2luZyBgYFZhbHVlRXJyb3JgYCBvcgogIGBgT3ZlcmZsb3dFcnJvcmBgIGZvciBhIGBgUmV0cnkt
QWZ0ZXJgYCBkYXRlIG91dHNpZGUgdGhlIHN1cHBvcnRlZCByYW5nZS4gSXQKICBub3cgcmFpc2Vz
IGBgSW52YWxpZEhlYWRlcmBgIGxpa2Ugb3RoZXIgaW52YWxpZCB2YWx1ZXMuCiAgKGAjNTMxMCA8
ID5gX18pCi0gRml4ZWQgYGBIVFRQUmVzcG9uc2UucmVhZChhbXQpYGAgYW5kIGBgSFRUUFJlc3Bv
bnNlLnN0cmVhbShhbXQpYGAgbm90CiAgZmx1c2hpbmcgdGhlIGRlY29kZXIgYXQgRU9GLCB3aGlj
aCB0cnVuY2F0ZWQgcmF3IGRlZmxhdGUgYm9kaWVzIGFuZCBsZXQgYQogIHRydW5jYXRlZCB6c3Rk
IGJvZHkgZW5kIHdpdGhvdXQgYGBEZWNvZGVFcnJvcmBgLgogIChgIzUzMTYgPCA+YF9fKQotIEZp
eGVkIGBgUG9vbE1hbmFnZXJgYCB0byBob25vciB0aGUgYGBSZXRyeS1BZnRlcmBgIGhlYWRlciBv
biByZWRpcmVjdHMsCiAgbWF0Y2hpbmcgYGBIVFRQQ29ubmVjdGlvblBvb2xgYC4gUHJldmlvdXNs
eSB0aGUgaGVhZGVyIHdhcyBpZ25vcmVkIHdoZW4KICBgYFBvb2xNYW5hZ2VyYGAgZm9sbG93ZWQg
YSByZWRpcmVjdC4KICAoYCM1MzMwIDwgPmBfXykKLSBGaXhlZCByZWplY3RlZCBkZWNvZGluZy1t
b2RlIHN3aXRjaGVzIGluIGBgSFRUUFJlc3BvbnNlLnJlYWQoKWBgIGNvbnN1bWluZyBvcgogIHJl
dHVybmluZyByZXNwb25zZSBkYXRhIGJlZm9yZSByYWlzaW5nIGBgUnVudGltZUVycm9yYGAuCiAg
KGAjNTM0NCA8ID5gX18pCi0gRml4ZWQgYGBQb29sTWFuYWdlcmBgIHJlcGxhY2luZyBpdHMgY2Fj
aGVkIHBvb2wga2V5IHdpdGggdGhlIGtleSBvZiBlYWNoIG5ldwogIHJlcXVlc3QgdG8gdGhlIHNh
bWUgaG9zdC4KICAoYCM1MzQ2IDwgPmBfXykKClBlcmZvcm1hbmNlCi0tLS0tLS0tLS0tCgotIElt
cHJvdmVkIHBlcmZvcm1hbmNlIG9mIHNpbmdsZS12YWx1ZSBoZWFkZXIgaGFuZGxpbmcgaW4KICBg
YEhUVFBDb25uZWN0aW9uLnB1dGhlYWRlcigpYGAuCiAgKGAjNTI4NyA8ID5gX18pCi0gSW1wcm92
ZWQgcGVyZm9ybWFuY2Ugb2YgdGhlIGNvbW1vbiBzaW5nbGUtb3V0cHV0IGd6aXAgZGVjb21wcmVz
c2lvbiBwYXRoLgogIChgIzUzMDQgPCA+YF9fKQotIEltcHJvdmVkIHBlcmZvcm1hbmNlIG9mIGBg
cGFyc2VfdXJsKClgYCBmb3IgVVJMcyB3aXRoIGFuIEFTQ0lJIGhvc3QgYW5kIG5vCiAgZG90IHNl
Z21lbnRzIGluIHRoZSBwYXRoLgogIChgIzUzMTQgPCA+YF9fKQoKRG9jdW1lbnRhdGlvbgotLS0t
LS0tLS0tLS0tCgotIEFkZGVkIGd1aWRhbmNlIG9uIHN0cmVhbWluZyBmaWxlIHVwbG9hZHMgYW5k
IHR1bmluZyBgYGJsb2Nrc2l6ZWBgIGZvciB1cGxvYWQKICBwZXJmb3JtYW5jZS4KICAoYCM1MjY5
IDwgPmBfXykKLSBEb2N1bWVudGVkIGJlc3QgcHJhY3RpY2VzIGZvciBjb25maWd1cmluZyBgYFJl
dHJ5LmJhY2tvZmZfZmFjdG9yYGAgYW5kCiAgYGBiYWNrb2ZmX2ppdHRlcmBgIGluIHByb2R1Y3Rp
b24gZW52aXJvbm1lbnRzLgogIChgIzM2NzcgPCA+YF9fKQotIENvcnJlY3RlZCB0aGUgY3VzdG9t
IEpTT04gcmVxdWVzdCBleGFtcGxlIHRvIHNldCB0aGUgYGBDb250ZW50LVR5cGVgYCBoZWFkZXIu
CiAgKGAjNTMzMSA8ID5gX18pCgpUZXN0cwotLS0tLQoKLSBFbmFibGVkIHBhcmFsbGVsIGV4ZWN1
dGlvbiBvZiB0aGUgdGVzdCBzdWl0ZSB3CgpbQ2hhbmdlbG9nIHRydW5jYXRlZCBhcyBpdCBleGNl
ZWRzIDUwMDAgY2hhcmFjdGVyczsKdGhlIGZ1bGwgY2hhbmdlbG9nIGNhbiBiZSBmb3VuZCBpbiBh
biBhdHRhY2htZW50IHRvIHRoZSBBVUggZW1haWxdCi0tLQogLi4uL3tweXRob24zLXVybGxpYjNf
Mi44LjAuYmIgPT4gcHl0aG9uMy11cmxsaWIzXzIuOC4xLmJifSAgICAgIHwgMiArLQogMSBmaWxl
IGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi97cHl0aG9uMy11cmxsaWIzXzIuOC4wLmJiID0+IHB5dGhvbjMt
dXJsbGliM18yLjguMS5iYn0gKDkxJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtdXJsbGliM18yLjguMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy11cmxsaWIzXzIuOC4xLmJiCnNpbWlsYXJpdHkgaW5kZXggOTElCnJl
bmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy11cmxsaWIzXzIu
OC4wLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXJs
bGliM18yLjguMS5iYgppbmRleCA0YWFmZTJkNjNkLi44ZTVhNWNkMDk1IDEwMDY0NAotLS0gYS9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXJsbGliM18yLjguMC5iYgorKysg
Yi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtdXJsbGliM18yLjguMS5iYgpA
QCAtMyw3ICszLDcgQEAgSE9NRVBBR0UgPSAiaHR0cHM6Ly9naXRodWIuY29tL3VybGxpYjMvdXJs
bGliMyIKIExJQ0VOU0UgPSAiTUlUIgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5T
RS50eHQ7bWQ1PTUyZDI3M2EzMDU0Y2VkNTYxMjc1ZDRkMTUyNjBlY2RhIgogCi1TUkNfVVJJW3No
YTI1NnN1bV0gPSAiNjNiZjJlYWQ0Yzg3OTQyNmViZjIyZWYyYTc4MWVlYjRhYTNiNGFlNzk4YTA0
MzU1MDZmODY4N2ZkNWJiOWI2MyIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICJlN2QzMzAwNTMwZDYy
Y2RjYTczNTg3ODE2MTllMmQ5ZWMxNjkwOThlOTQ4ZWMwYTJjNWJlZjQ1YjY1MmY2Yjk1IgogCiBp
bmhlcml0IHB5cGkgcHl0aG9uX2hhdGNobGluZwogCi0tIAoyLjQ3LjEKCg==

--===============6578386367695128982==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-urllib3-changelog.txt"

2.8.1 (2026-12-15)
==================

Security
--------

Fixed the following security issues:

- Sensitive proxy headers disclosed through tunnels in low-level redirects.
  (High severity,
  `GHSA-rhw4-jf8v-p749
  <https://github.com/urllib3/urllib3/security/advisories/GHSA-
  rhw4-jf8v-p749>`__,
  CVE-2026-141412)
- Multi-member gzip streaming can repeat data and exhaust memory.
  (High severity,
  `GHSA-8qhf-47q9-4g2j
  <https://github.com/urllib3/urllib3/security/advisories/GHSA-8qhf-47q9-
  4g2j>`__,
  CVE-2026-141413)
- Denial of service when reading chunked responses with negative chunk sizes.
  (High severity,
  `GHSA-3964-798m-7ccq
  <https://github.com/urllib3/urllib3/security/advisories/GHSA-3964-798m-
  7ccq>`__,
  CVE-2026-141414)
- Chunked Brotli streaming with brotlicffi can enter an infinite loop.
  (Medium severity,
  `GHSA-c576-wqhc-7pm8
  <https://github.com/urllib3/urllib3/security/advisories/GHSA-c576-wqhc-
  7pm8>`__,
  CVE-2026-141415)

.. attention::

    We have moved private vulnerability reporting from Tidelift to
    `GitHub Security Advisories
    <https://github.com/urllib3/urllib3/security/advisories>`__.

Bugfixes
--------

- Tightened numeric validation of response framing fields. ``Content-Length``
  values such as ``1_000`` are now ignored when tracking response length, and
  chunk sizes such as ``0x5`` are now rejected when streaming chunked
  responses.
  (`#5083 < >`__)
- Fixed ``PoolManager.urlopen()`` using the proxy's origin to decide when to
  apply ``remove_headers_on_redirect``. The ``Host`` header is now updated on
  cross-origin redirects.
  (`#5126 < >`__)
- Fixed response header values keeping a raw CR or LF when a server uses
  bare-LF line endings. Such a line break is not an obsolete line fold, so each
  CR, LF or NUL left in a value is now replaced with a space and leading and
  trailing whitespace is trimmed, as required by RFC 9110.
  (`#5177 < >`__)
- Fixed concurrent HTTP/2 probes leaving waiting connection threads blocked
  after the probe result was cached.
  (`#5206 < >`__)
- Fixed a regression where unbracketed scoped IPv6 addresses passed to
  ``HTTPConnectionPool`` or ``HTTPSConnectionPool`` were rejected or
  incorrectly normalized. Preserved the case of IPv6 zone identifiers so
  distinct interface names use distinct connection pools and are compared as
  different hosts. Fixed a regression where repeated normalization of IPv6 zone
  identifiers in ``ProxyManager`` caused the forwarded request target to
  disagree with the ``Host`` header. Fixed repeated normalization of IPv6 zone
  identifiers when retrying requests after connection errors or retryable
  responses.
  (`#5260 < >`__)
- Prevented a suppressed ``GzipDecoder`` decompression error caused by invalid
  trailing data from resurfacing during ``flush()`` on newer Python versions.
  (`#5268 < >`__)
- Fixed ``SSLTransport.recv()`` and ``SSLTransport.read()`` returning the
  integer ``0`` instead of an empty ``bytes`` object when a TLS-in-TLS
  connection was closed without a ``close_notify`` alert and
  ``suppress_ragged_eofs`` was enabled.
  (`#5279 < >`__)
- Fixed an ``OverflowError`` in retry backoff after many consecutive failures,
  including when exponential backoff was disabled.
  (`#5305 < >`__)
- Fixed ``Retry.parse_retry_after()`` raising ``ValueError`` or
  ``OverflowError`` for a ``Retry-After`` date outside the supported range. It
  now raises ``InvalidHeader`` like other invalid values.
  (`#5310 < >`__)
- Fixed ``HTTPResponse.read(amt)`` and ``HTTPResponse.stream(amt)`` not
  flushing the decoder at EOF, which truncated raw deflate bodies and let a
  truncated zstd body end without ``DecodeError``.
  (`#5316 < >`__)
- Fixed ``PoolManager`` to honor the ``Retry-After`` header on redirects,
  matching ``HTTPConnectionPool``. Previously the header was ignored when
  ``PoolManager`` followed a redirect.
  (`#5330 < >`__)
- Fixed rejected decoding-mode switches in ``HTTPResponse.read()`` consuming or
  returning response data before raising ``RuntimeError``.
  (`#5344 < >`__)
- Fixed ``PoolManager`` replacing its cached pool key with the key of each new
  request to the same host.
  (`#5346 < >`__)

Performance
-----------

- Improved performance of single-value header handling in
  ``HTTPConnection.putheader()``.
  (`#5287 < >`__)
- Improved performance of the common single-output gzip decompression path.
  (`#5304 < >`__)
- Improved performance of ``parse_url()`` for URLs with an ASCII host and no
  dot segments in the path.
  (`#5314 < >`__)

Documentation
-------------

- Added guidance on streaming file uploads and tuning ``blocksize`` for upload
  performance.
  (`#5269 < >`__)
- Documented best practices for configuring ``Retry.backoff_factor`` and
  ``backoff_jitter`` in production environments.
  (`#3677 < >`__)
- Corrected the custom JSON request example to set the ``Content-Type`` header.
  (`#5331 < >`__)

Tests
-----

- Enabled parallel execution of the test suite with ``pytest-xdist``.
  (`#5263 < >`__)
- Fixed flaky tests.
  (`#5262 < >`__,
  `#5266 < >`__,
  `#5274 < >`__,
  `#5277 < >`__,
  `#5290 < >`__)
- Fixed performance and correctness issues in the tests.
  (`#5261 < >`__,
  `#5267 < >`__,
  `#5289 < >`__,
  `#5307 < >`__,
  `#5387 < >`__)

- Switched to uv for installing development dependencies. (`#3550 < >`__)

--===============6578386367695128982==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-urllib3/python3-urllib3: FILELIST: directory renamed /usr/lib/python3.15/site-packages/urllib3-2.8.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/urllib3-2.8.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/urllib3-2.8.0.dist-info -> /usr/lib/python3.15/site-packages/urllib3-2.8.1.dist-info
Changes to packages/x86-64-v3-poky-linux/python3-urllib3 (sysroot):
  /usr/lib/python3.15/site-packages/urllib3-2.8.0.dist-info moved to /usr/lib/python3.15/site-packages/urllib3-2.8.1.dist-info

--===============6578386367695128982==--

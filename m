Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5346.1797404081084150721
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=OWvtASXG;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=B9VotRs3;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a27da1b8c4-a769aa55-e849-421a-b695-9dedc544933e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404080;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=T6Z8iWSwk9fquMVJhcsKQDy2GmgY8o5vhV5lbAJhO6k=;
	b=OWvtASXGT6qouWoe5f+V/jI0e1u0xs5mAKBjZCwPL/SRoJ63nBIvN+JZicqftCRh
	ka1EqvrQ2A45iilCgCDMDsrFknNDKqg4Wi3cUtUi5HEML2R56qbxoVA3Z5BPUt3Z81p
	eTQN7koMfhDS06SHvY7qDglbNwtIcX6QzELZPra0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404080;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=T6Z8iWSwk9fquMVJhcsKQDy2GmgY8o5vhV5lbAJhO6k=;
	b=B9VotRs3CCnKkltJGbgaXf123wg2j0QIASQY3lqC13HhHnFB2XE8j4fpJGxGgBue
	f0i/UTmtdZyyrWJhVjbZ0chI2GQhiGM0Wlo3kM/G0KjZh3DU7RxwANfRmsW9LgnmUzz
	cDYzz9fg+FXKxFXeQl1csPXyyB05CRASWGgB8muQ=
Content-Type: multipart/mixed; boundary="===============5022178895820436750=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-hypothesis: upgrading to 6.176.1 SUCCEEDED
Message-ID: <010101a27da1b8c4-a769aa55-e849-421a-b695-9dedc544933e-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:40 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253040

--===============5022178895820436750==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-hypothesis* to *6.176.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-hypothesis-upgrade-6.170.33-6.176.1.patch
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
From e08a586e798b59735c399cdece63d4ac0b43327b Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 05:32:18 +0000
Subject: [PATCH] python3-hypothesis: upgrade 6.170.33 -> 6.176.1

---
 ...on3-hypothesis_6.170.33.bb => python3-hypothesis_6.176.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-hypothesis_6.170.33.bb => python3-hypothesis_6.176.1.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb b/meta/recipes-devtools/python/python3-hypothesis_6.176.1.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb
rename to meta/recipes-devtools/python/python3-hypothesis_6.176.1.bb
index 3c2a6ea508..b18e76325f 100644
--- a/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb
+++ b/meta/recipes-devtools/python/python3-hypothesis_6.176.1.bb
@@ -16,7 +16,7 @@ SRC_URI += " \
     file://test_rle.py \
     "
 
-SRC_URI[sha256sum] = "43c6d93ee12c52099c6399a23dae37be418994fd1dac4549dc53929924ec42da"
+SRC_URI[sha256sum] = "5ab18afdc984dbf4e0672838ee00c781658540c93d61a7882c300ca248d226cf"
 
 RDEPENDS:${PN} += " \
     python3-attrs \
-- 
2.47.1


--===============5022178895820436750==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-hypothesis: SRC_URI changed from "https://files.pythonhosted.org/packages/source/h/hypothesis/hypothesis-6.170.33.tar.gz crate://crates.io/cfg-if/1.0.4 crate://crates.io/crunchy/0.2.4 crate://crates.io/getrandom/0.3.4 crate://crates.io/half/2.7.1 crate://crates.io/heck/0.5.0 crate://crates.io/libc/0.2.186 crate://crates.io/once_cell/1.21.4 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/ppv-lite86/0.2.21 crate://crates.io/proc-macro2/1.0.106 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.46 crate://crates.io/r-efi/5.3.0 crate://crates.io/rand/0.9.4 crate://crates.io/rand_chacha/0.9.0 crate://crates.io/rand_core/0.9.5 crate://crates.io/syn/2.0.118 crate://crates.io/syn/3.0.9 crate://crates.io/target-lexicon/0.13.5 crate://crates.io/unicode-ident/1.0.24 crate://crates.io
 /wasip2/1.0.4+wasi-0.2.12 crate://crates.io/wit-bindgen/0.57.1 crate://crates.io/zerocopy/0.8.53 crate://crates.io/zerocopy-derive/0.8.53 file://test_binary_search.py file://test_rle.py" to "https://files.pythonhosted.org/packages/source/h/hypothesis/hypothesis-6.176.1.tar.gz crate://crates.io/cfg-if/1.0.4 crate://crates.io/crunchy/0.2.4 crate://crates.io/getrandom/0.3.4 crate://crates.io/half/2.7.1 crate://crates.io/heck/0.5.0 crate://crates.io/libc/0.2.186 crate://crates.io/once_cell/1.21.4 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/ppv-lite86/0.2.21 crate://crates.io/proc-macro2/1.0.106 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.46 crate://crates.io/r-efi/5.3.0 crate://crates.io/rand/0.9.4 crate://crates.io/rand_chacha/0.9.0 crate://crates.io/rand_core/0.9.5 crate://crates.io/syn/2.0.118 crate
 ://crates.io/syn/3.0.9 crate://crates.io/target-lexicon/0.13.5 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/wasip2/1.0.4+wasi-0.2.12 crate://crates.io/wit-bindgen/0.57.1 crate://crates.io/zerocopy/0.8.53 crate://crates.io/zerocopy-derive/0.8.53 file://test_binary_search.py file://test_rle.py"
packages/x86-64-v3-poky-linux/python3-hypothesis: PKGV changed from 6.170.33 [default] to 6.176.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis: PV changed from "6.170.33" to "6.176.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dbg: PKGV changed from 6.170.33 [default] to 6.176.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dbg: PV changed from "6.170.33" to "6.176.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dev: PKGV changed from 6.170.33 [default] to 6.176.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dev: PV changed from "6.170.33" to "6.176.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-doc: PKGV changed from 6.170.33 [default] to 6.176.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-doc: PV changed from "6.170.33" to "6.176.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-locale: PKGV changed from 6.170.33 [default] to 6.176.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-locale: PV changed from "6.170.33" to "6.176.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-ptest: PKGV changed from 6.170.33 [default] to 6.176.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-ptest: PV changed from "6.170.33" to "6.176.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-src: PKGV changed from 6.170.33 [default] to 6.176.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-src: PV changed from "6.170.33" to "6.176.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-staticdev: PKGV changed from 6.170.33 [default] to 6.176.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-staticdev: PV changed from "6.170.33" to "6.176.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PKGV changed from 6.170.33 [default] to 6.176.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PKGSIZE changed from 4741627 to 6179291 (+30%)
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PV changed from "6.170.33" to "6.176.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: FILELIST: directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/licenses -> /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info -> /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info, added "/usr/lib/python3.15/site-packages/hypothesis/lowlevel/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/bayes.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/models.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/entrypoint.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/websocket.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/THIRD_PARTY_LICENSES.txt /usr
 /lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-DmtEBILG.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon-96x96.png /usr/lib/python3.15/site-packages/hypothesis/internal/invertstring.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/database.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/internal/branches.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/collection.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/state.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/__pycache__/mutators.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/detection.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/collection.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/provider.cp
 ython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/inprocess.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-512x512.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/websocket.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.ico /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/inprocess.py /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/branches.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/apple-touch-icon.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/api.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/database.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/s
 tate.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/entrypoint.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/detection.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/models.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/lowlevel/lowlevel.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/utils.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/corpus.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/react-jY7NyK-3.js /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/vendor-Db2X_J4P.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/utils.cpython-315.pyc /usr/lib/python3.1
 5/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/patching.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/models.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/bayes.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/utils.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/jsonWorker-DikcdRn_.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/test.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/dashboard.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/corpus.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/lowlevel.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/invertstring.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/site.webmanifest /usr/lib/python3.15/
 site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-192x192.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.svg /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/dashboard.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/index.html /usr/lib/python3.15/site-packages/hypothesis/observability.py /usr/lib/python3.15/site-packages/hypothesis/__pycache__/observability.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-CLRna3-A.css /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/models.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/test.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/patching.py
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/hypofuzz.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/provider.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/hypofuzz.py /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/mutators.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/utils.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/d3-DfGPKUIz.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/api.cpython-315.pyc"
Changes to packages/x86-64-v3-poky-linux/python3-hypothesis (sysroot):
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info was added
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/entry_points.txt was added
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/licenses/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/bayes.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/collection.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/corpus.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/api.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/dashboard.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/inprocess.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/models.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/patching.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__ was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/api.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/dashboard.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/inprocess.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/models.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/patching.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/state.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/test.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/websocket.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/state.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/test.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/websocket.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/database.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__init__.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/models.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__ was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/database.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/__init__.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/models.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/utils.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/utils.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/detection.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/entrypoint.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/d3-DfGPKUIz.js was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-CLRna3-A.css was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-DmtEBILG.js was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/jsonWorker-DikcdRn_.js was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/react-jY7NyK-3.js was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/vendor-Db2X_J4P.js was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/apple-touch-icon.png was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon-96x96.png was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.ico was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.svg was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/site.webmanifest was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-192x192.png was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-512x512.png was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/index.html was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/THIRD_PARTY_LICENSES.txt was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/hypofuzz.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__init__.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/provider.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__ was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/bayes.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/collection.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/corpus.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/detection.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/entrypoint.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/hypofuzz.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/__init__.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/provider.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/utils.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/utils.py was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/branches.py was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/mutators.py was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/__pycache__/mutators.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/invertstring.py was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/branches.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/invertstring.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__init__.py was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel/lowlevel.py was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__ was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/__init__.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/lowlevel.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/observability.py was added
  /usr/lib/python3.15/site-packages/hypothesis/__pycache__/observability.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info was removed
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/entry_points.txt was removed
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/licenses/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/WHEEL was removed

--===============5022178895820436750==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-hypothesis-upgrade-6.170.33-6.176.1.patch"

RnJvbSBlMDhhNTg2ZTc5OGI1OTczNWMzOTljZGVjZTYzZDRhYzBiNDMzMjdiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDU6MzI6MTggKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLWh5cG90aGVzaXM6IHVwZ3JhZGUgNi4xNzAuMzMgLT4gNi4xNzYuMQoKLS0tCiAuLi5v
bjMtaHlwb3RoZXNpc182LjE3MC4zMy5iYiA9PiBweXRob24zLWh5cG90aGVzaXNfNi4xNzYuMS5i
Yn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkK
IHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLWh5cG90aGVzaXNf
Ni4xNzAuMzMuYmIgPT4gcHl0aG9uMy1oeXBvdGhlc2lzXzYuMTc2LjEuYmJ9ICg5MSUpCgpkaWZm
IC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWh5cG90aGVzaXNf
Ni4xNzAuMzMuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaHlwb3Ro
ZXNpc182LjE3Ni4xLmJiCnNpbWlsYXJpdHkgaW5kZXggOTElCnJlbmFtZSBmcm9tIG1ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1oeXBvdGhlc2lzXzYuMTcwLjMzLmJiCnJlbmFt
ZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaHlwb3RoZXNpc182LjE3
Ni4xLmJiCmluZGV4IDNjMmE2ZWE1MDguLmIxOGU3NjMyNWYgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1oeXBvdGhlc2lzXzYuMTcwLjMzLmJiCisrKyBi
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1oeXBvdGhlc2lzXzYuMTc2LjEu
YmIKQEAgLTE2LDcgKzE2LDcgQEAgU1JDX1VSSSArPSAiIFwKICAgICBmaWxlOi8vdGVzdF9ybGUu
cHkgXAogICAgICIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjQzYzZkOTNlZTEyYzUyMDk5YzYz
OTlhMjNkYWUzN2JlNDE4OTk0ZmQxZGFjNDU0OWRjNTM5Mjk5MjRlYzQyZGEiCitTUkNfVVJJW3No
YTI1NnN1bV0gPSAiNWFiMThhZmRjOTg0ZGJmNGUwNjcyODM4ZWUwMGM3ODE2NTg1NDBjOTNkNjFh
Nzg4MmMzMDBjYTI0OGQyMjZjZiIKIAogUkRFUEVORFM6JHtQTn0gKz0gIiBcCiAgICAgcHl0aG9u
My1hdHRycyBcCi0tIAoyLjQ3LjEKCg==

--===============5022178895820436750==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PKGSIZE changed from 4741627 to 6179291 (+30%)
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: FILELIST: directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info -> /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/licenses -> /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/licenses, added "/usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/d3-DfGPKUIz.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/collection.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-DmtEBILG.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/THIRD_PARTY_LICENSES.txt /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/detection.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.ico /usr/lib/py
 thon3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.svg /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/bayes.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/utils.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/api.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/dashboard.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/vendor-Db2X_J4P.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon-96x96.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/dashboard.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/branches.cpython-315.pyc /usr/lib/python3.15/site-packa
 ges/hypothesis/extra/hypofuzz/dashboard/inprocess.py /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/collection.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/api.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/bayes.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/utils.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/provider.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/site.webmanifest /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/state.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/react-jY7NyK-3.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/patching.cpython-315.pyc /usr/lib/python3.15/site
 -packages/hypothesis/extra/hypofuzz/database/__pycache__/database.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/mutators.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/state.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-192x192.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/patching.py /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/invertstring.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/websocket.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/corpus.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/internal/invertstring.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__init__.py /usr/lib/python3.15/site-packages/hypothesis/internal/branches.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/
 database/__pycache__/models.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/models.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/hypofuzz.py /usr/lib/python3.15/site-packages/hypothesis/observability.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/apple-touch-icon.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/test.py /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/__pycache__/mutators.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-512x512.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/hypofuzz.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/f
 rontend/dist/index.html /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/test.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/websocket.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/jsonWorker-DikcdRn_.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/utils.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/database.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/models.py /usr/lib/python3.15/site-packages/hypothesis/__pycache__/observability.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/entrypoint.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/utils.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/models.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz
 /corpus.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/entrypoint.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/lowlevel.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/provider.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/detection.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-CLRna3-A.css /usr/lib/python3.15/site-packages/hypothesis/lowlevel/lowlevel.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/inprocess.cpython-315.pyc"
Changes to packages/x86-64-v3-poky-linux/python3-hypothesis (sysroot):
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info was added
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/entry_points.txt was added
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/licenses/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/hypothesis-6.176.1.dist-info/WHEEL was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/bayes.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/collection.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/corpus.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/api.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/dashboard.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/inprocess.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/models.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/patching.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__ was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/api.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/dashboard.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/inprocess.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/models.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/patching.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/state.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/test.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/websocket.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/state.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/test.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/websocket.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/database.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__init__.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/models.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__ was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/database.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/__init__.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/models.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/utils.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/utils.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/detection.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/entrypoint.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/d3-DfGPKUIz.js was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-CLRna3-A.css was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-DmtEBILG.js was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/jsonWorker-DikcdRn_.js was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/react-jY7NyK-3.js was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/vendor-Db2X_J4P.js was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/apple-touch-icon.png was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon-96x96.png was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.ico was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.svg was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/site.webmanifest was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-192x192.png was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-512x512.png was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/index.html was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/THIRD_PARTY_LICENSES.txt was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/hypofuzz.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__init__.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/provider.py was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__ was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/bayes.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/collection.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/corpus.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/detection.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/entrypoint.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/hypofuzz.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/__init__.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/provider.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/utils.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/utils.py was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/branches.py was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/mutators.py was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/__pycache__/mutators.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/invertstring.py was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/branches.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/invertstring.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__init__.py was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel/lowlevel.py was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__ was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/__init__.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/lowlevel.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis/observability.py was added
  /usr/lib/python3.15/site-packages/hypothesis/__pycache__/observability.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info was removed
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/entry_points.txt was removed
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/licenses was removed
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/licenses/LICENSE.txt was removed
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/METADATA was removed
  /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/WHEEL was removed

--===============5022178895820436750==--

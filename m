Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5193.1797574408283103980
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 22:13:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=RNPozsau;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=rT1ixiOg;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a287c8b5a9-ac905f67-c2d2-4358-aab2-b049e09199d2-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797574407;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=sq8RCvmAWnBDcYCb/ebptwKzWJEULY3BVKPiktPsQrU=;
	b=RNPozsau0dFDusLCZOL6OAvilLDNsql428yhzm14EvdTgom4a+5Qs4CALkSQ1q8u
	oau+LiEop1JL+tSsrQY74nXsGp17E1v/c12K2IyGZKwzqmeqYU7WEdbpO4AsPla+d7S
	cuZ62cRZqrw5abruqfYBu+SjBmg67RVTivLfP8qI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797574407;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=sq8RCvmAWnBDcYCb/ebptwKzWJEULY3BVKPiktPsQrU=;
	b=rT1ixiOgdabB4YhAsR+Grm2GYXymE4g4n8Oq6/AZc7ioB8abtJstCrB8mSpkd48f
	lhncXGmutLavICqrUWDBe4OKhSLhy15I6JL/4lPNM6t25En76Js2bsGjKRRrtqmp9ZJ
	akPBt5yzl2NRRnqrHvY2QPLXR6ZCrFAXDGO1sXbQ=
Content-Type: multipart/mixed; boundary="===============8248600219186996123=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-hypothesis: upgrading to 6.177.1 SUCCEEDED
Message-ID: <010101a287c8b5a9-ac905f67-c2d2-4358-aab2-b049e09199d2-000000@us-west-2.amazonses.com>
Date: Fri, 18 Dec 2026 06:13:27 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.18-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 06:13:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253253

--===============8248600219186996123==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-hypothesis* to *6.177.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-hypothesis-upgrade-6.170.33-6.177.1.patch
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
From d7c47ca4282e9911e66808fd22f3ad6c98260f97 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 18 Dec 2026 05:56:30 +0000
Subject: [PATCH] python3-hypothesis: upgrade 6.170.33 -> 6.177.1

---
 ...on3-hypothesis_6.170.33.bb => python3-hypothesis_6.177.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-hypothesis_6.170.33.bb => python3-hypothesis_6.177.1.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb b/meta/recipes-devtools/python/python3-hypothesis_6.177.1.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb
rename to meta/recipes-devtools/python/python3-hypothesis_6.177.1.bb
index 3c2a6ea508..18d856e362 100644
--- a/meta/recipes-devtools/python/python3-hypothesis_6.170.33.bb
+++ b/meta/recipes-devtools/python/python3-hypothesis_6.177.1.bb
@@ -16,7 +16,7 @@ SRC_URI += " \
     file://test_rle.py \
     "
 
-SRC_URI[sha256sum] = "43c6d93ee12c52099c6399a23dae37be418994fd1dac4549dc53929924ec42da"
+SRC_URI[sha256sum] = "5f77c923efcdcf832dfd61a952261052a248fa82b7c32cf39b975841c3f8881b"
 
 RDEPENDS:${PN} += " \
     python3-attrs \
-- 
2.47.1


--===============8248600219186996123==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PKGSIZE changed from 4741627 to 6199805 (+31%)
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: FILELIST: directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info -> /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/licenses -> /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/licenses, added "/usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/hypofuzz.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon-96x96.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/entrypoint.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/THIRD_PARTY_LICENSES.txt /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/index.html /usr/lib/python3.15/site-packages/hypothesis/lowlevel/lowlevel.py /usr/lib/python3.15/site-packages/hypothesis/extra
 /hypofuzz/database/__pycache__/models.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/database.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/test.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/mutators.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/apple-touch-icon.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-192x192.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/dashboard.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/test.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/
 models.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/bayes.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/api.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/utils.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/inprocess.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/database.py /usr/lib/python3.15/site-packages/hypothesis/internal/invertstring.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/corpus.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/models.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/inprocess.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-DmtEBILG.js /usr/lib/pyth
 on3.15/site-packages/hypothesis/extra/hypofuzz/hypofuzz.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/collection.py /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/invertstring.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.ico /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/d3-DfGPKUIz.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/detection.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/collection.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/vendor-Db2X_J4P.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/corpus.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/provider.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/websocke
 t.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/site.webmanifest /usr/lib/python3.15/site-packages/hypothesis/internal/branches.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/patching.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/provider.py /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/lowlevel.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/branches.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/state.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/websocket.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-512x512.png /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/__pycache__/mutators.cpython-315.pyc /usr/lib/pyt
 hon3.15/site-packages/hypothesis/extra/hypofuzz/database/utils.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.svg /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/jsonWorker-DikcdRn_.js /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/api.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/patching.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/utils.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/models.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/__pycache__/observability.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/entrypoint.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/react-jY7NyK-3.js
  /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/detection.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/state.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/utils.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-CLRna3-A.css /usr/lib/python3.15/site-packages/hypothesis/observability.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/dashboard.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/bayes.cpython-315.pyc"
Changes to packages/x86-64-v3-poky-linux/python3-hypothesis (sysroot):
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info was added
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/entry_points.txt was added
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/licenses/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/WHEEL was added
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

--===============8248600219186996123==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-hypothesis-upgrade-6.170.33-6.177.1.patch"

RnJvbSBkN2M0N2NhNDI4MmU5OTExZTY2ODA4ZmQyMmYzYWQ2Yzk4MjYwZjk3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTggRGVjIDIwMjYgMDU6NTY6MzAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLWh5cG90aGVzaXM6IHVwZ3JhZGUgNi4xNzAuMzMgLT4gNi4xNzcuMQoKLS0tCiAuLi5v
bjMtaHlwb3RoZXNpc182LjE3MC4zMy5iYiA9PiBweXRob24zLWh5cG90aGVzaXNfNi4xNzcuMS5i
Yn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkK
IHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLWh5cG90aGVzaXNf
Ni4xNzAuMzMuYmIgPT4gcHl0aG9uMy1oeXBvdGhlc2lzXzYuMTc3LjEuYmJ9ICg5MSUpCgpkaWZm
IC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWh5cG90aGVzaXNf
Ni4xNzAuMzMuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaHlwb3Ro
ZXNpc182LjE3Ny4xLmJiCnNpbWlsYXJpdHkgaW5kZXggOTElCnJlbmFtZSBmcm9tIG1ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1oeXBvdGhlc2lzXzYuMTcwLjMzLmJiCnJlbmFt
ZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtaHlwb3RoZXNpc182LjE3
Ny4xLmJiCmluZGV4IDNjMmE2ZWE1MDguLjE4ZDg1NmUzNjIgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1oeXBvdGhlc2lzXzYuMTcwLjMzLmJiCisrKyBi
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1oeXBvdGhlc2lzXzYuMTc3LjEu
YmIKQEAgLTE2LDcgKzE2LDcgQEAgU1JDX1VSSSArPSAiIFwKICAgICBmaWxlOi8vdGVzdF9ybGUu
cHkgXAogICAgICIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjQzYzZkOTNlZTEyYzUyMDk5YzYz
OTlhMjNkYWUzN2JlNDE4OTk0ZmQxZGFjNDU0OWRjNTM5Mjk5MjRlYzQyZGEiCitTUkNfVVJJW3No
YTI1NnN1bV0gPSAiNWY3N2M5MjNlZmNkY2Y4MzJkZmQ2MWE5NTIyNjEwNTJhMjQ4ZmE4MmI3YzMy
Y2YzOWI5NzU4NDFjM2Y4ODgxYiIKIAogUkRFUEVORFM6JHtQTn0gKz0gIiBcCiAgICAgcHl0aG9u
My1hdHRycyBcCi0tIAoyLjQ3LjEKCg==

--===============8248600219186996123==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-hypothesis: SRC_URI changed from "https://files.pythonhosted.org/packages/source/h/hypothesis/hypothesis-6.170.33.tar.gz crate://crates.io/cfg-if/1.0.4 crate://crates.io/crunchy/0.2.4 crate://crates.io/getrandom/0.3.4 crate://crates.io/half/2.7.1 crate://crates.io/heck/0.5.0 crate://crates.io/libc/0.2.186 crate://crates.io/once_cell/1.21.4 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/ppv-lite86/0.2.21 crate://crates.io/proc-macro2/1.0.106 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.46 crate://crates.io/r-efi/5.3.0 crate://crates.io/rand/0.9.4 crate://crates.io/rand_chacha/0.9.0 crate://crates.io/rand_core/0.9.5 crate://crates.io/syn/2.0.118 crate://crates.io/syn/3.0.9 crate://crates.io/target-lexicon/0.13.5 crate://crates.io/unicode-ident/1.0.24 crate://crates.io
 /wasip2/1.0.4+wasi-0.2.12 crate://crates.io/wit-bindgen/0.57.1 crate://crates.io/zerocopy/0.8.53 crate://crates.io/zerocopy-derive/0.8.53 file://test_binary_search.py file://test_rle.py" to "https://files.pythonhosted.org/packages/source/h/hypothesis/hypothesis-6.177.1.tar.gz crate://crates.io/cfg-if/1.0.4 crate://crates.io/crunchy/0.2.4 crate://crates.io/getrandom/0.3.4 crate://crates.io/half/2.7.1 crate://crates.io/heck/0.5.0 crate://crates.io/libc/0.2.186 crate://crates.io/once_cell/1.21.4 crate://crates.io/portable-atomic/1.13.1 crate://crates.io/ppv-lite86/0.2.21 crate://crates.io/proc-macro2/1.0.106 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.46 crate://crates.io/r-efi/5.3.0 crate://crates.io/rand/0.9.4 crate://crates.io/rand_chacha/0.9.0 crate://crates.io/rand_core/0.9.5 crate://crates.io/syn/2.0.118 crate
 ://crates.io/syn/3.0.9 crate://crates.io/target-lexicon/0.13.5 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/wasip2/1.0.4+wasi-0.2.12 crate://crates.io/wit-bindgen/0.57.1 crate://crates.io/zerocopy/0.8.53 crate://crates.io/zerocopy-derive/0.8.53 file://test_binary_search.py file://test_rle.py"
packages/x86-64-v3-poky-linux/python3-hypothesis: PKGV changed from 6.170.33 [default] to 6.177.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis: PV changed from "6.170.33" to "6.177.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dbg: PKGV changed from 6.170.33 [default] to 6.177.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dbg: PV changed from "6.170.33" to "6.177.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dev: PKGV changed from 6.170.33 [default] to 6.177.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-dev: PV changed from "6.170.33" to "6.177.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-doc: PKGV changed from 6.170.33 [default] to 6.177.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-doc: PV changed from "6.170.33" to "6.177.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-locale: PKGV changed from 6.170.33 [default] to 6.177.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-locale: PV changed from "6.170.33" to "6.177.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-ptest: PKGV changed from 6.170.33 [default] to 6.177.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-ptest: PV changed from "6.170.33" to "6.177.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-src: PKGV changed from 6.170.33 [default] to 6.177.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-src: PV changed from "6.170.33" to "6.177.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-staticdev: PKGV changed from 6.170.33 [default] to 6.177.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis-staticdev: PV changed from "6.170.33" to "6.177.1"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: FILELIST: directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info/licenses -> /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/hypothesis-6.170.33.dist-info -> /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info, added "/usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/models.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/inprocess.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/apple-touch-icon.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/api.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/inprocess.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/websocket.py /usr/lib/python3.15/site-packages/hyp
 othesis/extra/hypofuzz/frontend/dist/assets/index-DmtEBILG.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/websocket.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/bayes.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/hypofuzz.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/detection.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/jsonWorker-DikcdRn_.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/patching.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/utils.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/di
 st/favicon/favicon.ico /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/web-app-manifest-192x192.png /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/database.py /usr/lib/python3.15/site-packages/hypothesis/__pycache__/observability.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/entrypoint.py /usr/lib/python3.15/site-packages/hypothesis/internal/branches.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/bayes.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/provider.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/utils.py /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/mutators.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/models.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/ex
 tra/hypofuzz/dashboard/dashboard.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/detection.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/corpus.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/hypofuzz.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/THIRD_PARTY_LICENSES.txt /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__pycache__/lowlevel.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/index.html /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/site.webmanifest /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/dashboard.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/state.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/models.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon
 /web-app-manifest-512x512.png /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/__init__.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/corpus.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/utils.py /usr/lib/python3.15/site-packages/hypothesis/lowlevel/lowlevel.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/provider.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/api.py /usr/lib/python3.15/site-packages/hypothesis/lowlevel/__init__.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/test.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/patching.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/index-CLRna3-A.css /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/branches.cpython-3
 15.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/entrypoint.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/internal/invertstring.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/vendor-Db2X_J4P.js /usr/lib/python3.15/site-packages/hypothesis/internal/__pycache__/invertstring.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/react-jY7NyK-3.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon-96x96.png /usr/lib/python3.15/site-packages/hypothesis/internal/conjecture/__pycache__/mutators.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/assets/d3-DfGPKUIz.js /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/models.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/__pycache__/collection.cpython-315.pyc /usr/lib/python3.15/site-p
 ackages/hypothesis/extra/hypofuzz/database/__pycache__/utils.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/frontend/dist/favicon/favicon.svg /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/test.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/dashboard/__pycache__/state.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/observability.py /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/database/__pycache__/database.cpython-315.pyc /usr/lib/python3.15/site-packages/hypothesis/extra/hypofuzz/collection.py"
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PKGV changed from 6.170.33 [default] to 6.177.1 [default]
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PKGSIZE changed from 4741627 to 6199805 (+31%)
packages/x86-64-v3-poky-linux/python3-hypothesis/python3-hypothesis: PV changed from "6.170.33" to "6.177.1"
Changes to packages/x86-64-v3-poky-linux/python3-hypothesis (sysroot):
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info was added
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/entry_points.txt was added
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/licenses was added
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/licenses/LICENSE.txt was added
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/METADATA was added
  /usr/lib/python3.15/site-packages/hypothesis-6.177.1.dist-info/WHEEL was added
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

--===============8248600219186996123==--

Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3187.1798320132579706667
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 13:22:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PuDddohZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: leonardobaeta@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8128460eec.0
        for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 13:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798320132; x=1798924932; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgp3x61ftaWDNXjHzCPrdmZtSe775S4f8A/JZ/2vLw8=;
        b=PuDddohZuhRk1qJh/vk+0zFRftCHyqgQH2mWcLPNomCTaMSVRUPzEoA1rrRtrvtWho
         jRcmPl+qJXhNpXYgjPpVYUOalM6Hq/n1w2ldOvanuDw85tyjc0qlT9DRBFPbd19Bv67B
         nxQzkjrB6Se2YW+JlEUC1ix3cWwTH6CYNehPa6TT3PQBlSbZp8hQFZUiVPn2ieAUVonP
         y0jIcPTWvw2LXTKDHCSCax+XXkeCe/0a35GepUqTQWJEq6SnXU2p7pBR8SiePRXWTY2m
         ArVapW5ztuVRyisLeJuN4paDQIW7Pd2KdtLf97XAEWt2eFvewB2UpdfIZIk/1ON4Az+I
         irCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798320132; x=1798924932;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgp3x61ftaWDNXjHzCPrdmZtSe775S4f8A/JZ/2vLw8=;
        b=HSrvXJQZveIzWO5BU5zgb6NwdFnMvqZ7db3n8+lNpCZy1akv69FEEapZoFBxQ1yuMu
         uFU4noisx1Svu37YjcsHcurqJAQtA9sWYb69kKobzHu+cdva+wVrxroBVj5L3rLPYaqy
         prkdeeShVV7WYr32fVa/L9xOAKOW3Vo011aSetX+3EZAgo0bUTAnpampNnOa6AR57NfG
         3FEDB4O6VG2GLJ5ubG2MSaALJ+GqA3KQyx3bW/7SosVf2Eh42hgqGkiH0mu4Lt5BCPNK
         p6ugJWfWWjjJcgLOVcsitUDKzQwg2YMHeZ85IRUA4i5hIPefgHQHuxQYS50ObRGJ+zJw
         8i/Q==
X-Gm-Message-State: AB4q+uHNWnb+RBjV6cn1oQDi9nHZJ90pl5uImDgj/nKMoEie460tuRCF
	GL6MGK2CmxhVVmCiD4qBe7Yj6YdE0wDqHPlW1byyo5+kpDqLtkrFxs9j+d0BV+HggbY=
X-Gm-Gg: AZFdTZfJJQcwrjqSf6d1+6B+NQAY3Kw2sWVvSc1m4unOzGkqSRWgVteqs7s9W9RIZDm
	fp3TRkusSBSvVLf78cAHXkLMANek/sskcylO8PVrk130O9wCtLRQTSCoit/UPOYfMnsWLoPXq8w
	8nAW9xDAEU8IHYf5Mf56dVxzagNeQoocxZkAF0EYedB8GqkPZqumWgFzgAnHk2Pcqu+Tquc3ZP1
	+hmysFgNNrRoC3r0FEjZWQHgbc6D+tFmsnx0cnpKYnTeSD5aIFU6KsRSU2is4DLMAYOTbMcBy2j
	o4reXxFCxnrQMONHE5OGqs5X7oweIvV8o9nh27dVZ3PY7G+3rmLUjn5T8p2kAJEv1FVclQb7vKs
	i5ayQj6Iq/uDOnit38THoz6/cHeaG5RNOExuBRAcpi7W6yFZpNnlSq6tp1OOOlKMOdYn77YeuOG
	dZTF1FaZMV8TeOh1chHmJY32RP7pzvFb5+3SbQsrAzdqqYACwnQRaiVSzy3BnDN553TZ8Vhn2mH
	WS7up8lE7p0NHMtKqw5eNV43auQ2aq6zjsqMOp/WhbYqC6oFGJVCjl6awge+L7Y8y0ticurpQwy
	wb93Vb/EKRjs+DS1FMxfH58l2JrgO0Tnrh93KAe09PaUueJhSt9UfcefOzE3wbK5oFtHfSTo6Dh
	iZJeSvi++6XoB029Bf/d2tLzITTstwb5v
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id 5a478bee46e88-38b2795968bmr21532842eec.32.1798320131726;
        Sat, 26 Dec 2026 13:22:11 -0800 (PST)
Return-Path: <leonardobaeta@gmail.com>
Received: from leonardo-Vostro-15-5510.. ([2804:d45:b949:3400:9cdf:7294:8bb0:f970])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm12455272eec.26.2026.12.26.13.22.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:22:11 -0800 (PST)
From: Leonardo Baeta Lopes <leonardobaeta@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	Etienne Cordonnier <ecordonnier@snap.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Leonardo Baeta Lopes <leonardobaeta@gmail.com>
Subject: [blacksail][PATCH] archiver.bbclass: unpack original sources without a localpath
Date: Sat, 26 Dec 2026 18:21:42 -0300
Message-ID: <20261226212142.98126-1-leonardobaeta@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 21:22:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253694
Content-Type: text/plain; charset="utf-8"

From: Etienne Cordonnier <ecordonnier@snap.com>

In "original" mode, do_ar_original only archived a source whose localpath()
was a file or a directory, and silently skipped any other. A shallow git
fetch which uses only the gitshallow tarball has no clone, so localpath() is
missing and the source was not archived at all.

Unpack every source which is not a file with fetch.unpack(), which works from
the shallow tarball. Fail if nothing was unpacked, so an incomplete archive is
no longer silent.

AI-Generated: Claude Code with Claude Haiku 5.5
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit f1772ef40aab75f7a86ec8f743315b37740b0283)
Signed-off-by: Leonardo Baeta Lopes <leonardobaeta@gmail.com>
---
I found this bug while generating the archived sources for an SDK built with
wrynose (6.0.5), where the binutils source was missing. The same issue
affects blacksail.

I verified the fix on blacksail: the new selftest fails without it and passes
with it applied.

I used Claude Code during the investigation, but I ran all the tests myself.

 meta/classes/archiver.bbclass            | 10 +++--
 meta/lib/oeqa/selftest/cases/archiver.py | 48 ++++++++++++++++++++++++
 2 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/meta/classes/archiver.bbclass b/meta/classes/archiver.bbclass
index 95cef30c9b..0f998bc959 100644
--- a/meta/classes/archiver.bbclass
+++ b/meta/classes/archiver.bbclass
@@ -166,8 +166,8 @@ do_ar_prepare() {
 }
 
 # Take all the sources for a recipe and put them in WORKDIR/archiver-work/.
-# Files in SRC_URI are copied directly, anything that's a directory
-# (e.g. git repositories) is "unpacked" and then put into a tarball.
+# Files in SRC_URI are copied directly, anything else (e.g. git repositories,
+# which may have no clone in DL_DIR) is "unpacked" and then put into a tarball.
 python do_ar_original() {
 
     import shutil, tempfile
@@ -207,9 +207,13 @@ python do_ar_original() {
         local = fetch.localpath(url).rstrip("/");
         if os.path.isfile(local):
             shutil.copy(local, ar_outdir)
-        elif os.path.isdir(local):
+        else:
+            # Unpack whatever the fetcher has, even when localpath() does not
+            # exist: a shallow git fetch may have no clone, only the tarball.
             tmpdir = tempfile.mkdtemp(dir=d.getVar('ARCHIVER_WORKDIR'))
             fetch.unpack(tmpdir, (url,))
+            if not os.listdir(tmpdir):
+                bb.fatal("Cannot archive original source %s: nothing was unpacked" % url)
             # To handle recipes with more than one source, we add the "name"
             # URL parameter as suffix. We treat it as an error when
             # there's more than one URL without a name, or a name gets reused.
diff --git a/meta/lib/oeqa/selftest/cases/archiver.py b/meta/lib/oeqa/selftest/cases/archiver.py
index 8c5aa75e9b..629b5eb63a 100644
--- a/meta/lib/oeqa/selftest/cases/archiver.py
+++ b/meta/lib/oeqa/selftest/cases/archiver.py
@@ -7,6 +7,8 @@
 import os
 import glob
 import re
+import shutil
+import tarfile
 from oeqa.utils.commands import bitbake, get_bb_vars
 from oeqa.selftest.case import OESelftestTestCase
 
@@ -176,6 +178,52 @@ class Archiver(OESelftestTestCase):
 
         self._test_archiver_mode('original', 'ed-1.21.1.tar.lz')
 
+    def test_archiver_mode_original_git_shallow(self):
+        """
+        Test that the archiver archives a shallow git source with
+        `ARCHIVER_MODE[src] = "original"` when only the shallow tarball is
+        available, but not the clone. This is what happens with the fast
+        initial shallow fetch, or when the shallow tarball is fetched from a
+        mirror.
+        """
+        target = 'gitrepotest'
+
+        features = 'INHERIT += "archiver"\n'
+        features += 'ARCHIVER_MODE[src] = "original"\n'
+        features += 'BB_GIT_SHALLOW = "1"\n'
+        features += 'BB_GENERATE_SHALLOW_TARBALLS = "1"\n'
+        features += 'DL_DIR = "${TOPDIR}/downloads-shallow"\n'
+        self.write_config(features)
+
+        # Fetch to create the shallow tarball, then remove the clone if the
+        # fetcher fell back to a full clone, so that the second fetch has to
+        # use the shallow tarball. cleansstate makes sure that the archive is
+        # created again and not restored from sstate.
+        bitbake('-c cleansstate %s' % target)
+        bitbake('-c fetch %s' % target)
+        bb_vars = get_bb_vars(['DL_DIR'])
+        self.track_for_cleanup(bb_vars['DL_DIR'])
+        self.assertTrue(glob.glob(os.path.join(bb_vars['DL_DIR'], 'gitshallow_*.tar.gz')),
+                        'Missing shallow tarball in DL_DIR')
+        shutil.rmtree(os.path.join(bb_vars['DL_DIR'], 'git2'), ignore_errors=True)
+        bitbake('-c cleansstate %s' % target)
+
+        bitbake('-c deploy_archives %s' % target)
+
+        names = self._get_original_git_archive_names(target)
+        self.assertTrue([n for n in names if n.endswith('/COPYING')], 'Archive has no source files: %s' % names[:20])
+
+    def _get_original_git_archive_names(self, target):
+        """
+        Return the names of the files in the original source archive of the
+        git source of target.
+        """
+        bb_vars = get_bb_vars(['DEPLOY_DIR_SRC'], target)
+        archives = glob.glob(os.path.join(bb_vars['DEPLOY_DIR_SRC'], '*', '%s-*' % target, '%s-*.tar.*' % target))
+        self.assertEqual(len(archives), 1, 'Expected one source archive for %s, found %s' % (target, archives))
+        with tarfile.open(archives[0]) as tar:
+            return tar.getnames()
+
     def test_archiver_mode_patched(self):
         """
         Test that the archiver works with `ARCHIVER_MODE[src] = "patched"`.
-- 
2.43.0


Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3177.1798320070826835797
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 13:21:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RPat9ZPf;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: leonardobaeta@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so5118805eec.1
        for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 13:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798320070; x=1798924870; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zt8UVK/7Pj7zqkB6Ar2QT4Q0HbfCCy2jDlE8frjVUyw=;
        b=RPat9ZPfi7+mmMaE3KKqWA5ahB9HuLMy3lupMWXDbc1vXEfpqAnEgkhp8ELXXa+Fl5
         mZjLzvvoXdnS4M4G/0Higf0eISMlscyeF/RoGReAsFbZTj9FWwnFMV6S5gOxepgMnW0k
         4WbosMvSVjIz5ZgG2MaXUjeT54uscvyCxavv4SXZUsbUPqxfyDdM/8MoQnJEk+nde+cx
         K5RobhC6kvLzJFozDyzlLl3lP9Ka7K4TZ6ndFijKkYm8k44BAPC+UwC/0cOaV0TPVWzg
         u70KW5l4aSae1syYsl6x72wYVGzM7eA6BQGbriuLNsnPq31lugshKRTAt81JMZhACcu+
         aJ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798320070; x=1798924870;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zt8UVK/7Pj7zqkB6Ar2QT4Q0HbfCCy2jDlE8frjVUyw=;
        b=taQqucgOin8CsfrcB0kEM36WgTc3IjeFotmLLUgEStaFNJ7zfJZeBHJJ9Y17EqS9Gx
         f+87gXam0N/s+99JUVWOikL2BkhQMKlI6SmWWA3mSiGKfSqeTNZX531j3Kao6beG0c6V
         bPeQocEhj0RxX3jKKg6Px19ulZvoabgE1s7G3HWj+8y/nUmkogMO3f7rltdrHTvV3UcG
         plPHQPJc/Cct0D6otpOEOJEaYX0r6z2sDcFDSTKXKqnKXjdEXkElUswrfDNhfcf1v9DX
         KAyYQA+ZY2ombSGr0YH6gtqWBx8JE+eUWDtMx8dk3qIgX7dNwZ+3y4fq4OeWHTV7iywy
         tBHA==
X-Gm-Message-State: AB4q+uE3d2CSfshFjAqhhqxC2vjDsITVz1qQ8Hm1zflBVO4MWNkPhO4R
	WXf9TcpqaZfjrLxbR+VdKrX42p4e6PLlFY6Jg5armtlOwytG37+7Q0Xlh3QH0B/wMnM=
X-Gm-Gg: AZFdTZc0FXUo+JV4euNyU82nVkREH8L6v6PL3PHijQJA0vp4M5vWyniPs6PE9EQ/nyv
	aJYDg3ZrmXuBLog/eI6UHJQ+64wCZH4T7Jw/eZKm4m5eoHxJmcPZlGtxlKwd8IGhQimCmESshIX
	vad4t4kdAzt1WPK/N82+SaqYdHEIIzXKBOrnxJ8y7b0dbyYUIAmnV5UNVsbzRSGxwbMHU58kHOs
	02pax+uYkmfoJ6UEaFj5fa0Eop8EaNIqGEuiMpOcyzWz5LPhbfXqTlb3VRuKqRcb2k5SQkmi60F
	G0T0Yx4FVSB1rtLxfy0wk78OjvHbxETKmXqfrIDWThCb7dcsb0+JizTr0z+A7H8WzT0jztaNcHO
	PhFRDbDm2thNQ4V8CAcLue2t841MdevTsYQ9qmZ9gMabIcsn+Svhnhthf3KziUClmB+T01EWOL/
	v2p67fOMSL05P403VtGsVgt80bJbQbgrBm2iSqqCNMb6e8LBMPjoIQbfDpdnAkL//lvgXS7Knhj
	Ks0sFL5so4WmW32xcU0EeFe4NSb9ijoeP+cJEK8f7LBHnTwAw++9dVPdIKzxDcbSAfgYlcJXnyY
	xv2F5MfIzgm2FxjzFUn7pJ1OKtXnbwu2B+9nvODcvKoVGBV/veX/jUuR8E98+Hma321cGaXnS7S
	MoYxDWL3c8hdnqU/LtiN0vPoJ7+Bjc8uq
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr20669108eec.18.1798320070071;
        Sat, 26 Dec 2026 13:21:10 -0800 (PST)
Return-Path: <leonardobaeta@gmail.com>
Received: from leonardo-Vostro-15-5510.. ([2804:d45:b949:3400:9cdf:7294:8bb0:f970])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm27177065eec.2.2026.12.26.13.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:21:09 -0800 (PST)
From: Leonardo Baeta Lopes <leonardobaeta@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	Etienne Cordonnier <ecordonnier@snap.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Leonardo Baeta Lopes <leonardobaeta@gmail.com>
Subject: [wrynose][PATCH] archiver.bbclass: unpack original sources without a localpath
Date: Sat, 26 Dec 2026 18:20:38 -0300
Message-ID: <20261226212038.98057-1-leonardobaeta@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 21:21:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253693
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
I found this issue while checking the archived sources of an SDK built with
6.0.5, where the binutils source was missing.

I verified the fix on wrynose using an empty DL_DIR: without this patch,
`bitbake -c deploy_archives glibc` omits the glibc source, whereas with it applied,
the source is archived properly. The new selftest passes as well.

I used Claude Code during the investigation, but I ran all the tests above myself.

 meta/classes/archiver.bbclass            | 10 +++--
 meta/lib/oeqa/selftest/cases/archiver.py | 48 ++++++++++++++++++++++++
 2 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/meta/classes/archiver.bbclass b/meta/classes/archiver.bbclass
index e8e2a9e6e1..a9ba1258f0 100644
--- a/meta/classes/archiver.bbclass
+++ b/meta/classes/archiver.bbclass
@@ -180,8 +180,8 @@ python () {
 }
 
 # Take all the sources for a recipe and put them in WORKDIR/archiver-work/.
-# Files in SRC_URI are copied directly, anything that's a directory
-# (e.g. git repositories) is "unpacked" and then put into a tarball.
+# Files in SRC_URI are copied directly, anything else (e.g. git repositories,
+# which may have no clone in DL_DIR) is "unpacked" and then put into a tarball.
 python do_ar_original() {
 
     import shutil, tempfile
@@ -221,9 +221,13 @@ python do_ar_original() {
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
index 82b0293338..c3f9635fb2 100644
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
 
@@ -192,6 +194,52 @@ class Archiver(OESelftestTestCase):
 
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


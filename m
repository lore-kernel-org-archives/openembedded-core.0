Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1922.1797989164511899532
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 17:26:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=NnYY/76H;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 90E7960D1D
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 01:16:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797988603;
	b=KPnBMvkEgvt2oq0YSud5gcsXq4xFiEbPovAgztMb8TNvTLMAeZ78vMXORVLlsKg0vkNH
	 JzgH8FppbhexTaNZHwzJ7713l1b27TNzQ1BMmax8YFrKlAscTH8D773DWSTvjlEsOINkD
	 +kdF7QFPCmznm/hXY7pkUY7PiQd+x6kjW6f2WM03xFUDpuGMsyfO9s3rLc4hPr+Lc4jSk
	 rCTVb1GEEYxYJ0tgpMEtgJnWgykr4lS8q5KNBiUaMPw70IuoV014yVhJO525tp2DGgB7K
	 gn22ssTAqu1WxDOfT7rrVv1nW83ud+KWrYfGDoyifXrYPazk6a4z7G/KssCUphKcNxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797988603;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MObH3THyMN51w2Zs4oFIhuoqMTL0lWPXZP/Fly59Nzc=;
	b=XDGjTN6eZ4MeGCnVJes6FAWLNjx74svLnjWRuoFHcRzcSaWGGZzqAjDpyKwWH9+QPl5G
	 BdwTg1DJtWGPBr0upruYxuqG/AMsqMswnEcIbaneVVrRdDR1DHsboTm/bd6f0SiR2tmXW
	 AOC9bO3vlzxM21s8ADatH9+4Fg7QGPeTeE25mMmxqZPARQfYDmm/0JW512LI6uOS+hs6l
	 J9K+NbA2M45FtDcI2GipxEMmASoTcrEuR7ytxgJZlemsG08mRGyN5X2MBPuL1Wx7BEwMB
	 DyuKDd3XzM4RghkS4KZW9XXgLNbY5do+3kAUXJTeih8ZSNfoNJsHPCaISZCeV29/dFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ACD021F000DA
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 01:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988603;
	bh=MObH3THyMN51w2Zs4oFIhuoqMTL0lWPXZP/Fly59Nzc=;
	h=From:Date:Subject:To:Reply-To;
	b=NnYY/76H2gQfzwSrNC4Md3iQAHRgQO3vYvrkTPxf+mDEjXyd0/MkCO44cDzxRLLAp
	 dVrcftJ8GYsm8CvvlKR+p7iYXgyD5kJ1j6m5pSduXmkT05yD8ph0XAizdIediO2zdu
	 T3Pk3tWyJueVLZcbQhpwa9LwTFhJVbYzn0zdgOyeq013mjIQ2wJ/68Az+qrin0vIbp
	 VJpRKl/MKPBKhnfgOgknNhCHX6jm2EeQNdiFyEnkQ450s5ciDU3INNWEVdpdLf5KpS
	 fr9fG3bBobptTYpQthWq1K+836UY8zegZ/IiyuSAr19o8qn1VuZnFdFjiWy3BWT18e
	 6mtC85ZDbZo1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AB6456CA9
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 01:16:42 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Wed, 23 Dec 2026 02:16:42 +0100
Subject: [PATCH RFC] bitbake.conf: Make serial do_compile part of the task hash
MIME-Version: 1.0
Message-Id: <20261223-b4-serial-compile-hash-v1-1-9c2c395c3397@roosesweb.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQqCQBRG4Ve5/Gsv5BgTzTboAdyGi3G8NjdMZ
 SYjEN89rO2B863IklQyHK1I8tas0whHZUEI0Y93Ye3gCOZgbGlMxe2R98UPHKbnrINw9DnyOfS
 dVCcfvLUoCHOSXj8/+Ib6ekHzj3lpHxJeO4lt+wIFqmH7fwAAAA==
X-Change-ID: 20261223-b4-serial-compile-hash-9cfde37aca66
To: openembedded-core@lists.openembedded.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797988601; l=4164;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=WYmC3A/27wReSqAm0+1ZGrPyZhtdT2FEPUlg0XxQ8X4=;
 b=LLasAGzTO5TXVxZ8a546utEtcMS5ThORpFXh1fLGSJ0gQgZQZ2UZaemN40Qszt9bgjgvgi0xP
 f/LpNrx4WBRCwcmP1twZk68UKMJvUWMNgzXmZOjgyHYXjYCqOBqL9vQ
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 08:56:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253585

From: Thomas Roos <thomas@roosesweb.de>

PARALLEL_MAKE is excluded from the task hashes, so that machines with a
different number of cores can share sstate. This also hides a recipe
being switched to PARALLEL_MAKE = "", which is the usual workaround for
races in a parallel build. The hash stays the same and an object from
the earlier parallel build is reused, even if that build was affected
by the race.

For example, after building python3-cython-native 3.3.1 in parallel and
then adding PARALLEL_MAKE = "" to the recipe, a build with an empty
TMPDIR takes everything from sstate and does not run do_compile.

Add a marker to the do_compile dependencies if PARALLEL_MAKE is empty.
The number of jobs still does not matter, and "-j 1" is treated like
any other number of jobs.

This changes the hashes of the recipes which set PARALLEL_MAKE = "" and
of everything depending on them, for "bitbake world" in nodistro that is
do_compile of 181 out of 1085 recipes. Builds with an empty PARALLEL_MAKE
in local.conf no longer share sstate with parallel builds. Only
do_compile is covered.

Add a selftest for this.

AI-Generated: Claude Code, Claude Opus 5.6
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 meta/conf/bitbake.conf                      |  5 +++++
 meta/lib/oeqa/selftest/cases/sstatetests.py | 29 +++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index c46e97247c..5196dfe4ec 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -850,6 +850,11 @@ BB_NUMBER_THREADS ?= "${@oe.utils.cpu_count()}"
 
 # Default to setting automatically based on cpu count
 PARALLEL_MAKE ?= "-j ${@oe.utils.cpu_count()}"
+# PARALLEL_MAKE is not part of the task hashes, as the number of jobs must not
+# matter. Building serially can change the output though, e.g. when it avoids a
+# race, so add a marker to the hash of the recipes which do that.
+SERIAL_COMPILE_MARKER = "1"
+do_compile[vardeps] += "${@'' if d.getVar('PARALLEL_MAKE') else 'SERIAL_COMPILE_MARKER'}"
 
 # Default parallelism and resource usage for xz
 XZ_MEMLIMIT ?= "50%"
diff --git a/meta/lib/oeqa/selftest/cases/sstatetests.py b/meta/lib/oeqa/selftest/cases/sstatetests.py
index f6082887d0..b70078ef26 100644
--- a/meta/lib/oeqa/selftest/cases/sstatetests.py
+++ b/meta/lib/oeqa/selftest/cases/sstatetests.py
@@ -663,6 +663,35 @@ BB_SIGNATURE_HANDLER = "OEBasicHash"
 
         self.fail("sstate hashes not identical.")
 
+    def test_sstate_serial_compile_sigs(self):
+        """
+        The number of make jobs must not change the do_compile checksum of a
+        recipe, but building it serially must, and only for that recipe.
+        """
+        def compile_hashes(name, parallel_make):
+            tmpdir = self.topdir + "/tmp-sstateserial-" + name
+            self.track_for_cleanup(tmpdir)
+            self.write_config("""
+TMPDIR = "%s"
+BB_SIGNATURE_HANDLER = "OEBasicHash"
+PARALLEL_MAKE = "-j 2"
+PARALLEL_MAKE:pn-zlib = "%s"
+""" % (tmpdir, parallel_make))
+            bitbake("zlib xz -S none")
+            hashes = {}
+            for recipe in ("zlib", "xz"):
+                sigs = glob.glob(tmpdir + "/stamps/*/%s/*.do_compile.sigdata.*" % recipe)
+                self.assertEqual(len(sigs), 1, "Expected one do_compile sigdata file for %s: %s" % (recipe, sigs))
+                hashes[recipe] = sigs[0].rsplit(".", 1)[1]
+            return hashes
+
+        jobs2 = compile_hashes("jobs2", "-j 2")
+        jobs4 = compile_hashes("jobs4", "-j 4")
+        serial = compile_hashes("serial", "")
+        self.assertEqual(jobs2, jobs4)
+        self.assertNotEqual(jobs2["zlib"], serial["zlib"])
+        self.assertEqual(jobs2["xz"], serial["xz"])
+
     def test_sstate_movelayer_samesigs(self):
         """
         The sstate checksums of two builds with the same oe-core layer in two

---
base-commit: f7efa524a612f37f63693c9c06767621438768e3
change-id: 20261223-b4-serial-compile-hash-9cfde37aca66

Best regards,
--  
Thomas Roos <thomas@roosesweb.de>



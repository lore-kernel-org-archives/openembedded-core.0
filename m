Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36818.1798730565766884687
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 07:22:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hc/bY32p;
 spf=pass (domain: gmail.com, ip: 209.85.221.52, mailfrom: toertel@gmail.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f16f23042fso2069150f8f.0
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 07:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730564; x=1799335364; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8O8P5noWB+jdD0uMPFGY1wpommhs+SatZEEkE8fUBE=;
        b=hc/bY32pAc+BplTOFHRbyyw/8EQSHQnezRQuMt+f4YnTvGjoRBu7xO7HTq13OJmVtW
         w2UlAdcRroxanZJNSZU200LMMYFlGrN/m0wGHJlJKHwSZlEYGOW4EFRGG9AWlauoOhM1
         ulHcyHYwu3aG+oeHSWbfahky3ztmNSP9DUL6E5eMiUWNROtZfAtlM95jyoL4mx6IP+az
         wDhkmlaFF00I3N+Sg+UYWZP2Aa+5E7SC/ZwCuEZlptSDgSkh9UtVcwRQYK1SKeXjBT7S
         BtAvHt2vtf57184cL1LF8fa8//Ke+Xu38CqsdMdE1xJHMi6NNo9E0gPnxOf0jVj3QZ5/
         Tqxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730564; x=1799335364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8O8P5noWB+jdD0uMPFGY1wpommhs+SatZEEkE8fUBE=;
        b=DEa+r7BHSVPbKTyfskI0WKqqZg3HEiEsu5wWTfX3+A+aol/riZ7HmVSFKzhtOdP48S
         EHNrJAO19C8kzIl7Wxh4CZKUaOkXmz6RZJvqpmpcCPOGDz6/FC1cvpj9b1wI1YHap9la
         +H1pOdaRQxnCD7wUE2GdhxFAwg/i7h5CWgNiA6YhXF/rDSP/l83XojT/eYWwTPHyd9EF
         WhaBZ/skfIkC0cJgxK6Po+PhaibnyZgZm0LmyWVIhNZghwU6VquYZCOz6qGVuIAoUcWJ
         oP3TglSF1E2091eLALliX1xC4rwzFRkTZTau1l5B78it1fCqNeMpDrsjzMtTMCGckOVP
         B0nQ==
X-Gm-Message-State: AB4q+uFEUVXQOcm86TyR6FW8rnVkJ3dlPnlkW3aofeHHZy4Tf5HFOva5
	FOfIUlEaPUGdpf0XuJsIxr1yfVJ/tbz4MPVBUa7/9u/qGQOGBQrHt7y9my0P+y5xyYQ=
X-Gm-Gg: AZFdTZeOwO5LFueGmarFV6ww7pjwpwOM1rLlXYgsK+t+/zcIEQyG8ZHmTfClEtCeIQk
	aZKzAH+hZdJZQu3qvx+lQZJZUl5eoVVD4aFlhO4lbPPRFqAWyCDHTJ/ScR8GrBn5z5PlcAhM9MQ
	Vf9+cW+5vTrjsWIZD08O2o1MIEQ+HwDUtU4uZmIoFa0rqLW9xdjXI2T9t/fzjHcmG4p14GoAPbA
	DOpKnEvQv0l5T19GbyieTrWABm3kwq2zUJvoskAx3wl+s1xD9X4c6pFXgpm2dvoxuKtNr6AKsUK
	3M+Fzo9VhHioYpoxZuy4bTY3MG46EMK1jlhOSeRT/mgVGozx0JzhvZN5/Koh7fYLKVf12wfyn+5
	5qevFmyNLa5dYDA3PqI7KgHPY6CMLaaPf3U+7WEv9R0BRnmM61qY9/AK4gnXeeRjF74o/pv8bPP
	y57JfUaOwlN5ObIGNnNw5Jd//iEOpPS3xY+/p23kRExjZ1YE6+9VJLjJ0P8DcYS0FYK3eoP0h2a
	sg4FeZZRXx7e0dy42m0QhnJjtypeTnnQOxyVoTfYE+vEgCogyWfC/jD431k4X6+dif6gUkmF5AB
	rk8j9rJMTKuE+XoYqqjMjczKU2YPImBn+SDQajgxrw9uL66qSm3uC9J4n2fT5UCvTBAbsKlLxy9
	3LxilXp/5iM5ned0dklgbp4rY2mtoH2BUzlUnUx08xeHgyWM5
X-Received: by 2002:a05:600c:a0b:b0:4bd:cdfe:375f with SMTP id 5b1f17b1804b1-4bdcf8b1b59mr461138485e9.21.1798730564069;
        Thu, 31 Dec 2026 07:22:44 -0800 (PST)
Return-Path: <toertel@gmail.com>
Received: from ThinkCentre.fritz.box (p200300cfaf2d1c0033e0c3691bc9bde0.dip0.t-ipconnect.de. [2003:cf:af2d:1c00:33e0:c369:1bc9:bde0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm949020295e9.12.2026.12.31.07.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:22:42 -0800 (PST)
From: toertel@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Ricardo Ungerer <ungerer.ricardo@gmail.com>,
	Mark Jonas <toertel@gmail.com>
Subject: [PATCH 4/5] oeqa/selftest/qemuaudio: test QEMU x86 guest audio support
Date: Thu, 31 Dec 2026 16:20:56 +0100
Message-ID: <20261231152220.1603608-5-toertel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231152220.1603608-1-toertel@gmail.com>
References: <20261231152220.1603608-1-toertel@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 15:22:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253882
Content-Type: text/plain; charset="utf-8"

From: Mark Jonas <toertel@gmail.com>

Check that qemux86 and qemux86-64 recommend the AC97 driver only when
ALSA is enabled, and that a booted core-image-base loads it and offers a
playback device. Audible output on the host is not covered.

AI-Generated: Uses GitHub Copilot
Signed-off-by: Mark Jonas <toertel@gmail.com>
Reviewed-by: Ricardo Ungerer <ungerer.ricardo@gmail.com>
---
 meta/lib/oeqa/selftest/cases/qemuaudio.py | 51 +++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 meta/lib/oeqa/selftest/cases/qemuaudio.py

diff --git a/meta/lib/oeqa/selftest/cases/qemuaudio.py b/meta/lib/oeqa/selftest/cases/qemuaudio.py
new file mode 100644
index 0000000000..c9c24b030c
--- /dev/null
+++ b/meta/lib/oeqa/selftest/cases/qemuaudio.py
@@ -0,0 +1,51 @@
+# SPDX-FileCopyrightText: OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+
+import oe.qemu
+from oeqa.core.decorator import OETestTag
+from oeqa.selftest.case import OESelftestTestCase
+from oeqa.utils.commands import bitbake, runqemu, get_bb_var, get_bb_vars
+
+
+@OETestTag("runqemu")
+class QemuAudioTests(OESelftestTestCase):
+    """Guest audio support of the QEMU x86 machines"""
+
+    machines = ("qemux86", "qemux86-64")
+    package = "kernel-module-snd-intel8x0"
+
+    def test_qemu_audio_recommendation(self):
+        for machine in self.machines:
+            for alsa in (True, False):
+                with self.subTest(machine=machine, alsa=alsa):
+                    self.write_config('MACHINE = "%s"\nDISTRO_FEATURES:%s = " alsa"\n'
+                                      % (machine, "append" if alsa else "remove"))
+                    bb_vars = get_bb_vars(["MACHINE", "MACHINE_EXTRA_RRECOMMENDS"])
+                    self.assertEqual(bb_vars["MACHINE"], machine)
+                    recommends = (bb_vars["MACHINE_EXTRA_RRECOMMENDS"] or "").split()
+                    self.assertEqual(self.package in recommends, alsa)
+
+    def test_qemu_audio_device(self):
+        if self.td["MACHINE"] not in self.machines:
+            self.skipTest("Requires a QEMU x86 machine")
+
+        # core-image-base installs the machine recommendations
+        image = "core-image-base"
+        self.write_config('DISTRO_FEATURES:append = " alsa"\n'
+                          'EXTRA_IMAGE_FEATURES += "allow-empty-password empty-root-password allow-root-login"\n')
+        bitbake(image)
+
+        cmd = "runqemu nographic snapshot nonetwork audio %s" % image
+        if oe.qemu.qemu_use_kvm(get_bb_var("QEMU_USE_KVM"), self.td["TARGET_ARCH"]):
+            cmd += " kvm"
+
+        with runqemu(image, ssh=False, launch_cmd=cmd) as qemu:
+            for command in (
+                "udevadm settle",
+                "grep -w ^snd_intel8x0 /proc/modules",
+                "grep 82801AA-ICH /proc/asound/cards",
+                "grep 'playback [1-9]' /proc/asound/pcm",
+            ):
+                status, output = qemu.run_serial(command)
+                self.assertEqual(status, 1, "%s failed: %s" % (command, output))
--
2.53.0

Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36815.1798730563115533806
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 07:22:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zzE2XDQ0;
 spf=pass (domain: gmail.com, ip: 209.85.221.53, mailfrom: toertel@gmail.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2653933f8f.2
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 07:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730561; x=1799335361; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ip4Cfj7G3Kj00IHg4+BabPoH6NxqVr5b5JPOfbqm1S0=;
        b=zzE2XDQ0KLtzEL6DkeYgUPCDxBmdghruIWez1wvGhjUXhWNExMf2FKHh6yWaIKgWJC
         j3W1aetGU34OW/bnwlyVyVr0eofYA427m76KBhrdBiDPqIRebvnkdiKsPWZW826AAhBs
         a8IaOG/IJiuhLW8EI+w2baV5E4Dea+YaXK7ia1/bbVE77PZ77nZF5NO9ZfcahJa2LJTf
         +62US1FfFgr4tuV3CNxMImBZu9MsgpC45y5HEh6fNnuKB0QmGLLwDr2o+9IORL4VmFlj
         ugdZe73HF1fC51GwXDu9AlMIV6UgMU+Yr7+CwLg3xNEWKPI6Ur0rbWAXUmKiK6pJpMej
         sZGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730561; x=1799335361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ip4Cfj7G3Kj00IHg4+BabPoH6NxqVr5b5JPOfbqm1S0=;
        b=ABh62GuSUUbJ8w5kslksZbHl1T1l9R+hpe9TYKcyoEZ7Mhj4ZoLsDA1XcOCkeo/fx6
         /TemwdY2/ISPEfzobGkLmak2Pbo3AcQNzpKhUy0WzaeUji6VPfcu87/4ZC6JSAHglRI7
         lP42UfTaq3C9D7wtsxG0sc/We5/j63HUwWsJRAsKGooIvXe/ZdigdYWHrvHGKyJXQ2MH
         A780t6qhWBvOqJxB29PRgSQRK2BUHw99PoEcPP814SvZ2yGUulUrPrICjwVpktmWKAsF
         FJtkSdMN9Qb/MYRedFrFZnaZq0WS2xWjPG1nTL54+THAmM5vmep6thAkq6ssCG9oQp0p
         c42g==
X-Gm-Message-State: AB4q+uGzXTR+C2g8rmBWvTigr0kgpikejuhUZkexZ62Y/JK2UXPolW5u
	miRY6E+QazDasEOO8vk57BosfuJeYjBgnShSF/1IoC/G3PPZDTC/baIdGpvuAa86tTo=
X-Gm-Gg: AZFdTZcKV/nsibaLwY8vRMSmZ+amWlhRbsiSKvyBHZl5KkgDLbvOZ4AOto1CRINqbMA
	0bu4R1zEJQhWvvcXciqC6avIZBgGKbruTRY4bS0rL7qpyKmvYjUrhXqQjWW6x7PXdWKT15WPPRF
	3MsY7QfNdXwspr3P7HKnQVNKhoOQstOJUvStdO8CVuGPcR9sWPo24o1Qa9zkxLwThiX3MLhqG9V
	8y9m1rNNFkr1kFyrgfqLqZv4N12KGjrQlGRpiSfY52UEK2VZ5+ngz2v+WQswPngBw/rnl8Kqj/S
	Eds5Lr/HTuYT9vZS5qx79s9mlhqWYY1/3C4k4h77TAP9PHQdvvO7FGNh1AtJ3i+dnTDR+nmDxGz
	nMI+o3lsu9+hz2AQTBWWAKpGmXyVgUXRS9+tdLMYpySUKbMlJVWNbpOmMKehSEt6y/oKfIxSj6i
	E6vZlWppI3vGzmFw/TzAciQLz0hPhnB7YbslG8BAUH9YhGDshT5wUkmYXx273f14Ks9ZpDCg5lg
	1AJXkoAyhfZBc+abqgpvy3NeLCNr328IDKVUJ5/3/suJK6DD0LeIFtt/VkKGiWcEl5doKjfIzQV
	b+YAK6fFOihJc05rD5SjUwAMASgVfprnqF8lxp5DBUk7BbARtDQ45uqvGIrmwlETDflsYg6OHpu
	opJIYBw4A8oApxzTp6b0BClx79nNkqJxLVvEN137s6mvMBnxv
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr495009285e9.12.1798730561371;
        Thu, 31 Dec 2026 07:22:41 -0800 (PST)
Return-Path: <toertel@gmail.com>
Received: from ThinkCentre.fritz.box (p200300cfaf2d1c0033e0c3691bc9bde0.dip0.t-ipconnect.de. [2003:cf:af2d:1c00:33e0:c369:1bc9:bde0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm949020295e9.12.2026.12.31.07.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:22:40 -0800 (PST)
From: toertel@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Ricardo Ungerer <ungerer.ricardo@gmail.com>,
	Mark Jonas <toertel@gmail.com>
Subject: [PATCH 2/5] runqemu: configure audio with -audiodev
Date: Thu, 31 Dec 2026 16:20:54 +0100
Message-ID: <20261231152220.1603608-3-toertel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231152220.1603608-1-toertel@gmail.com>
References: <20261231152220.1603608-1-toertel@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 15:22:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253880
Content-Type: text/plain; charset="utf-8"

From: Mark Jonas <toertel@gmail.com>

QEMU_AUDIO_DRV was deprecated in QEMU 4.0 (2019) and removed in
QEMU 8.2 (December 2023), so setting it in runqemu no longer selects
an audio backend. Configure the backend with -audiodev and associate
the x86 AC97 device with it so the runqemu audio option works as
intended.

Add the test_boot_machine_audio runqemu selftest to check the
generated arguments. It was tested and passes on qemux86-64 and qemux86.

AI-Generated: Uses GitHub Copilot
Signed-off-by: Mark Jonas <toertel@gmail.com>
Reviewed-by: Ricardo Ungerer <ungerer.ricardo@gmail.com>
---
 meta/classes-recipe/qemuboot.bbclass           |  7 ++++---
 meta/conf/machine/include/x86/qemuboot-x86.inc |  2 +-
 meta/lib/oeqa/selftest/cases/runqemu.py        | 11 +++++++++++
 scripts/runqemu                                |  4 +---
 4 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/meta/classes-recipe/qemuboot.bbclass b/meta/classes-recipe/qemuboot.bbclass
index 53cd1bb102..6cdf7b044b 100644
--- a/meta/classes-recipe/qemuboot.bbclass
+++ b/meta/classes-recipe/qemuboot.bbclass
@@ -34,10 +34,11 @@
 #
 # QB_DTB: qemu dtb name
 #
-# QB_AUDIO_DRV: qemu audio driver, e.g., "alsa", set it when support audio
+# QB_AUDIO_DRV: qemu audio driver, e.g., "alsa". runqemu uses it to create
+#               an audiodev with the id "audio0".
 #
-# QB_AUDIO_OPT: qemu audio option, e.g., "-device AC97", used
-#               when QB_AUDIO_DRV is set.
+# QB_AUDIO_OPT: qemu audio device, e.g., "-device AC97,audiodev=audio0",
+#               used when runqemu is passed the "audio" option.
 #
 # QB_RNG: Pass-through for host random number generator, it can speedup boot
 #         in system mode, where system is experiencing entropy starvation
diff --git a/meta/conf/machine/include/x86/qemuboot-x86.inc b/meta/conf/machine/include/x86/qemuboot-x86.inc
index 3234e8cbf0..9f0d69b7ff 100644
--- a/meta/conf/machine/include/x86/qemuboot-x86.inc
+++ b/meta/conf/machine/include/x86/qemuboot-x86.inc
@@ -8,6 +8,6 @@ QB_CPU:x86-64 ?= "-cpu Skylake-Client -machine q35,i8042=off"
 QB_CPU_KVM:x86-64 ?= "-cpu Skylake-Client -machine q35,i8042=off"

 QB_AUDIO_DRV ?= "alsa"
-QB_AUDIO_OPT ?= "-device AC97"
+QB_AUDIO_OPT ?= "-device AC97,audiodev=audio0"
 QB_KERNEL_CMDLINE_APPEND = "oprofile.timer=1 tsc=reliable no_timer_check rcupdate.rcu_expedited=1"
 QB_OPT_APPEND = "-usb -device usb-tablet -usb -device usb-kbd"
diff --git a/meta/lib/oeqa/selftest/cases/runqemu.py b/meta/lib/oeqa/selftest/cases/runqemu.py
index ca5f5b4795..513e3cfe27 100644
--- a/meta/lib/oeqa/selftest/cases/runqemu.py
+++ b/meta/lib/oeqa/selftest/cases/runqemu.py
@@ -57,6 +57,17 @@ SYSLINUX_TIMEOUT = "10"
             with open(qemu.qemurunnerlog) as f:
                 self.assertTrue(qemu.runner.logged, "Failed: %s, %s" % (cmd, f.read()))

+    @skipIfNotMachine(("qemux86", "qemux86-64"),
+                      "AC97 audio device test only on qemux86 and qemux86-64")
+    def test_boot_machine_audio(self):
+        """Test runqemu audio backend configuration"""
+        cmd = "%s audio nonetwork %s" % (self.cmd_common, self.machine)
+        with runqemu(self.recipe, ssh=False, launch_cmd=cmd) as qemu:
+            with open(qemu.qemurunnerlog) as f:
+                output = f.read()
+                self.assertIn("-audiodev alsa,id=audio0", output)
+                self.assertIn("-device AC97,audiodev=audio0", output)
+
     def test_boot_machine_ext4(self):
         """Test runqemu machine ext4"""
         cmd = "%s %s ext4" % (self.cmd_common, self.machine)
diff --git a/scripts/runqemu b/scripts/runqemu
index 967a86b783..b2e5c6f973 100755
--- a/scripts/runqemu
+++ b/scripts/runqemu
@@ -918,13 +918,11 @@ to your build configuration.
         if self.audio_enabled:
             if not self.get('QB_AUDIO_DRV'):
                 raise RunQemuError("QB_AUDIO_DRV is NULL, this board doesn't support audio")
+            self.qemu_opt_script += ' -audiodev %s,id=audio0' % self.get('QB_AUDIO_DRV')
             if not self.get('QB_AUDIO_OPT'):
                 logger.warning('QB_AUDIO_OPT is NULL, you may need define it to make audio work')
             else:
                 self.qemu_opt_script += ' %s' % self.get('QB_AUDIO_OPT')
-            os.putenv('QEMU_AUDIO_DRV', self.get('QB_AUDIO_DRV'))
-        else:
-            os.putenv('QEMU_AUDIO_DRV', 'none')

         self.check_qemu_system()
         self.check_kvm()
--
2.53.0

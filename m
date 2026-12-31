Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37001.1798730567677915869
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 07:22:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=h76Eebhd;
 spf=pass (domain: gmail.com, ip: 209.85.128.53, mailfrom: toertel@gmail.com)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so74666245e9.1
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 07:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730566; x=1799335366; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HW/byF4Pt26G5+rFLUTla2CBGKq62tLuI3N8bzY3vTE=;
        b=h76Eebhd3lTmMCpVEItB3FgHUuCXJM6GJrOQZgMFR3j5CQHj23hO08mQ4WLfTy1sZg
         E54iSsIX/NQPoNmgNVsHLSkEoA0gXZaUIWQRTd8ISlQbrQYHYwQxAbfL2xDJkFE+e369
         Si4NkPmNZYgPY5IHR5vYHLxinBrt8UGA4jLgGJP4nWuKnQoaJINBy8S4zgopYp/Pb4K3
         fmDeS+GkEOXiRCwOkqq7Vyc3Zu4ZBn3U4kcIiDLY+rtG/hmohLsrhT7ejlagFL2fXj55
         H7lD+QS/jGkTcBiKYl6jQ2u7HzPlAIH4qMtiPEJhuDncjsugDcEN5/ZLIUru8wuXzFSX
         PWmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730566; x=1799335366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HW/byF4Pt26G5+rFLUTla2CBGKq62tLuI3N8bzY3vTE=;
        b=H2N/r02J6O8Bb6zNdpkX8fKAVVB3dSWWbUCrVsXzYVsWRTJtV93eI45opi45RinA24
         hr09IjD2jzU0qLHWLjfmygODjVO4J8UFmNYmCN9oehyHOxvORazkILv8OrK7gWVa5ooz
         4Bkme8TMc0OWOcbydC+2KVnDj5L0V11E1znu6+iX4+PiPtiD7q36hDYIiQibHv2Y4JX0
         8mMc6ix53Z6g3phIVdSpf1hlWC5Qn3FYBOgsiZfQT1NRkN6uFUp9zd8J2zC4MzNhHK99
         ILIiANPQle5zaJUdS4xAi3WRP/aS47wE6PW8nCnpHr3rysXWCxTfhJzjQUcIJykEcJ9d
         YjrA==
X-Gm-Message-State: AB4q+uHbo7kpu3NDkwq+uJKOl29OKqgfTjk3DaLANEda9gGo2qZOkXmC
	DAWwqqFxc7VXl0RRSxnQgX72qIxSl3SNYK7X7DRvQGZKbuncRqOGKPmrl9twxMVI7Lk=
X-Gm-Gg: AZFdTZe1yK8BPoqyuZ02T4Vj5cLKYHv3MCwXYLD2SZC/gSAdIoR140o4QzPChg3aIZ8
	Q46T9AJFTGfSfuiAEHEpatbSWDrbaTp5SVXsY5DosT14Xd3Wx+Pe0dAPh3GMtD+GxOEURdDDkUh
	ouuiKVBRu/1yQ/vGFWl846hFXnLmKsSjrKKk0GrwXkBDxGh6f+d0/3x00aMiyW3OGvo8NK8z/wH
	MvPlG5LSXidtRhNbtW2lStMlXMcYX8MzN7yJLZq8EXu+AiJjM9fCLtEyQBeGMIaMbxmhaqVc7C/
	8ConS3Z6rTk63wPMyUNQ3p3a3/t3Uh53Qi/seBse++IYTBV0NuHHgYlI3w5Hco/xnC9Mx3mjYXG
	lpg2y7U/nVdXqgtcbeIWcWhw7O7fx/DrjoHojvwPOKd9KVldIwqxAgXfQay/HVg9m7rGF3OMuSh
	feBindjGtq300wT2DYhMICa8dr48sotXM1+Kx19q2YcqKMorEtLXDortFuHpUNEvIaChKJ0WUam
	iDPOT1HV85OkJLC6q6TjAtLCGfjc8i5oyy/Ejm1fQ7WJzyoFhcgiqYBWQCuskwhE5zO0aDmyxq6
	DgzLRsOpPosDolNs1fbSHu/ocuIIlkMDw0HfimS+R8sPu5iIUsO8SOq/m8aHwzYWFBSpTzGHc2S
	YPujxS4Jp7ZzBtLiIS84eZJIIHE3YwJUBJxDDswqNUuj3PRih
X-Received: by 2002:a05:600c:3485:b0:4bd:b556:6a56 with SMTP id 5b1f17b1804b1-4bdcf8a327emr434943385e9.18.1798730565774;
        Thu, 31 Dec 2026 07:22:45 -0800 (PST)
Return-Path: <toertel@gmail.com>
Received: from ThinkCentre.fritz.box (p200300cfaf2d1c0033e0c3691bc9bde0.dip0.t-ipconnect.de. [2003:cf:af2d:1c00:33e0:c369:1bc9:bde0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm949020295e9.12.2026.12.31.07.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:22:44 -0800 (PST)
From: toertel@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Ricardo Ungerer <ungerer.ricardo@gmail.com>,
	Mark Jonas <toertel@gmail.com>
Subject: [PATCH 5/5] runqemu: use host ALSA configuration for audio
Date: Thu, 31 Dec 2026 16:20:57 +0100
Message-ID: <20261231152220.1603608-6-toertel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231152220.1603608-1-toertel@gmail.com>
References: <20261231152220.1603608-1-toertel@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 15:22:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253883
Content-Type: text/plain; charset="utf-8"

From: Mark Jonas <toertel@gmail.com>

QEMU's native ALSA library uses paths from its build sysroot, which
does not provide the host's default audio plugins or user runtime
directory. As a result, `runqemu ... audio` could boot and generate
guest audio without reaching PipeWire.

For the ALSA backend, pass the host ALSA config and plugin directory
to QEMU when available, and infer the standard per-user runtime
directory if the caller's environment lacks it.

Verified on Ubuntu 26.04. A run creates linked PipeWire playback nodes;
captured guest samples with QEMU's WAV backend. Test tone is audible.

AI-Generated: Uses GitHub Copilot
Signed-off-by: Mark Jonas <toertel@gmail.com>
---
 scripts/runqemu | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/scripts/runqemu b/scripts/runqemu
index b2e5c6f973..1e2a9d611c 100755
--- a/scripts/runqemu
+++ b/scripts/runqemu
@@ -10,6 +10,7 @@
 
 import os
 import sys
+import sysconfig
 import logging
 import subprocess
 import re
@@ -909,6 +910,38 @@ to your build configuration.
                 for port in ports[1:]:
                     self.qemu_opt_script += ' -serial tcp:127.0.0.1:%s,nodelay=on' % port
 
+    def setup_audio_environment(self):
+        # QEMU's native ALSA paths are isolated from the host audio setup.
+        if not self.qemu_environ.get('ALSA_CONFIG_PATH'):
+            alsa_config = '/usr/share/alsa/alsa.conf'
+            if os.path.isfile(alsa_config):
+                self.qemu_environ['ALSA_CONFIG_PATH'] = alsa_config
+
+        if not self.qemu_environ.get('ALSA_PLUGIN_DIR'):
+            libdir = sysconfig.get_config_var('LIBDIR')
+            multiarch = sysconfig.get_config_var('MULTIARCH')
+            plugin_dirs = []
+            if multiarch:
+                plugin_dirs.extend(
+                    os.path.join(path, multiarch, 'alsa-lib')
+                    for path in (libdir, '/usr/lib', '/lib')
+                    if path
+                )
+            plugin_dirs.extend(
+                os.path.join(path, 'alsa-lib')
+                for path in (libdir, '/usr/lib', '/usr/lib64', '/lib', '/lib64')
+                if path
+            )
+            for plugin_dir in dict.fromkeys(plugin_dirs):
+                if glob.glob(os.path.join(plugin_dir, 'libasound_module_*.so')):
+                    self.qemu_environ['ALSA_PLUGIN_DIR'] = plugin_dir
+                    break
+
+        if not self.qemu_environ.get('XDG_RUNTIME_DIR'):
+            runtime_dir = os.path.join('/run/user', str(os.getuid()))
+            if os.path.isdir(runtime_dir):
+                self.qemu_environ['XDG_RUNTIME_DIR'] = runtime_dir
+
     def check_and_set(self):
         """Check configs sanity and set when needed"""
         self.validate_paths()
@@ -918,6 +951,8 @@ to your build configuration.
         if self.audio_enabled:
             if not self.get('QB_AUDIO_DRV'):
                 raise RunQemuError("QB_AUDIO_DRV is NULL, this board doesn't support audio")
+            if self.get('QB_AUDIO_DRV') == 'alsa':
+                self.setup_audio_environment()
             self.qemu_opt_script += ' -audiodev %s,id=audio0' % self.get('QB_AUDIO_DRV')
             if not self.get('QB_AUDIO_OPT'):
                 logger.warning('QB_AUDIO_OPT is NULL, you may need define it to make audio work')
-- 
2.53.0


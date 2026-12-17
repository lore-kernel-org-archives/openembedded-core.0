Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13454.1797480730590898992
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 20:12:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HdUjWgTG;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: yamane07ynct@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so140716b3a.1
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 20:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480730; x=1798085530; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyvPTCZadAxh5qSUKR0pPEf6+eIixHoLAGTvHcm4Ens=;
        b=HdUjWgTG9BRGSFUxnah9Ov9hOy8zmP8mJ8d85mfI+/tV/utvu2GPMzudGQyqA5eGU5
         7/KREvNAu1s1PWUxl1EGrhHhrR/YDJ0oGUGoxrpAOqpXbEfnPoj45H1Ae3dcZ4kmXIKi
         TJSxdTFWbpZI+qXeTqY+mrYTg+Z1DQExWumypx3iep7i7qMkiWzPd8vtqgP4/5J70jZM
         NI0m2/R1/A+RR52bdxRyurtlt4yVKZH9Y1qVP0bRGtoVQGXheiIR0Fh8iFmTUcT7Lyv+
         Vh/eovHQxljqcO401mIbVv/3W+PYZmdqWx1/XGH18AdcmMgWlw3MkCZKtBFJ7x3YkX06
         zkHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480730; x=1798085530;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyvPTCZadAxh5qSUKR0pPEf6+eIixHoLAGTvHcm4Ens=;
        b=hL/q33KW/P1pH5zRHlMhYzJT4t+SNaxMak+F3AefI5lhf2tQ38c0enrOBKCyuY162t
         PwyBSfXOdrJdkiOXuzFMqFtptwbEELVQlZHvfjVOB0szxwGd4GywLJ6C15MTChFPvZJx
         wR+ECA9D243Q1aYtB88ZaqoX/PDJVz17Y5SabchYKtG/t/tunKzUuM3lTAXFO/T+m0z8
         ngp2YexFxrrs3RfE+GbsPI0H6n3/jj4047Qwdqib0uTemEy2Mx3EA3KMLlXJlLh9w5RU
         yckxVi0gHGSYDBAi3QBaVOmHci7N5cKw6st/Dwgs/cUgumpQkZB5c3lUrdbamJ9+vx8/
         7cSw==
X-Gm-Message-State: AB4q+uGvg3FPCCmXzajwxkVpXk++3rpEZHb+qTtcdIWUDiuwwNGyFm3F
	acVEYh6/81PZcFnVQCJynQrtZ1BrKh0XPkqbK5LwVjigBcTI/mwQjag6uXMaETvE
X-Gm-Gg: AZFdTZdiIGmyn49fWL8lkOtZaUaYChzjrT2+/CNgBT2es2WjUaG7EAZ8H0J3r8vhRSL
	pCR7mcTePol59Ly4fimaZqwf66y1o7O9Fz9a9vyUbEyOICrpqhSDcSRoyDQucWavR5H/XFXPiLV
	AeH/XE2eVPwcb9RdvuTHsVqqBsgZGGqEofC1jsvSNhmPw532k0/H+PlmC527fuSuavBw9jn3hsn
	eCi0zSU5OsEWU7VGwT0L9B52/bVEHFAS0nyohopd9hBUMLwHd+LOvNGIObOPMal8E8uJ5ChQJbi
	D086kK0mBGKHEyb+VfK6WGsjtRpbSzHJbtZHUuqb3+24dSLF1LNEqrvDTnFLOU7qzzRauh7JX42
	AOzblk0G1pJWKhNiBPdoxSUnq+pm3p4NsclP7fqT6Dq73Gffo/Dn/79I9akA6qECQDRmKqKAlpl
	UUFSpvNpeMxg4yHxpD24UxrgR88+ZitTF613MBGtSZpm0DbbaZwmTh3hbbfoQozlX6FAa76PiN6
	Qzg7WoGBtv9xA3usLF6SFA2tT1ejsPQKQh2whdNSjClY718LtuCKssKzi2olgnEW4o6a3wzTMEF
	ap1xxkZ5b0lJstgvi6Vq48gAytSNSszU4n7pWfTJJb5KuyW4WpYrig4IhJse24EstRqCU/1bf0b
	FC+zKHwBoHKm8IwmzWQ==
X-Received: by 2002:a05:6a00:810:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8f210634a4dmr366833b3a.33.1797480729557;
        Wed, 16 Dec 2026 20:12:09 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8876654asm6837119b3a.36.2026.12.16.20.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:12:09 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH] speexdsp: patch CVE-2026-150761
Date: Thu, 17 Dec 2026 13:11:14 +0900
Message-ID: <20261217041113.1402636-2-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 04:12:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253134
Content-Type: text/plain; charset="utf-8"

Backport the upstream fix for an integer overflow in update_filter():
crafted resampler rates could round filt_len up to zero, so that
speex_resampler_process_*() wrote before the filter memory.

Tested with a reproducer on qemux86-64, qemuarm64, qemuarm, qemuriscv64
and qemuarmv5 (fixed point): the crafted rates now fail with an error,
where they crashed or were accepted before.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 .../speex/speexdsp/CVE-2026-150761.patch      | 27 +++++++++++++++++++
 .../speex/speexdsp_1.2.1.bb                   |  5 +++-
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-multimedia/speex/speexdsp/CVE-2026-150761.patch

diff --git a/meta/recipes-multimedia/speex/speexdsp/CVE-2026-150761.patch b/meta/recipes-multimedia/speex/speexdsp/CVE-2026-150761.patch
new file mode 100644
index 0000000000..b6b5fa5273
--- /dev/null
+++ b/meta/recipes-multimedia/speex/speexdsp/CVE-2026-150761.patch
@@ -0,0 +1,27 @@
+From 4f26bbd6a4bba7190d76c452ab9083844eff837b Mon Sep 17 00:00:00 2001
+From: Karl Tomlinson <karlt+@karlt.net>
+Date: Wed, 18 Nov 2026 17:16:42 +1300
+Subject: [PATCH] resample: catch overflow in filt_len rounding
+
+CVE: CVE-2026-150761
+Upstream-Status: Backport [https://gitlab.xiph.org/xiph/speexdsp/-/commit/4f26bbd6a4bba7190d76c452ab9083844eff837b]
+Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
+---
+ libspeexdsp/resample.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/libspeexdsp/resample.c b/libspeexdsp/resample.c
+index 2bfbc1c..0b98bfb 100644
+--- a/libspeexdsp/resample.c
++++ b/libspeexdsp/resample.c
+@@ -621,7 +621,9 @@ static int update_filter(SpeexResamplerState *st)
+       st->cutoff = quality_map[st->quality].downsample_bandwidth * st->den_rate / st->num_rate;
+       if (multiply_frac(&st->filt_len,st->filt_len,st->num_rate,st->den_rate) != RESAMPLER_ERR_SUCCESS)
+          goto fail;
+-      /* Round up to make sure we have a multiple of 8 for SSE */
++      /* Round up to a multiple of 8 for SSE, without wrapping to zero. */
++      if (st->filt_len > UINT32_MAX - 7)
++         goto fail;
+       st->filt_len = ((st->filt_len-1)&(~0x7))+8;
+       if (2*st->den_rate < st->num_rate)
+          st->oversample >>= 1;
diff --git a/meta/recipes-multimedia/speex/speexdsp_1.2.1.bb b/meta/recipes-multimedia/speex/speexdsp_1.2.1.bb
index 469a0b9a82..edc6810eb8 100644
--- a/meta/recipes-multimedia/speex/speexdsp_1.2.1.bb
+++ b/meta/recipes-multimedia/speex/speexdsp_1.2.1.bb
@@ -5,7 +5,10 @@ SECTION = "libs"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;md5=eff3f76350f52a99a3df5eec6b79c02a"
 
-SRC_URI = "https://downloads.xiph.org/releases/speex/speexdsp-${PV}.tar.gz"
+SRC_URI = " \
+    https://downloads.xiph.org/releases/speex/speexdsp-${PV}.tar.gz \
+    file://CVE-2026-150761.patch \
+"
 
 UPSTREAM_CHECK_REGEX = "speexdsp-(?P<pver>\d+(\.\d+)+)\.tar"
 
-- 
2.53.0


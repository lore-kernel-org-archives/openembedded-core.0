Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77220.1797953289496616791
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:28:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=PbbE1W3m;
 spf=pass (domain: baylibre.com, ip: 209.85.128.45, mailfrom: jstephan@baylibre.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so4907485e9.2
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 07:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797953288; x=1798558088; darn=lists.openembedded.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n3ZRiiReWFyMI0lDi6Bdh1JFy+0DgtKuktLyQ9Ccbkw=;
        b=PbbE1W3mLRA4eL1cwncFSdKafzmfUE+96UzYAHRw/Cxux9FVHGKsRmd2VXhOjCBMXz
         qikL97H8by040gMTi5v91zSdl8RbcXVrzWfSSVBHbcH4OjtHZiaQSzHIw0SNzR8KIkkr
         ZUSJupjjvxa+3EUlWkD4YseepfMXG9tsg2fA4hvBG7uT3sRB8dYJtM6HVJ7EMdERwr7R
         zvzlq7pOG/c0xbNog8zKToLdKC0YU//wMQbxNcLOkwwU0Aqjvwfif69faerR86nCjFce
         Yf32MwvI06mhq3DYybqwW9tTOEPwV/e7fKIdv52ps0I+Tr8zEQfZPiRwcqYR5E7a8MWE
         y6nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953288; x=1798558088;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n3ZRiiReWFyMI0lDi6Bdh1JFy+0DgtKuktLyQ9Ccbkw=;
        b=lei3ym6gSLaH8iAsl/yObBfmcM7FPqbRZnds5fFIqpHeTkyAxHWFCf+das7tJ+7RKA
         FB9c2CcOot6Sx1kEChmw6HfrQbdAppq8NNMD4j5Or1BiaZwzv4p71GfNwqtE7aBZOTS0
         81hg4pSlEGkFy2t3H0la/s9xTUxUh+1K7d8GBYhAJuVSysQs5I48hzKEe2pkKgOWBykX
         RA0hhpaiAWNQgu1E+KsWYszAu8UZXyYsLATClYMsq0798JNJ1Ze5kqKoX1kE2Z6MlGTc
         tgER7dNx/u/9p0oBTkDBFs822SBkymW9ICJz8AhRpGcWx0gwtcqb73Kb/sqGmjby/orW
         uxVA==
X-Gm-Message-State: AB4q+uFea9j6lnKnygyRXCZlWWI20+1+xtoA88Wr7KXpgM4rggP53RHZ
	okNQP3kqhWTPmirvCfk4bxDTiDJOHLXATrWo+LLPQpryijD5oGOnaLZ19I3i48OBryo64LlX2uN
	JPT4C0Uc=
X-Gm-Gg: AZFdTZf/+OtNeAvhMWA9WCjcsbAAYcwGSW1Z/Rn8kKHvLwGQX0XUURaIUhw5CEwzJKL
	8wJSUaAKmah5y8ZkyfAB28FzmpBQ8TsGENHpSfFyUJgwAq83Uq9KlMwkCgXXupn2c9rwLuzZWEr
	aXPaHXKD6ROIjERVzSDNDHIjUx/HAVVdBzKOXEgwjS/BGK5eJVUO9SE52mcgybXcWLeLGUJxodQ
	BLo1aFivTgqon7F4S2fk0DUJbrDUiOlM7fmz+It4jMQq5HfCY1g/0ENk/75c7TFYcbYAQXO5hTU
	PDDHJ+0bly+IdzoItVfy7F1L0nNrpLZON0jzqTVfea3GuGCzoDvNdAbPMa07l1EQqb7hfB895vu
	kQlWA74j02cARUgoxjcxA8MFJ/kHF4Yp6+msmk1AF595BZqv9vbIf9wCtBR6lN5OIrv0Jij7H8k
	eVIe0XmGOqyPXcK5YhZamT/jhXjXykD6lIWHcfw9Axrw7z2RKtPWxVLjMveRnKyK8sLbSqxYj9p
	IbRt/PSg3suweyrhXsjRX/oRnOf83sIiqkRu4OnVRgoDCxCnhL9yGAB0FYzj3rrP6EjSCVQ4iww
	aV/AWsyCii/5ohvyHAsrFd6y0ndq7gyi7zCNfU9E9dBY/dKceLOhm5vnvhznijraMWKl1lMOLNO
	XQ0U36yUPfNO+aJWF13XmaBjJxL70HuJzbaPs3dQgbBIq0zSCZb91kGH6f09nW8RoTPPJetgnVR
	dDSr8fpAiAY4qvE+urh4g/92hnVaCyH4c=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr48808695e9.24.1797953288023;
        Tue, 22 Dec 2026 07:28:08 -0800 (PST)
Return-Path: <jstephan@baylibre.com>
Received: from [192.168.1.100] (2a02-8434-7c41-c701-f269-609e-a542-3b36.rev.sfr.net. [2a02:8434:7c41:c701:f269:609e:a542:3b36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm52709235e9.10.2026.12.22.07.28.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:28:07 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 22 Dec 2026 16:27:34 +0100
Subject: [PATCH] image.bbclass: keep XZ_THREADS/ZSTD_THREADS out of
 do_image_* signatures
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-keep-xz_thread-and-zstd_thread-out-of-do_image-signatures-v1-1-a98b4da094c0@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zXNQQrCMBCF4auUWTvQRrDFq4iUsZm0o5iUTCKlp
 Xc3Ki6/xXv/BspRWOFcbRD5JSrBFzSHCoaJ/MgothhMbU6NMQYfzDMua5+myGSRvMVVk/075IT
 BoQ29PKmsVUZPKUdWZGNdN7Tdkdoayv8c2cnybV+uP2u+3XlInyDs+xuqKf9GnQAAAA==
X-Change-ID: 20261222-keep-xz_thread-and-zstd_thread-out-of-do_image-signatures-e2df8c783a70
To: openembedded-core@lists.openembedded.org
Cc: Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797953323; l=4454;
 i=jstephan@baylibre.com; h=from:subject:message-id;
 bh=mJGUMHFXwZeVFOIHp32G5xrXQ0sy6Eb7yG+TGA/1fOs=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgphAWFBQbyQxHwqbCvwEwIl9NQxnNa
 Ewt+3w/AUXP10QAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QMRg1H//4V1QglZSTTBRstlKye/i43oJWaK1Jk9pIokSs9MZ7QM9ZcsovPMOpmM27oPLDaLaxNy
 PGO/C8vyPnA4=
X-Developer-Key: i=jstephan@baylibre.com; a=openssh;
 fpr=SHA256:PPc8djUi3lnQXuiRHH4CZ/icbEYOsksrEsOV7pDEmZg
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 15:28:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253567

do_image_<type> inlines CONVERSION_CMD:<ctype> after expanding it, so the
host CPU count from XZ_THREADS/ZSTD_THREADS is written into the task body
and their [vardepvalue] is bypassed. An image built on a host with N CPUs
is then rebuilt on a host with M CPUs, even with a shared sstate cache.

The thread count does not change the compressed output (zstd and xz in
multi-threaded mode, which at_least=2 guarantees, see
XZ_THREADS/ZSTD_THREADS in conf/bitbake.conf), unlike the compression
level, so it is safe to remove it from the signature:

  $ cd build/tmp/deploy/images/${MACHINE}
  $ zstd -d -c ${IMAGE}-${MACHINE}-rootfs.ext4.zst >  rootfs.ext4
  $ zstd -c --threads=2 -3 rootfs.ext4 | sha256sum
  e2359338ac8527cced0738bd4684e14951bcf681fea4a47f746e9d7e1c04795a  -
  $ zstd -c --threads=4 -3 rootfs.ext4 | sha256sum
  e2359338ac8527cced0738bd4684e14951bcf681fea4a47f746e9d7e1c04795a  -
  $ zstd -c --threads=8 -3 rootfs.ext4 | sha256sum
  e2359338ac8527cced0738bd4684e14951bcf681fea4a47f746e9d7e1c04795a  -
  $ zstd -c --threads=2 -9 rootfs.ext4 | sha256sum
  689930bcc519b285da4594a978194007bcc1bab364d4e9032a4b691556bcf606  -

The same applies to xz.

The patch then remove XZ_THREADS and ZSTD_THREADS only and not
ZSTD_DEFAULTS/XZ_DEFAULTS, to keep the compression level in the
signature. Same mechanism is already used for DATETIME and
IMAGE_VERSION_SUFFIX.

Reproduced with:
bitbake -S none core-image-minimal under "taskset -c 0-1", then under
"taskset -c 0-3", then

$ bitbake-diffsigs -t core-image-minimal do_image_ext4
  basehash changed from 90fa6ab9... to de337494...
  Variable do_image_ext4 value changed:
  -     zstd -f -k -c --threads=2 -3 ...ext4 > ...ext4.zst
  +     zstd -f -k -c --threads=4 -3 ...ext4 > ...ext4.zst

Tested with the following:
Before the patch:
$ bitbake-getvar -q -r core-image-minimal --value -u do_image_ext4
        oe_mkext234fs ext4 -i 4096
        cd ${TMPDIR}/work/qemuriscv64-poky-linux/core-image-minimal/1.0/deploy-core-image-minimal-image-complete
        zstd -f -k -c --threads=8 -3 core-image-minimal-qemuriscv64.rootfs${IMAGE_VERSION_SUFFIX}.ext4 > core-image-minimal-qemuriscv64.rootfs${IMAGE_VERSION_SUFFIX}.ext4.zst
        rm core-image-minimal-qemuriscv64.rootfs${IMAGE_VERSION_SUFFIX}.ext4

With the patch:
$ bitbake-getvar -q -r core-image-minimal --value -u do_image_ext4
        oe_mkext234fs ext4 -i 4096
        cd ${TMPDIR}/work/qemuriscv64-poky-linux/core-image-minimal/1.0/deploy-core-image-minimal-image-complete
        zstd -f -k -c --threads=${ZSTD_THREADS} -3 core-image-minimal-qemuriscv64.rootfs${IMAGE_VERSION_SUFFIX}.ext4 > core-image-minimal-qemuriscv64.rootfs${IMAGE_VERSION_SUFFIX}.ext4.zst
        rm core-image-minimal-qemuriscv64.rootfs${IMAGE_VERSION_SUFFIX}.ext4

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 meta/classes-recipe/image.bbclass | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meta/classes-recipe/image.bbclass b/meta/classes-recipe/image.bbclass
index 36706ab5b2..4ce852ced3 100644
--- a/meta/classes-recipe/image.bbclass
+++ b/meta/classes-recipe/image.bbclass
@@ -459,12 +459,17 @@ python () {
         # This means the task's hash can be stable rather than having hardcoded
         # date/time values. It will get expanded at execution time.
         # Similarly TMPDIR since otherwise we see QA stamp comparision problems
+        # Similarly XZ_THREADS and ZSTD_THREADS: they depend on the number of CPUs
+        # of the build host but do not change the compressed output, so keep them
+        # out of the task hash (see their [vardepvalue] in bitbake.conf)
         # Expand PV else it can trigger get_srcrev which can fail due to these variables being unset
         localdata.setVar('PV', d.getVar('PV'))
         localdata.delVar('DATETIME')
         localdata.delVar('DATE')
         localdata.delVar('TMPDIR')
         localdata.delVar('IMAGE_VERSION_SUFFIX')
+        localdata.delVar('XZ_THREADS')
+        localdata.delVar('ZSTD_THREADS')
         vardepsexclude = (d.getVarFlag('IMAGE_CMD:' + realt, 'vardepsexclude') or '').split()
         for dep in vardepsexclude:
             localdata.delVar(dep)

---
base-commit: def7a72e6c33688619f567049194f6808b5849c8
change-id: 20261222-keep-xz_thread-and-zstd_thread-out-of-do_image-signatures-e2df8c783a70

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>


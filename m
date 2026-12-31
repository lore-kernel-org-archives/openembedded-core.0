Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36814.1798730561328743479
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 07:22:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pgHHwB9o;
 spf=pass (domain: gmail.com, ip: 209.85.128.48, mailfrom: toertel@gmail.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so53011475e9.3
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 07:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730560; x=1799335360; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=34eqpH26oO6Ml4BFfs8Jj3PwnVN9g510e+kCLrIp2zM=;
        b=pgHHwB9of0z+tpRnLJiuKtOTp7iRx6+No5g/tdgQIr4AR5EPQ0nvy5wo4uUDsyxLB5
         t1ftTmMOmBPTC6iVptPFWEVFJ3IQKlDrDhCJ/rrS7eNhD4xrIzmoTxjRCc3t6bOirq5w
         h/MrwlK27WBScwWf9dr4R3vA8W1T5hdlP+37XNLBtaphJ7idM/yIP220FO2n1tkX0eTP
         QP3cpE9LSw5Mwq+P+5Ayy6dwb6lErYlfznDk955oX8TtcYkj0g7MMsx31bpgR3WjbdU+
         KjQy6O5hPKIB0HxDrKOW3uNNUvIlPwg/t40s1M4wucZtKyQAHvYm7wZqQJp/gvrHo83G
         ABqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730560; x=1799335360;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34eqpH26oO6Ml4BFfs8Jj3PwnVN9g510e+kCLrIp2zM=;
        b=gdH2ECMcyqF7EiKOXwQ+RT/wl7dB5Km65/4n7RIXMql/bl7/fM8iMQd5RIb4Oio4nh
         zNi23/QNpIRsxyQm0NytcRiFsTK6SAVO2UoU/oT5yNCSR18lTH1tY/00ilhyHTLKOgWS
         7dK8xwyCF8pTu0vMRjtEDvmSD7h/iZElQqdWVIBC2QkBtS48rgDsLgv+vNr3mmBAmQUZ
         QFWqw7SG78igTHXx4QbH23k1Fkt11QFV65e5E6Jl0fKnFGqC7sFrzWabuLhjCLlUS+9d
         WD7cY4k/b8lqozI4qtX10Y/hjvRA0kyxeSunAWm2ER9jNQZ43vP9GPvSTWK/PaoV2gQ8
         JY7g==
X-Gm-Message-State: AB4q+uHEvG0SBpBBPxpeTWCZw2F02iwPqYtsPhZ64EYB3A93MvObFItC
	wipmnfJh1WJIgh0mrywfbjfbXqN2/nm3wSTYHX915SPa1J/bGhQjbKj3B6OOagA+74U=
X-Gm-Gg: AZFdTZeAR0dPymH3Zm/OO0fwYzgnWxzp0ykdwBxOfqjhiybBO6Vju6TYfLpiQtSnBvD
	3zkJWVX5xqdSXEnXewEIcFKJmxXitObAr3NjEVBeXn1xFIKO33+2SZU5RWWNqnOTKYd81qbat8d
	DUiXOAc6Cnh4fJu8lql7mfeaBZ4DF9LhRwEdiER0IFj1rcUfCziCK90gw8Lq/kwf7ZwpJltPtv9
	Rqo+0jpYC8HZQG6TkhR5l4kGebuVIRNbxa/dHL6BQFjHj9jXj5JDvh9I7iym99azyGqn2aYc8em
	k/HhGApUEBzGhmIoD3pEoGVADa+JKMijvOtZ0mcVieoQ+S8kCGAkePWdPb+L1/dG4pm3sAREGkL
	ZKBxQsNLKdXPIRIvnJ1TM2I6ku0pF1MpooFQdMJGXaiHbZ5nf1L6W/+Etdin3LvNNAndHZSWaKf
	vCfLURX7eMfc88m1NCa9iqcKfSKHOotj6qBbwTbj3gfabgB3efKL5Dn0mOgsgF0A9NpItq52c3s
	56Z3oo3IY05B4TUbAmLTz8j2aspEE+tMw7D6Fju0gN4d2AZWziU41wNioynVKeuVP5itAfEn0Qd
	byYj9fKIqsMTbH5rAtgqwguCRW+7w9+fgQsR+RBYAFpqZ2j7visSnwm+61RbNg6E6Yk5BncdFPT
	x6anHMYgHoT1+7BsQJv91gk8FDvyAw/Qo0QvRnrYMvNu08aMK
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr477965135e9.34.1798730559515;
        Thu, 31 Dec 2026 07:22:39 -0800 (PST)
Return-Path: <toertel@gmail.com>
Received: from ThinkCentre.fritz.box (p200300cfaf2d1c0033e0c3691bc9bde0.dip0.t-ipconnect.de. [2003:cf:af2d:1c00:33e0:c369:1bc9:bde0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm949020295e9.12.2026.12.31.07.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:22:39 -0800 (PST)
From: toertel@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Ricardo Ungerer <ungerer.ricardo@gmail.com>,
	Mark Jonas <toertel@gmail.com>
Subject: [PATCH 0/5] qemux86: make audio work with runqemu
Date: Thu, 31 Dec 2026 16:20:52 +0100
Message-ID: <20261231152220.1603608-1-toertel@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 15:22:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253878
Content-Type: text/plain; charset="utf-8"

From: Mark Jonas <toertel@gmail.com>

"runqemu ... audio" currently gives no sound on qemux86 and
qemux86-64, for three reasons:

 - runqemu selects the backend with QEMU_AUDIO_DRV, which QEMU no
   longer supports.
 - The machines emulate an AC97 card but recommend the ES1370 driver.
 - The native ALSA library in QEMU does not find the host's ALSA
   configuration and plugins, so it cannot reach e.g. PipeWire.

The series uses -audiodev, recommends snd-intel8x0 when "alsa" is in
DISTRO_FEATURES, adds selftests, and points QEMU at the host's ALSA
setup. A prerequisite change lets the OEQA machine decorators accept
multiple machine names, so the audio selftests can cover both qemux86
and qemux86-64.

Follow-up on the 2023 series
----------------------------

https://patchwork.yoctoproject.org/project/oe-core/patch/20230104121808.1065203-2-toertel@gmail.com/
https://patchwork.yoctoproject.org/project/oe-core/patch/20230104121808.1065203-3-toertel@gmail.com/

 - KERNEL_MODULE_AUTOLOAD is dropped. udev loads the driver on its own,
   as checked on both machines with sysvinit.
 - The driver recommendation now depends on a distro feature, but is
   still not tied to the kernel configuration.
 - Bruce suggested moving the QEMU sound options out of cfg/sound.scc
   into a small fragment enabled through KERNEL_FEATURES. This series
   does not do that. It changes no kernel configuration and relies on
   the existing cfg/sound.scc to build the driver.

I suggest first restoring QEMU x86 audio with this series, then
considering the kernel configuration refactoring separately. This
keeps the functional fix and the broader refactoring in separate
patch sets.

Compatibility
-------------

 - runqemu now creates an audiodev with the id "audio0". Layers which
   set their own QB_AUDIO_OPT should add "audiodev=audio0" to it.
 - Distros with "pulseaudio" or "pipewire" but without "alsa" in
   DISTRO_FEATURES do not get the driver recommended.

Testing
-------

The guest images were tested with Poky and sysvinit.

The test image starts the tone with:
   speaker-test -D default -t sine -f 440 -c 2 -l 0

 - "oe-selftest -r qemuaudio
   runqemu.RunqemuTests.test_boot_machine_audio" passes on qemux86 and
   qemux86-64.
 - A test tone was audible on both machines without explicit guest mixer
   settings. On an Ubuntu 26.04 host with PipeWire, both initialized
   Master and PCM unmuted, and a 440 Hz signal was captured from QEMU's
   host playback stream. Other hosts have not been tried. The selftests
   do not cover audible output.

   The test image starts the tone with:

     speaker-test -D default -t sine -f 440 -c 2 -l 0


Mark Jonas (5):
  oeqa: allow skipIf*Machine decorators to match multiple machines
  runqemu: configure audio with -audiodev
  qemux86: recommend AC97 driver when ALSA is enabled
  oeqa/selftest/qemuaudio: test QEMU x86 guest audio support
  runqemu: use host ALSA configuration for audio

 meta/classes-recipe/qemuboot.bbclass          |  7 +--
 .../conf/machine/include/x86/qemuboot-x86.inc |  2 +-
 meta/conf/machine/qemux86-64.conf             |  3 +-
 meta/conf/machine/qemux86.conf                |  3 +-
 meta/lib/oeqa/core/decorator/data.py          | 23 ++++-----
 meta/lib/oeqa/selftest/cases/qemuaudio.py     | 51 +++++++++++++++++++
 meta/lib/oeqa/selftest/cases/runqemu.py       | 11 ++++
 scripts/runqemu                               | 39 ++++++++++++--
 8 files changed, 118 insertions(+), 21 deletions(-)
 create mode 100644 meta/lib/oeqa/selftest/cases/qemuaudio.py

--
2.53.0

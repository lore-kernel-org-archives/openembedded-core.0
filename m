Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2488.1798747741882310221
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 12:09:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LznXT5zt;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so14729857eec.0
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747741; x=1799352541; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l3zC+UNvxPBWBFHXddlz47+nipWdNen1epz46VaoqUo=;
        b=LznXT5ztPyKvHGbCqEYlywLFE+XLgOJ4fvOtLGMSkHDZT2alIsunWpHBKtMazesfIT
         yCl466wyq+Bs9SzynzoXsG2/9O35f8EfyidPRFPLlys5meEMBlizl1TBNfi6F4iAgg+f
         M7naAoPUXlJQ0I+fIv5i9WZc4M600qTaliEn7LvmDG6KfrP+bS4Lk+DNNQi6J52CKv89
         ei2N3XaF0bVOysrpWW4D4IDrZK5WZTFwhBLreZPyfS6ehu2A0vrpHhdCFbcIKJVsAtGx
         7VoO7OEsF62ATyOs+aTZ0O1LruBaYBbFWDuQxN1Cw7IDPE/6lahylI2jcEIj7QG7y5fL
         g5bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747741; x=1799352541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l3zC+UNvxPBWBFHXddlz47+nipWdNen1epz46VaoqUo=;
        b=pLoZdjV3VlL/HH9K3WGEV8jzRmP2yiWb11doNwsD8rFfmXuB5qPKUjVmV5iuT1Z4J/
         P+FCQTXJ76MPzmvMO4Xds7jw+Xz/0dgCPbDrGMsSjw0RKq83bJn3RB4U0rBS0wXnlV8g
         7hDH0k6eAzfA+oJ60swiKZHv/vjXJyPQB1REyAwjn3C8u5CZOeljLIkteXtCb56Gc9+L
         aEhGDTJV1wER/XndVx65J1Imr8izbmWrTcdzgfTJsNT3WgcFRW8jLLdZfnTLoWNCDr3v
         v7bE56sgrfaja3j9xLmjfeMPVTy1zdyB5ZPGXpe2fUBd5zV2rJkZv0wZm5uCGHfkoqQ0
         RRJw==
X-Gm-Message-State: AB4q+uG4x0W1fzLn6oculelq2qls7lmMKPbefHUJ9XlQIsIBiIenRVRy
	KfePYLu1RpgPRrWvRgYQQgHsnur1ClJT30cgn6hiloxnCYhCyAsxmttssum+AYpO
X-Gm-Gg: AZFdTZecjw3I7qsQytI/FwF5pelDLN7zvmlzRCjs/SmR2bNzVSEt0lfW7ZD3o/Lna/g
	lBOP0qUMhPu26hmdzZnsMcq1RTKF5GIgzM1+LbAoiOUKTroPbBsR9E1XiMp8RLaPACaJxPM9ceM
	qRTEmRStOxEEkmOiLvkJli0nxykE9ZfmNpVtbl2hdTqnDkJb6qCte4zBiOcMY6+uosepPbC/eze
	LOYc/uTNGXPFjtHV2VRuxvqEGW+3pUz8wSbhSX27i7Eb0Cw7ThdfDSQ9nFonkQUuaGxRwxHt56w
	xoekSpDJZGi80Vvsx1MOvQxyA5gzuncW6aDrjB0E8i0jm1JS0dHPMIsfBv3NpxOfWlKFHWVnqZZ
	FHWUpn6CEHts+PWD2jKgQ3s65WAAL0wXUifY7rb4ak+2ZpfNUThzUKs4clwNEw669scAkCWAg+a
	RpUtIYqSyX+TV95li4dvx0wvEO9YtSTJTBbhZfVCnaaTrCjlX6nTkg7WbXvfNasfqdKqqIMNeZp
	uFYyfyh/olAeOcR+qBCJJflOGW7LgOStpu5pxK3KN5HHxVrPcX9A7CfV1qCSKlR8wVHurmCSEvk
	Xld0hLn76NDHKyBcg+wtf/sHWE7OC739jKT3SySuRwNTpKjzOYtaUV3cIfy3cKUPzi/icbTxlbU
	vBFYtQ3WrbV40Jkj94GbURnAYPytSPE6a52u9zS03k08pTRZVPS6/D1wPC5tRWyXeZhjtQ0Dw8v
	3vwqbV0i06U3YqkVPsFLQS7s6N1zy9jvfY1qSvQmBsiBM4bu3XvV6GOAi5be1pjD1WPBW7ywUnX
	3CG68ksbv50TQ1O9ck3
X-Received: by 2002:a05:693c:62db:b0:38d:2baa:fd4d with SMTP id 5a478bee46e88-38d2bab0088mr24003225eec.22.1798747741180;
        Thu, 31 Dec 2026 12:09:01 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm67417834eec.26.2026.12.31.12.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:09:00 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Otavio Salvador <otavio@ossystems.tech>
Subject: [blacksail][PATCH 0/4] Fix world builds without GI data and on powerpc64
Date: Thu, 31 Dec 2026 17:08:54 -0300
Message-ID: <20261231200858.2854040-1-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 20:09:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253889
Content-Type: text/plain; charset="utf-8"

Please consider these four commits from master for blacksail.

On blacksail, "bitbake world" fails for machines that do not have GI data,
for example the NXP e5500 and e6500 machines in meta-freescale, where
qemu-usermode is not available. python3-pygobject is skipped there
("GI not available"), but gstreamer1.0-python, blueprint-compiler and
python3-dbusmock still depend on it:

  ERROR: Nothing PROVIDES 'python3-pygobject' (but .../gstreamer1.0-python_1.28.9.bb DEPENDS on or otherwise requires it)
  ERROR: Nothing RPROVIDES 'python3-pygobject' (but .../python3-dbusmock_0.38.1.bb, ... RDEPENDS on or otherwise requires it)
  ERROR: Nothing RPROVIDES 'blueprint-compiler' (but .../blueprint-compiler_0.20.4.bb RDEPENDS on or otherwise requires it)

On powerpc64, packagegroup-core-tools-testapps also fails, because Go does
not support that host:

  ERROR: Nothing RPROVIDES 'go-helloworld' (but .../packagegroup-core-tools-testapps.bb RDEPENDS on or otherwise requires it)
  ERROR: Nothing RPROVIDES 'cgo-helloworld' (but .../packagegroup-core-tools-testapps.bb RDEPENDS on or otherwise requires it)

These commits are in master since October 2026. The yocto-check-layer
test_machine_world test of meta-freescale fails on blacksail because of this.
With the four commits, "bitbake -S none world" for p5040ds and p5040ds-64b
gives no errors.

Luciano Dittgen (4):
  gstreamer1.0-python: Skip when GI data is not available
  blueprint-compiler: Skip on target when GI data is not available
  python3-dbusmock: Recommend python3-pygobject only with GI data
  packagegroup-core-tools-testapps: Drop Go tools on powerpc64

 .../packagegroups/packagegroup-core-tools-testapps.bb    | 3 ++-
 meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb  | 4 ++--
 .../blueprint-compiler/blueprint-compiler_0.20.4.bb      | 9 ++++++++-
 .../gstreamer/gstreamer1.0-python_1.28.9.bb              | 9 ++++++++-
 4 files changed, 20 insertions(+), 5 deletions(-)

-- 
2.54.0


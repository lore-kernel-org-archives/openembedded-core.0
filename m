Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20498.1797019510437186006
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 12:05:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=To+Cpoar;
 spf=pass (domain: gmail.com, ip: 209.85.221.174, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f026820b37so343433e0c.1
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 12:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797019509; x=1797624309; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m8AufR3w/nwG6lUqt7j/CsS74Z2/JzzPni0/l/kvNZY=;
        b=To+Cpoar9xBafLuOGhhgP/EiBDlP3uhxVmsO3Ruq750Sdgp9HpOT8OaNpS/e0wlkM8
         kNzbmA02hWRTuMRtShQh1v2h7dJ4Pw+tjqq9k0p02g28eJeJrrYOgseipcghLFb0rTpa
         q+b8nH50SqDagy/esDclXoVEITJiY73OoPvspqm3ojOgqKrNJKzIeZH1YghCSokAK48q
         /FjDA98Iwhj4fko8zcNIXxRmRYAbuvE3ZUBfdg1cDm/JFbL1/ZfECY1s2sEuP5kxuOkO
         ukv7VDKdVve8AZvpTT9k6ZIP/aGwtKms6QYBA/Czx3/6QPyA8ETqSSX1ZRfeE3wtxxvW
         eBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019509; x=1797624309;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8AufR3w/nwG6lUqt7j/CsS74Z2/JzzPni0/l/kvNZY=;
        b=UzMoPlrQgZP5z7toIyMQAJm4PVnJ+aURL2EncKw07gWQ2EilwZGk5Az7PYE2CAbIGW
         NI45UZ7jPLlpx/oPIoXJaCjW0Tburuqe35+Npv84ZJSHt+UKXV1EiwrFsdVtT9zCQWcM
         iFXhSC+Y3IAe3q5ZVVPUNKQ8+8RHtTLF6pgat0ufWLNz8UERjk0puliZkNIF1uAw9T4N
         1JzS4CP/DyL3mYelEgRK4BvVa3tZVwaV/+Mfsct5o5IPoVHRQWpGrPAFN6OGNGy0PD7x
         7qqtM/5LFSO3n3uXYBcVJZLoMuUWjv9L+5lS9ZKiMIiuX8/3F8Xr8bhWVg6fOL0m0Oo1
         fXzA==
X-Gm-Message-State: AB4q+uG8rIZXBlk9C9rfxMx2Cz00oGaHSpa13FnDYlj5RRmw7YGJXPUr
	tArd0Eq4btvXpQKQop5PbfZJHH5c7Eicrjl9schMSqkFLrRkAdsu3K8MbeX8xXuPQdE=
X-Gm-Gg: AZFdTZecr/Phc8xyJbhHWIyBqj9FgKUa9CjcJC+5Uk9qgyjB697rmB6LByvYaW6qpuc
	EMYALpFWQFfaLxDarxuAfuJBUWEGkNcib+uEpnpKgpeKQLGuniGPX/ScSJIQiKTPCmEckSu4Xwu
	ZauOx2rtdsHCupdhwxUitnD16JeqDcExUgRAaflKZ5vyZY7myxpUpNmDCWj0ZMdlyXm2CdMdrz0
	LvzcLwIDEw8wuqB4FtwoXZsWbvp4Q8Yzzs/OenQj1NDz7PPFuMTm915d8tO2fgngYgjkTPQAXn/
	frHbXAixtgGDWmf/X0vrEYIDQqW5AuSLE26822E3Wn+pEtqZ+GdxBMUlIXiUeoEVEwgOmx9hHQL
	vvJWoht5tP0L12wdmnsfFD9GaBlTK8Bbwl+wXwuy3Xxyp9PLeO4fYbkRZF6CRrO9TxzTlrUSNKI
	RhqtVMIv3qmjz5KetN3Tuvjxn4jp5d15knZs4osWUBAM007CXcbvzv2BTlspzbEidUNn6m1vRG9
	wwNt7a1Xrq5frpUN62kJk0KVzqyP8BflZTgk0I0yvvuGz82nGKP9J2c1vnhWF+JjIqiou8YeTSE
	OoRDA3L2pT/NjWAhqnqhswwGi4ujiYXKN294ZxtSaloO7M5sbOqRIELRlqheWkYZQJEtH9j03kP
	rKVQWsra4oQ7CST9YKlxmTxM0PmX100m1imAc4Dg2HljNPTVpSWJ4m/NGn2nJnAUc8bLw1IUPTW
	jhznZANJmGTCLjeNyKUhJD8oPPnnVnw/j7RQhESKtPJ7iPnQsIG4qTvb8MNhwPLyC6
X-Received: by 2002:a05:6122:1d10:b0:5ea:db3c:4a3f with SMTP id 71dfb90a1353d-5f0674916f9mr3491468e0c.2.1797019508822;
        Fri, 11 Dec 2026 12:05:08 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c3d2b2csm138911e0c.1.2026.12.11.12.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:05:08 -0800 (PST)
From: bruce.ashfield@gmail.com
To: richard.purdie@linuxfoundation.org
Cc: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/2][scarthgap]: linux-yocto / bsps -stable bumps
Date: Fri, 11 Dec 2026 15:05:05 -0500
Message-ID: <20261211200507.2876217-1-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 20:05:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252679
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Hi all,

Here are the next to -stable bumps for the scarthgap reference kernel.

Bruce

poky (2):
  linux-yocto/6.6: update to v6.6.164
  yocto-bsps: update to v6.6.164

Pull requests:
  poky: git pull https://git.yoctoproject.org/poky zedd/kernel

 poky:
 .../recipes-kernel/linux/linux-yocto_6.6.bbappend  | 12 +++++-----
 meta/recipes-kernel/linux/linux-yocto-rt_6.6.bb    |  6 ++---
 meta/recipes-kernel/linux/linux-yocto-tiny_6.6.bb  |  6 ++---
 meta/recipes-kernel/linux/linux-yocto_6.6.bb       | 28 +++++++++++-----------
 4 files changed, 26 insertions(+), 26 deletions(-)

-- 
2.43.0

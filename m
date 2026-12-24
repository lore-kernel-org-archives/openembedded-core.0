Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16829.1798147831927263969
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 13:30:32 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: gmail.com, ip: 209.85.128.46, mailfrom: thomas.roos.1983@gmail.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso23077185e9.3
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 13:30:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147830; x=1798752630;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nfuoQPPIAbOimM9t1kiTYFy5rbta6znF6vEybm2oME0=;
        b=LwAQTyvcZZYmEWgNhXcFj2+A9hNgaUZh3S4roEzzZMyDs1E2arUzjcGdqv51JrZccy
         WF5bKv4MZZYpf+yqyqD+5mM5OVKzLAWoEcJMWtODPl2AjGca86OFf96lXCl8ouZpBShA
         kz7yL3rjmI4NO1KOFavykRp7zZrbNPaA/BkmWgfaubIWVLtCQw/nQ5vAvrWhoB661FOT
         rcEcofdlRuZp76wqdr8WSnbAF4nRAjuDU9dRc5ybu7xjSs5l/qWrsfeZcuEFFrUYuyRf
         c92DC6w7Avaq9sWWkxwImspTiHoWvKmZVwIDgUIJuCADik3evz6vrRc0qh4lu8zCGKWn
         ee/w==
X-Gm-Message-State: AB4q+uHU69ZFN3qIHC2mp5njLR4Jh2BWv3kMdK2Op1fCeP5DZSQ7v4cN
	ma/rj28ur0rTxzDStvMTCWCKWXYm9Tnzf5Z1JVBNK2RCdfDxKNqdeA+2
X-Gm-Gg: AZFdTZd9oGvS32NZ4uU5wk9sC/et8L3Hgzcml8owWUh8hXpt6ixeQE1Eg2loJqqRWMC
	jv63QL5wUFs/E/8fnqRnwlrZa67so5ZLmnsqhxIIbxKjcdcrrJGuHIQXVgIqSu7hLBUyRDfODyB
	thA0oq7VQ7cRyRgocKB3sUCnXZF9Gf9wnqNEBpgduNSo4yuKGCGgBFCIx202+zNwFCYtq+7jR1C
	9Nh1TaV0MHuL0iAfMWW3VlL/tsN0gKHyi/61dgvi0zRpYQIinPTb2mjN14MUf84Z+YhHJPrVZQ6
	CMpbhqaiA7sWeHHN/d3FQf0sMb2Mz32/516UPDAheRhTtlC9fNB6uIZ6yUB43WKA0RdPbOKts80
	E64y3/E3EyC/FPjY/kfPEb18+dq7auzXSqWft9n/68bMwgn/WPc83IucgiTvFOsQLYFFHGydHts
	nvzRrSVW1QWRTVo5glIhawcoOyRUhFYQ59/tnAyzG10m6UoLwrXZFIgDRYmQUoIJfA1y8XSRhQ/
	uoqNXRad9RW2YTwa5jyL0mGhBjZSlLj1Rd+saMDv7r0cbmql6lDGt1V3ROrqndJQ3oXe3xJ/v8R
	k6uWtGzuRTgKo0Md1zozEAHSrEE01D8i4Nnevg2H5lWZn8nT+4CsyyWbajKJtfLMgX3fGMYoyoP
	x26WktIz/+b3TWaJpyWIrox1UKKCAtf5GD0kEKWo1oPaVPxJgB3VdhCKmNMwDYagKWilFKhHJkA
	4l6sMKSER2raWc+bWiRoFMLz9sNt7MVYAvww==
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr172942995e9.14.1798147830308;
        Thu, 24 Dec 2026 13:30:30 -0800 (PST)
Return-Path: <thomas.roos.1983@gmail.com>
Received: from [192.168.0.22] ([2a02:810d:ae08:d00:49ed:8b87:61b7:5501])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm399904655e9.15.2026.12.24.13.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:30:30 -0800 (PST)
From: Thomas Roos <thomas@roosesweb.de>
Subject: [PATCH 0/2] volatile-binds: order two more systemd services after
 /var/lib
Date: Thu, 24 Dec 2026 22:30:28 +0100
Message-Id: <20261224-volatile-binds-order-v1-0-51e63c4a97c0@roosesweb.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMSwrCQAwA0KuErBvojB/KXEVczCdqpMxI0hah9
 O6lunybt6KxChsGWFF5EZNWMYDrAPMr1ieTFAyAvvdX5/2ZljbGSUamJLUYNS2sdHGDP6XY5zg
 wdoAf5Yd8f+3t/rfN6c15Oi7cth38sQbXeAAAAA==
X-Change-ID: 20261224-volatile-binds-order-51823ba0ca8e
To: openembedded-core@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, 
 "Claude Opus 5.6" <noreply@anthropic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798147829; l=1467;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=PbKaS8CN72LrAP63CRTKSFW0XccqqeEb0aoVr3nIs1Q=;
 b=Nb/FIeYciaj5Qpu+Tkxsvfx94LB22GkeQzP08vqF51sA1OvwBh3sBDrg0DgvlzYV7i20Tu9Pc
 p/y6DvYMSXqAnSiQx4K6t4lyZa1n6c5ON41HLpBB5cqjNHfXPzQDobZ
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 21:30:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253658

With a read-only rootfs, volatile-binds mounts a writable /var/lib during
the start. Two services of systemd write to it earlier and fail:

- systemd-networkd-persistent-storage: in every image with systemd,
  systemd-networkd and read-only-rootfs. "systemctl is-system-running"
  says "degraded".
- systemd-tpm2-setup: if systemd is built with the PACKAGECONFIG tpm2 and
  the system starts from a measured unified kernel image.

The recipe already orders systemd-random-seed and systemd-timesyncd, so
these two are added in the same way.

Tested in QEMU on current master:

- Patch 1: core-image-minimal for qemux86-64 with read-only-rootfs. Without
  the patch the service failed in 2 of 2 starts, with it the system state
  was "running" in 2 of 2 starts.
- Patch 2: the same two entries, applied from a bbappend, in an image with a
  signed UKI, a TPM 2.0 (swtpm) and PACKAGECONFIG tpm2. There
  systemd-tpm2-setup finishes, and no unit fails.

Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
Thomas Roos (2):
      volatile-binds: order networkd storage after /var/lib
      volatile-binds: order systemd-tpm2-setup after /var/lib

 meta/recipes-core/volatile-binds/volatile-binds.bb | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)
---
base-commit: 176ee54aaf44248135a8e87238b8553f54318f36
change-id: 20261224-volatile-binds-order-51823ba0ca8e

Best regards,
--  
Thomas Roos <thomas@roosesweb.de>


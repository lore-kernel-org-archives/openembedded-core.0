Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20418.1797019187301736236
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 11:59:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KwOgcxu8;
 spf=pass (domain: gmail.com, ip: 209.85.221.173, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f034f191cbso712939e0c.1
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 11:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797019186; x=1797623986; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVV+C1sHK4KCWRQ0oJFIyHR4jHhRpM6m7/Ut5WgnDxE=;
        b=KwOgcxu8khRmFKF54wijHfu32UtuhTTCeWQI2U6YUtSNkcwCm+WCBKIMyXN8oMv7J+
         YCnAgjN1tarBB5lpq/Pk/Po1MkERh6kLVRH0GrTOsjzGYF/M3zjcYwwXFajJ4FZByeJT
         T5oRdZsP65drcZGw22WfBu4xgCrmCSKgV7p2r2iwVAY7fzaMiV6S2RJBOESbIu/AUp8R
         2rK7FCXvGljsAmKRbhpQo5GpJcYds4f/rmAHN3N6ZxN30yYd+9Db8CriJ5LU1TZma4yd
         FjYgD/ihS5//Iy865ME+NJY5R+x39mQcg7TGBaEW/s8XpxHEDat6OosqEKRsz+tZdjqh
         WGgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019186; x=1797623986;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVV+C1sHK4KCWRQ0oJFIyHR4jHhRpM6m7/Ut5WgnDxE=;
        b=NEj7ewj9udv+B802BJZEKrKryTJCjRWsY/1D5sBONQVyyIvTMNLIYswz7q2VDMLwNt
         l5JJaZqBhOsu+9e3byuPrgbhesExNo8TR8G5IZXAaOnkAWkIEUJIi7Q5O9/26WaNlJ5X
         oPFHb5J0mwXtuuQ7rh3wnrDBdJsZh4WIa4oMWNkZ9SL0Ni9xP/1rKMYF3koY7KK5HSP9
         +4zp5cwYaqkwOsX6dAkjBtPdXDhxvbYrE5S2ZVux1OXHeSMRqUTDgt6nkjbkv079XgWR
         6gszlZYFUE7FnQPk+H40XnA6mUU1lmZKfNBHxkPCaiDEvEe0IZ/gauo+p+TLUHOXcmmA
         ar6Q==
X-Gm-Message-State: AB4q+uG+Ia1KoW1FDFQpC/Xh8yhTDDua+o2uMsg0XggpcAC2onPChgSO
	53OUmEHC5ZP1O/3AYoD/wTTt53Za7ZT0bGo0aruoF0U+Apey1/5xFp6JbJImQ2f2jyQ=
X-Gm-Gg: AZFdTZcmZESVaSUIY/VpsmLmKWrwVHHC/YCjy1FGzuZrzSegw39InUHffyEgpQZlR4+
	OUDvt6lnYLHhFaB/iPkuluVpqxE8Po61Db5QazzWEWuYVBmUmk6BnV0rsLKoLy3LNcGPBL4J5rX
	qARp1zYNB2koVpZej/dM43gVomfbUXmEgk+bhP9NTnNzRYQyX8L7j7unlXu2l02QpBw1UurJSzP
	S+GFiS+Ggq2Fx4RRF7hBHMSTLim2yUi+H8XwnncnW+JfZfsL98n399M7Vd7Yrt1vvSPyaFKVSx9
	Ak4rTuwbHr2K1WuQBvUSKqzf9m/JTrVJ1v2OI7PifwzEL8Gv9CQnds9iSUS4zx3Aj6o2Eo0/jKW
	VPrBr5xi3PCYjUjwuI9vzk0h1E5ATULqKav8/gk5/9KnbVIvouV+kndyLO520DxQMePzMb9L8Zh
	WRmcXHiz9wb04Q/12kApKPw5uIn8p6quw9nYQPbpJvQOOSkq9Pnztez1oZbmLsp60/8go/TTlmW
	KaBydRagb7u++NWWsEltV4Ug9NnMeHrNS8e/EhO4SMmOKTRMyiVrew1oUbnZ5PRs/GR+fGVmnL7
	c7CFjguzLkGBY/0nDrLRtR0JXYfLGyflZ9NkEnNhIyJBjy5UZ1NyKxg5EAiq2+uxkBgdneT9hJ+
	0Z8XNUov/Ox2EIPQQ7mZyS1IlD9DbHYXgwSO8S/KavfbSyLtw77DizqQLws9tvtcZggrQvu/us5
	+952DJATU93vZJXjuV0GuyW6Z5t0R4gjDYAuMgHlfEKq0=
X-Received: by 2002:a05:6122:c2c5:10b0:5f0:2b92:8ae5 with SMTP id 71dfb90a1353d-5f17ca8294dmr78392e0c.19.1797019186059;
        Fri, 11 Dec 2026 11:59:46 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c5e9f27sm114366e0c.8.2026.12.11.11.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:59:45 -0800 (PST)
From: bruce.ashfield@gmail.com
To: richard.purdie@linuxfoundation.org
Cc: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/4] linux-yocto: consolidated pull request
Date: Fri, 11 Dec 2026 14:59:40 -0500
Message-ID: <20261211195944.2875453-1-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 19:59:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252674
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Hi all,

Here are the bumps for 6.18 in master.

I'm starting to prepare for the next release kernel, plus whatever will
be the next LTS kernel (either 7.3 or 7.4). There will of course be
an associated libc-headers bump.

When those land 7.2 and 6.18 will be removed from master, but I'll
continue to update the kernels as long as they are updated on k.org.

Again, a single series across oe core and yocto-bsps so we can easily
see that all the parts are there.

Bruce

openembedded-core (2):
  linux-yocto/6.18: update to v6.18.65
  linux-yocto/6.18: update to v6.18.67

meta-yocto (2):
  yocto-bsps: update to v6.18.65
  yocto-bsps: update to v6.18.67

Pull requests:
  openembedded-core: git pull https://git.openembedded.org/openembedded-core zedd/kernel
  meta-yocto: git pull https://git.yoctoproject.org/meta-yocto zedd/kernel

 openembedded-core:
 meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb   |  6 +++---
 meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb |  6 +++---
 meta/recipes-kernel/linux/linux-yocto_6.18.bb      | 24 +++++++++++-----------
 3 files changed, 18 insertions(+), 18 deletions(-)

 meta-yocto:
 meta-yocto-bsp/recipes-kernel/linux/linux-yocto_6.18.bbappend | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

-- 
2.43.0

Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36998.1798730562118568440
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 07:22:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xmaoarEN;
 spf=pass (domain: gmail.com, ip: 209.85.128.43, mailfrom: toertel@gmail.com)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so73013085e9.3
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 07:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730561; x=1799335361; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4pfvyfL0/AnqDCZYyvRWXSXhAk9ro//LxaWAP9jIqw=;
        b=xmaoarEN3ot0mSEXC4jH64clLycV98DmdJIIyKYXjB5876i4Dg6mgaQPgYpmfmwEBa
         Ou9i/+XOwSfAt4GImKVmM1Vq0VUvROAQ2w+wukd+ou6L0ElBiA9LlaNMSzM4ngoacDd7
         AJ2gCHiLBhBkhiFJwM2gjCoo4Nq7M3ex6SBMwbRwHW6y4tldiYKuOeGgXvOPRWZUiRtv
         drWZRwNYz9NJg6wEVraN7rQaHtUDOUzkP4914erecliTt7VB1d6ROH7YksDvOUGhdgvg
         8yNRieMCjG/0TPuI7hzdqEG6/3vCG9W8W0KzVbgP1Vq7h7PpCJvQT6v/qfP2RZ4fTVpL
         bNcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730561; x=1799335361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4pfvyfL0/AnqDCZYyvRWXSXhAk9ro//LxaWAP9jIqw=;
        b=bRSW3D0ZTZKIn9MhqnBTsyqfIZ9LT5l83NgKyBY1tfUeHGI3uGM1cCzaP3eLzaiAY9
         p6RQlNvuQbgrLwhCW8o81Fjw2SAMJL2ExF7rigJhgbyD/knpP9AOWaS5S6AE++ZOTtaH
         rGjhX3xuovJf2OqLzIphrCAYbCRL6nZM9wOdUQ6cfGCxQ/XR4aheBjFt7ZqXrmqNaNd0
         9k2tV2nkPhyXKLDTVybGda0ONB6RdAv/0xkk9tWQRzz/grJNKwWaRiiqk5Ag5wbRDy5g
         XrwxdRVYzMyp0RK/uf85IkugLG7IiwPqeHw41EASAR9Fjx3z2Pq4arVh+tyNwoYVpIRo
         VBCA==
X-Gm-Message-State: AB4q+uEt31J+jickzL24I/6F+OT0R49Uog2+82cyHr4G/bsW2j45/4m7
	nIrzMwlK0bKv7H7UtUOc1DXoxTDG8JzvV7xRa9g9igHOa+fYO9SBdHmWjbvIFiA4iAc=
X-Gm-Gg: AZFdTZeP4YxR4ATRBJV7mGEbrMCZeTsb17Jd7SqV02wMjv/rdJCRuZ+wJKMyxGUeLKg
	l8TFXVVvmojA8C0hZ0RfZhemr1tQ+o12vON/OiVTBpslIErT6KOm96yrXUiedj29GHkuY+SSzIC
	MYAEkvO9v4R7xTWSbc0iRWt6sOLj7Dq8tRIK0JWtOmphO86OtGs1Et3mrSxbe38Tk8C2UuyN1do
	PhgrpcyWj+WJfmcSl+FvMqFwpbImGt9f5JbP6Q8MX8r3DumVJAObKYK1znKLPip5WBsjL8Rej3V
	5XgsyUuxC2G96WyeGVkIoJGAIIzkV2s2o/4phrkjfJha3kcXWVTsV/D/IS4HTz2Y3ezXhQuk5tO
	c4ed7Wd7P+MEfA9KX4zOpvjLnLUTLJfiyBUzKbBzLFwzHSngh/mM9IMPaihCprI5hjHOy/SgyYT
	a92/2fVwm/9NUAdugxaR8rE5QfXrg3vchWWxsUKQlLPIlfk2mwbi7aA+Dlgh0HkvEVanVFTSorY
	Q2eAqtDe3mZ1EZA9vX8gyKpMsCWb6ORXwYdo3kih/1jHzm30ACpb10gE8snC8d/9dpF3Jg+45MT
	rtE7nsntQ68xYBFr91fY0YWOOQIKaSLb28gJXfr6sYuHSK6lpEcTpYFAXn0Wgay6v7PgL8c0TCO
	9i/XcDAIug0s+08Zj0rVzXuMe6o+m8lAE3aIwo3TMun4kP4OZ
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdcf8c0371mr388480855e9.12.1798730560604;
        Thu, 31 Dec 2026 07:22:40 -0800 (PST)
Return-Path: <toertel@gmail.com>
Received: from ThinkCentre.fritz.box (p200300cfaf2d1c0033e0c3691bc9bde0.dip0.t-ipconnect.de. [2003:cf:af2d:1c00:33e0:c369:1bc9:bde0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm949020295e9.12.2026.12.31.07.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:22:39 -0800 (PST)
From: toertel@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Ricardo Ungerer <ungerer.ricardo@gmail.com>,
	Mark Jonas <toertel@gmail.com>
Subject: [PATCH 1/5] oeqa: allow skipIf*Machine decorators to match multiple machines
Date: Thu, 31 Dec 2026 16:20:53 +0100
Message-ID: <20261231152220.1603608-2-toertel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231152220.1603608-1-toertel@gmail.com>
References: <20261231152220.1603608-1-toertel@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 15:22:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253879
Content-Type: text/plain; charset="utf-8"

From: Mark Jonas <toertel@gmail.com>

Allow skipIfMachine and skipIfNotMachine to accept a sequence while
preserving existing single-machine usage.

AI-Generated: Uses GitHub Copilot
Signed-off-by: Mark Jonas <toertel@gmail.com>
---
 meta/lib/oeqa/core/decorator/data.py | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/meta/lib/oeqa/core/decorator/data.py b/meta/lib/oeqa/core/decorator/data.py
index fddedfdb4b..3810273e1b 100644
--- a/meta/lib/oeqa/core/decorator/data.py
+++ b/meta/lib/oeqa/core/decorator/data.py
@@ -18,14 +18,14 @@ def has_feature(td, feature):
         return True
     return False

-def has_machine(td, machine):
+def has_machine(td, machines):
     """
-        Checks for MACHINE.
+        Checks if MACHINE matches one of the specified machines.
     """

-    if (machine == td.get('MACHINE', '')):
-        return True
-    return False
+    if isinstance(machines, str):
+        machines = (machines,)
+    return td.get('MACHINE', '') in machines

 @registerDecorator
 class skipIfDataVar(OETestDecorator):
@@ -144,14 +144,14 @@ class skipIfNotMachine(OETestDecorator):
     """
         Skip test based on MACHINE.

-        value must be match MACHINE or it will skip the test
-        with msg as the reason.
+        value must match MACHINE, or be a sequence containing MACHINE,
+        or the test will be skipped with msg as the reason.
     """

     attrs = ('value', 'msg')

     def setUpDecorator(self):
-        msg = ('Checking if %s is not this MACHINE' % self.value)
+        msg = ('Checking if %r is not this MACHINE' % (self.value,))
         self.logger.debug(msg)
         if not has_machine(self.case.td, self.value):
             self.case.skipTest(self.msg)
@@ -159,16 +159,15 @@ class skipIfNotMachine(OETestDecorator):
 @registerDecorator
 class skipIfMachine(OETestDecorator):
     """
-        Skip test based on Machine.
+        Skip test based on MACHINE.

-        value must not be this machine or it will skip the test
-        with msg as the reason.
+        Skip if MACHINE matches value or one of the values in the sequence.
     """

     attrs = ('value', 'msg')

     def setUpDecorator(self):
-        msg = ('Checking if %s is this MACHINE' % self.value)
+        msg = ('Checking if %r is this MACHINE' % (self.value,))
         self.logger.debug(msg)
         if has_machine(self.case.td, self.value):
             self.case.skipTest(self.msg)
--
2.53.0

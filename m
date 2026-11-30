Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.45340.1796081515796208491
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 15:31:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=BSQXjyPt;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso79604735e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 15:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796081514; x=1796686314; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z/hjlqN5dApeGj5grUanGNYg3Yl8yBIrUrPYQZOrvwY=;
        b=BSQXjyPtOFEFgBdl9PkhNG62S0YX99XNrNqetUQPQgndm8el3Fr1rdMfQhnmwfEa0i
         867DLBXzt5U/rMr6ofoJ0K4HnyWq87wFJFHS6v26g/ZXjQqgtHJ0WSKDBLq7Av/XOYac
         vz4F1A1CAIXXsSVAQkjLBgkkehFx/0cuZR6QE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796081514; x=1796686314;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z/hjlqN5dApeGj5grUanGNYg3Yl8yBIrUrPYQZOrvwY=;
        b=gSiBAyvMKOPswgU7dNPanqvEMeXhXWwyvQ61sLHTewzvRSWybW5MIOV7k8gUuSa6VN
         Psd5CP748YpSpiQV9FGeQudYM+47J+mQwHiMGyvaEKCOo2x2eHEm5FD1Ejc1fmfe26pa
         GyKL9M8utymImETjoBNqWH4aCj2nngCKI1V5CyOt0Epxq1k15J+iHHkNGFKZrR+1dZGQ
         0oXsKW8ajd4459E+Oyt5ynSUP1nY4miejSpvmX4lqhc0PJ/xVZ+fXfE+ZcyzRUopng9m
         h8c76YltP4OfZUb1eWvZhgM58vyYtvkBdALMYzskFX8eDgaikX30ZLcnaa2iE4TPBYj1
         81MQ==
X-Gm-Message-State: APuU4Z9ldP8NPDQkL2r4NifxvfIv1r55asddudO9QRn3OAbNQDNtUcoy
	5g7GpESHDRt9LxL6PdqFU457LDsnscpYGfY0vtyzLzvEHfa1LtGb8yWhldU3y4yL07Tp1vQzMQH
	A9VkjdAo=
X-Gm-Gg: AZFdTZd5OCiiHXQqcPMuowWzMJY/0Epbmi3GgsQS/10RrgViytJ0I7Uf37TbC9RLXb2
	nXvnDrdEtfHsqp57PhG9gUVQDgs1Jd27mhAzpiEX2SY8skFym4G6KSUQlQydmsWsSfgyJbqB1AZ
	1yYtBH1uEvgXrDxc7iANvSZdIJ9bL1MNSoQOLtx+R7xo0jIqf7Iy+ZkAYv6hVdbSvYqDfPMqb2T
	soUCpo6ePG8J+iebacxkzrJdko/50gsieLY6Jj8bo1SZY8Gy86bktc7ROJGXeWi/z2DOLb5sYPb
	2N4OjljBLmwIae9vpQPIDoNq284fTbCx01mC1L8bON+EMPSGGCjEu/TE+FjRQq1KwpHezULW8nY
	97t4AubdkVRWQTS3LRIzy9adwFxbO6p+JCfSO6r8TGHHr/9i5/EmE81mRX/5W74FTunqv1NgvqL
	xrmJnigZGYTvjG4MfpLFmpSvQWxvWUjOXc0zHw7cGy6AB2TWOwpuPWaz7gsXCclN7S1dHd1RQSm
	uJ7l+NbMBB++zAaR9fN+YBTHT2iwieXwODvoCSyYartGjNtHQrzrvqAScSNo48hcO4IRi76otcO
	CV/rBXyEa1mMqj+/MQlKRpdPXnC+piTMFQE1wY+UIMcTYNpAF3bbJ9hj
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr758178655e9.24.1796081513686;
        Mon, 30 Nov 2026 15:31:53 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:63d8:fe11:94b:4bb5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm886824805e9.1.2026.11.30.15.31.52
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:31:53 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] base: Add HOSTTOOLS to do_configure vardeps
Date: Mon, 30 Nov 2026 23:31:52 +0000
Message-ID: <20261130233152.3749532-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 23:32:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251651
Content-Type: text/plain; charset="utf-8"

Currently, changing HOSTTOOLS doesn't change any task signature and nothing rebuilds
when it changes. Now that layers don't change this in layer.conf, we can add it to
signatures similarly to RECIPE_HOSTOOLS and allow changes to cause rebuilds.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/base.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-global/base.bbclass b/meta/classes-global/base.bbclass
index 64699ef32b2..1c8b5102639 100644
--- a/meta/classes-global/base.bbclass
+++ b/meta/classes-global/base.bbclass
@@ -419,7 +419,7 @@ base_do_configure() {
 		echo ${BB_TASKHASH} > ${CONFIGURESTAMPFILE}
 	fi
 }
-do_configure[vardeps] += "RECIPE_HOSTTOOLS"
+do_configure[vardeps] += "RECIPE_HOSTTOOLS HOSTTOOLS"
 
 addtask compile after do_configure
 do_compile[dirs] = "${B}"

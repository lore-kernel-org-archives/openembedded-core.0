Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1547.1797378015850426559
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Reu1gnRk;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4e8cea62795so699230f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378014; x=1797982814; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8/7ZQ53Z77sCXpI3LK2OO3Ob2icxXM7ZdFvWpsPFOzM=;
        b=Reu1gnRkUyyocV2zrxyOPACglYo74/Q9EJ5qCMb/RUcjSmmuIJReBR2L4jYOjbSpEw
         ufo1MAXAop/SFrxKd7KNlbLQ8SJiGojuWSyErfOKXJp8y2LfEd/QjPZUabIPE+7jEkKQ
         03kAuIzeBvxKmwyUFCJiTSD8fC9bhhV+VisAKL1l/zTtG6V/ktzpH5pHvawjqp28fKqr
         CdWt4GBO8w8lZTtDSHVwr7PJCxHT7vcn3ItRoIxbgfFLy+c+MkPrD3QW/QeQ9/HU+xRi
         8DIbR9oHvAvVbfsV70VfDxjXj80540pYCUxwjO9vMeQYL+GdQ2dpmYW+6KEv02Lxe+e7
         bixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378014; x=1797982814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8/7ZQ53Z77sCXpI3LK2OO3Ob2icxXM7ZdFvWpsPFOzM=;
        b=vxqoS1a/bqtNXGYMZwwnVhXmaDRBE9jMX4SUDzCOh0D1ckLSC5h6E1prBOQVsz3Edb
         XgMyNKNAEDju/zh42odfm0c2reJdwF/71c/+A5iSRtlzVKGv+F8ibFDK/6zCCzAL7ajr
         EKOYVBcuWKdLLrJ0D97M0p73qBzeDY8Nu5KJ9oIQlrV565y+PLZO7jvzHHHxvZ+BtAs7
         60Q1VZ7AhKH/r7vjG54e8LgJvh2CPJwr3la+nPFlt2CfAD2AXwihI5fUJ/2JF0x4LdqX
         MKYkkNBY1zkX6dgXpkpyQTtyh1XoS5/uQKdu5OufQLQSmQpSJPwm/FdLcYE12QfERvXk
         gcZA==
X-Gm-Message-State: AB4q+uHVsjL96HasdVRJ0bgv9DKKgFAKvzFYLRMtV9DcS9z21yhPWz5R
	KlfjYYYqRhlMSBZCn4JSBepD1RLyYPTtCtv/BvkMfn072/LrC5tDRtYBulZGTAoYGSwaM1QgHOq
	K5xadetQ=
X-Gm-Gg: AZFdTZf2mJICxHnkbKkMJQkxjnXSe0tfdpAXf4Ak0EuSh+//tzjx83VFVRi5emBPKnh
	UFT0Ke5BO0s2UO5QyR788YCyg7wfqvzMEgeTIpyPrXBxwTm4M9YAfsUY3+MeLNob2jhRssmE55I
	XtI+gNtXpDpuqx9twfCDU4THAMPuCvWPIkfM5bBpmlFjRL5bqb9S0xNXkkh1fJy7eP9AISi+GZl
	wBkMfdnV02Zf660DklmZHErXmSAycj87+PqQ8VAmMlIl5SDqK6WEgNu6jQ2XfZCLosa9CLu2tTG
	M2eS2L9ANy4+Q4PPGOzG+wvkZW5uN7ZAresu8aX/FFN11UBKQYwX+16a+QDQwmtAes+dPirK2O2
	MwbEREsuVwiExhoui5JP0+C9Chuqej4+NU87tNLNrmtFcDS2EnQCZ4Ki6vItr9kYL64TZacOLty
	CTXusXLlg26aG7k8/RqchU9+PEocYChHzRJaHZ0xVntrk/ZYjwIH4ExabJQ+wATXN277Am051eR
	2WZou5i1pKhQ8qZJM/zIH0sqtukkqL4dza+x6P6ng/tfKG68dvxooLZ2QBYDtwPs9LCPkKpDsnV
	kQKggvAhu/fobcZCemow5zm6SLt8cXdLdenrIsQVs7sP/d0J7JgXAFktRLYQTUtql2JSCLZsFu7
	22qcvhBT6/CNI4J7rEwriArC23JdymZpez15dXcSwCq/Xu8MD2Q==
X-Received: by 2002:a5d:5592:0:b0:4e9:7ebf:a678 with SMTP id ffacd0b85a97d-4ea830f1de5mr527201f8f.14.1797378014421;
        Tue, 15 Dec 2026 15:40:14 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.14
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:14 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 73/78] image-buildinfo.bbclass: add missing vardeps to buildinfo_target function
Date: Wed, 16 Dec 2026 00:39:08 +0100
Message-ID: <b1df17036c34cf7358d70c3878236eeafeb9bce1.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253030
Content-Type: text/plain; charset="utf-8"

From: Rasmus Villemoes <ravi@prevas.dk>

Bitbake does see that buildinfo_target depends on the value of
${IMAGE_BUILDINFO_VARS} itself. So adding an element to that list does
cause do_rootfs to run again.

But bitbake does not know that the value is a list of variable names
whose values are fetched, so changing one of the mentioned variables
does not guarantee that do_rootfs gets re-run.

Fix that by adding all the ${IMAGE_BUILDINFO_VARS} as [vardeps] for
buildinfo_target.

Signed-off-by: Rasmus Villemoes <ravi@prevas.dk>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 69543bcbcebef81e2797a0cf5662602876998ca4)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/classes/image-buildinfo.bbclass | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/classes/image-buildinfo.bbclass b/meta/classes/image-buildinfo.bbclass
index b83ce650ad4..eded3de7191 100644
--- a/meta/classes/image-buildinfo.bbclass
+++ b/meta/classes/image-buildinfo.bbclass
@@ -41,6 +41,8 @@ def buildinfo_target(d):
         vars = (d.getVar("IMAGE_BUILDINFO_VARS") or "")
         return image_buildinfo_outputvars(vars, d)
 
+buildinfo_target[vardeps] += "${IMAGE_BUILDINFO_VARS}"
+
 python buildinfo() {
     if not d.getVar('IMAGE_BUILDINFO_FILE'):
         return

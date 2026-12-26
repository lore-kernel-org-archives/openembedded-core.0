Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.44917.1798303241952327086
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 08:40:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=jeXzC8lt;
 spf=pass (domain: konsulko.com, ip: 209.85.221.47, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so3278034f8f.3
        for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 08:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798303240; x=1798908040; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DsJPHegUTagGsQ2229Sy11YF/GpXVTvMZzrovvjS5Ac=;
        b=jeXzC8ltg6qvVltvO0EGif0NnHLIfTMZjgahR7uJ6h9ukoHD+LbupG6le5QhhClW6U
         Ny7Yf1YaJiPDebHgdHaNthy0xD4bS5s3QtWFMLb4vK4fqUNuSh+zspd+TuN51DrgRs4X
         9PI7HQavMW7ltNtN9myR5SS6OJbjrUvLwypBE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303240; x=1798908040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DsJPHegUTagGsQ2229Sy11YF/GpXVTvMZzrovvjS5Ac=;
        b=z9pHGFlROUb4IqaGbUnK6n0BGCG6+TL6OHz0vHLC+2+AO9qIw1eQ2Eo0AjWjmP8gFr
         iJLX/ER7f9SzRpNgBICvE/xe6SVc5sklzypdIvrH4kpQVBBiByThpHeh5p4fNnCoAGm+
         m2M1EO4xdoxincK8dCmEYa83CLkp+fyPLJwtSLYVWmu/v9YQ+wcO8WPUlCEuKW+YcVkM
         2I1QI/tRCC0YqMvOloJwFDX5CBBujjyjdTV2gXNG7d9780gupZAJQ5nXpZEhevY89OOw
         QlvVJmpTsmDzOawW1dZT3iYGzHok/FnhCeYgDiV32JscRbJtHlCxUCz3mGpr1Fpv+NIP
         PkyQ==
X-Gm-Message-State: AB4q+uH1/dFaA1t02dW9YwF5tBw6vVe/sl41zacnPYn/Sfi6jhJraPTm
	TvLMQBponmDa5fQROtgV0zKmQ8uKgBbx8M7UgKrW8RV7p0UINbO8PFeZiJ+oy+5cX+Yeu4xEqMH
	JiR2o5Aw=
X-Gm-Gg: AZFdTZfFc5juxYFkOQJEtxavFvX1EWezJ5i1AO3H9Mr2zJ6bekxadJ9mZe5Gun1AqLN
	6067GRqd+RoVUck2iGvDVx3K1TpM9aWMPmCEFhHeKj3UmmRTGh+7XFLxqQ7wEbvJ8XfU4WcDvjh
	Q0M1zoLgCYp0O/LRDVjFn2Uzg0EPW9Ukp8uz7vcIVbM9orqu5HvdOsugUEQateUSJFaaxx1lvn2
	IeZ4CoaZpbALJnJVmjANj14+vT6NzIbLQ+vw1vyDYm1wNL5AIOy04dub4q5xCCdHNAEBb1qPLaF
	9tCiHWXkshmQ4D8hGdKG3kd2aOe9e6/hFOh/1+6GdQeBY5XJvOYXNLX/B31p+tirDx2IM4pItK+
	m+rxsk7e1mqc8dWuMG7F40DNwwFsdfJUCfzB4FJQ2tTA+FickBdvYt/JAFJyFhkvvYclWARofor
	MGakbkaZqqvYTieZsnWiybajfIPBxI46a+Wo5GjEd79ElfqehGLFre6d6zkDGt6ioY7d2g3hcZG
	yuI9rRCKC5oZ+sRl8EFVoUzu72nX0NjjWJ7xGcn+iROK61dLo/ETEYsJHogM3ttrnjlpmIVm/Fs
	flhVi3Rp1ZhSVvjZW5KBOJnNTUJmzStrFQGPrU3JjVxi20KYCxQSyLjR/j1zsfJ65EygC6hD1t+
	+TPEy64IRURvIEKWfFjC6MA==
X-Received: by 2002:a05:6000:2dc7:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4f00dc04f6fmr25470079f8f.43.1798303240083;
        Sat, 26 Dec 2026 08:40:40 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan ([2001:818:c3da:6c00:a4e3:eb54:80ab:d9ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm24174069f8f.22.2026.12.26.08.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:39 -0800 (PST)
From: Filipe Pires <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>,
	Filipe Pires <filipe.pires@konsulko.com>
Subject: [wrynose][PATCH] kernel-devicetree: Add missing function prefixes
Date: Sat, 26 Dec 2026 16:40:38 +0000
Message-ID: <20261226164038.1637479-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 16:40:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253685
Content-Type: text/plain; charset="utf-8"

From: Richard Purdie <richard.purdie@linuxfoundation.org>

There is an implicit ordering problem with this class and kernel.bbclass,
since kernel.bbclass uses EXPORT_FUNCTIONS on these function and if the
inherit ordering is wrong, the functions get broken.

The class is always included and always wants to append them. Therefore
target the real functions we want to change.

This makes the inherit order less fragile.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 350281188267d0ad7c7e44a6ae3990edcfbe0300)
Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
 meta/classes-recipe/kernel-devicetree.bbclass | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta/classes-recipe/kernel-devicetree.bbclass b/meta/classes-recipe/kernel-devicetree.bbclass
index eff052b402..49c39e27ec 100644
--- a/meta/classes-recipe/kernel-devicetree.bbclass
+++ b/meta/classes-recipe/kernel-devicetree.bbclass
@@ -44,7 +44,7 @@ get_real_dtb_path_in_kernel () {
 	echo "$dtb_path"
 }
 
-do_configure:append() {
+kernel_do_configure:append() {
 	if [ "${KERNEL_DEVICETREE_BUNDLE}" = "1" ]; then
 		if echo ${KERNEL_IMAGETYPE_FOR_MAKE} | grep -q 'zImage'; then
 			case "${ARCH}" in
@@ -66,7 +66,7 @@ do_configure:append() {
 	fi
 }
 
-do_compile:append() {
+kernel_do_compile:append() {
 	if [ -n "${KERNEL_DTC_FLAGS}" ]; then
 		export DTC_FLAGS="${KERNEL_DTC_FLAGS}"
 	fi
@@ -77,7 +77,7 @@ do_compile:append() {
 	done
 }
 
-do_install:append() {
+kernel_do_install:append() {
 	install -d ${D}/${KERNEL_DTBDEST}
 	for dtbf in ${KERNEL_DEVICETREE}; do
 		dtb=`normalize_dtb "$dtbf"`
@@ -91,7 +91,7 @@ do_install:append() {
 	done
 }
 
-do_deploy:append() {
+kernel_do_deploy:append() {
 	for dtbf in ${KERNEL_DEVICETREE}; do
 		dtb=`normalize_dtb "$dtbf"`
 		dtb_ext=${dtb##*.}
-- 
2.49.0


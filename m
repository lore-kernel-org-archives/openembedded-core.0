Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.61605.1797893582191701058
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 14:53:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IL1EyPjU;
 spf=pass (domain: gmail.com, ip: 209.85.219.46, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-924840cd914so1075856d6.3
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893581; x=1798498381; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B+ybh8H0U7cxhlO9zYsgUGJ0iezcjedAqrHWpI1TrDk=;
        b=IL1EyPjU2h7nbetxb2nnRy/jFDE3M7QY9wFmSrbnDvO6fVpOLXNZghkLZZ2yuxlIn5
         fD62ya1wPfxW/HAxnmLBoU2U4GAyNOplUizux2F7iPJd83NM3Uh4LaEu+PUnWiT5rJ5Q
         xcjLPrH8/Jc7FXAKGgV0Dj62GhPF749vEJdD7qCflvRz8K6Mq0rn0G25kldS62FvaZhb
         SgMHyaQ/5ShPftf1p2i+vlYTMLm1qyQUqYefSIl1/aJmbeZNUmVAVuiq+5te3F3fiEMd
         S+JCfioonsss4AsAPMDIGYDHq3ZphVAPgy6T+gD7mS2mbK6NdyoyjzvfCjZox/WkJ1Sk
         fsmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893581; x=1798498381;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=B+ybh8H0U7cxhlO9zYsgUGJ0iezcjedAqrHWpI1TrDk=;
        b=AQoAHj7pbFPpPKu5m/s9+P6QbZ/OUAAM2vDX99wfmHnXJjSjE8KPXsG1pAFMvTsYo8
         NqPK1eCEyhq5fCfGIEA6hrVJXzqiB5K1vzzsEWbTUomRGo2oi9NUX9+pRx4nJSvD308/
         vy8dtvDrTTlU5j/8rU/nIrUOKAboBGX/cs2Dx6tPLWu0fsBd//0IpxwC7ysRDav2As15
         AERM55hPqMU2t7FUEUiHq/kH1fE25bALyBPTdBpJJoQzNSyLotngDeL7NNCzg3en4N6E
         9GrWM5Kt2kHwBf6/bGEkJtDyUnJNtLmU5R4u+JvRLhoLjpZqo1Ysoo63MimV/BRnMcYD
         Vugw==
X-Gm-Message-State: AB4q+uHA7m6eHx4TrxTWfNsb4PQMPnpFT1CYn+9aV9iAurBOZhHSLURF
	kMCTNG9xG0gYJ1U+Dh94Y/DJpSnCMSPKLyiVqLpk4p6kZN/BJ0TmGbgcQwBWeWn+
X-Gm-Gg: AZFdTZcd413PN9LaRL6w7NLWgYS+kf54nCL+Wgwv4gYnhBosl8jDhyR1pC7zZp94VTg
	y7CWMIqTipvpW2ihForFHdRZ3h8A5eV2dAPA83+uFsNvVeBNf5FDy1aha+4yfP4KDiu3Bee/Fyw
	qoZAp23PCqsyN1+hHtOcfjtY95FAHZf43HRa36odrQDbv1GYUTwqtIKw6m3hXnzGc/pudTk3CZ3
	9kfIVG+oh5Xp8B6BZmgJTNwnALbE1AM7ypuSe+j76tvZQs2BzZ+otR3fmMf7UOerQUVTdtKFcv9
	XCpqw6CcnYxalUwjFt5b2ny9XOCkcAKOey4xZYxZaOdsTjCj5hmw2JS+XxE88Ed93G6fp2dZByS
	9cLUPa6QxHXKzhknjfZMsYdcjjryPCE1J1GCU79ZJ0nDG513R84lkInH8cvfR8Arm/HmS87ck1q
	kks6VpA6u6M3D6ROkADGVoLf1aWfyxovZWVdDEcok6Dg+oSW5zrG/B808txzmVqQA8PCNRQcB8k
	qbSZXtCZLgzBLQDV2XCOZJxIZSxT86EXqoamy6zphAV0czI23+xwAaMT6nPCJ1VPra9oaHSmE/P
	z8sfmqhYTKrkssFpknums4uxSRnf1wJ73apcKotz6yUm0IHj0pGp64Y2pSnmEwCzySAW0iOFbF9
	nd/0ueoKIsUc4VtQu1WMVjVbuSurPlYlckuDZuzcij8gQxlfnTm1PyywK1+03ngLMmYXj1Wn4Ko
	wWZDmnfQVK5Ochfy7N9AyC5w9tX/dxRh+MY6HJtXzfdoQUUvOJo/KE8sbIDUlqGs5ljA==
X-Received: by 2002:ad4:5f8b:0:b0:924:99e0:4771 with SMTP id 6a1803df08f44-9249fcd0b15mr6877166d6.40.1797893580976;
        Mon, 21 Dec 2026 14:53:00 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm65381426d6.8.2026.12.21.14.53.00
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:53:00 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH RESEND] kernel-yocto: report scc and merge_config.sh failures in do_kernel_configme
Date: Mon, 21 Dec 2026 17:52:59 -0500
Message-ID: <20261221225259.3863573-1-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 22:53:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253498
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

do_kernel_configme checks the exit status of scc --configs and
merge_config.sh with a separate "if [ $? -ne 0 ]". It runs after
do_kernel_metadata, which turns errexit back on before it returns
(83a6f28d2e "kernel-yocto.bbclass: Reset to exiting on non-zero return
code at end of task"), so a failing command ends the task right there
and the checks after it are never reached.

As a result, "Could not find configuration queue" and "Could not
generate a .config" are never printed, and with KCONF_AUDIT_LEVEL > 1
the merge_config.sh log (which holds merge_config.sh's output and
errors) is never shown. The task just fails with bitbake's generic
error for the command.

Test the commands directly in the if conditions so the error messages
are reached again. Drop the bberror "${configs}": configs only holds
scc's stdout, and scc reports its errors on stderr, which is in the
task log.

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---

Resending this one on its own: the rest of the "kernel-yocto: kern-tools
error reporting" series has merged, but this patch didn't, and its only
feedback was patchtest's line length warning.

The merge_config.sh line in do_kernel_configme has been over 300
characters for years (315 on master today). This patch makes it 8
characters longer, for the "if !" and "||", and I don't want to
reformat it in the same patch that changes it, since that hides the
actual change. It can be split in a separate cleanup if people want.

The "[RFC PATCH v2] kernel: define the kernel toolchain assignments
once" series applies on top of this, and ends up making the line 55
characters shorter than it is today.

So I'd prefer to do any reformatting of that line AFTER both
this and the RFC series are in.

Bruce

 meta/classes-recipe/kernel-yocto.bbclass | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/meta/classes-recipe/kernel-yocto.bbclass b/meta/classes-recipe/kernel-yocto.bbclass
index 86fa2a9954..31272eb625 100644
--- a/meta/classes-recipe/kernel-yocto.bbclass
+++ b/meta/classes-recipe/kernel-yocto.bbclass
@@ -491,14 +491,14 @@ do_kernel_configme() {
 	cd ${S}
 
 	meta_dir=$(kgit --meta)
-	configs="$(scc --configs -o ${meta_dir})"
-	if [ $? -ne 0 ]; then
-		bberror "${configs}"
+	# errexit is on here (do_kernel_metadata restores it), so the
+	# commands are tested directly: a separate $? check is never reached
+	if ! configs="$(scc --configs -o ${meta_dir})"; then
 		bbfatal_log "Could not find configuration queue (${meta_dir}/config.queue)"
 	fi
 
-	CFLAGS="${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC="${BUILD_CC} ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP="${BUILD_CPP}" CC="${KERNEL_CC}" LD="${KERNEL_LD}" OBJCOPY="${KERNEL_OBJCOPY}" STRIP="${KERNEL_STRIP}" ARCH=${ARCH} merge_config.sh -O ${B} ${config_flags} ${configs} > ${meta_dir}/cfg/merge_config_build.log 2>&1
-	if [ $? -ne 0 -o ! -f ${B}/.config ]; then
+	if ! CFLAGS="${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC="${BUILD_CC} ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP="${BUILD_CPP}" CC="${KERNEL_CC}" LD="${KERNEL_LD}" OBJCOPY="${KERNEL_OBJCOPY}" STRIP="${KERNEL_STRIP}" ARCH=${ARCH} merge_config.sh -O ${B} ${config_flags} ${configs} > ${meta_dir}/cfg/merge_config_build.log 2>&1 ||
+	   [ ! -f ${B}/.config ]; then
 		bberror "Could not generate a .config for ${KMACHINE}-${LINUX_KERNEL_TYPE}"
 		if [ ${KCONF_AUDIT_LEVEL} -gt 1 ]; then
 			bbfatal_log "`cat ${meta_dir}/cfg/merge_config_build.log`"
-- 
2.43.0


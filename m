Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8825.1797647091714839420
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:24:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HRf4uTsK;
 spf=pass (domain: gmail.com, ip: 209.85.219.50, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921d253bb28so23233856d6.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647091; x=1798251891; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=N9ExnAM9fkk8BE4AQbft/ZgNlnBIXLBtNEWVAH/kl/U=;
        b=HRf4uTsK6Y3Zn1VBQApoJLko1PP0/nQtFwqEsi+KVWbFDTD2hvGIr/ftVYp75ur+n/
         uGxxl7uIZAIyvCItaknH16WkoSwTVuKrBGgSwxk+UT83I1Nv4hKO7QwNR4kbCUBd7t2m
         63yqIO5WoE5AufwMPS6WI/Kc2EHKFJwJUhsf4KPA+/SJIyKdSzkGGReBiSH0hESc6jDz
         8FO92O1umP9vY9TUUj3b6giZCdZ5wyUTqAlutW9RCghFbvh2qz+L6fwg29Bo2RTE2Plc
         aRWH4ZXpeWrpgZKowFYoCE6ozgC90+A6rBKxdcFy17AKccf234GKsuq9HLYJqR8r3S1m
         hFKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647091; x=1798251891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=N9ExnAM9fkk8BE4AQbft/ZgNlnBIXLBtNEWVAH/kl/U=;
        b=AfKJcoso+jm7+B169lvtZhKfKtc401ggvjDN6kkgL1/GzgOycuG0ehZjBig9s7Tv6n
         f1av1OTZ0ZiXyWd+6kx663ZSRLkX8pf1XAFM2p0wuU1rl2oG4uY5p1os1FNOO9gDkVB9
         UUf85TS62rn6a1q1994nIHnz6S/gWovpGStkR0lfRnPxozyn3bi9ynp7OsbAV7E+VCn+
         LANqTGr30NMV1ob4Z4eJtQupRwACkuH5fmP09NJopMpQdRkp/WJxquUcK5QoHhodZNaq
         myluro8+3ac0gfy+CtyEBfjmLnsXeuZyOZdJuYSL0Us0hViF1ulg0DQ9MOSzOeg6C1/3
         SQkw==
X-Gm-Message-State: AB4q+uEmMoLykDAjolqF2b/lAFRb0T3M2V3kyAhnqKCyaRqZKU0s+shx
	P1BZlHRU285UBU0Kn/MR3lxdDPibD5O/QozvA7FS7XfhNH3Hj+EAN5HVwc4reBel
X-Gm-Gg: AZFdTZfkMIM/7hxvlsl3GwXo/6Qh7LfcS784+Hkg+WbvSdx2ZI9lnFzDq0bWPO340bK
	k2G1AsFEodx6iwQSLtgllCpd3B2xUrIfWstVFkE9iYySgz48sLp7fPICaHYDU0NFWP86ZTNI6ID
	unhxhgamdyMQ0ta4vfKqlBrj7bgtUSyYf5Y2WmbCKxEanNL3QUH62HM2W2B5TrBg/v9Lb+h/JB2
	ZpKZmoFno3eIkipQsSOz22x6nPzKm+9FcVSuFGKhloZ8ch4ZENxnstu8uTghZuuDIiCIWboyiZE
	LirkxoiiakJJJfLBWIzpdBMjite0G92DabLCNnPic/LtiI8w5rsR8iJrqy4ajq7zZqPmHkSldst
	26KU/Ax+qxcu7+U0WQuXzEmiGZI1OrsW01+zJgHpNcSGYrINw2KLDzqUReLRqkcnZ9DkkKlojZT
	qwid2CHuHtjeN3hhPX78zl08QZFZ0BH3sG42EEefPxHqDRlKQWNrhWeAVE/L4OErVzgYzsLv9CM
	PflLHgyi8LBPCX+Pb7kHavC3NJbijbKigO+Lfg4QD8Flktk7GGz6d5g0mf/AJ/xU+JJt4ZvhWiQ
	LZSssEJDMlz+JVgD+j3tUFhiSCoEg0ujtIO+oSZDK7bteRjHg1NBh8UdYVXz4aK4H26v1QoZbbK
	XbG/ggAzsYIZutD99P7hW/rOV6F/nD10j7f7ome6mqo39Gv+dQxgugsnt/yjJReYt5WrXkL2Ezw
	NW0FQh4n+hPU9Li3kQ7EZcHej64tFQSdG6t4we8+IRtNEFSLqattphr3yArSQQlL3/XNzcCLkfq
	pn4txvcQJzHCQ==
X-Received: by 2002:a05:6214:ccd:b0:924:23c3:1f2a with SMTP id 6a1803df08f44-9246eb8c558mr7235936d6.16.1797647090573;
        Fri, 18 Dec 2026 18:24:50 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm2752126d6.10.2026.12.18.18.24.50
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:24:50 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/4] kernel-yocto: report scc and merge_config.sh failures in do_kernel_configme
Date: Fri, 18 Dec 2026 21:24:43 -0500
Message-ID: <20261219022445.3045345-3-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219022445.3045345-1-bruce.ashfield@gmail.com>
References: <20261219022445.3045345-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:24:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253340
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


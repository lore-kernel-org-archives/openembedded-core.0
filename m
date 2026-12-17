Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14554.1797486563569995081
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 21:49:24 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wD3EPk5dyNrNtwAAA--.5565S3;
	Thu, 17 Dec 2026 13:46:33 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowAB3q9bcdyNrmaoAAA--.869S2;
	Thu, 17 Dec 2026 13:49:17 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: openembedded-core@lists.openembedded.org
Cc: khem.raj@oss.qualcomm.com,
	chen_q07@163.com,
	chenqi_hycx@cetc.com.cn
Subject: [OE-core][PATCH] base-files: mount /var/volatile with mode=0755
Date: Thu, 17 Dec 2026 13:49:08 +0800
Message-ID: <20261217054908.24974-1-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowAB3q9bcdyNrmaoAAA--.869S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAQYECmsikFASiwAAsZ
X-CM-DELIVERINFO: =?B?WdPWbac9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoODkXvEA96EkWVMgXpQVgXWZ7e0LFT3ONs8uAEBYVxDSR5ZTL414WFRWL07JrhXXVA3H2
	51Xrnsh4K9b6pXD3JFptybUp3zMcGuuuBrHfkSc7jLvxv8TFhT4IAT6ZatUdCQ==
X-Coremail-Antispam: 1Uk129KBj93XoW7KrykGryrXw4fXrWruF13KFX_yoW8Aw4xpF
	1F9F48KF93K3W3K397AFyaqa12g3ZxKr1F9rsxWa10yrs5WwnrXa13Kr47GFW7Jan3tr1f
	t3yUJ3s3Wr4kX3XCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_GrJv73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYf7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_
	JF1lYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwI
	xGrwAKzVCY07xG64k0F24lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j
	6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr
	0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUv
	cSsGvfC2KfnxnUUI43ZEXa7IU8Tmh7UUUUU==
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:49:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253141
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

The /var/volatile tmpfs has always been mounted with the mount default
mode 1777, since the fstab entry only says "defaults".  That makes the
root of the tmpfs world-writable, which is neither needed nor
appropriate: writable scratch space belongs in /var/volatile/tmp, which
is explicitly created as 1777 by base-files and tmpfiles.d, just like
/tmp.  The directory itself is only a container for per-service
subdirectories such as /var/volatile/log and /var/volatile/lib.

Mounting it 1777 also breaks services that validate their ancestor
directories, for example auditd 4.2.2 rejects group- or world-writable
paths:
https://github.com/linux-audit/audit-userspace/commit/3a0f32a827d9bbec0561851fea935b60e8de3ab1

Set mode=0755 on the /var/volatile mount so it matches the 0755 mode
that base-files gives the directory in the rootfs.

AI-Generated: Uses Deepseek Flash
Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 meta/recipes-core/base-files/base-files/fstab | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-core/base-files/base-files/fstab b/meta/recipes-core/base-files/base-files/fstab
index 70e400f567..9efb621a85 100644
--- a/meta/recipes-core/base-files/base-files/fstab
+++ b/meta/recipes-core/base-files/base-files/fstab
@@ -4,7 +4,7 @@
 proc                 /proc                proc       defaults              0  0
 devpts               /dev/pts             devpts     mode=0620,ptmxmode=0666,gid=5      0  0
 tmpfs                /run                 tmpfs      mode=0755,nodev,nosuid,strictatime 0  0
-tmpfs                /var/volatile        tmpfs      defaults              0  0
+tmpfs                /var/volatile        tmpfs      defaults,mode=0755    0  0
 
 # uncomment this if your device has a SD/MMC/Transflash slot
 #/dev/mmcblk0p1       /media/card          auto       defaults,sync,noauto  0  0
-- 
2.43.0


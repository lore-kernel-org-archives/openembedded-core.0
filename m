Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12216.1797474739121594108
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 18:32:19 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wC30PgJSSNrwscAAA--.5246S3;
	Thu, 17 Dec 2026 10:29:29 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowABnm9atSSNrZn0AAA--.544S2;
	Thu, 17 Dec 2026 10:32:13 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: chen_q07@163.com,
	openembedded-core@lists.openembedded.org
Subject: [OE-core][PATCH] libpam: fix runstatedir value
Date: Thu, 17 Dec 2026 10:32:05 +0800
Message-ID: <20261217023205.3649805-1-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowABnm9atSSNrZn0AAA--.544S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAQYECmsikFAKgwABsI
X-CM-DELIVERINFO: =?B?J57t/Kc9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoODkXvEA96EkWVMgXpQVgXWaJZUxv1AduDyItFbZeXq/MoygC3nKdbDMgL9a2GxfwYoGI
	mow0XNUY3QwAqRKCh1NT9d1toozmDsIAV+9cVyaq9GSKSvjxwr9nl48Nj28NzQ==
X-Coremail-Antispam: 1Uk129KBj93XoW7KrW8Xr45ZFWUGFW8Xry7Jwc_yoW8Wr18pw
	4kKFW8Gr1vgF1Ikas2ya1xWFnxW3yDXa4UJryDGayfCFy5Jr1DXFZxKr4F9ayFyFWxt3y8
	Zr1kt39xW3yDurgCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_GrUv73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYc7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv6xkF7I0E14v26r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2
	xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_
	Jrv_JF1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x
	0EwIxGrwAKzVCY07xG64k0F24lc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s02
	6xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_Jr
	I_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73
	UjIFyTuYvjxUzlksDUUUU
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 02:32:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253130
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

With selinux enabled, the new 1.7.4 libpam gives out the following
error:

  QA Issue: libpam: Files/directories were installed but not shipped in any package:
  /run
  /run/sepermit

This is because when upgrading to 1.7.4, the runstatedir value was
not set correctly. Commit message said "Use -Drunstatedir=/var/run
to retain the old paths." But the actual value given was ${runtimedir}
which is /run by default.

So we need to use ${localstatedir}/run to actually retain the old path.

Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 meta/recipes-extended/pam/libpam_1.7.4.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-extended/pam/libpam_1.7.4.bb b/meta/recipes-extended/pam/libpam_1.7.4.bb
index 0826ff5acf..8fb7823c2c 100644
--- a/meta/recipes-extended/pam/libpam_1.7.4.bb
+++ b/meta/recipes-extended/pam/libpam_1.7.4.bb
@@ -28,7 +28,7 @@ SRC_URI[sha256sum] = "c343f85891c6fbdd039599612a63144a4c6ebc1b74cad7cfd1e49315d6
 
 DEPENDS = "bison-native flex-native libxml2-native virtual/crypt"
 
-EXTRA_OEMESON = "-Ddocs=disabled -Dsecuredir=${base_libdir}/security -Dvendordir=${sysconfdir} -Drunstatedir=${runtimedir}"
+EXTRA_OEMESON = "-Ddocs=disabled -Dsecuredir=${base_libdir}/security -Dvendordir=${sysconfdir} -Drunstatedir=${localstatedir}/run"
 
 LDFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-lld', ' -Wl,--undefined-version', '', d)}"
 
-- 
2.43.0


Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16799.1798643735972568281
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 07:15:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hXIqNKXa;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso13921034eec.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 07:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643735; x=1799248535; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UD2jxYBzWOU4Y6K77xGEebqFiY7Pjly5iHX4DtJZYRY=;
        b=hXIqNKXa1BqI7JME/qUnf9EcZrf4AhCxwEplTg+f4LRqirQ9XZT/pdiOpeJ4FW6Jhm
         FtoggW2R4qXwDXiniHMoAoLnxRiU81vJ/+ft0RoWx871Zd/AzKsvYwV39zq34Sh6cs4J
         wONXys65//aIOFro3sggGATOe30eL4ZTdeGOWLra2Bc5NwQYifoXP+j2qV/asyD/n/1T
         zGXIMnprtr5Y4oHHcjN+lfqny0dXh3CiVOrLXOQd2BZJNL3/M2Ie3yDu7xfj0nzxB/bf
         g5dyC2ujDoBg5v31KHbPFLR1NFZPsqfneba49YKbRRrKuWPmQg78VIk81gS8afKR+8S5
         CEpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643735; x=1799248535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UD2jxYBzWOU4Y6K77xGEebqFiY7Pjly5iHX4DtJZYRY=;
        b=a9/czeB3ZK76qzaLw5NUvBNxwz+IYgK76jVj5mgNFVVpJeVU03wGTe67f/s+5hoEn9
         q8TqcIzXxJQE3IXR1ZOo0BiC01TOmd5yH18ttL1c65uuM/DB6eDa39QZNHDw/7JoN9Wn
         JPCv26qMVzOAFIqOb8AScJ9LGMFNVMaq+R28flTqJivleGrAxCJRNPTA1y98YCf+PkGw
         E7WATrrZtuSCHGERzkwNWjGhu9DEJO+ZZJXbfsT22JsXIuBqhFchnWwOgr7mX1u5LHaQ
         F+yuGmFlOvWV9/XMG7Zx8MLRjikfxZ19sYtWqr154FgvSaXjKhPA8sD0I/eI7SGJ53j8
         ZuJg==
X-Gm-Message-State: AB4q+uFu016jZWJgeS7Z2qDWcaxNOsh1EzPUL597HmEj5rwIzz4DM1I0
	OS0pIL0KQUO42E1FPaM4ifXInMOijbb8sSQ7AX7OLr+uWcBSt5TRclAhN2yqEFs+
X-Gm-Gg: AZFdTZfh0wxGvMwpygzBT8cAA4Evkoj3TbJMoPtwuyTDogN2LOMdbuE+MB8qy8e8Nuf
	x2HjU9yqCJQCd3eJotz+t6fiWxh4kTJ7G/6cvpjYR27F4UjajfTOb7YSU0g8QC41Vvbm8IWTnHb
	ZW3Z0/tWc2uTyCTi0Za1x673uK9kMq1dX30FYOgtW8d+sd5jts0KdJLTR3SeEvXUgfx88E/ds2O
	1L5ZPuP+zYI6lt+MG5IbRuEXtw0xcCBAMbK1YnJNMdq+2Nj1jvASE3sYiiZkNJA07hY0fg4zoHA
	2abSorfxUG3CyFn4howXClWxUuw48y7yyUcOVEtPLdTsxi6b6XUDpONDJCD2p1IOQ45h/eeYs8C
	g8j4N1KcrAYxk8I0c5wZfAiCbTCYYVoLbY/itkjJ3PheCjQdj6CbMNpCpD9Zc0Vr8xk2EO+Ix0F
	qJeQiKczNvyhTpmSfMPR3u2eoIFXZCt4zLrlvu8SK8hIa7Xi7dFrrd0DUnJMga22yAU0WleFNWI
	XjEzccEZZNyfKXQrwf9dL3EoYU7WRDBEZDujO/m8PQNE47Yjr07jwihqZYfrioZZmhL/3ETwNjJ
	mhx3twpNH7b6yzQMZema8EZVh84ERu+/9yIyolqR0GFL3lYmBItklTEok3795CCSd2pTOhQE
X-Received: by 2002:a05:7301:3e1b:b0:38a:c571:98d5 with SMTP id 5a478bee46e88-38b27837de4mr37798904eec.23.1798643735244;
        Wed, 30 Dec 2026 07:15:35 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm48484177eec.6.2026.12.30.07.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:15:34 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH v2 3/8] rpm: allow rpm-native to use libgomp of the build host
Date: Thu, 31 Dec 2026 00:15:22 +0900
Message-ID: <20261230151527.1135568-4-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151527.1135568-1-yamane07ynct@gmail.com>
References: <20261230151527.1135568-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:15:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253857
Content-Type: text/plain; charset="utf-8"

rpmbuild uses OpenMP to work in parallel, so librpmbuild needs libgomp,
which is not in uninative and has no native recipe. It is installed with
gcc on the build host. Tell the host-libs QA check that this is intended,
rather than turning OpenMP off. As before, rpmbuild and the other users of
librpmbuild do not run on a host without libgomp.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 meta/recipes-devtools/rpm/rpm_6.1.1.bb | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta/recipes-devtools/rpm/rpm_6.1.1.bb b/meta/recipes-devtools/rpm/rpm_6.1.1.bb
index a5d10d9173..6ecfbb165a 100644
--- a/meta/recipes-devtools/rpm/rpm_6.1.1.bb
+++ b/meta/recipes-devtools/rpm/rpm_6.1.1.bb
@@ -53,6 +53,10 @@ DEPENDS:append:class-native = " file-replacement-native"
 EXTRA_OECMAKE:append = " -D__CURL:FILEPATH=curl"
 EXTRA_OECMAKE:append:libc-musl = " -DENABLE_NLS=OFF -DENABLE_OPENMP=OFF"
 
+# rpmbuild uses OpenMP to work in parallel. libgomp comes with the gcc of the build host,
+# and is needed on every host which uses the sstate of rpm-native.
+QA_HOST_LIBS_ALLOWED += "libgomp.so.1"
+
 # --sysconfdir prevents rpm from attempting to access machine-specific configuration in sysroot/etc; we need to have it in rootfs
 # --localstatedir prevents rpm from writing its database to native sysroot when building images
 EXTRA_OECMAKE:append:class-native = " -DCMAKE_INSTALL_SYSCONFDIR:PATH=/etc -DCMAKE_INSTALL_LOCALSTATEDIR:PATH=/var"
-- 
2.43.0


Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28003.1798453634491418712
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:27:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ix4qVSdN;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so8048707eec.1
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453634; x=1799058434; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LB3H2VnlL/yPgCdBqAHqrQoYEXIIRlbDfn6HysUVWw=;
        b=Ix4qVSdNaP3G2ImPc+yCJKQbWeSe+mmEWS+QmyjYbVP16bWOTcmZOfWqEo1rQ9CR3g
         hI7aNT7frZ+CwJ7buyI+yg8UWG0U5gxcH+tXm8y9AotVc1enIFdZlBcqF0G8XvLPpmZM
         Ga5dB4EayKLaSNLKBVppK437Ch8H6cSnXzcIrcvnXG9ZZYB7bxYvlSoDLTLbt/fLl7vZ
         ZxX0w22mfpm0Op7diH+noiZ9f0lCCkl77B+dYHfjhPs5CxzccRv7J3oW47r+jZykLMNT
         LSg2hbp6opC8K4N5QllyOYmMdDyEyBQuwHnT3AKtpFDv8Jqla02/yIGr9SD9/VC8Ux2Z
         /Uow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453634; x=1799058434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0LB3H2VnlL/yPgCdBqAHqrQoYEXIIRlbDfn6HysUVWw=;
        b=LyayteDRX8MJdMagNQ3M5BAK+hbe9E3cob656RaQ6NscqKQMcKaQ1blTKR3i06EtvG
         WWGx48P08VlVnSo3s8YVpFezvquheXFBvPSOFHP5EKGLhPqo+QwC/5L7iVioHXXbqUmp
         UXan9lAq5MhWzlaEZ/Y2PDYZQ4wEfavYT+PiC++d0pvKjX5eYfp6ZGpRoNVAFaV5IPUl
         STymu14f96a08j6u+QkTsNjoLffhDIfS6gk4JlAqJdPMTjeqDmdLFcCk6VtzdhDB0RMJ
         kOSXR+0TnEkeYUCxTN2ML/gabybKz2ByZUjmg7K6T2PE6mR3+7f3TnUnTNPCC2HFRX08
         4DwQ==
X-Gm-Message-State: AB4q+uGa69uC9aoeQzcD0UCiadUrjG6aMzjmcAoOvVn7fW/eB8UGeMul
	Z8Zvh7ZJHgQ1bl2hJsz6Idop0xdtvDImaP14+tl1ahLuxDSwfpoWDoDxXVRqkT1H
X-Gm-Gg: AZFdTZdPviH6EtkQjywMXTzhD/xs8tERtdyWvnwZN6uKAsyaeVOWg14w0CVZ+YleQ91
	9+Hj3maIXb9hE8sWZx9tBUz1t5paZJ6X4EmcYyEi52EaMFBPQxipa7nWw6rR6Y3/l9QmIg1tMfT
	M94VMt6I5mEthjOf4ErKSDj5U4mdg4A/ofQaOf8VEKyDwJYsNLkN+Z2nlLe0IJGeGBE+pO2EEdc
	I0E5NjXChw+uVm6pCx0tTivXt6rF772FhmBSncyRcXdBzwbS9872HscG5vqdSKgXN+OZg5mC1x+
	CBqNwUoGxRZ19MXJw1oyIh29D/iwi8fWstFMgx+hvBt9qkS5av1rQx+o8mot5xAeINqqU/kZY6w
	JlCzmUyclzGa/JyokxSG1ctS4k5okhPJhqbrSxdfMwd5mD1RgrtkDTFCOSkzxuNCMWGCL+aOlbP
	IyxbhluIzv3Ej3bmp6RXZvCZQEKHfBqO87paAckq4waA7oHLlNVxMm3TPrp97aTqstZE1yp9h3/
	J2rmlzGnepP3QWcn7fQ2u0P1XoDbyi1oH5Q4up6pciZpcS5N43xj/K4MBAQ/sbZjmeixAdbMQpz
	fiWQfRYaZlJO+NDiBQBs0STI5E+yToMueLIhzIIodZA7A1+fkPjHwCBgJ1fO2lFsBA87BQFM
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr30491811eec.4.1798453633775;
        Mon, 28 Dec 2026 02:27:13 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm25811306eec.10.2026.12.28.02.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:27:13 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 3/8] rpm: allow rpm-native to use libgomp of the build host
Date: Mon, 28 Dec 2026 19:26:55 +0900
Message-ID: <20261228102700.758394-4-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228102700.758394-1-yamane07ynct@gmail.com>
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:27:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253751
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
index a5d10d9173..f8afbcc3ae 100644
--- a/meta/recipes-devtools/rpm/rpm_6.1.1.bb
+++ b/meta/recipes-devtools/rpm/rpm_6.1.1.bb
@@ -53,6 +53,10 @@ DEPENDS:append:class-native = " file-replacement-native"
 EXTRA_OECMAKE:append = " -D__CURL:FILEPATH=curl"
 EXTRA_OECMAKE:append:libc-musl = " -DENABLE_NLS=OFF -DENABLE_OPENMP=OFF"
 
+# rpmbuild uses OpenMP to work in parallel. libgomp comes with the gcc of the build host,
+# and is needed on every host which uses the sstate of rpm-native.
+QA_HOST_LIBS_ALLOWED:append:class-native = " libgomp.so.1"
+
 # --sysconfdir prevents rpm from attempting to access machine-specific configuration in sysroot/etc; we need to have it in rootfs
 # --localstatedir prevents rpm from writing its database to native sysroot when building images
 EXTRA_OECMAKE:append:class-native = " -DCMAKE_INSTALL_SYSCONFDIR:PATH=/etc -DCMAKE_INSTALL_LOCALSTATEDIR:PATH=/var"
-- 
2.43.0


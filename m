Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1510.1796235394944434047
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 10:16:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SW7mJVq4;
 spf=pass (domain: gmail.com, ip: 209.85.128.54, mailfrom: martin.jansa@gmail.com)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so88905045e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 10:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235393; x=1796840193; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbMm/saWSMvg389eu1qOKQ+AWZfBi4+ttylrt8c7vLE=;
        b=SW7mJVq4DhaMLYiI4LiKEqAuTSB+jXGWzW5+HMwDySdhU8D9WNics6mywLBq3SbgGF
         EWZ/mtKflZlmbXOLl9i7130IWtLY+4KDKsrPdYR5ninXINfTmz9hM/30MImSnsO1xJCb
         s9UB4HcYf4FqemMTPoYx6Lo73cWVsEKpgPXa4WnpG75NCzGEY3FndHai1IqPPduDSOVc
         6vCp6S7hr4A+PygC3fFs3kwzP1ebcJHdxHteMhhSyWRlmg34BAL+qdFj4Mtr1tacq+6j
         xH5uoHgAVsejAjyH/cwXZJ9Ii/QCQCo+DLOHgbYBT1O//ZPibAOLQSSG6hO7o/3BOpkB
         oplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235393; x=1796840193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbMm/saWSMvg389eu1qOKQ+AWZfBi4+ttylrt8c7vLE=;
        b=ts+cBtmvhJ0j1qlZo+wB7mjisJ9SZCJiDOtch8QySG5dAgM35mhr+ogcSIidLd8iFg
         zgmS9YXbhGr+0zp2+hf/8HYdntPMie45XU3Iv7XV9s594DbwlqSDAmAfggHlfUGhqu/U
         jLXxvk1N7b+4RcpIx82sDt3oSrSPZI0fw/udmG3jy3xa8eFoDCZ2JHJj8rjGe1hyJ9dX
         s67JYtmZz6x7IdviABPvp1MqKBE8iO5XmGJP26N/nQnaIPNxHIjC+4pdQW75EfRKhE1w
         z7bU94vlhBFVSqUqjzFK1PKNWi2Jwr/C0vcnZQz04O+l5fZlrebPOV6m+VJTmmJuqE0a
         bB2Q==
X-Gm-Message-State: APuU4Z9zTsHq0QiKMxjlndztEQEpoRm8IXEjz7PcNxbfy/ZfdVKc+yBx
	ke2vJs3z600lBy+Awxmxwq0Yfa0fzzqQNkk4+f+PyUqRBILVtC7xAHtuUciz3VjC
X-Gm-Gg: AZFdTZdZyxewxMMYz+2LqWMf8RP03kM84vHw3XHNc+ZCkPRvJ22ZX9bYLPuNzWMtjmG
	y9mYktwVlq94usr61lYzmzoi8nSGJPWoNraPycu3/wn7yLV9EzPNCWgfpvrptFaUutS1AUFMCvx
	AujJeTpjqWy9L+uVW6PT5w1otz/72C8GmXC779vw2FODsrfvjxHwh2g5XhM6HYqQm+FeJBX+/Jv
	+owIhyOeu9/HAP2dup7XjY1cRTV6tzfN1nL88pt/JKmLv+UaIejBOvn37tPhYHX636v+LcEDfcF
	0a0Iuz2HBmCIOt7mjD6RhkpKeeeWdDCQ3Id5biVjYncnfAANDZ+eDQ8tvw9JaO+vRG+ZfQTHoxw
	KO8stVn04HCmhz0PgEb3r/Vi0Eh51ePCuvV6u3puojaH8Ncsy9K8Z/wafFZmVfVe2jUN2tm0OoJ
	qL7cKjZjCK2IrOU8O3ap4WlFcKQB3hEdG28N25eUcHo/QjWp/KeaYfA/wCC/RPXbnbEz/ibMMIH
	FTIhVmcAhdt8nrH27I4KPqHeVjIR3skGrKdnK5j596O16g7C2mu591oKXOlHSBCU25FVejP49xO
	vnTO3EeEDKk7ZquAMAETvGwu/rQigoviGOhmWTxZ9UY59m7Ta3DErWvYws27Hkp0loN/EEBUkJG
	in7OP+vzgkQ==
X-Received: by 2002:a05:600c:5308:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bb887ca192mr809607915e9.2.1796235393347;
        Wed, 02 Dec 2026 10:16:33 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00eb892sm4996915e9.15.2026.12.02.10.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:16:32 -0800 (PST)
From: martin.jansa@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Michael Halstead <halstead@happypunch.com>,
	Michael Halstead <mhalstead@linuxfoundation.org>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Martin Jansa <martin.jansa@gmail.com>
Subject: [wrynose][PATCH 1/2] yocto-uninative: Update to 5.2 for glibc 2.44
Date: Wed,  2 Dec 2026 19:16:28 +0100
Message-ID: <20261202181629.3345336-1-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 18:16:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251853
Content-Type: text/plain; charset="utf-8"

From: Michael Halstead <halstead@happypunch.com>

MJ: Please notice that i686 support was removed with this release.
    We're not aware of anyone still building on i686 BUILD_ARCH.
    If you're using i686, you need to configure it to use 5.1 version as in:
    https://git.openembedded.org/openembedded-core/commit/?id=3ff9dac5f8f001e33cfb1bdf0037882a2a20e4a8
    just in your distro layer (and you can use UNINATIVE_VERSION:i686
    override instead of forcevariable to use 5.1 only for i686 and default
    5.2 for other builders).

Signed-off-by: Michael Halstead <mhalstead@linuxfoundation.org>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
---
 meta/conf/distro/include/yocto-uninative.inc | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/meta/conf/distro/include/yocto-uninative.inc b/meta/conf/distro/include/yocto-uninative.inc
index d97c96f631f..d3beb081955 100644
--- a/meta/conf/distro/include/yocto-uninative.inc
+++ b/meta/conf/distro/include/yocto-uninative.inc
@@ -6,10 +6,9 @@
 # to the distro running on the build machine.
 #
 
-UNINATIVE_MAXGLIBCVERSION = "2.43"
-UNINATIVE_VERSION = "5.1"
+UNINATIVE_MAXGLIBCVERSION = "2.44"
+UNINATIVE_VERSION = "5.2"
 
 UNINATIVE_URL ?= "http://downloads.yoctoproject.org/releases/uninative/${UNINATIVE_VERSION}/"
-UNINATIVE_CHECKSUM[aarch64] ?= "4166237a9dabd222dcb9627a9435dffd756764fabf76ed7ef2e93dc2964567ad"
-UNINATIVE_CHECKSUM[i686] ?= "761502cc9aef4d54d0c6fe9418beb9fdd2c6220da6f2b04128c89f47902ab9ae"
-UNINATIVE_CHECKSUM[x86_64] ?= "2b63a078c26535e0786e87f81ae69509df30f4dce40693004c527bd5e4ab2b85"
+UNINATIVE_CHECKSUM[aarch64] ?= "8cf46c7ba75ebb1863fd6b74cf7d7ab910a3e99de4f01b1e9490babf8e6b9e05"
+UNINATIVE_CHECKSUM[x86_64] ?= "1a2749c1379fd9f60ea3c82f1bf4844924d5a99117b74a70c57036e94e2379d4"

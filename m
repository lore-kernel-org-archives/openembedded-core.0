Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77485.1797261557394065689
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:19:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=n8sQlqhr;
 spf=pass (domain: gmail.com, ip: 209.85.217.46, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2dc1ac787so861230137.2
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261556; x=1797866356; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPa9zxnoh9b6Uv956GLkWU+UrGKmf+5OS16/bq6se0M=;
        b=n8sQlqhrQRp44sNBtQUKcoLv6b+mOet1OJVco9wQ/Q/CrZZT8aVPLSN6P8FxQ0TqYc
         lv1tThHZ+2D36QsB/pzMNDDD6Etsia7K1IPJsS/V5uoWSViWJH4ecNrjr4fanHVltySt
         bM/eYDn9vfrHeg9tc8VjFvZj952nbqoYEE25InmKUTfJL6ivdPfmYJi/NMl7j8u8IfQn
         C/TkGuUT7eVasL4RQn+Ed3IQZLwbTwHX6iw3jhFShNw/UyWpDaacu2+YMtUdKJQXvR+C
         pMAOgcL2+UPCeCP2WIETbGyNq1py1kN1+Eubb7656uAdM7UCR117hDDaWFd7C544FZWG
         Rkdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261556; x=1797866356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BPa9zxnoh9b6Uv956GLkWU+UrGKmf+5OS16/bq6se0M=;
        b=e0qV/pvhEzvqkp3zOuSCcA2xTT0AmuwnAO8qqqqEJJtXncbBCMpWG3zytGcN3Wi0j5
         n+QbH0PXaIso00pA8ZmUAoqVQpkYhGrvk1gt3wvTFOVyAeeDpdsy1Dk6P9tnVSp9v5yd
         XeZZbtv/csyOJ87YidqewU2Y2ULirNmBl4TfNIpOkZJeK69x+kVrKeFTaguhMLsuQiRU
         JLk1MFLsXZhT+2qJmORCjDlpw8Ryw+X+F3lnUXMnqTPv/wful7oF2mjh4JbNtiUV/XSO
         fvlrW1DhYy193dax9IefOfocMk90W3H5D6ev0HO0pK0tahY1RzJSy/MwFK8zzY+kiDZZ
         mvpA==
X-Gm-Message-State: AB4q+uG1fLpy0ITGDZhgGn+xSzJLLusrxCF3g+3vUabuZnaaJ6bagDlp
	lqCXg4kNK9UQ2CF+L/KTWFeSPedrQCUDpU2ZdThVveOE2oSXZI4TRdmH5BJ/dvNDhFs=
X-Gm-Gg: AZFdTZeT0Fh7vzhFA8p/hygfob+WaHK6YCuY85Zb6QPC55SXmTaXatOhFHFFmXo9nJQ
	qvDE5ePTL28HMQSMhcO9rFkhvqzRsARYFQnyOJWPAlfVgRoG4ejOsceKWG3bXLDPH4hODgMYdPR
	tGBLumEKKANbMENcjCKoMMjFcglEE0S7AtGhah1fxjgRafG7vrvDMaJAPL+E+9ImT48Aj+VFjD/
	YOXzq+gvMBygHrbiJhjdsFQ3fuqh59VGeaG+TCMQrDx0dxSHpNQ+CkT34vYk+NHE302N56HHOP9
	cT6hrk3mZE/bjihNmLThbFzBADQzFExAsRhNg5sguRp2iPJ5IT2NiBI24NBP6VC+SUGGPCiK1GD
	be3q8l9/KTiedn4qiwO2xTYQ79B8j8hN/aQFFVtJvzl1Bp5egDPQplnT4eVH6m4GnuOeafdAPp+
	nVGzOG4QpRbNy02XrvhFVx7RP3E9hd6YVviy5Fwncl61+iIhujBk5ywH7mAjiX1dmwUutSkCRTS
	jpQMaj0ouFx1psjgn/MFftf8NJg4cF8QovOKgi95hjvzcIXa/kxwfYyWfHMRWd1uzvxJDFG16ui
	hHiIF/XKAfhtt1Y9mQXt4g/WpJvLDsx3gR4gkD+Ap0J6N1FFEifJ5aPzwlGVz2ZGXS6YjM/jVeP
	vEWKDIr6XgZMA6V4xWgrkysNWqHBBnSxTcSSSCtlw8ZQPutjFId4yQQ+8Uh4Psss4l38ROLR1oU
	5L//vLHjKbGnKZyB5hZ/7jFAA7sCFDhd7wCMAyWBz5VmU=
X-Received: by 2002:a05:6102:951:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7db88d708a0mr4300166137.29.1797261556172;
        Mon, 14 Dec 2026 07:19:16 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c1efb8sm37456066d6.26.2026.12.14.07.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:19:15 -0800 (PST)
From: bruce.ashfield@gmail.com
To: richard.purdie@linuxfoundation.org
Cc: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/2] linux-yocto/6.18: riscv: add zawrs, zicboz fragments
Date: Mon, 14 Dec 2026 10:19:14 -0500
Message-ID: <20261214151914.3775620-2-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214151914.3775620-1-bruce.ashfield@gmail.com>
References: <20261214151914.3775620-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:19:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252810
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Integrating the following commit(s) to linux-yocto/.:

1/2 [
    Author: Trevor Gamblin
    Email: tgamblin@baylibre.com
    Subject: arch/riscv/tunes: add zawrs
    Date: Fri, 11 Dec 2026 11:47:19 -0500

    zawrs adds wait-on-reservation-set instructions[1]. It has a config
    option in the kernel, but we currently list it in riscv-isa-clear.cfg
    without a corresponding line in KERNEL_FEATURES_RISCV. Add the config
    fragment so we can add it there and enable it when a tune supporting it
    is selected.

    [1]: https://docs.riscv.org/reference/isa/v20260120/unpriv/zawrs.html

    Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
    Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
]

2/2 [
    Author: Trevor Gamblin
    Email: tgamblin@baylibre.com
    Subject: arch/riscv/tunes: add zicboz
    Date: Fri, 11 Dec 2026 11:47:20 -0500

    zicboz is one of RISC-V's cache management operation (CMO)
    extensions[1]. It has a config option in the kernel, but we currently
    list it in riscv-isa-clear.cfg without a corresponding line in
    KERNEL_FEATURES_RISCV. Add the config fragment for it so we can list it
    there and enable it when a tune supporting it is selected.

    [1]: https://docs.riscv.org/reference/isa/v20260120/unpriv/cmo.html

    Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
    Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
]

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb   | 2 +-
 meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb | 2 +-
 meta/recipes-kernel/linux/linux-yocto_6.18.bb      | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb b/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
index c913940ac3..d6bbdc0d20 100644
--- a/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
@@ -16,7 +16,7 @@ python () {
 }
 
 SRCREV_machine ?= "033151ce313abe9b673cd2f4ada61bbf966e18e5"
-SRCREV_meta ?= "b543d50d558c92a177e8c018d284711690a49d5a"
+SRCREV_meta ?= "bbda19d909ac810a365395ea83dd8ddef75a5e04"
 
 SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;branch=${KBRANCH};name=machine;protocol=https \
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-6.18;destsuffix=${KMETA};protocol=https"
diff --git a/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb b/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
index 7decc61bf9..2525b86be8 100644
--- a/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
@@ -19,7 +19,7 @@ KMETA = "kernel-meta"
 KCONF_BSP_AUDIT_LEVEL = "2"
 
 SRCREV_machine ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
-SRCREV_meta ?= "b543d50d558c92a177e8c018d284711690a49d5a"
+SRCREV_meta ?= "bbda19d909ac810a365395ea83dd8ddef75a5e04"
 
 PV = "${LINUX_VERSION}+git"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto_6.18.bb b/meta/recipes-kernel/linux/linux-yocto_6.18.bb
index 80d59edaf2..c1b19593a4 100644
--- a/meta/recipes-kernel/linux/linux-yocto_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto_6.18.bb
@@ -28,7 +28,7 @@ SRCREV_machine:qemux86 ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
 SRCREV_machine:qemux86-64 ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
 SRCREV_machine:qemumips64 ?= "9fb4ff0187c85426f21fd40d4c61b742800f65c4"
 SRCREV_machine ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
-SRCREV_meta ?= "b543d50d558c92a177e8c018d284711690a49d5a"
+SRCREV_meta ?= "bbda19d909ac810a365395ea83dd8ddef75a5e04"
 
 # set your preferred provider of linux-yocto to 'linux-yocto-upstream', and you'll
 # get the <version>/base branch, which is pure upstream -stable, and the same
-- 
2.43.0


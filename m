Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26559.1796017256935524729
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 21:40:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ZsgEp8jO;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so48748695e9.3
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 21:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796017255; x=1796622055; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KGLhMR/SKJyRDjF+TfWovf42P+4VuOW6407jpQpunho=;
        b=ZsgEp8jOIv+kD3zbsGRXCjFOYOmlBeSOVQnDrHPYwhPV1ycU2iXShiQQl85sm+W3sg
         2h5do/7f/9HFbr15rD8W1zM7FQ0Nz+hKoNj7J1bUP4TAclbyj4pevzQHP9vUofrLmB/p
         efFe1mQUS6VsMzKq1+m5kc402loqT08jNMRVJw/uG/Vri3cKQSt8V+1Rlo9NafSwnOz1
         aJ2zDj0b2BV2ytVmEoPqcZjebSwIB9op7Zr0x36hmrNhe374g3zYI2pgcIFbXaFebFel
         9ncXHxpGtaxbb74w0C7bko68/HQzbG3MuYffOIGUlEYDmLyAzOLNiheOTVe6eIXpCI0m
         TLlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017255; x=1796622055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KGLhMR/SKJyRDjF+TfWovf42P+4VuOW6407jpQpunho=;
        b=Xbyp205KLQXRdWu9iTxYIo8sGP4gq+yUKDJYj3MYFN0mb1TNtK41wbyzJx1APVkq+Y
         OPhjpPhFDKmeJPO8LpxoioVK+corZpl2sjmGm01uczdY0vs19aDx7C1uQAsHU6XnO1qc
         W5flS0t/8phOGm9Gopms75AQ74kuxkJziwHsexMYKtKZGHZfqVOsWmzDoZZhRFkpEQuJ
         2QX/PGmwt3Yosu4xKwNq8fEDoRDwTqTKR56rQfc3vokIEPx5DvnVLzJBU1wN9FJCjCJA
         d0ipR3mVC3MU+qmSR5q2XhsDHuy3MQPzoaSZ0Akx+e4Q453ZJn3lwy5rBcK723Ipm/90
         83nQ==
X-Gm-Message-State: APuU4Z9txDlYBtZ+ubA257nfrmMFGjHLD4dX0QoheXLXqR4JtyzTr/xf
	2mLEMpaXS1QNDNUYfVMeLGUGE98yu+OagPgtl+TWiL5bKt04F0hCJntsX+pzPHLJ42hPcZtNEer
	QPW4cPMw=
X-Gm-Gg: AZFdTZc40prXOviBH2uDXN4AfdLQPYAhUBSMlDJcdeiWxT9i2tbo3fekY9ygQzh6Pxe
	xX3CD14Sc5oz5AxiCAJu0Xj6FRFMP40QxJ61KzHPBZiBvc0c7g1FRl3tVXKzDx6aBOAVlhpbIxF
	p0v7II8a4vkE00M/ld00lD6kHPdJEjduLzlMGbndFU2L7DvZY6yEa7wYkn8HTYKwnqe8+M7STo7
	d4JKf3jrUYtZwYmTjzjT5vRLe78HkOdAJQlac/XPS4xG/elvadQEZN7ftp9hbFq38FHN57YXZvq
	BQWeQ15ddl9/nMFqijptpgk/1Yfclz0a7NuAZ9KEeAMtBUtUf/uuYBt0+tKVGfOp0mLVeILZEW1
	j3+3O67uDA1XH7sQiThYuFDgVU310hF9EzLQaYJGXiLe7pBd+Mk+Kgw+K8uOwC3VP/5OCml4rVD
	PVa64+fr+yJEF8GrfvClx51stHIAhTAA+suOiA0u198k9+TClTgndhxqzwd2/05KSAN0G9mVNEK
	XKvfumQywGao2LI1hReiTi36rsHe+QEXnLc3J6bCth2cS+FjArzn3DupL84rHizvI0R7DKF6WCR
	yXDDB8Nx0Nop0awvwJPr/HLp79Txg76IGcya1iKYpnX9fe+TbhrRgcLDhE0oENjN0Y26t9Wa+Yk
	Ljv3rAf8ZvT1490g20PVkOGD8lQVWUD6qgrmaFK8opPc1XJI3vY5pvyOGYXmPq2UtyEQ22OTK3n
	s=
X-Received: by 2002:a05:600c:3b88:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bb888078a8mr707124025e9.11.1796017254451;
        Sun, 29 Nov 2026 21:40:54 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from runner-ekioero5r-project-19509-concurrent-0.idf.intranet (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm953962035e9.2.2026.11.29.21.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:40:54 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: OE-Core ML <openembedded-core@lists.openembedded.org>,
	Yocto Security ML <yocto-security@lists.yoctoproject.org>
Subject: OE-core CVE metrics for master on Mon Nov 30 04:03:38 2026
Date: Mon, 30 Nov 2026 05:40:50 +0000
Message-ID: <20261130054052.22-2-yoann.congal@smile.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130054052.22-1-yoann.congal@smile.fr>
References: <20261130054052.22-1-yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 05:41:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251577
Content-Type: text/plain; charset="utf-8"

Branch: master

New this week: 31 CVEs
CVE-2026-40558 (CVSS: N/A): perl:perl-native https://nvd.nist.gov/vuln/detail/CVE-2026-40558 *
CVE-2026-84785 (CVSS: N/A): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-84785 *
CVE-2026-99805 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99805 *
CVE-2026-99806 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99806 *
CVE-2026-99807 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99807 *
CVE-2026-99808 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99808 *
CVE-2026-99809 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99809 *
CVE-2026-99810 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99810 *
CVE-2026-99811 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99811 *
CVE-2026-107189 (CVSSv4: 4.6): m4:m4-native https://nvd.nist.gov/vuln/detail/CVE-2026-107189 *
CVE-2026-107784 (CVSSv4: 6.3): python3:python3-native https://nvd.nist.gov/vuln/detail/CVE-2026-107784 *
CVE-2026-135733 (CVSSv3: 6.5, CVSSv4: 6.9): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-135733 *
CVE-2026-136411 (CVSSv3: 9.8, CVSSv4: 9.3): busybox https://nvd.nist.gov/vuln/detail/CVE-2026-136411 *
CVE-2026-136613 (CVSSv3: 7.5): inetutils https://nvd.nist.gov/vuln/detail/CVE-2026-136613 *
CVE-2026-136614 (CVSSv3: 5.9): inetutils https://nvd.nist.gov/vuln/detail/CVE-2026-136614 *
CVE-2026-137067 (CVSSv3: 5.3, CVSSv4: 5.8): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137067 *
CVE-2026-137068 (CVSSv3: 4.7, CVSSv4: 5.7): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137068 *
CVE-2026-137069 (CVSSv3: 4.7, CVSSv4: 5.7): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137069 *
CVE-2026-137072 (CVSSv3: 5.3, CVSSv4: 5.8): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137072 *
CVE-2026-137073 (CVSSv3: 5.8, CVSSv4: 5.8): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137073 *
CVE-2026-137074 (CVSSv3: 4.7, CVSSv4: 5.7): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137074 *
CVE-2026-137075 (CVSSv3: 3.6, CVSSv4: 2.0): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137075 *
CVE-2026-137076 (CVSSv3: 2.5, CVSSv4: 2.0): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-137076 *
CVE-2026-137078 (CVSSv3: 4.4, CVSSv4: 4.8): libvorbis https://nvd.nist.gov/vuln/detail/CVE-2026-137078 *
CVE-2026-137079 (CVSSv3: 6.1, CVSSv4: 6.9): libvorbis https://nvd.nist.gov/vuln/detail/CVE-2026-137079 *
CVE-2026-137081 (CVSSv3: 3.3, CVSSv4: 4.8): flac https://nvd.nist.gov/vuln/detail/CVE-2026-137081 *
CVE-2026-137082 (CVSSv3: 4.7, CVSSv4: 5.7): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137082 *
CVE-2026-137307 (CVSSv3: 5.0, CVSSv4: 2.3): wpa-supplicant https://nvd.nist.gov/vuln/detail/CVE-2026-137307 *
CVE-2026-137327 (CVSSv3: 3.3, CVSSv4: 4.8): mtools https://nvd.nist.gov/vuln/detail/CVE-2026-137327 *
CVE-2026-137951 (CVSSv3: 4.8, CVSSv4: 6.3): expat:expat-native https://nvd.nist.gov/vuln/detail/CVE-2026-137951 *
CVE-2026-137992 (CVSSv3: 7.5, CVSSv4: 8.7): expat:expat-native https://nvd.nist.gov/vuln/detail/CVE-2026-137992 *

Removed this week: 145 CVEs
CVE-2026-3099 (CVSSv3: 7.3): libsoup https://nvd.nist.gov/vuln/detail/CVE-2026-3099 *
CVE-2026-3632 (CVSSv3: 5.5): libsoup https://nvd.nist.gov/vuln/detail/CVE-2026-3632 *
CVE-2026-3633 (CVSSv3: 6.5): libsoup https://nvd.nist.gov/vuln/detail/CVE-2026-3633 *
CVE-2026-3634 (CVSSv3: 6.5): libsoup https://nvd.nist.gov/vuln/detail/CVE-2026-3634 *
CVE-2026-15534 (CVSSv3: 5.7): perl:perl-native https://nvd.nist.gov/vuln/detail/CVE-2026-15534 *
CVE-2026-82560 (CVSSv3: 7.5): perl:perl-native https://nvd.nist.gov/vuln/detail/CVE-2026-82560 *
CVE-2026-90828 (CVSSv2: 4.3, CVSSv3: 6.6, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-90828 *
CVE-2026-91781 (CVSSv2: 1.7, CVSSv3: 3.3, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-91781 *
CVE-2026-91782 (CVSSv2: 1.7, CVSSv3: 3.3, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-91782 *
CVE-2026-97876 (CVSSv3: 6.4): grub:grub-efi:grub-native https://nvd.nist.gov/vuln/detail/CVE-2026-97876 *
CVE-2026-107675 (CVSSv3: 5.9, CVSSv4: 6.0): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-107675 *
CVE-2026-107676 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-107676 *
CVE-2026-107677 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-107677 *
CVE-2026-107678 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-107678 *
CVE-2026-107696 (CVSSv3: 6.5, CVSSv4: 7.1): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-107696 *
CVE-2026-109908 (CVSSv3: 7.8): libfontenc:libfontenc-native https://nvd.nist.gov/vuln/detail/CVE-2026-109908 *
CVE-2026-111497 (CVSSv3: 9.8, CVSSv4: 9.2): ovmf:ovmf-native https://nvd.nist.gov/vuln/detail/CVE-2026-111497 *
CVE-2026-120210 (CVSSv3: 4.3, CVSSv4: 5.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-120210 *
CVE-2026-120243 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-120243 *
CVE-2026-120244 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-120244 *
CVE-2026-120245 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-120245 *
CVE-2026-120246 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-120246 *
CVE-2026-120247 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-120247 *
CVE-2026-124317 (CVSSv3: 4.8, CVSSv4: 6.3): expat:expat-native https://nvd.nist.gov/vuln/detail/CVE-2026-124317 *
CVE-2026-125064 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125064 *
CVE-2026-125065 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125065 *
CVE-2026-125066 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125066 *
CVE-2026-125067 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125067 *
CVE-2026-125068 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125068 *
CVE-2026-125069 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125069 *
CVE-2026-125070 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125070 *
CVE-2026-125071 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125071 *
CVE-2026-125072 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125072 *
CVE-2026-125073 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125073 *
CVE-2026-125095 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125095 *
CVE-2026-125096 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125096 *
CVE-2026-125097 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125097 *
CVE-2026-125098 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125098 *
CVE-2026-125099 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125099 *
CVE-2026-125100 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125100 *
CVE-2026-125101 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125101 *
CVE-2026-125102 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125102 *
CVE-2026-125103 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125103 *
CVE-2026-125104 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125104 *
CVE-2026-125170 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125170 *
CVE-2026-125171 (CVSSv3: 6.1, CVSSv4: 6.9): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125171 *
CVE-2026-125172 (CVSSv3: 6.1, CVSSv4: 6.9): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125172 *
CVE-2026-125173 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125173 *
CVE-2026-125175 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125175 *
CVE-2026-125176 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125176 *
CVE-2026-125177 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125177 *
CVE-2026-125178 (CVSSv3: 6.1, CVSSv4: 6.9): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125178 *
CVE-2026-125179 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125179 *
CVE-2026-125180 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125180 *
CVE-2026-125181 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125181 *
CVE-2026-125182 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125182 *
CVE-2026-125183 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125183 *
CVE-2026-125184 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125184 *
CVE-2026-125185 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125185 *
CVE-2026-125186 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125186 *
CVE-2026-125187 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125187 *
CVE-2026-125188 (CVSSv3: 2.5, CVSSv4: 2.0): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125188 *
CVE-2026-125189 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125189 *
CVE-2026-125190 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125190 *
CVE-2026-125191 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125191 *
CVE-2026-125192 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125192 *
CVE-2026-125193 (CVSSv3: 6.1, CVSSv4: 6.9): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125193 *
CVE-2026-125194 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125194 *
CVE-2026-125195 (CVSSv3: 2.5, CVSSv4: 2.0): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125195 *
CVE-2026-125196 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125196 *
CVE-2026-125197 (CVSSv3: 6.1, CVSSv4: 6.9): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125197 *
CVE-2026-125198 (CVSSv3: 2.5, CVSSv4: 2.0): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125198 *
CVE-2026-125199 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125199 *
CVE-2026-125200 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125200 *
CVE-2026-125202 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125202 *
CVE-2026-125204 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125204 *
CVE-2026-125205 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125205 *
CVE-2026-125206 (CVSSv3: 2.5, CVSSv4: 2.0): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125206 *
CVE-2026-125207 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125207 *
CVE-2026-125208 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125208 *
CVE-2026-125210 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125210 *
CVE-2026-125211 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125211 *
CVE-2026-125212 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125212 *
CVE-2026-125213 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125213 *
CVE-2026-125214 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125214 *
CVE-2026-125215 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125215 *
CVE-2026-125216 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125216 *
CVE-2026-125217 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125217 *
CVE-2026-125218 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125218 *
CVE-2026-125219 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125219 *
CVE-2026-125220 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125220 *
CVE-2026-125221 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125221 *
CVE-2026-125222 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125222 *
CVE-2026-125223 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125223 *
CVE-2026-125224 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125224 *
CVE-2026-125225 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125225 *
CVE-2026-125226 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125226 *
CVE-2026-125227 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125227 *
CVE-2026-125229 (CVSSv3: 7.8, CVSSv4: 8.5): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125229 *
CVE-2026-125230 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125230 *
CVE-2026-125231 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125231 *
CVE-2026-125232 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125232 *
CVE-2026-125233 (CVSSv3: 7.8, CVSSv4: 8.5): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125233 *
CVE-2026-125234 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125234 *
CVE-2026-125235 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125235 *
CVE-2026-125236 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125236 *
CVE-2026-125237 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125237 *
CVE-2026-125238 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125238 *
CVE-2026-125239 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125239 *
CVE-2026-125240 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125240 *
CVE-2026-125241 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125241 *
CVE-2026-125242 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125242 *
CVE-2026-125243 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125243 *
CVE-2026-125245 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125245 *
CVE-2026-125246 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125246 *
CVE-2026-125247 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125247 *
CVE-2026-125248 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125248 *
CVE-2026-125249 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125249 *
CVE-2026-125250 (CVSSv3: 7.8, CVSSv4: 8.5): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125250 *
CVE-2026-125251 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125251 *
CVE-2026-125252 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125252 *
CVE-2026-125253 (CVSSv3: 5.3, CVSSv4: 5.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125253 *
CVE-2026-125254 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125254 *
CVE-2026-125255 (CVSSv3: 5.3, CVSSv4: 5.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125255 *
CVE-2026-125256 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125256 *
CVE-2026-125257 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125257 *
CVE-2026-125258 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125258 *
CVE-2026-125259 (CVSSv3: 7.8, CVSSv4: 8.5): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125259 *
CVE-2026-125260 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125260 *
CVE-2026-125261 (CVSSv3: 6.1, CVSSv4: 6.9): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125261 *
CVE-2026-125262 (CVSSv3: 7.8, CVSSv4: 8.5): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125262 *
CVE-2026-125263 (CVSSv3: 4.7, CVSSv4: 5.7): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125263 *
CVE-2026-125264 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125264 *
CVE-2026-125265 (CVSSv3: 5.3, CVSSv4: 5.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125265 *
CVE-2026-125266 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125266 *
CVE-2026-125268 (CVSSv3: 3.3, CVSSv4: 4.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125268 *
CVE-2026-125269 (CVSSv3: 7.0, CVSSv4: 7.3): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125269 *
CVE-2026-125270 (CVSSv3: 5.3, CVSSv4: 5.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-125270 *
CVE-2026-127039 (CVSSv3: 5.9): gnutls:gnutls-native https://nvd.nist.gov/vuln/detail/CVE-2026-127039 *
CVE-2026-127040 (CVSSv3: 5.9): gnutls:gnutls-native https://nvd.nist.gov/vuln/detail/CVE-2026-127040 *
CVE-2026-127231 (CVSSv3: 5.9): gnutls:gnutls-native https://nvd.nist.gov/vuln/detail/CVE-2026-127231 *
CVE-2026-128241 (CVSSv3: 4.4, CVSSv4: 4.1): expat:expat-native https://nvd.nist.gov/vuln/detail/CVE-2026-128241 *
CVE-2026-132825 (CVSSv3: 7.4): ruby:ruby-native https://nvd.nist.gov/vuln/detail/CVE-2026-132825 *
CVE-2026-133519 (CVSSv3: 5.5, CVSSv4: 6.8): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-133519 *
CVE-2026-134703 (CVSSv3: 3.7, CVSSv4: 6.3): expat:expat-native https://nvd.nist.gov/vuln/detail/CVE-2026-134703 *

Full list: Found 632 unpatched CVEs
CVE-2019-14899 (CVSSv2: 4.9, CVSSv3: 7.4): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2019-14899 *
CVE-2020-10774 (CVSSv2: 2.1, CVSSv3: 5.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2020-10774 *
CVE-2020-27748 (CVSSv2: 4.3, CVSSv3: 6.5): xdg-utils https://nvd.nist.gov/vuln/detail/CVE-2020-27748 *
CVE-2021-3714 (CVSSv3: 5.9): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2021-3714 *
CVE-2021-3864 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2021-3864 *
CVE-2021-47645 (CVSSv3: 5.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2021-47645 *
CVE-2022-4543 (CVSSv3: 5.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2022-4543 *
CVE-2023-3397 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2023-3397 *
CVE-2023-3640 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2023-3640 *
CVE-2023-6238 (CVSSv3: 6.7): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2023-6238 *
CVE-2023-6240 (CVSSv3: 6.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2023-6240 *
CVE-2024-2236 (CVSSv3: 5.9): libgcrypt:libgcrypt-native https://nvd.nist.gov/vuln/detail/CVE-2024-2236 *
CVE-2024-47850 (CVSSv3: 7.5): cups https://nvd.nist.gov/vuln/detail/CVE-2024-47850 *
CVE-2025-59529 (CVSSv3: 5.5): avahi https://nvd.nist.gov/vuln/detail/CVE-2025-59529 *
CVE-2026-5673 (CVSSv3: 7.1): libtheora https://nvd.nist.gov/vuln/detail/CVE-2026-5673 *
CVE-2026-6844 (CVSSv3: 5.5): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-6844 *
CVE-2026-6845 (CVSSv3: 5.0): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-6845 *
CVE-2026-12548 (CVSSv3: 4.2): libsoup https://nvd.nist.gov/vuln/detail/CVE-2026-12548 *
CVE-2026-12549 (CVSSv3: 4.8): libsoup https://nvd.nist.gov/vuln/detail/CVE-2026-12549 *
CVE-2026-14968 (CVSSv4: 7.0): ovmf:ovmf-native https://nvd.nist.gov/vuln/detail/CVE-2026-14968 *
CVE-2026-16052 (CVSSv4: 2.3): python3:python3-native https://nvd.nist.gov/vuln/detail/CVE-2026-16052 *
CVE-2026-18448 (CVSSv4: 5.6): ovmf:ovmf-native https://nvd.nist.gov/vuln/detail/CVE-2026-18448 *
CVE-2026-18477 (CVSSv3: 4.4): tar https://nvd.nist.gov/vuln/detail/CVE-2026-18477 *
CVE-2026-18487 (CVSSv3: 5.4): epiphany https://nvd.nist.gov/vuln/detail/CVE-2026-18487 *
CVE-2026-18508 (CVSSv3: 4.4): tar https://nvd.nist.gov/vuln/detail/CVE-2026-18508 *
CVE-2026-19552 (CVSS: N/A): python3:python3-native https://nvd.nist.gov/vuln/detail/CVE-2026-19552 *
CVE-2026-28529 (CVSSv3: 7.8, CVSSv4: 8.5): cryptodev-linux https://nvd.nist.gov/vuln/detail/CVE-2026-28529 *
CVE-2026-35190 (CVSSv3: 5.3): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-35190 *
CVE-2026-38752 (CVSSv3: 7.5): busybox https://nvd.nist.gov/vuln/detail/CVE-2026-38752 *
CVE-2026-38753 (CVSSv3: 7.5): busybox https://nvd.nist.gov/vuln/detail/CVE-2026-38753 *
CVE-2026-38755 (CVSSv3: 7.5): busybox https://nvd.nist.gov/vuln/detail/CVE-2026-38755 *
CVE-2026-40558 (CVSS: N/A): perl:perl-native https://nvd.nist.gov/vuln/detail/CVE-2026-40558 *
CVE-2026-53613 (CVSSv3: 7.0): util-linux:util-linux-libuuid:util-linux-libuuid-native:util-linux-native https://nvd.nist.gov/vuln/detail/CVE-2026-53613 *
CVE-2026-66337 (CVSSv3: 6.5): libsoup https://nvd.nist.gov/vuln/detail/CVE-2026-66337 *
CVE-2026-66338 (CVSSv3: 7.2): libsoup https://nvd.nist.gov/vuln/detail/CVE-2026-66338 *
CVE-2026-66339 (CVSSv3: 6.5): libsoup https://nvd.nist.gov/vuln/detail/CVE-2026-66339 *
CVE-2026-68086 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-68086 *
CVE-2026-71972 (CVSSv3: 5.9, CVSSv4: 6.0): u-boot-tools https://nvd.nist.gov/vuln/detail/CVE-2026-71972 *
CVE-2026-78376 (CVSSv3: 8.8): webkitgtk https://nvd.nist.gov/vuln/detail/CVE-2026-78376 *
CVE-2026-83596 (CVSSv3: 8.8): webkitgtk https://nvd.nist.gov/vuln/detail/CVE-2026-83596 *
CVE-2026-84785 (CVSS: N/A): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-84785 *
CVE-2026-84786 (CVSSv3: 7.5): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-84786 *
CVE-2026-88822 (CVSSv3: 6.5): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-88822 *
CVE-2026-88823 (CVSSv3: 7.5): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-88823 *
CVE-2026-90801 (CVSSv2: 4.3, CVSSv3: 6.6, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-90801 *
CVE-2026-90802 (CVSSv2: 3.2, CVSSv3: 4.4, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-90802 *
CVE-2026-90803 (CVSSv2: 4.3, CVSSv3: 6.8, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-90803 *
CVE-2026-90804 (CVSSv2: 4.3, CVSSv3: 6.1, CVSSv4: 2.4): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-90804 *
CVE-2026-90829 (CVSSv2: 4.3, CVSSv3: 5.3, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-90829 *
CVE-2026-90830 (CVSSv2: 4.3, CVSSv3: 5.3, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-90830 *
CVE-2026-90831 (CVSSv2: 4.3, CVSSv3: 5.3, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-90831 *
CVE-2026-91779 (CVSSv2: 1.7, CVSSv3: 3.3, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-91779 *
CVE-2026-91780 (CVSSv2: 1.7, CVSSv3: 3.3, CVSSv4: 4.8): binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite https://nvd.nist.gov/vuln/detail/CVE-2026-91780 *
CVE-2026-95690 (CVSSv3: 5.3): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-95690 *
CVE-2026-95691 (CVSSv3: 8.1): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-95691 *
CVE-2026-95692 (CVSSv3: 7.5): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-95692 *
CVE-2026-97631 (CVSSv4: 9.5): ovmf:ovmf-native https://nvd.nist.gov/vuln/detail/CVE-2026-97631 *
CVE-2026-98869 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-98869 *
CVE-2026-99271 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99271 *
CVE-2026-99272 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99272 *
CVE-2026-99273 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99273 *
CVE-2026-99274 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99274 *
CVE-2026-99275 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99275 *
CVE-2026-99276 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99276 *
CVE-2026-99277 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99277 *
CVE-2026-99278 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99278 *
CVE-2026-99279 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99279 *
CVE-2026-99280 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99280 *
CVE-2026-99281 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99281 *
CVE-2026-99282 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99282 *
CVE-2026-99283 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99283 *
CVE-2026-99287 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99287 *
CVE-2026-99288 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99288 *
CVE-2026-99289 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99289 *
CVE-2026-99290 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99290 *
CVE-2026-99291 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99291 *
CVE-2026-99292 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99292 *
CVE-2026-99293 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99293 *
CVE-2026-99295 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99295 *
CVE-2026-99296 (CVSSv3: 7.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99296 *
CVE-2026-99297 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99297 *
CVE-2026-99298 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99298 *
CVE-2026-99299 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99299 *
CVE-2026-99300 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99300 *
CVE-2026-99301 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99301 *
CVE-2026-99302 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99302 *
CVE-2026-99303 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99303 *
CVE-2026-99304 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99304 *
CVE-2026-99305 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99305 *
CVE-2026-99306 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99306 *
CVE-2026-99307 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99307 *
CVE-2026-99308 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99308 *
CVE-2026-99309 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99309 *
CVE-2026-99310 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99310 *
CVE-2026-99311 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99311 *
CVE-2026-99312 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99312 *
CVE-2026-99314 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99314 *
CVE-2026-99315 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99315 *
CVE-2026-99316 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99316 *
CVE-2026-99317 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99317 *
CVE-2026-99318 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99318 *
CVE-2026-99319 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99319 *
CVE-2026-99320 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99320 *
CVE-2026-99322 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99322 *
CVE-2026-99323 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99323 *
CVE-2026-99324 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99324 *
CVE-2026-99325 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99325 *
CVE-2026-99326 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99326 *
CVE-2026-99327 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99327 *
CVE-2026-99328 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99328 *
CVE-2026-99329 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99329 *
CVE-2026-99330 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99330 *
CVE-2026-99331 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99331 *
CVE-2026-99332 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99332 *
CVE-2026-99333 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99333 *
CVE-2026-99334 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99334 *
CVE-2026-99335 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99335 *
CVE-2026-99336 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99336 *
CVE-2026-99337 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99337 *
CVE-2026-99338 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99338 *
CVE-2026-99339 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99339 *
CVE-2026-99340 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99340 *
CVE-2026-99341 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99341 *
CVE-2026-99342 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99342 *
CVE-2026-99343 (CVSSv3: 7.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99343 *
CVE-2026-99344 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99344 *
CVE-2026-99345 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99345 *
CVE-2026-99346 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99346 *
CVE-2026-99347 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99347 *
CVE-2026-99348 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99348 *
CVE-2026-99349 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99349 *
CVE-2026-99350 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99350 *
CVE-2026-99351 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99351 *
CVE-2026-99352 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99352 *
CVE-2026-99353 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99353 *
CVE-2026-99354 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99354 *
CVE-2026-99355 (CVSSv3: 8.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99355 *
CVE-2026-99356 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99356 *
CVE-2026-99357 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99357 *
CVE-2026-99358 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99358 *
CVE-2026-99359 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99359 *
CVE-2026-99360 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99360 *
CVE-2026-99361 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99361 *
CVE-2026-99362 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99362 *
CVE-2026-99363 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99363 *
CVE-2026-99364 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99364 *
CVE-2026-99365 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99365 *
CVE-2026-99366 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99366 *
CVE-2026-99367 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99367 *
CVE-2026-99368 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99368 *
CVE-2026-99369 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99369 *
CVE-2026-99370 (CVSSv3: 9.4): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99370 *
CVE-2026-99371 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99371 *
CVE-2026-99372 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99372 *
CVE-2026-99373 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99373 *
CVE-2026-99374 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99374 *
CVE-2026-99375 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99375 *
CVE-2026-99376 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99376 *
CVE-2026-99377 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99377 *
CVE-2026-99378 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99378 *
CVE-2026-99379 (CVSSv3: 7.3): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99379 *
CVE-2026-99380 (CVSSv3: 8.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99380 *
CVE-2026-99381 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99381 *
CVE-2026-99382 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99382 *
CVE-2026-99383 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99383 *
CVE-2026-99384 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99384 *
CVE-2026-99385 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99385 *
CVE-2026-99386 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99386 *
CVE-2026-99387 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99387 *
CVE-2026-99388 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99388 *
CVE-2026-99389 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99389 *
CVE-2026-99390 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99390 *
CVE-2026-99391 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99391 *
CVE-2026-99392 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99392 *
CVE-2026-99393 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99393 *
CVE-2026-99394 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99394 *
CVE-2026-99395 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99395 *
CVE-2026-99396 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99396 *
CVE-2026-99397 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99397 *
CVE-2026-99398 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99398 *
CVE-2026-99399 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99399 *
CVE-2026-99400 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99400 *
CVE-2026-99401 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99401 *
CVE-2026-99403 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99403 *
CVE-2026-99404 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99404 *
CVE-2026-99405 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99405 *
CVE-2026-99406 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99406 *
CVE-2026-99407 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99407 *
CVE-2026-99408 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99408 *
CVE-2026-99409 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99409 *
CVE-2026-99410 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99410 *
CVE-2026-99411 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99411 *
CVE-2026-99412 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99412 *
CVE-2026-99413 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99413 *
CVE-2026-99414 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99414 *
CVE-2026-99415 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99415 *
CVE-2026-99416 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99416 *
CVE-2026-99417 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99417 *
CVE-2026-99418 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99418 *
CVE-2026-99419 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99419 *
CVE-2026-99420 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99420 *
CVE-2026-99421 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99421 *
CVE-2026-99422 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99422 *
CVE-2026-99423 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99423 *
CVE-2026-99424 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99424 *
CVE-2026-99425 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99425 *
CVE-2026-99426 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99426 *
CVE-2026-99427 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99427 *
CVE-2026-99428 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99428 *
CVE-2026-99429 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99429 *
CVE-2026-99430 (CVSSv3: 7.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99430 *
CVE-2026-99431 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99431 *
CVE-2026-99432 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99432 *
CVE-2026-99433 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99433 *
CVE-2026-99434 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99434 *
CVE-2026-99435 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99435 *
CVE-2026-99436 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99436 *
CVE-2026-99437 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99437 *
CVE-2026-99438 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99438 *
CVE-2026-99439 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99439 *
CVE-2026-99440 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99440 *
CVE-2026-99441 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99441 *
CVE-2026-99442 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99442 *
CVE-2026-99443 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99443 *
CVE-2026-99444 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99444 *
CVE-2026-99445 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99445 *
CVE-2026-99446 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99446 *
CVE-2026-99447 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99447 *
CVE-2026-99448 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99448 *
CVE-2026-99449 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99449 *
CVE-2026-99450 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99450 *
CVE-2026-99451 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99451 *
CVE-2026-99452 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99452 *
CVE-2026-99453 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99453 *
CVE-2026-99454 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99454 *
CVE-2026-99455 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99455 *
CVE-2026-99456 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99456 *
CVE-2026-99457 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99457 *
CVE-2026-99458 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99458 *
CVE-2026-99459 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99459 *
CVE-2026-99460 (CVSSv3: 8.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99460 *
CVE-2026-99461 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99461 *
CVE-2026-99462 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99462 *
CVE-2026-99463 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99463 *
CVE-2026-99464 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99464 *
CVE-2026-99465 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99465 *
CVE-2026-99466 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99466 *
CVE-2026-99467 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99467 *
CVE-2026-99468 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99468 *
CVE-2026-99469 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99469 *
CVE-2026-99470 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99470 *
CVE-2026-99471 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99471 *
CVE-2026-99472 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99472 *
CVE-2026-99473 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99473 *
CVE-2026-99474 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99474 *
CVE-2026-99475 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99475 *
CVE-2026-99476 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99476 *
CVE-2026-99477 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99477 *
CVE-2026-99478 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99478 *
CVE-2026-99479 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99479 *
CVE-2026-99480 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99480 *
CVE-2026-99481 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99481 *
CVE-2026-99482 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99482 *
CVE-2026-99483 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99483 *
CVE-2026-99484 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99484 *
CVE-2026-99485 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99485 *
CVE-2026-99486 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99486 *
CVE-2026-99487 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99487 *
CVE-2026-99488 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99488 *
CVE-2026-99489 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99489 *
CVE-2026-99490 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99490 *
CVE-2026-99491 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99491 *
CVE-2026-99492 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99492 *
CVE-2026-99493 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99493 *
CVE-2026-99494 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99494 *
CVE-2026-99495 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99495 *
CVE-2026-99496 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99496 *
CVE-2026-99497 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99497 *
CVE-2026-99498 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99498 *
CVE-2026-99499 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99499 *
CVE-2026-99500 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99500 *
CVE-2026-99501 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99501 *
CVE-2026-99502 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99502 *
CVE-2026-99503 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99503 *
CVE-2026-99504 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99504 *
CVE-2026-99505 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99505 *
CVE-2026-99506 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99506 *
CVE-2026-99507 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99507 *
CVE-2026-99508 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99508 *
CVE-2026-99509 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99509 *
CVE-2026-99510 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99510 *
CVE-2026-99511 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99511 *
CVE-2026-99512 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99512 *
CVE-2026-99513 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99513 *
CVE-2026-99514 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99514 *
CVE-2026-99515 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99515 *
CVE-2026-99516 (CVSSv3: 7.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99516 *
CVE-2026-99517 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99517 *
CVE-2026-99518 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99518 *
CVE-2026-99519 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99519 *
CVE-2026-99520 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99520 *
CVE-2026-99521 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99521 *
CVE-2026-99522 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99522 *
CVE-2026-99523 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99523 *
CVE-2026-99524 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99524 *
CVE-2026-99525 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99525 *
CVE-2026-99526 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99526 *
CVE-2026-99527 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99527 *
CVE-2026-99528 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99528 *
CVE-2026-99529 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99529 *
CVE-2026-99530 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99530 *
CVE-2026-99531 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99531 *
CVE-2026-99532 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99532 *
CVE-2026-99533 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99533 *
CVE-2026-99534 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99534 *
CVE-2026-99535 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99535 *
CVE-2026-99536 (CVSSv3: 7.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99536 *
CVE-2026-99537 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99537 *
CVE-2026-99538 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99538 *
CVE-2026-99539 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99539 *
CVE-2026-99540 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99540 *
CVE-2026-99541 (CVSSv3: 8.3): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99541 *
CVE-2026-99542 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99542 *
CVE-2026-99543 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99543 *
CVE-2026-99544 (CVSSv3: 9.3): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99544 *
CVE-2026-99545 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99545 *
CVE-2026-99546 (CVSSv3: 7.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99546 *
CVE-2026-99547 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99547 *
CVE-2026-99548 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99548 *
CVE-2026-99549 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99549 *
CVE-2026-99550 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99550 *
CVE-2026-99551 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99551 *
CVE-2026-99552 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99552 *
CVE-2026-99553 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99553 *
CVE-2026-99554 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99554 *
CVE-2026-99555 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99555 *
CVE-2026-99556 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99556 *
CVE-2026-99557 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99557 *
CVE-2026-99558 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99558 *
CVE-2026-99559 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99559 *
CVE-2026-99566 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99566 *
CVE-2026-99567 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99567 *
CVE-2026-99568 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99568 *
CVE-2026-99569 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99569 *
CVE-2026-99570 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99570 *
CVE-2026-99571 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99571 *
CVE-2026-99572 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99572 *
CVE-2026-99573 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99573 *
CVE-2026-99574 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99574 *
CVE-2026-99575 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99575 *
CVE-2026-99576 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99576 *
CVE-2026-99577 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99577 *
CVE-2026-99578 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99578 *
CVE-2026-99579 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99579 *
CVE-2026-99580 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99580 *
CVE-2026-99581 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99581 *
CVE-2026-99582 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99582 *
CVE-2026-99583 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99583 *
CVE-2026-99584 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99584 *
CVE-2026-99585 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99585 *
CVE-2026-99586 (CVSSv3: 8.2): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99586 *
CVE-2026-99587 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99587 *
CVE-2026-99588 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99588 *
CVE-2026-99589 (CVSSv3: 8.3): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99589 *
CVE-2026-99590 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99590 *
CVE-2026-99591 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99591 *
CVE-2026-99592 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99592 *
CVE-2026-99593 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99593 *
CVE-2026-99594 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99594 *
CVE-2026-99595 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99595 *
CVE-2026-99596 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99596 *
CVE-2026-99597 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99597 *
CVE-2026-99598 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99598 *
CVE-2026-99599 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99599 *
CVE-2026-99600 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99600 *
CVE-2026-99601 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99601 *
CVE-2026-99602 (CVSSv3: 7.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99602 *
CVE-2026-99603 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99603 *
CVE-2026-99604 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99604 *
CVE-2026-99605 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99605 *
CVE-2026-99606 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99606 *
CVE-2026-99607 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99607 *
CVE-2026-99608 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99608 *
CVE-2026-99609 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99609 *
CVE-2026-99610 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99610 *
CVE-2026-99611 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99611 *
CVE-2026-99612 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99612 *
CVE-2026-99613 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99613 *
CVE-2026-99614 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99614 *
CVE-2026-99615 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99615 *
CVE-2026-99616 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99616 *
CVE-2026-99617 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99617 *
CVE-2026-99618 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99618 *
CVE-2026-99619 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99619 *
CVE-2026-99620 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99620 *
CVE-2026-99621 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99621 *
CVE-2026-99622 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99622 *
CVE-2026-99623 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99623 *
CVE-2026-99624 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99624 *
CVE-2026-99625 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99625 *
CVE-2026-99626 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99626 *
CVE-2026-99627 (CVSSv3: 7.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99627 *
CVE-2026-99628 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99628 *
CVE-2026-99629 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99629 *
CVE-2026-99630 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99630 *
CVE-2026-99631 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99631 *
CVE-2026-99632 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99632 *
CVE-2026-99633 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99633 *
CVE-2026-99634 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99634 *
CVE-2026-99635 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99635 *
CVE-2026-99636 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99636 *
CVE-2026-99637 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99637 *
CVE-2026-99638 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99638 *
CVE-2026-99639 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99639 *
CVE-2026-99640 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99640 *
CVE-2026-99641 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99641 *
CVE-2026-99642 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99642 *
CVE-2026-99643 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99643 *
CVE-2026-99644 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99644 *
CVE-2026-99645 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99645 *
CVE-2026-99646 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99646 *
CVE-2026-99647 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99647 *
CVE-2026-99648 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99648 *
CVE-2026-99649 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99649 *
CVE-2026-99650 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99650 *
CVE-2026-99651 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99651 *
CVE-2026-99652 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99652 *
CVE-2026-99653 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99653 *
CVE-2026-99654 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99654 *
CVE-2026-99655 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99655 *
CVE-2026-99656 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99656 *
CVE-2026-99657 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99657 *
CVE-2026-99658 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99658 *
CVE-2026-99659 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99659 *
CVE-2026-99660 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99660 *
CVE-2026-99661 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99661 *
CVE-2026-99662 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99662 *
CVE-2026-99663 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99663 *
CVE-2026-99664 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99664 *
CVE-2026-99665 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99665 *
CVE-2026-99666 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99666 *
CVE-2026-99667 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99667 *
CVE-2026-99668 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99668 *
CVE-2026-99669 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99669 *
CVE-2026-99670 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99670 *
CVE-2026-99671 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99671 *
CVE-2026-99672 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99672 *
CVE-2026-99673 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99673 *
CVE-2026-99674 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99674 *
CVE-2026-99675 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99675 *
CVE-2026-99676 (CVSSv3: 9.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99676 *
CVE-2026-99677 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99677 *
CVE-2026-99678 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99678 *
CVE-2026-99679 (CVSSv3: 9.4): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99679 *
CVE-2026-99680 (CVSSv3: 9.4): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99680 *
CVE-2026-99681 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99681 *
CVE-2026-99682 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99682 *
CVE-2026-99683 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99683 *
CVE-2026-99684 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99684 *
CVE-2026-99685 (CVSSv3: 8.4): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99685 *
CVE-2026-99686 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99686 *
CVE-2026-99687 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99687 *
CVE-2026-99688 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99688 *
CVE-2026-99689 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99689 *
CVE-2026-99690 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99690 *
CVE-2026-99691 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99691 *
CVE-2026-99692 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99692 *
CVE-2026-99693 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99693 *
CVE-2026-99694 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99694 *
CVE-2026-99695 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99695 *
CVE-2026-99696 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99696 *
CVE-2026-99697 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99697 *
CVE-2026-99698 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99698 *
CVE-2026-99699 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99699 *
CVE-2026-99700 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99700 *
CVE-2026-99701 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99701 *
CVE-2026-99702 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99702 *
CVE-2026-99703 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99703 *
CVE-2026-99704 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99704 *
CVE-2026-99705 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99705 *
CVE-2026-99706 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99706 *
CVE-2026-99707 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99707 *
CVE-2026-99708 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99708 *
CVE-2026-99709 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99709 *
CVE-2026-99710 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99710 *
CVE-2026-99711 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99711 *
CVE-2026-99712 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99712 *
CVE-2026-99713 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99713 *
CVE-2026-99714 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99714 *
CVE-2026-99716 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99716 *
CVE-2026-99717 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99717 *
CVE-2026-99718 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99718 *
CVE-2026-99719 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99719 *
CVE-2026-99720 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99720 *
CVE-2026-99721 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99721 *
CVE-2026-99722 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99722 *
CVE-2026-99723 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99723 *
CVE-2026-99724 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99724 *
CVE-2026-99725 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99725 *
CVE-2026-99726 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99726 *
CVE-2026-99727 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99727 *
CVE-2026-99728 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99728 *
CVE-2026-99729 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99729 *
CVE-2026-99730 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99730 *
CVE-2026-99731 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99731 *
CVE-2026-99732 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99732 *
CVE-2026-99733 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99733 *
CVE-2026-99734 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99734 *
CVE-2026-99735 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99735 *
CVE-2026-99736 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99736 *
CVE-2026-99737 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99737 *
CVE-2026-99738 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99738 *
CVE-2026-99739 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99739 *
CVE-2026-99740 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99740 *
CVE-2026-99741 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99741 *
CVE-2026-99742 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99742 *
CVE-2026-99743 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99743 *
CVE-2026-99744 (CVSSv3: 7.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99744 *
CVE-2026-99745 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99745 *
CVE-2026-99746 (CVSSv3: 7.0): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99746 *
CVE-2026-99747 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99747 *
CVE-2026-99748 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99748 *
CVE-2026-99749 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99749 *
CVE-2026-99750 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99750 *
CVE-2026-99751 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99751 *
CVE-2026-99752 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99752 *
CVE-2026-99753 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99753 *
CVE-2026-99754 (CVSSv3: 7.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99754 *
CVE-2026-99755 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99755 *
CVE-2026-99756 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99756 *
CVE-2026-99757 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99757 *
CVE-2026-99758 (CVSSv3: 7.5): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99758 *
CVE-2026-99759 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99759 *
CVE-2026-99760 (CVSSv3: 7.6): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99760 *
CVE-2026-99761 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99761 *
CVE-2026-99762 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99762 *
CVE-2026-99763 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99763 *
CVE-2026-99764 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99764 *
CVE-2026-99765 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99765 *
CVE-2026-99766 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99766 *
CVE-2026-99767 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99767 *
CVE-2026-99768 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99768 *
CVE-2026-99769 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99769 *
CVE-2026-99770 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99770 *
CVE-2026-99771 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99771 *
CVE-2026-99772 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99772 *
CVE-2026-99773 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99773 *
CVE-2026-99774 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99774 *
CVE-2026-99775 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99775 *
CVE-2026-99776 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99776 *
CVE-2026-99777 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99777 *
CVE-2026-99778 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99778 *
CVE-2026-99779 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99779 *
CVE-2026-99780 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99780 *
CVE-2026-99781 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99781 *
CVE-2026-99782 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99782 *
CVE-2026-99783 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99783 *
CVE-2026-99784 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99784 *
CVE-2026-99785 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99785 *
CVE-2026-99786 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99786 *
CVE-2026-99787 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99787 *
CVE-2026-99788 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99788 *
CVE-2026-99789 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99789 *
CVE-2026-99790 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99790 *
CVE-2026-99791 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99791 *
CVE-2026-99792 (CVSSv3: 8.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99792 *
CVE-2026-99793 (CVSSv3: 8.1): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99793 *
CVE-2026-99794 (CVSSv3: 8.3): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99794 *
CVE-2026-99795 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99795 *
CVE-2026-99796 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99796 *
CVE-2026-99797 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99797 *
CVE-2026-99798 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99798 *
CVE-2026-99799 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99799 *
CVE-2026-99800 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99800 *
CVE-2026-99801 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99801 *
CVE-2026-99802 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99802 *
CVE-2026-99803 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99803 *
CVE-2026-99804 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99804 *
CVE-2026-99805 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99805 *
CVE-2026-99806 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99806 *
CVE-2026-99807 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99807 *
CVE-2026-99808 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99808 *
CVE-2026-99809 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99809 *
CVE-2026-99810 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99810 *
CVE-2026-99811 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-99811 *
CVE-2026-100080 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-100080 *
CVE-2026-100081 (CVSSv3: 7.8): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-100081 *
CVE-2026-100082 (CVSS: N/A): linux-yocto https://nvd.nist.gov/vuln/detail/CVE-2026-100082 *
CVE-2026-103995 (CVSSv4: 2.0): python3:python3-native https://nvd.nist.gov/vuln/detail/CVE-2026-103995 *
CVE-2026-107189 (CVSSv4: 4.6): m4:m4-native https://nvd.nist.gov/vuln/detail/CVE-2026-107189 *
CVE-2026-107493 (CVSSv3: 7.7): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-107493 *
CVE-2026-107494 (CVSSv3: 7.5): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-107494 *
CVE-2026-107496 (CVSSv3: 7.5): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-107496 *
CVE-2026-107784 (CVSSv4: 6.3): python3:python3-native https://nvd.nist.gov/vuln/detail/CVE-2026-107784 *
CVE-2026-107885 (CVSSv3: 5.5): cups https://nvd.nist.gov/vuln/detail/CVE-2026-107885 *
CVE-2026-109909 (CVSSv3: 6.1): libxfont2 https://nvd.nist.gov/vuln/detail/CVE-2026-109909 *
CVE-2026-109920 (CVSSv3: 5.5): libxfont2 https://nvd.nist.gov/vuln/detail/CVE-2026-109920 *
CVE-2026-112271 (CVSSv3: 5.5, CVSSv4: 6.8): libdisplay-info https://nvd.nist.gov/vuln/detail/CVE-2026-112271 *
CVE-2026-112272 (CVSSv3: 5.5, CVSSv4: 6.8): libdisplay-info https://nvd.nist.gov/vuln/detail/CVE-2026-112272 *
CVE-2026-115559 (CVSSv4: 6.3): python3:python3-native https://nvd.nist.gov/vuln/detail/CVE-2026-115559 *
CVE-2026-115791 (CVSSv4: 5.3): python3:python3-native https://nvd.nist.gov/vuln/detail/CVE-2026-115791 *
CVE-2026-115863 (CVSSv3: 7.6): connman https://nvd.nist.gov/vuln/detail/CVE-2026-115863 *
CVE-2026-116566 (CVSSv4: 5.3): python3:python3-native https://nvd.nist.gov/vuln/detail/CVE-2026-116566 *
CVE-2026-119586 (CVSSv3: 7.8, CVSSv4: 8.5): sqlite3:sqlite3-native https://nvd.nist.gov/vuln/detail/CVE-2026-119586 *
CVE-2026-121481 (CVSSv3: 5.9): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-121481 *
CVE-2026-121482 (CVSSv3: 7.5): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-121482 *
CVE-2026-121758 (CVSSv3: 5.9): glibc https://nvd.nist.gov/vuln/detail/CVE-2026-121758 *
CVE-2026-124249 (CVSSv4: 6.3): python3:python3-native https://nvd.nist.gov/vuln/detail/CVE-2026-124249 *
CVE-2026-124709 (CVSSv3: 7.5): openssl:openssl-native https://nvd.nist.gov/vuln/detail/CVE-2026-124709 *
CVE-2026-126765 (CVSSv3: 3.7): glibc https://nvd.nist.gov/vuln/detail/CVE-2026-126765 *
CVE-2026-130335 (CVSSv3: 2.9): zip:zip-native https://nvd.nist.gov/vuln/detail/CVE-2026-130335 *
CVE-2026-134832 (CVSSv3: 3.3, CVSSv4: 4.8): vim:vim-tiny https://nvd.nist.gov/vuln/detail/CVE-2026-134832 *
CVE-2026-135733 (CVSSv3: 6.5, CVSSv4: 6.9): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-135733 *
CVE-2026-136411 (CVSSv3: 9.8, CVSSv4: 9.3): busybox https://nvd.nist.gov/vuln/detail/CVE-2026-136411 *
CVE-2026-136613 (CVSSv3: 7.5): inetutils https://nvd.nist.gov/vuln/detail/CVE-2026-136613 *
CVE-2026-136614 (CVSSv3: 5.9): inetutils https://nvd.nist.gov/vuln/detail/CVE-2026-136614 *
CVE-2026-137067 (CVSSv3: 5.3, CVSSv4: 5.8): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137067 *
CVE-2026-137068 (CVSSv3: 4.7, CVSSv4: 5.7): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137068 *
CVE-2026-137069 (CVSSv3: 4.7, CVSSv4: 5.7): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137069 *
CVE-2026-137072 (CVSSv3: 5.3, CVSSv4: 5.8): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137072 *
CVE-2026-137073 (CVSSv3: 5.8, CVSSv4: 5.8): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137073 *
CVE-2026-137074 (CVSSv3: 4.7, CVSSv4: 5.7): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137074 *
CVE-2026-137075 (CVSSv3: 3.6, CVSSv4: 2.0): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137075 *
CVE-2026-137076 (CVSSv3: 2.5, CVSSv4: 2.0): ffmpeg https://nvd.nist.gov/vuln/detail/CVE-2026-137076 *
CVE-2026-137078 (CVSSv3: 4.4, CVSSv4: 4.8): libvorbis https://nvd.nist.gov/vuln/detail/CVE-2026-137078 *
CVE-2026-137079 (CVSSv3: 6.1, CVSSv4: 6.9): libvorbis https://nvd.nist.gov/vuln/detail/CVE-2026-137079 *
CVE-2026-137081 (CVSSv3: 3.3, CVSSv4: 4.8): flac https://nvd.nist.gov/vuln/detail/CVE-2026-137081 *
CVE-2026-137082 (CVSSv3: 4.7, CVSSv4: 5.7): libxml2:libxml2-native https://nvd.nist.gov/vuln/detail/CVE-2026-137082 *
CVE-2026-137307 (CVSSv3: 5.0, CVSSv4: 2.3): wpa-supplicant https://nvd.nist.gov/vuln/detail/CVE-2026-137307 *
CVE-2026-137327 (CVSSv3: 3.3, CVSSv4: 4.8): mtools https://nvd.nist.gov/vuln/detail/CVE-2026-137327 *
CVE-2026-137951 (CVSSv3: 4.8, CVSSv4: 6.3): expat:expat-native https://nvd.nist.gov/vuln/detail/CVE-2026-137951 *
CVE-2026-137992 (CVSSv3: 7.5, CVSSv4: 8.7): expat:expat-native https://nvd.nist.gov/vuln/detail/CVE-2026-137992 *

Summary of CVE counts by recipe:
  linux-yocto: 542
  openssl:openssl-native: 14
  binutils:binutils-cross-x86_64:binutils-native:binutils-testsuite: 11
  python3:python3-native: 8
  libxml2:libxml2-native: 8
  libsoup: 5
  busybox: 4
  ovmf:ovmf-native: 3
  cups: 2
  tar: 2
  webkitgtk: 2
  libxfont2: 2
  libdisplay-info: 2
  glibc: 2
  ffmpeg: 2
  inetutils: 2
  libvorbis: 2
  expat:expat-native: 2
  xdg-utils: 1
  libgcrypt:libgcrypt-native: 1
  avahi: 1
  libtheora: 1
  epiphany: 1
  cryptodev-linux: 1
  perl:perl-native: 1
  util-linux:util-linux-libuuid:util-linux-libuuid-native:util-linux-native: 1
  u-boot-tools: 1
  m4:m4-native: 1
  connman: 1
  sqlite3:sqlite3-native: 1
  zip:zip-native: 1
  vim:vim-tiny: 1
  flac: 1
  wpa-supplicant: 1
  mtools: 1

For further information see: https://valkyrie.yocto.io/pub/non-release/patchmetrics/

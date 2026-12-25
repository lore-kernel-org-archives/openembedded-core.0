Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.22382.1798176765085890607
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 21:32:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=J1Jle+9C;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5618489eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 21:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798176764; x=1798781564; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIUH7Bi/WCprXth05Eggd00goQHrpd1NnVQhU4jzjiU=;
        b=J1Jle+9CM5+44UMs9SnwF7pr4PkOeQiPxcELdqTfzoZ7ITXApIwburzIkZZtmA6YQ6
         iUbj+07Oi7+z36WqDjA9UwI0+/6BhPk+fyA4FHyXOnhjVu5xJPcaa+Ptlvmk8N7m0lCD
         fZ04sGWgivJtzgJF6HlbzK4ls3XhaljcfLbrpM47r1Wb7WQ1ZDG5KghFkY9P2jt7e6Qs
         LB5rmI1HatGfwHdrdfv0K/QDGhTHARnatdUR+IAIdgpRtdtSSobmrIr+5BvJ/gjJ45eP
         COs+w2N7M3orXiCgTZjYjR4mjXuJqZ50JDTK0SY69sT+5h14P8wGjwBktm9nKV88F4MP
         iCgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176764; x=1798781564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZIUH7Bi/WCprXth05Eggd00goQHrpd1NnVQhU4jzjiU=;
        b=GyOa02y8ZdlogofNaC8qRv1DTTRNlqi/wzLztWKjGaFMb18DKpZw8fE59U5nzZGNFm
         UDtXDSP3sp4qk5xWMutctDAL+qCMPdRy08P+6xk0NMQwtKTqBN0BBnvgarcpyt5VbrHN
         OMuMV7ookGu/+uaDiRwOkVueYEy/kGOjQfp0od8GmNHDtsRkHxZKYhZXS5nwJNMprAvg
         nddEYEyPO7zJ+FV0zKMGgMsa/Rd2fW48mJykf41UfzSaHy3M7muEsts+RNv+56zHSQ7G
         yWzYqbdxq6/uAZSiurKODrv9WAoNe8fDUKJF+kmxmlSy8/sBCXTDXglS0Haa9roVniSe
         eacQ==
X-Gm-Message-State: AB4q+uEvbjmjYTyUs1e3DxuohQu3sT9v89KkcSAqBSwA3miIC3RIwDLE
	ZclL2miAJH7iPFiBn9j9z/VtkXtEHi+GbJqWQrsj+lAo6Cz49cg9CZicrTJdjJbaBt/DHQ==
X-Gm-Gg: AZFdTZdJMUjAkq9yY59P79CdbeqwF6le7CtYtTmNtvasTWQkhRBUcqC353y5IchhcGF
	0j0jVBSXnRzcSMM74QuCPajN7iLcxAlJpl8Cs6Gs7X+TDU2fbU3W5MwRpTauoDz6MYOQnxUFdl/
	5JYC6Usl0lhWwPJfOKMgqNNAfzz5JaSR31+RyiAVtIvdN4ke3E3eGZ6hTsLL+H6qihk9r5W9f+f
	biCCHJ8csfYjUwv1UXkWPXtq0BLMmP4t1TI+7IDc1Jtbgknp/lwrIrrQig3lKZChR6tt5lYN6pn
	2qHjJgAN9Ej5dNQLLj6H2VL3Xsuol0qMyVuwPrSe6GFX6n+6rW8HBymmw2sBYOS+K8ggX9m+2qY
	aiwIzwzJCUCsf+2B23X2LOS3Dkg4PKZWq+XJCx2qhFzM2EzZivAqmV8uzpWZJ/Fk1vRJUIa+j63
	8cOXkZJ1UaZUWndqsJOpFMiVbzlWQkOelU5OgQ368KymrLnKD/IqXCFADFQwdFg1pklYtI3xKa/
	9Lb5VHU/KtLcWX19Ol9ZSrNOKqa5Pnz6IIOnZtqsJyrQ9eIwfXWgEjQdZ0+u2mCCBRshxGXKdLX
	r5LJjd8E2iA09jhJkv8FjJR1OyoaNcuoRuRiUoGe4HL0jhfpk3QJ6ncthq7yv1Q78Dlz7skM4X5
	C0gajy2k3K71wYgGbbI65AAjd2nXdVVfrV/EAOjYKpSHB+Qe0gLDXLgkGZiwYsrvZrng0sx3Laj
	odtK83Rx5ni1n2pt1P7UwzHiuqYVLNJgix3My9x9AZnMPnWJCNsJGX7KRqXdZdGNC6nqqPvRt+S
	a4BSwiwnti0+aEcmbQiRL+7GnwVYDCPzacrP0hQ+JuNZvoLSF+Xx21dvo8/p6a5mxOxkhSVChB1
	PqG8lMuut3cKMPys9GmjYzJnuQ==
X-Received: by 2002:a05:7300:2302:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38b145b171cmr13656308eec.0.1798176764333;
        Thu, 24 Dec 2026 21:32:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm5920863eec.14.2026.12.24.21.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:32:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH 2/2] libsoup: Do not use Apache from the build host for the tests
Date: Thu, 24 Dec 2026 21:32:32 -0800
Message-ID: <20261225053232.3173836-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225053232.3173836-1-khem.raj@oss.qualcomm.com>
References: <20261225053232.3173836-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 05:32:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253663
Content-Type: text/plain; charset="utf-8"

meson.build looks for apachectl and httpd in /sbin and /usr/sbin, outside
of the hosttools PATH. If the build host has Apache installed, the tests
that need it are enabled with the host's paths and then fail on target,
which has no Apache:

  Could not start apache
  FAIL: libsoup-3.0/auth-test.test (Child process exited with code 1)

Point both programs at 'false' in the cross file, so that the version
check fails and these tests are skipped on every build host.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta/recipes-support/libsoup/libsoup_3.8.1.bb | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-support/libsoup/libsoup_3.8.1.bb b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
index 0d652ff8ad..ebf67a356f 100644
--- a/meta/recipes-support/libsoup/libsoup_3.8.1.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
@@ -31,11 +31,13 @@ PACKAGECONFIG[sysprof] = "-Dsysprof=enabled,-Dsysprof=disabled,sysprof"
 PACKAGECONFIG[tests] = "-Dtests=true -Dinstalled_tests=true,-Dtests=false -Dinstalled_tests=false"
 PACKAGECONFIG[zstd] = "-Dzstd=enabled,-Dzstd=disabled,zstd"
 
-# Tell libsoup where the target ntlm_auth is installed
+# Tell libsoup where the target ntlm_auth is installed, and keep it from using Apache on the build host
 do_write_config:append:class-target() {
     cat >${WORKDIR}/soup.cross <<EOF
 [binaries]
 ntlm_auth = '${bindir}/ntlm_auth'
+apachectl = 'false'
+httpd2 = 'false'
 EOF
 }
 EXTRA_OEMESON:append:class-target = " --cross-file ${WORKDIR}/soup.cross"

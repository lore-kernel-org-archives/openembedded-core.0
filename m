Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3090.1796092825788779473
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:40:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kAZccKAV;
 spf=pass (domain: konsulko.com, ip: 209.85.210.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so7980049b3a.0
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 18:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092825; x=1796697625; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jvu5Jye9ItTS1Sfu6oUyOBrdgAIqVQALW4wLlN7u/74=;
        b=kAZccKAVHH95/fHxruj1QTk2vk5B7XhYd8hKg/jFO7xb6L1c3orCgDTuLzY9lZV6mQ
         zzXgk3RWpLZkFojAd81ttqwZs7ysKa/Rot+evFPYvVz7SakQUOUPjJUEuRhSTtFQIgwg
         vHZZ8dOEwkFB6D22SafCn4p1o1gx2kKV4YfnI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092825; x=1796697625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jvu5Jye9ItTS1Sfu6oUyOBrdgAIqVQALW4wLlN7u/74=;
        b=oL6QlRHsT3HRbRiJZKjcZ75nVuxbg26ivyBavTSg/OrP+Lg4K81xYh8pOYhVWbFJHF
         5G2OJLtp/RlKsEGNkCB6P9tqtRA960ibGkNMMriFrkRx9dGfzGZPBH7HC2M3qKPe7HUq
         /caBM355OmMFHSEI/a0EjB3tNjZwly0tx/lNGYwBMXCt513PbySO8FzWXT/UbQArM/aw
         aoTwbO3QqcFsQhg/FJZB0u392xI2wZIdVACIvXNx6Yk0PzvqQabMvBwfOIIyb5R2qkRS
         ilS/VOPOmzOWcM/TEFEM0/y4lc+POT+pNJ4K9bAaHFSsrTtgkAs7UqbFE/7DcQSVMxab
         ONAQ==
X-Gm-Message-State: APuU4Z+HgDXwNwcO5Hi04oSXMGhaus6ndilKBzboRxWLNevybuJW2w5z
	PNwx6/3vR0PuINKpt81oFBJS8/BbIK18qwSuBlC85rSgN4BFN2qGzreEtp4HgHKLvIGG5zTHAL5
	eJDnh
X-Gm-Gg: AZFdTZdFi9jJHBO0kX/ltkmX/cKuVF6IWRrUgl2xo2K4F0dD/96LRl1nws91Qk8J58L
	F4AUJhV3P5In8ONofc3MSi7tWK5HKIEMZP8Uh3q7m+y3YDQfzsvW8Fj1AOKVq9ztW4dPtqMlMiv
	m7TW+MGXBK6Bj4+1Tq/uepGkGyAqDAxwFKPS9kwKc0MpeWL/8C7ZFE1rg8MxhoxwXud2TsMwcbf
	TxjbbkveGgcnSsaukB9WIAkY3NJHEMHemK2OnuWj+mSthlhz8u7syaciwoUVS3fMCm+C96TSAiV
	9vfJLboUbW3+4DmzLbOpP+sa9YP7/E07PbxWGXWiospavkcaEov+OokYMdMOwJeqhT+ar6MH43F
	jlMbCyxxlZ2/imCce9olGG2Sgf/RQSz3ELunBONxLl5YK1l+Louogj/8VTdUvdu9nKkWBBE+TFL
	5fKwVdm7T8ebsfIvo/p4eisvRNR0goJydFfEd8T12S15VWHJcfcUao1aqANhZGjUWCnbuBQk7nU
	MBR5kFeCE5MPktAa7C0h5FU7ZoZwKF5/SJ6/1XdkrM2vFxbXSuD/ifq0390dg7X/JDe+USfcLhW
	e9L7ocMXTpyaqrNHwnLuaw5gGl5zkUJPAvcAV+pk1fM0egbRCuRXQuS91i/76cw9JUCxMRHm68v
	q522a864bUWhkcEuSRhJo90LURElINiZ+0pqYqsW55ZucM9V5
X-Received: by 2002:a05:6a00:a117:b0:8bf:ef6e:1eb5 with SMTP id d2e1a72fcca58-8c87d022919mr31667018b3a.43.1796092825183;
        Mon, 30 Nov 2026 18:40:25 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c908a56acfsm17914862b3a.23.2026.11.30.18.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:40:24 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 1/3] libtimedate-perl: add perl-module-utf8 to RDEPENDS
Date: Mon, 30 Nov 2026 18:40:02 -0800
Message-ID: <20261201024021.2940095-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201024021.2940095-1-tim.orling@konsulko.com>
References: <20261130172147.791861-1-tim.orling@konsulko.com>
 <20261201024021.2940095-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 02:40:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251653
Content-Type: text/plain; charset="utf-8"

Most Date::Language modules "use utf8", but nothing in RDEPENDS pulls
in perl-module-utf8, so they fail to load unless something else
installs it.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/recipes-extended/perl/libtimedate-perl_2.35.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb b/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
index 4aa5ac5a9d..531b6c5310 100644
--- a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
+++ b/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
@@ -22,6 +22,7 @@ RDEPENDS:${PN} += "\
     perl-module-posix \
     perl-module-strict \
     perl-module-time-local \
+    perl-module-utf8 \
 "
 RDEPENDS:${PN}-ptest += "\
     perl-module-extutils-makemaker \
-- 
2.47.3


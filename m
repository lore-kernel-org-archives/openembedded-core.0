Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1020.1796447258515779011
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 21:07:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=JhvY59Y3;
 spf=pass (domain: konsulko.com, ip: 209.85.216.54, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso868639a91.2
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 21:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796447258; x=1797052058; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PPOqCa4RBPC6ZeROuz0qYEuUvfYlE5bk8LcvSS9M4gA=;
        b=JhvY59Y3QXWRGwNkKeNK4y4APAUh8PH/SQ9TU9wLVLOcCo0aTtvUVJglgdOFXV8Flj
         Rz1Ff26bxcCpP2J106lgmEd/nD6XG0zrL0cwuRFcM6IoefpDLe1ZJaFKTfa4d262gEKQ
         I9CABvJuAWyOysf7hUFZpVaLHCl40Z4ojVRWE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447258; x=1797052058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PPOqCa4RBPC6ZeROuz0qYEuUvfYlE5bk8LcvSS9M4gA=;
        b=HbwtNCCknDn9XcHaeVCYSAt1hOHbrKV7JZW3rfWqMOJDbcknRkpVGLlWuyVO/spRnK
         8St/odWGZbPo0Ydo61xfwvoPuxh37PJQjGsOecyybkk4gyv3js7WVO+3VY1P1GiCW9Z7
         AbTNXR04gq7ON7st1L38CpzeGA9UVPOv1UFdvyXQ91eV/Rk6hPtfOl+UH3Df7QOSEr6Q
         GkEqvvQ1J4C3h/TVu2BR3HscJyEEPPojjsojDY6290fagad53wc0Bahfz1LWGQGECxXd
         xFzLr5oGE/n9Y3/JcglDWILtbGrF8WpdNaV+faPWSTlcxaQ4E56lDBbr/v1nDW6ig+K3
         4WDg==
X-Gm-Message-State: AB4q+uHdNz+yd35Xyp7jyHlXgG6IFmwDpQQAflo2tsIbvnHTwhjibPuQ
	UGmvI8drlaH7J4FSnRhs+4s6GgHyyz8FOlpZpy+quxKyfsFyC2d+Xl7QsXmabgXTEU0=
X-Gm-Gg: AZFdTZcvspdJxJwIwM6yeRR92fk+bXw5q7xbpMGBvTDtfeFr9F7WOVQ0UCiH5SpRsBS
	H8+o8PMI8t/acsR5TPewQyyoEFMFY996Qw7YkpUJPWLmIRCIQagaQhIGlC1nGNz6NwdGME81k5D
	phEpPD4ICe/+80oikb1Xeb3ORMGTop8taZp12UEsAVBrPLvF6Kb2Gj5A4O2GrmNsW+k2cpzZZz6
	LTqpv03MfG92h/HeFH7/DoBOUnE0DvMUOJ4/H8C06l0mT/96Xh9BPYtJlss9rvwYJ7eS7VhfnMi
	x7hjyBuV1BFVTlYhGTb7I0plBWML7Gi0otl3hRI+EN5Tv8jxaSA8oIR5UBunlVSjgrBSK96iRnm
	fLbQx3uX5x0pB2GD2mBpeitxl4FL/biD1AczH2iBcHk0jUwxLLBq4HO6V7gxyIO3k+zJzdyAUSR
	dpQm+AC2m4ITIKJ09LlimQgDbvt540djTO8RD/s1KlS0kuYilVoK42Ue27B6aOVQgH7wOXCR9ka
	ZZUS1ENcCwH0RCvigpq8wcAAjhY8Ybd5AZ/TwGazoVPXsAks0MOjf5GXpw4ngUsc9ad1Z/oXeXq
	VUHh3af6QJDUwlYHK2fmJ+j70C2wX4y/Q5fWMV71/ADHCvgs2XlyWYibjgrzZr+DoHPQhfEqZFR
	tybXmyuxi2odLo5E=
X-Received: by 2002:a17:90b:570d:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b5e067f4c3mr3415008a91.28.1796447257725;
        Fri, 04 Dec 2026 21:07:37 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:5eeb:9d70:b81f:8b6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm12927659a91.15.2026.12.04.21.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:07:37 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: mathieu.dubois-briand@bootlin.com
Cc: openembedded-core@lists.openembedded.org,
	tim.orling@konsulko.com
Subject: Re: [OE-core] [PATCH v2 2/8] classes/package_rpm: disable rpmbuild's perllib provides generator
Date: Fri,  4 Dec 2026 21:06:21 -0800
Message-ID: <20261205050709.3769551-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <DNABFAF9B3CD.16YCOTITINLS7@bootlin.com>
References: <DNABFAF9B3CD.16YCOTITINLS7@bootlin.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 05 Dec 2026 05:07:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252112
Content-Type: text/plain; charset="utf-8"

On Wed Dec 2, 2026 at 3:27 PM CET, Mathieu Dubois-Briand wrote:
> I believe this commit is creating some reproducibility errors:
>
> AssertionError: The following rpm packages are different and not in exclusion list:
> /srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-extended/tmp/deploy/rpm/./x86_64_v3/autoconf-2.73-r0.x86_64_v3.rpm
>
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/5471

Resending with the list on Cc, sorry for the duplicate.

Hi Mathieu,

Thanks for the report. The patch is not the cause: build A restored an
autoconf rpm from shared sstate that was built before this patch, through
hash equivalence. B, built from scratch with the patch, is the correct one.

In 5471, A's autoconf-2.73-r0.x86_64_v3.rpm is byte-identical to the rpm in

  sstate:autoconf:x86-64-v3-poky-linux:2.73:r0:x86-64-v3:15:e362dfd29fa6cf2fd182f96b96111761c25c59db140fb1cf058e4be6e21cfac6_package_write_rpm.tar.zst

Its siginfo has no __perllib_provides define, and the rpm has every
perl(Autom4te::*) Provides twice, which is the bug this patch fixes.

How it got there: before this patch, one task hash could give two rpms,
with the duplicates if do_package ran in the same work directory
(perl-generators-native in the sysroot), without them if do_package came
from sstate. The first one was stored as e362. A build that got the clean
rpm reported its output hash under the same task hash. With the patch, the
task hash changes, but the output is the clean rpm, so the hash server
maps it to unihash e362, and any build that can use the shared sstate
restores the old rpm with duplicates.

Tests, each on 46b5ea9584 (your master-next of 5471) with
reproducible.py limited to autoconf and automake (as control):

- Locally, with a private sstate and a copy of the hash database, I
  reproduced each step above: the patched build was mapped to the
  unihash of the pre-patch object and restored its rpm.
- 5504 [1] (branch timo/repro-autoconf-poison): fails the same way. A's
  stamp is do_package_write_rpm_setscene.e362dfd2..., B ran the task
  and got unihash e362 too. rpm 860 same, 1 different (autoconf);
  deb/ipk all the same; automake the same.
- 5505 [2] (timo/repro-autoconf-nohashequiv, adds OEBasicHash for A
  only): passes, 861/861 for rpm, deb and ipk. A builds autoconf
  itself, so the patched build is reproducible.

Could someone who can write to pub/sstate on valkyrie (the directory is
pokybuild:pokybuild) delete the object above and its .siginfo, in
/srv/autobuilder/valkyrie.yocto.io/pub/sstate/e3/62/? I will then re-run
5504's configuration unchanged, which should pass. If valkyrie's sstate
is synced to sstate.yoctoproject.org, the copy there should go too.

[1] https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/5504
[2] https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/5505

Thanks,
Tim

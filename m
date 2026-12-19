Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8837.1797647127274280905
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:25:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TZV8H4l7;
 spf=pass (domain: gmail.com, ip: 209.85.222.181, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b098d8ce5so168291085a.3
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647126; x=1798251926; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fuAa6z9sLX3P3dF+OEoyu+JyD54mqZ1e8HuIoFcsIFs=;
        b=TZV8H4l70ua9zRG+l89kN6z3T6glM45UyblcOjl/yHNkpoRxMkFFpgpUayPn+PGwpo
         Nc0OGn++9mTTVk5WG38/CvacE4FqNlDZIwtXod8D+51kkBQnJ0sXDgrZ+FMumyo5zsW/
         3eVcrjuLFr7P3+AR3nX3+wQEcBqCtgjwn9z3l60XKAOIfmPCY5syFukIvuOOJge9wqtG
         kDQXWmfiRvjcbyT4KuPXXkKA75CAWk6g+AK/OVtiHa9Vo1BTf9iQLbErCbQKZ0ICW8U1
         spQ2azqw8cn0qGYs4Ypj53omWvcW+Xlcgp0E1xa7RReVC6/nVzvDS3rsZr0AoTHWEQ1n
         V+AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647126; x=1798251926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fuAa6z9sLX3P3dF+OEoyu+JyD54mqZ1e8HuIoFcsIFs=;
        b=YBL9iGWsne2q0nuSGqZvi2h/ovoD9tDOQhjJ1ttMR8Ou14QZYC7PHEymylKIzxlmDy
         bFZ5uYpnWZBuZETAJv89oa95Uct7iQWK8/SefR7/Bvztt7Xz3MOR2uMbqKD2FdxFID9A
         E1I8EIaSWprUr21M7OPCokSUMu57QHCmF3QZhW39Jz8yurUiZS9fqE6vdRuPO8ZrdHVH
         vhMYhU/MV+Umn3bxUd2dBBva0844s13DgtMTBmfUsM6czmnBuVYfLqnsn5qUyOQy8S1U
         hr9OZ8M9z8UUlKmsnAIvGGsWOdmBI5HHFQkTZ8nVikxdEuUCLxj6ZZHRU9ezGVcLilmg
         CTKA==
X-Gm-Message-State: AB4q+uFaZvkod59JlZgARcVKQ9LnN+amPg5eN9jaT2bQuYDgRyL5wM/I
	3IM+/fNMO2oCMYcj+YPgfo6IHuucoSJ+pwr3ARJm1c5JkaHeSQ87UyUCxw2tVV9x
X-Gm-Gg: AZFdTZfWIPWhH6vXUPceE2QLNYcDmXjZ/JckmkyRIek4Mpiuy5DGrM7zN4ENocVjQVR
	Gk1Ff9pq5DAhicwxBNPmQ546L0w93EMsCcqKcyq3KbI8KJo/uq0OUi552r91rOq4GzWgHoI5QsG
	ZwMEsd1S8n0n7V2GvBtOO6vuEgUtit1ip1WfrF5VrQR/A8cggJ8eqfm+rReY6HOAdA6nB03SYP6
	mSQAYKdveEsNG0AmktOEAM78okpkgZHOKeVmFgt+1gdIjmxQwymUfOjGLOnyDtuJdR1SWceRtWY
	62Z8lyyw3CgUdY+zIpXhbHjphUJnk1YLOao38dN8EsHgEeJPNl8pdGcFzUteNMnBpFLrhACE4o4
	z63TEZjpg46eF9hvkPYuBrPegXi42MFcg2oUUlVOvSDLs1g0eqnxILvhzk1bYd1KzlcO/9yjuIv
	y5zxgAtfVUv47e1bbvq+oFXNZ2vcOGAMV/qs4St/Njp0UWD8QZ5nWs6Xklqo4oWf1uwqbbmHrlJ
	R+LxeqG6Q/Wn1SLQR5pbYceHVlWL/Nt9fCS54jImrK94lgdLZ1w+19bHEYNeo9yHQgsXRoIHcp9
	m5rkULw2j7MYXS2f5VqEL0M9rHFgTEDxK/YJVmdMWFmJl1/UUr4ZygSdp3lnHDPDakXTXHENOGm
	3A5RCoH2BhqwUfWZYLpbMpqOdIZTsX/5EMmu23D2ZuOgxgdWEXMzfC82oCevZTo+NfnxfVf2NbR
	q5aHE3PPEqfQ1JY0ijVKzTZa+1hob034hTMFWjpHBQ6pnjOsjA/oCPqRDiwyniyX7KM2ffrYYha
	mmSwa+cyholfg==
X-Received: by 2002:a05:620a:a99c:20b0:94f:5412:2083 with SMTP id af79cd13be357-951dd8a8e8bmr60336685a.55.1797647126057;
        Fri, 18 Dec 2026 18:25:26 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm31687285a.5.2026.12.18.18.25.25
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:25:25 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/3] kernel-devsrc: modules_prepare and __pycache__
Date: Fri, 18 Dec 2026 21:25:21 -0500
Message-ID: <20261219022524.3045420-1-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:25:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253343
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

The kbuild change queued for v7.5 (1b9279a567d0 "kbuild: move
scripts/mod target out of single-build", in linux-next) moves
modpost out of 'prepare', so the 'make scripts prepare' that
kernel-devsrc documents, and our runtime tests run, no longer builds
it, and external module builds fail.

'make modules_prepare' is the target kbuild documents for this, and
it works on every kernel we support. kernel-devsrc already ships
everything it needs, so the first two patches only change the
documented target and the kernelmodule/stap tests.

The third patch is independent: since v6.19, the kernel build runs
python from tools/lib/python, and the resulting __pycache__ ends up in
kernel-devsrc and fails the buildpaths QA check.

Bruce

Bruce Ashfield (3):
  kernel-devsrc: document modules_prepare as the on-target target
  oeqa/runtime: use modules_prepare for kernel module tests
  kernel-devsrc: don't package python __pycache__ directories

 meta/lib/oeqa/runtime/cases/kernelmodule.py |  2 +-
 meta/lib/oeqa/runtime/cases/stap.py         |  2 +-
 meta/recipes-kernel/linux/kernel-devsrc.bb  | 27 +++++++++++++--------
 3 files changed, 19 insertions(+), 12 deletions(-)

-- 
2.43.0


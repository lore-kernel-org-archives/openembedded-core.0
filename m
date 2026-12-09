Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6485.1796809052207087738
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:37:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kEzhBbhF;
 spf=pass (domain: konsulko.com, ip: 209.85.221.54, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so561530f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 01:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796809050; x=1797413850; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ziuPvFcZffiYm4BowpfHHZNvpm3Bmfd5IAVUcxW5pKk=;
        b=kEzhBbhFZS8PG/liJmZCQNhoK+MQncvzvinWeWR26nLH2XMY5nwaOc82Sf3vp5ZqGW
         H0B2SROhdKaY6Z8qLGkH3xHbjFWO4xpOiyvOcbmCNYdXJ3boAPmfpGZ5nplkpXV6hskj
         zVMZcWeNAvc1whX7w9xTg7TTaoTWqQIn3Z71k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809050; x=1797413850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ziuPvFcZffiYm4BowpfHHZNvpm3Bmfd5IAVUcxW5pKk=;
        b=mAA1CDJ/Pf9wmgRJ1Gq+EHpU/ytk/HDbwv/xR236NQOWQX+mh/E3+ez8dNLQM776nI
         N0TMmOJb465FeMGY3pdCSzdVcmopdaJ22twrgl3Jc047n7IdGg1y7T+/fgvYiA4N22XC
         NPBNBQZU+dQ2YTHUY/GigcKekHRyfJeElGUr9+XiV1EqNCr2i7llVrATwMeVa2/AYLq4
         x69fXHCdSstaU4n+quEWaJqJg0/wLDrlpZMsJU+HOXYM6JA5RVyPU3WTsO76/xaN+K+q
         P4DMo0/Uv+EvQD1bKdUUJnc1eJG90Z38m3o2jgnP+ekHsDCtN0V5MZqSBEvYmsXRTY5c
         2KeQ==
X-Gm-Message-State: AB4q+uE0Dvie+1unBEMFTz0sNpsSfmE2YknxUr/VIwW5Dif86P6HVp5u
	MD7NRy2Jl2uhXeN0n/3l15FURo01Ssgqa59oU7MrpPhiWcxig1QDAU1ZsE9CcFsDRP12CQYONdy
	fYyf69/YIzg==
X-Gm-Gg: AZFdTZdmIY45W/50UnmCO5/o8cgNYXNqN2DQT75axYbiuK0lKqj78na+3djIkC4fsW4
	LWsCngVNlOVw0+Pp6WS9n9VWyti9BXf5S6+GCQYZnIcK9gYrZ/aaCr38Wbf5MixuFpGwB6bHSXL
	+D73S/iGbAGRB+PjPorFQMkkEmPv2rIF+2gII4bVwTM0yK149cHei2kEt8s5UuSI4FuDkRj7+et
	TFDGoNzjIk+mo+yEJ/esZKyPTyZqSiUEc0oUeCt4iG/NuZUdZav1c0TTKwoGXIz3Y4x7AZCbM07
	en5VpXwZ+4NEFqhf3G9XpZbdgEFUD2VY4y6WGUE0cdknf7N7dymW2c/+zvb6SOQfDB/oIYOf4yE
	qwPamBm+bqXq6dfML5Hi+Ze5EdrdplIjS+lukEIKUHVs8ku3pQbwWAMuakP6XWkP9FeTAa1wqj2
	uh2Lq2NTmtc0TAYmMoyq5DDD5JEpraY7KLrqyspDu8Z+o+JhADKNsA4Jq9rkJ7PldzsDkqkqO/4
	6Dt2WklP1VrKq/L9SRfIrLZrSWuSw6qtf064Y7tGgEZiHJGOaQSFRyK+Tz35Z44kUJh7FDWmT8d
	Jtghb+aeMuCZbbLkYakwgYv6R4sh/U2QRs0ZXuez0IFfW0mbu6sMJheLALAAFXTwxYcvd0gUioG
	nRn18CzekVYv+94lU4RMiGmquQNE=
X-Received: by 2002:adf:f112:0:b0:4a9:32c9:a6c with SMTP id ffacd0b85a97d-4e04a735964mr2867722f8f.50.1796809050627;
        Wed, 09 Dec 2026 01:37:30 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan (184.87.114.89.rev.vodafone.pt. [89.114.87.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm4833431f8f.36.2026.12.09.01.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:37:30 -0800 (PST)
From: "fpires96" <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: ross.burton@arm.com,
	denis@denix.org,
	MohammedRizwan.AShaikh@windriver.com,
	Filipe Pires <filipe.pires@konsulko.com>
Subject: [PATCH 0/2] bzip2-native: stop assuming the host provides it
Date: Wed,  9 Dec 2026 09:37:27 +0000
Message-ID: <20261209093729.3447950-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:56:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252361
Content-Type: text/plain; charset="utf-8"

Remove bzip2-native from ASSUME_PROVIDED as suggested in [YOCTO #16255]
and drop the bzip2-replacement-native workaround that is no longer
needed.

To check for a new bottleneck I built core-image-sato from scratch for
qemux86-64 twice on master, with private sstate, the same settings
(BB_NUMBER_THREADS=4, PARALLEL_MAKE=-j 6, rm_work) and all sources
fetched beforehand:

                         before      after
  buildstats span        12708s      12790s  (+0.6%)
  cumulative CPU time    174435s     174842s (+0.2%)
  bzip2-native ready at  ~143s       ~165s

bzip2-native was already built in both cases through the
bzip2-replacement-native users, so the set of recipes is the same and
the difference is within run to run noise. The recipes with .bz2
sources that now wait for it in do_unpack mostly start long after it is
done. Mohammed Rizwan's measurement with poky on the bug matches this.

The bootcharts and buildstats-diff output will be attached to the bug.

Filipe Pires (2):
  bitbake.conf: remove bzip2-native from ASSUME_PROVIDED
  bzip2: drop the bzip2-replacement-native provider

 meta/conf/bitbake.conf                                | 1 -
 meta/recipes-devtools/cmake/cmake-native_4.5.1.bb     | 2 +-
 meta/recipes-devtools/dpkg/dpkg.inc                   | 2 +-
 meta/recipes-devtools/elfutils/elfutils_0.197.bb      | 2 +-
 meta/recipes-devtools/file/file_5.48.bb               | 2 +-
 meta/recipes-devtools/perl/perl_5.44.0.bb             | 1 -
 meta/recipes-devtools/python/python3_3.15.2.bb        | 2 +-
 meta/recipes-devtools/rpm/rpm_6.1.0.bb                | 2 +-
 meta/recipes-extended/bzip2/bzip2_1.0.8.bb            | 4 ----
 meta/recipes-extended/libarchive/libarchive_3.8.11.bb | 2 +-
 meta/recipes-extended/pbzip2/pbzip2_1.1.13.bb         | 1 -
 11 files changed, 7 insertions(+), 14 deletions(-)

-- 
2.49.0


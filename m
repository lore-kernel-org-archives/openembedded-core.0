Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14171.1797682480600732062
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 04:14:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xvglTLlb;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso4897251eec.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 04:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682480; x=1798287280; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYUM8PyHdXXZkeEo1BlONbwqpNfKKZomzB1ug2Ty6kg=;
        b=xvglTLlbpVKIzaJkuTPY1B58C5mmJQv3LG2TFdKgFNaQnHWKtgRmFfS4b9mofvbnhz
         7V0hjSfCDQq6cwU6I/8vKj4Ym6P23OBlkqRBdklqQ3CtbKc4apV8UxRUrvD683cK7Hk1
         eGkbARa0aS3L9+L9rvcsKizxSjKcyD6GlCNyskx9z+6b8PEEvUgSgqkvanTtXEQ5bKk/
         P4hCwcN2Cd5bG1gd/b0T8lOovJQh6B4c1CRDJKBYUb8X6vmXjPF/Ba6OAy4aRrEzyVnM
         tVHv7cbrNERijlYif/zRIA0/1QT9hTYHEMTjISOvIC6ZxLCMFao0WLqxtZ/PtlzisBNl
         5WOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682480; x=1798287280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYUM8PyHdXXZkeEo1BlONbwqpNfKKZomzB1ug2Ty6kg=;
        b=CxHaD5WL/WlQPgflZEuSh/+oeIhNgdzDPFuuwYXbKa/Ts0ZoE0jIuZZ96yDQEXLnC8
         sU8KBe8ASJ0zhm5i6VKw8pIgfUgmWOiKLKJ8iH23vtx/nbY+LRdZIg3V9pP02Vn0nzj3
         umT3pxUPX/NsHtZTUiv469OZV+0BM3MTb2/96wpCcN1uTRvZS7+orH8K9s/HBAKFIOB3
         hNOyJVx6dcPARPSHuLMo2L41lNDFMK1q8MEiRYH+ZIMOTuzw3iLt1jzeEZ/A+qQT9kYJ
         1fCOnZZTdXjInu5x2cavG7ep9nsi6DcIAfQN06YOePv2fG/IGSEuOgCLmG0w4rRn7LfB
         gNiw==
X-Gm-Message-State: AB4q+uF3/mKeaPv1Z5seqj3LHZBr1I2RVC6RXLB85xrLkmnaW5WXYSx6
	S4aV2ITN83rxHKjTyadQXILC4llkB0a3ZYLpwHKZ0AiiMnVO/NkiOwKWVIQAFD/dd2Y=
X-Gm-Gg: AZFdTZeisZB1HZZvkBRB/PTDKKFAkrOVwhl++a+mNWr/S+msh3lnEmf/jwFm28alJUt
	IITI/1i2tHnM8Yt4MgjPANY3UB7f1uC0N1Hs61uA9c7mN5K++pfzXRqldih4U7zCYTizrPO6dz7
	oeywfYbF0ZCHXRsFSgT9X+bvkpO1BAaBtVQX2KgY5LXVczzDvJfY2RgA8wfkQ961RfbuGRszWDu
	GO9puAWekCsttyNPf5bxNWXWDcImKg0vJLdIHJElRgVby7UUvaljcCsIb/7l8b2maQlhnh75jFd
	rpMne08WetZyGsUwzqnNF40ILAL9N2b09q8m69hrX4aHy1nnf18kiEYamFOvpacSK/N+vTapJCn
	2dC8rUa526P6ZOm5+0/dOZTox/AdhXEFUdolHDCF8yeTefGfsqzSC+tGMmUrDsWd+F7zLPc5dnn
	QZ5Uq/WwQ3h9aFt8FV6V3veC9CsHcmCdKNoZYvJyIG6aLjzT58zBPk+fxmt2uef9qteCNYV6TLy
	9HCCK++2u++kHykqs+UYsEXIHr1xQKLtzKv2xFG49A4XQwcuubu++7wgV89878yLpH9KU4kcbjR
	sVOzGKhuX7nOY9ng8hx19CGTkhtQzmCvU1EwGxiej62g5/6GPW0iq5ftWuNEbfvzR4CHtHPN5HV
	2Q5jkDJF4Z8hgPm9AVcGAyJZx1VlUDXSNaTRk5s/NbsfclurooKjWf+qHiQ/CZGo+Q8FPC2S8Rj
	5R/xZP3bBsf64PZEbyGCokrrUWJ0x9Mwne+fYtACOnexsk1JRPtrBxY4sOA3mmYCQ+YQ2K83L9V
	p7qeOJCjPY0oyPQVWBl/MnKpI4Fmyuu+E8fGSXaKbaqLW4SGtXbN2oqc/PhBrpVV9SYoXRzcFRC
	mxtyNnEgmJ1RXqZSlsgT6oeuhw==
X-Received: by 2002:a05:7300:8b2b:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38a9a55758cmr2329767eec.27.1797682479849;
        Sat, 19 Dec 2026 04:14:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm5280750eec.22.2026.12.19.04.14.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:14:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: bruce.ashfield@gmail.com,
	mengcc@amazon.com
Subject: Re: [RFC PATCH 2/3] kernel-arch: define the kernel tool assignments once
Date: Sat, 19 Dec 2026 04:14:37 -0800
Message-ID: <20261219121437.150992-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219022607.3045537-3-bruce.ashfield@gmail.com>
References: <20261219022607.3045537-3-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 12:14:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253373
Content-Type: text/plain; charset="utf-8"

One problem with NM: arch/powerpc/Makefile does

NM := $(NM) --synthetic

when nm supports it. NM on the make command line overrides that, so every
powerpc kernel built with gcc loses --synthetic. Today we don't pass NM at all,
so this is new with the series. Adding --synthetic to KERNEL_NM for gcc on
powerpc and powerpc64 would match what kbuild does (kernel-devsrc already
records "nm --synthetic" there), or leave NM out for gcc. The cover's "with gcc,
the tools are the same ones kbuild picks itself" doesn't hold here.

The vardeps on do_config_analysis and do_kernel_configcheck aren't needed.
oe.kernel_module is in BBIMPORTS, so bitbake already sees its getVar calls.
Either drop them or fix the comment.

The do_kernel_configme line is still 260 characters. Could you split it?

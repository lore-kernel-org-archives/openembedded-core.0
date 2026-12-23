Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9101.1798027337030690085
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 04:02:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=do6Jcq2T;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso13394675e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 04:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1798027335; x=1798632135; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YWK3zz7OZ2ZeMgPOEdk7mMP8BRhLCWJv2iL0E31JV3w=;
        b=do6Jcq2T7hW4OQ9Tt4QMlBzUNMehV4x1rDtBegJcrxfmUz3RlevvZbcF/9dWFzzaXa
         aRW+uoQwl3iiVKiuKWa5mxeYnMFzhFa0kt4HvwGoIMVJ4eVd83jtfm1MlwZR00nAF1Vf
         5qMeIXz8kDTTT3tLAvf+mtEOskG2xpn4ArhUQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027335; x=1798632135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YWK3zz7OZ2ZeMgPOEdk7mMP8BRhLCWJv2iL0E31JV3w=;
        b=bSfyD/nGQLyWVCxxo8kYpmh4+Kax3hiCMvh2/st8wfnVdzUxPZkoDf2UAgVBgdHHdB
         BBz/04FFhGhW8lfvfz6ekYIFrKNMzBYhNO8l0iou3tEAJLTrOo6lQ0P160Wov+4h8D72
         vO/7sU+aAcDkLxy+ZOQT8mAzIQK+2nJVBGo55B2nWyLBiijpYVZIgNOfSv7BBcYFgicl
         d4RrCkygGIAcwqWcbI+q9VE/GOdRN59F8gAAkCfDF8BN+wEXKDU52E2I4erNUWp1hmVx
         AYywQI+ExTouF2y2qt+lYKO4HLncUi1vkytE6aFnt4NXVEowdEiS1stonZaCDAQ+zOvA
         1EuA==
X-Gm-Message-State: AB4q+uFmcPFOvBTKc7LrpUt//eig3KBEo8Yfgc9nI1n3Hw4aqrgSiB5u
	6Ifyoz1MdNxZSXf6I6HsQ/roMOc7vw4esPQWMYk2gZdFkiUVOVL5gkD6ZvhbDH8q4XAi4NWssKu
	gO54x4mM=
X-Gm-Gg: AZFdTZfEXEffZJcrIR0ETRdF1FLwLByQO1RVJg00sQNqf70sN7A1EstrIuCTAZknaZ/
	yoa9M4k6nlKSA6SPdYXBxxFc9HM+J+dgFTnO+TyT8ckSbDhVGQQTZvmYyoy9FrSzHuV6EKCPLk7
	ElHI1SnN6FvGaOHvLgICH4q6ayWdCW0ir7nsH6TkRRC7toCFfk6MIexTSO/zwTxU8Z5JJ1wzrrH
	EqUlZRP5YYWRl1Rr+GmCbO35j3Gj06G70OItPkbfd1zBT0Luf9PGkRcI3kjc1y0uH5DFNDXgui0
	fu+XzVXSeM8KzM7EFvuBw5SNFd3ygSkT3ViSyT+t7loo64iqLRFXoDCX//0HYTD0Ffxj32pAqJF
	BpXSVx47ww1/8Ac1/AgWU5ox2LYOLdjd47017GhqmBVcf97TQ2k6cXUxvH1rVIGmUBrFsT25jS8
	OpKiBtybNmQSbWre9BdeEhHOOt/sX7rJ7wKuNs9BFbUqy/bw5bbDzkwDO/fzEuqEVzolXsOuxSa
	svtZwmJQY0kWiTkPG3CkPAs3tk3haLraHDAYM6Hecyn5e+uLuTE8KW4anRNuEQitpaJOT1pgHxC
	gWe18XOtUhaOC8LZ6Hd27fHJoyeCMyqiK4D1Wt7yOw0yIC/QueHwUS06I1QRMVnmnsEkvvBqtZ2
	26AI=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr102908635e9.24.1798027335260;
        Wed, 23 Dec 2026 04:02:15 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:73a1:885c:d4f0:8166])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm463999285e9.8.2026.12.23.04.02.14
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:02:14 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] bitbake.conf: Add ssh to HOSTTOOLS_NONFATAL
Date: Wed, 23 Dec 2026 12:02:13 +0000
Message-ID: <20261223120213.2389350-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 12:02:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253592
Content-Type: text/plain; charset="utf-8"

ssh can be used for mirror configurations, or for AUTOREV, which means
having it available early can be helpful.

Adding it to NONFATAL assists those use cases whilst cases where we know
it is needed and not present can still hit the required tool errors
later in parsing so this seems like a good compromise given how commonly
used and present it is.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/conf/bitbake.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index c46e97247c4..7b999755240 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -541,7 +541,7 @@ HOSTTOOLS += " \
 "
 
 # Link to these if present
-HOSTTOOLS_NONFATAL += "gcc-ar git-lfs gpg gpg-agent ld.bfd nc pigz socat sudo"
+HOSTTOOLS_NONFATAL += "gcc-ar git-lfs gpg gpg-agent ld.bfd nc pigz socat ssh sudo"
 
 CCACHE ??= ""
 

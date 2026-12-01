Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15725.1796144674884235182
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 09:04:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=PGM66hml;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so112989445e9.2
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 09:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796144673; x=1796749473; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=azEm3+iMkjUjcfQo3stP3S5ZkdY22No9N6ymQ2+axFQ=;
        b=PGM66hmlwhjmZKCi1Jmu/58FeNseFAQA0G8w3d4fJ8a/jMh+IGzO+5rNGq33CiKHeV
         UGGDFqiEMV4PaF3aZUnbi2EcKAIn5aeCkkoaysxwUJ9+DmtXAKH3m7FlaxnPsEa2pbWw
         jIUxkhE7DnIqyCzCG7EVd+OnGISLzKxA6hQlo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144673; x=1796749473;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=azEm3+iMkjUjcfQo3stP3S5ZkdY22No9N6ymQ2+axFQ=;
        b=2FTQW/8ayw12yqoe/+CnHtHcE9xEs8QOXAUSq1Yf9KV55PJkXjAdoLAE0g2GfmO3DI
         XJjlhGn4ewzg4zr4enRnnRRVHKwU7+zlm9Qfxl2EyGlGwdatz0QKhR/SREx7RcEBMPGV
         fTY6ykC0jvbvb8EqzFOJAME56DR4f1vO33OtOk/YWrQ73HJZ9UtbWL21fwhESdlbdU+Y
         srIPcx2+A/tKV069eKFeeL8PbNwbnyGbZmuyJAwXhDSnRybxggPdlm9P/6eh7XIrOPOx
         nOm1X8GH9ZUOOM9rFnf44FjY+hK1Qj9lRcLPx+inslr080/DVhcGIUcPA/4ShOkmGiAD
         tZiQ==
X-Gm-Message-State: APuU4Z+O7MsIGYmla8OJaG5rNE1ZSQkay1uEdHu0BX11Pcf+6kysY0Nd
	4x1NlOERfxloo+YrHOm7i75/19IObvVUxUb+vPBwK8O2rBdY5bOzEn2KCsmW4cxrwIbK8M3I/Sh
	UWMIdXnQ=
X-Gm-Gg: AZFdTZe98q3mrH5D/mgLKGgnzG8fD4korzYPjYsmJDk2IF7ub1soQze+OqNKz+adRkX
	2p4V0TjdybD1Bkpeo6zb0pQ1VGns+7Rt26r2e9zyRg2cZqv3jt4KMr7CI5L8xNW0VdKNLwdCZ00
	mojOf00GKmlFsB9HUM9j0d4M3/A+rMsvIXAqnCytdrWUhtzgSo0agsWv4k/I3bQz+1BGKgznHT+
	cIeBb0pHeOG33TPbFJ9wHZ7nQQ7mE0Zo6fdKj+1VcwROCSAqhd4CPuDy3CvfrNXTb51tumoGXZU
	bfQTRPhA9RsZVawzvQxIeDuYjVODUCPne1muYbuPA3G7KaFkq7XEfBFtRaIKHGSu14RmKzVj+66
	tjH9Uxlt9fffHprONLxUJd1P9wn332QBSHhwfiI2VbKyInRBLR1fsH2gkhfT6IlglhwFlQMZeTp
	ikT9FHlKRS5udkImAUNloeQgDU8UKfl6ga5PnSO54LIgdXkWDAbwojuSq8CQnhcomwnw72UmH7N
	ojaMEtmEbhhwjcS5Ecl53E2Ob3zoV1f+gEJKpsVTvYa4aRIaQQvHlAi1sgOLO4PPoeH03GXfo1A
	zAMeoDAqA/vs2RfolgBWPPyIU0et3BK0fvYE5maoOapRZtFmUmjpmIrTwA==
X-Received: by 2002:a05:600c:8b2b:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbc0b76e34mr192536475e9.2.1796144672720;
        Tue, 01 Dec 2026 09:04:32 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:e574:34e4:fd6e:86f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm74262334f8f.8.2026.12.01.09.04.31
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:04:31 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] bitbake.conf: Allow fragments after the distro is included
Date: Tue,  1 Dec 2026 17:04:30 +0000
Message-ID: <20261201170430.315323-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 17:04:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251763
Content-Type: text/plain; charset="utf-8"

Allowing the distro to add config fragments is useful. Bitbake now allows
a second addfragments call so do this.

Previously this was hard as the distro can also be set by a fragment.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/conf/bitbake.conf | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 4a28b619c12..24a0c74c4bb 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -812,6 +812,7 @@ include conf/machine/${MACHINE}.conf
 include conf/machine-sdk/${SDKMACHINE}.conf
 require conf/cve-check-map.conf
 include conf/distro/${DISTRO}.conf
+addfragments ${OE_FRAGMENTS_PREFIX} OE_FRAGMENTS OE_FRAGMENTS_METADATA_VARS OE_FRAGMENTS_BUILTIN
 include conf/distro/defaultsetup.conf
 include conf/documentation.conf
 include conf/licenses.conf

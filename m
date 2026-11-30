Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37604.1796059315033020811
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:21:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ECHTNbf7;
 spf=pass (domain: konsulko.com, ip: 209.85.214.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f05b465cd1so18880585ad.3
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 09:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059314; x=1796664114; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9940mwhgdJ2UPf/0qfR67kuU1aShyCWJkynzR5b02Ls=;
        b=ECHTNbf7C9bnpUicSBzXvIxwLom9cWuD8NIHyZY7tfuRf5iLZbDrDi+V10vlTsMlm/
         ablgw/YaRV7PisweI10FegIauFcgYJGMq5w748cBlRC31ENikRFkdb7VX5fmnqxiHyRG
         UTl+Om3Y2gbdMHfW31vgc0x0g9EAS6UBjciYs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059314; x=1796664114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9940mwhgdJ2UPf/0qfR67kuU1aShyCWJkynzR5b02Ls=;
        b=oovQ1TrAyjg0vzgWfEQuf+X9EPxtWC85pVbHIdowNlrNv9lXJ9wBcDO6qLor+ZxI22
         VGNMx9awHOsbBMFRFXOCU8Rf8Rfg8ISGyr7YHxeN6YxfEfxdHxl26Vq6vhbRqT0ejpnc
         uSak4Dw6Sk2IaWmQ0bQSSOKRnBaotLjaH4H+lAHYE8nS7CJIzsgyj07vAUljdRoc5ZcK
         xSwGY+DnUX1uhoy6dhZnOQJLOHDNPXaY34R0obpedqIWowhtrjT71GC3eerEgQ4kivo4
         topmK5EFfF7HWCh+ooz/6J1UJZvMy/raHg7GbSmnkY2A/Be35SIvlgeY3Mb6aHD5qR1j
         zDmg==
X-Gm-Message-State: APuU4Z9a+DYJRZFe9bn8RuIwkExJMBZmyVh+K8N+ZKOiHPHx9RSMHMx6
	83Bf1v8Eg5df7qNjV2I3pK0dBdamgmkWjhvGRGhvsm8E+aOnpxKMRgrG2uI6wzGCVzLA9K4laFT
	K6hhR
X-Gm-Gg: AZFdTZepE+7ZAPr3NuoSDFQAzU83VVDeZ9nm7sXgVYJiitHl6Wekw1mNh4vyTRVdo89
	Egq8pLZceVk8G4tFkEPhXaR+sDm/SPBoznoDr1ASH6zX7qsoCLoUoY/WEDJOaLmL4SQhKrN7F0p
	v2KgQ7e4fp5E8o+v7YTyMOUlli9hbzIkCesQeaNoI4c/ekkZR7ecAyZshIi842idTxB9M8FJ+Et
	P1oMgIbLbcmzMrX5B3hZk/qSKd0Kz7FdRMZeDFh3wBgihly2zFWtjPYKHJlZLzNohSv3wMxs5+7
	D7nFjvLi7axaYt4ifROD9idS5o/nnEo2/IRzScaVdig3z2OKl78F5I8hXmJBskSy5ZZw0rrzjdC
	asQy0U5+i/1c+CXgIwHFu6+GlT7mk50bW30DeSJ/ZNsJ34LCPPwB8yCuFDYqullmVD3KytAiGXW
	bK7n/Ro3FZU8jU+te2TMvT01WK/Z3NiGbeXs+R1ccEvVeShHs9K+NQ/Glf/uCM9H27BtyfbTxdD
	H3SGZfveFMi9aorM8DdR0e6TQDcipjqpwi0KpodNmqGcpwHzcU1vZPbF4oEe/mS8i4ly8qA0ba8
	b0uUK4Wq/EK62OLm/ZGG4fsTmcUP5yhZAIjWc5dhNAf25yhz01vl/lMKCeoGKJ66tdsK0fN2w/n
	wZOtexpW6yWi7Cu5BjQc/WLEsN9U=
X-Received: by 2002:a17:903:2c50:b0:2e9:6972:54d7 with SMTP id d9443c01a7336-2f03f17e712mr305021665ad.52.1796059314240;
        Mon, 30 Nov 2026 09:21:54 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a74sm172155815ad.12.2026.11.30.09.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:21:53 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH v2 2/8] classes/package_rpm: disable rpmbuild's perllib provides generator
Date: Mon, 30 Nov 2026 09:18:43 -0800
Message-ID: <20261130172147.791861-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130172147.791861-1-tim.orling@konsulko.com>
References: <20261130011401.68860-1-tim.orling@konsulko.com>
 <20261130172147.791861-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 17:21:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251633
Content-Type: text/plain; charset="utf-8"

perl-generators ships fileattrs/perllib.attr. When perl-generators-native
is in the recipe sysroot during do_package_write_rpm, rpmbuild runs
perl.prov itself and adds each perl() Provides a second time, next to
the ones taken from FILERPROVIDES. Whether it is there depends on
whether do_package ran in the same work directory or came from sstate,
so the rpms are not reproducible. Disable it like the other internal
generators.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/classes-global/package_rpm.bbclass | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/classes-global/package_rpm.bbclass b/meta/classes-global/package_rpm.bbclass
index ad24951174..9728f07974 100644
--- a/meta/classes-global/package_rpm.bbclass
+++ b/meta/classes-global/package_rpm.bbclass
@@ -604,6 +604,7 @@ python do_package_rpm () {
     cmd = cmd + " --define '__script_requires %{nil}'"
     cmd = cmd + " --define '__desktop_provides %{nil}'"
     cmd = cmd + " --define '__debuginfo_provides %{nil}'"
+    cmd = cmd + " --define '__perllib_provides %{nil}'"
     cmd = cmd + " --define '__metainfo_provides %{nil}'"
     cmd = cmd + " --define '__ocaml_requires %{nil}'"
     cmd = cmd + " --define '__ocaml_provides %{nil}'"
-- 
2.47.3


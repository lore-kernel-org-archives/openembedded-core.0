Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34054.1797077516138214072
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:11:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qbQcgnpv;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso959248b3a.3
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 04:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077515; x=1797682315; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxHZxXEAFYuFRgcku3QuXKQ0hj1kVEiG84aOH2BucC4=;
        b=qbQcgnpvHeGJcHv+jrOmnWxVeBuUIPTNGY4mKx5WCotevM20LTn3h94r2GdJTCKPMH
         jNUtcH44gaXYtNCIBisPRjMOJxFIQ3+q5UpeRJlYS9EBdVf183RzUqDvbsJJ4l8ugpyp
         0sx0lEHS5B1J9dKsXgPKXjZovKVhRH93NyUPbTPqTqIIgE2MOuRs6081szU9QiqeyG//
         8tzQjPwOW7ZBmdjq5EJxnLMbuvRlhEdOlx2lKSoIQa/VL+4N3skJGjDrwo7b9mHIGdu7
         eRPOULNIv0ajILZrNjINFN2StVcWO+E8yAqkef6bWQRS3tkPMk1Xw75dCzk32GRdyAmT
         fJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077515; x=1797682315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hxHZxXEAFYuFRgcku3QuXKQ0hj1kVEiG84aOH2BucC4=;
        b=Rmoi4clYDe7t6QB0O4dbUHHRdqXCgYB/HCj9+NyGJ/5ais8HNVRCeHaCnr4BPH98Kf
         vHAk8WfmW5hMgLhT5heMESzKAhoyhvTb7xOoT6d8DmstdLD2JFlKfgL2J2IjRQFugxyt
         Cg+SfwXKf2r3qyAp6lTHlRm1suJ4kL/dMIyzdgVXmlxRuBKGAzvF2PFGiRE2mfSRPYOL
         D247IGvd/56hk5CH2Id2aPbRNbdlG8G5lxsX6esyhgXde4eU3xh3MxTFirtE4szT+D2b
         oUfZGQZ1E/R3YTeaxZI1xkbgIW1a8t22GJV+ezKQkjEHbp5D+Qx+a38NQEs1FuiP+udG
         DwZw==
X-Gm-Message-State: AB4q+uGeqt8USIDsvOpaWeRYPtkSchxYF9Aat2cpcZ9ING6F2TmY2RzI
	S1neCEi1eTLoMTWlMxOqrr6JTniGl3lbRAN3kpi3DbKO1OfGZKs/pma++MA2mA==
X-Gm-Gg: AZFdTZeNlCD+O6/AU0zusPdxiKoMGc/z7vfth34ttvxyidfSbRXgGSfeT81duwyve8m
	DoNLbu2MBh9QPO4CA60jbrR5cpGH9ID1oHedZitdvpmnZSw8+BZlh6o7pcpIY+5gf/B9EBg9UXL
	j1ExIj0W6p3RXPCmUm4wgYyKiMNudJf3dJoWAo4HL4QZ/tFcSivrmxnhq3jG1jK9OoGIVCZhttd
	j+g79LGrkyiUEgiWSM1UuyYv/rJWCwR5uqOWSgOqc9VRauFi0IunebaEnATbGvsu/fW5djowBmj
	oyXYbMh5depVIYDboFBcMQHXh4uzd/TFEjka2lhNaxiOLOOPYtJjOd5YALsLkFVnF4hgDb9T0Uv
	YwapuH4krzBBdzmvJYFCh1PU7MHdTPCcJ3RUC8GoeBjoOmOavisxyTW3plIgVrJHtVjcVwTmBhw
	Cw9mhac4N0yNRbmNBEwyF14MWv+hcu/OhGIdfj44B0UI96915xAOPzltiQOSe7MMaUpGJvS26ON
	9/NjYK3o2qmJ70XshgyafgF3n3qgzp9c27OKJ3QfmsEuddDsi9GPQ/guzHofBcet5L9MYG3GRhs
	lv10WWGhcQwelDTQYY4HFDIpXgvXzF7Qv8ZathmwRw1gnzRf6Z0XzniwjG5wfm90NKediQnBlUa
	P7icRzPNEB4P3fYgdrive27eqpg==
X-Received: by 2002:a05:6a00:4c15:b0:8e0:2018:145a with SMTP id d2e1a72fcca58-8e983f32e12mr1077285b3a.40.1797077515509;
        Sat, 12 Dec 2026 04:11:55 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448adc28sm139774b3a.10.2026.12.12.04.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:11:55 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 5/6] procps: upgrade 4.0.7 -> 4.0.8
Date: Sun, 13 Dec 2026 01:11:34 +1300
Message-ID: <20261212121135.416772-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
References: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 12:12:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252699
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://gitlab.com/procps-ng/procps/-/blob/v4.0.8/NEWS?ref_type=tags

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../procps/{procps_4.0.7.bb => procps_4.0.8.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/procps/{procps_4.0.7.bb => procps_4.0.8.bb} (99%)

diff --git a/meta/recipes-extended/procps/procps_4.0.7.bb b/meta/recipes-extended/procps/procps_4.0.8.bb
similarity index 99%
rename from meta/recipes-extended/procps/procps_4.0.7.bb
rename to meta/recipes-extended/procps/procps_4.0.8.bb
index 9b66e78848..e1e8fd90ab 100644
--- a/meta/recipes-extended/procps/procps_4.0.7.bb
+++ b/meta/recipes-extended/procps/procps_4.0.8.bb
@@ -18,7 +18,7 @@ SRC_URI = "git://gitlab.com/procps-ng/procps.git;protocol=https;branch=master;ta
            file://0001-testsuite-skip-pgrep-full-process-name-match-test.patch \
            file://run-ptest \
            "
-SRCREV = "66b48a3720d46f304f0fa76f720ca925fa48d97e"
+SRCREV = "6ff6549fe68d1d1211570f0784e29a4de35b478b"
 
 # Upstream has a custom autogen.sh which invokes po/update-potfiles as they
 # don't ship a po/POTFILES.in (which is silly).  Without that file gettext

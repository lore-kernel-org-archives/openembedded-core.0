Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2986.1798827871375357929
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 10:24:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=hDktQd8n;
 spf=pass (domain: konsulko.com, ip: 209.85.214.169, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f72cbf9d45so59048185ad.0
        for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 10:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798827871; x=1799432671; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KHBJSSrGXdKnaj4XLi8wGfvbgoiwxowBDziqBSbY5q4=;
        b=hDktQd8nJViHFXIqMsgcmSydC64QElaHTgygzmeB17utci3VJJnlyIQ09Nm9GmiBwn
         oUux6aEUNSoAtgjwOX/tfEuWbh4JcuhFFTSFopfvnjyIxh+tLHmV3WHQIJLND9cwK/mr
         iymuM/R1myA9eBN9A0gqhqPmsOZuwqUBuUt3I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827871; x=1799432671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KHBJSSrGXdKnaj4XLi8wGfvbgoiwxowBDziqBSbY5q4=;
        b=BW0mSQAqj6HUYCUCq8qI6onKeXIhFPJfDgAeqEqDopG5nb7vGxrj2Fb6vAkAhPS/d9
         m2Axi7xtAMmLxfZ4LyCqjF+duRTabY1TUeBWX6Ukcu+1zG0RWT2IXlKM0q2W6etSSPUQ
         xKFRrBvkLhRAZaYBkxTMBRBdSzj2sH8H/TVfF7UzTk5+viilP4iqwgEzYvbB5Gf9eROS
         MwjBSbBXgnXboUP2vMR8XZyXj23TxDA3AnhMdKLa2J2mFtlJqFSSqXue5UkIVvNtybR2
         QKfmfzgjJOOG172fspip5HPka9+n/tjzuH6JHn8eiOcKzhuGpRV+dBOTmVcKhVPzbP3Y
         CLlA==
X-Gm-Message-State: AB4q+uHvBDqFFENaa9Ze4tMNIWRKh0kDUaDZSpBcwU1XFBbdW/GRkYOE
	9i2zTCu/GWG1j9DcFwKWt8xS6gVsQrcmQx+LuzNvBOmEGGB2s2QcbcR1NJeko1zRymUEspIFNB9
	WwDgJ
X-Gm-Gg: AZFdTZeQip6bjLLtIBXK1ay9K31cRvDgN4nZCFiHN6ePCqbMpOjiajP1rJcLbzK6XRK
	JEK7p5i5872JkBzIFUVA7Fzy/HlXPyW3RVY8vmGNgPtZDZd7XaQwf7awofi170Ql2SwW7oIhCkC
	sLZEWFrk6GNE+M66KL9SUgkKRqwl/4+nXPqPsOHrC0tboIPIRPCyXQ2Qol3GsyghDZqYvUTjKTJ
	aVnVyYxv+gqFTK8HrsFLjw1XuNl1SPAiQbjPckM/JOi20Sv+D8URrTBFJBwj7OetkhW+EcB/XCA
	+u8T0NPfZQvNaOl01Tvw85NvtKN2Fx3/DYAHKscfQttJexZvM/jf2Bf5dlHyNabjCI0hj2blKy2
	9lyBhxSZhMTBaLo0kzBdaCtzwtjlaH9zBXrOl9vbPr048Tz2RDXTpK8ZK+nx6Ge3oht9vyt0sVm
	vUTogfNeRElLcS+gtcdfDVyq9K5gtO7jWF+IN0lYUei2QmtleJzrzhSaA44Nge21Lnaf0HOQTYj
	41DvLpWry/ze095WwQ1/EIHsVX1UFDjL2h8vH4vjPo9HD6LY7Aw6x6Lj21T12V4Uu7QCboUsUPq
	fGssb2dupgQ+5VzjCLG3v9yaSFfFFFre8Nba0pAvUL8WS/VWysYYk9AeYxxpPO0TGqSNKA5v03i
	JSw8TPvSNfjpj5oHG6pKKnBCv0sSUE724U/MqPg==
X-Received: by 2002:a17:903:3d0c:b0:2f7:62cc:973e with SMTP id d9443c01a7336-2f772270f37mr261920835ad.73.1798827870633;
        Fri, 01 Jan 2027 10:24:30 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:4193:9b40:b64c:2612])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7cd43009bsm155504135ad.9.2027.01.01.10.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:24:29 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH v2 0/3] sqlite3: fix eight CVEs and an fts5 overread
Date: Fri,  1 Jan 2027 10:24:25 -0800
Message-ID: <20270101182425.1565924-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 18:24:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253911
Content-Type: text/plain; charset="utf-8"

Master took v1 of "sqlite3: fix five FTS5 CVEs", without the SRC_URI
merge Paul asked for in review. The two sqlite3 patches I sent after it
were made on top of that v2 and do not apply to master, so this series
rebases them:

1. Merge SRC_URI into one assignment: the change v2 of 5/7 made.
2. The fts5 buffer overread fix, unchanged from
   <20261231210548.3784841-2-tim.orling@konsulko.com>.
3. The eight CVE fixes, unchanged from
   <20270101181020.1268911-1-tim.orling@konsulko.com>.

Tim Orling (3):
  sqlite3: merge SRC_URI into one assignment
  sqlite3: fix fts5 buffer overread from the CVE-2026-154741 fix
  sqlite3: fix eight CVEs

 ...rread-with-overloaded-infix-operator.patch |  49 +++++
 .../sqlite/sqlite3/CVE-2026-161338.patch      | 100 ++++++++++
 .../sqlite/sqlite3/CVE-2026-161339.patch      |  36 ++++
 .../sqlite/sqlite3/CVE-2026-162305.patch      |  34 ++++
 .../sqlite/sqlite3/CVE-2026-162306.patch      | 177 ++++++++++++++++++
 .../sqlite/sqlite3/CVE-2026-162307.patch      |  68 +++++++
 .../sqlite/sqlite3/CVE-2026-162312.patch      |  35 ++++
 .../sqlite/sqlite3/CVE-2026-162442.patch      |  66 +++++++
 .../sqlite/sqlite3/CVE-2026-162672.patch      |  43 +++++
 meta/recipes-support/sqlite/sqlite3_3.55.0.bb |  23 ++-
 10 files changed, 625 insertions(+), 6 deletions(-)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/0002-fts5-fix-buffer-overread-with-overloaded-infix-operator.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-161338.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-161339.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162305.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162306.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162307.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162312.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162442.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-162672.patch

-- 
2.47.3


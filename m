Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5571.1796476050549943697
 for <openembedded-core@lists.openembedded.org>;
 Sat, 05 Dec 2026 05:07:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=D/R2zcBH;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: ragaprasanth@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso2946579eec.0
        for <openembedded-core@lists.openembedded.org>; Sat, 05 Dec 2026 05:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476050; x=1797080850; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9p3IXSeDF8/+IhekKTk69ibIbm7vxu/gLXuelnEcRIQ=;
        b=D/R2zcBHwsZfHcjaV07SS5d8w3dlNrUF5EXjH0qPqnHazsJhIiskUbKvid2J8gQdip
         2FBYNfwzJCC64QNTlWg37usl0ClDt/exsjzCxtGYQQ7zWK3Sq56SKD9kc13E6+WC1AuO
         NbEbz+pE2pRnZpUB/HGEXKQ3NWUha4A4rcuMiCMmY5fqsYRA0g0+Um3RtWd/RNDarXdT
         FG1UgiB8mcLm5mrIOheN+UtDKbew9Yd9x6V5j9soLxUwBYkskBUPA+mp04cQSAoRl0Dd
         hx6hdsKXKdoUdQpRmtmvX1K1J1FTkvAOn4M0fLsOFuvdfVCRrYasGGIobqCmtBX5RPnV
         wfUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476050; x=1797080850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9p3IXSeDF8/+IhekKTk69ibIbm7vxu/gLXuelnEcRIQ=;
        b=ODAZyvUF+3AleK7rB6/FB07bsxAT3Mol1ijfiow32q0hSKemDf/64lN+nqXaP39vjz
         0xAqeYmYDqFgDLEgD+72rlPrH1LVMPLkzmeHPIAy4qOQ5b+gcvYhrWLcriVTv6l8NVLg
         y8NWlzUJesUwqbRV1c5eDp8FI+k/desCcmRY8LhE9EYsbszByKru2zvPt+6YxKNu2UlZ
         0PsSBEZPUY06ITbAjN6t9R3srH5MBEWuaSw0+i8S8U41fxo0KtZhamCfKI36iLmxo+N9
         CZInCqZxJVsxoyW5tbt6aV6PHg9AAdhucovl/3yyiW4yp0iwFXE9ETdUUdTNCPoDwQOJ
         DN6A==
X-Gm-Message-State: AB4q+uFaIeFn5SWLxqnbrTXnmS3Z7ZP5qzOM6vYm4ujJ2s2ch0RNgQ5K
	wVJdCWCDdM2wR1EzMCRRlWq6qZyzqH9XNGdFGWHgUaduaVhha0amV9Ffi+bH5g==
X-Gm-Gg: AZFdTZf0O93HZLWvVbGsuxDoyKmDbIS1DCD5hY+yYWkwdepDyRAFBZiguNBFvF5ln71
	hDec0Nq5ViDlgkWaMLaEXbpPQE1SJFELtoyFZJbSWq08l6mli//LxYW5oThIe46CGb3AO8D/i75
	c7YDSQcphOBgmApVsjbxzXFcT5qKeOiEAjGDNn0Ksh/vyEZOaaOCwrxPOsanoX4HAm+zFLxwG01
	j31osKX9hGjf9MDFPbbuepJfK+7Uxv6aYQtygdRDruSsxviA4CK/+97uFDcgN8MbLG2FSWLlakr
	mHvzxlXO2H7YBnFLXOhtDtM5TByoRh0NBc9WWlylagBKZyziq3UUZVEQr2b7SvfS7zyojS0s9up
	XT/jkwlS9QQbRiDqTUfgzp1OG9fJha3pY3mnKuFv4bvnH3ULl2F75d3yolWYs12Qnxo2WXuGjIz
	CKlO3Ry4XARIfef9bGDYBfMTAg4kkMkKsmM2iVkyxkya/h6kSFY5mzmCsLpAwU0BgxcZCWN7WjP
	+g74HZgGVdSNIQHFRTCObaP/cxWqsxeT4/ebRJsiUT4IqYABWSfy+pR/gymmSatMOkXMH4HsejT
	6YslICh+dvpqU++51lwfqU7txy+JNDTgXDse+Edl3/jUt854eHRzCFgMuLbUE012
X-Received: by 2002:a05:693c:83dc:10b0:386:c3ab:ab7d with SMTP id 5a478bee46e88-38751fe20abmr5329742eec.3.1796476049509;
        Sat, 05 Dec 2026 05:07:29 -0800 (PST)
Return-Path: <ragaprasanth@gmail.com>
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm20063976eec.28.2026.12.05.05.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 05:07:29 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: paul@pbarker.dev,
	daniel.turull@ericsson.com,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] improve_kernel_cve_report: always use the zstd tool
Date: Sat,  5 Dec 2026 22:07:25 +0900
Message-Id: <20261205130725.4183998-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 05 Dec 2026 13:07:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252114
Content-Type: text/plain; charset="utf-8"

Run 'zstd -dc' instead of trying the python zstandard module first, so
there is only one code path to test. The zstd tool is a Yocto host
requirement.

Suggested-by: Paul Barker <paul@pbarker.dev>
AI-Generated: Uses Claude
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Follow-up to Paul's review of "improve_kernel_cve_report: use the zstd
tool if zstandard is missing", which is already in master.

 scripts/contrib/improve_kernel_cve_report.py | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/scripts/contrib/improve_kernel_cve_report.py b/scripts/contrib/improve_kernel_cve_report.py
index 3446527654..0b15395e36 100755
--- a/scripts/contrib/improve_kernel_cve_report.py
+++ b/scripts/contrib/improve_kernel_cve_report.py
@@ -241,18 +241,10 @@ def read_debugsources(file_path):
     Read zstd file from pkgdata to extract sources
     '''
     import itertools
-    # Decompress the .zst file
+    import subprocess
+    # Decompress the .zst file with the zstd host tool
     cfiles = set()
-    try:
-        import zstandard as zstd
-        with open(file_path, 'rb') as fh:
-            with zstd.ZstdDecompressor().stream_reader(fh) as reader:
-                decompressed_bytes = reader.read()
-    except ImportError:
-        # zstd is a Yocto host tool: use it if the python module is missing
-        import subprocess
-        decompressed_bytes = subprocess.run(["zstd", "-dc", file_path],
-                                            check=True, capture_output=True).stdout
+    decompressed_bytes = subprocess.check_output(["zstd", "-dc", file_path])
     json_data = json.loads(decompressed_bytes)
     # We need to remove one level from the debug sources
     for source_list in json_data.values():
-- 
2.34.1


Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12294.1798621837530005928
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XKIRBBs+;
 spf=pass (domain: gmail.com, ip: 209.85.214.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso22740025ad.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621837; x=1799226637; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kM4rTCktKIThmferoUNL3/sbyW5H/d8M/xDHaVtcS3o=;
        b=XKIRBBs+gC6Vt9zyNMpNWubv1LXzo5deJqVJWVAL5FW9sGIy2FOPFgixs3ELDRviXl
         Ie3PWwnsK2r12+daIpcBIShULzqyJpLD5YzHa0DaISY5XeK3+0tZBFJUGEeF3RY1k9ir
         OQFTPdt8qAgzbmDvTL5KnfkBSaxS8GmbAFYaOvdQm9mECNQBMrS8g/+irVUQPjwhJO+Q
         7mv9C+zePWzbsykizexP3sGmQtp2Pg39HMzsJ9DaTpt7gXLeduzPiBUJMTa+If83gXFj
         alKGN02a52wPvDcAiJMNWDXu8fMK0cK6PngvLUVkRFug0RiCzu7BSEGolp59qXdHL/FI
         r/eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621837; x=1799226637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kM4rTCktKIThmferoUNL3/sbyW5H/d8M/xDHaVtcS3o=;
        b=JUIcZ/j0HJv5rs5hKSX6sf3RG1BGH8RQZvJn7yTutwzxhc3Aa5t1K06iZz4+1uixXD
         P7bifEfX8Lm00IkVfqvV6OxCidWxIaz6elPm2hTvLs+BT+KuobZYFNI5Kb1lLUBnVWr7
         mMIG3Co3hPK8Z5ucNnNQDRt+FK8OVneWKp/8//pK9b0sDtNmAm6LdPQAZ5IL+kG4Ksla
         2spjFRFbTjT00m9z+90Ei7vAsFy4ueE73iai6JzBTv8pNOQ2D2ylSsArFbA++ykjFmUl
         BXRhMyZ68+lpA/4L3k/02zFO/qKgb9ox6x/aQeyXQDdfanPCWfH64fU8wZcoxvqNmxFD
         Xzyw==
X-Gm-Message-State: AB4q+uG0YBiqPxO95SeVfOXdeyVb2TmrEviBaa2aN5Zifa0WisTLc+uE
	JqUDWIBgOAmK36/oH1k7bX9Nh21cwjFS7WZ5ugE1bCdcVhy4LHiJNEmAXyIaV65p
X-Gm-Gg: AZFdTZfPMsRCOXXCEaiWrgQeeHK1MESFMB4MIspwfxy1xjBFx2f5EkBO6rvcOzxGy5E
	uXqQi2pOzX1r0gqwKgEbQNIOIWJfUE7cHD8BpEM01jHtMd2HpkmuwX+PlyItJw7WG+Rj2x7Nwo/
	JodWDVf1oNj0//1qRrAoxcQS09S3IcMpZOthaVndsAfqWyBmzGZOjHfTfRN7tJUnZvUa5kkvFrK
	0pcJOBEblyZ2/92Cbe7l4doTkfjLcijgx5RO9e2GjXprEJC3iPjcQzNnK2HwrDJrqDxJssrOZxU
	oqHYsrg62rnKSbfeezCkeDdv8pe5hATKWWp3O9iYLfV2vq4uo01MZl4AqNw8z7HLiWC/jsVp981
	rVQ2fxkn2Z8CqdQyg/M7hXrhgIa3r20wsXtpQrkRpvqlNN4IrAImjacuZC7CSe8iaUDhnbh8w6H
	cqypLOaoudVbyeAn6MTPv99i1JLZMGzye9onq2Q9EYwl9aBLbjODOqbNlyT6Jt+Qc/dxk184lCv
	FQfb2Jh8xBxD3bBhffED19/kMv+izUQNDHN7kGOBDZ00dHIEW/9wKE+j0srKmsyHO4f+ZT1WB4z
	36t4P7r83bJkMGGJ2LN625/cXlFlSq5NtTTzNMFwvHQOwACj6jH22wQqgUq8dUBdqWAhuysJPRs
	Zj0yFhgZK/yhnWFpsmHUwrn6pCj2EUQZm4pRUF9PL/Aa+
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id 98e67ed59e1d1-3bc5867ad81mr9210492a91.12.1798621836729;
        Wed, 30 Dec 2026 01:10:36 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:36 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 02/14] libksba: upgrade 1.9.1 -> 1.9.2
Date: Wed, 30 Dec 2026 22:10:01 +1300
Message-ID: <20261230091013.1040055-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253832
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

* Fix possible _ksba_asntime_to_iso out-of-bounds read.
* Reject CRLs with an empty revokedCertificates sequence.

PTEST PASS:
END: /usr/lib/libksba/ptest
2026-12-30T07:20
STOP: ptest-runner
TOTAL: 1 FAIL: 0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libksba/{libksba_1.9.1.bb => libksba_1.9.2.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libksba/{libksba_1.9.1.bb => libksba_1.9.2.bb} (95%)

diff --git a/meta/recipes-support/libksba/libksba_1.9.1.bb b/meta/recipes-support/libksba/libksba_1.9.2.bb
similarity index 95%
rename from meta/recipes-support/libksba/libksba_1.9.1.bb
rename to meta/recipes-support/libksba/libksba_1.9.2.bb
index 8f66bb2329c..30c09d4ed94 100644
--- a/meta/recipes-support/libksba/libksba_1.9.1.bb
+++ b/meta/recipes-support/libksba/libksba_1.9.2.bb
@@ -28,7 +28,7 @@ SRC_URI = "${GNUPG_MIRROR}/${BPN}/${BPN}-${PV}.tar.bz2 \
            file://run-ptest \
            "
 
-SRC_URI[sha256sum] = "9afdd398b4a076735e1e7fd29c7f6e7670b6c382aee2d3a55aa937b283f43e5b"
+SRC_URI[sha256sum] = "c7e7cf0fa8c556bcd80758bf2dc842bc023fd07461ea684789029db4252c1122"
 
 do_configure:prepend () {
 	# Else these could be used in preference to those in aclocal-copy

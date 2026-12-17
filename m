Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19557.1797510151153478525
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 04:22:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=bPXwfo6d;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.47, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so7300325e9.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 04:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797510149; x=1798114949; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wRp08GZllTTvC2qVYFLYnRQXQIg3PE5G31LZGEFdUxM=;
        b=bPXwfo6d/2fcSRzoZA6F2A7gVEoDF2bS1ZvBpMOlkrwhRt4aj7/RUV45paw92yGdrR
         nyL88cy/2bf5lS5x+kza3If+M11Fa6BNIekbjmEtvTMAelaaWZP8h0AZu8YWk7ipKjdY
         LuWWapf+TWcM6FmRurss2KF0opTbXw6+NCyuc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510149; x=1798114949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wRp08GZllTTvC2qVYFLYnRQXQIg3PE5G31LZGEFdUxM=;
        b=hKuj4UkaLzD92owAvAn9EqlpOgGn/nO1jlctBb+cgydxD6BRHWWnH8y0oA+gxJEeb6
         pEY4JLDnUTfgVz2LrLwn7XHUqaFSavrVcRbWAkZB3sxc9hr8ULmc99Hrh+/OzwHgEeeh
         cYU6Kig6oEx5oI/Zk4ZiI3BDL/Z79U91R6ivWhJ5yInpY1ojMxB1QWNTt2Al9zvpNJ/d
         ak/3CqykgIPIYtUy4By/sZxPe9GDoDPjSHbON9y9XB+mhVweB2l+PvcMxB6+kEVO5tne
         HcfO6BCqa+mMEcXMmhwg0s7+THbFKupnoIJJqGM5QRfjGXPBLbGa5+Ygd7/78ogJ6kst
         dAPA==
X-Gm-Message-State: AB4q+uHCqTDXU3+hxKoV6lqDP8FsF1T+irBxadIKxhgB4blij1wV3unN
	uhueYgySkDqBsvsweoiYfgQHC6xbN8rvFF23Fa2CGVAbXD99Qex93ZcTyyiUInngSQUxbAyh7PV
	O1tFDmr4=
X-Gm-Gg: AZFdTZdez8N9uAx4SZGXAw8qoobfqxNIOrQy3IflBOxbsWGwkS4LbYP42fMaZBbx4RI
	9z+hozp5RBVd11IG+GhMfKO9Gt1J91hSUyzhOg/7Pe39VPm9dTz3DftbUp0+c1cyW+K5PHI/EJe
	S5r0oZHCFJo0bDHybIvtqLWpttS5v77E/xjCBWXK8OTjxlCw7UjCIdfAkgMTTDOtENZxSSTpn0q
	U7mcjFFLCUsKP+kUG2bg4G/oK2uqOeBpsEWCa8Eph1eT3yk4eJps7CDfdg6efggdY0woeBQS23I
	f0g5hxW4bv51JhRKEYM5/Q6pkRjrlXODZ2/a/1fh10b7LH65tJXNABIo/j7Gg6dIohcAgRu9yzy
	4d9R8XchP8lJA7XAbUPhQMja5bbYLR6tIdqbQZzEsYpgJfJ9eUfQX1OB0WD5kNxVTiKQM39vQlY
	s/08hyT9fP1ik79/P+4OtC+0M13Xy1YJbmdEP422D/ApM7uZs5X5KHT25jupR19kcxQadx31gL3
	XqLrsLniP250Vcl5vEQn1ydsh987g+qmbEegLwCj/4BlpzfJyXkfv6zrffMXBduoQdRCHAhXYxo
	7gDO8LBH1zMQiVbfVyf8dVJDDX9VsdyYL1s57vKohF+Gp0aJqaJ6uw/jX0KsrzaOcVctRbInQ5I
	=
X-Received: by 2002:a05:600c:34cb:b0:4bd:8f9e:f225 with SMTP id 5b1f17b1804b1-4bd9df4bd02mr32066815e9.2.1797510149211;
        Thu, 17 Dec 2026 04:22:29 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:b9ee:f:cd3c:50fc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9994fdabsm45581535e9.0.2026.12.17.04.22.26
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:22:26 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] local.conf.sample.extended: Update for boolean value changes
Date: Thu, 17 Dec 2026 12:22:25 +0000
Message-ID: <20261217122225.1987211-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 12:22:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253191
Content-Type: text/plain; charset="utf-8"

These variables now use booleans, convert them.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/conf/templates/default/local.conf.sample.extended | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/conf/templates/default/local.conf.sample.extended b/meta/conf/templates/default/local.conf.sample.extended
index f3ae0096bfc..a25503be75f 100644
--- a/meta/conf/templates/default/local.conf.sample.extended
+++ b/meta/conf/templates/default/local.conf.sample.extended
@@ -64,10 +64,10 @@
 # DEBUG_BUILD = True
 #
 # Uncomment this to disable the stripping of the installed binaries
-# INHIBIT_PACKAGE_STRIP = "1"
+# INHIBIT_PACKAGE_STRIP = True
 #
 # Uncomment this to disable the split of the debug information into -dbg files
-# INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+# INHIBIT_PACKAGE_DEBUG_SPLIT = True
 #
 # When splitting debug information, the following controls the results of the
 # file splitting.

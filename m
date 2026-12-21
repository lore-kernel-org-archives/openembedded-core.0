Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.43973.1797829072969342992
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 20:57:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0UVFbNAj;
 spf=pass (domain: gmail.com, ip: 209.85.222.180, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c9138f7edso459919585a.1
        for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 20:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829072; x=1798433872; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YIP90w8grddVs6ctBhebHJZTuNg6ojbXDHxaDNSIASI=;
        b=0UVFbNAjHcD3wNdIwe3T2w/yCG+PsvuTE7EaDLxRRUhNptEmfw+RuSrK/uW+zDxQJy
         BAiFBdSTlxJSQ3fBk5CY+9GJKzqIJLcpQ1vwdfYvdprBaZlTp4QVNVNYwuQZDoRvOsK1
         X18yKPpOI/DYodwbk4EjXkcQx9R9aTyztGZGJlDNyfwtmwwRkWfLLNKLx2/BBd35NZgd
         rLJZktaOA0YJT1vmI0y8E24tzZjOq/T0Y5h+rMmvyhVFtVNrFq/ZZe9bbSKuz38JqKbq
         fyv5I/cQj/ll9nmnAhY2XMX8uZdgidR1yg5XLzGv+IFsjtqo+rY5ZvXieWo6tQ+n6sNp
         XORA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829072; x=1798433872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YIP90w8grddVs6ctBhebHJZTuNg6ojbXDHxaDNSIASI=;
        b=a64d7yAZ8XSIx9yRmm1SH7cndKf2pqhyyQSZMbO3/jLV+TUXAzNinTMB2Q8V0zn9K5
         b+9Ahr2OQY+nkq1bD1MMNI/0nT78w8Hmp7OdJ4z6tqJow1p93B8lQ0mWE64/Ub9pMOVD
         pOWFy8YcrC32mrBX6RSv6Hl/N5pb5aKV6myhaG7VEEkOGpGfOW9m++xzklCEMB6fkNfN
         3Z15YX1b1lV3WblKGYi4LHMDMBRQOvQ4Z4SF57nncV1DhQqLeTKihXsGCc5UsTAicKkn
         hxLX1yydht/JiFPTGJRjM+71NnxfR4H57qgyPZP0XEQPck3DUOlLiFgeha9eB7QnBHfC
         fmPg==
X-Gm-Message-State: AB4q+uGBH3cjilb8/FR34bjH4BTGkbTZYXfvHHjh7WLX3vQLnLPLtq22
	h1qCQ+sgS5ihCUWAv8mQMuiIApQNV0AJlwW49zQ4YILaX2bu7oKlUnF7QzxZoyn2
X-Gm-Gg: AZFdTZfCTzkfh4NzM17XcISapQSOoKVV+m2VVyHUL8Tc2eEHO59yLNq6ArUIraltI73
	AoW2yxtDaCXy+9xU/QoyswbBYZTcxB/dQMHMCjQV+F7bLIwama0raJfugvuHf2oemgQ8GRweFDN
	cujr7a9GXP5OoYmC1ONVvkUStU+4ICHHTm85UWwRARJrVgvZhgNq56xUl6lcw6ZK3dFSrztGHHB
	Py1WJz6yf4Y1VCKYQ2dv+TISE8Es3fywqdfB60WEKNJCZ9uAoIVfl53BYLhbUw/noBTQtS3GNeu
	E0nbDj1y8kI6asX1gMbS34zGvjJ/7RwpIe/TqsLpEU0rzAuCGY6oarpfwsREasSq+XWAh9oWhP7
	FicmuG4R51mmVFRuM9LAIvtoIKDYicXW5FWfqIwxKbWnOO7dXdM9TmrNiHyCCuLE3xu8sFg1fmD
	VuNdQIxGBlqvn/xXEKBPL3USG54egEzVjHpIMdSKS/Sg6U8zNtYsoaYj/cRgN+LxVrBYET7u5Wo
	z9W+DOOyQrWtSw/NCMM4w3F28uzBYM2kOPouz/UsRQXy9HpRCI2PktXsq9/sdaL4LCvLAU6DhA1
	9wD1ZFaXveRPt/FleJ0BBxNSdRxw3i8HyE6FGNixVsdkrzDb1MSmNvDD1FXnpsqJxJOrV/qymU8
	jCCMPKpvxZgIMe2c3mJq/Y5T3OVwMzIH47qb/rv6DHoU9XEonZIOMC7+57mLn+RY5VKsaZ4/KMk
	LhN2aShPBeeey9b/h39gig7F/93z/9etARi5nqLL8PPA1EP3kNTcdRqSTpagKuAD3nVovvgw9HE
	/C+9tT3CyKjgg==
X-Received: by 2002:a05:620a:448b:b0:94c:b159:dd37 with SMTP id af79cd13be357-9520869c9d6mr1018733185a.11.1797829071701;
        Sun, 20 Dec 2026 20:57:51 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952e6bdbbe0sm320930685a.7.2026.12.20.20.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:57:51 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: peter.kjellerstedt@axis.com,
	richard.purdie@linuxfoundation.org,
	adrian.freihofer@siemens.com
Subject: [PATCH] kernel.bbclass: match pre-6.3 .cmd files in the source manifest
Date: Sun, 20 Dec 2026 23:57:49 -0500
Message-ID: <20261221045750.3724469-1-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <DB5PR02MB10213E71C3431FFC2C134399DEF5A2@DB5PR02MB10213.eurprd02.prod.outlook.com>
References: <DB5PR02MB10213E71C3431FFC2C134399DEF5A2@DB5PR02MB10213.eurprd02.prod.outlook.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 04:57:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253424
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

kernel_source_manifest finds the objects built with the target compiler
by matching the savedcmd_ line in kbuild's .cmd files. Kernels before
v6.3 write cmd_ there instead (the rename is 92215e7a801d "kbuild:
rename cmd_$@ to savedcmd_$@ in *.cmd files"), so on 5.15 and 6.1 grep
finds no files and do_shared_workdir fails with exit code 1.

Match both forms. The source_ and deps_ lines the rest of the manifest
reads are the same on the older kernels.

Reported-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/classes-recipe/kernel.bbclass | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 46a6fe96d3..e4ab0cc489 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -552,7 +552,8 @@ kernel_source_manifest() {
 		# The .cmd files of objects built with the target compiler, matching:
 		#   savedcmd_kernel/fork.o := x86_64-poky-linux-gcc -fuse-ld=bfd ...
 		#   savedcmd_kernel/fork.o := ccache x86_64-poky-linux-gcc ...
-		target_cc="^savedcmd_[^ ]+ := ([^ ]*ccache )?${HOST_PREFIX}"
+		# Kernels before v6.3 write cmd_ instead of savedcmd_.
+		target_cc="^(saved)?cmd_[^ ]+ := ([^ ]*ccache )?${HOST_PREFIX}"
 		find . -name '.*.cmd' -exec grep -l -E "$target_cc" {} + > $cmds
 
 		# Every path under ${S} they name, matching (dedup before the regex):
-- 
2.43.0


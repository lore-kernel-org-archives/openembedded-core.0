Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5719.1796600035938198800
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:33:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=BKrUFldg;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=MNSSVmv1;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 4C80D1D000E0
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:33:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sun, 06 Dec 2026 18:33:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600035;
	 x=1796686435; bh=83mSeyLs+BXuLNMil1lRH4vjIDE7V92+yr20gvtPmA0=; b=
	BKrUFldgwzq5JnxIvaj/UIrWuYPzD0dm4j1VmLLumE7d1f9plmJ1UwHzYrXDWNc4
	6HJKsBJxq4rh7EIHvWQn540x1JdSBhQ+bt7UvJ7n9BQwhvuA5KtB8AGfJ6CsZpyQ
	aXWsTsGJDuSvm3itgzjng6fJ+fd1lPvl57ZE5r878lKbfxYQ1EysQk/n4MBbZFLt
	3S3ZucwNY6ezSlU+B549LL+F9uAWfhOxGKaYgRuuqXwUlvRg1aITvdfBTRHmOH0h
	mOPY4DPvBg+yCpItCX+svPf4lLeOGV0rj81LdQlJOV556XEkxcxHtfiz6mnNmX/o
	VES5ubF0qDm/XJ+zJUJbdA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600035; x=
	1796686435; bh=83mSeyLs+BXuLNMil1lRH4vjIDE7V92+yr20gvtPmA0=; b=M
	NSSVmv1ioRE1xmxr7LwnE9JeK9ZUTGopzQCB/Ken9bpHwYgp8GhPUX+1boF8IoZ6
	RScpfi7p5Yf4mZAdQsVwLeOckVe3baYM77t0hskHpPrkYsWvA6AIoZzqYCG9iBe3
	wyZlQTFQpDPId59smX6JtFRHN8zko56JkE8v6ehxD7YinS+q9EefO4llHpAf3tov
	OHLrOZ/vPMJfE+qDDvx5BMh37Nx7fzP7HWTu1vZa1pxW7edzAMYnLalJ68HkDBe1
	HvhWU744IF5Xn/EQYw9hBVG08YkFepF+cx+xvT6WPEGKmWNQkAcSGgMqlRqr/mQY
	dVip460GmfLPx14g3bV3A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600035; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:NJCKLs+fdHZHfSbVyQrQO/WgAodCESJWvqk83jRj1kbTw16
	2IJVEjww8WVIbxSibPB0Ne/yxg1taOJlZGHH8HnyU2YGITysol7ojDB5QHNyGSyq
	8DaWyMNGHPhSDK6EdSjNEdxkLSx9z/lquE7FodSPz99MYhqJQC/WGtI7VtrWuyYg
	XGgN/s9FyeSdTmlI3kLPoW8JEG+VXcs5IIxKdkKCMJ1kIMhcWNguAQ+g/1oiG9DJ
	6fEUwp/U1HjngHVqCbSeX88lA9sPk7VS2APgP0S5cFLrjl474qYAA5WUI6Lv6EjB
	VBJ8UKDh5680wsqNRbq0X0IjAhdbXtWzcT+VMsg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Lbnly4kvb3COUxOyz7S2htBa+h/weu+aA10VJwg+vKA=:C5q0pVFQgLWjXOtgNkdTL35a8H5CDqxXA5ah3Pt+Q0s=;
X-ME-Sender: <xms:4vAVa3XsuJadSwXt7xYQq9tETMxSAdZGR8CGwjyXrDjxYFK0gKiALg>
    <xme:4vAVa1lrnZvYtTQj0ikiXO3UEuYCRdbxtzIyuQBl3LQbp7gHh0bWgh6Xg1YMNqLgt
    zIC5vK6IMmpMMEgmf_Lsgn1JUz5nqSTpOIYo0F2rPBvNJanPd9h4so>
X-ME-Received: <xmr:4vAVaxChzQjykIiZpOMXdpS8ISKKmIFR7rhpodgUjVefSLTglOcVZANmxObphXLw5XdrPGjDiX4HHUpkr8lz9BzAXYhg6gI4QI0OEDdU>
X-ME-Proxy-Cause: dmFkZTEh0FQvt7K5FmIZd1h5WWT+8Cphl2kthEKUVlfSvAvvJ7nfBX7Ktg6X+zQOG1LsVL
    iCw4GbXcqvWBVooYw7SpWZ0om09BPr08Y0PS9zFD5KNqV8ZWaptCCMoUmAC9s2ZdRVHKwR
    0pCVUeocktQxyzXJblEZjPe7TEGC7H5LS0geJBJfSdUz/dECLuoKMpEJ8nVl/7cew2BqWT
    xBV5C4RlU3SO9L1zoMqcIKxCVncupVFSwgYp01c2H81kNGy1E4546vGSZlDF8ZSCWvK/c7
    CzNwXI3DGZs7afQnXvRISsunJG2SDeyMoWPf209hzeuCQLTMG5k1BmhfOyKS4lmW7rzLVf
    iwArnvysE0xrYypY9NJKYcF+3ck9l8v15FxI6MRY9VzxtrFvAtGE1v3zq9tQlX/aRWgw6X
    8pF1dFb2I6IYb8pjxVNqkl1pO98SOJM+6fouydkKPdJrmxSRxb9WNp1jvwZcuyDsvj4TiR
    KgNdtnMb85mUWDVB3L44Gbhzxfng0whUT2ZX8PJwG9sBRzUJufFF5g9pYX34tW1WP7iahx
    gxUi6PxrZ+vblWy61Oh4tSGPy3bHJ7dV1rB8Tj0Kl89PGOM6FHUtzYedXnN1MBGzLjbaRw
    9MxngK4VaLNnHuEQLJ7iUqoGNpp6mwS/iiP9ebh6rP6u0FSe0hYC/kONuoRw
X-ME-Proxy: <xmx:4vAVa9c83AAmA3pn4_x-9yrwtWFQ4zfEU9PJT2R6VW5DAUks3nbZKQ>
    <xmx:4vAVa0KPaa7uO-vCF4nonBGlptJrhDk4wHWzNK1QQxk0ec0OBsus9g>
    <xmx:4vAVa4c2FwSZHqLG4daynDHpNknAK2A3khangt5LravQkhNZ1GZigQ>
    <xmx:4vAVaz006MqtvgUw04qb99ot1rT3X8-hReWkmXoKdHsCQM2cu4d_lQ>
    <xmx:4_AVa46gkvcDZXUe26rYPWnMz9W9FzfuZBM0YeOl3GkKy9YoeyPLpFBx>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:33:54 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:36 +0000
Subject: [PATCH 02/15] binutils: fix fall-through in poison system
 directories patch
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-2-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600029; l=1803;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=C5q0pVFQgLWjXOtgNkdTL35a8H5CDqxXA5ah3Pt+Q0s=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGMAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEgAAAAgBeKwnzKqtJ8XJe/QbeFG1Eq3FsgXWbPim0ErBylgmMgAAAAgKgTuX0sgSIDvhY
 6NF/3TqbBihwpj73/s7sN6qwxTuYU=
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252145

When the patch was refreshed in commit c19fd803220f ("binutils: Upgrade
to 2.41 release"), the new option cases were inserted before a break
statement instead of after it, causing the OPTION_PRINT_MAP_LOCALS case
to fallthrough to the OPTION_NO_POISON_SYSTEM_DIRECTORIES case.

AI-Generated: Claude Code (Claude Opus 5.5)
Fixes: c19fd803220f ("binutils: Upgrade to 2.41 release")
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 ...0006-warn-for-uses-of-system-directories-when-cross-linki.patch | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/meta/recipes-devtools/binutils/binutils/0006-warn-for-uses-of-system-directories-when-cross-linki.patch b/meta/recipes-devtools/binutils/binutils/0006-warn-for-uses-of-system-directories-when-cross-linki.patch
index 356d153eb52d..35bbbe2e28fe 100644
--- a/meta/recipes-devtools/binutils/binutils/0006-warn-for-uses-of-system-directories-when-cross-linki.patch
+++ b/meta/recipes-devtools/binutils/binutils/0006-warn-for-uses-of-system-directories-when-cross-linki.patch
@@ -271,10 +271,10 @@ index 158abb6dd8f..7ac3c0d9340 100644
  };
  
  #define OPTION_COUNT ARRAY_SIZE (ld_options)
-@@ -1838,6 +1846,13 @@ parse_args (unsigned argc, char **argv)
- 
+@@ -1839,6 +1847,14 @@ parse_args (unsigned argc, char **argv)
  	case OPTION_PRINT_MAP_LOCALS:
  	  config.print_map_locals = true;
+ 	  break;
 +
 +	case OPTION_NO_POISON_SYSTEM_DIRECTORIES:
 +	  command_line.poison_system_directories = false;
@@ -282,8 +282,9 @@ index 158abb6dd8f..7ac3c0d9340 100644
 +
 +	case OPTION_ERROR_POISON_SYSTEM_DIRECTORIES:
 +	  command_line.error_poison_system_directories = true;
- 	  break;
++	  break;
  
  	case OPTION_DEPENDENCY_FILE:
+ 	  config.dependency_file = optarg;
 --
 2.49.0

-- 
2.56.1


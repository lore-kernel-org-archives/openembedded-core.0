Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.67873.1797219071036936253
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 19:31:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mk6qp+LT;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: ericyunlinchiang@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1836872b3a.3
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 19:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219070; x=1797823870; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zuLStU8C0xyGH6BLZH0SzHRwhITV7MJrVfWJlsR0FlE=;
        b=mk6qp+LTxlI+8ZKTCIfZGgUZWivQn94RnJ0Cb4IFpAF5hgdsfjddCXY9krPCqIXroy
         UmHFPYhXyY6t+fvBrXFou1Q1uHxZL9EshlJmuYQGm5dQvf0Ztjm6eTTUlmNryUOCEoej
         pjIiMmSBJ7DfLQ68UIMIyD8sqzva43ADF1O/Yhu+Wfl93m1JgMnllxGKKHE9HYhkwJit
         rE/MwZ95ByWkQ19sK0lkd4WkkkcY/vvD+7tr//uq0sP5ftIGIyb65YA3y3RsEpzpGG1R
         T+Q4k79tba6oURtHj2FVvlqnYg7tDaid65wH1W2NC0OccRcn28wHVmpRAcClcWKQulzc
         EaLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219070; x=1797823870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zuLStU8C0xyGH6BLZH0SzHRwhITV7MJrVfWJlsR0FlE=;
        b=GqVtdNkjtwQuF3ngVBhVpE0UNPBDhKHGoc0dt9w10oOzxE6cszUFoKA7gAC8exWSTJ
         hsFDUr1U8THvkfvb47/wvndYOzqP20WTFXkCR0d1IszbsMvw2zOFMZqs79rsekduPmsJ
         cNIQSXacLiG4YY6PDhb7JK4TMh9Q5fR0F4HavRei0bfwUS2jcEZWouZTLIEdFIW3+D24
         AefCsUUL4dw712FC0t+fRg/9kW9qnEAdDa9Wc4meKZVqtA3lLG+svQpXPKU+atQN9tnm
         96ACY4iJYRl+ouhKWVpZl5afMl9rRB0Xf8b3TUKMndLZtTPL3w7lFAIcoSqrUtA0h3xT
         1kCg==
X-Gm-Message-State: AB4q+uFK3zDuO6MoDTsDSWzm013jyUzhNIhsPZc/JsBPqnENc9Hdb3uy
	1A1HWlZOQt3vu500wOH1cMgincnLfAKyRf9mO6sBVsJtjbty0fw3Pd7I
X-Gm-Gg: AZFdTZdxxWVrwvT0p/jnyEs7ohRT4tONkBpWnhDYFAFGxtgJWChsANgr52WfEDQ57hg
	cJImXO1CnlaD1/dTEyY0WWFu9bbWnHu5yO6hHxNNCXNucMk3hTjsAS7FHamrlxGg8BlDy1P2VTP
	mK0Qiz2StLcdhQ2b7DoW4mo9RUnOyEQ8fUat3XWVeJDD2eXOKCvdNuSz0mmgS+uJKwOgnXTJngh
	URwj70XImdpEJ85kEgQksWw04hGf4R2sRrIMiQudypHeiqsO9rROxaothDoS0ut/JnL1QY9Y2TK
	xjL0xHe8TiHKHcmtBPfAMMNTYg6nTo1nqBro14wv0DyCJIu0Ci0A0+NiYUad3CBxc4z33Hm0soc
	uJwnzZFHSdFDSa+iAmZ0cYToe0lfWbjwS9QySBpHD3mQTpmr8Dwqx9Y7OguZQl9w2Mb/8h31sDb
	2kWzp8GUZlf5O9g4DMbV0g89By92oOl/R9/qPU6KqlqwAquVm8vuEIm69NWmCUZFIAroImKwkif
	Pb0AM1c1WyjYWANIe7sONBqEAWfgeCmXbDdckolDSA1V7VorJDU5+bX5f1R8RP5FZuqLoarNH+/
	zZbI98oxfm7/N+2uaifGJ20JZRv40wPlUM6j9HmL1lbO2Uo/RI9o0AFfGQFMITiF2pR0ta1TWNL
	+phr03/QB26A=
X-Received: by 2002:a05:6a00:4f91:b0:892:e080:4edb with SMTP id d2e1a72fcca58-8e9eaac264dmr3286616b3a.60.1797219070331;
        Sun, 13 Dec 2026 19:31:10 -0800 (PST)
Return-Path: <ericyunlinchiang@gmail.com>
Received: from localhost.localdomain (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2a6fsm2222850b3a.19.2026.12.13.19.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:31:09 -0800 (PST)
Sender: Eric Yun Lin Chiang <ericchiangq@gmail.com>
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: ankur.tyagi85@gmail.com
Cc: openembedded-core@lists.openembedded.org
Subject: Re: [OE-core][PATCH 6/6] drobear: upgrade 2026.94 -> 2026.95
Date: Mon, 14 Dec 2026 11:30:33 +0800
Message-ID: <20261214033033.1351070-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212121135.416772-6-ankur.tyagi85@gmail.com>
References: <20261212121135.416772-1-ankur.tyagi85@gmail.com> <20261212121135.416772-6-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 03:31:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252734
Content-Type: text/plain; charset="utf-8"

Hi Ankur,

FYI, 2026.95 includes the upstream fix for CVE-2026-146431. From the
2026.95 entry in Dropbear's CHANGES [1]:

  "Security: Fix network-visible timing variation in ecdsa signing that
  could expose private keys."
  [...]
  "Tracked as CVE-2026-146431"

It might be worth naming the CVE in the commit message (and fixing the
"drobear" typo in the subject), which would also help if the fix is
considered for the stable branches.

[1] https://matt.ucc.asn.au/dropbear/CHANGES

Thanks,
Eric Chiang

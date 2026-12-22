Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70428.1797926956051470335
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 00:09:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=CP2CP06F;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so3323785e9.3
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797926954; x=1798531754; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sGYwCq2ZjUdF1nYQTE1lp4imw+jhyBZSZbzP+TKfNmE=;
        b=CP2CP06FLjGrboZqfJfjhro54c1RRfbueijH3tsumNNJViAwnDLs8kpbiCmIaoUlPR
         2JIYUkzZlsmgmPrbQ/wc5xFZjD0jDID9A9vpxkJrIP6OmzquFb30JLAQOKZ6V86GW6n+
         ToCwV8d0shrKGR+ZT+ofdrjyzpYEyAgrvwMaPx//JmlzEozTw0batopw5pTPNVij0Xq1
         k88Kdh6KylzboHyUgAE1pyqLmlmgfQ5x0lW+7CpYl4SRRanRSw0D3nVyccZKc6D54A2q
         fDsdHHCKfHjpCKSD+mJm/2vmEhTEIi+t13gEE8t8O2vqsz2JXBgw0tr16QXVkftlT6vk
         FCmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797926954; x=1798531754;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGYwCq2ZjUdF1nYQTE1lp4imw+jhyBZSZbzP+TKfNmE=;
        b=bhurRZYUdct0X7i2I6rWD2cHogk+wJxW/NOqy5+twEJCM7BOvTaGiuMoWJ/f1YEJI1
         hjalgG1LGBuekdnqWpehNkEL+2tBov3JGtW3fj9YKfU9qDWOTLTCbYFpa7cBVvwWLyFK
         AH/5Biu04URZ5NeDj7lNu+S0+oc+9+0rhswmniUSd7phRQSSVifZ7M9cDmGSiwx4qECb
         9kZXP++Yva+GRFP12Wq55gi9VnSINpslPRSZKnJxrO2c8GowEr9CbsBY68Z5wbLqEckW
         OGmbk9LLrz3ompV+YZLBzhUotCjfvi7sicSN0KwQka6ioWq2OscjSeFX5dTuOYUtW4rf
         hGNw==
X-Forwarded-Encrypted: i=1; AL+hErHVXgv5VVilRrKwKaymqWKJSN8kgrxl61Aqu+SJ0OnPyZbGbEVKvBn2FdqB0ZWPyf/WKOFTKui3mtIvYof9blE5hw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFuWQG+9Sr4nMYrCfh37sDildw2m94XDthI8CWAK4qfCFrTuUcP
	UwGsr/XyEQrl3NxcdNq9MUXwTW/oGskKB/CdqyigXsCVZgAMgC9r1inqK2jMQLk9P2Q=
X-Gm-Gg: AZFdTZcjZXvjkHTjYlol/02bACqzl4nUNZUXPO9XI4Hbxb6GfTcN1mPDXjKzynUp/Q+
	/d7xC/H+YWEHDMwDRMNybprq596Qq8s1N4npG4cUtmYjny6XugIHAXcXA32tw2xD7Puqpdj3Wz5
	WNFEZ3L7vmXtojz5v+jnX9wKp2ivaxLA1ejx7QjJgXyx8niJnS0aw1kmAd2j6oia1Rj5EJ69Y1e
	U25zYqIkNta/S6VOgoXjh3Pr+eYys3gqZoDu6yL1UHGucBvYB4xLRmiRszHqAMrrQGWtBdEXUGF
	N7zpjblz6/tF5G6mjp4sZoQQVta2AJ3gQXVXwZS9E088fxUld92Moly0gHCC9D8J0ao0QLfKvxs
	kF44a9l9CFFPbC64apofhGhopG9H/LVqC4fWUzeyp3cWYjYhSQi6a/IP6flX4KtSqGMp0uJrqW6
	PcE63iVlgHmILFItfDSOGJ8FOsRP1YOhmbLXb4cYlD/5XGi2IFUWK3+vnhaohfK/gv8eFpU5adO
	ghZEENIfQoy1AkfO8ZvJU7cpgMnXke4/Pv6lfx5M1mEMiwAUZ0Sn7aE8ldSAWVRuQ15RqjA0RY2
	RgzYJq6y3EhlDn1lKtQhhEQFzKFq+bKyA5dNmPf9zH3+dYwPqebHUo6UkfyyyFw+ru6jiFn+2Xp
	Boz2qQ2pAK8+xgPLtsEOlzFTVRhnyzSrEFiX66K7hhDHTPYm403C3ual1gaE=
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr19767525e9.20.1797926953960;
        Tue, 22 Dec 2026 00:09:13 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm56527065e9.0.2026.12.22.00.09.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:09:13 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 09:09:13 +0100
Message-Id: <DNR3WVSP31RD.WMR565L9FRHE@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH v2] bluez5: Fix use-after-free in
 connection_lost
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <cheng.jiang@oss.qualcomm.com>, <wei.deng@oss.qualcomm.com>,
 <shuai.zhang@oss.qualcomm.com>, <xiuzhuo.shang@oss.qualcomm.com>
To: "Jinwang Li" <jinwang.li@oss.qualcomm.com>,
 <openembedded-core@lists.openembedded.org>, <bastien.jauny@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261215022823.3537859-1-jinwang.li@oss.qualcomm.com>
 <db460b53-a8dd-49ac-b9e6-f7f640d6aaf4@oss.qualcomm.com>
In-Reply-To: <db460b53-a8dd-49ac-b9e6-f7f640d6aaf4@oss.qualcomm.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 08:09:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253552

On Tue Dec 22, 2026 at 3:24 AM CET, Jinwang Li wrote:
> Hi maintainer,
>
> On 12/15/2026 10:28 AM, Jinwang Li wrote:
>> Backport a bug fix for a bluetoothd crash that occurs if the devices
>> disconnect before the discovery response is received.
>>
>> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
>
>
> just following up to see if there are any updates on this.

Hello,

I just sent it for review on blacksail, so this wrynose one should be
part of the next wrynose review series (planned first week of 2027)

Regards,

>
> thanks,
>
> Jinwang
>
>> ---
>>   meta/recipes-connectivity/bluez5/bluez5.inc   |  1 +
>>   ...ix-use-after-free-in-connection_lost.patch | 43 +++++++++++++++++++
>>   2 files changed, 44 insertions(+)
>>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-=
Fix-use-after-free-in-connection_lost.patch
--=20
Yoann Congal
Smile ECS


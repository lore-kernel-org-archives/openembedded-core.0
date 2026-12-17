Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18810.1797507183709906476
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 03:33:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=NvAgtQUA;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so5625205e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 03:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797507182; x=1798111982; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdsQ/vXfhxMiykcm9s0jNtMFA7xRHiMPRs9qlWHoFb4=;
        b=NvAgtQUAoRgTsJ0BNBWdfjgUxeHX3XRl0eD0UkMjJE+vtjzJBUOLQRNn9mXk8fpvFe
         iqDg0/dLhQi4ryn9hFhmUIxYLhHN4ybsuwT7wb3YeETbSJ9K1M/HkerDyI2dcU3cyRbt
         pjIYIwwfvHpQubsIskcoobsm0sW9qnJ0UUJminXVvTcxtbjaSvOe8Ycufj8L3B42UR+Z
         jDOnFRajHEDrAuomalCo9u0QEcJ2D9c9cRBiXIvJ05hO0fHg6LcnSLIDrLPD3mxcltzM
         u5jqtKyP+qYuFSgphEpkIrA3CBTfbcDFaVJjo9TqljDxnVL/12NJtyYQcip4d+73QR/j
         mb1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507182; x=1798111982;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cdsQ/vXfhxMiykcm9s0jNtMFA7xRHiMPRs9qlWHoFb4=;
        b=PCK32Tw243v8gunedzBaxZXw7dmF6WRZRHbmI+Zxz/zEECtmd3Za29DeF4rOCJocLr
         ft5yqZIwWZnINxBHGYvZTBm/fkWS44pNg3LwUKKiiDejILALX7sV+gFv5vEK3ffRa4mT
         UMo44LsdLjhQWtAjgmL/FA1s3W/6+BBxNsiiLCp6b7DNy/8V7cheJSTVw9Ztv4n8EXs/
         +qL5HpHIoQY+vOZo1sUM/vKhQqrnHm7lJUGlhr7XM6tdiRbAfqur3LFd72JUHJBkfjam
         j3Rfst4nPtcOiruF6gF0H4tLbcbckGRXUr4fOwC1Gc2E3AQ+q/40Wxdh9vx1KRVGUSpI
         QsyA==
X-Forwarded-Encrypted: i=1; AL+hErF7WY4txHFGbOmEcdnuNm2a/Ct38S5uNUxXxP7WYFWBthjK/lFqAk/RBxaVsGz0wS1PSkOpMDB6o1Sz8aJKZIBs8w==@lists.openembedded.org
X-Gm-Message-State: AB4q+uG36ojpHcsSmbNybtjWRSkMzVOCllo3VDYDrKV//d4sYNCTQyW8
	T1aFmZDxMUXohmxqXbUp/XB609PM7wC5WskTkPDXbWU7f7ESAbJRiN4b92Q73VBg3MA=
X-Gm-Gg: AZFdTZdGjyQRDngqgnBkrfLCClCxzhTlVQ1zhd/1FRbCfLbk9v5ly0/KogKLSjt1GMa
	QS7zNzIOfulm2QGlFt3Km7yA11z9/bwymyoFgfnmJNk22nJgJrX7KSkvfbDKamQ/GB7j5584D6J
	S61UO4mITfaH49xxj/8UDCDqk9C9+11cUuvSjw7MXO74n2PoNJ3dbaAuCQ4poOjWIogUrUXbkoa
	XoCHyBg83rF1qJgbEFDZ0z+9G4rGmRlLB+tQoWouqbp8StYzvqauEiwDjrNlcf9pL/R4cmkq1UA
	h6g6mvOkCFgAhxxEva3hiJpw4WDldkchPzjl5H2RFgG7KEjbVYllIkpzScbTfkgMLkYh3h9aEtc
	drZQvJp7NZlzGXfYZ4xnbMNpJtJGK8MTV43t8MGZbF1/7FuUe5UEJMqREpSPHG1FXULZMhaKuWM
	uf4Y2wvKzvUChtwFbTr8c+2qDq+EmozWU1yfCXnpSHLfE/slkHxofKUsNsw0MJ9hdV1VeWnzF0s
	FtoVDOWpb4ZH3HjkNF7WDO1rDTbGTpAh5S1I3yT+gslsr2AivKfBA/sEy+jhHVsbCBfaV/yQ+r5
	v5SFU3H2iCyrwLZx+4jh08XBGgcWCAK2S++lTSpr18VLc0hXtm1egOJGmpIzM7sssZozKAr1Mz/
	sTywZDhcNTxHdQsxoSVDLbevp00CwtT8vY5AfSZBHRf9ompmGuPTx9lwpzaQ=
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd9e0aea58mr30736765e9.9.1797507182044;
        Thu, 17 Dec 2026 03:33:02 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm298745365e9.15.2026.12.17.03.33.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:33:01 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 12:33:01 +0100
Message-Id: <DNMZ47EDM1CK.21LFPASHP2WY2@smile.fr>
To: <parth.kansara@einfochips.com>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][wrynose][PATCH v2] screen: upgrade 5.0.1 -> 5.0.2
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261217101301.2570938-1-parth.kansara@einfochips.com>
In-Reply-To: <20261217101301.2570938-1-parth.kansara@einfochips.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 11:33:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253184

On Thu Dec 17, 2026 at 11:13 AM CET, Parth Kansara via openembedded-core wr=
ote:
> From: Siddharth Doshi <sdoshi@mvista.com>
>
> For detailed information, see the link below:
> https://cgit.git.savannah.gnu.org/cgit/screen.git/commit/?h=3Dv.5.0.2&id=
=3De9206eff9c9c97bdae4809c97c801e221fcf641c
>
> Signed-off-by: Siddharth Doshi <sdoshi@mvista.com>
> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> (cherry picked from commit 698e72cfeae30950e38c023bcd5a913c1f6c1f93)
> Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
> ---
> changes in v2:
> - instead of fixing the cve's upgraded version from 5.0.1 to 5.0.2

Sadly, I can't reach the changelog URL. Could you add the summarized
changelog to the commit message?
Also, please list the fixed CVEs by this upgrade if this is readely
available, this is a very useful info to have.

Thanks!
--=20
Yoann Congal
Smile ECS


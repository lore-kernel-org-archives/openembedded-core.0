Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77122.1797954558220400369
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:49:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=lTu00O9d;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: fabien.thomas@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so5426125e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 07:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797954556; x=1798559356; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5lT7XoexdywxMZ1dxcDwzQEi2/Ih9OfvLrM1VLxamY=;
        b=lTu00O9dDsNfWsLddRLqqgmlvNPbBTKRpEV5N10wtrpE/+ZJaKcL4/0LQQindp87zn
         l455PXMwBS501sAWM95ZgMjvzL524azAZiqFpa3Pf2pF7hJYU6Gcj6vGPHcHpEUZ55ew
         osxwFkL/b+/GGc7cM8tkMC1ZcNyvw4xNzzoXUjKTJG6gmBq5EhzxksYFW1TlNmDVMPtf
         smqVsc/+V2fulzJjVhqqVVhVTHzwZpWbhcW1jvuYXk3e5iA9uUz6/fusmdul0h5r3/Ix
         uxIGKUtkSS8EOXJL5NT1BxCEZQhEuUA2VyWVfabSQKNhEfMDI8kSu/QOoYncZXZtYqRR
         Iiyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954556; x=1798559356;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5lT7XoexdywxMZ1dxcDwzQEi2/Ih9OfvLrM1VLxamY=;
        b=Okp4xMlrNT3tAIUCcq7XukU55vbgMZa3lDq0gD2206MkRR6gx6CD8S8/XD7Ao72VWA
         Vlfxt8i8AFboKLalsEODHdoYek9VuH0TkfQmfP3soP4y3cLdLFDrdEANr96IN6RpO8qG
         +A4MaDov0u1Em9yWQsgR14ofo+r+T1eKkfvXvX79APywKRZ5qEcVKjfv1Nbw/gjWNE+u
         URCfAyyzOkxqqqgvH9QcnVNaWlA1mRKe8Ncmqk59XYMrWB40xP5fxxbukgBZd5TYXW90
         soU7WAWn2c8gbNgfqT65WzWCvyBX/Feaj+64n4q8nsl3PXxFn5EFakbym4itI3zwP2RQ
         hDnw==
X-Forwarded-Encrypted: i=1; AL+hErFFoZmhcApc+TepHHDf4rzT3I0X5Dbd3NQgvZyXosMJcl1/0Bixf8bk62SyvbGgourZDwuIo+he6bP4lVAHdYt0Sg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uH9HedMi69koC82wGNCSFw022iik/z6jKVx/2/SURSMwns8bRyS
	5h2V8NFyGq3QVEthT3IGnCZaG9izpufl3rC71UBSYRWabZrq1iVzjie+j5W563pFDaU=
X-Gm-Gg: AZFdTZfNPJZB8Ls4EgIKzdRon1Dtb5UOtMgdVU3Q0HwOTlCdlcNiRAqu703Qf8H1V1j
	UgZssSSyPIVMrZbi/5KL0BOdUQ0sMtrsD3+nPPBuG+FaWFjvSdKokQ/u0NsOi2Lg0pvWYSBd+/T
	GOV1vYin2ao3IkVvJVcU52FJt4QqFHqaOLVJ8IrochCBVpvimD1/blD+t5k4fqD10NFMtw1dY9E
	2VyaybiJMO3LRPJ/GqzOUi/xWPyTVUDmqcWDIvGIo0EGWurFp+NhP17PpNKViM9HqE4OWLWHBzV
	FBfH1uUvxAGA9UBloR5ztJOQqTfLls7DxEb/kS/1rsZoDnzDlOLYkQeVbod98ohN66pfLJX9IRo
	0fX8cGq0EFnh+jvWzgn4E6iVFwetofQ/pMEvK5171cc0xHPOXNvHxVLxwZfpiaasaawOL5Mh0Ki
	zCJc9SLDCLKrdrrHeV9iYA4hv0sxtWEVlDb82KVjppDeW+KdY02jTQxA1XFAThxAA98/iUaXV+n
	RiRtYRx4ASXMgGUeFglNrmZVqJpavDNvk5utBvlVcqoK4rBfYkzI9sqwl3w6PTIHf1Hr5sg8zOp
	804n2W7GWzUZIG1i9oPvJ+AhshxknQykNWufhYEgcda5C3jdxLc1KKuX1rdYpdV+BZ4hIaUUbVO
	/QTXwCtz7Q9YNdF2upKrUtD57dtaOQ8xjGT18qoh9IUTfv5452zM9YB2mRfS4af6SMj8K2k/1Xf
	KPddyAQZ0uHHUil9F6jX1yjppVfWmQao8J7AcECPyvQCHvGQ+4EqdCs77Phrhg7RE65OWC+Uk9Q
	24=
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr44159355e9.20.1797954556548;
        Tue, 22 Dec 2026 07:49:16 -0800 (PST)
Return-Path: <fabien.thomas@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm229170655e9.7.2026.12.22.07.49.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:49:16 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:49:15 +0100
Message-Id: <DNRDP4AZE4KJ.1NYSJVU74WYE4@smile.fr>
Subject: Re: [OE-core] [scarthgap][PATCH] systemd: add detailed debug
 logging to fdset_new_fill()
From: "Fabien Thomas" <fabien.thomas@smile.fr>
To: <ashishkumar.mishra@bmwtechworks.in>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.1
References: <20261209080240.3024368-1-UpStream_IP-AM@bmwtechworks.in>
 <258170.1797308679187021602@lists.openembedded.org>
In-Reply-To: <258170.1797308679187021602@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 15:49:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253568

On Tue Dec 15, 2026 at 5:24 AM CET, AshishKumar Mishra via openembedded-cor=
e wrote:
> Hi Team ,
> Can team please merge this fix for scarthgap
>
> Thanks ,
> Ashish

Hello Ashish,

Unfortunately, I can=E2=80=99t accept this backport in scarthgap. It adds
debug logging and doesn=E2=80=99t fix a bug. Stable branches only take bug
and security fixes.

Regards,
--=20
Fabien Thomas
Smile

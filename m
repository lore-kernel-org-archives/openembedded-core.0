Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51038.1797863361362758203
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:29:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=CphJ+kZD;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so10253265e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 06:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797863360; x=1798468160; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R0gsyrL6CoRHLXFVMU8cJPtn1//GuqiDrIsguIC33ek=;
        b=CphJ+kZD6LHnaavF7bT7hE5NsXHo1URN0WzhxrawM+YhQpu+dGlVaG2A0ZGodqzcy0
         tD+IMf4dNsZ6C5K09ohbvxA9W2aFk3a83wvKpSMFv440r0fz8dI6dAovTwEDMpPqptmE
         M8o/LeuCgvj+4bZqyrOsavGJRqjJb2YFF2KiPMJDwjLK7cHuoCKtwAc8qCCxp/rtnrj6
         anLfx7H/rX8ytDiMoRWs4fgcwcUOhSBCWhFnXcYiqP0dqr8hhIk+kNjYRyQUZSRDLFbH
         TwQsfSCWce3oUPfYqnxdxW/FYvnVSUomlu5Fk99BvH5xvjM0js7QrIhZaDtw9H1jxkVF
         hySQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863360; x=1798468160;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R0gsyrL6CoRHLXFVMU8cJPtn1//GuqiDrIsguIC33ek=;
        b=p5b7HbL1qJKuqXNtcocD8rvD5RJE0DmDjz7qOs5g0xhUq23WQL/HxulpAF+YS8BaFn
         wt8awGFEDVvC76+D3Ifd/xJNHiwLzDGvc0qbJnF39S73YaXv+XITRa6BwfBdKTV7YOL3
         6WaIA/O2jh9I1+41MmGcwU5aax7jF1HBTP/xZEdIrgX60c9cWlCGuITuDRVGm5u5xKN0
         Ht2WS9+nrcrK5Pk5epHh0xrHA7q78tzYNOhjbLJiwxz3PyAIOou0IWP4iuFfVE4FZGoz
         Fk/BHyvnVoHLBSk2LVb3rroSzAYIwcRtDXlYI9+yt+rJ/MpA8zrVlBvRzOKALnOhaGxQ
         3fnA==
X-Forwarded-Encrypted: i=1; AL+hErE+7vxUm+o7L8EVaCRHTsoWbLI/JQAxdWb3MwoK1FxAARYkBv1ljB9Df35wZuQ6pMsN/ogUN5x8/IU2cgfH5HLAzg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHJRR5nkoE13ypWLTHl44c27ZCUJ4xR4opewC5khE4pgfKfqHOI
	Xn3vPNnelnOWTsfE26kZ2aP6OoNKbG9q5y7IU3EvM7UD0Fj4HUpKMMUKzHmdlLcybv3iscaunXC
	A0XaxStM=
X-Gm-Gg: AZFdTZcsqBv1oCoDyJVLIhc+jv5ctTsQx1f0gpfuzccBGNpf34N2h+4tJ639sCKXKMm
	8yTjc5bDv5+hAFoXbo6YN1juZdznnmtH7G27fxpwrN32dtOR6G6mf5o+1XnIEhAvWumpyuajQB3
	J+0NG/bRUURJomAuQnATBgakfzx3HE2Utzqkken98AMvvTDtthDT9qYScmkO3PCpqZ2t5qjW+C1
	4KoSxVc4o3HbIAq6UO5dK8aag8WXcxYSFwtl4zh042gU+1t4FRH3xcsLC76+59vdipKUaaY/ng1
	WrYdDBr6v8h3g7K0tY8hEjNnMhYHHCGPdgN402PGlZhtoZoLH9/Mu6oozEBp9C6nPLtHaX+zwb5
	qIM32XEfugchwIJieP0HqmT11HE7rWYscLccKlsRK7wxf3NHIBLh/sg2rwSiZdGV144hf2BcWD6
	xIpOtz5LUrXVD4QabjsAzbW2GyJGrEn7XMbu5b8RhflP9ojst3yMBV1cDxb17WQgrs8/Cx5PrzV
	ZP2hpJfliBXXrxZKq/IW6HiOQ0A4pQlpQ/SIU9FW5y7cH4WXgtnYg6D5h0/autw2KcmVwVEuEHU
	G1akzMTZwVLbR8nMDkhGPgVHEj7jynA8YlfdptoRjrjvnYK6eYommra3OIqm42WCeRPP8KpSbJm
	9IeB0hb77PwWTAXE6i2MlxpWLD1xXFYCpStleww==
X-Received: by 2002:a05:600c:8b56:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdb24f090dmr129745295e9.1.1797863359775;
        Mon, 21 Dec 2026 06:29:19 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm177197375e9.11.2026.12.21.06.29.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:29:19 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 15:29:19 +0100
Message-Id: <DNQHDD4YI2SA.UYKKRW1RXI2X@smile.fr>
To: "Jakub Szczudlo (Nokia)" <jakub.szczudlo@nokia.com>,
 "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
Subject: Re: [blacksail][PATCH 1/2] sqlite3: set status for CVE-2026-50812
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261215144105.4632-1-jakub.szczudlo@nokia.com>
In-Reply-To: <20261215144105.4632-1-jakub.szczudlo@nokia.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:29:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253473

Hello,

On Tue Dec 15, 2026 at 3:41 PM CET, Jakub Szczudlo (Nokia) wrote:
> Set status for CVE-2026-50812 as it is already fixed in 3.52.2
                                                             ^
I think you meant 3.53.2 here -------------------------------'

I fixed it in my branch, and, also I added a ref to the 3.53 commit :
https://github.com/sqlite/sqlite/commit/c4a831733f803c1b93efac86785254bf6b6=
80203

Regards,
--=20
Yoann Congal
Smile ECS


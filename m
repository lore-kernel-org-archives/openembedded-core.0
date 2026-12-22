Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.144.1797958623722908993
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 08:57:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=IGrn6EHP;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: fabien.thomas@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so583252f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 08:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797958622; x=1798563422; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ByqrQKe+Q/DZlsKLtM6pEV6pEH1PQ3DxjEv6nOq/8M=;
        b=IGrn6EHPoqENyA50L82BnPMp2mlr17gFBdj+XiTiP4NmUG/Q65QOEnkFMX58I7buMZ
         eST6rXDuq+pK9rG0coaRvbneFhR5//eAaiEjKfXobBBhIjKyZPT99fnh1efSN/pfvHZH
         fejbo67S1QOcbRHVai9ZkSh7Wzgl16peQO0dEwWVdOcYLevOBJO5Mu9EQFeXjl7BgRmq
         HLKpBp0AYHSgD4WElo3jtq+ydQPi6Kfbh6P8hmzwtphO86FNmdPkKhk/eXLneqQWuM65
         ky7OO5GnEpuat60MAZpEGm7j+2rzJMTKnuDl+Ze4tdcnImlrb48kxMMhjiX5o4uR/YAo
         an9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958622; x=1798563422;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ByqrQKe+Q/DZlsKLtM6pEV6pEH1PQ3DxjEv6nOq/8M=;
        b=FSAGtQ5e5nmk1hSBiDiXrXET6bQjzrzlUxRVWXqdYZb87l0SeMYMNs+efqbr8UbyyR
         QdeVQwrQnxBtZzgNwv7dxJEAAYrA3VBM0DJCq/hWNYfb3xSMS/bN+e93ThjsZvfwY0di
         j+7xc4iV+xZcsywG4yn05yxazo21meBx3dBy61/6gXM8A2IqWOT5dhpuw/t4oM3aohtT
         zQ4DZNXSz1Hl3V1PeeuMTU0k0UhO11kiDQpJsDOXa/B3yg32G8ETJi3W28TplaN7fHM0
         lIgawqTQ3nw2Iwc6z3Q9fbwVL4iMrxRWEiQav7/c+ksEfgJO6WaeALsXPnebWUDDykul
         tQug==
X-Forwarded-Encrypted: i=1; AL+hErGIEdJG05F8BUB7Lsm2igz2G3LBzz+CD6I/KFz/4Je7OJrn6iUTV/QF8NpNzFokvqOuTrSEHj8cHVnEDtbsOX2WzA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFKY4s53NAWX2SLMzr3KQc4UcPPlsrtKV8muaQ74Bu7fX41uUnE
	6SLNjX36nHJDBqoLHdXOxQj5jkJUXM1Hx5qobXTB9iQBnYfyXYrG793XvbbM0MHZ7Ck=
X-Gm-Gg: AZFdTZe1rDIDPaDRPAxKxXkrZd5zIz2IvjExCx3BzwjmnoG5QJE8CsFnrn2v5K4FjK6
	Cqaa4jfbpHLoi4VeKBQCCAu6WgWSxCRvwMyJ6Aatnd5S837PVzaKKW6fxRYkfOdzoOZmBwcYjsp
	7txLUqBDe/YI3z/bGtkMrn5t+tMGQZ8avxDaoMMuXdUOrYxpEjSejGmTLGlnvBKPjnJFrZkuJoM
	UXNjGC2tmKFuUHTw/hwH/3ehTfcoceNvuiC6U3FY1+MMkp+IP/MRHrO+hPUt/ibjmDCWumRIaYe
	n3bvh2Ch2QIAevTYBn6cRtn0Lbln39XGFsCjDIrFJfUUzLZc0282KplYP6cMhQwA7oqlcjT60QW
	x1sQo+J5z2WK6OabPrVIdv/jTAgtpsPRH8H32YAKIqUdsJOrxgk+2sEmXm3002KQZy8iHibyCCq
	x5LYJ5mbWAyVkQBXScVRPC+2xqWyTncxDIu3YuKJqAtsTiT26K8iUytR5QCEEDoDS2HI8u9mWWq
	WnuxN0bauc/FeKTu1+8bZOIeLaAfAbR0l5Sq2jXYWtUH4s604TexDTfrwExNBm+xswpXsdBks/6
	ndcaBUN6TlH5l5AQb2x2/SCnuI24DsBi/vk/DrL0lMPRi7bh/FxWpPbeGII9UTkO7qHGxWSg5Qk
	d3detDdDX0zhmOxKQMPxKdy7I3JIJYvIbJXVFM3i58wHYVpuUGNdOTPg645uQdLscx+eg9YySH3
	C/KhRE4LT3E5yhopVPgFG0fhSwo1V75XYbx9kMSkv9ZZN74B5SqXK6I+MV4I1uYOiHsuWiWUUdI
	X4=
X-Received: by 2002:a05:6000:40dd:b0:4e5:11ba:915e with SMTP id ffacd0b85a97d-4effe7bd462mr6114613f8f.43.1797958622112;
        Tue, 22 Dec 2026 08:57:02 -0800 (PST)
Return-Path: <fabien.thomas@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm20687855f8f.0.2026.12.22.08.57.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:57:01 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 17:57:01 +0100
Message-Id: <DNRF4ZZC6UEU.3VDNA07NJBL06@smile.fr>
Subject: Re: [OE-core] [scarthgap][PATCH 3/8] liburcu: upgrade 0.14.2 ->
 0.14.3
From: "Fabien Thomas" <fabien.thomas@smile.fr>
To: <jaipaul.cheernam@est.tech>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.1
References: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
 <20261218124518.54785-4-jaipaul.cheernam@est.tech>
In-Reply-To: <20261218124518.54785-4-jaipaul.cheernam@est.tech>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 16:57:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253572

On Fri Dec 18, 2026 at 1:45 PM CET, Jaipaul Cheernam via openembedded-core =
wrote:
> Release information: [1]
>
> 2026-09-11 Userspace RCU 0.14.3
> 	* call-rcu worker: set CPU affinity on first non-empty dequeue
> 	* Fix: leaky wfcq tests
> 	* Fix: test_build.c: Test output mismatch
> 	* Fix: workqueue leaks mutexes on FreeBSD
> 	* Fix: call-rcu leaks mutexes on FreeBSD
> 	* call_rcu: pin per-CPU worker at thread startup
> 	* urcu-pointer: Add rcu_dereference_sym2() taking the pointer address
> 	* urcu-pointer: Fix missing memory ordering in rcu_dereference_sym()
>
> [1] https://github.com/urcu/userspace-rcu/blob/v0.14.3/ChangeLog
>
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> ---
>  .../liburcu/{liburcu_0.14.2.bb =3D> liburcu_0.14.3.bb}            | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>  rename meta/recipes-support/liburcu/{liburcu_0.14.2.bb =3D> liburcu_0.14=
.3.bb} (91%)

Hi Jaipaul,

I can=E2=80=99t merge this upgrade yet: 0.14.3 and 0.15.7 are linked releas=
es=20
that fix the same bugs[1], and wrynose is still at 0.15.6.

Could you upgrade wrynose to 0.15.7 first?=20
Then this one can go into scarthgap.

[1] https://lore.kernel.org/all/2e21853b-8c0b-4a70-8591-bd778b210d6f@effici=
os.com/=20

Regards,
--=20
Fabien Thomas
Smile

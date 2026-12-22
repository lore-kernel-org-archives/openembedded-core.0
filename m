Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.72727.1797935939199561044
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 02:38:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=CZ4gNTL+;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso3700525e9.3
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 02:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797935937; x=1798540737; darn=lists.openembedded.org;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eOS3ztlKfqpK+eCVKuCJM4E2cI590T6/V4emlLfyYao=;
        b=CZ4gNTL+/HRkw/nbtUa9/gStQpbVuyhWC4qwhcGxhIaQ7klvA+ScXUkx48aaJ61r9P
         APM3CdmQ6bh/QI7KPRdeyTajpS1T+TEShpkDAUjbyvKgP9pqwXzvmbXfj3pzTQ55D5DM
         p7Y+m5ECJumFjHyi/mL0/dvLz0E1AQhjMWJs+xFjQ6HJ4vexPJ1iISzqysKFUn6e/BnW
         DPHnLJWHVpxD+SXSRWUMBlFqiHHRM7FNYn1U7j71cVbF9iMXNc5zkckoxIc+Da6QcnKO
         nJkleGyFHxWsCZX8eTBHenWsv1FZO9jVRZQcW8m2uYSRiNQSbw2wQCYcYExeK6RuNEJz
         UX/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935937; x=1798540737;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOS3ztlKfqpK+eCVKuCJM4E2cI590T6/V4emlLfyYao=;
        b=krd/j5MZDwz/1Wyz0bvd4HMf0amMJ4doBrEVmGL9ccdC6QjSwz0loO6VVNmU+4JhzJ
         SMWCRqhb27CChdCHz2NX3e//W10tTqXQ7zoBPviMxgVBg5kc8BJ6TPKMgoUOjfPCMG10
         LjwqGfdm1zBGh/HN+sJrPeaW09VfghKh5Gw93gbo0j9M4VnTFzSgt/3zTNrj2n66MVdm
         p8gz20w4iaggf+44lV4zj9gy9njMRDCeHWBVXQ5sYF6nMNBu1N8K8IaR5nF9W+2doOo7
         O1zYcDPizhvK2vM1gcNn9oOO3dR1Qj99jnsDfNNHHm8rPkis0YdmEFhZgFXUjKLCi0wn
         98mw==
X-Gm-Message-State: AB4q+uGrwLvcQI85K9QYEnGqgWv5xf+m0mSzH4JMkX3urj8hW3qfWoWD
	LaBowrFkRy5JnM+IfNM1Gm6q9cMJ9A9q8ugI0YWLPoJ7wfWS4pE+6Tw8soy85e6AF2y9fENjWzz
	QW2oeOCE=
X-Gm-Gg: AZFdTZcZPO4YYFI/jla+CmOkAI+cBtlsy1YDyu5+j3O/BQu6jH1FLCWRwJvphaRucCG
	r9g6Kv0rTAYl5oWQ3Go8g6F6YsBHKmSx9jnKLP/Q05kCBE7xFTE+H9kviBA6fnnAUnY3FHwgc9x
	PIJr2jPa/7DgdxmRwr8DAkTYM4/UR8rAzOVXHHBQhh1wiMcMEVjuXL04U13r0N7j1HEMvr4viLl
	cSQflKhSAtejIPIOHxWRzIJzvxglsT038Kkoee3FuB7AcdaY+XquHNZlYUVPxEF5lxCoCjvSkTR
	AJvDXjPuL2VjGv0ABMEgZuHIwlAnhATm/TCEH3mHl+H3n7TEgRogKXzG7d8VHnQZc0wOVEBsFSM
	3LKJ4hCQLDR2A3kRRDWSzfUlJiDknMNO1ykMwbgq9T0/QdjKvdpskVSHm0p7zPF+hAhqs7SrTK2
	0t4DunEncVouc1EnqBUgxqZ3jDEEOeKTilAw0kfmOG0HJa26fU4GAuyD9XPP9wvmQfS2Z/pOpXh
	IiVvvl6/bvfyG30eaPjfEnDuSIbJNI94Y1bQ8yyj5++9CKH2qJMk5MerHmVlrTO25gYEkRLcZyu
	n1HYiM5C4V80N0mk3ElGaU2B1j2aQCi8MyAHczUXc9wkR97EhXYZm0Nj1Z7ed0GeDke9TnHhmNA
	5AQ2IFiO6O9LW5VvY3277O6ejVztp0OUFx6Y=
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr33023645e9.31.1797935937525;
        Tue, 22 Dec 2026 02:38:57 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm220020315e9.12.2026.12.22.02.38.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:38:57 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 11:38:56 +0100
Message-Id: <DNR73IWUC8FB.3H3AXRVPO2WZP@smile.fr>
To: <patchtest@automation.yoctoproject.org>
Subject: Re: Patchtest results for [OE-core][blacksail 25/34] libsndfile1:
 backport the real fix for CVE-2026-37555
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <78fec70f7b2482c3a6d86e73d6638263d4152dfa.1797898656.git.yoann.congal@smile.fr> <010101a29b35787c-436da969-aaa8-4d17-a7e6-ed41ba684673-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a29b35787c-436da969-aaa8-4d17-a7e6-ed41ba684673-000000@us-west-2.amazonses.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 10:39:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253560

On Tue Dec 22, 2026 at 1:45 AM CET, patchtest wrote:
> Thank you for your submission. Patchtest identified one
> or more issues with the patch. Please see the log below for
> more information:
>
> ---
> Testing patch /home/patchtest/share/mboxes/blacksail-25-34-libsndfile1-ba=
ckport-the-real-fix-for-CVE-2026-37555.patch
>
> FAIL: test CVE tag format: Missing or incorrectly formatted CVE tag in pa=
tch file. Correct or include the CVE tag in the patch with format: "CVE: CV=
E-YYYY-XXXX" (test_patch.TestPatch.test_cve_tag_format)

That's a harmless false-positive in a corner case, I don't think it's
worth fixing in patchtest now (that might change if that reproduce
often).

Regards,
--=20
Yoann Congal
Smile ECS


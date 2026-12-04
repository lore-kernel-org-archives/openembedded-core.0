Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8247.1796391786005316056
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:43:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hDgm4EtM;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: ragaprasanth@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c336eab8so2658395eec.0
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 05:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796391785; cv=none;
        d=google.com; s=arc-20260327;
        b=f3wV13dSz1tRsjKr7rEjXbWIiXNj3EzlGDz3c+7+StxJHnHgTEHRlUYi5G6CwbUdWy
         AyFHyNWjXMtiqv64Qj4qTDdJU9gFH4yx/GkWWtY1WAdq2QlxNqb57A9+M9zz2FRXvzdT
         49xpieun/Xk99b9mV6O2no/lKP07JQYC5NqAuk7tGUkfkRVNiSa5f8XGwv7yq5ey7gvv
         U25SkCPK7d1o/BL2avhKKIZ8RMVOwgN+nC9E5djx3PX4v4rLWkpq59/F5jh7uG/AuJgH
         P1MrxpjOSxo0uYEZBV+J1Dj7udSjy+Wn/l+imCa3dEdcCKmNYSArAN792mZsh2mBgr/h
         U3rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=b+I06T2y0Mukr+gfj7lqRX/TFxYRk3gbwdggypdMZHo=;
        fh=AKHz8/sc3VQCjNsNMP7PeVUK6lZr3EWDR0vvbke7hVk=;
        b=HmoCGqvIPBQ9uvQMLFLmPTkROCRSPotk/fISWkEsHoiw5bmHOLpU0ajrY4qB96Peza
         MO3vc4l818oAoMY4okrfD7GF7HLEDTD7i+Qd3h3zVkYu1xhHLFdhyww34w3GFleP0Fkg
         MHxcHodD88QuaGfCGvKfdZ0LCl5mNhIccePkVTyEMgIltf7bJdi5Nmizcg5GEefLbeVo
         r4sNexXOddfP6UfSc2catxchv019nCLbDuyECFp7JE/Xuh6lr0MmfK1cGB5N6mZ3EdFz
         Us3BJwNvYvP8Nc6yvcxxCDMqE26b33e/7tjuNEgqjwlem+6cgDR3CMcW+Hfhq9QKAnVi
         xA7A==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391785; x=1796996585; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+I06T2y0Mukr+gfj7lqRX/TFxYRk3gbwdggypdMZHo=;
        b=hDgm4EtMJJ2GhlBsNiWOkZWDwMBi3tWD+l4zGnORjZOAUuInMgTp0JzY1mxb7Y92/J
         ZSPKJKWpo+gHDh/h++IZYGFqQjr0FICQ0Jaq0dHuaXaYXMus/fqJhZLLdyh9FecNDtpm
         KT0VPymxtmcqNUkcR3GTSXjj2pUVftWqVi6Mq8+3dTT4FN+L/91u3XuXdLtZl0lXxKyv
         lWsVzIMO/+QspD7lUzU4sm3pqmcNtJHAV0jeB0dhoJPooENld6toG0JH627zHJOJvyS4
         kFTK8ucEJP5bPT9fa7X+I8W5pg22WF2vKHOHIHxmz8opTBjq6wa3VFRyI7C4fP/k+Wzv
         67KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391785; x=1796996585;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b+I06T2y0Mukr+gfj7lqRX/TFxYRk3gbwdggypdMZHo=;
        b=E0j2mKQe127hm4quLmY8JtXjO22IKM52qAJ2xhVB8bb2emaA1ueCgH9sMIdiUn83Rs
         VtndpBnYiujl2xfA8DSK4Y5A0uZ9X/WDEqP0nglBGJzO/t6IfUaJZL1/iK69uIL0OrQ+
         7KT3G0t/rdehrmEQJeOVhCsM9GrWpqoYw06HZQzcziR7z4mgF3M4pgYpFCuwZOQD2PXa
         W37yFCrMzmzE6eVkYPr3e/s6LGadHM3FAEeoWOQjCBA+l02LmmnCsTzvOX6oQ2emZRIo
         2eb+t3jGFIM3+v9r0q3nnUKyIMSULFLmFKvB9EumhI29v4SNiFBwYmiOw8UWMqJFuBoq
         /QHA==
X-Gm-Message-State: AB4q+uH8nuGy05lT3WRbnyfFNxQ/F43tbZxTJgPzvsYZUp9E43i+EZe5
	Sra+l1JY9VfxqmnIXaJ74SkNLDFMyIU+pUsjauZzFIm9LVDczGR6JQ5gdAsJI992kADtrJFaaBm
	vlPqLZz6oI8rm1sxaFvdlw6/efuhSmmY=
X-Gm-Gg: AZFdTZdRGJz9km8GOprH40xLnHinphd6XqUFRheHczLoPMOYaistCWDJmOAo/gnFRRq
	VWlpaz94G1tp72H2cXArgZnG1PHiRwE41NQ6jAsjLT/R6AexLLyAsXEgooX2iFxpLbT64veFKy8
	EGxDBYOuLQyI/A2w4KUklnOOVVI8Iylya8DewUyMV56xhRkMbFGQgPHYbojKGuBHf/R/PV7vm3p
	tyF0HUyAR32+cl8BJxFuZV4Pjo4cCygCqfodOCtcnU/7lDTVFIEZVYhtylCL+xWW4K586ASX4Hy
	qu+cpp+hFH90ix6x26+ROI2jTk9UKO6rDtFH1l1WTmV2TycK/RRs7cB0PFAQgSaOQT81xY3/7GP
	v9+hrEe7ggApAL8SEyva3gvwReTmpmSX6Kk9l
X-Received: by 2002:a05:7301:4d02:b0:36c:a3ae:936e with SMTP id
 5a478bee46e88-38742cf7cfdmr4922562eec.5.1796391785215; Fri, 04 Dec 2026
 05:43:05 -0800 (PST)
MIME-Version: 1.0
References: <20261203053348.4024389-1-ragaprasanth@gmail.com>
 <20261203053348.4024389-2-ragaprasanth@gmail.com> <DNBZEBKREKF5.RCLVL1Q0GSCP@pbarker.dev>
In-Reply-To: <DNBZEBKREKF5.RCLVL1Q0GSCP@pbarker.dev>
From: Prasanth R <ragaprasanth@gmail.com>
Date: Fri, 4 Dec 2026 22:42:32 +0900
X-Gm-Features: Aa3M54rQKQSrxrOjUjK2kMsDSDpdCHdCY70MlAIRrIrKlFib6nRj3CUlU9ubEj4
Message-ID: <CAG7eodFFt7+Mu30wY-1dcTba8ot_2LhBk5JnLkScCO=wAjA1qQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] improve_kernel_cve_report: use the zstd tool if
 zstandard is missing
To: paul@pbarker.dev
Cc: openembedded-core@lists.openembedded.org, daniel.turull@ericsson.com
Content-Type: text/plain; charset="UTF-8"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:43:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251986

On Fri Dec 4, 2026 at 1:26 PM GMT, Paul Barker wrote:
> Should we always run zstd as an external command? That would give us one
> way of doing things that should always work.

Hi Paul,

Agreed. I will send v2, which always runs zstd as an external command.

Thanks,
Prasanth

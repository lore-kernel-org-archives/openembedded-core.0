Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.98948.1797337864667651896
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:31:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HI994Gch;
 spf=pass (domain: gmail.com, ip: 209.85.208.178, mailfrom: martin.jansa@gmail.com)
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so6818391fa.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 04:31:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797337862; cv=none;
        d=google.com; s=arc-20260327;
        b=LfhWGjRTMROjKNdnLAUQLh+2cUKxyF2lD6HrWCZA6XL2/V9uDOFQWj+cS+f+WEj1Wd
         Os0bYr4LmnT/6wZjmDRK/Ztin6d0u67qV7dGecX95/wGWpZnz01npTEvt8yD9OvLStu9
         bi+8u/FsoL5Xag7sPXGbqBFyppA7BMjyiamBZXZUFl0sfFwYtZ/WZtvd5kR4wjid1hLV
         JA2fNO5g3Iac+DhXc/xFUz1TIP8RzyRvd4aEs/sPCfK2E/PHLLXjAYMblFDgHaaV6wQo
         w3H8bo9iVegre+VOZ8eOqAGbTvVCrlOcr4AKhB+5IRShcHruPXTFZOfMHyrIaSb0v9Hy
         h5Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0XbPFjXuhPv0E2rF07/JiU8CqrqAJ3SJYy/ttqr9f88=;
        fh=yvhjv/ZsYQQtptxdOATyy9aJ1Vd64ymuNk4tKU+vkE0=;
        b=Kq7xVNsxYkMLpRVsQfsiEauuNy6X62tDp7uEiVvA3tWW8cTTbFLmuEnGb03QVee15n
         3JNOIW3zMultDnkFuLlwWqbtrh77zpDuHklgySiWPDyppjtY58YAfMttjQMfFPY4Q5ZN
         F7SOZ25nXjjdApV8LZxlZiRzJEeYM3u810/jrFM0VN0L9WqKy83TQWjXYUVyeS6BkjDm
         YqrR088ktu5ljF0KKjPff0zFyH31okq1dqAycstLSGfyhPrQ3fOGTTLKpkY24qH2loUy
         ITmq19lJUNMmtbOA0rnceCaSwNSV+G8PnjKhnF3EtoQwvj9xzc6m+9KYOUmZ6zT2Cht8
         6GTw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797337862; x=1797942662; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0XbPFjXuhPv0E2rF07/JiU8CqrqAJ3SJYy/ttqr9f88=;
        b=HI994GchlTH4kHlejRtAnPtjJ5E0vzA+oB411hb1f2bfQJpTlw9iKS7592opRluXLO
         +82BNRo/+cV9eCw4gWiuglzD9vpBKKWCSkzAIak6n2RCpFwyEBYNDbNnZBlKcCzDoXMf
         gFZx3NiX6/3M0rgput1CYsfAatHa1cRmsR643UkyK+/O33czzrw7GpnfGGBq3HF2kcEz
         mjXZ626uXW/0Mr6m2LWr+yroPqqP5tJaYB1H5FpeRtjiiJYGLdU3NbmvfSL8FzVHdttE
         9bTIFH4hbxJNDZO9Ch/uc2m4XkR4cCvfLVtuUko99IAWy7gXU2CA8uv5r8Q56JSz7xxE
         fVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337862; x=1797942662;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XbPFjXuhPv0E2rF07/JiU8CqrqAJ3SJYy/ttqr9f88=;
        b=dYBuoRXUNED5wCVpImmMS1INQEYIsEx1K/XUiHkOYywouTZ2N98NKndJoWDkB5Zs/K
         q3au47nSF66bUbb5ME+ZBnKURA2SWx8iPLIaC7a8FwIVBUYxyEy4kAtWeGYVR0COBBtI
         mPNX57lsPi+BJxaolAPEnUMKZhJDyUb2seGXdb/W4H14jN1QZ56hpKtCW+mpx0unj9KS
         eHwfrOoSHjRygj4gUmp5a0Ta23AzzFLQi5ktUcfzv+2rItu+Dl4KdgaK/u+hh/20R4Xq
         ZciTFn1BY5z2MRWTA1lwrqncJlRAuc0s4GvhpyPGQQQTYGsYYhq/sVJUwaDEMr9RlAC/
         CGcQ==
X-Forwarded-Encrypted: i=1; AL+hErHCREES9rI8XKuyLkFvXUp2cMgjnQWlpRcgosSWr9wbBSM40T9hHE8mrNzF8ePjpUoH8+yRH9eihLODqWEADhg3eQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGh2FQ/ZxSTAqp8x0qq3+8ywvGoR2/3irG389bqKt+/O12bfUUN
	+yC3ZAB+MxUjc0q8N3IUm0NZH2X2wwz/07uKTnRoeFDh6s3cSngeJWBj4pzcctVo6kOF1sinpno
	yipXy+MJxk/o7N7iw5+8Y4nZO30iLxQU=
X-Gm-Gg: AZFdTZe+jV+51NiNOZ5Iz8yBKtSv1SAek8qs1vLRIbpii8loVrmn0KlBQKokULV+qx4
	YqmVAaUImYPBpxT3K9370u7cj7GF4OEr0VrrknPACPr6Nov7D9YJAH4DUJqcabiKmBFl3cpO6ON
	KwmItHocNfnIyksGP9rI1GLXSGwwFcm9t6vbw8yrNlTcqtpzOjFf1lGMUH488Vm+AX7qM1/dO4Y
	kCluaWKFKrng6mIkrRMixWnQasoVaJ4+MdkWw+GOzkQWegv3HJe0McZetf8A7XBBym1wDJHQhcj
	U+jd/7iJVy482eu+N06spLMg+GPyyrZmdGcS/54afIB3anfpbFBfoGmsrmIS8ag+taIYUnH6G7I
	ISEmhBxryfl+HWn+SPulIU74+83tMXMDO9QylSct77qhWFwH1p4DNDkkxikBz/Y71iNuxHmS1Wq
	jSwVBHE2X2uiOZqMDTIaHLiAqueFTTaybf4ey/nxw=
X-Received: by 2002:a05:6512:110f:b0:5c3:994a:404f with SMTP id
 2adb3069b0e04-5c53f06412emr789890e87.46.1797337862285; Tue, 15 Dec 2026
 04:31:02 -0800 (PST)
MIME-Version: 1.0
References: <18F1420D6258DCE6.537320@lists.openembedded.org>
 <7fb2ec22cb5839f0ec82f8ba811537924f9890f3.camel@linuxfoundation.org> <1F82DDD2-1D01-490F-9183-923242D8C6A6@arm.com>
In-Reply-To: <1F82DDD2-1D01-490F-9183-923242D8C6A6@arm.com>
From: Martin Jansa <martin.jansa@gmail.com>
Date: Tue, 15 Dec 2026 13:30:48 +0100
X-Gm-Features: Aa3M54qst7ZaK8Z7FyD4_8wSRQIihAGajHPAEvJ3qz6MWYVHJFw1DqkhBJJRQKw
Message-ID: <CA+chaQfgMVL9j+1bvzA9fhHdBRMYtz06BWFA4FYKtXEwN4prnA@mail.gmail.com>
Subject: Re: [Openembedded-architecture] [bitbake-devel] Boolean values
 changes merged
To: ross.burton@arm.com
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>, 
	bitbake-devel <bitbake-devel@lists.openembedded.org>, 
	openembedded-core <openembedded-core@lists.openembedded.org>, 
	openembedded-architecture <openembedded-architecture@lists.openembedded.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:31:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252886

On Tue, Dec 15, 2026 at 1:24=E2=80=AFPM Ross Burton via bitbake-devel
<ross.burton=3Darm.com@lists.openembedded.org> wrote:
>
> On 15 Dec 2026, at 12:16, Richard Purdie via openembedded-architecture <r=
ichard.purdie=3Dlinuxfoundation.org@lists.openembedded.org> wrote:
> >
> > CCACHE_DISABLE, CLEANBROKEN, DEBUG_BUILD
> > INHIBIT_DEFAULT_DEPS, INHIBIT_PACKAGE_DEBUG_SPLIT,
> > INHIBIT_SYSROOT_STRIP
> > SSTATE_SKIP_CREATION, SSTATE_VERIFY_SIG
> > LICENSE_CREATE_PACKAGE, NPM_INSTALL_DEV, SBOM_CVE_CHECK_SHOW_WARNINGS
> > UPSTREAM_CHECK_COMMITS, UPSTREAM_VERSION_UNKNOWN
>
> Sadly, UPSTREAM_CHECK_COMMITS and UPSTREAM_VERSION_UNKNOWN are not in fac=
t changed in master, unless you have local changes.

Yes and interesting that INHIBIT_PACKAGE_DEBUG_SPLIT is in the list
above, but INHIBIT_PACKAGE_STRIP isn't, neither is currently migrated
in master branch. Maybe you're planing to migrate both later?

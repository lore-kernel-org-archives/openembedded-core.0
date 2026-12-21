Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49263.1797857287986035633
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 04:48:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=DY/VNxUk;
 spf=pass (domain: smile.fr, ip: 209.85.221.45, mailfrom: fabien.thomas@smile.fr)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so628736f8f.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 04:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797857286; x=1798462086; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xXBjdTfoHIEquxqdzpLT7tD952jp+qbuZGlZqdpc6ss=;
        b=DY/VNxUkPZmDK5vwycmhk/mrjoBB8/qmYTVtfUq8fFaxYK86EPNeY1pIEIgVcHB0/t
         bVUsZ7I1aEzbakCvJDgMjz/TjXpUkgfLGgWbeq7qcv8hWZtlTZAYQT5u64fU/KBAi7AB
         AsfnvskP9ccsEqflPIz2eGKnuTGCNe7xx9a2zkJCGyqhgPkrCFPX/OLJmu2K2Dj5z3Qc
         i3xi/v7kshjL+ejpkn7zdIklC3JsKuZKSQtBCpBcxciulLtpSgs5ZCtItiCd/Pfxfq2P
         ofKttTV+Jj9ecS3dHkf3NDk08lUqI7DbHK7FAstfz0gk2Lyq6BR2kTi2RY2U+82rbO9r
         B56g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857286; x=1798462086;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xXBjdTfoHIEquxqdzpLT7tD952jp+qbuZGlZqdpc6ss=;
        b=jvuzmANTBYNNZw0qbbFiciwWfkvIVxphcvkIovNvKA2VGosa7Jx3JCe8MrU24lGitV
         WFo09uDU/9B9Qbtv6vrj1O2MUgrOUispmL6xM03GM7r5Q617rrHR5w/QCkqT9Myf/Le0
         COofWfQD9dCTn6to/nZYPLft5+c+ho3m4ljWMS8+b/TMngP0wlieXZ0D32mvV3JBXzzR
         uovxdKPWIxTN8PkqcNEnFYnN+QgqVg2XCattwOML1NH6YAbXXoDtKHycvANJ8YJ+0A71
         UaFPbGeJ4wP0uxmLCmzQMSBsxpfcOxh9hrlGQW9Chn6uPLlpWuECR5jZkhabNKOVE3vr
         11Ew==
X-Forwarded-Encrypted: i=1; AL+hErG4OXKGz0VVsHh8R02urmg9mD7i39KIfmNa+c8MGL+9/U3YIMuN9X9uwi1blAGy1g2Dq4d47Cfn92vlMqzsleuvOw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFim+EVpdnk+p10essPjE9SK+tW0qL9ki/udTyAoqVdV3WdjY6s
	sfx4HE+8Uwp2nB+Ak1nUJK/RmxgeiTII5dltJ7Opox1my/2j2c9+0cPOz2TFrFcjHFTZW9bFC/k
	EH1g956Q=
X-Gm-Gg: AZFdTZd9EWTyM3HNyYXwB8pytH9ZRRKIFe6v+5E3iPkKGtgsFKzHIvbJFerMkSoYok2
	st4QklJpjCAhJXjK/n0+IbrICt6BSJOxl82KiVSh8ehZWHrms/dBKPrmS8tWjCP80baEOzkHXr3
	P28GvVEEaFEaaDtTHBtOLXLf5/f0UiJC3VasNWDJ0skmetbk6HTAR7yxGILW8uiazg5JCewZ/w5
	OFBorBT9rSOAGiXfly9au2bB/UnnBeylnUx9NDf1326Lppjh4h4UzhS9BN5TUsQvyW4om6gCiMS
	G4VYJ7+CiLBHqF2ez9NG7OyVX9Q/WTSFeTthVZifGG6+4iCiOXlvSiFT9pEQ0aW6lbVye0SrrtL
	mFSof+XeJKnqn+tmP/aV+vtAAIsGK7YPFCMlk4Y7Fvq1v/h4T80QSP5uJvuVyffSOWkOb465PoC
	9aK8Z8OHPTyguRyU88eD2ALhWqSfnvxdE+U0gXiV2U8iG9VEXhyCNC+mbeEcCV7hrnfjj9V7bHX
	cIlzlViF9EgOB+qTJrL5c9zZCvkBRKsbWjm3dqi7c5onKlZba5YT0nrX61Y2PG4mdwUWnPPY+A5
	AeVMZMCT7o92gd1e181YifS6poP5Xz7cn9Exs45cNSAZ74CjrHeai+8eeIBsNDjjWzqghfNUK8z
	7clKARr480tCuWNoz/anhDijtiReDGYT4o2nuDhmM+CoA4q2u9Zn4TIqaTx3cXQ72cvERpA==
X-Received: by 2002:a05:6000:22ca:b0:4ed:5611:6f99 with SMTP id ffacd0b85a97d-4eef68e7adamr10578431f8f.19.1797857286134;
        Mon, 21 Dec 2026 04:48:06 -0800 (PST)
Return-Path: <fabien.thomas@smile.fr>
Received: from localhost ([2a01:e0a:8cc:5b00:2270:efa7:7aaf:bcdc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm13284449f8f.24.2026.12.21.04.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:48:05 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 13:48:04 +0100
Message-Id: <DNQF7UHVA12S.2LXQZ38FLP22C@smile.fr>
Subject: Re: [OE-core] [scarthgap][PATCHv2] curl: fix for CVE-2026-8458
From: "Fabien Thomas" <fabien.thomas@smile.fr>
To: <hprajapati@mvista.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.1
References: <20261203111245.26313-1-hprajapati@mvista.com>
In-Reply-To: <20261203111245.26313-1-hprajapati@mvista.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 12:48:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253459

On Thu Dec 3, 2026 at 12:12 PM CET, Hitendra Prajapati via openembedded-cor=
e wrote:
> Pick the patch from [1], also referenced in the Redhat report [3] and
> Redhat fix for curl-7.76.1-44.el9_9.1.src.rpm shown in [4].
>
> [1] https://github.com/curl/curl/commit/5e99b73cf441d9c369768b9cd48b5389b=
9a2503d
> [2] https://security-tracker.debian.org/tracker/CVE-2026-8458
> [3] https://access.redhat.com/security/cve/cve-2026-8458
> [4] https://access.redhat.com/errata/RHSA-2026:100686
>
> Remove CVE_STATUS for this CVE.
>
> Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
> ---
>  .../curl/curl/CVE-2026-8458.patch             | 118 ++++++++++++++++++
>  meta/recipes-support/curl/curl_8.7.1.bb       |   2 +-
>  2 files changed, 119 insertions(+), 1 deletion(-)
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8458.patch

Hi Hitendra,

Thank you for taking into account Peter=E2=80=99s comment on v1 [1]: the
CVE_STATUS is now removed.

However, if this CVE gets fixed in scarthgap, it must be fixed in wrynose
too. (Currently CVE-2026-8458 is only ignired in wrynose)

Also, after a quick look, the patch seems very different from the upstream
one. To be acceptable as is, we will probably needs explanations of the
backport changes.

Regards,
--=20
Fabien Thomas
Smile

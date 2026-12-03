Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9504.1796284963447880072
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 00:02:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=AbTcdWqV;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so144999335e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 00:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796284962; x=1796889762; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYAFPOLNp6STgO9ckZxxQtNiv0Wk0j1zo+ByUl9emrA=;
        b=AbTcdWqV8opsKOzPHZy4PLuLQLAW4mt2g0rSuuXo3yGWcsyIHFMXoOOWd1QBaG6+ix
         3yEXvjQFEYXsxF1MfsS24sOpkvxICLVXOreArrkbhgqO35V2oz0xRn+nEdGEkv7qCg40
         TFng1Iz5PZIlyQiMvaSNxE13HUKyipB9hPjMmoBsuboutyAmxsH67BDxlP4JBLsmOaru
         LR6NyyHYI94ps2a+d3NkQQc8TXpxRubOHn7Rs5H9TeBnCP+kd+V3L27EZjfGkp4J1MGg
         1jEOgz1gLuCAIPtFQ1INHVLLC9Fvlff+gcdpvWqPW7Zg+CTSX/p+BrYuh+QRP6qH3qpc
         +OAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284962; x=1796889762;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aYAFPOLNp6STgO9ckZxxQtNiv0Wk0j1zo+ByUl9emrA=;
        b=LDP2xZ9kLf5EQYXHcxod6WX48Rxx7xX2CfmN95+OBN0myFAM6g66T6VP8hWHkZQbxL
         xrHMBzOfcWzP9q6lK1kEj3bBJpTHCe1LP5hSm6GQRzEUjM97Hf0/MiHapzj2ob+PmHre
         FwEvJPiljaD0h+1bL4m5/GAz6xL/bcFyWuYEQu1xzAK6rKPPKZTZbfu9Q2rGBifnbwwZ
         TlHdZZCnInTTig3QAldNfSkIX9K2nVTP5bik8CmQL1nttJsXvDsURdyQxr138YQUJQq2
         rOPeVTv/wRF+qEyFUGUV3c0Qw3pWwaCbxObvy8R9KNVzWUuV7+x3dEwm3HxAqI8NVr+3
         i1fg==
X-Forwarded-Encrypted: i=1; AL+hErHgz57emsE9Vqs5zIeW0vZRLXanZGgXClUZJiJLbWneaStmQd9NCkxp3NXS3mpF93CLxE2hhKfne9THqAY48qQqjw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/7A3wtd8V2LLy3Y0QEe8ik6ydPLXYYaCRbsdA7Z7f84vbIJjPo
	TL8f6AmIy5ZzojrIS/bibH1sC5st/IHDEXiP6Kevb62Eyo0XPaUj/Y3Aim736tMNrlyRfcoMHRr
	bXMqezoU=
X-Gm-Gg: AZFdTZdOr1tHyfrsk0Y0AR/N/JlToph6WL0vLQg5xc+1T+Kt64IXbfbWLQoomI9ozWb
	vjThoMpMEtMouWEVwkZ3XeTS0ZnIpTErP7tQw3QqA1ovD4noscdDLNwMAPBnnhTK8BzcjmVyjgG
	ukVlU8S/2K/vjZg2PY8hXqNB9yKoHoirx94r9XayCfiunhpYP32v2wtdplAS0s5OMn4iRkgpJvT
	Icf6T5FUNbR3bdBVfOaqBp/84HvKYbWdlpdlGYKnBFPFeVoNhRSJCxoEdCGlYOSmWCgL3GZ0bEp
	f65lsD22g3F5p8BiLqCXtjp7IVP+wFsMJKXMPxfBpBgsNqtILMwBvvoeJsgo7HuNENgoaDZe7ul
	usmRywFOP3Y+/o4qudVpTY1r67NfequwNC7eCv6SnYuAzx9daNjKFpRJXfByIvWvEa5JP8Qz2s1
	R0DFOWoMEIhSNkOcv/97IuYJ+e9UdcD88yqiy7cqjSD+xY5sfdMCB9TnzvSi0pfcqzLIoLXdPO/
	MMz8EgFIKbzlfkzC/+5JGPVmVtq14etf2H4elWgikGDlrAlFPItShPHgXwpJJ14vs5AiW1xaZb3
	31Qcmxr2bxaf2YcHYmav/hT2kM4mn6PwU5yO139tW+oRpS9wcA0fRNZDTXsOJmYSP/OXlHjmFuO
	36SZZLRr0jPOeMxXZ
X-Received: by 2002:a05:600c:4e16:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bb88810991mr881475255e9.21.1796284961459;
        Thu, 03 Dec 2026 00:02:41 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa004de508e059134e98.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:4de5:8e0:5913:4e98])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm58008765e9.14.2026.12.03.00.02.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:02:41 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 09:02:40 +0100
Message-Id: <DNAXVIY0HXAF.3N9T66Q9T05E9@smile.fr>
Subject: Re: [OE-core] [blacksail][PATCH 0/8] libconvert-asn1-perl: fix 8
 CVEs.
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <OmkarAbaji.Patil@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261201053031.3542039-1-OmkarAbaji.Patil@windriver.com>
In-Reply-To: <20261201053031.3542039-1-OmkarAbaji.Patil@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 08:02:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251878

On Tue Dec 1, 2026 at 6:30 AM CET, Omkar Patil via openembedded-core wrote:
> This series backports the upstream fixes for 8 CVEs in Convert::ASN1
> to the 0.34 recipe on blacksail:
>
> CVE-2026-126540  cap INTEGER/ENUMERATED decode size
> CVE-2026-126568  fix asn_recv OOM on truncated header or huge length
> CVE-2026-126576  bounds-check REAL exponent length
> CVE-2026-126682  cap INTEGER/ENUMERATED encode size
> CVE-2026-126819  fix zero-length BIT STRING reading past end of buffer
> CVE-2026-126956  add configurable decode depth limit
> CVE-2026-131868  prevent huge allocations in asn_read and asn_get
> CVE-2026-131877  limit OBJECT IDENTIFIER arc size
>
> Why backport instead of upgrading to 0.37:
>
> The fixes are released upstream only in 0.37. The 0.35-0.37 releases
> also contain changes that are not suitable for a stable branch:
>   -The fixes are released upstream only in 0.37. The 0.35/0.36
>    releases change the year interpretation when decoding UTCTime and
>    GeneralizedTime (upstream commit 1d6fb48), so some dates decode to a
>    different year than with 0.34. That change is not suitable for a
>    stable branch and is not included in this series.
>   -Note that the fixes for CVE-2026-126540, CVE-2026-126682,
>    CVE-2026-126956 and CVE-2026-131877 add new default limits
>    (max_int_len, max_depth, max_oid_arc_len), which the 0.37 ChangeLog
>    lists under "Incompatible Changes". They are part of the fixes and
>    are included; each limit can be changed with configure(), and 0
>    disables it.
>
> NOTE:
>  CVE-2026-126682.patch has its context refreshed against the CPAN
>  tarball, which has a $Convert::ASN1::VERSION line that is not in
>  the git tag. Only context and line numbers changed; the code changes
>  the same as upstream.
>
> Testing:
>   - bitbake libconvert-asn1-perl builds with no patch-fuzz errors.
>   - ptest passes on qemux86-64.

Hello,

On autobuilder, this series does break ptests:
For exemple, on qemux86-64: https://autobuilder.yoctoproject.org/valkyrie/#=
/builders/73/builds/5068
Logs:
https://valkyrie.yocto.io/pub/non-release/20261202-132/testresults/qemux86-=
64-ptest/core-image-ptest-libconvert-asn1-perl/log.do_testimage.4028254.202=
61203004955
| Can't locate lib.pm in @INC (you may need to install the lib module) (@IN=
C entries checked: . /usr/lib/perl5/site_perl/5.44.0/x86_64-linux /usr/lib/=
perl5/site_perl/5.44.0 /usr/lib/perl5/vendor_perl/5.44.0/x86_64-linux /usr/=
lib/perl5/vendor_perl/5.44.0 /usr/lib/perl5/5.44.0/x86_64-linux /usr/lib/pe=
rl5/5.44.0) at t/25dec_bitstring_zero_len.t line 6.
| BEGIN failed--compilation aborted at t/25dec_bitstring_zero_len.t line 6.
| FAIL: t/25dec_bitstring_zero_len
| --
| BEGIN failed--compilation aborted at t/28oid_arc_limit.t line 7.
| FAIL: t/28oid_arc_limit
| BEGIN failed--compilation aborted at t/23dec_real.t line 6.
| FAIL: t/23dec_real
| --
| BEGIN failed--compilation aborted at t/20integer_max_len.t line 6.
| FAIL: t/20integer_max_len
| --
| BEGIN failed--compilation aborted at t/26dec_depth_limit.t line 6.
| FAIL: t/26dec_depth_limit
| BEGIN failed--compilation aborted at t/24enc_integer_validate.t line 6.
| FAIL: t/24enc_integer_validate
| --
| BEGIN failed--compilation aborted at t/27asn_read_length.t line 7.
| FAIL: t/27asn_read_length
| --
| BEGIN failed--compilation aborted at t/25dec_bitstring_zero_len.t line 6.
| FAIL: t/25dec_bitstring_zero_len
| --
| BEGIN failed--compilation aborted at t/28oid_arc_limit.t line 7.
| FAIL: t/28oid_arc_limit
| BEGIN failed--compilation aborted at t/23dec_real.t line 6.
| FAIL: t/23dec_real
| --
| BEGIN failed--compilation aborted at t/20integer_max_len.t line 6.
| FAIL: t/20integer_max_len
| --
| BEGIN failed--compilation aborted at t/26dec_depth_limit.t line 6.
| FAIL: t/26dec_depth_limit
| BEGIN failed--compilation aborted at t/24enc_integer_validate.t line 6.
| FAIL: t/24enc_integer_validate
| --
| BEGIN failed--compilation aborted at t/27asn_read_length.t line 7.
| FAIL: t/27asn_read_length

Can you look into this?

>
> Omkar Patil (8):
>   libconvert-asn1-perl: fix CVE-2026-126540
>   libconvert-asn1-perl: fix CVE-2026-126568
>   libconvert-asn1-perl: fix CVE-2026-126576
>   libconvert-asn1-perl: fix CVE-2026-126682
>   libconvert-asn1-perl: fix CVE-2026-126819
>   libconvert-asn1-perl: fix CVE-2026-126956
>   libconvert-asn1-perl: fix CVE-2026-131868
>   libconvert-asn1-perl: fix CVE-2026-131877
>
>  .../CVE-2026-126540.patch                     | 147 ++++++++++++
>  .../CVE-2026-126568.patch                     |  88 +++++++
>  .../CVE-2026-126576.patch                     | 125 ++++++++++
>  .../CVE-2026-126682.patch                     | 204 +++++++++++++++++
>  .../CVE-2026-126819.patch                     |  90 ++++++++
>  .../CVE-2026-126956.patch                     | 182 +++++++++++++++
>  .../CVE-2026-131868.patch                     | 190 +++++++++++++++
>  .../CVE-2026-131877.patch                     | 216 ++++++++++++++++++
>  .../perl/libconvert-asn1-perl_0.34.bb         |  11 +-
>  9 files changed, 1252 insertions(+), 1 deletion(-)
>  create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2=
026-126540.patch
>  create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2=
026-126568.patch
>  create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2=
026-126576.patch
>  create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2=
026-126682.patch
>  create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2=
026-126819.patch
>  create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2=
026-126956.patch
>  create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2=
026-131868.patch
>  create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2=
026-131877.patch

Thanks!
--=20
Yoann Congal
Smile ECS


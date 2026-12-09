Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.788.1796835173600337769
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 08:52:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=iXS5LI1o;
 spf=pass (domain: smile.fr, ip: 209.85.221.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so859292f8f.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 08:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796835172; x=1797439972; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ur4a+3YkMeYy7GUKXKdAqjQG/tmkD/vKmhah1rGiT9k=;
        b=iXS5LI1oqjMUKEgf1UN2NvQW8e/upgy6drPUict3jmi4ie2PqcYS8v3I9327R+DH9M
         MkkrULW//Q6a9WEUjDqzqrkWdVLzN9Ww6FPHj4F4I5S3mMHDv9mXIWaxmOZqG5zTuUZA
         NFT00AarLOGD7ic/mlNxOG3GGfXYtjNsxJETqaXfFsOwYYR7pMHjznqnOWE5UNVTGkUL
         erqzcKWl+dNGjF5m1QB5++fJCwJy49IKWZCWcCMBAlpqEtTsqCpNhekM/nwXzE8nL5D6
         UEWY6/XX20CwxlDC2K6Iz7MakgS/VBMgpoDPgmi5FVzabbjc4RmZyX5uLSq8rnS7/qqn
         hCQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835172; x=1797439972;
        h=in-reply-to:references:from:subject:to:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ur4a+3YkMeYy7GUKXKdAqjQG/tmkD/vKmhah1rGiT9k=;
        b=H6qfjThk8//6Uv9ot+Qcz0MrAKjPO0gXII1sVD0UPF+LMaynvPkiOhshFvn/W4qgeO
         YzwIE5JOllVlYqcoKPr3XLfwvJJJ5n3pq1WeElKiHL8GWCw0ym53eRLoVVTIWtSOGj4B
         wkaRT8ZvqjzYOa53Q6XuNiYfPKYCpjiv0GM3qWcBEUWLmKUuo7SGiXtaKtQK7s4eoQnz
         cSMDZX9I4tkj+y46Ax9JbSwpQUVzOUMCbpQq85uaobTqgni/dhYhRRaFHF2WV70jLJUr
         Frqn4tOniNf6kCBclZ7CMirzXhCdsKvyS1vLFyPVXUmL43FBpVIawRTNYiiKZv3HhyhX
         rKGw==
X-Forwarded-Encrypted: i=1; AL+hErG6/Swott31CbEID+i5nXFO4K7MoNiDLr/WbzCV61KYYR2ZJIjeKHHh3KTM58nCrwrLYKe5iITt852ciHrHmwhvPQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFhq/U/ezeKqR8t6rKetmMwlmVPOKZGoQt1dCEM7P1jrmyd62Ej
	hQsQRUha6zAVIrF8L4pQx4JbYcA5tYSP43Hfab2QX1+EbIWM5xo8zTehw4CHApuUu+8=
X-Gm-Gg: AZFdTZcivJGRxhPWLwBx4hMHFpZp2P9cljOG8GajXXmo1EtBhwb5rHNrYjK7FFEP+XR
	u7RbSMkHr/gk5ZtNcOet5hE80nVA/e3QmKDULuQy2JDTJufhqbgfLgBXNq69A/1khjLUT+xjLLm
	XhoCcLfUP0uehsst1RzYWOU/FKUEz9FTd5VUGsHdqOOHAfUULp7FjZXvlb8/CXu4XvjOpWwlJkA
	5rayz37NQxnWOy/X0o98bA2nqzmkdPelqHk9Atd0C6hGw9x++CcJFdBzwh1NHiTGNNknUp71hR6
	IE6giFvSAG3InkKvZn93HaI5uFkVd+6NHcaU/mTNNNCtxQhLqP8i7RZgfCwJF3wr6dxuhJHla0Z
	pphxRjoP6mluOqJKVC45WyMMqUV9QEHyiTrmE/z2dXx8iq2cMGShBXELTqm8MoiOvP+p5slubTU
	JkImKeTnCcMbGJX6vrk+A28P3lyxuunoDBL+qHBH5RCgnZh9OS38mIY30I82OaaunyNSr2he2kb
	oujhQDE2VDCPF5OzxmQaUkMij8DWyqqyrpAFjxlfEv47erIR0nPqozqSmi0MIrbDMyF8vhVONMP
	LcVnd2TfZdg8H/E7/kX9FJ6wiaS/Zzbm3PFL4cJKw54MfR0KQw0gnKIq+ZXjfvVh8aTg6KEQq7X
	tPRby3vXQIu0OBg==
X-Received: by 2002:a05:6000:288f:b0:4a5:ebcc:2260 with SMTP id ffacd0b85a97d-4e0496ecf48mr6419544f8f.29.1796835171953;
        Wed, 09 Dec 2026 08:52:51 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a02-8440-b507-4b4b-373a-d9dc-7fd6-059c.rev.sfr.net. [2a02:8440:b507:4b4b:373a:d9dc:7fd6:59c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028a4800csm8030714f8f.31.2026.12.09.08.52.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:52:51 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 17:52:50 +0100
Message-Id: <DNGCWPUV8OIA.23ZCTDUDBZADY@smile.fr>
Cc: <Sundeep.Kokkonda@windriver.com>
To: "Harish Sadineni" <Harish.Sadineni@windriver.com>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [blacksail][PATCH 1/4] toolchain-scripts: drop unused
 OECORE_TARGET_SYSROOT environment-setup.d sourcing
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261116083604.1926029-1-Harish.Sadineni@windriver.com>
 <DNEPC4R8UB22.24CGKM7XNPFFT@smile.fr>
 <c434058b-7b33-4465-bcce-42f61f049fed@windriver.com>
In-Reply-To: <c434058b-7b33-4465-bcce-42f61f049fed@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 16:52:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252394

On Wed Dec 9, 2026 at 1:04 PM CET, Harish Sadineni wrote:
>
> On 07-12-2026 11:41 pm, Yoann Congal wrote:
>> CAUTION: This email comes from a non Wind River email account!
>> Do not click links or open attachments unless you recognize the sender a=
nd know the content is safe.
>>
>> On Mon Nov 16, 2026 at 9:36 AM CET, Harish via openembedded-core Sadinen=
i wrote:
>>> From: Harish Sadineni <Harish.Sadineni@windriver.com>
>>>
>>> Fixes [YOCTO #15061]
>>>
>>> The generated SDK/tree environment scripts source *.sh fragments from
>>> $OECORE_TARGET_SYSROOT/environment-setup.d. This target-sysroot handlin=
g
>>> was added in 2d9466734f0c ("toolchain-scripts: Add mechanism to add
>>> environment setup scripts") back in 2014, but nothing in oe-core (or th=
e
>>> other core layers) has ever installed a fragment into the target
>>> sysroot's environment-setup.d. Every environment-setup.d producer
>>> (openssl, rpm, git, curl, file, babeltrace2, python3-requests, cmake,
>>> rust, cargo, rust-cross-canadian, ...) installs into the native sysroot
>>> (SDKPATHNATIVE / native base_prefix), i.e. everything is nativesdk base=
d.
>>>
>>> The target-sysroot loop is therefore dead code that only adds confusion
>>> about where environment fragments are expected to live. Remove it.
>>>
>>> Suggested-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>>> Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
>>> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com=
>
>>> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>>> (cherry picked from commit eff3abdbd84993d2fb100a52159835e98e176f59)
>>> ---
>>>   meta/classes-recipe/toolchain-scripts.bbclass | 5 -----
>>>   1 file changed, 5 deletions(-)
>>>
>>> diff --git a/meta/classes-recipe/toolchain-scripts.bbclass b/meta/class=
es-recipe/toolchain-scripts.bbclass
>>> index e971b9a270..8bfcde55b5 100644
>>> --- a/meta/classes-recipe/toolchain-scripts.bbclass
>>> +++ b/meta/classes-recipe/toolchain-scripts.bbclass
>>> @@ -164,11 +164,6 @@ toolchain_shared_env_script () {
>>>       cat >> $script <<EOF
>>>
>>>   # Append environment subscripts
>>> -if [ -d "\$OECORE_TARGET_SYSROOT/environment-setup.d" ]; then
>>> -    for envfile in \$OECORE_TARGET_SYSROOT/environment-setup.d/*.sh; d=
o
>>> -         . \$envfile
>>> -    done
>>> -fi
>>>   if [ -d "\$OECORE_NATIVE_SYSROOT/environment-setup.d" ]; then
>>>       for envfile in \$OECORE_NATIVE_SYSROOT/environment-setup.d/*.sh; =
do
>>>            . \$envfile
>> Hello,
>>
>> Are you sure that no downstream user can use this feature to configure
>> their SDK?
> Hi Yoann,
>
> AFAIK In the layers I have checked, none of them use this feature to=20
> generate .sh files in environment-setup.d in the target sysroot.

That approach (while a good idea) can't exclude a unpublished/private
layer using this feature. FYI, we generaly can't know what feature is
used or not and we have to support every (under reason) usecases.

>> Also, removal of unused feature is a cleanup that is prohibited by
>> stable policy. From your commit message, it looks like this removal does
>> not fix any problem/bug.
>>
>> Is this needed for the remainder of the series? Depending on what you
>> think about the above 2 issues, you might resend this without this 1/4.
> Understood. This patch is not required by the rest of the series, so I=20
> will drop 1/4 and send a v2 for blacksail and wrynose.

I took the v3 into my review branch, after a build, I'll send the review
series.

Thanks!
--=20
Yoann Congal
Smile ECS


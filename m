Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62141.1797897354146641127
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 15:55:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Z2aGvfaw;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so95661f8f.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 15:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797897352; x=1798502152; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RQ2W5C6lcX0zKs2Ypo3znUcumLqs4DhL5dYl6j6mYdk=;
        b=Z2aGvfawK2YuRwCXOrRJf6eLxum16PLoLw7Tz0D0DCD/kqRsUI81DdNr/VQmuYIakl
         NK9D+XkHEEAmaQWI2VRhJ3h+N+iRKErQBofWGUmmIz9yXv4Up7bmCt1LOyo0FV4VUH8T
         2K79wV5A9n3Rg6RDgLIBbQxQsghukdnIiR+PI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897352; x=1798502152;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQ2W5C6lcX0zKs2Ypo3znUcumLqs4DhL5dYl6j6mYdk=;
        b=Oz+KQSspOOGmjuUHOaQnCILr8z7wItPmAGzUyPouI6PWYZwRncQGnJapPU7O1yMHo3
         TPezRcClhC/CoD2KEMVYEc7ppiku/B4zi9eVWN1RZMVCQcu4y5Xek0c4Yt8mHyTI8xnl
         96A7SXsYJWz+7WFZzME3ghTbOJL3BzyCZv2P3DcT4TUiJ39aXFRaquIn8qIk+7tlkt5e
         tsN+3Irw34fNZ6BRXwuyoEol7DkuuJL5A0RoJQL6LODGILK7TO6YtVfRZsgy6YwcL3Ub
         LNoEPgTVvlgbwITa908pNJAMNNs1SAIQD44bJi17dAfn+KNnu2AUVlIhj2jFOybZgep7
         5d8g==
X-Forwarded-Encrypted: i=1; AL+hErH82VfiOmx3ENqfkMAH4bpNyewk46tj16sG2Cu8F5FkvPC53+yvkOZIkOr1dI4zjNc2ZAxHfii5zOUwyrLvmakwGA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFp5KqP/ONPcQnmhZNGUJ5su6CHfT13oMU67RhZOJoORVTA0xox
	7zLHsZ2Ihxquz9uDMMpKjzUxUHpMdgMgw4MLoZGSX9CGqtbkKfWnFsVszE37DEnSrZA=
X-Gm-Gg: AZFdTZdAu6P8Xsd4I5ZKkeh3SORVlKgqrd7B9TL1kJPmcGefX4EA3UAdy/rWYkkVkws
	L+barMthUmkmb8m3yixQy4fCAooo7OzU5V9i1M28sZ5TunI8l0l2v9BcL/UeRjJ8dZ2C56fH/a0
	mDumrlzi5kcyaGIETT4Lf8WyONfe6hrkDX+z5z662iL40kwjGFLItnschMOHs1TnhtSvaP6GQ4U
	jGBxU6LIJp6ph5Zmuos+tftyiGtkClGg3VV7tK6AP2Z8wVzW2UMxIA9sgE8C9+94xyNtwgqnB17
	A22bN9W5X4aJFMRKbFYyRSn820fY1nFJHzhX0KW6r7nNsG+5Ln8Ksg4EenvOQ/lu/+eSlr28zo1
	IlcMamdGrIyzCpIl7+ITdkVkVzhfGMpv8QbcYfiF/p/IlqXi/BpKmKTTaxwVJ1fNxWUYmehLFsj
	xCs9wLlune9SD5H36ZPXC1Vd76WWPMqTl8V1uddPcgwNgrjbnjaZ6XMm0fkTODYpWEHaoaodNoK
	V7Wn1qK/RnYyHCN7h0G8drzOXDFje8pmUO703IYpk3CDFhx/sXMPJASWl4yDL3s7WDM1f7FTWMD
	xu0F+KUpA9nBDwFOEcU4Lc66Dx8x2hfXkWgyaP+OqxfbSRdUK2HCNAmlIaZfAX6ks5Ea3gzVjhm
	kXbqhVNY1a2MDqsf85bxvXWMgUoYIACvNVe3y
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr6465435e9.19.1797897352383;
        Mon, 21 Dec 2026 15:55:52 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:e998:9cbc:2ae:3948? ([2001:8b0:aba:5f3c:e998:9cbc:2ae:3948])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm4025167f8f.34.2026.12.21.15.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:55:50 -0800 (PST)
Message-ID: <50da60b1804b0e35817dcbdf962b13b3520806f9.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH RESEND] kernel-yocto: report scc and
 merge_config.sh failures in do_kernel_configme
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bruce.ashfield@gmail.com, openembedded-core@lists.openembedded.org
Date: Mon, 21 Dec 2026 23:55:48 +0000
In-Reply-To: <20261221225259.3863573-1-bruce.ashfield@gmail.com>
References: <20261221225259.3863573-1-bruce.ashfield@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 23:56:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253504

On Mon, 2026-12-21 at 17:52 -0500, Bruce Ashfield via openembedded-core wro=
te:
> From: Bruce Ashfield <bruce.ashfield@gmail.com>
>=20
> do_kernel_configme checks the exit status of scc --configs and
> merge_config.sh with a separate "if [ $? -ne 0 ]". It runs after
> do_kernel_metadata, which turns errexit back on before it returns
> (83a6f28d2e "kernel-yocto.bbclass: Reset to exiting on non-zero return
> code at end of task"), so a failing command ends the task right there
> and the checks after it are never reached.
>=20
> As a result, "Could not find configuration queue" and "Could not
> generate a .config" are never printed, and with KCONF_AUDIT_LEVEL > 1
> the merge_config.sh log (which holds merge_config.sh's output and
> errors) is never shown. The task just fails with bitbake's generic
> error for the command.
>=20
> Test the commands directly in the if conditions so the error messages
> are reached again. Drop the bberror "${configs}": configs only holds
> scc's stdout, and scc reports its errors on stderr, which is in the
> task log.
>=20
> Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
> ---
>=20
> Resending this one on its own: the rest of the "kernel-yocto: kern-tools
> error reporting" series has merged, but this patch didn't, and its only
> feedback was patchtest's line length warning.
>=20
> The merge_config.sh line in do_kernel_configme has been over 300
> characters for years (315 on master today). This patch makes it 8
> characters longer, for the "if !" and "||", and I don't want to
> reformat it in the same patch that changes it, since that hides the
> actual change. It can be split in a separate cleanup if people want.
>=20
> The "[RFC PATCH v2] kernel: define the kernel toolchain assignments
> once" series applies on top of this, and ends up making the line 55
> characters shorter than it is today.
>=20
> So I'd prefer to do any reformatting of that line AFTER both
> this and the RFC series are in.

Line length definitely wasn't the reason, I'm not sure what when wrong.
I'll queue it.

Cheers,

Richard

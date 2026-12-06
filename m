Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2669.1796589761890700044
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 12:42:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=r7IUtwUk;
 spf=pass (domain: konsulko.com, ip: 209.85.215.182, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso995140a12.3
        for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 12:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796589761; x=1797194561; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JMirB1n1i4jNJz4qyG1IIZBVlGe1QHQpaKqf5DJUMFw=;
        b=r7IUtwUk+/IsqUTxYJ8SIX9ymaIXp/gOsUUxm6yVDWeX4dZnbT3IuXYwx57XJoF1z/
         2METm9AslVCa3TaOLDCDa8TTEj5eFZL35xENROJs4mAoM7D4zFahLQFNb60f0DBRkhBh
         1Uucu5cp4FgeF4aY0dtxVfq4QExpWtIVGNulg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796589761; x=1797194561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JMirB1n1i4jNJz4qyG1IIZBVlGe1QHQpaKqf5DJUMFw=;
        b=MUtxU0n20jrCTgb1KBHhzQLLLTNacW9LUb4FbWvcFQSpYuWCCJQ9h6BvALsPygIsK5
         WW8VuIpVccqdfRVkxAfgaDtlArza+67lzwXpASwAl/IjgK+8T6Sqh0ofrHzhIq0wgAzX
         G2nPOV8/QjO86s5V5cjK3TTcX9e0tz2csRcjDc+jo6Mkkq8Kpryug+G0pV+RMPgmTMOC
         XOWdnprjTGoobdHYlMpBh7cvu4pCDzEOJK2Jgp/gHvQzRL3LJmX9RxNSM0yyZLaFkkVo
         DBOYebCP/rc0jUdtR+kIq+0QbCpGrN9FpNzrq6yyvI3PLHEK1CiHUGfQXrvUGU4Zd7MZ
         aThg==
X-Gm-Message-State: APuU4Z/GrvVL2WMr7Qudl8S2VDgZYDVIZKoOBm9ZkDWxxXf+8aGYEv37
	N1ackWMEnU3vYXVGMPqknBu3qvIl69zsCEHAH2qHkJ5bjZi3VsL9hD2Q/vw+XQUe/nF8EmBD3WF
	PNIGT
X-Gm-Gg: AZFdTZcDPQLnU/7TuyeDZEHdNlUOlUJQyD8THvKI7awnH8oYv5T3YplIMcCwJfFwwkU
	XIYbxxibkVnjnwGSo9fBv52UrzmUHoN1SoWfg7QZ5fdpa52Pw14R+q8Rq/QNCgGYNdUMkbFLYnS
	7WqoknvrXVIB6zRllND3w7Je/NA7RNCyqXjgkwffEnbNmhuN0UWtVWEFUB3fyb4n0iutp7ku5DR
	87xKLOFh14BNyoy5eqGewyXQ0lvqC2nsClyISAsVUtQj/DVEwMnT8F/v5vOWDGfUelOPIUUmqI2
	Z6sR5Sqx3DD6NBOSerG0fTNTC0xHJg7Kb8alyhmPQeSoaRA6tGvxeynBkJq0BO8+bdJbrUgN3EW
	K0qzktt6YNWD50ezuybxu3vHoqxTCL4Dwisb+m1Kyamvc2IHvp9jefCPc7h3JOtnGnP6hsAqulV
	HA/OvV+vp0/rERrIZfhPXWcMlCXvuzLNa1FHB4yqOWGU20wmL1bKVY1+lSS1C38i0ePKy0zZH2D
	GA3ESkvh1M0UQBFGSzx+eiBbdqOKW40HmTzaujs9dPgVXFu+rzxDGxvzoipxbYrtk3zfTjO+dpP
	d30akb2SA6uvm1HU+h+WHbMy8Di1Oe3hY+EsP5GfQLAwOsvtjBHtwYgqDHaerOiEJQQNMm7ySe4
	Zz5bKGr6TX6WYdM7Z3PzpeOgB6FAV5Dqgp6Khl+8=
X-Received: by 2002:a05:6a21:3285:b0:414:2f28:b3ad with SMTP id adf61e73a8af0-41562223a58mr8129038637.55.1796589761164;
        Sun, 06 Dec 2026 12:42:41 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:f15b:d45f:b3e2:d8b4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm3831490a12.26.2026.12.06.12.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:42:40 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: openembedded-core@lists.openembedded.org
Subject: Re: [OE-core] [PATCH v2 2/8] classes/package_rpm: disable rpmbuild's perllib provides generator
Date: Sun,  6 Dec 2026 12:40:38 -0800
Message-ID: <20261206204232.1523015-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <DNCN9K6K4Z50.2OQNDIWY4YBX0@bootlin.com>
References: 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 20:42:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252138
Content-Type: text/plain; charset="utf-8"

On Sat Dec 5, 2026 at 9:09 AM CET, Mathieu Dubois-Briand wrote:
> I have to say, I'm not really fond of removing data from the sstate
> cache as a fix: this does fix the issue on the autobuilder, but other
> users might hit the same issue with their own cache.
>
> I will queue again you patch, probably a bit later today. If we are
> lucky enough, the autoconf rebuild will be forced because of other
> changes I have in my branch. Otherwise, if this is only hitting the
> autoconf recipe, can't we get out of it just by incrementing PR?

Hi Mathieu,

Yes, a PR bump works. 5508 and 5509 failed the same way as 5471: A's
autoconf rpm was byte-identical to the one in the old sstate object, and
autoconf was the only package that differed.

I sent "autoconf: PR bump due to reproducibility issues" [1], done like
Richard's strace bump (PR plus HASHEQUIV_HASH_VERSION). AB build 5512,
the 5509 branch plus that patch, with the reproducible test limited to
autoconf and automake, passes: A and B both built autoconf under a new
unihash, and all rpm, deb and ipk packages are the same [2].

The PR bump allows us to not remove any hash equivalent/sstate history and
assures us that other user's cache will also not carry the poisoned hash.

[1] https://lore.kernel.org/openembedded-core/20261206203411.1364493-1-tim.orling@konsulko.com/
[2] https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/5512

Thanks,
Tim

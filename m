Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.44169.1797115503871303987
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 14:45:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=J+STjAHS;
 spf=pass (domain: smile.fr, ip: 209.85.221.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1433316f8f.1
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 14:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797115502; x=1797720302; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gaZTJvyb83r1XnGpm02574+U5GIFLjyrqdZ1uPu6yHc=;
        b=J+STjAHS72NwGsOA7Yxzu/AOf2Gppz9GdstqIDQpbr1NYQi85Psn7KuTG9cfkmUKPr
         5aMKthWH3yeQpTM8vXjU0N3Op9gISASDRxyUv48B07CmTJdi4eGPTrz7JeDO5eYXwy9v
         9qGunUbl4tP7NCcQQ8ujFcBRaiHz3kpHCJq13SzltHjeRq3qtaIDnn/3mE32Ki2Foj3k
         FBF9xGB+4B53ljYJf1yufpId4Cpp75jzA7G78onXPJVmP4+4mmBPSsXzgcscGf5u0s3F
         xxxnYpHe7zFpPodCD8PoXW3fT+uRFf/VWybYII/vwWc27DCoHrf7jQFbSmxubvcFSEkO
         4mPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797115502; x=1797720302;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gaZTJvyb83r1XnGpm02574+U5GIFLjyrqdZ1uPu6yHc=;
        b=z1iaKFNpd2y2Lh9/JTfXxSvZxATPMNa0hNDn0dQDltYZyLfACjqSU111vfLXibHNGJ
         9o6gmd6PWsCo7yv5TH4LLHl1rB6dou446z3wGrSSH3v/uocHjOWxYHXeneOHWbVH+lSz
         8dwe4ssDPdgEvi7R6WPiU0QsGdtRQJAvn0BauWrsrr6Nd/ASmmx7UPVjKXgTk+J+pNKY
         8ZZQgJh3Pru0gUkx5nxMDQ8CDG+0xlU5GhM9kDhYoxhCDRlPol79OUqw3hmEB7/RiZOM
         0BIxt+cQP9NTl90jH5UXNFI/yBjJXFJ7XbMC5R7a+3MQIObuaaUGgNLaFEdtAZuv4Bbe
         cKHg==
X-Forwarded-Encrypted: i=1; AL+hErHeYr9vw4ATapBsJIFLfejb7BmjGzDJlGFqU9thE1h0EcWMco552umVDkOWGoUlpS5it2egFKj8fOZqWRSvhw/BuA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEptDekk5+fOGSzPSySxCqZrsf+T6XIerDdkChsfYmGUgX6H0lV
	9IttHF22mAryBRrUabHlKn7euUJpMNChgWPDebYr0ZJXTmP1AbBoKhqITQweHXGn9hw=
X-Gm-Gg: AZFdTZdBu892MMepJdMc2TgX3Z+TQzjxSzRNWt3BQ0xbrGzpAGdcNJfeM20iQNl1wY1
	6FIiBKzrRXmzC8sRwGM6kbZzZZ+YEf74mjC5xzs3tHgJavhEicQ5Vcp1qFlBKP11+Iu6MmnRWcV
	7mfHTd32g8hw9iRuGrUVO/HqW8wb0XXmeNHnBl4C7yUlPJpe1Icypx1/dshldPW5tZt9DEvayjJ
	EshkGuW6aJuWGTy3/nfRom+Nq1iSZdy0/rXVavq/WxoXdkRpVzQqU0KEadhVgwZxfuPUV8LmmB/
	vAkMsv7/J+dy880fJgbpyMXRATy9V1cFhiLJeSjM+g3Sq0aibMa/KKvScWTRLeaglwdYH6guk8g
	1r8+otUL6UUOOy2UZ9r7RMnqTC84kmOmGXM85gTPI9d12AoColi/epVbqbQUH1fnaW4s0wun2E2
	vdtSyPwqeQ02H4BK/g7ZiLRQ/cXLF2isq6OOOrsP7FqC//VCzrpEv+8LiYvm53E86GiJungHejU
	yfXcv8CfpEKog+xHPKvHg9U9xmvSd7T3J/CzwTrkUv5W5ccGb0oNLIWZrgEC48a2yXYQveggIk+
	r9CCmmjB+jAGw6IdZb0M51hJ4HCW7zJhpWvkIiGvY6ishAB+jFZvvhuw8Fo9eiE6TRTXq1IoxWr
	b14+Ru1N2uUURjT/Yjy4Epjc3iUmSB1kqyvJSmQ==
X-Received: by 2002:a05:6000:24c3:b0:4ab:7c3:101 with SMTP id ffacd0b85a97d-4e55987b3d5mr3105128f8f.22.1797115502364;
        Sat, 12 Dec 2026 14:45:02 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093e1sm204912f8f.20.2026.12.12.14.45.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 14:45:01 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 23:45:01 +0100
Message-Id: <DNJ4A04E2W04.3T78P72EG4KTZ@smile.fr>
To: <jaipaul.cheernam@est.tech>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [wrynose][PATCH v3 0/8] Systemd 259.10 upgrade
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261117115126.14374-1-jaipaul.cheernam@est.tech>
In-Reply-To: <20261117115126.14374-1-jaipaul.cheernam@est.tech>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 22:45:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252704

On Tue Nov 17, 2026 at 12:51 PM CET, Jaipaul Cheernam via openembedded-core=
 wrote:
> - Drop systemd-systemctl-native rename patches from v1
>
>
> Jaipaul Cheernam (1):
>   systemd: Upgrade 259.5 -> 259.10
>
> Ross Burton (7):
>   keymaps: remove obsolete systemd masking
>   initscripts: remove obsolete systemd masking
>   modutils-initscripts: remove obsolete systemd masking
>   systemd: move systemd-systemctl-native PACKAGE_WRITE_DEPS to
>     systemd.bb
>   classes/systemd: remove obsolete DEPENDS
>   systemd-systemctl-native: add systemd-hwdb
>   systemd: no need to use qemu for hwdb update
>
>  meta/classes-recipe/systemd.bbclass           |  2 -
>  meta/recipes-bsp/keymaps/keymaps_1.0.bb       | 17 -----
>  .../initscripts/initscripts_1.0.bb            | 26 --------
>  ...259.5.bb =3D> systemd-boot-native_259.10.bb} |  0
>  ...d-boot_259.5.bb =3D> systemd-boot_259.10.bb} |  0
>  .../systemd-systemctl-native_259.10.bb        | 39 ++++++++++++
>  .../systemd/systemd-systemctl-native_259.5.bb | 29 ---------
>  meta/recipes-core/systemd/systemd.inc         |  2 +-
>  ...use-traffic-from-the-local-host-only.patch | 61 ------------------
>  ...il-fix-PCR-bank-guessing-without-EFI.patch | 62 -------------------
>  .../{systemd_259.5.bb =3D> systemd_259.10.bb}   | 12 ++--
>  .../modutils-initscripts.bb                   | 10 ---
>  scripts/postinst-intercepts/update_udev_hwdb  | 18 +++---
>  13 files changed, 55 insertions(+), 223 deletions(-)
>  rename meta/recipes-core/systemd/{systemd-boot-native_259.5.bb =3D> syst=
emd-boot-native_259.10.bb} (100%)
>  rename meta/recipes-core/systemd/{systemd-boot_259.5.bb =3D> systemd-boo=
t_259.10.bb} (100%)
>  create mode 100644 meta/recipes-core/systemd/systemd-systemctl-native_25=
9.10.bb
>  delete mode 100644 meta/recipes-core/systemd/systemd-systemctl-native_25=
9.5.bb
>  delete mode 100644 meta/recipes-core/systemd/systemd/0001-Revert-resolve=
-refuse-traffic-from-the-local-host-only.patch
>  delete mode 100644 meta/recipes-core/systemd/systemd/0004-tpm2-util-fix-=
PCR-bank-guessing-without-EFI.patch
>  rename meta/recipes-core/systemd/{systemd_259.5.bb =3D> systemd_259.10.b=
b} (99%)

Hello Jaipaul,

I finally had the time to look at this series, I feel like there is
still too much patches in it:
* Are the "remove obsolete systemd masking" needed for the 259.10
  upgrade? If not, why include them? Does that fix an issue? (removing
  dead code/cleanup is not something we usualy do on stables)
* "systemd: move systemd-systemctl-native PACKAGE_WRITE_DEPS to
  systemd.bb" are you sure this does not have unintended side-effects
  for downstream users? Is this a 259.10 dependency?
* "classes/systemd: remove obsolete DEPENDS" looks like a
  cleanup/optimisation. Does it fixes an issue?
* "systemd-systemctl-native: add systemd-hwdb"/"systemd: no need to use
  qemu for hwdb update": I read the commit message correctly, this
  replace a qemu-user hwdb generation by a native one but the result
  should stay the same, so its a code simplification and not a fix. Is
  this needed for 259.10?

If possible, could you send a minimal systemd 259.10 upgrade series with
only needed patches (I suspect: none)?

Thanks (and sorry this took this long)
--=20
Yoann Congal
Smile ECS


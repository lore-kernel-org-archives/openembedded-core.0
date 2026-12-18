Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14215.1797611423069367990
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 08:30:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GU088ET8;
 spf=pass (domain: gmail.com, ip: 209.85.167.49, mailfrom: martin.jansa@gmail.com)
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c565de2a18so1357660e87.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 08:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797611421; cv=none;
        d=google.com; s=arc-20260327;
        b=pC37lkYk5kMWCLTqMPnE4Ew2aXMI/IWOlVDBMWahuph581LVeZijmd5An71/6KxRVU
         EUfXjfKThsEDXzroeANvaAe3HXNgn/L9iCovI0UH1+enx4bW6ujac4jeN5T0qZ+vHPCG
         0f4sSILgH/DofeySK/qNTXXDGnxfV8g7Pp30lHhnOd5jBXOhttfovYkFh2fYIp0OydXD
         ctTd9RNLu34Rb5Ypg1DzYqxPgX6FxPwoZ6/xEJ9rhkTiA/QaOoJJU6tns1tYBnWeNBob
         rRIipDy3utZdJAtcGOeKfSCNtDNGL40EeskhcJ8FSmWdmkXAy+oZl4VmRgQafwVANVvS
         AW4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dDSkDXp4DLazfhLAvBtqh2Ag+9PAlWxi2VZY7P2pBf0=;
        fh=SRr8i9zUCw5XpygFAYFhIW1OSWe/flb1XzmsMQhXjOU=;
        b=aa3V7WY07dEKxjHAnmtUoSRjoy8y3RrPWp/Mf3zdrzvbKdnCe7slE9OI59YW5ooIOD
         aKsZ4H/XiRHYFHyf8fd28UfRM2n5D2HeghFrXJr/TsM25LL7kuVcXDNUDIHyPPJ+mPbT
         0s6njQmmpiBvDQFn17yR78h3b5uAWI8O6VnM3oRz6tHx6W43yssftwIpJ3/spnf6qNRN
         d0gFGIWeNOGEsTEVlQrScSS3aA/eqR2KdnFretSY3kzScJYLJcngP9Ocn2DXqTprpqbe
         ag7oX/j7R2BKjzWgMlI7FB/+E0ULoT6qNPp2m69eFzciBV954A9iOfdcCoN0o/Frl78R
         1SWw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611421; x=1798216221; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dDSkDXp4DLazfhLAvBtqh2Ag+9PAlWxi2VZY7P2pBf0=;
        b=GU088ET8uAS+pzU50DVI7U7zaSy16Ltk1TubJr3ZZ8ic3QPQ1EwFwT/cJXbGbj63j0
         djZ2u3z0GZSLLt3xAPdlieeRQmpko2ywswbPNG6GND4rFV+mOl8wPlz5nUnGtCqzJ/W+
         AztBCbEwHasZpxM5deA2if7iM1ltPbd6unh7QpcdnreQaFWOqQkkjtQR+rOC2qBFMTwe
         4KZ4k69Xcb8DsBKX4Qxt6KVspPy78vjiOccjtV/K/W6luar4F41+OZw13+6x9wRXYLUE
         p0i1quEHdZ3iQzSyypYtE2n4hhlDbZ+lSihXVYb10inLrXSB5UmMd/947G5HD3fcZopl
         kx3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611421; x=1798216221;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dDSkDXp4DLazfhLAvBtqh2Ag+9PAlWxi2VZY7P2pBf0=;
        b=KJBwSro4i8pdj0yWLDqv6YSU4OW8SxyGQUPfOVRd45siVM63t2YWtkhh2MeED2Yl8P
         Kj+gGPP6FgKFH+7+esNHiOWnKNfexooeRHkdd6rpfQnb1TDPlabaSSsnHCWc8gAe/+5F
         UrQN8smJiVcJDHLnsOpzBm6TDU84BoexPsEPpfHngN7dDzl+Hd5JUfGMe+wh5tty49lN
         V4T/J9cNqtaiQRrM/oLhkm5d4j+zIpeKzMRD4rcjaZsv7On1ca5nYeD395B69MumKW/v
         6fx4vcA8hkqWUifMP3VqE6MQREqd5Ht8YvZWO4iq2vGYZAgauU+wxNvRwkzCCJ7SFx3u
         3U4Q==
X-Gm-Message-State: AB4q+uFVFF0Er8Unx6/kDWPweDUYClbvTK+Jq4P9itGhtAeHgwD6jpcG
	7CZq56TiCKmf2fkUIeOmek/N4wDFJwpbNsvNSgvY9J+M9l0KQbvbwhksPuMDo1ObrxV236T5m9q
	LPriifNXpvcsrUPi6JbZRclF1TVdyvxs=
X-Gm-Gg: AZFdTZdmvgPC4TEtyOd3+B1lBc5xDZerJuN1cjyQp0Hnidq4SpPORlpYBr2/z+vjHP3
	a8YckynbVxyEyRXLFn6A6W5o3jSRSdyvCbrLN894kIOjKm/wMIpc4e11iT7GU0w4i7WI1eInOUP
	KkpyFITZs1ISPCskivbsa+qrSCV67DZ0F/0jQASxhVjNKR1rsnwl5eu8QXfnr020aGAIJcAsj2c
	UwLyWVzlOUx1/89BiulHhoA9oY4idQWwLHsIBe/lvY0c8nPUr0nh8nfgtSvYdrSyNumYTSW+pd1
	I5tB9CRjrqc/v5B2+tKirquey0XufNB6f80mEkSM+9iOzBfNmLyUP5o89BkkpnQQm1QqrHQNKPp
	1njjL1OPf1lk3c2/JcdkJIZWawpDmly+Ozkg90rqRToHC8VkqdCExzw6izUmIKUxFsB3e/yJQ4e
	Td9ojDwCUsVfBA2t1RncvcflDbAB8h/vRoVVzlwsA=
X-Received: by 2002:a05:6512:3d86:b0:5c5:6d47:6616 with SMTP id
 2adb3069b0e04-5c56d4768admr753401e87.30.1797611420989; Fri, 18 Dec 2026
 08:30:20 -0800 (PST)
MIME-Version: 1.0
References: <DB5PR02MB10213FE66B49976A4719C744EEF5C2@DB5PR02MB10213.eurprd02.prod.outlook.com>
In-Reply-To: <DB5PR02MB10213FE66B49976A4719C744EEF5C2@DB5PR02MB10213.eurprd02.prod.outlook.com>
From: Martin Jansa <martin.jansa@gmail.com>
Date: Fri, 18 Dec 2026 17:30:05 +0100
X-Gm-Features: Aa3M54rZFjxOE-ImrsETZ_qy3RXu3khGq8bktYsU1pCLAXfK3ahT5gOm5VtaRn8
Message-ID: <CA+chaQeY2ACDWWEdPdUM0M5Vt_Z+JzOF1+up4Re4HRddHOrh4g@mail.gmail.com>
Subject: Re: [OE-core] Adding ssh and other fetcher applications to
 RECIPE_HOSTTOOLS does not work as intended
To: peter.kjellerstedt@axis.com
Cc: "OE Core (openembedded-core@lists.openembedded.org)" <openembedded-core@lists.openembedded.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 16:30:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253323

Is it for recipe with AUTOREV or missing SRCREV and just tag? Because with
https://git.openembedded.org/openembedded-core/commit/?id=3D3c0c9fea37b2280=
7bc31f92ecfbe89e50ceb0428
I'm no longer seeing this with recipes with fixed SRCREV. I assume you
already had the above commit, right?

On Fri, Dec 18, 2026 at 2:02=E2=80=AFAM Peter Kjellerstedt via
openembedded-core <peter.kjellerstedt=3Daxis.com@lists.openembedded.org>
wrote:
>
> In a new build directory, I get errors like this during recipe parsing
> for all recipes that use ssh to fetch from Git:
>
>   WARNING: .../recipes-devtools/hello/hello_0.3.6.bb: Exception during
>     build_dependencies for fetcher_hashes_dummyfunc:
>     ExpansionError('fetcher_hashes_dummyfunc[vardepvalue]',
>     '${@bb.fetch.get_hashvalue(d)}', FetchError("Fetch command ['git',
>     '-c', 'gc.autoDetach=3Dfalse', '-c', 'core.pager=3Dcat', '-c',
>     'safe.bareRepository=3Dall', '-c', 'clone.defaultRemoteName=3Dorigin'=
,
>     'ls-remote', 'ssh://git.example.com/apps/examples/hello.git'] failed
>     with exit code 128, output:\nerror: cannot run ssh: No such file or
>     directory\nfatal: unable to fork\n", None))
>   WARNING: .../recipes-devtools/hello/hello_0.3.6.bb: Error during
>     finalise of .../recipes-devtools/hello/hello_0.3.6.bb
>   ERROR: ExpansionError during parsing
>     .../recipes-devtools/hello/hello_0.3.6.bb
>   bb.data_smart.ExpansionError: Failure expanding variable
>     fetcher_hashes_dummyfunc[vardepvalue], expression was
>     ${@bb.fetch.get_hashvalue(d)} which triggered exception FetchError:
>     Fetcher failure: Fetch command ['git', '-c', 'gc.autoDetach=3Dfalse',
>     '-c', 'core.pager=3Dcat', '-c', 'safe.bareRepository=3Dall', '-c',
>     'clone.defaultRemoteName=3Dorigin', 'ls-remote',
>     'ssh://git.example.com/apps/examples/hello.git'] failed with exit
>     code 128, output:
>   error: cannot run ssh: No such file or directory
>   fatal: unable to fork
>
>   The variable dependency chain for the failure is:
>     fetcher_hashes_dummyfunc[vardepvalue]
>
>   ERROR: Parsing halted due to errors, see error messages above
>
> The problem is that when bb.fetch.get_hashvalue() is called, the
> recipe hosttools directories have not been setup yet.
>
> //Peter
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253244): https://lists.openembedded.org/g/openembedde=
d-core/message/253244
> Mute This Topic: https://lists.openembedded.org/mt/122818615/3617156
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [ma=
rtin.jansa@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>

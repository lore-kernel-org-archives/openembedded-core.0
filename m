Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13804.1797680068426710420
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 03:34:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Cn5eI+m2;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so21456925e9.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 03:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797680067; x=1798284867; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=okKG6LgD8nsBBQ0QsSNC0bHexnrVMKHHkYeqq5+hHTY=;
        b=Cn5eI+m2NWkm8MiCjflAfQ8veHehDPoRyFp0Tmkyf0m//RCqPPrqKFFZmiV+N0nLDI
         jqsx5sIjLumASetuKUiTJJTJAWVYy1KJdOeTa7FYPu9kafKMHYk+qpZCXOCNljhzOjRY
         MN+ayUEvtTvShmiISFQkKHTZIadf+Ggbc5Smo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680067; x=1798284867;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=okKG6LgD8nsBBQ0QsSNC0bHexnrVMKHHkYeqq5+hHTY=;
        b=N5ZNk0pOKh4Cik7qP49JQct3rLLkTwBgrEHdRbvjvLwTGXHmM5enuqFDPLDVY2djjF
         26dR5v2QQ2Cgo7iyKZefz1O1sdEN55EdGx34+mfevoqIkd1irbyIF9Ps9MMIx5fPWm7v
         08Stk0aoBd8tVP+SAAT5mfbW/IaokpbDCp03AKmfMi118ucYTU1Tz8bYbyhl4lkSOqCq
         aw+vyT06Zea8WrDY8iMRmPleFKfYsQ/PFBwRp/KwlS+r7VjMiRynvDGAQUUnPfeGIKJD
         MRB1rCtAwBffjaQeylYCUFS8o4V3fFxqHiOjC2oyMcBhDxn3+gjuPRy340I5daZRkJK0
         e7gw==
X-Forwarded-Encrypted: i=1; AL+hErHc3tYvG29zYA/yyTB7V/6mF49TwLKSOcYUniyl18UEia3GLrmY1mdfjrWVEuGG19Ibqcma465L0weTwdOPHNG4dQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGh3LvTUlK3p8tzS226AzopfKATCfhU4P6vYeEb+6s66frFxGqA
	VHqinn9t8SMJqbMAvSDDJHYVzxV7jyeGMES4CCWQq6VWS9jxz9/voyCO93aWpInADAM=
X-Gm-Gg: AZFdTZeDJX9qYl/GSuTFpQkgpdFc1ffsBIwWehhw8jIBHTHqXD8rCOktGPlDb02qMmw
	/LJ2PppEWFsWWopKWeNwpWkVb7H8FgkjOgV0K3RDmRp4wPENtjtKtqZb6nGnH7l0nUpxtP4ILG/
	X6Pd7sfLORn/MyF0q0zaRST4deF+zQZ3fFTICNBbh8qM0EXFCsQHpMqP/udyT8zsOGLC1lVy0Rk
	9aqNJUunxm8hdz+bw4Xc1HAH7EvBfsyQCiEG/NhepN5qOjdL+El1RYf4C+l3hhdC2TILTJv4n5j
	z52HAmZZMQDudMZ7UWodlwfpPnlV/jf8qWckYSyaVQHP13C73b+SX77fLxpD7WNoRL6Tdr81hMm
	zJZl+n/jRiCiVzVqTykCDqwerOI/n6pjWWctQf793BfU1mgCyRJiwQt7IMWy/KspsYjxeSe+roX
	llGUzcOYNgYZ5h6YTgefGmbAoZN1Ei5rZTUOQTVINftMfn6JRxfaIV4MXKf7B6FSP9LZmkFNJ+D
	OXjkfHj7xEsEGDd1C6okw3kj/Cl7tn1YosOrfdMwDtCP6izSrrq5dXKyAMoQYm1W5FaolstWxcd
	UUv1IArqPX27Z6RzVi4SzrH+IpDKwkj7oagjakXUH1IUECYmkdm4nxoBp7WvbmEP84XnGChTZXn
	/2AV0RHmDVKOzG9UbUQ2XRXmuLNNNOhJi+FxxlOI=
X-Received: by 2002:a05:600c:800c:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdb28c27b8mr18730695e9.20.1797680066771;
        Sat, 19 Dec 2026 03:34:26 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:aa24:2824:70de:decf? ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm3561232f8f.9.2026.12.19.03.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:34:25 -0800 (PST)
Message-ID: <dcc9b6e5d826b69e665629440be418ad241b78f9.camel@linuxfoundation.org>
Subject: Re: [OE-core] Adding ssh and other fetcher applications to
 RECIPE_HOSTTOOLS does not work as intended
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: peter.kjellerstedt@axis.com, "OE Core
 (openembedded-core@lists.openembedded.org)"
	 <openembedded-core@lists.openembedded.org>
Date: Sat, 19 Dec 2026 11:34:24 +0000
In-Reply-To: <DB5PR02MB10213FE66B49976A4719C744EEF5C2@DB5PR02MB10213.eurprd02.prod.outlook.com>
References: <DB5PR02MB10213FE66B49976A4719C744EEF5C2@DB5PR02MB10213.eurprd02.prod.outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 11:34:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253368

On Fri, 2026-12-18 at 01:02 +0000, Peter Kjellerstedt via openembedded-core=
 wrote:
> In a new build directory, I get errors like this during recipe parsing=
=20
> for all recipes that use ssh to fetch from Git:
>=20
> =C2=A0 WARNING: .../recipes-devtools/hello/hello_0.3.6.bb: Exception duri=
ng=20
> =C2=A0=C2=A0=C2=A0 build_dependencies for fetcher_hashes_dummyfunc:=20
> =C2=A0=C2=A0=C2=A0 ExpansionError('fetcher_hashes_dummyfunc[vardepvalue]'=
,=20
> =C2=A0=C2=A0=C2=A0 '${@bb.fetch.get_hashvalue(d)}', FetchError("Fetch com=
mand ['git',=20
> =C2=A0=C2=A0=C2=A0 '-c', 'gc.autoDetach=3Dfalse', '-c', 'core.pager=3Dcat=
', '-c',=20
> =C2=A0=C2=A0=C2=A0 'safe.bareRepository=3Dall', '-c', 'clone.defaultRemot=
eName=3Dorigin',=20
> =C2=A0=C2=A0=C2=A0 'ls-remote', 'ssh://git.example.com/apps/examples/hell=
o.git'] failed=20
> =C2=A0=C2=A0=C2=A0 with exit code 128, output:\nerror: cannot run ssh: No=
 such file or=20
> =C2=A0=C2=A0=C2=A0 directory\nfatal: unable to fork\n", None))
> =C2=A0 WARNING: .../recipes-devtools/hello/hello_0.3.6.bb: Error during=
=20
> =C2=A0=C2=A0=C2=A0 finalise of .../recipes-devtools/hello/hello_0.3.6.bb
> =C2=A0 ERROR: ExpansionError during parsing=20
> =C2=A0=C2=A0=C2=A0 .../recipes-devtools/hello/hello_0.3.6.bb
> =C2=A0 bb.data_smart.ExpansionError: Failure expanding variable=20
> =C2=A0=C2=A0=C2=A0 fetcher_hashes_dummyfunc[vardepvalue], expression was=
=20
> =C2=A0=C2=A0=C2=A0 ${@bb.fetch.get_hashvalue(d)} which triggered exceptio=
n FetchError:=20
> =C2=A0=C2=A0=C2=A0 Fetcher failure: Fetch command ['git', '-c', 'gc.autoD=
etach=3Dfalse',=20
> =C2=A0=C2=A0=C2=A0 '-c', 'core.pager=3Dcat', '-c', 'safe.bareRepository=
=3Dall', '-c',=20
> =C2=A0=C2=A0=C2=A0 'clone.defaultRemoteName=3Dorigin', 'ls-remote',=20
> =C2=A0=C2=A0=C2=A0 'ssh://git.example.com/apps/examples/hello.git'] faile=
d with exit
> =C2=A0=C2=A0=C2=A0 code 128, output:
> =C2=A0 error: cannot run ssh: No such file or directory
> =C2=A0 fatal: unable to fork
>=20
> =C2=A0 The variable dependency chain for the failure is:=20
> =C2=A0=C2=A0=C2=A0 fetcher_hashes_dummyfunc[vardepvalue]
>=20
> =C2=A0 ERROR: Parsing halted due to errors, see error messages above
>=20
> The problem is that when bb.fetch.get_hashvalue() is called, the=20
> recipe hosttools directories have not been setup yet.

I did wonder what kind of corner cases we might hit on this one.

ssh might be special enough we could put it back into HOSTTOOLS_NONFATAL...

When we *know* it will be needed, getting proper errors is still good
so I'm not sure I regret taking it out and improving things though.

Cheers,

Richard

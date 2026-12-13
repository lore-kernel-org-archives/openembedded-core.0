Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.60976.1797192421442581844
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 12:07:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=lDOeYxm1;
 spf=pass (domain: konsulko.com, ip: 74.125.231.203, mailfrom: trini@konsulko.com)
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5734e8b3f03so421803b6e.0
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 12:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797192420; x=1797797220; darn=lists.openembedded.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KPzd0OZ3INVTaAPz4GaFPu/60L3DJJTUMnSFgsFUt1o=;
        b=lDOeYxm1/eAsJJhDaZQcDV0xa55w8WQ6dZGYnsCdsGJlBZ4cPZNnBf1aeArnYFHPtO
         IeGtoZayw+z+aqbqDrYiu+OY+vfwCfI58Atg/62kSP4Pt6QRGBNxV5rxHKRG7ynRqGq6
         L/Duohcx9xqW7ZVwVh7MU0ZviPIx8tpXVhUJE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797192420; x=1797797220;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KPzd0OZ3INVTaAPz4GaFPu/60L3DJJTUMnSFgsFUt1o=;
        b=Gvb3SBAlqE90ETpJz6XsirkLQkk4rNLtYJvJZiFi6KrBhIurphwgFUReYz1z+cqZJ5
         gT7Kv9n4quhc3SnHPdWsyd16V630FA3ZRJ7RdaDJlKlGsRf3f7Y34XdAJCVdc9iaBY9t
         BZOta2NFGOd9+1N+sAdL/hYeaT8JCniJcGbp2JX+c5E/bzeQq3lVoPWFYPxEZ/SNo9hZ
         9a8xsuh1z1Z5MdN5EjX3XafvC9DCC/s2A3H2JJp3w2iVT4hZ5hlt/M3lxsdrF6oN5ZgE
         dk9c0uEwcljHZqhktA8T2CK4L4oHcFSXLKj5yV/OAZFMXlsrx+osQyg1ppsBKSvKuXnl
         sSmw==
X-Forwarded-Encrypted: i=1; AL+hErFUt5tYRNToe/fNkg/C2BpjdpHAf2P1/X3m/M8Nc7UxxW1kjd8k7tSKO6DnPt2oqmqj2OruEzouseP7fJzYsIM+ug==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFTOllXKJZuwhR2/pnxBULJbLPQ+8J8hbrl5DBjiLSS7zgEys1r
	ivCaAEuhvnQWcKVFNYYvjBGQfUVDarXr0qMxE6SwFIwyvCVzob7fFJcgjUIP2vYGWN0=
X-Gm-Gg: AZFdTZfJ2o9/MFuWhXoYctgE3TwNd96VndhmyFq2igHDcLBB5YzC0BcaIroKpYheHbK
	vv1AE/0+9rSVyc15nOSEcaME8ZskDTYZIY55pJA20zX1FoGZlVE729Bq71xsYsLsH7tyfz9K6Oq
	tNDHaSW4R2s5tS1A+kOO2LCuxcze9KU9mTgV7zmQWQ7KzAd8zs99YDnO5pyA8XnfxKBllfOiijV
	XZjBjPwd5At8zamfH9jU+sInI3QLckG6K6qYMX112Io31jl+Svdar7+m3XTOfEPuy6YP+LWbK4k
	AZHZ2Ofhi/Hoyq9QrAwWWjXdHn5Fez1p/3t68JzPLIeMPsx0NkCh64jo6UZwGmx//CwfeBEmJFS
	0cAzvtcVFLtWQV5j9SFg4tRZGldOsuxrjP+9XYXA87LbIuptOeU9/MQAnpnyqCGzgg5piTs8Vxc
	RCWIZNfDQlt2xv1O+MXG6Eopq8v81iBVvM+DO9/ugoT0kImQyzkWq7/53bk5wr3o3/hrzZ6UmFS
	2mbed8iiu9CNJd7RyA+A5u6KBfZWO73SHolHSHw2H1wZTsPlogTIpM2yvy8CEFs049rMF5XMBsS
	vOWRrS4nlJfP9+K4/hqEON5LTuBGoz4GIqXhnkWWep55CaVopomHpiV8m2DvviDB3P1gyarX0mt
	BZ0gGSzESS828ds6mE8RnaeXTYZUvF3OpFz1op4K1n7oBMsQvq4BtZ4c/AkKTmRzrT3TQq+/Ih7
	KJw44DY8UpzDkWfaCAkcWvlqFtrP8twjE=
X-Received: by 2002:a05:6870:8a28:b0:49e:45d6:4a99 with SMTP id 586e51a60fabf-4fdb446be0bmr4869218fac.19.1797192420595;
        Sun, 13 Dec 2026 12:07:00 -0800 (PST)
Return-Path: <trini@konsulko.com>
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff50423ce4sm3350037fac.0.2026.12.13.12.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 12:07:00 -0800 (PST)
Date: Sun, 13 Dec 2026 14:06:57 -0600
From: Tom Rini <trini@konsulko.com>
To: Paul Barker <paul@pbarker.dev>
Cc: Esa Jaaskela <esa.jaaskela@suomi24.fi>,
	openembedded-core@lists.openembedded.org
Subject: Re: [PATCH] sbom-cve-check: Read the SBOM through IMAGE_LINK_NAME if
 it is set
Message-ID: <20261213200657.GA3922700@bill-the-cat>
References: <20261204183008.1948784-1-esa.jaaskela@suomi24.fi>
 <DNH3GZPL5T4N.FR3ZDZFQKBDA@pbarker.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNH3GZPL5T4N.FR3ZDZFQKBDA@pbarker.dev>
X-Clacks-Overhead: GNU Terry Pratchett
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 20:07:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252721

On Thu, Dec 10, 2026 at 01:41:48PM +0000, Paul Barker wrote:
> On Fri Dec 4, 2026 at 6:30 PM GMT, Esa Jaaskela wrote:
> > If the image content stays constant and only the CVE databases change,
> > which the AUTOREV in the sbom-cve-check fragment makes common, the
> > do_sbom_cve_check task runs again in a new build while
> > do_create_image_sbom_spdx task is not re-run. This in turn results in a
> > failure, as an SBOM with the full IMAGE_NAME containing the timestamp
> > cannot be found.
> >
> > Read the SBOM through the ${IMAGE_LINK_NAME}.spdx.json link if it is
> > set. It points to the SBOM of the latest do_create_image_sbom_spdx run.
> > Fall back to ${IMAGE_NAME}.spdx.json if IMAGE_LINK_NAME is empty.
> >
> > Signed-off-by: Esa Jaaskela <esa.jaaskela@suomi24.fi>
> > ---
> >  meta/classes-recipe/sbom-cve-check.bbclass | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/meta/classes-recipe/sbom-cve-check.bbclass b/meta/classes-recipe/sbom-cve-check.bbclass
> > index 451595f1d7..3a9fb39df6 100644
> > --- a/meta/classes-recipe/sbom-cve-check.bbclass
> > +++ b/meta/classes-recipe/sbom-cve-check.bbclass
> > @@ -14,9 +14,9 @@ python do_sbom_cve_check() {
> >      """
> >      Task: Run sbom-cve-check analysis on SBOM.
> >      """
> > -    sbom_path = d.expand("${DEPLOY_DIR_IMAGE}/${IMAGE_NAME}.spdx.json")
> >      image_name = d.getVar("IMAGE_NAME")
> >      link_name = d.getVar("IMAGE_LINK_NAME")
> > +    sbom_path = d.expand("${DEPLOY_DIR_IMAGE}/%s.spdx.json" % (link_name or image_name))
> >      run_sbom_cve_check(d, sbom_path, image_name, link_name)
> >  }
> >  
> 
> Hi,
> 
> It would be simpler to always use ${IMAGE_LINK_NAME}. Do you have any
> actual use case where IMAGE_LINK_NAME is not set?

Jumping in here. Not because we have IMAGE_LINK_NAME empty, but because
using IMAGE_LINK_NAME and not IMAGE_NAME solves a problem we have. We
have the case where the image comes from sstate, but since the CVE
database is AUTOREV that has been updated and so we run this part again.
However, IMAGE_NAME includes DATETIME (of this new build) and so it's
not found, while IMAGE_LINK_NAME points to the right thing. This might
be similar to why:
https://git.yoctoproject.org/poky-ci-archive/tree/meta/classes-recipe/sbom-cve-check.bbclass?id=6462b7489255bef3fabc62c0e8e74130b6eb4a9e
exists, and so a change like the patch here, or the poky-ci-archive
fragment would also solve the problem we face.

-- 
Tom

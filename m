Received: from h2.cmg2.smtp.forpsi.com (h2.cmg2.smtp.forpsi.com [81.2.195.189])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3662.1798538006527369047
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 01:53:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@skyrain.eu header.s=f2022 header.b=q2UJwTp3;
 dkim=pass header.i=@skyrain.eu header.s=f2022 header.b=q2UJwTp3;
 spf=none, err=permanent DNS error (domain: skyrain.eu, ip: 81.2.195.189, mailfrom: andrej.v@skyrain.eu)
Received: from [192.168.10.89] ([178.143.44.244])
	by cmgsmtp with ESMTPSA
	id iTtUx8E4uZ6DXiTtUxZ2Nx; Tue, 29 Dec 2026 10:53:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=skyrain.eu; s=f2022;
	t=1798538005; bh=wvwg0JoETsNMeZn1GhdECM/SaMV46vw46C6/kZ+CQNk=;
	h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	b=q2UJwTp37Ky0e1//k3xGg6sQfSCJnaWzZn6O2QoMOvZ4dxLKXKrbVBnyx60au8wym
	 ieiOfgZBgProgfjU7ClpmlYpE3BQasRs85jvoGhSfnWBDCwPiavw/WGokpNk97qiDo
	 A8nT7mFqjJnO/i1AazGbr+z5MiqpEikPeT8Ur29RFY13Y+Bp4ctbSiaYkkSNj/76gT
	 7ZOY3Qke8PZ/er+yTcbSVzHQKrziVDVcDP63DPXmxugZAaXnkAKpa+hEb48faXZvJ5
	 fEKMJCoI9+BhwiDjdi/mHsUb06g1/CRkhlNh24F2N67oRozxGsNLukK8913bXtjxXJ
	 hPSi5gn3MQIFg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=skyrain.eu; s=f2022;
	t=1798538005; bh=wvwg0JoETsNMeZn1GhdECM/SaMV46vw46C6/kZ+CQNk=;
	h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	b=q2UJwTp37Ky0e1//k3xGg6sQfSCJnaWzZn6O2QoMOvZ4dxLKXKrbVBnyx60au8wym
	 ieiOfgZBgProgfjU7ClpmlYpE3BQasRs85jvoGhSfnWBDCwPiavw/WGokpNk97qiDo
	 A8nT7mFqjJnO/i1AazGbr+z5MiqpEikPeT8Ur29RFY13Y+Bp4ctbSiaYkkSNj/76gT
	 7ZOY3Qke8PZ/er+yTcbSVzHQKrziVDVcDP63DPXmxugZAaXnkAKpa+hEb48faXZvJ5
	 fEKMJCoI9+BhwiDjdi/mHsUb06g1/CRkhlNh24F2N67oRozxGsNLukK8913bXtjxXJ
	 hPSi5gn3MQIFg==
Message-ID: <a40c8368-5176-487f-a05d-1191ec4c5d6e@skyrain.eu>
Date: Tue, 29 Dec 2026 10:53:24 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] busybox: restore the sh link before the package manager
 removes it
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>,
 openembedded-core@lists.openembedded.org
References: <20261222065856.381779-1-johannes.schneider@leica-geosystems.com>
Content-Language: en-US
From: Andrej Valek <andrej.v@skyrain.eu>
In-Reply-To: <20261222065856.381779-1-johannes.schneider@leica-geosystems.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfBkvT+M0Af/SIx4A4oHyu7xEgfYWiPOZlhIoyKRAnk/Tghq4jQHpBpJ/Pw428MAggPcYEkYLmWX17C1BkDyLyqPbVZSQ8DcEMfQiQ+9F+DbOJ6/u8eV1
 67CdNHwsmBZs9Wurq7tam8IEaLLURW+QAUorKNWeoe486mHGlW+vVaz6ch6w2LiJ+MEib4gufMm9GIJqId6h7nnGmWvRaPsJg434yx8DtDNEQgQe9Mc/VN/v
 y7e71icqxy52lIN69rdGMnUHj/TByg/hTBidWKceEdU=
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 09:53:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253787

Hello Johannes,

Yes, this is fine, but you can't just restore the link pointing to `sh = 
d.expand('${PKGD}${base_bindir}/sh')` while it could have different 
locations. Rather read the link with readlink and then put it back 
(similar on line 507)

BR,
Andy

On 22.12.2026 07:58, Johannes Schneider wrote:
> busybox ships ${base_bindir}/sh and also registers it with
> update-alternatives. When busybox is the last sh provider, the
> "update-alternatives --remove sh" in its prerm deletes that link, and the
> package manager then removes a file that is already gone. opkg and dpkg
> skip it silently; rpm warns, and log_check reports it for any image that
> removes busybox, e.g. through ROOTFS_RO_UNNEEDED with FORCE_RO_REMOVE:
>
>    warning: file /usr/bin/sh: remove failed: No such file or directory
>
> Put the link back at the end of the prerm when it is missing, so the
> package manager removes the file it owns.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
> ---
>   meta/recipes-core/busybox/busybox.inc | 10 ++++++++++
>   1 file changed, 10 insertions(+)
>
> diff --git a/meta/recipes-core/busybox/busybox.inc b/meta/recipes-core/busybox/busybox.inc
> index 2ded1af74f..9da49cfa6b 100644
> --- a/meta/recipes-core/busybox/busybox.inc
> +++ b/meta/recipes-core/busybox/busybox.inc
> @@ -453,6 +453,16 @@ fi
>   
>   """
>       d.prependVar('pkg_postinst:%s' % pkg, postinst)
> +
> +    # update-alternatives --remove deletes the packaged sh link; restore it for the package manager
> +    sh = d.expand('${PKGD}${base_bindir}/sh')
> +    if os.path.islink(sh):
> +        prerm = """
> +if test ! -e $D${base_bindir}/sh -a ! -h $D${base_bindir}/sh; then
> +    ln -s %s $D${base_bindir}/sh
> +fi
> +""" % os.readlink(sh)
> +        d.appendVar('pkg_prerm:%s' % d.getVar('PN'), prerm)
>   }
>   
>   pkg_postinst:${PN}:prepend () {
>
> base-commit: def7a72e6c33688619f567049194f6808b5849c8


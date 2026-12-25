Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.31771.1798225474341084975
 for <openembedded-core@lists.openembedded.org>;
 Fri, 25 Dec 2026 11:04:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=V3qGHD9Y;
 spf=pass (domain: gmail.com, ip: 209.85.219.52, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-924840cd8acso28795236d6.3
        for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 11:04:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798225473; cv=none;
        d=google.com; s=arc-20260327;
        b=hbcNy5+rrjqspU/BQV9OC6bdEPMsKJ/uEobbMQiz9ZUBmhPX4EkdyVEAT/2Dd2DvAn
         Jpq5scTr7H72p1AsvYIc4a9Qh/UwHy1+AsLcJdRnaeVo34DUH+8sqc8Jx0gREVg+SSLJ
         vAuNlv3/3+YbCViVGm0ON3DTz3cDGWwyL5zX7wJ2ETcMYIi+Z6e2MiGpjI5kjwo1bQ/f
         PdzZaZEglZnifomXtfTnu3KEJWxmWSRvFaphiM120eIgRK2RcO/zIMyhuOqIoU1vS3qy
         298BCLuYk5qTrRZYmijXmcPnJXsQjHzg+oGPyHdVhtq3pCcDMQcxND7su9HBvMhOpk+e
         mIeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gbr4fiZJLljyK2QuWvsWiMlB6b5KY4SGcQP4ZOF25f0=;
        fh=zY4xecahrJR45WilRNvm+otfCt3QgiiUb52QF9W8xWM=;
        b=NZRln5bCbiV4Yn65t/gI/Eb+JMr38eiaENj+OnplNqvuhNenK1mq/t6uM6eo0nCqI5
         Sn9TFkHrHFSEdeFBYH/vhOf+7Jtleg2BNq+CbHxgzmZuGfxLsfidVQklUj9LbWJlTkLe
         7sITZw4a6QJAtDG/ydp/2V1gWx8RacApvlC+TKKy5LVkUPhZDANiMd9nB2hDqE0hFNfV
         VSCPPthTXuOZ13TEhg4pe9aVIb3AjF+Cy5evnuVtfbFi8rWpJh6ijF9izrXzQBMBi8A4
         vFgcd8S7tJrQksqBBEihZLMpx2k9XFCjmfXk7nxMoO2uGVIV8NOZzXQEYTPdiDkVE/Uf
         PBgg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798225473; x=1798830273; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gbr4fiZJLljyK2QuWvsWiMlB6b5KY4SGcQP4ZOF25f0=;
        b=V3qGHD9Ymxs+rnVsUXyWiZYNZkqgA3azjCxJVjOFQdHShj6l0hCk16eYfItrdPqWWX
         Oljd0ufAiMaJoj7N+tPVh5PcC3cVu5SRqOc3RHLI9Jgdn21dIdMsyvvDuehaSA4IFbpB
         BREHIW5GQjdIcmCPuuPS5fcRtOu4auE6T7xYymyasE3w5dwSyv195EDrVPc5qWNEIuYR
         astHKqJYn/TLjt7ZzYvuitYmcrdaicCNCpjp/uEe4pmA26VQZw8WfC5QbB1hhNp7bEbL
         MTjIpwizpXaCMAVMMrQNlruDlOydKKXiJwXOfhfngSY07jQ7/0paupPyoSQ6c92c6MwM
         vSeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225473; x=1798830273;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gbr4fiZJLljyK2QuWvsWiMlB6b5KY4SGcQP4ZOF25f0=;
        b=hyyPcrPdHqQu9bZyr8GCdcgg4fR1qJi0ivS/E5PR5ppxhEr9/W4G5X+Wv1Nkop+F0L
         dXvPXPfWFyEBbkWcTwlPI2ZuMcwViPy+2eEd+gHEdBiujII391z7/0njEsKSxhcPO6mN
         cU3lu01uBSZUhNE1BsGrVccnZTciIOvqvROvZWbDzgtzeDoO61KM/xP2xGegQeLBMBku
         R+WR9Ga/RXjG6y+bWknNas8v4IFhQPLwG1TiIbiPRuca05KU7tkJNgxGLNs2nVnYSO1u
         GeDxKK1U8glvjXf264YX5efwNxaehsq+cG4ZASZmW2vxOk1hPAjjcoU6F7hXQsE//BWu
         VDTA==
X-Gm-Message-State: AB4q+uHwS0AmI8Z0zfp2A8CELS31d2XIWaMfKc2Z8DhfvVkjrE318cop
	uAepPfmM/lEg7BafSNlzCb3v2dSyBNY4ieoGE33zs3pTeCEay32CLMUrPlWhQvOGtBee3Burouu
	1Y+0UkDkU0/33tm3kAgtNTdbbvwo/4uA=
X-Gm-Gg: AZFdTZc51evaUlb73lyt2RxWSchrCKWOFpZLYP2a07+KOWh9QZJHkuIWBrcHmqHj6N3
	t0GP+0anjDWQzBjVzd5c9ZIie4hDZmbars0hjh5Ct6LHtTLnHJPSKINrjd6CGkBoQo8SRMjNdSX
	Gyr+I9TJoiGdWB/ZUjQ4hT5L/ftxLLdhDLAv6xvz+vczpna7JvTY3Zq8xqelY5X8EnH4h1quiFP
	9VsW8CB22DWKiOPDP6H03cEa9SU92szH3mZnNRCzxoiyxNTOaBgHfpYq+vJSnkxjZnzw7wy4TZr
	gGkIP9mP4nYHvFfaY+yJPOokmtyIRX8FqdXGU0Y/dY4jdb6w98B/MxW/WRywPbStoXxrt83b0kF
	IRX2z775+rzU5CWKe8FuxJ+o56xdugX1YGxT8X2uw7iteC2EA5LTACQdMD9wK127fBqTz+rVvV1
	7GI2GZ7lUBNRPE01sz0ES3rn5Dy/jVdhQ6YdRvH3gxmGaWZJL6nCI=
X-Received: by 2002:ad4:5cc9:0:b0:926:6023:3344 with SMTP id
 6a1803df08f44-926602333fdmr76254656d6.49.1798225473403; Fri, 25 Dec 2026
 11:04:33 -0800 (PST)
MIME-Version: 1.0
References: <CANNYZj-cQHSZznBmEf6Qx6BLpG5V-KezEDWvtXx9x5ODx=uF=Q@mail.gmail.com>
 <20261224155035.4029336-1-zijun.hu@oss.qualcomm.com>
In-Reply-To: <20261224155035.4029336-1-zijun.hu@oss.qualcomm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 25 Dec 2026 20:04:22 +0100
X-Gm-Features: Aa3M54qk5MeLcL8x19jxGliYoCwSLcJbNQV9u2cL7VdHg8ZPqLHcoVRKxHaiFQQ
Message-ID: <CANNYZj8Rn-xeqTSpT1UVw13DkV-cQc5VMYpuG+-=cNVsUBdSEg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] bluez5: backport test-runner arm64 support
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: openembedded-core@lists.openembedded.org, 
	dmitry.baryshkov@oss.qualcomm.com, Zijun Hu <zijun_hu@icloud.com>
Content-Type: multipart/alternative; boundary="00000000000091805a066379fee0"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 19:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253674

--00000000000091805a066379fee0
Content-Type: text/plain; charset="UTF-8"

On Thu, 24 Dec 2026 at 16:50, Zijun Hu <zijun.hu@oss.qualcomm.com> wrote:

> oe-core already ships test-runner.
> It is the cornerstone of BlueZ's automated testing: it runs the various
> functional tests and testers used to verify Bluetooth patches,
> including in BlueZ CI.
> This backport makes it usable on arm64 machines as well.
>

The problem is that we need to draw the line somewhere about which patches
are okay to backport and which aren't, otherwise everyone would want to
backport something that is important to them, and overwhelm the layer.
Also, adding recipe patches is not 'free', especially big, invasive ones.
They are likely to cause rebase conflicts on version updates, preventing
AUH from sending a ready recipe update patch. They are also likely to cause
rebase conflicts if someone wants to add more patches on top of them
without updating the version.

So where do we draw the line? Security fixes get a pass. Patches that
address build failures, or runtime failures in core function of the recipe
or in recipe ptests also get a pass. The rest is at the discretion of the
maintainer team (and ultimately RP), and I feel that in this case the
threshold isn't reached: no one else is needing this, and for the purposes
of your CI, you can carry backports in your private (or BSP) layer until
bluez makes a new upstream release (which they do regularly).

Alex

--00000000000091805a066379fee0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Thu, 24 Dec 2026 at 16:50, Zijun Hu &l=
t;<a href=3D"mailto:zijun.hu@oss.qualcomm.com">zijun.hu@oss.qualcomm.com</a=
>&gt; wrote:</div><div class=3D"gmail_quote gmail_quote_container"><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex">oe-core already ships test-runner=
.<br>
It is the cornerstone of BlueZ&#39;s automated testing: it runs the various=
<br>
functional tests and testers used to verify Bluetooth patches,<br>
including in BlueZ CI.<br>
This backport makes it usable on arm64 machines as well.<br></blockquote><b=
r></div><div class=3D"gmail_quote gmail_quote_container">The problem is tha=
t we need to draw the line somewhere about which patches are okay to backpo=
rt and which aren&#39;t, otherwise everyone would want to backport somethin=
g that is important to them, and overwhelm the layer. Also, adding recipe p=
atches is not &#39;free&#39;, especially big, invasive ones. They are likel=
y to cause rebase conflicts on version updates, preventing AUH from sending=
 a ready recipe update patch. They are also likely to cause rebase conflict=
s if someone wants to add more patches on top of them without updating the =
version.</div><div class=3D"gmail_quote gmail_quote_container"><br></div><d=
iv class=3D"gmail_quote gmail_quote_container">So where do we draw the line=
? Security fixes get a pass. Patches that address build failures, or runtim=
e failures in core function of the recipe or in recipe ptests also get a pa=
ss. The rest is at the discretion of the maintainer team (and ultimately RP=
), and I feel that in this case the threshold isn&#39;t reached: no one els=
e is needing this, and for the purposes of your CI, you can carry backports=
 in your private (or BSP) layer until bluez makes a new upstream release (w=
hich they do regularly).</div><div class=3D"gmail_quote gmail_quote_contain=
er"><br></div><div class=3D"gmail_quote gmail_quote_container">Alex</div></=
div>

--00000000000091805a066379fee0--

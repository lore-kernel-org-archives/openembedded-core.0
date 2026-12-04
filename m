Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8865.1796393533678190482
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 06:12:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=i4Wc1ITJ;
 spf=pass (domain: gmail.com, ip: 209.85.221.46, mailfrom: stondo@gmail.com)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so856050f8f.1
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393532; x=1796998332; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3LtFqd6tz82XL0wAaIO9cQMmMNz6blaF8rK9QDom3g=;
        b=i4Wc1ITJbmEc1ZpszO8tO+/GnVIDPsfYXDUIqviov+OppMSuBnMbM2ZS+eelC+W+oz
         k+bA2ldV959f//lgObJhOmvrQ0a+iJc/XZf9J1miv45vFpOB6YraH+RO4pgUzW7UXtWh
         m1oZf7glVtUXkz4PlkcFvnPgkFhUiurCAwRuOAMqJsTuE2JLIiROAgawR52PpYKbkhgC
         4PEmQV/Rx6893lcGHoAGSj8eJunVrp2LvcFB3mS78maXoTvGOR9XrPv1A4Ct0F7Z43ae
         /ZQk/aehtm3XLdBwvRLQVf8UcwPqHZqYwU+oX14XWoeQ34fgxkMkwQ130yvsypVnctCr
         nuPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393532; x=1796998332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p3LtFqd6tz82XL0wAaIO9cQMmMNz6blaF8rK9QDom3g=;
        b=oAjh3dmF/B/e87N1cU7MStPyQMCyqS4tfmUgiQafnfdhkztQWvPYNkXtveB7INemLG
         V//hLPWx4VhPy6AjGb74KJUiR5wI9r+KZAga6zfBQnisZ7Xq20VtDFlr93rAwGBzxp1A
         IJj0eeYqMPX+zoEEtIMiauP0sdctmwf84olJLbp+aehkGu2kdaeoB0AIY+g2cpsuc59L
         25YUdVyXPgcrD/l5dS3+1nfnGnvEBOLSIo3s9HzAAZthVrYwX7vTfDslsywCMdt6Mi77
         iptEhYMhJ7kTj5NoE7P+/tu3+87vjI0328xdZvfPQWIEEubLs43DcOFXl5sDlooBSAux
         GUlA==
X-Forwarded-Encrypted: i=1; AL+hErFYvRct9zG+lALcaWUmxrkvq46+JQLOHdpC/wzpfyZNXu86rp/mrNmmcYqavB9A4R1VcPYZM6fwI71u4L/C3l+O8A==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGXDiek8Q8GRSlPdWMxWz3tSLjY1TSE7nckf7mn51K6f5psVfvW
	b5u0fPMW+dyc9tw2aiObavE8+SDs+6TfJk5GayAEMI+jYaSC2uCADYUx
X-Gm-Gg: AZFdTZeSGu0tQfGiII6rpQYNXucDHZ4CSg31LLxlD/Z2qIUvbM7ECbRdeCVpC6nwB0h
	eUyo3nKfZyofARCxcgxCarmHcNidFrStFHqGMmExO5C8x1TTH9BEkfxQcIiuQVzrGKpvQceZsW5
	y5l6hCO0vhRQ2ndfc4zU/UlG1lbwdlzc35QhQ3LuHxnxUOEy2OBv0Mu3It0a6sHhw2s9gd+BWcd
	jOEJpsRl7IePhkUidcFDU0Lb9x2nic8CrUP+5YJoXSZH9LTISiiAFr3qL0WGaA26f+LKizkzPFd
	ZQe9ofokt6V7xIIkjXuOvmqLsm39ZfwYhFsoAc9qURzc5gE7ftNINSnG+/0p9MLaDllrJ8C+WZa
	CtEdq0vilgcLbFIv4DczeTd2VwOObNCIctqHYOg4eRn5RPb04Z18aLmAbrNv4e4Ek8pvouxJCA2
	uX9imTkC6V7JkFRDAu0s3k9j7dzrlPFIA3Q42ZS7S9zGp8L1Wcl6pw1eRMf1z63mexyPUZ6O4b7
	5II9EnfJ+oiA+qg/J93NGZ+vxxuy8uKmzZ8a3vCYvB2roXzh1ds6A6kNsgQsvcEC/p1qi1hTkdC
	IO35j8IpYr43
X-Received: by 2002:a05:6000:490b:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4d1ea1d6087mr4713417f8f.36.1796393531999;
        Fri, 04 Dec 2026 06:12:11 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora ([165.225.94.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm5657188f8f.24.2026.12.04.06.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:12:11 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: Yoann Congal <yoann.congal@smile.fr>
Cc: Stefano Tondo <stondo@gmail.com>,
	openembedded-core@lists.openembedded.org,
	jpewhacker@gmail.com,
	peter.marko@siemens.com,
	adrian.freihofer@siemens.com,
	patrick.wicki@siemens.com
Subject: Re: [blacksail][PATCH 0/3] spdx30: fix the source download enrichment
Date: Fri,  4 Dec 2026 15:12:09 +0100
Message-ID: <20261204141209.909697-2-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111173526.3653122-1-stondo@gmail.com>
References: <20261111173526.3653122-1-stondo@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 14:12:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251995
Content-Type: text/plain; charset="utf-8"

Hi Yoann,

Could you take a look at the three SPDX source download enrichment
fixes for blacksail [1] and wrynose [2]?

The three fixes are already in OE-Core master. The duplicate Git
revision fix from the wrynose series has landed. Is there anything
else you need from me to pick up the remaining patches?

Thanks,
Stefano

[1] https://patchwork.yoctoproject.org/project/oe-core/list/?series=53214
[2] https://patchwork.yoctoproject.org/project/oe-core/list/?series=53215

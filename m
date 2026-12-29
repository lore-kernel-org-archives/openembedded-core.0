Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1271.1798508225099229580
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:37:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0OSIHus4;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2236472a12.0
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798508224; x=1799113024; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wMjcDYTrQCf7pujAEkksLKB31GRm75ybBVtNKk24wjQ=;
        b=0OSIHus4VflTrLlG6VSostAE63IcJ3pMkZeIQurqK/Mftwjkg7elRPdpQbC+EyWp8m
         EuO9cdBlO00Wth6uBEglN0wRrPeq2uqo01osQtQHEUYrFp9KvvNyGcd6meLCY4Qrqna4
         JvuPhRUbRXZ2bg8rpp8bGt2QZXjmhUd8hIkbszgyUTsQMotbtsI6kKaCh2y+mNEJCwaj
         VEWRy865MI7D32vjUaQdmbjIsbmshokXmgS+h5J3eHh6960d7Tef4ueIpBpb+FCLqYj6
         M8E+Q9v3hXSmRRAGh2ollnlfF2HNWZZvhmTzEf0m3SxaFm+AA+g4qVo2rExXGMLVYB2/
         VaKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508224; x=1799113024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wMjcDYTrQCf7pujAEkksLKB31GRm75ybBVtNKk24wjQ=;
        b=OeS/l/S3v6AeKPZyRe+3FMQHplLgdEMORr/dTL9RDjWatfssY3zOETeqzXQRqEe/Dx
         NodPH17RV8eksuOJStvZPSvaxTghtMCFhwEmzB9cTKZHphTaj18cZ/dVUWyLYB8jAfCq
         9VlIc8TyVNK4BZ3QZZ0n7xgYlOhs0oUmGYDYeJLjKm/XFKEUP/ClTHzpJclgEeb3lGp6
         oUvweR4SpZTunMotHka3uQnpV9lbqx/f2Jr0mhgH2YusAi0C4PvNs64tNDAFsxs6hWJ7
         vvxs/l4W1wTtfswqZDtrPy+PW47MPMEQuxjrekXiSNbqpm3z7nSTBuBgntuJcJV13izE
         W0sQ==
X-Forwarded-Encrypted: i=1; AL+hErHjH/hjEB753thjnyg5fUPdfbEXSBVwey0uJjjymmLyxDJ7UAbGTxvXMQNTslQYCYx6VJB2+sc8v+aYwwYaOURJcA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHDVmGcGgwV+HeQ0aJozSswjeGQvuj80LO5n7oGPUaB7mMfQmNm
	dPV+yrqrluXw3GH5+cx1dy5W0epM9IMMWwg3tHqB+bIvDz/J3r6xO5+O
X-Gm-Gg: AZFdTZd329o0KNVcEm/ww5/+i8z4vAM3sBfwohzxO1gQ/IBnzUyUrwCMpiYoghiWHmg
	heHSTHl0CzOgYaadNQDKA1yAqYWYnSaOP5D/4EuCmji2qioGmdXto/PluJBDPP7YBiTn+JdpwgF
	YAvNYdzbTBhWQgQsfisNtwKjSlfYFj8saNIiBp7cWCa7ZZgvabMP2ifsDSheEhwQtuHMyuv6OFV
	9AUf4zJ4cjHVUyoaD5d/v7oAv0ZBJyr3BE/BP1hs2ZV2E3XAljd7VutrTTESL7pukjY5bYKcHN7
	zUCWpY6WodZusE5JO8U4ejAH+lRGOfhT5YVRfzH4ouFRlCyYVpC+mJKCgVDvpahsfSV7SfW2xez
	MXWt9632XR7i4b4ftM3K0UJU0Jdw4dVw59IRZPg3GHHQnsFqVxtvygPV93GRRuBGomwE/vNILrN
	ynCJfvxaf5bbondn48QIVPUNYfRdvkBRkJ5Zr9QtZgLYTRoXqn04htQ1ZmyBpPeA8G9Oowk59LY
	BROhjD/MCI0mGqfdzx92Xs3WdWUQc20IKzqUFmOaZh/jMds2lANSBet7DJF8P8aeArnAMvAnmRV
	wjrGI+scMn+gW/QMhlmymN0fsCoihNJD8lQvSC3x6N2e55C7Oi7D0sdeDtN0lZ4UNBy24HGO7JO
	QkPzdQjHvoA==
X-Received: by 2002:a17:90b:2807:b0:3bb:730b:45b5 with SMTP id 98e67ed59e1d1-3bbbb48dd7cmr16019252a91.33.1798508224306;
        Mon, 28 Dec 2026 17:37:04 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm20974305b3a.40.2026.12.28.17.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:37:03 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: Etienne Cordonnier <ecordonnier@snap.com>,
	openembedded-core@lists.openembedded.org,
	Bruce Ashfield <bruce.ashfield@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Julien Stephan <jstephan@baylibre.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [PATCH] kernel.bbclass: keep the sources when do_symlink_kernsrc reruns
Date: Tue, 29 Dec 2026 01:37:03 +0000
Message-ID: <20261229013703.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261114185527.6-1-bbnpreetsingh@gmail.com>
References: <20261114185527.6-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:37:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253774
Content-Type: text/plain; charset="utf-8"

Hi Mathieu,

This was in master-next at the start of December, but it has since
dropped out and isn't in master either. Did it break something? It
still applies cleanly to master.

Thanks,
Baban

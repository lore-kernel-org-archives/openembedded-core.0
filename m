Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19122.1797702976883657625
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=NRNyAc34;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so22495435e9.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702975; x=1798307775; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZvTqGn+7xa74jtMoa52/n1b4IHQ30XrKrHFkBVudVQU=;
        b=NRNyAc34jk9F41QX6dfdFlL7/1+E6MwZDwmszuoth6Z+om7mf5pXqR48v6VzPbXnzh
         CNa7ZzIKwOwfEbLRFwyngir/BXBSspbZ1IArqIgPvinu2gzKVumHa3ZCYYQupFHbwyWe
         C2L+6JSFutaS9zukwwOE9NzlxLcZ9LgLeoSRBKdWdOOAcECjkZYwax5V1zdH7r2PnOeC
         OeFvqbDl86yEteIWPK27S6QTR4j+zBtxqQM542/TKGy69ndT5tNQb/hqI2L+t/Pag88L
         tF7vMtyvUaYwLDN4/MLKAlUbrWhX8KTwLHWcNaYl95zTxcyBMo05ri0+CW4KG3HRBQDa
         4nQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702975; x=1798307775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZvTqGn+7xa74jtMoa52/n1b4IHQ30XrKrHFkBVudVQU=;
        b=HDzd1lwzagBMnbxD14bPiR3TGboDBCxmpeCkDLdb0UWG0/LdJs8wMYyD3rJfqqO5wQ
         5T6xZecpag4lByGnaBMfwTS3uN3eCOI5UMketQi5x98wEcmAFt4URWLlilO4Fn0lxlFl
         LjZ6vAr12HJl4loETbOW8whSbI8lHChgyRGkXMWVRlfVUj0E6VytZQaoDPiLSA8zJLmh
         BSx3OXIyHgbUlI+F6wJw3qpWaeGu7midz0lWjv5RIatB/8A9YPfjS9Kq//m3cqfz+Utw
         aJW/vjrtb1M3GILTKdVDAysqNx704Kk2JeWfymyPJYUruS5U4Y4GAXgEsSnlWmkyDpqn
         Ld2g==
X-Gm-Message-State: AB4q+uGFLldvuIOVYpdlqwyGhjNIQCGPVayEH4RnOi9mXnDD/k8hcEN5
	2ROVDrsFqei7KwOdoTP37tp1pLQmlGd5T1CSuGB0E40W4dM1VoYiAeUbhzkPyz+FJ791BLh+8+q
	50FOZ/aQ=
X-Gm-Gg: AZFdTZeBCWSTZI/LJItBJifRhpO1DSzc+3yE1MYV7Gu31xZqzyu5O6HjMmwvuDn/Ret
	NjHjg1Pdu16q05XpR8LNCfhFKDuBwgP0IGo1r8FUKBwL9wXoKY0adNK0uodSmbV/K6NC/+ZD5+g
	wlqpj+jMLi45r7LG9pjuKSImWTRK7W3eZvRGS8vA3TfumE7jC6YD0PB/60mpJqeCPn36mN7Iyfl
	EUknIPsMy8hGpWGQnghRWSdDDtS18VRdN+rF+pTJ1v/LKO1bfmmCmON9/QiPZqYOKrarhr9OH5A
	5m8eFp2p219vsYX329lrmrIHTRw4ut5v2txKVfKJor0koEmgsxlen2lHbstWQfaVdbEJ73cV5+g
	9DnB89KPUCDYIoKZF5gehVXJ8bfZyXo/6aT63rPZnvVVrqMta2EvBC3BRqLU7EQW76x3nPt3b7D
	hNWpdxEI38nflC9s2z4llgAZOLmYeEKbv+pXpUD9yUt1W3gC+rM8XuIHDn1su9BxUvrtom8BOdY
	ixrYtcd1Kq4vNl39KZ1RxHDo8q9UAss/8xICh+44MLBTX1zsOs/OSuhybnlkbOdWDZVzF+yEXBs
	ClmaL2a8jb3j3zA9YSVEkI8wal7Rh0vj5TaoosywRIvqy4bjN3pKXnMiIuts+UEBnON2PcjLgc6
	Nn0xxOq52//UKjR9ae07kqpjnvyv2pUByQoGshYp/U+LuK9iBpA==
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr39349995e9.11.1797702975448;
        Sat, 19 Dec 2026 09:56:15 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.15
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:15 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 16/25] scripts/install-buildtools: Update to 6.0.5
Date: Sat, 19 Dec 2026 18:54:19 +0100
Message-ID: <29b2a36ef2689bdf2aff515de251baf96960b61d.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253398
Content-Type: text/plain; charset="utf-8"

From: Yoann Congal <yoann.congal@smile.fr>

Update to the 6.0.5 release of the 6.0 series for buildtools

Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 scripts/install-buildtools | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/scripts/install-buildtools b/scripts/install-buildtools
index bc044f9b308..5be4411ba15 100755
--- a/scripts/install-buildtools
+++ b/scripts/install-buildtools
@@ -57,8 +57,8 @@ logger = scriptutils.logger_create(PROGNAME, stream=sys.stdout)
 
 DEFAULT_INSTALL_DIR = os.path.join(os.path.split(scripts_path)[0],'buildtools')
 DEFAULT_BASE_URL = 'https://downloads.yoctoproject.org/releases/yocto'
-DEFAULT_RELEASE = 'yocto-6.0.4'
-DEFAULT_INSTALLER_VERSION = '6.0.4'
+DEFAULT_RELEASE = 'yocto-6.0.5'
+DEFAULT_INSTALLER_VERSION = '6.0.5'
 DEFAULT_BUILDDATE = '202110XX'
 
 # Python version sanity check

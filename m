Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8839.1797647128659115133
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:25:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ppPVdW4x;
 spf=pass (domain: gmail.com, ip: 209.85.222.180, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c71ef500aso189916785a.2
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:25:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647128; x=1798251928; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9RYuHezRl0iTNHBYoO3rXkzXW1ySpjvGgFkC85Yd/2k=;
        b=ppPVdW4xxVQYhP7+y18roO/Kix/J/DJKa4TeGQydwV8L8c34WxZei1d1CKVfWBL6Xc
         wzm6BiWOd7PSlH7lSnLdpW89p+xeRQHqIPx6BhX4JXSxV5oHyAmD2y6aWJ8SVxGBYWCj
         4ZtOMoLoGZEPBoQwlEXh0It6DmDy96XxR5NJNzAWX4462mtYThJoN7v2VBeXbzNmWRvy
         Vmwwom7OcmCd9HrIXs7GJ3KAJRRf8EUoaipDDm9UEstg4AObc6fH5hZM7Ak11DJwKq3y
         T/iYlWjojzA2vo1jtqhauFWSqcJl6yzTwgBtneiGgdb3dV6b9nY4vhuIeUL8sy9QRnwF
         TywA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647128; x=1798251928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9RYuHezRl0iTNHBYoO3rXkzXW1ySpjvGgFkC85Yd/2k=;
        b=skE93zR5WtGuux9YwR7odsfrFM6R8UlyF/vUnIWOS9nkwNKkfVq1UZaDVIb++MzHGm
         Gmtd1eXoDx/ysAW5759A9AXgVk6EMGwo5sHwvt+BpFYcnXIy47dvB5tIdowlz0IHqVyf
         iqpwTu1teU0eEsbhP7IjZT/a8R6AZ8a5zA7phdajZKHuLa+itkIBAr0FdRNZDU3qQZRt
         rcutTKJIcol8YnVhUa0HQQL6oJuMvNT8pp4F6nqO4az1Wnj0/nI0zadPU7sFDMd5u+C8
         ydGAipsPaw1fDxueRLprLF9NV3yEMe2YaYiM1wcEblDLde1aO3wacGCA08mSi+/bGsPS
         taMw==
X-Gm-Message-State: AB4q+uEUreNwux6Zax2T9/lPgercgijmkWAkXQwG86JJMgQSHHrEYmUn
	5U/pwl/8i5haGneQsk5abF2bwUOnh6xvpJyvqupQ+86j8EwEsHam+4hKtlvwUIfj
X-Gm-Gg: AZFdTZdoXZHiuT5NHl6DGNBNV01DCQ8ONf6luE1zrzmDYkIHrEkUzJQlmQpunz0bTtz
	37rpaNV+xXKziIZudiGq6uJFldukj5PUg39h8wCZv7hdGn+fQfoaAm2JGu9mFD+z8saKRXH+arp
	E42t/Zfz686N4aRn4X55TxIYMgOmPA7CK24oCL/r2kYziMVNQT6Xexs67JCf+W4wOZKRGbaJelj
	Yd4ai7Rrd4Wib2v8AAfTrxI7vUhu6++yYLw69kE5hWduNaiklYS2Qjtl2qiM7hevB+Lkg21hSxv
	rYnNGH4G/DrjCiSdMQgYBv6PeQ0h/NGjg8wvvk46AFnCbvWEUxmGve8JSpn4aQNIZjd8QMEojQw
	da1NVFqkhArsq8y5qqFKIn472+Evj6Z6VH3ONM7vZPz7PiPsfsvbPayi9TwVercOmSFKNON7Zn/
	spbOt1AvcNGXym6uqxWD3n1mdbiyFXZSUq/XW3kIKJCP0CxG42UOkPzu2CIIOY8AkwV3h7jOcTX
	wO/j/tMP+kJud81ZQMh9pr9zums0M5zbs9cvNN8H6TGwb5JiVqA+v9wY8gQiaWqJ0SYGU1M/Twv
	O4/U/SRHrRI2n1wc+x620xi0lx4OPdRcl5QXynAGnmZ/u6frWGHqIyXiGQh/TVq6FOMG4cclhMw
	nRMMhpOi2s++k44AfMbUFK55UvRDnWTxDLfn3ScmlEmE5uV6IR1bqPckp8E45TyxyXH+62/paSU
	sDf5DQU9QdF8AJEswMTHuTBlyPnRlRFj/Zpfb0qJCRn/2Ez/6RNlGYtt+LUwnt+Kz9
X-Received: by 2002:a05:620a:298d:b0:94b:e58b:f89a with SMTP id af79cd13be357-951d9cb416dmr93745585a.1.1797647127385;
        Fri, 18 Dec 2026 18:25:27 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm31687285a.5.2026.12.18.18.25.26
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:25:27 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/3] oeqa/runtime: use modules_prepare for kernel module tests
Date: Fri, 18 Dec 2026 21:25:23 -0500
Message-ID: <20261219022524.3045420-3-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219022524.3045420-1-bruce.ashfield@gmail.com>
References: <20261219022524.3045420-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:25:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253345
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

The kernelmodule and stap tests prepare kernel-devsrc with 'make
scripts prepare'. With the kbuild change queued for v7.5 (in
linux-next as 1b9279a567d0 "kbuild: move scripts/mod target out of
single-build"), those targets no longer build scripts/mod/modpost, and
the tests would fail when building their module.

Use 'make modules_prepare', the target kbuild documents for external
modules. On every supported kernel it depends on prepare, which pulls in
scripts, so it does everything the old pair did. It also generates
scripts/module.lds (v5.10+) and, from v7.5, modpost.

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/lib/oeqa/runtime/cases/kernelmodule.py | 2 +-
 meta/lib/oeqa/runtime/cases/stap.py         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/lib/oeqa/runtime/cases/kernelmodule.py b/meta/lib/oeqa/runtime/cases/kernelmodule.py
index 9c42fcc586..d80d22b37b 100644
--- a/meta/lib/oeqa/runtime/cases/kernelmodule.py
+++ b/meta/lib/oeqa/runtime/cases/kernelmodule.py
@@ -36,7 +36,7 @@ class KernelModuleTest(OERuntimeTestCase):
     @OEHasPackage(['gcc'])
     def test_kernel_module(self):
         cmds = [
-            'cd /usr/src/kernel && make scripts prepare',
+            'cd /usr/src/kernel && make modules_prepare',
             'cd /tmp && make',
             'cd /tmp && insmod hellomod.ko',
             'lsmod | grep hellomod',
diff --git a/meta/lib/oeqa/runtime/cases/stap.py b/meta/lib/oeqa/runtime/cases/stap.py
index d83cb0b2b8..86b242bf87 100644
--- a/meta/lib/oeqa/runtime/cases/stap.py
+++ b/meta/lib/oeqa/runtime/cases/stap.py
@@ -21,7 +21,7 @@ class StapTest(OERuntimeTestCase):
         parallel_make = "-j %d" % (pmv) if pmv else ""
 
         try:
-            cmd = 'make %s -C /usr/src/kernel scripts prepare' % (parallel_make)
+            cmd = 'make %s -C /usr/src/kernel modules_prepare' % (parallel_make)
             status, output = self.target.run(cmd, 900)
             self.assertEqual(status, 0, msg='\n'.join([cmd, output]))
 
-- 
2.43.0


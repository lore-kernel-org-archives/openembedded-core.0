Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2521.1798747725602944119
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 12:08:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sTOlBhPh;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab8092b33so12561745eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747725; x=1799352525; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7p+MbxYGModXB8FeHQgwuo3V13EUCHL0jitBjGBxIBk=;
        b=sTOlBhPh+bGJnSmOGX/j9XBB3JxaYcsX/r6FZwB6nV29wUEBkm9bXVVS2aQvb1oNiB
         FdXoMC/prVNl8GR91+MDRNQZKhpsCzEVA4j09VnM4JrCaJ31ihCvtGnXMnoJEDLYb5Fx
         COgIE9umQWSDom4B0fC4JFql3QRP/cyMTST6+pu9JvrvI9gqdPmOZ92f1aW5JHd0b/x0
         E15X+iJcVaWIDUsm2rKHL6TAnQipg+3WH6GM1nAnmME1s+z4Z76sS0FysW1W+jnN624/
         HKVQtqTCcJ1++IjQQ6YunlnNQDUfP02iRdYhff+xadxQateEvIC1AJR+cbtMoNiWdkQN
         NpJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747725; x=1799352525;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7p+MbxYGModXB8FeHQgwuo3V13EUCHL0jitBjGBxIBk=;
        b=Quj5Pgh25Ti8jb4IpdZ4GG00N47TIJZQD5QvivYgV4aZ/mZBd9SHCyW1B3TaaLX1LO
         ok2JtjjCGHVJOeNPrUBgov9OXC59DMDDvEVt24HaiEICIC4BqeozFYp1dKN17u2C7tsV
         IqovpPg7i28DI5wvksduZBMw6Rw5/ShXIuLLhXYceleJRUQAmi9PZ3UfH01SF8PNPDmK
         8RpoGOZDJ7ksdY8auoSdlGaE8JRRceZdQZXVQ0oYps5Im6JecV+9kJ9Du79K/VNJPHOW
         eWppOmc+E+9kmeEQqZzpkxk3JeYNf+z+llCaPIAFoWBJRX+p1l7cAowXwYkZYkEBq8G1
         77zA==
X-Gm-Message-State: AB4q+uEWKYOIRSQhkIHtkafyvBvvHWJ/vtLDLSxwzu2Si681aor1u+Xr
	YKb67rWGa5n867j3XPEKdBEPquaJhM6oj8fblQJ9Bfk+haPba7OxnrMOXO6fBCd7
X-Gm-Gg: AZFdTZcp7O3cdGHPg7ehFMSYvdmIACgWW1gnogY9PrXCuybk9mz2HNBzWr0Ifgo3fsv
	14dG5uv9IdHW+sDwixVrp3fOWF6JaHx65ZpNTCVW5VhkT+MYqChawvMH5n1I4ggaHEjTN32On3A
	bNcxjxZ1Ju1eGABXkYVA5rjjdKrZlN2y2PjPaGmuf4Mksx5Ngj30ZoJNJ+SA73m+u/aEigNGSSr
	H69eYRFAb0/SR+ADm1UOT+uTzlMid8aie67hs4OrnOnzWTKVaX3RgP0nTScxt3TVd9v1Pqk5Bz7
	gxzSl/1EpqL8BxWCr5YJDZn7ZqyqweYi4COivFQZGU/GEx6A1aBHLrwdGY77Yoya+YCz59R6Gz5
	K80KcGfhRml+K+UF9xaNMovdGI8oZ30GPKQ63Pk2LHq/XNr5Y3GYh1NWZzSJKz4JObXihXiQWA/
	NTOLx2yfAeBnY8ceREAQPxg9jRS6JHX66HlLMOsVrY6tnUYza0ahADlarG19Dniz67J9/i33GjK
	3ol++N/GAhN0s20KO5gQ0petqrLhXI0ZuVCXXtTBjBeqnJZ5oIIdmlBQGU2sPcN6eodaxUvO9Nf
	LfHpSsFfp51qIVmxoHU4uzlAltJG8RRd7Ce7osfDQfsB+1UX0TkBj7H22nYGoNOlobRCQE+tGHv
	xZUC8F+94y5YJixusl7tSDpXVB4RYlGNwxE2ayZ//ARZr+qOj6HkqsbmrToHa7IlmtnM0qr7eKQ
	NovWPVf1Aym+Scvvq0NG2KZBmw7VyUROwzlMfHpclB/3Rder3rVSW0miha9x6NZrVYN17Y0kKV2
	dQH0O8TqKb/QgKjHN8=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr33268411eec.23.1798747724743;
        Thu, 31 Dec 2026 12:08:44 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm91884263eec.1.2026.12.31.12.08.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:08:43 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Otavio Salvador <otavio@ossystems.tech>
Subject: [wrynose][PATCH 0/4] Fix world builds without GI data and on powerpc64
Date: Thu, 31 Dec 2026 17:08:37 -0300
Message-ID: <20261231200841.2851840-1-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 20:08:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253884
Content-Type: text/plain; charset="utf-8"

Please consider these four commits from master for wrynose.

On wrynose, "bitbake world" fails for machines that do not have GI data,
for example the NXP e5500 and e6500 machines in meta-freescale, where
qemu-usermode is not available. python3-pygobject is skipped there
("GI not available"), but gstreamer1.0-python, blueprint-compiler and
python3-dbusmock still depend on it:

  ERROR: Nothing PROVIDES 'python3-pygobject' (but .../gstreamer1.0-python_1.28.9.bb DEPENDS on or otherwise requires it)
  ERROR: Nothing RPROVIDES 'python3-pygobject' (but .../python3-dbusmock_0.38.1.bb, ... RDEPENDS on or otherwise requires it)
  ERROR: Nothing RPROVIDES 'blueprint-compiler' (but .../blueprint-compiler_0.20.4.bb RDEPENDS on or otherwise requires it)

On powerpc64, packagegroup-core-tools-testapps also fails, because Go does
not support that host:

  ERROR: Nothing RPROVIDES 'go-helloworld' (but .../packagegroup-core-tools-testapps.bb RDEPENDS on or otherwise requires it)

These commits are in master since October 2026. The yocto-check-layer
test_machine_world test of meta-freescale fails on wrynose because of this.
With the four commits, "bitbake -S none world" for p5040ds and p5040ds-64b
gives no errors.

On wrynose, "blueprint-compiler: Skip on target when GI data is not
available" did not apply as is, because the inherit line is different. I
resolved it by hand; the change is the same as on master.

Luciano Dittgen (4):
  gstreamer1.0-python: Skip when GI data is not available
  python3-dbusmock: Recommend python3-pygobject only with GI data
  packagegroup-core-tools-testapps: Drop Go tools on powerpc64
  blueprint-compiler: Skip on target when GI data is not available

 .../packagegroups/packagegroup-core-tools-testapps.bb    | 3 ++-
 meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb  | 4 ++--
 .../blueprint-compiler/blueprint-compiler_0.20.4.bb      | 9 ++++++++-
 .../gstreamer/gstreamer1.0-python_1.28.9.bb              | 9 ++++++++-
 4 files changed, 20 insertions(+), 5 deletions(-)

-- 
2.54.0


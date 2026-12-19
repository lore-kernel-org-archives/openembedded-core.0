Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17705.1797697063720402386
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 08:17:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UAsZsSBy;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a43c0b706so4760838eec.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 08:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697063; x=1798301863; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBc87E7oMn7cvsZCuF06e5DluxELeZdvfU1Yk866ovw=;
        b=UAsZsSByog1JBoWQrUZKqG3FVgyF3ifK9Bf5Dd2L2KWJxKI6hCWb1BaqlxcsObyPIH
         mHrLXPyopTgS0AN9oKK2g0I9BqJ2jdL2C27DhL4yIaYoHxeBzNpwWjv55ZzDiBEO450t
         Y8nVdGwT78dlpg2772H3YBy1tRmoast/uzT6kFNuXD+4/Z2usqSl9ETRV1ZNCT85MUW2
         wTlsoxijhDM1I6aQSHq7sgMx22oOf1lR2AWA6N46RMnjhWPJLLcRJn35COo/+qba4zJ2
         ZS/qNvDpXi/RR2lKl/PGpsXHS/+vXyhMVULJiAnhC3rX7fkR0CLDGSiOjbXUS4JfWR74
         VNEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697063; x=1798301863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OBc87E7oMn7cvsZCuF06e5DluxELeZdvfU1Yk866ovw=;
        b=Vmv0wGzhdaNP88cEzTuvebwRFVEHsIkDAW9w+ZiDou3bxLYe6w2w4nFk6rQkUqsCZE
         BUpsdLhslzPv4LGA8qUGe1Po5CLv5ddb6yqPlTbaybS6j9EoY5LaBdcwWKW98cD+ceZI
         09gqFE7MfmEs1X4orKRJa6uxvtH7Bl6GhVD9gX2EwFrrmj3LxIAPRHQzTdRPzARIJejQ
         bxE8L2h4u/uv/d8P5eTGqksGEL6u3a7cQ7Xz74NdWqLjckDnKloyf3cwXqCAvNcHkXRp
         +a7Io+UjlVq5ZKWiTewQhOl1WNqxJYfogMQGiHZOUlV3OcOyCQxzaUzhX3SO5eM6SmxB
         zl2Q==
X-Gm-Message-State: AB4q+uEo6OehduE2K3islW2d32FfX+kulGfEuBQUoaUkRsbBUvl6Vbjw
	DqSm6aS61jTuNB9J1XmZPocmkzlFcnZ1lHIBwl2ycb5pcxp7ULOC3LXhIy+ys8yHaOI=
X-Gm-Gg: AZFdTZcamzA3eKUEPMqOYJk+IrEWXEqxRAwOFda6W6RdTDG3Xhzz+13yfZTeE0MA8r6
	TUQq+rf2QSyouiVUcdERWGll+CzY3XSaPXhWW4utFIUW0anNdrnCRf2XjAa8uJaUvBOGpEEptDh
	QbJaoaONiZBsa/bHPilzAWF6rOCoBm+UWOF8Nd9M/UifNFHKs2hYbeSiJS7Egu/BNN6KzLeD1kY
	CyB8aH3+ROtGFcfengZpmoDBRluTl3vdOXncgh0Bw/gyGypFnaHBe2oyQd0tWR2zInwig5yPI5/
	zd7nOa4Tr5D5iG2AAAJ42i8G6pAh62EE5OtlwApYrLCIK65DU3h5M6bpM8ijYX4ECg/ENaSYGX+
	zw0zOOZ+feauuKP873w7JWZXLfz46ynsIYRzuf9HGeFGCDeGlpWxMEs/v7ll1BoBg5gtaBT1mQj
	BrzA7HmyPiwpDpVOwvlNf0CV+40muw7pTA/CdNR1XEPzEk1/Nn3GwX2XW6sTjdt0Jjd9j5RpnGv
	/KETOqAUotkSAMWegsTS8cFZZd4uSEF1xvgCmPSBSLQiZxfSwAiIY8n0ZdtV3T927AuwCaj5FYD
	2/060wUncIB7AidgPZKr6XxkSKgZOB0/sKJtq18jzQorQfghaKgYj2m4CEB3kUm7QElJibl6Dr1
	ziVtTt9Hl12H5RefCt2nzRaIKz3bzowdAtUg+J8O65AmJQDMKeIbh36VgnKSkSEhAxKVUCccDei
	PzR+IYK+osh9HBkmj7lMrdkEBX/Gjth8sh36ibyyNWd8cat27KhP4kq3xA7vx3VIyzycUfUGPLi
	zDZwCIyi++8XJH289cd5yy3I8VVAmLlnDSM0SDzm01Xi7HBenvKEZ2ngMfyrFTlacUPQ2mufGuK
	YC3iDtTFF3OKExZEeyqgs03z8A==
X-Received: by 2002:a05:7300:72c3:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a99c8bdbfmr2940036eec.0.1797697062913;
        Sat, 19 Dec 2026 08:17:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm7376856eec.14.2026.12.19.08.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:17:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Kai Liu <kai.liu@processmission.com>,
	Thomas Perrot <thomas.perrot@bootlin.com>,
	Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH v2 2/2] qemuriscv: set default PREFERRED_PROVIDER_virtual/sbi
Date: Sat, 19 Dec 2026 08:17:41 -0800
Message-ID: <20261219161741.490571-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-opensbi-virtual-sbi-v2-2-030ff567cbb2@processmission.com>
References: <20261218-opensbi-virtual-sbi-v2-2-030ff567cbb2@processmission.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 16:17:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253379
Content-Type: text/plain; charset="utf-8"

Looks good to me. With the ?= default, a layer can switch qemuriscv to
another SBI without touching the machine.

One thing for the future: QB_DEFAULT_BIOS = "fw_dynamic.elf" and the
RISCV_SBI_* variables are OpenSBI names, so another provider has to
produce the same file or override QB_DEFAULT_BIOS. Making that a ?=
would help.

Next time please add a short v2 changelog under the ---, so it's clear
how Alistair's comments were handled.

Reviewed-by: Khem Raj <khem.raj@oss.qualcomm.com>

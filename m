Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11170.1798127442884806043
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 07:50:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=j/LlrxCb;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=TWOdnRAr;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: zijun.hu@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Vq72701807
	for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 15:50:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VQmwBMyJ4I1
	xEMOoJb9Q7wfBGAvAmWjDac+S6A9n6vA=; b=j/LlrxCb5Iy7vYqbBWu+MVlGJsr
	Jffz7fv9+Le9ZIhUiP4lrXra1fWQgGhGs407yS+O5+CSlPLgFVce2YlawmwKtc0F
	iWiHCQ34M0I3HlM7yLZ+jPHZ3/0nno9JX5E+NlSrQSRJtvBkn93rbCWTp15d0Mk3
	YJyWSJQj3dnSRfSR5b29dJ1mHrtWHw+TtefmoAlQm2r90Aza2PQTVTi2RfqcWsXV
	rt69Xw4Tl/nSnlnj/DTYrMy09INvaW/m078idyJVnWCc0qZBgHaRcxNth+mJP2G1
	1kLVaoP8jtijoMMKPiB9C6Tyn6bp6hB4/6cKsuzCsIamen3Dwams6FQd0vw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndguep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 15:50:41 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38711d03e80so364699eec.2
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 07:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798127441; x=1798732241; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQmwBMyJ4I1xEMOoJb9Q7wfBGAvAmWjDac+S6A9n6vA=;
        b=TWOdnRArNK38qEqvhQDDYnYRF97y9tS/wTM2U6KRteAg2BIGMvhVg5cuBHBpjJUlP4
         9425S3ybZwVpHT70wwkJ4z3JnQfPE79mM+PIZ4jgfn69ueWCk53DYFbVbgS/fnWeiFYM
         DdCWQ6ibIZDj5Tju+BS8BNcjZf83aS52RiWU1lziWw/bj6LMSAEHugN8/uKhS1XAoXpO
         jIV7tq4pmpA+85Sc9CANg/SVqUDCiyD3BDBhcv15ycpIm/RcIGm7KRsw/dIFqX30AGoo
         QgmLRx4hMR1RNNXZIhQzPKLiMnrOCGUDBFfasUCxMEayqEIgyTzJgQ9MyJkxVTT4BEEr
         qCcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798127441; x=1798732241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQmwBMyJ4I1xEMOoJb9Q7wfBGAvAmWjDac+S6A9n6vA=;
        b=Ftf//9M69TLiMpafu4Md4whCI+UYkrVAWyYeRe/fBHGYsTnwHSBkDWGuAJ+WwmHdlS
         EBy4Ju94glTRX1+DQXxpQiuPOQCqRKfdXqFQRTMbbYHufyCb4uzohbd+8MUcs13ZM8ie
         EgOnrP2B1qEW4SdH0sibhoSaonunXxJQh5B+zdvSDecFznX+VTrU4v4eqjBn0IzVPOK4
         9yfpdAR44pKb0KPXyc+NsN6U5xAey6Rz+QxYTDdeJPjC61KUvMe7B/xpGjBJsgn6UBzD
         s5Yc0G1QyM7BPEgjtEDzZ+eQfOylYwPEGcQqjjKUv2T96rYCMHuh/6f8ny+objeZqOWZ
         +GDQ==
X-Gm-Message-State: AB4q+uFtEYI7cEuEqUSebp1IKeVXF9PB8bd9oHzCaZJri8FnKcn7+nHc
	BzzOsIBpfgk8X3YCEVBjzgq+DjhtZsuYEvHhRqe0BYvPNSrL2HW8J8it9s7pRi83+YrbE/mTWEP
	oambMsNm25SH6l1PImqiIj+mBXNDiiQVl4w5ZI3yMS+5oEDwH6Uz/ZkV6Ngnb8oBJfdQIG0VQry
	n9KFBC9P8=
X-Gm-Gg: AZFdTZf22M688/qHTHuwIm6nOp1XTwEz1JU0IBbBnsy7NPIUmYV7N7PzeSqNGcVgPDH
	n3mzWOkeHoLwsIuH8UYBKMK0N6C3mnDLBBAssDwSJDV9HWbAOnZr9NjCXVjL+7o2uVlU/gMQCQJ
	ydBoXsZG4sG/FpVZUhiA/pjabj5JCQpBejnODqKAiLZ5GC7Jr8zc+ReIpaQFMItONaJW12SIHMr
	A4yi0GCbjfDhj427ZxFIvYrUQDrLgsvhKCH3uaE+F2r8afNC7yQMRzwo/9RMGgPRLKv+xRcvFth
	UJAgsXRBCLjk9WDcjKCIR1jt/d69uNfg8FoWI3UHSbGaDWExnYJqWItGDi5ss45ldzEk7BDRmTN
	Ewxu/BmS+/IE78nsLjBNWyMMWOUo+9mlLzy9p1TIbVzDLF6YznbRvv8rFgvcPJ8NsQ30jV9BPmS
	t6JCZ5RoM0lm+WAfmdH04UKfn2viRvZxg=
X-Received: by 2002:a05:7022:b150:20b0:1b7:721e:ec15 with SMTP id a92af1059eb24-1c9afd5b5a5mr10954804c88.0.1798127441100;
        Thu, 24 Dec 2026 07:50:41 -0800 (PST)
X-Received: by 2002:a05:7022:b150:20b0:1b7:721e:ec15 with SMTP id a92af1059eb24-1c9afd5b5a5mr10954762c88.0.1798127440513;
        Thu, 24 Dec 2026 07:50:40 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm53257101c88.0.2026.12.24.07.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:50:40 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org,
        dmitry.baryshkov@oss.qualcomm.com, Zijun Hu <zijun_hu@icloud.com>
Subject: Re: [OE-core] [PATCH] bluez5: backport test-runner arm64 support
Date: Thu, 24 Dec 2026 07:50:35 -0800
Message-Id: <20261224155035.4029336-1-zijun.hu@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CANNYZj-cQHSZznBmEf6Qx6BLpG5V-KezEDWvtXx9x5ODx=uF=Q@mail.gmail.com>
References: <CANNYZj-cQHSZznBmEf6Qx6BLpG5V-KezEDWvtXx9x5ODx=uF=Q@mail.gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2MyBTYWx0ZWRfX+67woSBlGifD
 R/yDZAJUls9YqxbaMZvDxLxZ3g1ylVbF0FqB3wHOT/OAzILPWcJGGPPqvoWvPhSAGMl3AzYTxxk
 /WHHp9M5GpQL681+36FyNKq64Wxw36o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2MyBTYWx0ZWRfX2qfpecj8vryY
 QiAl9I6TxtU3Wq20Tp94MEHoKW19RdFpLC5mndAcradUIZzgdGfHGGYUT18/z5GcfZYrorVaf6P
 NKLZYpI6I1F91CfRP0HI16Lg8FnH47mxiWsxlfLyZLl3E0nxltlMUeNoflqUfKTm8yXaYD9UeTh
 BbIsGt2F4Nafj3Krae4T6c1mwZVY8NcyLiKfzp9BuBTnSpEJspC2w0aHJp45tgdGmGkqJ0LT1R0
 NU+4aQ35LDBUFfexYIkmvGphrq/LKA3V5RcWt2jrVY+IhRZD1HPxjUpTXGEiuy6SULUkNRsqtYB
 B2T6LfsrR16UvzRsIs7asmROJv/D80wMsIHw56pSpls+KkUHbB0uFpmD2cVIIUhuCb4+qGx68qP
 qd6WosyKjOmR8ieJYOoJScN+l7PiNgwERcy4nq9KJJBzSXc59N7tLMaEMb56KwOe7UAjhJ29ntt
 BhAIMxHcFMK3gWfnQJg==
X-Proofpoint-GUID: ueJfsKGPX1b99FGZINGegZX9WbiIexnV
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2d3f51 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=RfZKdDTRkRUQ0sUuuoAA:9
 a=zZCYzV9kfG8A:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: ueJfsKGPX1b99FGZINGegZX9WbiIexnV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240063
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 15:50:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253655
Content-Type: text/plain; charset="utf-8"

Hi Alex,

On Wed, 2026-12-23 at 11:25 +0100, Alexander Kanavin wrote:
> Does this need to be in oe-core? Why? It's a specific testing scenario that
> Yocto isn't using, and any downstream users can carry in a bbappend until
> new bluez is out.

oe-core already ships test-runner.
It is the cornerstone of BlueZ's automated testing: it runs the various
functional tests and testers used to verify Bluetooth patches,
including in BlueZ CI.
This backport makes it usable on arm64 machines as well.

Thanks,
Zijun

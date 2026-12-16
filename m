Received: from cpanel10.indieserve.net (cpanel10.indieserve.net [199.212.143.9])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9869.1797426474394120297
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 05:07:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@crashcourse.ca header.s=default header.b=B/30pu2M;
 spf=pass (domain: crashcourse.ca, ip: 199.212.143.9, mailfrom: rpjday@crashcourse.ca)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=crashcourse.ca; s=default; h=Content-Type:MIME-Version:References:
	Message-ID:In-Reply-To:Subject:cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
	List-Owner:List-Archive; bh=VRpSfh4dSuQ2vUfl4GDetHbjWXHvTwbi0zHE777f1JE=; b=B
	/30pu2MVjQErCR7CjlyaL0RGMo4N/5cttFYsM30ixHWLLYyM/ZgGY2KAbVC93Vp3ahZjD//7EK2/g
	dz5aCbTmtdTRgZE5BDmGbhdPUZbKLwhSAAqqrfHFZLFBH1th1sQ4LsHZ0hkRxwwiJUWkoUVQh9RkE
	VH9lrzNH8EvXo2xCzaaroB6DMFYkYn8smG1x37/6jTcC404UMUzS6zVsACevY+KZyMpsGqaXUE0uV
	N2W/gPrw27utYciMXy2RRo3rXkaT+fzml30BJC8OnT4Ei5ULCwTBGDSwdgAfDgq0ORIlyjInPDiVt
	ABj5qIs1qHFqyg5ImhPwgaW2bnuFFbRTA==;
Received: from pool-174-115-33-180.cpe.net.cable.rogers.com ([174.115.33.180]:53688 helo=sheena)
	by cpanel10.indieserve.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <rpjday@crashcourse.ca>)
	id 1xdojY-000000011nO-1gjo;
	Wed, 16 Dec 2026 08:07:53 -0500
Date: Wed, 16 Dec 2026 08:06:05 -0500 (EST)
From: "Robert P. J. Day" <rpjday@crashcourse.ca>
To: Antonin Godard <antonin.godard@bootlin.com>
cc: openembedded-core@lists.openembedded.org, 
    Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [OE-core] [PATCH v2 1/2] meta-skeleton: add an example
 selftest
In-Reply-To: <20261216-meta-skeleton-tests-v2-1-1b56be1fb808@bootlin.com>
Message-ID: <8e2cc01d-1814-d645-18ee-09bd56cfc135@crashcourse.ca>
References: <20261216-meta-skeleton-tests-v2-0-1b56be1fb808@bootlin.com> <20261216-meta-skeleton-tests-v2-1-1b56be1fb808@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cpanel10.indieserve.net
X-AntiAbuse: Original Domain - lists.openembedded.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - crashcourse.ca
X-Get-Message-Sender-Via: cpanel10.indieserve.net: authenticated_id: rpjday+crashcourse.ca/only user confirmed/virtual account not confirmed
X-Authenticated-Sender: cpanel10.indieserve.net: rpjday@crashcourse.ca
X-Source: 
X-Source-Args: 
X-Source-Dir: 
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:07:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253104

On Wed, 16 Dec 2026, Antonin Godard via openembedded-core wrote:

> In meta-skeletin, show how layers can add their own selftests by simply
          ^^^^^^^^ skeleton

rday

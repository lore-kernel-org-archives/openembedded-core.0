Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3280.1797392609628751950
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 19:43:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=H2/7pkHk;
 spf=pass (domain: gmail.com, ip: 74.125.224.41, mailfrom: colinmca242@gmail.com)
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-680abc553baso5871d50.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 19:43:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797392609; cv=none;
        d=google.com; s=arc-20260327;
        b=TfQhEeWH/JxT0RK9i5pEeoI+WhpA+22/lopBO/MC0YuuWCKrpZpZYw6gcU00lcO8IK
         6L+nwKlKIVIk03fZWf6hHlItmaUS9p7oE8NjFJ+ZxydoXKhECn6zv4oEVcMZFPAVaO3C
         USyHlrYRq3U9F2Yu2iwYClZCyPPPaFOd5Bq6gKya+czDC49GbVTk0m655foWySWTdS8H
         M2F1V1FnQHHxdCUphWDGreMI1uViWQQ/BoJUhc+oujB+bV2Zkzp5Jc8Ljm9qCuyWZvN9
         4amDYhdTTIY1ty8lwQuOVdZVSm0VoUVywXjBDlM72sZu2/YVYAqNyY22izbTNNNEaZzF
         rHGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BQ8EvQ3FqCTSTm5dx3AB40DRhie7lz1ejZTR2D/UX2Q=;
        fh=UxP1HceJM0T1LJz3AZ4pRYR3KesS3Uwc4ek1/I2Z9pE=;
        b=swwAs8ZQUeRyJJE/jVIhqIHLGKrhNfTGgtF0+PaLmpfqC5rRTi99Jz5DPNN2XzXGoU
         TTnZC4DdPtrPZo6YjRJwr37ULgTSbkkJDBpnqwe+w8l3pS79kECFTlDC8R9D8qHv5Utd
         20kIYqM6fdcaKhBlOC+ZPfkh/tF1KbYRzJLjeiaf2T4w2hLZ0KP+ZmudkabvziHx+kY7
         1OpFgEYdLDiDyM8cuX+E4kepAqDP4CCmQw84t+itwB0XAmbkUxUvZRI5MuTcYf0Z934p
         gSzIY8NU3BCrpSYjuiSU2TzWoxhI3fxLvlgSfcGmQZjQ86fWSecfLwVfs4Yluk4uLZuL
         9oJg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392609; x=1797997409; darn=lists.openembedded.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BQ8EvQ3FqCTSTm5dx3AB40DRhie7lz1ejZTR2D/UX2Q=;
        b=H2/7pkHku3I1UcqFpxmUV+/OhidBkGZyey4JIi0252O2EIufQz4Di4zd/BpxqaGvYH
         BFFhBFudMptDR6klcefgb9UAmyULTwU3yugChmCqv876h7/z20mUWrwbyjE7QJzGkZAb
         oXxmhAyiuk2ByapMmxf6qwF2C6wrAD+V1hY8VxZrwcmiYOb/mJpq6lkQzU2dpvaxnLHS
         wAMdXDnmg5yP9E3QJ/RcbqzCYZWevOBlb1EuDgPcUkxxSihLWPTxqkeonAvME8qxhUEH
         IAgsIwCXOPm9CbbCvRECysabEjz/oZmyD+v3eQbXHETbbk2DW5Wfln5quMbWd+nXgash
         E85Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392609; x=1797997409;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQ8EvQ3FqCTSTm5dx3AB40DRhie7lz1ejZTR2D/UX2Q=;
        b=jRnmmHesf4WweHToMUjhZfDqdP1Ppt36k+LJ9V2LK1Gx44emVicm6GV0akzLTGs92R
         QRNiUsor2eU59NRfE6h1wy7Iq9TrXmFSPSls3hBW09OQWtDM2pT3ciHNyzc0RMjbnejG
         iSrja2MUpf07N+tKZ+0ptvZ55+PviVQdztc+D4m6AI0NFqYLHW4Y8g3Pq8uQZ3+TBztA
         6tCGhHP8pnP/ulH/aPBHTBYGIbhpZSso84SV3zb7PcVYN1cwaSuz68B7Ti84ekAdImJH
         HCIkzw28tK4alEkHSMKF/F8wwY3CH4iHAyXb/QSHWe/YaEaAb/nc9MyaEgwZT4S3SiQ4
         SgKw==
X-Gm-Message-State: AB4q+uEsFrdbOonExAdO4ynKoZsmUiwpSsuFD3ql32bVcV24cpD67ZKx
	egb6yyZ+m+B2g0l9MOtV/5eQf1xgVnlitPsRnab/SdcVK4rex5l+E67sQmhG9H8DBVOkHXRI2n0
	ocmqM3SKlgCdFy5xj6TCYdycc9w/bT9aJHLwJHdc=
X-Gm-Gg: AZFdTZdKI6nS23GNvztyjRa6Wwu2DNYHMktJV403/1WrOH5o1XlyJKLU7h/gdTG85y3
	3eLBqLcSMqjKLPMtvXRveuGZ0iPoCN9k2s5hTGz2U3cFfwOCZhfEqjcoecvhQ7w8VZHiKsdjJ9m
	ABLOEazcM3Z2jh5Tm3sMx+tvrNqQ2M6iBATtfvGk33SEto/7wz5ZTkXHQsdpgGem9cA+VCzQFPG
	AGpmmLYhgbeZDB6OSYgJzkXYTuH+iF3gS3QVJ36gVafuca2rJGWXWxan8YVMebsI+V/yYgCzV9C
	LZOUzp1rEPtAHD1Om9mP5WG2aH7AJISPp3oN77Sn86ycJ4F1uj8exqJPcptcRrqtUed6YvAIx2W
	UGWznFnMFO2gNgKzPiXorS24NHhPdzzxL2xo7mYwlxWLw0UqB5Ka2f5h2SWWtFsx/IZkLJCxcpy
	4aVw9kPoUBv/WY/XiTzitW5/UmrM+5LiBu
X-Received: by 2002:a05:690e:418e:b0:67c:a77:3b69 with SMTP id
 956f58d0204a3-680a622c628mr268347d50.8.1797392608682; Tue, 15 Dec 2026
 19:43:28 -0800 (PST)
MIME-Version: 1.0
From: Colin <colinmca242@gmail.com>
Date: Tue, 15 Dec 2026 21:43:17 -0600
X-Gm-Features: Aa3M54rnf2SB-5gf_-gQ-sVqv-TGsWx6dcYeTGVpjaf41UeNOqk7lMSpjPnh0Xg
Message-ID: <CAAyLwgQEDmj5cQAb=WJgUqdD8sefSwsxvZoYYGiwf8=r8N5VDg@mail.gmail.com>
Subject: Don't be on Santa's naughty list: OpenEmbedded Workshop 2027
To: openembedded-core@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 03:43:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253036

Season's Greetings,

Santa's checking his list, and he's not fond of people who procrastinate
on their CFP submissions. Don't end up on the naughty list: the
OpenEmbedded Workshop CFP deadline is December 20th.

Treat yourselves for the holidays and buy a ticket to the workshop on
February 1, 2027, at Silversquare Bailli (Avenue Louise 231), Brussels,
the day after FOSDEM.

YOUR TO-DO LIST BEFORE THE HOLIDAYS

* Submit a talk before the deadline on December 20th:
  https://pretalx.com/openembedded-workshop-2027/cfp

* Grab an early-bird ticket. 75 EUR until December 31 (or until the
  first ten are gone), after that it's 100 EUR. Business tickets
  are available too if your employer is footing the bill:
  https://pretix.eu/OpenEmbedded/OEW27/

* Tell your boss about sponsorship. We're still looking for sponsors
  for the after-event social hour. Nothing says "we love embedded
  Linux" more than providing other developers free beer and pizza.
  There's also a supporter tier that includes a ticket and public
  recognition. Reach out to board@openembedded.org or me directly.

Happy holidays, and see you in Brussels!
Colin

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802957;
	b=QrMio4/D7/aeal7FF2brfpnCpYihcyCX1jlARAS+jVxV89sV1iT35ipskApLbC0r5uE0
	 xXB6Pf+yR0ZRHjdfa6Tgx5d5DiTlUXjabFqo6PqS5ZcqyAmaNg7GoFRDtItfjV/HPUbym
	 xCXCIeyZ1xohIb4eaKd7GIF4w6uuEOH++5/P3MQR29L36WsuEFomfRsGKpb5PS2XDjFl2
	 MZoHdK65AOB016eyj0MY89/oON6VOfsJs4qPtIOWCe+Cs+ZoNUgFHRdHJmWtmBkDZcBZr
	 Foh9T2vw6GMavUoKYy+cjQXUI0WMCzy51BAFTgtabotimSAzHyoqQQ2RwZr/GDbTmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Received;
	bh=D2cYhMARK6IdZMxeOQ+lXEVTSnS2V95sxBFBGoSfrcU=;
	b=4B+ojFBoES9LGEKoAOduHfF/h0zBKLbsQtN/7ywrXzMzy7HwhaZ5F7oG/cIdwIpVD1MX
	 cKqujOsPGHvXDaoUDp2O7AjvxbRudY5m/eVQMl4cDzaROnChkwG7/mjx0klkeujuw6Mji
	 8oU2TPd0cGpgbmIlF8yGbJVniV73N2PSAa4h3MxFOKqQupCKQorbDmpT88VACtBSq4vrB
	 GAsrzpkf8CrD8OSCneGjsawcE2XYLe7BVggErmG31d7e5tj/y9+J9uIFFRacTixI/8qx7
	 +itBNDIauPttnX4AV9eT5haiULbOt6MICgSp8Z5Xp2kjBlG4o4EfiIw6kEz9TLIYB2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RzXvlygj;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8493B606A32F
	for <chrome-platform@lists.linux.dev>; Wed,  9 Dec 2026 07:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8493B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RzXvlygj
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso249217a91.2
        for <chrome-platform@lists.linux.dev>; Tue, 08 Dec 2026 23:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796802956; x=1797407756; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D2cYhMARK6IdZMxeOQ+lXEVTSnS2V95sxBFBGoSfrcU=;
        b=RzXvlygjS0TE2wChJGQ6lMI8uyTydVBUl5Afr3N2U8LN9ePvnLKpe36zeOdjr6g0UN
         WB3z8Yp6VY74kZbcrh2tEPY/6RkfrVNJgQjI+yApEkFx49GTGzzRbokQbir+5i2Angh9
         xeTFyZDOnDiXu+lTkOVGC5v+NIpJjOoMHp4BeACJfuK74qka66DwBHUla0eGgV4awW/X
         7bHpRx1pNXZOgdxWJF+Rgfg9SC7bEk5dOiMqLBQ4hfMh6PISRqnt8yfzUXLMVHVwbSFB
         AtdC+D4xVPJcezlcAFa3ees22F6xQLt1VWYIzptQvgZo0Rjfb+99BjRT7kZ9LAcRh6BB
         E40w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802956; x=1797407756;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2cYhMARK6IdZMxeOQ+lXEVTSnS2V95sxBFBGoSfrcU=;
        b=g2cIx63dzmy+8UpMEAIuMQmkHXEQHD7yewluBb3/nYHhG5cd4Hq+OOdPpxsHUUGRz1
         eih6/8m7iOjJgI+9mieYI5iKTR9iMo6MvXhvVnX4CkdOJ0i0koL7wn5U85eHe/yqQV5a
         2QH4JS96GJVlYsn1qQJU9bLn/Mo+XzS/fQI0QVJOateS879B54itTjAljI9t+bz20fZF
         qya+RK7aFENXAWxMVaYG/K15tD+URRSHKWStOB/NoB60Gnfc7m5kV7dm1wxgqiCBS6zG
         UAuRupEvUivE1L/F/kbBKTYqV5KN9fDm63OADH+QR0fU1yDuD9jdGbp/rZWOmG103PEa
         iudA==
X-Gm-Message-State: AB4q+uEAgQUdleNDo373LeChANXB7u8hXob3+BJbb5r2l/xRv+T8LR3t
	FmVxA3Qu6BhaL0tIWHQ9I8puk+xtE3ee8uaAM2R4ZY7+215Um6mOM1y8K4i/AFDJFA==
X-Gm-Gg: AZFdTZdvY1EDVgrYWeeYV9G9zH6mW+Zqqg38iX/VNL/MJJgjbLIwrwdpJT4G3EkXH94
	M/53+kr4pUzIsk+ooJcILxUrcwtegRPDyxhpMRr2/QPOXWxICaKxZtQnjbBYTKm/p5+UMSZt9VM
	/BykAs647kgWHIjUForydXuBRe1Wot+44M5utFAvEDgDuqDltTyDy9p9Wi2o/P4yjisQdikCQUD
	aSSINqyFIsoOfezSFye+7WerrbBWWG7yF4MOJ77KJSJJG9/xcaiL7zfSLILUgS0Mxv2fZIvQGXS
	dFxgIvTDSzVTaJpH0zEz+oTdhXNbZdGcDTcU7YaGh6Tj49OTqCDbS66S3oSU/aXgforLZRUyyTT
	/rnScVcdmHhSG/cXN5y2te4JxGEVUVo4ti7LuTCt+vWTHRZ4wPDiW3BVCzQRZ4LZ/042DPdrXo2
	n8JOMBFcmce28tFbMkH2chTx2undXWMYIvepWfLN6v19SBiekt0i7GjAq+x9m5GpI65UeBPFEkb
	mvbQnmvxg5YSIEFCBDlwy5A83Tt78S/MS5in0BJEDtdGc91Bz8tWeybmCvqBVwDFz2yVr7IHAk3
	v84mSc3Ptpz13TqCrZnu/XG/sjW0pzRTmGqTRbh0wxTkuJi3QAwbihWyhCltqKUg49OsP0SCJn/
	eIb/lQUe4SHegB0Lg+RmECwHYQYaHDs6gT3grydW9t8LnHk6UC7UT/h1t+Sg5ACMwTwktRJSdW4
	FeGkAxGQPvQuyGCusODDlt9EZynY8mFOR6
X-Received: by 2002:a17:90b:1f8e:b0:3b0:a7b5:c046 with SMTP id 98e67ed59e1d1-3b86f7529a5mr2497318a91.54.1796802955170;
        Tue, 08 Dec 2026 23:55:55 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc2760e3sm1191046b3a.38.2026.12.08.23.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:55:54 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Tue, 8 Dec 2026 23:55:51 -0800
From: Benson Leung <bleung@chromium.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>, shivakumarmar@google.com
Subject: Re: [PATCH v2] platform/chrome: cros_ec_typec: Re-register cable on
 late SOP' discovery
Message-ID: <CANLzEkts7y42ZXm+YqM2MvRqZuXSWhzSpope_PYvje+vfrztdw@mail.gmail.com>
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
 <20261207074915.918809-1-shivakumarmar@chromium.org>
 <axkGfaoLRS2avq39@google.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="emE70W35k918i48U"
Content-Disposition: inline
In-Reply-To: <axkGfaoLRS2avq39@google.com>
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 23:53:56 -0800

--emE70W35k918i48U
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Shiva,

On Wed, Dec 09, 2026 at 07:45:38AM +0000, Benson Leung wrote:
> > -		goto sop_prime_disc_exit;
> > +		return rey;
>
> Looks like you introduced a typo. You meant return ret; here.

A few quick additinoal follow-ups for v3 (otherwise the code and commit
 message look good to me):

1. Please make sure to compile-test v3 against chrome-platform/for-next
   before sending it out, so typos like "return rey;" get caught first.
   For a quick single-file build test (keeping the tree clean):

   make O=/tmp/build allmodconfig
   make O=/tmp/build -j$(nproc) drivers/platform/chrome/cros_ec_typec.o

2. Please send v3 as a new top-level email thread rather than passing
   "--in-reply-to" referencing v1/v2. Keeping the "Link to v2:" line
   under "---" is sufficient to link the previous revision.
3. On mailing list replies (like your reply on the v1 thread), please
   avoid top-posting and use trimmed, inline (interleaved) plain-text
   replies instead.

Thanks,
Benson

--emE70W35k918i48U
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxkJhwAKCRBzbaomhzOw
wpCrAP98KVx+y+svWisuGoDt+ofZLrcNnHQFYaXYrm2pNQlsGgEA0jM8+sdBgG/m
UH46yLkz2UMRveXE3kZMUvoFyQ5k+wk=
=lufP
-----END PGP SIGNATURE-----

--emE70W35k918i48U--

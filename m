Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901073;
	b=mAC+kCWVLF7TGC7F2CD7Kei+aHsjqZrPJ6TQGetct2QqVKyKkMUoTuvVJCWS5XnkOV/H
	 RShx7Wh6HNVyFQ6SWzJFkE1I4H2flKOsvy9cuOm3cdRVISgjtY2m2Jqbz/6IPFzyfxcQ/
	 iT0lPZr9coUFiWoBjOIzSqA6fgsqXRfEepTnchqLCBU6kLjuY/ExwwSrHmBwaV+VadfoS
	 geV8HpFSpnqkvhuVcrgB++bb5GweyGEZWRtOAPFSlGrLl4BQl3cKf+P2bPEs5w90v6DsS
	 sHQzn0b1LRnozdW8a4cDDWjLHGu+n4zM360Mfyx08NuFTZmc/Eg3dfx0A9utPFUXHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
	b=pMZ/U/ZR2lN5QjPZQGlghs0k6w7baeg2SWyac22MmYUs5r2CuVERCqeZzZLg68EFIA/C
	 T6maZEmf73BFDPCVabCALXb5jJ6Xfz3JD9pTFXxoBPzqLE0f/1pRpsrsnnscdV4HE5Si0
	 IiGvwmGXQzU9gmIX0nK2L4K9y6Huf+CfMUpyuT9966FyupgR7dw+qP1koKAwFv8tueRCR
	 KUkgd5wP/3aNp+s2LMcq5ZYhlBneFMEp6zxOAB24Y5PJ+zmLBbZhmF7wc31qEXj9mSF65
	 6juC/4Y/ZnSu3UlPQcSc4giuVb9C/dKGPpK3pD/hEKAD1Jbg611JupLqfOnY+3SFH0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G2T3wSQw;
	arc=none smtp.remote-ip=209.85.208.197
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com [209.85.208.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC11B606A31D
	for <chrome-platform@lists.linux.dev>; Thu, 10 Dec 2026 11:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC11B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G2T3wSQw
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3afee43bd48so9621641fa.3
        for <chrome-platform@lists.linux.dev>; Thu, 10 Dec 2026 03:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796901071; x=1797505871; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
        b=G2T3wSQwsPb2eLTR/tFIGJrFdFiyMqV56YaYyudfzDnULW4TyE0PvRJ8lPR44Kc6+M
         gY2Q7Z5ioc/cXn76Zyw+CIEPWMFc+O0hiAZ6lOCLXSaxwQrjLqMOVVccB2CgLLDc5oKa
         xZU6tSbHyqiokbP2s8+rS0QhxKHdYWr6HUlB3CggA2adFL2P+ZTyBAoOEsRAUJ2e/csR
         8x1xvHVm8/Bo5dBx/6z63UbU1kVwBCbJduUrAg6UjaVJ70AH4wUTFJElMImYGL2Le6Jd
         cvvy8uWk5xE9hKHgLO11lOtuxOI25uCrn2aaPCQSnB5j/PvBsoxKEtH7nnxamCYdktHj
         Cx3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901071; x=1797505871;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
        b=nhGG9CFigPFfy21FT1LuqYTIKQL67xUtZw4IYkOTmmOaAxT5M50kUZuF2Zi5evnY8V
         NSQ+kUuXCTav2RwtXh6WVFS8Q1FrgeABOcVibW6IH3cZTJCyQNx5Jy+meVPYzp1AQVPI
         c00jonRYnJnZdiLcl+tzKOf4uFeqrShScJUeLb6ozK17glL2W7YLpnalni1Fn+ZDC8bM
         nCP1lOaHU5TouP8yCLK8WlVbd8/XaiaGV0XcFtW2zMHDxx+HNxGJDHjgXK6uJ3ua85ho
         Fg7XbfRukvyq6zZN26oF+mranMlzyJLTYbailS0T+Yry9MRPx1vxDKb+/uiNtFEZ1XSi
         I3lQ==
X-Forwarded-Encrypted: i=1; AL+hErEja9Hi88jD1OTUE7WYoZ4dGULSDIKt09NydIjGeLiFgl1LExAB3vGIbp6cI2emE/6XaCPArca2byykY1rFrrY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFgLR43Dprf9g150/UE6ew92sWRDLpx7op0yEVKKw964gwjVFqq
	GVlVqQlqe/TUCB0MXuMly4oOR4Tza7N5EG2QhVcivbFkodU492nnVC4k1mHd1lXPch1YxMpSufS
	GWJjFBp95cw==
X-Received: from lfpm11.prod.google.com ([2002:ac2:4acb:0:b0:5c3:1975:229d])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3193:b0:5c3:a59e:5f9c
 with SMTP id 2adb3069b0e04-5c3b4b33d53mr1298826e87.20.1796901070912; Thu, 10
 Dec 2026 03:11:10 -0800 (PST)
Date: Thu, 10 Dec 2026 11:11:06 +0000
In-Reply-To: <axk87KPkjKPdnHep@tzungbi-laptop>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208115556.3427527-1-dbalint@google.com> <20261208115556.3427527-2-dbalint@google.com>
 <axk87KPkjKPdnHep@tzungbi-laptop>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210111106.1332754-1-dbalint@google.com>
Subject: Re: [PATCH v4 1/2] iio: adc: add cros_ec_pwrmon driver
From: Daniel Balint <dbalint@google.com>
To: Tzung-Bi Shih <tzungbi@kernel.org>, Jonathan Cameron <jic23@kernel.org>
Cc: Daniel Balint <dbalint@google.com>, Lee Jones <lee@kernel.org>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 07:35:08PM +0800, Tzung-Bi Shih wrote:
> The patch looks good to me, but Sashiko raised [1] a few issues worth
> addressing:
>
> - [Medium] iio: adc: cros_ec_pwrmon: stale MKBP events corrupt subsequent
>   latches
>   - I'm not sure there is a good way to prevent delayed MKBP events from
>     corrupting subsequent latches given the current protocol.
>   - Skipping in cros_ec_pwrmon_notify() when queued_during_suspend is a way
>     to handle the suspend/resume case.
>
> - [Medium] iio: adc: cros_ec_pwrmon: PWRMON MKBP events trigger spurious
>   wakeups
>   - Avoid treating EC_MKBP_EVENT_PWRMON as a wakeup source.
>
> - [Medium] iio: adc: cros_ec_pwrmon: missing PM ops allows latch during
>   EC suspend
>   - Stop latching during system suspend.
>
> - [Low] iio: adc: cros_ec_pwrmon: timeout race discards complete latch
>   snapshot
>   - Check received < st->num_channels instead of !ret, in case the last
>     event arrives right at the timeout.

Hi Tzung-Bi and Jonathan,

Sashiko findings have some relevance, mostly when it comes to
userspace triggers tied to suspend events, which we don't implement yet,
but plan to. Since for both of you the driver looks good, should I
address these findings in a separate follow-up series and apply v4
as-is, or would you prefer these folded into a v5?

I was planning to send a dedicated suspend/resume-related follow-up at a
later date after the initial driver lands. This would keep the initial
series focused while cleanly covering wakeup filtering,
queued_during_suspend handling, device PM ops separately, and let us
test our userspace pre-suspend latch flow end-to-end.

Thanks,
Daniel

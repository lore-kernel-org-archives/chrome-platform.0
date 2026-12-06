Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796580640;
	b=jUQv+A9GrHUWwt3R1P73++S0aNexI0CAh3Wk4qtT8sOzd8H4LwH6nz405D9glaFMzqPw
	 ZdZ/KxUUMk/VhK4t6HFr1XnhC50tIrdZ014foUXPxJWsd/0L2EPvYNwAbumj4/ZigT50f
	 NorqUce+6tJak7WKzXrygETJPzu4Kl1QoMgFFx7VmD4fqb/ZIbthuho0mjvxzyanz72MO
	 X/6XShNE73SMIWQpOvoEq9Vg2oMgj/bPbMeNBySD3SrtVYtNeUrwYQmh6aupqpxa4AMmw
	 5c9DgTMW0/edfYV0+qSp1LufNKh1/U0ej/of47hEixFtYDaQ8wYM8dzaN8inMoMBD+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GXWmbwjFG2ansLF5FaAFWi7r6gbwHDO1I4r0FhESAbs=;
	b=heMTy2YqlDioHHsHtR7C+Hc8MQjElztpSPFwFd+DQf+ANpT3iEYd2s7YMpgPXGQbAn6s
	 nebivjLtdPG7ASpy+SNBc1vvitj2UsNiEJeCOMEoiSNvzHbG82FLTGFgEJtmCiU/sZ2Fe
	 jl1A/rbL3Fqig0YLzxGJNPMJ9fm/aUjcNC2KrDMt+hZ42iP/OIOQwY0hEdyMkOfKFduFf
	 ncLOxPxDsXP+ErRBs4f3phFVMcYt0IuAbPn98yTdkRfQoBXpjrbeQuUFG0QXx4Z4gvdOE
	 gj/tlzAresTEMzNwA4YwOKwvQ5ZHlqIAuIxUuAAD8jWObQPQBMkWYeUj+XhzH4ZbPFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="l/bjoHfj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E03A606A321
	for <chrome-platform@lists.linux.dev>; Sun,  6 Dec 2026 18:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E03A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l/bjoHfj
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f146d5607aso51605ad.0
        for <chrome-platform@lists.linux.dev>; Sun, 06 Dec 2026 10:10:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796580639; cv=none;
        d=google.com; s=arc-20260327;
        b=m+L33D3LERU6M1urdDZhUejBpGO2aLHAfQHFiG0xPLiTqUVhywdJ22ZQDOdgDRKjdT
         QTH/XC152nqLarxeEWfDtiQWbAovLgyzMYD3wY+SOlrcR4s+fuVKOX7tGjRxOz+B8gA0
         /zwyjnyK/K1/Pj6LzVJwjF4sKcW7wrS2ct5M9h+wTzlh3ZLY/Jc8MZ5RdN5hvOJOJXZq
         ZvvtSfOuCYCVjDbEs9ucjwfvyl2/HsEnpXs9Azw4728K7nbmqDhSYjskgXuKdHm2q0yF
         fBRF5TEikqHmN3Lr91Yv0mIBP+KHS3QsQTTu8MnKv+KFKesRR4p1xonZ9SXfLqokLyRD
         kFxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GXWmbwjFG2ansLF5FaAFWi7r6gbwHDO1I4r0FhESAbs=;
        fh=RkeShtoWdiKmlRCqVfnRT92N+6RfjOIfuq/oqcw2XHY=;
        b=Kyp3oLwfK1v4yQBkEA1+odOC6LSbff20kW/EjOw7EV2DNlGdhQgjreucr8qthxiDHO
         e1svmCkGjN8ixb1TKIbdxaxuL6ACL9OyCo8k3PX9eM3KtaVpO3TR+PmkRPNHwvZ+VkqI
         gTkshtELTBSLIQwRaI4pI532uHBAwav2FuJEjwt2VrHi3lhYPooylZbwJMROWhYF34XR
         RMKXbL1bX13ChXWmAiKL5fVXZse2JjWQVw10EdmLcu1Jk6DgtDAQyWPnq5ZFletmFYNw
         QBFxkplrCHwF18JxS9rSMlpv95sic8YJG30gGuxncKFWb5CclvyPHpYjfefekCQaLcZB
         KBbA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796580639; x=1797185439; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GXWmbwjFG2ansLF5FaAFWi7r6gbwHDO1I4r0FhESAbs=;
        b=l/bjoHfjY31gznvAcsbKILp0zRMBz7q2lsxWhIvzRun8P0l9C0VjIkOrZDbxVgRrVN
         QQrWnSmM/8RZkQF1CvK8H0SYOU4H0lq8KJqYzsOoLg5bO+0B8WVJL7u07/h83keTZ6Qz
         LoM+LcP6DjTfIMGXkvaJf/p3aQLK8O53A1CwqHVBFp3Gw2Q6iqK9zxqw9iacAkjO+dfV
         e8HXFpSAGaswNbn/5g7VjN+EJ8pLLbW53F3sJ5cutbhWjFl2B72ZoxEQ/EMNbfmYGfyp
         YQMoEP2n/AxiRY3xQkzdetWRKqFlFR1RvsAoxMNqWSzOr60EgJ5AtzSmGXkT88hCSGVi
         ETjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580639; x=1797185439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXWmbwjFG2ansLF5FaAFWi7r6gbwHDO1I4r0FhESAbs=;
        b=J+hlPMzzbiu6alLnfH6C1d5e5utYjmuwhqnoMntVg3UkynXd2V/5Fk89+t0dvWcpuq
         Scgu5A2e3rm3PoiR7hgyKq14pfICLFkflFvCQDTP1A5lhSplkuIIy3UxRsIoGsNZC9d5
         fhpo0C4xW+cGdtU9n3dILTyYH+U9cFCqSonyeZM5TyM5sNrztry5zwkGyzBvXvxexhio
         t3XJf1UK6KlJxQGXYBULeAd9S5RmO8ueTskY/upXzqjxVlM3/UrO2wV0Pts/zIe3v/9A
         tGItlSDypZgq0m7ItEiQ9Er9tkqGA5icgDeSa7V4Jair3Tb3mnQzbYdvMBKmaa3SGrd1
         Ip4A==
X-Forwarded-Encrypted: i=1; AL+hErEF9OG7ClU1SbpZ4nKRTcUVJFUh84IbPx/mUNO3mPG8cnnhBNGolykDlXdgehOEH0CC7T1rw5X+Kvbk8YgRFhE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFd+aMUVEjyfsDqUit4nEN/mYH4+h4GV4lCdAivUAqPSrnGAx+A
	rKn4eWy8C3CUTYUQ+8nRkTVl9ZCt4EtCXaCX1aDPACGqEE2IasT03n+2oEqLEN/PjQrFMQzkmJO
	kH9roTiiYyD2QNwIzKmX/QqtCW+8u9xMNx+w0kMhZ
X-Gm-Gg: AZFdTZcvNd0RMWyt9XjunWqB9J8q2obwse1pXRE0OHTdTrZttEaaI+jC32jmjo6KyRy
	p7KoHLrCx6kRay89qxI6KOHTRyDOIHw/4l3yfLCzfS2GTuRgh+0Tdg24s432cpLQ0puicFxWy+2
	TOfK3GRCHJCKZCMSpxvZd/W4Stsvd2Twt5X4zOoOfbmXFZOBET2J1DLXwsrd8mF3/kT6MuLz6Lv
	ZckPgoyLQNOvSM/v5XmCX64waslZdjguzPAFSoFFCI3yqP8+W8mYM53/uxObFvrxheUCPypJsWf
	QWfKAuOFkqEPFNHveDMLkD0rVp5cp0QhR1denRYL1BAgowk3yn1qgvOV0qh5QO3xeWqiF1OISYD
	zD3BqltioS6UfaBkhCnLr8uz5LANZs0hxE7clRFBiQBb6rzKlB9AeJwcvnAF5t+hpzaUcVvQ=
X-Received: by 2002:a17:903:160c:b0:2cf:9ec1:ea6e with SMTP id
 d9443c01a7336-2f1ec9136famr2280635ad.8.1796580638763; Sun, 06 Dec 2026
 10:10:38 -0800 (PST)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206172028.3905272-1-irogers@google.com>
In-Reply-To: <20261206172028.3905272-1-irogers@google.com>
From: Guenter Roeck <groeck@google.com>
Date: Sun, 6 Dec 2026 10:10:27 -0800
X-Gm-Features: Aa3M54qH-2kJpejt7mzQkL6OPpaEiWKV2IBg2wImsv9JWRvrg5iicLsudw6ZzK0
Message-ID: <CABXOdTfvpVwYX7KuUA4HO3p2JdsLzFzTc0085=CvzFMgvmdkgg@mail.gmail.com>
Subject: Re: [PATCH] platform/chrome: cros_ec_chardev: Set .owner =
 THIS_MODULE in chardev_fops
To: Ian Rogers <irogers@google.com>
Cc: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 9:20=E2=80=AFAM Ian Rogers <irogers@google.com> wrot=
e:
>
> cros_ec_chardev_probe() registers a miscdevice using chardev_fops. When
> userspace opens the device, misc_open() calls fops_get(iter->fops),
> which executes try_module_get(fops->owner) to pin the owning module for
> the lifetime of the open file descriptor.
>
> Because chardev_fops omits .owner, try_module_get(NULL) silently
> succeeds without taking a module reference. Although
> cros_ec_chardev_remove() deregisters the miscdevice and uses kref plus
> ec_dev_sem to drain open file descriptors across device unbind, nothing
> prevents rmmod cros_ec_chardev (CONFIG_CROS_EC_CHARDEV=3Dm) from unloadin=
g
> the module while descriptors are still open, causing subsequent read(),
> poll(), ioctl(), or release() calls to execute freed module text.
>
> Set .owner =3D THIS_MODULE in chardev_fops so misc_open() pins
> cros_ec_chardev.ko while any file descriptor remains open.
>
> Fixes: eda2e30c6684 ("mfd / platform: cros_ec: Miscellaneous character de=
vice to talk with the EC")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Guenter Roeck <groeck@google.com>

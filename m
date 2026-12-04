Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344951;
	b=wE2kf3INlO6q8PCe1TeGJROMoMyBPq5a+T/TKnR7mQcTMpnN6dEo1AtzsI5CsEdu9hmC
	 0H9rNyID+kGpYrgpHbIYZzLBV402cZaA3qWT10OlZKu6SU/Vl1efV30+J/J0e5haUzfqX
	 0vO0grAeYk14MbZ+Infp/sUzseLpjj56YphrJyqYI55vQOuDzBpkydnjDk7lWe2Rb6VKp
	 qzQjpgYYZdXqSruKhiVDvNNMXGE0TRWBE4BzONIJHwrpztns/0UgIOwCpK51yQHdEaGcw
	 IUoqNLwVOZS9PgEN+uUwtSqx2bpzRQBTsOiTZvyzi3vIEa1yZXxZR9ANtAniT+jaVug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eaf1UaXhJrasCex+YN9HvZvH3YpXpewDQLRhKLBgcAs=;
	b=HNj14lgZF07CAvQndpOmc+cg6wdqY1ZyCUeSWctfUGSJ8XCmQl6PfyEM7ydPY5rUH+5X
	 wdogkYngfxXPTPMC47fe/B+uN0sce6jZjEOY5lZ9cBGYajSScKgS2tQKelmEtg76iK4Sp
	 igHZRPw3NP6NMU2yK8nl3lVjEdOklHmuzXwvEDmf6mOWC6S4JRGScTliRGm2XuA/ZvJN2
	 M6Hv+D8X0LK2qtJL1qsAUayhSz9NjbDEEe1uYGV3zuHjqISn+urmzYmmXOG/39q/C0Y5a
	 Tb22obX1EUBE3hc6PrHjlRORNIxY7z52Xuv/Vb7sWkVoNh5OvH1K/hodv98ZQquN5/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="V/iQw0ZL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B4C606A32C
	for <chrome-platform@lists.linux.dev>; Fri,  4 Dec 2026 00:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B4C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V/iQw0ZL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so3704535e9.1
        for <chrome-platform@lists.linux.dev>; Thu, 03 Dec 2026 16:42:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796344950; cv=none;
        d=google.com; s=arc-20260327;
        b=jW3LT61j0fdhO87/F0UJIPpcq069RLHd7Mg27AdpsmNpqZ2hFGB49xZJbU2bq2zVN0
         YWalZKdBGsjNlWZRnZKiVaEXzctumI8LePIYY9RIU+xGgssPbpCjFK6P6TvwBB0fcmht
         yQ9sRF696QcaIkZEa9s9SovdhP69Ax9UnxVMZVL1KK4osK3T/AmJ+1mV7wabTbDsdGNu
         OK7hed+rg1NWjqnj+nw6WOvt8fxYtyCZ2cWSrRoiZgoBrewJwWLnuZBY3SE3Gwsrv0or
         ocxWkdgJHRWxdXZ6gn7RTTvSfWyl+h28HJxmXca2yqXY5HsWiwX8PwtRKUIkHCtb/ffx
         wLUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eaf1UaXhJrasCex+YN9HvZvH3YpXpewDQLRhKLBgcAs=;
        fh=Sjn7YDjR3B/Fv1ZTrGHZ7qgxgRcX0sjz5CM20WDFHus=;
        b=ALI5jf8nQdD/G1sY+bkJGsaI/RM4clyVch1UWLpZqtloxemGKr7gH6fr5TGIUxRt1a
         271yfnxuI2O+0/OftA3PTXW/ZdSQ6HaDJG4ZczaNUdNhwcbslC1gVfS5WX/6QhT5zsLm
         c8JFrYJCw3hSR7g6wkFZMD7FICV6Y4mntbI70a+68o0/KeSMNzM+nfhel82vSDBWWwau
         WU8IT3DHl0SfBXkZa9bbKALjsfNXBi0SYiY6N404xYDMgT3EyhcfGLvBJIDCUNwaDp0J
         No1eZSPQirQ92fZBMI46Ho4eyWu5AmkHUK5Tu3JjVmOSbK1xe3ql+dTIm77MOhQo/zEW
         oong==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796344950; x=1796949750; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eaf1UaXhJrasCex+YN9HvZvH3YpXpewDQLRhKLBgcAs=;
        b=V/iQw0ZLuEEMQiQz8jGeNdRerL3E1v9kJogwK+gqDQToKQGkWF2lup8Ih+FH61Suej
         awXbPRoeiiUX5XZMhBYoqd+lEEefq2DYPw9eVGdUwMSsT2UzARoH5k8/pyJHUxhowq3h
         4nX4QKRNBwx2AtNLhoV97aQVYEMpMAdrrCypQ8v+zG9PmnXobKgK2cHKzGqMQ2nFKfOs
         CjzYvNYmQO030qlS3ShL4D0Lwd++AIp2ibOpHiSBasAFdfZZSn22+7hihI6/SbKj8dw0
         pHDKFmi8FzyrTJKy0crPqneAk5qw9szIAf/5MsyXK2+lLJ0V7Ky0/TotwoNKAe5u4/kY
         XlAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344950; x=1796949750;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eaf1UaXhJrasCex+YN9HvZvH3YpXpewDQLRhKLBgcAs=;
        b=nv43DGtqlhDqfR1RvG6jlD5jDxhakRqmbAQk+s/Hac4ORvy+aIo2h4LB8UcuC1+WBu
         3AmoKThaVT5xNOHUawGt1PpiCiH73j1qmaEMpzyRyNGV6VdxNrbwu+xT0ja1UNuXpiBu
         J+ZtP3NpfkBGnoXy5mSe+zRYs11iXL7Gmgb6cvStoOO29MXnx2EdIuYWpXCvqXEBI+fb
         Sc80jluBnUO8hRyy2beY5LEzCjdAN4rczCKCpFIR8ZRi0M6f2EFpSLhsHb2M072KQELy
         2TvdfRWLk9aPfcK45YtrkN+keWCGSA4AS20YNrGn0paNSBOHXlubqJNqbx8HGwQbfqGo
         /+Dw==
X-Forwarded-Encrypted: i=1; AL+hErE9AA6CGy7QOvfK+NJtdfwROM0B354Kb2zfBjsr60qLIgOm0yF+pXfGhGR5Mt5gG6vmFDqpFK4CCP3sgwnaTlc=@lists.linux.dev
X-Gm-Message-State: APuU4Z/T55vot2a0rHu3ijMv+de3boo3+beJtndgx9IUJVAUEYaIXnUD
	g2TkBSHYBPEMouCHAuPAUNYgRRvg95xU6+Io085e/BUv/KmGBG7fzfWDrA76DfNm9OtJfmU5BZt
	wroY0bxW1z51OeyryrCOq/qWYG3jWOQxhKU88ebq4
X-Gm-Gg: AZFdTZfRDAVrYYONiJeHM7SuTnA0dQ/NXR3omSMTpI19ibRdcItW1Bm/xLSqCuhAojP
	3qZ3f4bv3QhM/ronNkqah1a4YgxvWKHxyQf37zS/KNwrw1RRCe4R8w3IaYtGZmL+RtpnJemiTJI
	YFBAGeBfFrSx+UAgaAJlxozDa1eYFeRVxD/Kz8BF1JP2ZVZ4O9aQ5/9zEiIHcUxuPw5uznMBgX8
	YtyUYXuSXUmGckJN7KM4vrFQlItz4ww5fKs3n+DY8rBfHu6VuuRDEbps1jVDaYGmRxcfog4dWDH
	DrPGOHVh6DykkyjzvJsmRql92qK4flqj/AC9E4EMXuyfIqOMWExVGZziiNRiU3GY8qemGPTMOeH
	KVmlJMp367roEv0uYIhdJlca+g3++RPxrpZzJDRhv9ZaA/78vNk7TqlUdndQMMq3/D0M=
X-Received: by 2002:a05:600c:45c3:b0:49e:65f2:db64 with SMTP id
 5b1f17b1804b1-4bbeb851340mr6232835e9.5.1796344949201; Thu, 03 Dec 2026
 16:42:29 -0800 (PST)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203224544.3225503-1-mattedavis@google.com>
In-Reply-To: <20261203224544.3225503-1-mattedavis@google.com>
From: Jameson Thies <jthies@google.com>
Date: Thu, 3 Dec 2026 16:42:18 -0800
X-Gm-Features: Aa3M54q2jHbq02ehiTKEPiEQR8wOEsQI4bEVvuWZ2e8vUBGrhOzIXqhVWLWQnLY
Message-ID: <CAMFSARd+r=2B7pYqbe_wgH_52tPTGQ-kuko-xjcFHHR_tkeB=w@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: ucsi: Defer cros_ec_ucsi probe until EC is registered
To: Matt Davis <mattedavis@google.com>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, =?UTF-8?Q?=C5=81ukasz_Bartosik?= <ukaszb@chromium.org>, 
	Andrei Kuchynski <akuchynski@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Benson Leung <bleung@chromium.org>, 
	Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:47=E2=80=AFPM Matt Davis <mattedavis@google.com> w=
rote:
>
> When bound via OF or ACPI, cros_ec_ucsi can probe before the parent EC
> driver sets drvdata or finishes cros_ec_register(). Defer probe until
> the parent EC device is registered instead of failing with -ENODEV.
>
> Fixes: 40b17a345d3f ("usb: typec: cros_ec_ucsi: Load driver from OF and A=
CPI definitions")
> Signed-off-by: Matt Davis <mattedavis@google.com>

Reviewed-by: Jameson Thies <jthies@google.com>

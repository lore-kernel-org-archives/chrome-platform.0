Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885564;
	b=FCtawdfL5VdrX2V8OqPmVhzo1PKmiJZJs2KUlW8G8tiDy3dTASLjCkXJKrIbAP70Q/ZA
	 MePhXjPVst29efvuHAcyS0XW5N/2vpFvKv/hrsZ3yp6M5E39vCXD7sekI0fRRisjqxZca
	 +Dl6kwyiKRm/7LklvxWfA+te8gesk1ZtdywQaYvxVbojxkjfniLsZwOtYLv74NsQNyNRY
	 1rK7hmRIkr3vNb9KlKrsbi6kDbt30EDNxfbamZswo9PFuupy4jzzbP4maEBImBCKk6g7O
	 8zsQ4DC5SIXBJGLTgfHz/VKmHJkrtcj7OB24VA/gRq3ynUJIeQ05qvA6URbStFYtEbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CAdK/PUQyATD8rzDjrg9EakcDD8rJpqmzST3/zKiF9w=;
	b=08xw4rjxKW6Dr3F1kG3MIc7z1R5KQzOogqrYU7YizBShsHoOKw6Y5TeMD5K4SwolAwO5
	 l4jutxcgR3yKmbv4+LAM3xSIB9iRhtbSE/LZL6zRiHfGw0yCcOy+5cdN3Yf8vneWrMA/Z
	 s9JLSFDkrVK9HLRsdNIyvULtcsYuNQ4Zdb5Lk+l6EsITKuK5buIKWv8LmXMQw2DWPker6
	 0WCw7e00mMrI3J7gWu5rWDVzDU47kkLmo5TVspLATbqIbDuxiDW24Sj3N7OY8YFIPPMbU
	 jPa2wLkkqamYGT8sbzj59zpZzbqnj8k3heCFcgH8DxT/Gd4V1I+nTR1iBEvphoXlTdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZifvPWD/";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845FA606A323
	for <chrome-platform@lists.linux.dev>; Thu, 10 Dec 2026 06:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845FA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZifvPWD/
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so237391b3a.1
        for <chrome-platform@lists.linux.dev>; Wed, 09 Dec 2026 22:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796885564; x=1797490364; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAdK/PUQyATD8rzDjrg9EakcDD8rJpqmzST3/zKiF9w=;
        b=ZifvPWD/OS8XU+x4M6O3ba0tbJ98aFT7O3hSkO8hiJFfWMCeVL7jWnIU+uQH4GtTFx
         63vJqqnzmhlX6mVgdBid3BtdVZkc2mz3r1OP2mB3xl+pK+eOXsiIB2JtzsPq3jbkmwXZ
         0pWK7KbGlDhf3wduEekTfbdte5CRmYrWEPGT4RnwNBDbNwzAbMamO6NL1w/OyiVKoLCa
         AUCl+ChK0dwGaYhcPir2q5TtfvQC/i90vGjvK0TV4AT5nEt61GxWsWmFsN2M2Wr/gpd3
         8BlXO07vRe3DhoT3iKuH+/jAUCp61zCgZ42/VIxj5+b9KS00/1c2rS31YPhQZDd3xNxD
         5M1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885564; x=1797490364;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAdK/PUQyATD8rzDjrg9EakcDD8rJpqmzST3/zKiF9w=;
        b=Agw0lNSkuL/J78xb/TwGuit0lpxDLL3oqjDRJRlfyppGpHKzo8LjCy9KPjZ5KdLMjB
         tZI8plcZ8e/FCrVKnMi4D61h7Ij5+AhHTnE2Vb4ZHAHrF4lxcY9KvAoMulnH3gLNIw7/
         7s0scxVx9Q3SQKpahPciRJXI/6xzywuPbfPTAbXGudKN3CMUILamq4H9tmBETr50Xl1W
         a5exWPNxjJsozuxo3Nl1ZAUTltyl/tkh4PWWvXA58R8xP0JGEhbaPEP4JIUzAdX3eV2E
         bQDEtyor2FJSC44oQ8QtCTnJFNymJiPjSA9VJngRZ2B5aa+IwGsDHeuPbOBHaW84sy71
         s8ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGetwksR7/WJjKzLlcWwdYiO3Dm59RxUddrTv6aIlVcuWojKrcHej5L+1nzO9Rx0WHgf0+pSmh85dMhLUVjWCg=@lists.linux.dev
X-Gm-Message-State: AB4q+uH0+L6MU3XxxMoEjXib3GCJYQveItqnD+H1UxsBLN8g/fyEPRWI
	01UfsfdGTqYK0H7XKCwEvxSJdWyt8nXgurJDKsLXWgYhS8U8L0oot/LNP9M2RTwuvg==
X-Gm-Gg: AZFdTZf1wnnxVKUdZcJ9ypEKQDSTvNAlEMfNJW7xSV+gT8iW7LD+aKCPnAiiAgjrTct
	NcNsyDmuojrmcz1m8IEl8wyEMY9RFlk2tHpa2x1UqwU4+2O/ZmUKjnwMEwysCTDJdIQ76CKxp/R
	g+q5i40mkOZ4AngFRTSAl+s+l4UzHxFFwqAGnrT4X9PanmUXR6vFmSL+AzZ1bQC+UUvhGWfGKfs
	z8suhp53CXlCRl4EfXHx2de9qo9cNCkFVfdUrOIQgthpfw+37PWUnBtZWbCrcU1NieYXy+WqFtG
	CyctKp9CG062lgxhPDRc1iDMrub4Ju143S+o/3nyFL3sz5Awg89kWPYVbOjNaJ7brmK9WHPwEN4
	st7B0WYGF5CiK5j9F2cnG4Xs4nijGrqJARqfQkOnMSeiyaH+itKs7NLIHRcN3O8BLtEU+VLn4HJ
	hSj5KWhi30q5wZqNvY1AHKm4DfyxsFrCDYaaaOL8kpyNT1aGvJ8M61AGtW60GwTYlFdlwrZTURn
	++kippf38wYvPSt1NC5oBuwL4eKGSY2lCy21JN7j/q3cXCBGfHXaT8EiJeebNZExKTfFiZcew2M
	jEFH/PFe1/CT9oQy777AQdYTxGsOpI+5aZeKwq9p7bOdup9Fj+ClK9mVFHKtKcvKTNDy1G594Zj
	gADEbyEYr0yEWu7sdsYpkIYHYMzXIjpTTJfLYbkWjGKIcTwymRGYlqkxiE489uK72H+mFxee5D9
	4aaX18LkArcoPh7ngcsVaULgmY9d3gekRc
X-Received: by 2002:a17:90b:578f:b0:3b8:6e3f:5911 with SMTP id 98e67ed59e1d1-3b86f3613demr5000813a91.10.1796885563211;
        Wed, 09 Dec 2026 22:52:43 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f92d856sm1231153a91.3.2026.12.09.22.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:52:42 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Wed, 9 Dec 2026 22:52:39 -0800
From: Benson Leung <bleung@chromium.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, shivakumarmar@google.com,
	bleung@chromium.org, bleung@kernel.org
Subject: Re: [PATCH v3] platform/chrome: cros_ec_typec: Re-register cable on
 late SOP' discovery
Message-ID: <axpMDSb2Ss80H1EF@google.com>
References: <20261210064517.2061918-1-shivakumarmar@chromium.org>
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
	protocol="application/pgp-signature"; boundary="MZTgNvYIloSxBjVp"
Content-Disposition: inline
In-Reply-To: <20261210064517.2061918-1-shivakumarmar@chromium.org>

--MZTgNvYIloSxBjVp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Shiva kumar Martalu Gachanti,

Thanks for your hard work on this!

On Thu, Dec 10, 2026 at 06:45:17AM +0000, Shiva kumar Martalu Gachanti wrot=
e:
> When the EC negotiates with docks that trigger repeated VCONN swaps
> (such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
> Currently, cros_ec_typec registers the cable sysfs object early with
> blank (0x0) identity VDOs and marks sop_prime_disc_done =3D true.
> Subsequent SOP' discovery notifications are then ignored, leaving the
> cable identity VDOs blank and core cable descriptor properties (active,
> pd_revision, and plug type) stale.
>=20
> On systems such as Brya/Redrix connected to a Thunderbolt 4 dock with an
> e-marked cable, this blank cable identity causes userspace (typecd) to
> reject USB4 mode entry and fall back to DP Alt Mode. Simply calling
> typec_cable_set_identity() is insufficient because the cable's active
> state, pd_revision, plug_type, and plug alternate modes are all set
> during registration and must be updated cleanly as well.
>=20
> Update cros_typec_handle_status() and cros_typec_handle_sop_prime_disc()
> to re-evaluate SOP' discovery when a placeholder cable with zero
> id_header is present:
> 1. Allow cros_typec_handle_status() to re-invoke SOP' discovery if the
>    registered cable still has a zero id_header.
> 2. Keep the existing placeholder cable if valid identity VDOs are still
>    unavailable on a subsequent check.
> 3. Once valid SOP' identity VDOs arrive, tear down the placeholder cable
>    (along with its plug and altmodes) via cros_typec_remove_cable()
>    before parsing the new identity and re-registering the cable cleanly.
>=20
> Fixes: 8b46a212ad11 ("platform/chrome: cros_ec_typec: Register cable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

Tested-by: Benson Leung <bleung@chromium.org>
Reviewed-by: Benson Leung <bleung@chromium.org>

Thanks!
Benson=20

--MZTgNvYIloSxBjVp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxpMNwAKCRBzbaomhzOw
woSJAP9ND2GiM57pNFSbbDK1qER/Y/ElmX0AazzmGBIOznWvEQEAwGQ20ytDjHvW
OP7G0Lw64uQ6MQS9Az39sb8v4zMYjAM=
=tmdv
-----END PGP SIGNATURE-----

--MZTgNvYIloSxBjVp--

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011615;
	b=JOIrpfvCh67Vn7zVpSWShjzZb5/ZNV5kclntKy7uJ42xOyMQ2THopoCzNqAmzMF+wC/g
	 NAQcKFAFLAZA1czWLBFShQz/grekCxxHz8UUHpdmN8cQvxBDA8Od8Eq/FGWPaG26f7Cbq
	 pfcu18pMDUOHI4H8f9tUfFGXxn7UxUXT2RVIAbCTd1wazJjGa8ELFxwpFv1u1pDQWMyv+
	 6I852XlPuxsAmFvHxSUY22gViOoX8cKVUgZDjEV0wgROklOA5jk2UXw8HjZpDShkHoV0B
	 2d09ifDRgmsWHGTTUG6Nm8QQ5rFkDP3sCua6PXs1hFh/LD2TH1N2hvGmZWDDrDuaojQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
	b=jqdaVAggBjwUHTItkwjNf/8Tzq2s042yT1NcKpTknNXmMv6Iew6//m5uGeECRg1tYiAa
	 ftCxiy5e70Y9RlkaRlluHy3IFSa+QBQoEAd88tcgZcjzTziBMGzwuxT0RukZrtdTz9W2v
	 XX7GJ9LNIjGiu5uj3V+cfghgMjs4MYypyao4uVr914dUD790pAiPLu4cyh40W7XlR+IAK
	 DJD33I1yp44ahf8AzEysNU1CxZvQ5sm2EZp8eaU1QN23WRb1SjxrpNPs5a35SBlDefkXY
	 umyXOsSocRR60p+BpWpfpP8g43gsb7OhVXB7A3FOv8jc38dGbMSc8JsWvbaZu3p8xlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W1HijSeA;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881EB606A682
	for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 17:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 881EB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W1HijSeA
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so755726a91.3
        for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 09:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797011615; x=1797616415; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
        b=W1HijSeAxbswSEGFAgNIBLMrQh0SsKY7npWy7PsdCIW9xOC1kCLuSl21K6jxO8ZCBa
         YwmrnonP/xsNG+MC+TE66htJ3nTWumW/XtHjN9YRvhjeBes+42B8jF+kGLXfIhgDXGjt
         p6M5WCJ/WTaagRee8XBZ6ADnLunVF1NR+ZgRg5sK9NqSyMvF0Dn0/GgosfGFRE58JFiP
         eraeGkCdM/bF1BEHJXuCFf+UGn2PLAqAvieziJ4r8HWJmbDkA1xJ0SFZu/sCPVfHPATU
         XhG6RBlxjMPOxyn2W8Vd26H5HdTYgZ7dLZgFeJ/dps33aTszhzrlIdV3p45yuFDxuj7x
         knCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011615; x=1797616415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdaHF+/Updz/kfOYidVt0uFvERsXu7aJ5x/jYJfj/kY=;
        b=1YyxBe0QsL+yQejXBFbA4XB+okapbfih2KEazXAM3gs23yk/odNLeIDfI7yWCNKOk3
         2xSi431tEolluX+Fy4HATz4e4GPvYDQMsfOuOzh+MgW135VT1SM5M3ix7wH3dfUIg0Pm
         LDCiJMJY6gOjv3CA478yGdzJDmsxSRJBQl9VPctpT4aMXzvmtIK3S+l11fqkiuBWHUj/
         Rfqi70N8WtqbSPRjcm3HFp7Oc77L9Dt7OWKdCel7SBhfuwQxdVeBL0MDIvJFYSVDNaGd
         nStxZA7uWOS+7U5CiHl6qQ9zecSCpd5/ChWxhiFk5QkF438VPvLyY2rznpa7FuXOxWcq
         qqYQ==
X-Forwarded-Encrypted: i=1; AL+hErG1yk/lDRADqhF57JNQZGZVp+/Wa0c6NQ8tIgL9uonh3VzujSb9vD8Y0Jl8UqLkA+3Biz1pIGuCkDJ3BOV8e8M=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqMDLHrdyd2kr2GF0CVpoB0oR/yVCSXSGs3jSu+TOeHPUaJLzZ
	dyRFJQ/2vMdsXP/8iozk0TwFiwHu7WO+VBHcSnMwqeC4tLSX2ox/KmkopF7A22/8lA==
X-Gm-Gg: AZFdTZc3UnYjG+bBH6FNCxY0H6PW2zUuzVCG0SttNrdyZO2c2Sydj2ScXMOSlwn7rmr
	dGKqBBkMBvjEDH+1ML1EZGkweUWWtGkNNSrrvwo7fGWzEPfW2Jwqh+LmIkBbVbmwei4sUSHf1Vs
	eGZlCfKdcFgMl3m3FWAMNpEYMo2as1iiSA/qPScBJjABabInbBvEQk+ejPPd3CRbW+i5z+NF6cJ
	mNra21KrC0duR/rQEMO7AxxxK31RkGTm35ZZ2i4LprNWBt/94YCI/QHJW9PmJKYiQkdtVuMtprJ
	aBleeSbp8Du+Dl3+iC+6059f29B6BB/rT2p0Nw/daGjx/aDBWinAOsF4G3hqGs1ro8q+XeZnexE
	HaGYt1eNLwaf/vG1UKLRKEty0jGRidakXV8CM85e3epGWMvJUlUxxK1Qpmq/guRZEQKY7lsu7U5
	FnxWsgk80zWCODr3lt4Y77tHr/3taqlvIzSaK6uZWFZ+jE4bq1nFpe+4t/+VzqJqplmMZ9jkIyA
	SnKyGHbvc4ogF7AKCmp5N405h8c4f6n03wUZ8AE+B6I2T19QiWWfR2jjq8Up0EVRguTAPx/f83h
	/7TNHlIihtFBWmAOUNh8pgCRPS10+ZaDxw8taoOSZ7gtiq3DQvXv4Bs2XZ0s46VgocOEfjVR2c+
	G3PAPpfZNT/hwhCY5KCo3rQnBF3+AAZ3ORn9Uwmojd5j7j+V+fOu0BbYZiD63/iZrwYZwnwf9VH
	BSuvpgELGq624Jt+bWoQ9d2ry3NWpHnQPQSQ==
X-Received: by 2002:a17:90b:3809:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b8ba807749mr2822406a91.52.1797011614120;
        Fri, 11 Dec 2026 09:53:34 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf34407csm4653932a91.4.2026.12.11.09.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:53:32 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Fri, 11 Dec 2026 09:53:29 -0800
From: Benson Leung <bleung@chromium.org>
To: luob87709@gmail.com
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>, chrome-platform@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock before
 typec_altmode_vdm()
Message-ID: <axw4mGoYOKrZbKGq@google.com>
References: <20261209050231.387-1-luob87709@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Xrm8Zne/F/mAZEfk"
Content-Disposition: inline
In-Reply-To: <20261209050231.387-1-luob87709@gmail.com>

--Xrm8Zne/F/mAZEfk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Bin,

On Wed, Dec 09, 2026 at 01:02:31PM +0800, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
>=20
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>=20
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>=20
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
>   but task is already holding lock:
>   ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e0
>   -> #1 (&dp->lock):
>          dp_altmode_vdm+0x64/0x5b0
>          cros_typec_altmode_work+0xd4/0x270
>   -> #0 (&adata->lock):
>          cros_typec_altmode_vdm+0x2cb/0x650
>          dp_altmode_configure_vdm+0x144/0x1f0
>          dp_altmode_work+0x60e/0x7e0
>=20
> Snapshot header, vdo_size, and up to VDO_MAX_OBJECTS VDO words (when
> vdo_data is non-NULL and vdo_size > 1) into a local stack array under
> &data->lock, clear the fields, and unlock &data->lock before calling
> typec_altmode_vdm().
>=20
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Reviewed-by: Benson Leung <bleung@chromium.org>
=20

--Xrm8Zne/F/mAZEfk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxw4mQAKCRBzbaomhzOw
wt1dAPkBctD5Qhxp6UojID+/M3vEGGzJoWGlmhhD4yikcOaSsQEAp0Y+XETFtGtX
K/wGrb09HthgywDziHN1J+IYaLsi2ws=
=uYXN
-----END PGP SIGNATURE-----

--Xrm8Zne/F/mAZEfk--

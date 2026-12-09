Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802345;
	b=AfWVQYsXxZLcGDK2XBnAoR01pKnq4Syy9JykEQVWWu5gwMCKu1E/q4g0G2XZuTWsROf2
	 21UL5rXr0Mq7bMel932hq7ync8rv0LrdCalQohNZwPeCSCHbjBaKBYWtjVJtgXzB7KZ+2
	 Y2BPIeGRWQE6ca+O75ad01Al060RikAue66BW1QFjaqe7vti2Ag/+6Fd1QeFIlXrBzGGb
	 8k+xWiyGfyVW/ZkTOiNTriub926YHaKDKau/7fVDEDoBwjx7XizTZTXdu3o6H9ViWglog
	 yMZsWqz3rizcpvcm6DxGvCC3/P/bQGt1gEzISh8GDlEqqWI30JiDpvjM0n0vPiEd+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pWcEgdX/X+H3bRJa1Fv66pbw+GxVLLQIOdds8VRWEUY=;
	b=ruXHiZQ/9+k2BsoWslM6PcbqdQEY+Dey7DM6x9CNdrsScr7vCt8Yu71LbrAGfzNZE8gX
	 G2Sves6WrwzAykYzv1fBY73RzmaV7l/viBhGWhw+ZCchL5TpP8FRZXaLfcscgCPwICOXn
	 unx2wKXtPzpZmby2a22hLXQ3/+57esDa0d7yHW+Uhdhot88jaOYQ+OrVrjI6zfMhQEyNl
	 CVQ7CpS3nMWmoraZgNIBPF2pTN7hWpiOys4C8hb0m7MhdEFrAgbcGWRQnffnol0Z99AFf
	 1QcBILwqPCXQ1cpB0vQFgAjQ9moToWK96qh4IKwSMociz4UokO7sWA11fxGECj42acA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="T1CGdu/i";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAF3606A339
	for <chrome-platform@lists.linux.dev>; Wed,  9 Dec 2026 07:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAF3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T1CGdu/i
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfd7870927so396638b3a.1
        for <chrome-platform@lists.linux.dev>; Tue, 08 Dec 2026 23:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796802344; x=1797407144; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pWcEgdX/X+H3bRJa1Fv66pbw+GxVLLQIOdds8VRWEUY=;
        b=T1CGdu/i9kz/mR9p9Pk3N+qtkssEG9EVI4YuWgzrXufU0UWBpsJhOvnBtvYmyuUHMM
         oSmiN0iXgLOJgDNcK5OgSmtJE0J2F4/ZrWiANkzQvo0VwUweAHg/cHRipX2tMOPfyiZd
         65eH9+g4BsQAmEt4a4T661k/rTslh8uyuAC1N6ZqPZPaIgyvaSswy//O9WBkWMdjewqH
         tI2t9WU/ZHyRZrRkXmNYD68vLAuuLRPRpYKlfeDBVCALF+uWBndr+P7sxOLLm4/8nJGa
         5JtQRnCXo1Bg3mal7mETLMgSS8QQQG1vum7yQIQ3D2LR0uPr8612E75dyq8biwQ2x+R6
         AaEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802344; x=1797407144;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pWcEgdX/X+H3bRJa1Fv66pbw+GxVLLQIOdds8VRWEUY=;
        b=mxD5csVIfj+7Lk0ncnoSi9UMmTHN3xa0E5L7AQ+NUpVOqTYLvb7XdiSyuUsq9vg/hD
         yhpcBldRYYtQr3DBYrbZJSPe/YuOaMriYwbaeose8X4yUgtEmbTakxU259WoqG4xqITP
         w4DQtGHpAFhGUdJZBoLVZJqsiS84yxs1GAvc+YTmyolPmOs1Fvrp+VNpm5/gVrmGFZpW
         u6Yrjnq73PMo6YaGqo9TGo9uZGkE4+3G/3+vqtytR7Q7UTaUTSxn+RiZl1TUq4KpWTC/
         Qtyji7bZ3ZP+9oHylsvjbW23y9vDII1DqPPQt33rovSt4+ByAMJ9wNHGpt1uou8qZTs1
         2DTg==
X-Forwarded-Encrypted: i=1; AL+hErGwhk1AvUqA8aWmjfJN+km5B+1YBCSvOoKgrRJMAvCMXcWO+oZKWIKqEhGmx6unhhr38Xa4DvSjsK3xKPt/PO4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHBt11GqTVpywe5FJmqxc0+Vc7J+lRolcvOvYd6Fpwvjyja+a/u
	0iQzz1wsue7veyzYgmsxhMKNbx3RpASb5hLl6lNXDx3a3oYUTFvLws0JQuzzc/fpBw==
X-Gm-Gg: AZFdTZf9OQixWlP0V/394wsuKqkMrJ2AtHo88PZLcqYwM9kxJeHvGhuAUWb5ZvkEQP/
	p78hVwDP7SitVCZ/oMxWx6cIckdzzj6vDOtDtAuGUur4FdmbZK+vFn2vlMx7qR0Ya/bpoGGTMNx
	+3hF7T4qoKaM1XCFfUX+YQKCaq0ms6XTJf/QzCETwVw5E0H8tnfsY6VYkzz2Hh6QPDnWCyX7zY8
	lCcPLD4kR2zC6SW/Cogn/qrrYGmCy4njcv8/GNT9pQ2lB4QCHLZYFBBx84YTBXtANszvOi9tDXH
	hwXkW6bDQH+cyXk9GcNUJbSPu3LGamytNo5/2/7+1zoye2dgDXWsnLcVW8+v4baUf6gGmy+dHyb
	Q6On1H5YSrKqTtz6iOd2luYMlSecIXAYI7nUPKXg4o4nB0hjKC//b1zo0oFpKg/cy14EXftNr3f
	XVnUtjwRDTPXk4/Pg9mMMo6H+rp98Tfzinwznq43z8cjtCk+i6XiQUZw7TY4P0DOV9+33gxCXUj
	XuBtxCOOXPx2QPy0INDaZlAiikblkI5+5Pw1ZoJQk97pdg4IqaEM5vs9yLo9L6jyROGSgcTLpYY
	lt3QfcCVOK95A0oLXJAjNUEoFHyikEPSaGyJClB1M6dUU5dJ5r1sq5UBpvSDaR9sKOYhMq6cc3c
	2laQ6F8nxqczKJqdm6eG4LhWqEQ0nqQ2N96grORT/uoBasQEs/OOmboy4KkoxCz7awZd8fFcWFP
	Hhb3jOsUoWxYt3k/hL+t0EKzZoqaUXappd
X-Received: by 2002:a05:6a00:8017:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8e4fe13c79cmr2181395b3a.46.1796802342823;
        Tue, 08 Dec 2026 23:45:42 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm1159163b3a.56.2026.12.08.23.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:45:41 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Tue, 8 Dec 2026 23:45:38 -0800
From: Benson Leung <bleung@chromium.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, shivakumarmar@google.com
Subject: Re: [PATCH v2] platform/chrome: cros_ec_typec: Re-register cable on
 late SOP' discovery
Message-ID: <axkGfaoLRS2avq39@google.com>
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
 <20261207074915.918809-1-shivakumarmar@chromium.org>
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
	protocol="application/pgp-signature"; boundary="4qSGDFIHvT9Otk8F"
Content-Disposition: inline
In-Reply-To: <20261207074915.918809-1-shivakumarmar@chromium.org>

--4qSGDFIHvT9Otk8F
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Shiva kumar Martalu Gachanti,

On Mon, Dec 07, 2026 at 07:49:15AM +0000, Shiva kumar Martalu Gachanti wrot=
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
> ---
> Changes in v2:
> - Return ret directly if EC_CMD_TYPEC_DISCOVERY fails so an existing
>   placeholder cable is not removed on transient errors.
> - Expand commit message with hardware impact (Brya/Redrix with TB4 dock)
>   and explain why full re-registration is needed over
>   typec_cable_set_identity().
> - Add Fixes and Cc: stable tags, and rebase onto chrome-platform/for-next.
> - Link to v1: https://lore.kernel.org/chrome-platform/20261204093848.3212=
079-1-shivakumarmar@chromium.org/
>=20
>  drivers/platform/chrome/cros_ec_typec.c | 22 ++++++++++++++++++++--
>  1 file changed, 20 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/c=
hrome/cros_ec_typec.c
> index b13b0914a2cea..5378cc1707ec8 100644
> --- a/drivers/platform/chrome/cros_ec_typec.c
> +++ b/drivers/platform/chrome/cros_ec_typec.c
> @@ -1078,7 +1078,23 @@ static int cros_typec_handle_sop_prime_disc(struct=
 cros_typec_data *typec, int p
>  			  disc, EC_PROTO2_MAX_RESPONSE_SIZE);
>  	if (ret < 0) {
>  		dev_err(typec->dev, "Failed to get SOP' discovery data for port: %d\n"=
, port_num);
> -		goto sop_prime_disc_exit;
> +		return rey;

Looks like you introduced a typo. You meant return ret; here.

> +	}
> +
> +	/*
> +	 * If a placeholder cable was registered earlier with zero identity
> +	 * (e.g. when SOP' discovery was delayed by VCONN swaps), keep it if
> +	 * valid VDOs are still unavailable; otherwise tear it down before
> +	 * parsing the new identity so it can be re-registered cleanly.
> +	 */
> +	if (port->cable) {
> +		if (disc->identity_count =3D=3D 0 || disc->discovery_vdo[0] =3D=3D 0)
> +			return 0;
> +
> +		dev_dbg(typec->dev,
> +			"Port %d: Re-registering cable with valid identity (0x%08x)\n",
> +			port_num, disc->discovery_vdo[0]);
> +		cros_typec_remove_cable(typec, port_num);
>  	}
> =20
>  	/* Parse the PD identity data, even if only 0s were returned. */
> @@ -1292,7 +1308,9 @@ static void cros_typec_handle_status(struct cros_ty=
pec_data *typec, int port_num
>  	}
> =20
>  	if (resp.events & PD_STATUS_EVENT_SOP_PRIME_DISC_DONE &&
> -	    !typec->ports[port_num]->sop_prime_disc_done) {
> +	    (!typec->ports[port_num]->sop_prime_disc_done ||
> +	     (typec->ports[port_num]->cable &&
> +	      typec->ports[port_num]->c_identity.id_header =3D=3D 0))) {
>  		u16 sop_prime_revision;
> =20
>  		/* Convert BCD to the format preferred by the TypeC framework */
> --=20
> 2.56.1.915.g69d5ec7298-goog
>=20

--4qSGDFIHvT9Otk8F
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxkHIgAKCRBzbaomhzOw
wkL6AP9RwfnlsKlubWqDCrcwQOwUkihBgXRjf7oErBPpz+qaCgD9HtxN8pEW+FKS
7tEFCXnuqVP1OWwUKpRD8FGJxPiWugs=
=66C0
-----END PGP SIGNATURE-----

--4qSGDFIHvT9Otk8F--

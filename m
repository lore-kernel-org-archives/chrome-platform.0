Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451025;
	b=fFmd9I00ZovpQjAWqpdcSMTG4clwH9CprkL89sJl9Nvhk+LXZtIJG72OiorKsZrtptdd
	 8oOGKNHkLH0i9TkYs+uHTdc4t9TpPny7rO/JF+5K0YO4qVojrsbApDTw4qIQaqKK/0j3O
	 whubxq/tIhHnqUVRYjEwrj/ulxZwjP2lcD+VQBsQIcPZdSqK2+DAYL/4fYl196Rc9hqU8
	 DynGeVyLIFJBYPRdxFeBaa0r2Jnq58cb1M93IPWq26pNDdCHH269Z1HqxjjuO5xVku6ql
	 jGvhWO+xK6pemGWWH55Md17rYhCsN38UuMBoAYrI0e0hSut/guDnADmoCkEI8YTP1og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Received;
	bh=r9Yn4tTmPX1ccwfMajau8ZRKaWeIUfMaXTHB20wB1Cs=;
	b=HMbYIldynklvJ3JQrCqMVMHlH/Reh7l3gcjPqFMN+Tqc8GWj1x+QjpHogfCiPt+cbCSd
	 b43WriT74+0mSYknkGhuwz/P59JgC/KzO0dkzuIV7eIeITZcauTNpFixnwBHQZV0U1/lA
	 zVcCx+fpOYKLFRZBbWA+6Wp8gZH7MzwPgVOLTElolATVpobo/PuDVihPCK8nqjOPDQWOP
	 H/U9jyFRWlzjIG6SKGvgXCZSIQuljvrbC1bfzAgIEVFAsfpE3gtMC4ghcDR+0lFYWtZAO
	 vQlpSHKqEjaXUsr/PBUXJjF9kJnftEOGGcd5vIil//nvd9SxH6y3KLqRQ5ggDwXRKgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUkUOo1N;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E79F606A338
	for <chrome-platform@lists.linux.dev>; Sat,  5 Dec 2026 06:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E79F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUkUOo1N
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dff56e9033so45024b3a.0
        for <chrome-platform@lists.linux.dev>; Fri, 04 Dec 2026 22:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796451025; x=1797055825; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r9Yn4tTmPX1ccwfMajau8ZRKaWeIUfMaXTHB20wB1Cs=;
        b=iUkUOo1Ne+4C/Z8G1R9Frg/KgO2oZlvVlhW047vhBSW/OkqR3eohhJh82tPRH1bRG3
         QyJ0uW/evEPc6Q2Qd7HaLuiQK9rNl0SXDtxOR5yULrP8E522nekSEFw53ly+43KGkAnR
         GYcpwrOzC46mUqhXaqLfTfPp2bLyUKR8O27ojWFGIfLsIs0CsPmc24oZnFHT2dXXQmqn
         c6i/N++UXkQLZ0dYCoINT+NBksbRegciEpztMJ8XhI77EgD0qAN4HsL3JSWUE3aTXkWn
         98XpM5/Hq0GXB7uP22eoj85c0ow5GyTcsatShaVS4inDbxcIBW6N6/LmGddrMYsRR21g
         5V8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796451025; x=1797055825;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9Yn4tTmPX1ccwfMajau8ZRKaWeIUfMaXTHB20wB1Cs=;
        b=dYVtqAtb9qgPCKeqOFv32YW7vHnQ2aQG+97Q8Y24ttAfw7oEn/3NVBNKHUii1ltas0
         9aNcvqbah7MiOow6Q2LlmdiIu2xXZLg6IAFuW8nPT04/xbvpd9VHSaJgx+Y9Ynjdh7Z+
         JaILvksDYGGHCHmnmMwwRNMBUUN+fiJSxCkMqdg/Lwkc7lnodBwzeIoub2kU3cA1N3gK
         vLsGnDyXDrEGf7nTUrTlWbi0QmHI0bvaTYBTTAO9G7LTN886YEOwsoGMrHI0wkMRhWK5
         YM9zdiTJusuaxIsjQwzUEgkrhn1NnY1CirbABeF7/wNyuA6uMUunAyExFGjyi5irJgF4
         OPSA==
X-Gm-Message-State: AB4q+uEW8BsT/zwFhfkN+yAe8HLudG5KwNgDVu5nRA+F3qUsbfRFZfT0
	DlMuSTSlGBamEblHJScBG0ACpyqet9pgUN5eSmE3nr5h6gMiZO/9GS/b0JGUAqg1sQ==
X-Gm-Gg: AZFdTZczqqk4ntY25PKMVp7Xi5IO4PV3jRzeXFUAbY3Yj6iISAiHBeSxEhLMFlXI1JD
	dKFPm35tQnRYgVMcrUpK++U9sBfVrPDwkKQkWA3wPBm6/Twbt8DmmXQy9C0ASHMlUPFKqD2zIHP
	6FQoCnddBrAjI9FPfpFj1Cp20t3pAwolhfkGNyfRXBUMqyNQQ/gKvCasA5saFVbIQ3KijdWBvfq
	3gyTE8+129xouzYpP41JTIZlCD3ulAsCM6WS9nVFJv8QnQQVeoOUqJd1e+retZ8/WLqOeKbNlEK
	PFQM8kB2Onxo4QTi9KPuaVMw2m6oiQsA7WbUreGTxIkCOnunxeOUL38oof/lXTMXIUaqioVFFcR
	TUrmrdlk5bdzrFTgZdUrjoSjbKVoQWEKe3+hLJeAM8f8wZqdmtWlkA6vPLDuKI4iiMDHQIwBkOK
	1c2FZrL3OBVDbSJK80ZEH/vBV1RD/DIaf4a//GJjNlK7aTcZukEe/9ihZ2ZoHjB1CDcd+aRI50M
	DswCNxxi2oi4GGB+eA5QqTVF7a01yo3ZD1UWmabI2aPbxadCowubkt42vpSq11QEuVqq86ZzHjH
	G/pHlY4cl2bMYJwB7/nFFadvA3gidFMoJESLU/6L6bBLwbkBXNUR2jg+UsTfSefrDBETYpezHl9
	v4EiFY2v0QPR3BysaxZRr09GpLPhycu8lL/BaC/zVIYB5t/ROY1mJokeWW2hKdvo8rPrVYwlwB0
	ZmRPGMnhX+OF8=
X-Received: by 2002:a17:90b:3147:b0:3b0:91ce:6726 with SMTP id 98e67ed59e1d1-3b5e0692ad9mr3675824a91.21.1796451023593;
        Fri, 04 Dec 2026 22:10:23 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660944fsm1278491a91.1.2026.12.04.22.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:10:22 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Fri, 4 Dec 2026 22:10:18 -0800
From: Benson Leung <bleung@chromium.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	Prashant Malani <pmalani@chromium.org>, shivakumarmar@google.com,
	bleung@kernel.org
Subject: Re: [PATCH v1 1/1] platform/chrome: cros_ec_typec: Re-register cable
 on late SOP' discovery
Message-ID: <CANLzEksA8_40XbxoaMOk4_bbde6PjHXp+GrYut3gEC2fKxniYQ@mail.gmail.com>
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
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
	protocol="application/pgp-signature"; boundary="b8K5uieUI/wBKrBL"
Content-Disposition: inline
In-Reply-To: <20261204093848.3212079-1-shivakumarmar@chromium.org>
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 22:07:58 -0800

--b8K5uieUI/wBKrBL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Shiva,

Thanks for sending this upstream!

On Fri, Dec 04, 2026 at 09:38:48AM +0000, Shiva kumar Martalu Gachanti wrot=
e:
> When the EC negotiates with docks that trigger repeated VCONN swaps
> (such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
> Currently, cros_ec_typec registers the cable sysfs object early with
> blank (0x0) identity VDOs and marks sop_prime_disc_done =3D true.
>
> Subsequent SOP' discovery notifications are then ignored, leaving the
> cable identity VDOs blank and core cable descriptor properties (active,
> pd_revision, and plug type) stale.

The overall approach makes sense and works well in my real world testing.
It would be helpful to briefly mention the user-visible impact and hardware
where this was observed (e.g., Brya/Redrix with an e-marked cable and a
Thunderbolt 4 dock, where blank cable identity prevents USB4 mode entry),
and note that re-registration is needed instead of
"typec_cable_set_identity()" so active, pd_revision, plug_type, and plug
altmodes are all updated cleanly.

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
>
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

Please include a "Fixes:" tag referencing the commit that introduced
cable registration, and CC stable since this affects stable LTS kernels.
Instructions on how to format a "Fixes:" tag are here:
https://docs.kernel.org/process/submitting-patches.html#describe-your-chang=
es

Yours should look like this:
Fixes: 8b46a212ad11 ("platform/chrome: cros_ec_typec: Register cable")
Cc: stable@vger.kernel.org

Also, it looks like this patch was generated against an older kernel
tree (probably the chromiumos kernel branch chromeos-6.6, given that's where
the Brya/Redrix board is on ChromeOS).
You missed some current maintainers. Please rebase onto
chrome-platform/for-next (or linux-next) and re-run
'scripts/get_maintainer.pl' on the patch file for v2, which gives:

Benson Leung <bleung@chromium.org> (maintainer:CHROMEOS EC USB TYPE-C DRIVE=
R)
Abhishek Pandit-Subedi <abhishekpandit@chromium.org> (maintainer:CHROMEOS E=
C USB TYPE-C DRIVER)
Jameson Thies <jthies@google.com> (maintainer:CHROMEOS EC USB TYPE-C DRIVER)
Andrei Kuchynski <akuchynski@chromium.org> (maintainer:CHROMEOS EC USB TYPE=
-C DRIVER)
Tzung-Bi Shih <tzungbi@kernel.org> (maintainer:CHROME HARDWARE PLATFORM SUP=
PORT)
Guenter Roeck <groeck@chromium.org> (reviewer:CHROMEOS EC SUBDRIVERS)
chrome-platform@lists.linux.dev (open list:CHROMEOS EC USB TYPE-C DRIVER)
linux-kernel@vger.kernel.org (open list)

For a single patch, "git format-patch -v2 -1" will also generate
"[PATCH v2]" without "1/1".

> ---
>  drivers/platform/chrome/cros_ec_typec.c | 20 +++++++++++++++++++-
>  1 file changed, 19 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/c=
hrome/cros_ec_typec.c
> index c7781aea0b88b..8cfce61965674 100644
> --- a/drivers/platform/chrome/cros_ec_typec.c
> +++ b/drivers/platform/chrome/cros_ec_typec.c
> @@ -859,6 +859,22 @@ static int cros_typec_handle_sop_prime_disc(struct c=
ros_typec_data *typec, int p
>  		goto sop_prime_disc_exit;
>  	}

Watch out for the error path right above this hunk:

	ret =3D cros_ec_cmd(typec->ec, 0, EC_CMD_TYPEC_DISCOVERY, &req, sizeof(req=
),
			  disc, EC_PROTO2_MAX_RESPONSE_SIZE);
	if (ret < 0) {
		dev_err(typec->dev, "Failed to get SOP' discovery data for port: %d\n", p=
ort_num);
		goto sop_prime_disc_exit;
	}

Previously, "port->cable" was always NULL on entry to this function, so
jumping to "sop_prime_disc_exit" (which calls "cros_typec_remove_cable()")
was a no-op. Now that "cros_typec_handle_sop_prime_disc()" can be called
when a placeholder "port->cable" already exists, a transient
"EC_CMD_TYPEC_DISCOVERY" error will tear down the existing placeholder
cable.

Please return "ret" directly there instead of jumping to
"sop_prime_disc_exit", so the placeholder cable stays intact and the
"PD_STATUS_EVENT_SOP_PRIME_DISC_DONE" event remains uncleared for retry.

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
> +	}
> +
>  	/* Parse the PD identity data, even if only 0s were returned. */
>  	cros_typec_parse_pd_identity(&port->c_identity, disc);
> =20
> @@ -1064,7 +1080,9 @@ static void cros_typec_handle_status(struct cros_ty=
pec_data *typec, int port_num
>  	}
> =20
>  	if (resp.events & PD_STATUS_EVENT_SOP_PRIME_DISC_DONE &&
> -	    !typec->ports[port_num]->sop_prime_disc_done) {
> +	    (!typec->ports[port_num]->sop_prime_disc_done ||
> +	     (typec->ports[port_num]->cable &&
> +	      typec->ports[port_num]->c_identity.id_header =3D=3D 0))) {

Thanks,
Benson

--b8K5uieUI/wBKrBL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxOqygAKCRBzbaomhzOw
wofQAP4oGbDCSk7zjeQslvHJxPQ8Pylt7a3i6T7IzkdqJOu/OQD9F5asGSl67a6e
xWu9w6xTpXOEL8O5+U85bxANZF1CXw4=
=gAVH
-----END PGP SIGNATURE-----

--b8K5uieUI/wBKrBL--

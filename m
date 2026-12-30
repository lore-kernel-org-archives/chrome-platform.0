Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607635;
	b=LatKrZWyFh4wKhHxCKiTOQvOSvhOL2uSLXrezHZJrd1/nMRXzYok9BCa4BQrIwkIqbp1
	 0CKibdSCrKaVCnCkt9BKr9ufEPzs1wzxhunxgahd599ZETagpQkYAtkGYOb2Bajx5qS+P
	 CX3NA6bxydbGc9sAJEn3MDh43s1VZMasX/U+AC7L41rmVyWI+fALRECkIa5yjbXf/a5nG
	 L59pIJd3xVDzDAMOtebSVCM9f49hX7gM/jWct9NGNAJ8kBFlXc/pdJB5CcOzbol2AUgA8
	 4B1Vwo5LaXioEsg8hglgRJb9koBP/ZeHG68YgCvGWjPmp4+3ET7SSMHGJSBCoy3Dm1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607635;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ch61SzS3g/nvsEqnkPKqiS29E+P7X2ox4kKokC+CTuE=;
	b=0SPSm/RuQ1eMr9X3YlA2/G7AffkJ8CSZ2rvf00coT9D8BuPSt8wUE1q9YXcRfRV6Ouot
	 zdT4T7sZK3ARqidtWfURxJBIOXcEgi4SLZuklDSAcND0iGrKntRU/3OSc3b98WS0/TDRO
	 zU84Bf+9uI1fwvOgkEEyI/zg0bx8sNEIx00xoeiKiwslHmHgLGrpgVCVD6yxB4u2GUhDw
	 FV75UWAj7SIcgMXNTyd/hjnA2v4AW/aCMj75AkgzDZopj+glvVJlt7g/H4TMjm/TGFwb8
	 ucxnaQqUWVfEsfkMDy39u3Iv/FKF3sEov8dSbLjF6vYiT/xs5oIlx0C7QM8xLEFQGFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FR5XeYi+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1203C606A31F
	for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 05:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FR5XeYi+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02271F000D9;
	Wed, 30 Dec 2026 05:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798607634;
	bh=ch61SzS3g/nvsEqnkPKqiS29E+P7X2ox4kKokC+CTuE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FR5XeYi+Y+00UAewnhth6z20Qh0xMrg48hdSQoe//sj+Fc5O9wWHfFct+Ze1DxwtM
	 hm3nuxb9dyU6VSJIMIdoHPB7siLquisi3CuxdirurGSLWUH+uUH+hQhuVLi/HNp7mx
	 /tr1NNj/ZOfDltM0F/3iw6PQp2wcdTIcmpbaVfxNrVw22NnQGdtJ3CrnzGDqTVgDEk
	 zF09x18kuyUIsEI7xnBkXe5BrzlXbQNKEpRdOd3tyCLqTozQXQIl6QO53dl7lrhthS
	 9BAauxdbbg0/PNuMPh5sh72XQkdsMcy9YcqLga3++bJqQ7pPhnLYEjTWvt8l/qYeiH
	 PpZfb55SoxQeQ==
Date: Wed, 30 Dec 2026 05:13:52 +0000
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Matt DeVillier <matt.devillier@gmail.com>
Cc: Benson Leung <bleung@chromium.org>, chrome-platform@lists.linux.dev
Subject: Re: [PATCH] platform/chrome: chromeos_laptop: skip I2C clients
 already in ACPI
Message-ID: <azSTEHoBgvT0k1cj@google.com>
References: <20261225193536.3188834-1-matt.devillier@gmail.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225193536.3188834-1-matt.devillier@gmail.com>

On Fri, Dec 25, 2026 at 01:35:36PM -0600, Matt DeVillier wrote:
> @@ -77,6 +78,69 @@ struct chromeos_laptop {
>  
>  static const struct chromeos_laptop *cros_laptop;
>  
> +/*
> + * Firmware that already describes a peripheral in ACPI does not need a
> + * legacy I2C board-info client. Instantiating one races ACPI enumeration
> + * and can occupy the address so the ACPI device fails to probe.
> + */
> +static const struct {
> +	const char *type;
> +	const char *hid;
> +} chromeos_laptop_acpi_hids[] = {
> +	{ .type = "cyapa",		.hid = "CYAP0000" },
> +	{ .type = "elan_i2c",		.hid = "ELAN0000" },
> +	{ .type = "atmel_mxt_tp",	.hid = "ATML0000" },
> +	{ .type = "atmel_mxt_ts",	.hid = "ATML0001" },
> +	{ .type = "isl29018",		.hid = "ISL29018" },
> +};
> +
> +static const char *chromeos_laptop_i2c_acpi_hid(const char *i2c_type)

The table and new helpers are only called from __init paths, so they could
be marked __initconst / __init.

> +{
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(chromeos_laptop_acpi_hids); i++) {
> +		if (!strcmp(i2c_type, chromeos_laptop_acpi_hids[i].type))
> +			return chromeos_laptop_acpi_hids[i].hid;
> +	}
> +
> +	return NULL;
> +}
> +
> +/*
> + * acpi_dev_present() matches HID even when _STA reports the device as
> + * absent. Only treat the HID as present when ACPI will enumerate it.

Are you sure about this?  acpi_dev_present() -> acpi_dev_match_cb() ->
acpi_match_device_ids() -> __acpi_match_device() already checks
device->status.present.

If acpi_dev_present() is sufficient, chromeos_laptop_acpi_hid_present()
can be dropped.

> @@ -743,20 +807,35 @@ chromeos_laptop_prepare_i2c_peripherals(struct chromeos_laptop *cros_laptop,
>  	struct i2c_peripheral *i2c_peripherals;
>  	struct i2c_peripheral *i2c_dev;
>  	struct i2c_board_info *info;
> +	int n_peripherals = 0;
>  	int i;
> +	int j;
>  	int error;
>  
>  	if (!src->num_i2c_peripherals)
>  		return 0;
>  
> -	i2c_peripherals = kmemdup_array(src->i2c_peripherals,
> -					src->num_i2c_peripherals,
> -					sizeof(*i2c_peripherals), GFP_KERNEL);
> +	for (i = 0; i < src->num_i2c_peripherals; i++) {
> +		if (!chromeos_laptop_i2c_acpi_present(&src->i2c_peripherals[i]))
> +			n_peripherals++;
> +	}

Some boards list multiple "trackpad" (e.g., dell_chromebook_11_peripherals).
If ACPI describes only one of them, the other will still be in
i2c_peripherals.  Should all entries sharing the same dmi_name be skipped
once one is present in ACPI?

> +
> +	if (!n_peripherals)
> +		return 0;
> +
> +	i2c_peripherals = kzalloc_objs(*i2c_peripherals, n_peripherals);
>  	if (!i2c_peripherals)
>  		return -ENOMEM;
>  
> -	for (i = 0; i < src->num_i2c_peripherals; i++) {
> -		i2c_dev = &i2c_peripherals[i];
> +	for (i = 0, j = 0; i < src->num_i2c_peripherals; i++) {
> +		if (chromeos_laptop_i2c_acpi_present(&src->i2c_peripherals[i])) {
> +			pr_debug("skipping %s, already described in ACPI\n",
> +				 src->i2c_peripherals[i].board_info.type);
> +			continue;
> +		}
> +
> +		i2c_peripherals[j] = src->i2c_peripherals[i];
> +		i2c_dev = &i2c_peripherals[j];
>  		info = &i2c_dev->board_info;
>  
>  		error = chromeos_laptop_setup_irq(i2c_dev);
> @@ -771,16 +850,18 @@ chromeos_laptop_prepare_i2c_peripherals(struct chromeos_laptop *cros_laptop,
>  				goto err_out;
>  			}
>  		}
> +
> +		j++;

Since it is a 2-pass scan, if the ACPI status changes between the two
passes, j could exceed n_peripherals.

> @@ -795,26 +876,39 @@ chromeos_laptop_prepare_acpi_peripherals(struct chromeos_laptop *cros_laptop,
>  	struct acpi_peripheral *acpi_peripherals;
>  	struct acpi_peripheral *acpi_dev;
>  	const struct acpi_peripheral *src_dev;
> +	const struct i2c_peripheral *src_i2c;
> +	const char *hid;
>  	int n_peripherals = 0;
>  	int i;
>  	int error;
>  
>  	for (i = 0; i < src->num_acpi_peripherals; i++) {
> -		if (acpi_dev_present(src->acpi_peripherals[i].hid, NULL, -1))
> +		if (chromeos_laptop_acpi_hid_present(src->acpi_peripherals[i].hid))
> +			n_peripherals++;
> +	}
> +
> +	/*
> +	 * ACPI-described devices that still need the legacy software-node
> +	 * properties, such as the Pixel touchpad keymap.
> +	 */
> +	for (i = 0; i < src->num_i2c_peripherals; i++) {
> +		src_i2c = &src->i2c_peripherals[i];
> +		if (src_i2c->properties &&
> +		    chromeos_laptop_i2c_acpi_present(src_i2c))
>  			n_peripherals++;
>  	}
>  
>  	if (!n_peripherals)
>  		return 0;
>  
> -	acpi_peripherals = kzalloc_objs(*src->acpi_peripherals, n_peripherals);
> +	acpi_peripherals = kzalloc_objs(*acpi_peripherals, n_peripherals);
>  	if (!acpi_peripherals)
>  		return -ENOMEM;
>  
>  	acpi_dev = acpi_peripherals;
>  	for (i = 0; i < src->num_acpi_peripherals; i++) {
>  		src_dev = &src->acpi_peripherals[i];
> -		if (!acpi_dev_present(src_dev->hid, NULL, -1))
> +		if (!chromeos_laptop_acpi_hid_present(src_dev->hid))
>  			continue;
>  
>  		*acpi_dev = *src_dev;
> @@ -832,13 +926,31 @@ chromeos_laptop_prepare_acpi_peripherals(struct chromeos_laptop *cros_laptop,
>  		acpi_dev++;
>  	}
>  
> +	for (i = 0; i < src->num_i2c_peripherals; i++) {
> +		src_i2c = &src->i2c_peripherals[i];
> +		if (!src_i2c->properties ||
> +		    !chromeos_laptop_i2c_acpi_present(src_i2c))
> +			continue;
> +
> +		hid = chromeos_laptop_i2c_acpi_hid(src_i2c->board_info.type);
> +		strscpy(acpi_dev->hid, hid, sizeof(acpi_dev->hid));
> +		acpi_dev->swnode.properties =
> +			property_entries_dup(src_i2c->properties);
> +		if (IS_ERR(acpi_dev->swnode.properties)) {
> +			error = PTR_ERR(acpi_dev->swnode.properties);
> +			goto err_out;
> +		}
> +
> +		acpi_dev++;
> +	}

Same 2-pass concern (though partly pre-existing): acpi_dev could go out
of bounds if the status changes between the two passes.

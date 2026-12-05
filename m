Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796448303;
	b=Wy4HZmIu7h8VHpI+c74FF3J5v5oSWtZcK1hQamqP54Bhbgs94lXR82K2aCmJR8qJyaEv
	 J+NuJX4PBGX+nZLYmzJT7D99ca2vMURmK99d+OTciMfjoy6R3riD96/uKZAMhir/Uyj2X
	 kspoG5XEsIeocV4wTjcFf/9jmDTDMowDVwYMwd3VBlZjqqFfNounTePwCNN5t3WA/EqGi
	 cmLEFy8qroc2FeliA/zurGTXhJx4RWNG/yRt8oKPk7XIxU87CYyouMFPq6mUb44XaAPc8
	 13tZrFlKSVrhhNhA0duf3rTjY+wF6VOLOa0WsXbL7Rvx4wXzyzG8IaurSJ9rYMgbn3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b5nOWmA+A9t9kOWxfp7GbwctH0+ryM+O81hLCJ6XaN0=;
	b=4cIC6yQkwE3EQZg7XA61uTYsOYhgkRvYEAROiKl9EtdXOZ9lPmdtlsnAsymVaQkQXmmF
	 0hjRxfoOXgh7mWT7BC7qLXD4l4a//k0TGc+IugIjVOaYEny7XdPodd7D+21F73qIRS11i
	 P1O5pFJMNRvV6yO65hB4d4/S7OVk6H8rYTAej4QYMUt6uqnBwJel3EvDAF4odmt7fW+XW
	 ajjBnZkJuiEnxrosMvH1a5uf99LQ+s3eTrwlCSOu98Yol8XZBpikXo6/H6BTEwRAUBSNk
	 ZikJg6s2Kbh9wyVWVVxN91plPtMsgn6vXUA6nhEjSPrPbpYBrFjjOQn9PobNHLoVAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="VAbMK/Xo";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F171B606A32D
	for <chrome-platform@lists.linux.dev>; Sat,  5 Dec 2026 05:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F171B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VAbMK/Xo
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso846174a91.3
        for <chrome-platform@lists.linux.dev>; Fri, 04 Dec 2026 21:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796448302; x=1797053102; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b5nOWmA+A9t9kOWxfp7GbwctH0+ryM+O81hLCJ6XaN0=;
        b=VAbMK/XoraQlbFAteysogrUwvnxT7TwrsaYP4vphB7DhB914xPV4meEHrVAD5e91Kb
         5UZzbJ00rSsO6OSOqg17uBJ2NfvPpGYDyoQ/OJKnL0KwyhxRnJ/kRV7kQzRSFQ30HueC
         o4bd8DQxvAfa0P0M8nvrfzXKf0i+aFAJ3EvuiSgpNljvZDu7OchDo3DaVfsWGp3f57zp
         sT8c4x+Loaw+WmzZka7ivTKYySDSRa6NhYHW8BQUE7NkSoFcI6SJQfFOG1AomWrvwmh1
         0wuTG6loYOkfTDSOt/bTIIJ1rXSCbCOJfb5Fv62CfjZTvodL7x66NtEprIjO9KC3Tx/J
         waGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796448302; x=1797053102;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b5nOWmA+A9t9kOWxfp7GbwctH0+ryM+O81hLCJ6XaN0=;
        b=B9MvXNA42CLpTsKG8VLkOZX4Ckiqx3PYwBKtdNbP3QwQOf7iNMLTgIWfWXy8l1wslZ
         0hm33ioF4pM5KpPqDVdsTYBCQOF5I54PFgotpb6UlAWmKNGKF3vMCEUeixNOVdmYwsKO
         yj1/2OGEeT1I581c2ockh46z3L7ntwoHZZkOxhwd1l9jfXUdZ7H/D0QqaZutRraqW7oh
         HmcNJSer5yDzi9yxTznmWDyxhNnJl/HoeY6kqlIj6zchfLrrLH5yDamueypM6CxNuM+o
         7W+sV50htU+JHzgaTElkJbo7qC6fFhVnA7hG4cG7Afuy4dtEahqTV4ZCOeXqn5M+TqOR
         ZUVQ==
X-Forwarded-Encrypted: i=1; AL+hErETMxx4EMVIm3liwDaL45VwjATkuq80W/F7jKk1xvw40+NBOqJeH3fmPr2b8kGVmsDTJAQ9cLIrOWF6uEdh1PM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFDNGHVK+UlGm8XX0hjoqwCWDpcuOvWdTYKT3364bXq3jKB6R74
	CIMdJtn+oDFGj8MOPNCgZgoxLXIbCDQSs4j9csaX4Fp5b/T1mA0OHWLsExZftEgGDA==
X-Gm-Gg: AZFdTZcgF2BoRCXYrwTds2qOFZINUwaNLxYF05AOvbfWAON7srR6WRYl/Ir37etVdon
	k0jomd3WgPNq6J2f/1/K6iA1Us8Y6Hfgo+pFz0A/eMLtA3zFSQNjU8B8n7JZVLeb80bYsjoZYjG
	6wh8Zypsi7Fc4OnAPImMdjLbIfhrcoBkX5AR86SsSWjMtEXB4QjcU/s/cKpTZT+Sng/ctWY+khy
	OE4Zm0Qt8FHIDQ+VCj2gMgnQx67tphNf6OXyV/5SRzhDggxkHdKlyjzS61bpJXgCBs7RwHIyHC4
	FBdLUXRZ3LrBe/klL53SW0kZ44TmkAgWphKHvo7yxJgGJW5gjUtNpB6PSV3444ggFUUNiVzSI/Y
	SUUTW26STtr6kw7Gc3GXA1zsktWMET02JxYir4xN8AuSAWwRvlzTjroLyy9oRZxxWFVOUaVM4XG
	S06famu+kdpx2qP0uuMcg32NI/62pkBJSh1gSCkHAs5p9ahL0YmxzxJxYd90VxX1osLmSs00IqT
	g7fX5+lLDgmrDv9DQhhocclCQplis5MBgUx/XsnPbJm59YAYjTNsz9X0cquSWzlTiw7gFx4Eaoi
	7BJNNqhuYZhq7aqR4dK5fZAbaua+i7+M3cwfm1zYFXGHxGKnSUYDOied6e/lv6BIpAtbfshh2Gh
	z/3GJo3XqLvoQlPz/NH7xl1XP/HvmQzP/5v2IdW3svpMQmcS50zZHG3f4B8+QHyXerq92Hm5wGJ
	fuB75vPGiu
X-Received: by 2002:a17:90b:590f:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3b5e067e6bcmr3610447a91.62.1796448301388;
        Fri, 04 Dec 2026 21:25:01 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm12378959a91.16.2026.12.04.21.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:24:59 -0800 (PST)
Date: Fri, 4 Dec 2026 21:24:56 -0800
From: Benson Leung <bleung@google.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>, patches@opensource.cirrus.com,
	linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 6/6] gpio: cros-ec: Fix firmware node reference count
 underflow
Message-ID: <axOgJ-HVH6bam_qk@google.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>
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
	protocol="application/pgp-signature"; boundary="BSZNOvbqVpHSGCqg"
Content-Disposition: inline
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>

--BSZNOvbqVpHSGCqg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 10:45:51PM -0800, Dmitry Torokhov wrote:
> cros_ec_gpio_probe() attaches the underlying EC protocol device's
> firmware node to the child platform device using device_set_node()
> without taking a reference. On teardown, platform_device_release() drops
> a firmware node reference and removes any attached software node,
> underflowing the protocol device's reference count and prematurely
> tearing down an attached software node.
>=20
> Take a reference with fwnode_handle_get() when attaching the protocol
> device's firmware node if the platform device does not already have one,
> and register cros_ec_gpio_put_fwnode() via devm_add_action_or_reset()
> before devm_gpiochip_add_data() to clear the platform device's node and
> drop the reference. Because devres runs in LIFO order, the GPIO chip and
> acpi_gpiochip_remove() on the parent device finish before the node is
> cleared, and device_del() unbinds the driver before
> device_platform_notify_remove() and platform_device_release().
>=20
> This preserves ACPI companion attachment for acpi_gpiochip_add(), which
> inspects the parent device while cros-ec-dev does not propagate it,
> while gpio_chip.fwnode is also assigned explicitly.
>=20
> Fixes: f837fe1bffe6 ("gpio: Add ChromeOS EC GPIO driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Reviewed-by: Benson Leung <bleung@chromium.org>

> ---
>  drivers/gpio/gpio-cros-ec.c | 26 ++++++++++++++++++++++++--
>  1 file changed, 24 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpio/gpio-cros-ec.c b/drivers/gpio/gpio-cros-ec.c
> index d06d74bd86d8..4a77ff3acd54 100644
> --- a/drivers/gpio/gpio-cros-ec.c
> +++ b/drivers/gpio/gpio-cros-ec.c
> @@ -155,18 +155,39 @@ static int cros_ec_gpio_ngpios(struct cros_ec_devic=
e *cros_ec)
>  	return response.get_count.val;
>  }
> =20
> +static void cros_ec_gpio_put_fwnode(void *data)
> +{
> +	struct device *dev =3D data;
> +	struct fwnode_handle *fwnode =3D dev_fwnode(dev);
> +
> +	device_set_node(dev, NULL);
> +	fwnode_handle_put(fwnode);
> +}
> +
>  static int cros_ec_gpio_probe(struct platform_device *pdev)
>  {
>  	struct device *dev =3D &pdev->dev;
>  	struct device *parent =3D dev->parent;
>  	struct cros_ec_dev *ec_dev =3D dev_get_drvdata(parent);
>  	struct cros_ec_device *cros_ec =3D ec_dev->ec_dev;
> +	struct fwnode_handle *fwnode =3D dev_fwnode(cros_ec->dev);
>  	struct gpio_chip *gc;
>  	int ngpios;
>  	int ret;
> =20
> -	/* Use the fwnode from the protocol device, e.g. cros-ec-spi */
> -	device_set_node(dev, dev_fwnode(cros_ec->dev));
> +	if (!dev_fwnode(dev) && fwnode) {
> +		/*
> +		 * Use the fwnode from the protocol device, e.g. cros-ec-spi,
> +		 * so acpi_gpiochip_add() sees its ACPI companion. Clear it on
> +		 * unbind so platform_device_release() does not drop a parent
> +		 * reference or tear down a shared software node.
> +		 */
> +		device_set_node(dev, fwnode_handle_get(fwnode));
> +		ret =3D devm_add_action_or_reset(dev, cros_ec_gpio_put_fwnode,
> +					       dev);
> +		if (ret)
> +			return ret;
> +	}
> =20
>  	ngpios =3D cros_ec_gpio_ngpios(cros_ec);
>  	if (ngpios < 0) {
> @@ -180,6 +201,7 @@ static int cros_ec_gpio_probe(struct platform_device =
*pdev)
> =20
>  	gc->ngpio =3D ngpios;
>  	gc->parent =3D dev;
> +	gc->fwnode =3D fwnode;
>  	ret =3D cros_ec_gpio_init_names(cros_ec, gc);
>  	if (ret)
>  		return ret;
>=20
> --=20
> 2.56.1.915.g69d5ec7298-goog
>=20
>=20

--BSZNOvbqVpHSGCqg
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxOgKAAKCRBzbaomhzOw
wohvAQDSiLlFpD/OG8BAZlcL05ynlkv6m93xKhomlYbbvifk6gEA9uadbKyPMICD
ihc6skQ8dz1KtU33EgJQVyd7ShSeJQI=
=7Smg
-----END PGP SIGNATURE-----

--BSZNOvbqVpHSGCqg--

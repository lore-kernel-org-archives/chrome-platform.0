Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505104;
	b=bkSL2vv8jmRvgEmW8lWeFGYtr4zaMhx5uqZBlIeh4d18zowNV4bUitkwjg2eSq3hYonQ
	 9PE1myNGZ9SIQNaZaHvEHaUWPGbWT2pF5vWaoktJdDKUAnmOu6dBqTMC3+pseHD1dZBK8
	 8Fmo4OSnGoOz7WY1Y6xXGxp9/A8zdwyt+88fKUH/Jqgm21H2cvUsO2yB/2Ugt5Amcxx1u
	 fq0NmxMaOU1Foo7Ue3Sf6sj2Zmzd7vfUAxX/us1gsJPgUco5doyRkt9Z5o9FM6N0nJJxJ
	 bJdGhOVVERo/V0FL+vBVI447IOwmgVpywo74zzeScOQ2p1R1W4qiulnMUa/q97hSk4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505104;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6M8lK/IsM5BwA2MOinEoQfsdnKJfdN741tqfS8cFsMU=;
	b=UAXhlZqXYHlurNurMd55NC28Wopg0q36BG/+opV2EWsJpjqgsrxN98HMhdtw2keXVAMJ
	 vXGwT5kdWkJ+NKHSRGWrR6EBIoDtyXtwC65R3M6zCuVWB+HQulkp3ytLsp0WApZ2RVH+v
	 ROT+InWtHQoEN0TWAUEDDCiHy4pXCJrQrv31E3ZQLhFuKJnjsQgNH5SBiHUmfddE4XR/N
	 sXw63FyfscimLaIfuE4c2y8J3ncw9c9w0dYDQ9zQ013/mlZ4iuV65kN7UM32qL/m42iOg
	 mfDbbLj4+GOas2yNO8sQECZVV7bFdWBolRhZBYjxl9fezegWVSfNiHCamJVYtXtCFXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7nrQqZL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722AF606A322
	for <chrome-platform@lists.linux.dev>; Sat,  5 Dec 2026 21:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7nrQqZL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15BE61F00A12
	for <chrome-platform@lists.linux.dev>; Sat,  5 Dec 2026 21:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505104;
	bh=6M8lK/IsM5BwA2MOinEoQfsdnKJfdN741tqfS8cFsMU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=n7nrQqZL9lw5Opyx7/kAmOOgBM4r5NL+FjnHu/3lPJSOzGgVFKvx7prskRMrXckpB
	 qb5qHVgoS4ww8vQjhBh9wJ45ztMsSN3Dt/IzOnKGZuYz6S+l/jBRxd8phsP9vkSfCP
	 xEX0aoQvQsvGUrKfd/iF6ojEOOfJyfWmR5VNg7k4dGWNFVSzJU4ycJzzwet2UGqkzX
	 OLU8KTrOSxompgdJagwPUGGx1K5DlTAya7BpFwJJRiXn2xp3fozH+IwptTiVcBCFxG
	 BDcT2t6YdWPjJwaZYXK4vhFJv8hPK5Q+gSDVMV2Tg2viWl1FkG7UCfMybVTcvz+D8Q
	 ba4pTuzDCKM7w==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c1b8120565so1369630e87.3
        for <chrome-platform@lists.linux.dev>; Sat, 05 Dec 2026 13:11:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFv6hK+OaI8Q7dGxuA7GzVCOONNU7R/+92h0S9gJcz2wJHj5+qbsD70a+lB/aNuuuowQ0jxCyn031DDacafKpE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGh+0tl8xBs1YN2fmikqlM9vW6qiXYxu5KIHKFAtrgyONc7X/C2
	TYGBCLicE/cGGp1dZa4uxpo8cfG9YZ/OXmInvWVvd8hnVjFUXmU/jxIWhfQxHUx8Tgdkv0A8Qku
	yToFmqiWQRDEO3+POI7DzKpXjBnCKSPI=
X-Received: by 2002:a05:6512:3993:b0:5c1:4fda:9a09 with SMTP id
 2adb3069b0e04-5c38621e73dmr1394470e87.63.1796505102864; Sat, 05 Dec 2026
 13:11:42 -0800 (PST)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com> <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:11:30 +0100
X-Gmail-Original-Message-ID: <CAD++jL=WWLxQ98g-75RuGBSgyeEM50sc1SQVi3YZ=1h9RLHtiQ@mail.gmail.com>
X-Gm-Features: Aa3M54o0hGUNsv_6fyAjVvom9dZ50pbsM4kC6jBE6ZHevVxDwozrfpTx5s3e4h0
Message-ID: <CAD++jL=WWLxQ98g-75RuGBSgyeEM50sc1SQVi3YZ=1h9RLHtiQ@mail.gmail.com>
Subject: Re: [PATCH 6/6] gpio: cros-ec: Fix firmware node reference count underflow
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Stephen Boyd <swboyd@chromium.org>, patches@opensource.cirrus.com, 
	linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:47=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:

> cros_ec_gpio_probe() attaches the underlying EC protocol device's
> firmware node to the child platform device using device_set_node()
> without taking a reference. On teardown, platform_device_release() drops
> a firmware node reference and removes any attached software node,
> underflowing the protocol device's reference count and prematurely
> tearing down an attached software node.
>
> Take a reference with fwnode_handle_get() when attaching the protocol
> device's firmware node if the platform device does not already have one,
> and register cros_ec_gpio_put_fwnode() via devm_add_action_or_reset()
> before devm_gpiochip_add_data() to clear the platform device's node and
> drop the reference. Because devres runs in LIFO order, the GPIO chip and
> acpi_gpiochip_remove() on the parent device finish before the node is
> cleared, and device_del() unbinds the driver before
> device_platform_notify_remove() and platform_device_release().
>
> This preserves ACPI companion attachment for acpi_gpiochip_add(), which
> inspects the parent device while cros-ec-dev does not propagate it,
> while gpio_chip.fwnode is also assigned explicitly.
>
> Fixes: f837fe1bffe6 ("gpio: Add ChromeOS EC GPIO driver")
> Cc: stable@vger.kernel.org

I dunno about that, nonurgent fix I'd say, stable, not so sure.
Bartosz will decide.

> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

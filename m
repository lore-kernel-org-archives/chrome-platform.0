Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280412;
	b=gL2Xhace04uzMABfn/E4cNu6Gm/3VU0JZI5WrK+c4u5tiCAF6lDjpuQSpnSwevg+dpOk
	 DbKlUTgBCQNtw/IodjjzFBglJQXO5PcS3TeXCS/cuhyFJ5/CdpsArDVMlVdAW4S3Cky7P
	 caPLKYPC3/ZTCQJGER9ObNpn5tfS7v2MW3VkoriGphrss1LL6bLSYNV3jjjYshS3af8ca
	 +iRqZXXurHwI5ix29QIUsfgtydtOpzDDE6/41Va0eg6RmxoMngZRe5GnYYP3ThHH+/pFO
	 YS5G2grDITdAdChPeTnqUg447VOKlP3AXVWsDs1sFmF+wVUm1EkBCssBGyRSXJoWfQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tJZU7/LPVjZghKbxCS1y6tFA5j8cD988lgyxU7cwROY=;
	b=TMviG4OZl8U+khebFg2M9lmoEYh4nZG4l1NGfrQStXMOJM4MJdkR9f4n0be4AnBCL70N
	 K1ffOOp1YD46Ghq4yqslRofVCtNL4w28vVFJIBNE2E0k+kNopsHF2PlVAYIQjCQ6Bb2wY
	 +arGFuRwf/iu5t4aoCBDtPHe/wV6H4LqtUa/wIKeNT2+SfCIZzMbnxXR81L6VsRhulvXd
	 uy9s0bGPEcB8hqkoUVwcLN770r22NwARLahLo+55sI81WcHJW3xgHrWZE0RGANJDYLF+1
	 qiu/lc4nv1kEZrhEAygBA2xLoMCMNchT+o/V45hu+58+NdIDOEr1G3jchPIrSI8UWyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pf4un7aT;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12C0606A32C
	for <chrome-platform@lists.linux.dev>; Thu,  3 Dec 2026 06:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12C0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pf4un7aT
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so4401209a91.3
        for <chrome-platform@lists.linux.dev>; Wed, 02 Dec 2026 22:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280411; x=1796885211; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tJZU7/LPVjZghKbxCS1y6tFA5j8cD988lgyxU7cwROY=;
        b=pf4un7aTznmLFzaUpkbD3vlH/26Y05eBWeRfJspgbYeIRtDWk8z5zmTQGh+vSwdHCw
         xMWTQHybFrSx9V+h4+bzCSbeunajLIpyBOYM/n8Hv6Fkh/tAZiEm3QhgUavcXU8bSqia
         fkklzS38enLjS/W/KXzJJUn6wCSX3yVc1gXgmyTKLHA+ue+Gu2nz2chvoPe8/vayLQha
         +/81qPCNSE4GKzQSv1adiAlfXHvetaUqsPo5e3GchnKmoMFdoirpejuKLYiYgfpokHgw
         4duAPVz4tp4g1XnVoFxdhxlXBX50vpOOHFk7VxrapxULkvAQvasFtou4EMLLJdVx8rxH
         e2pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280411; x=1796885211;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tJZU7/LPVjZghKbxCS1y6tFA5j8cD988lgyxU7cwROY=;
        b=rIYTaGD/8WthlLEdHV3GKXO5FSTSzn/hNzojc2qw+sAQCc7UY5U/1ZzBmI4OdJtjxI
         9QptyWE4knQELKmXERWkT4cFpnzd5PmI988V2vagUeYtR5es74NfQlg5fyIprG9hETCt
         bAoSHXwZbLVGaWY77CYGba4714lgCBpa7pRmDBOsvrMW/73feSw3hjV3UH3RJACF3w8A
         iwpD74WOy5StbG6/AAEAPtOJ2DdwMaZRMK8q0PXSTQuX6XqjlEHEwBH/fA3UL61JynFr
         jgeyy+R6Mpnyrc4s3VXOy7Q1iIH4zTJf871nsa4V+6Lm3qcQCam9hJZvaDPXLV03nAUp
         FUsA==
X-Forwarded-Encrypted: i=1; AL+hErGa8guEpQyzZ9bSAtExFtnlcmmGxcw6U/WZZOuUzrMwdy9vq20Hy+HU8j04khwILS6ERnnFe5wsCAChv89p9Dk=@lists.linux.dev
X-Gm-Message-State: APuU4Z/BsqiD7DTbcFfXID4r1gBx0HVlUYwzV1SRCaeE86f59p24lq71
	F1dakfOoMqqJdsH2PGV/chtbTDYE1nB+yRto3vAGncyrcgyLmOjJDD6F
X-Gm-Gg: AZFdTZeO+S8K1qd8UEk43DCGjrY9InT4eNI0IU0kHRLX25w85edm2hl7cAE1+JndC/a
	UAut7NdmzWMTRwHrcrL+7mOem+PsiUd4+LelrqMo8/Y47oa5zKg7ksdnKWS7YNo31u5Kzfrj0s9
	VBP37W2mXl6ToWFc4gPXJu4u2iusQlfbGtuFYDj5o8RL5miSh/7zKx+LG20HnCi2LhM1GC4gm+l
	XYbeqBvFpVVyE5y35fCDVcQ8V0uHtRt+pmG78l9rtOXKrT+Q+B4KAYhqRUUSFzTT81t7JbPGVS+
	8NJqN3rwhkkiw22Or1posr1PIencIxJ7kRCq3XnGgEQh7FhUl3NT/cn76tvEU4hZ4qdmLqxvciS
	gWBe8HsG8VfhnSmSFbaBEFeYzg2AUQHGmUYChEcx+n0Or0MbgZ4EU5tFDBKKaFVl00QHQxj2kmn
	1HDaOUXTGPD9+NBQ2xH4LgGDmDhxvUrSnII2aKSOt8AgDrzbUAXWsUMNCajInYxTIK8bdzkqp9e
	Kl3Bahliz+T1YzxGpjHtTuTrxmtSDLA3Xdx16HPt/dThqMiYD1JixKy12edHqXAoVqQZohoLSTe
	fi/4Fie62ImFybtDVEXk3U7uxz+G6FLs2EagV2os9hLMb6KFkTKLStgw3iY3CpyIyHgUHlC+Wgs
	uYAhwy4jdlcnEKeLz
X-Received: by 2002:a17:90b:278c:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b41c97ac78mr45782906a91.53.1796280411001;
        Wed, 02 Dec 2026 22:46:51 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:50 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 0/6] gpio: fix firmware node reference count underflows
Date: Wed, 02 Dec 2026 22:45:45 -0800
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABkQEWsC/yWMQQqDMBBFryKz7kDiwqpXKV0kZqLjIglJq6J4d
 6d18+F9eO+AQpmpQF8dkGnhwjEI6EcFw2TCSMhOGGpVN1oGx8QRTeY9BoN+DdERet5Q25aermu
 08hbETpnk/pdf75vL1840fH45OM8LgkyFoXsAAAA=
X-Change-ID: 20261202-gpio-arizona-fwnode-fix-1b8e7d9610fb
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
 Stephen Boyd <swboyd@chromium.org>
Cc: patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, 
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Several GPIO platform drivers attach a parent MFD or underlying protocol
device's firmware node to their own platform device using
device_set_node() without taking a reference. On platform device
teardown, platform_device_release() drops a firmware node reference and
removes any attached software node, underflowing the parent or protocol
device's reference count and prematurely tearing down an attached
software node.

Assigning gpio_chip.fwnode avoids mutating a registered platform device
during probe. Calling device_set_node() with fwnode_handle_get() leaks a
reference on re-probe (unbind/rebind, module reload, or deferred or
failed probe). Using platform_device_set_fwnode() (introduced in commit
8877c06885ce) triggers a WARN_ON() when a secondary or software firmware
node is already attached (such as an ACPI MFD parent with a secondary
software node, or any re-probe on a software-node parent) and does not
exist in older stable kernels. Taking a reference on a shared primary
node alone also does not prevent device_remove_software_node() during
platform_device_release() from detaching and putting a shared secondary
software node on kernels lacking a shared-primary driver core fix.
Commit 6dbe6c07f94f replaced gpio_chip.of_node one week before
gpio_chip.fwnode was added in commit 990f6756bb64, making
gpio_chip.fwnode the direct mechanism for passing a firmware node to
gpiolib. Leaving the platform device's of_node unset also keeps its
uevent MODALIAS as platform:<name> and avoids pinctrl_bind_pins()
conflicts on rebind.

Update arizona, tps6586x, tps65910, twl6040, and wm831x GPIO drivers to
pass the firmware node directly via gpio_chip.fwnode while keeping the
platform device as gpio_chip.parent, since MFD core already propagates
any parent ACPI companion to those direct children. Because cros-ec
sits behind an intermediate cros-ec-dev device that does not propagate
an ACPI companion, set gpio_chip.fwnode explicitly in cros-ec and keep
attaching the protocol device's firmware node with a devres-managed
reference cleared on unbind to preserve acpi_gpiochip_add() behavior.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (6):
      gpio: arizona: Fix firmware node reference count underflow
      gpio: tps6586x: Fix firmware node reference count underflow
      gpio: tps65910: Fix firmware node reference count underflow
      gpio: twl6040: Fix firmware node reference count underflow
      gpio: wm831x: Fix firmware node reference count underflow
      gpio: cros-ec: Fix firmware node reference count underflow

 drivers/gpio/gpio-arizona.c  |  3 +--
 drivers/gpio/gpio-cros-ec.c  | 26 ++++++++++++++++++++++++--
 drivers/gpio/gpio-tps6586x.c |  3 +--
 drivers/gpio/gpio-tps65910.c |  3 +--
 drivers/gpio/gpio-twl6040.c  |  3 +--
 drivers/gpio/gpio-wm831x.c   |  3 +--
 6 files changed, 29 insertions(+), 12 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261202-gpio-arizona-fwnode-fix-1b8e7d9610fb

Thanks.

-- 
Dmitry


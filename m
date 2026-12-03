Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280421;
	b=NGO7pGFvWQnXEAgx6WEAHhW5cdIWb4WsRuEzftpYnvQUyGdbGsXfAsgjsgFT6vonFHWx
	 Ridp7UHiZBVl3J9wcxK3lmakZkxLh8VH34MYQ7KI3gnXekI3pUg438aB4VzaPSPvp0r2I
	 pVXrd1VJcqTxHMNfRNHXRGLl6Zr3hTDc+K6rYvHxc7gqhqGLLhDXDbB8l62g2ZJhgD1SC
	 +jXxJ2+2iFSDcJe+M73jgMAWss1Wb8BbHBBziw3DcGkpDUMdzU8Trskckta9amqTI7dwV
	 aBAv9lTM5WxN1npbvRWhIx9GXmmTCom8+PhwJKO0yIoHzj68lvSB7DXZ1IYW70Haisg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uPQkCEoQach04X8eCuJ55L5ZP/JMfjnJDD4ekxkwAj0=;
	b=f3JQrxKIw+yA2fZmukBUXyRTVs9++ceNOHjPPypBwRzxvGN9b7e/F+sNSDUJHmphVJ8k
	 Sn2qPeTd288KXqETzgSyHaah7RBvkAOp0Zm7aT5uLMzV10LUIjMW+Ar7y6Jjf7i1KakK8
	 MI8vSkakj/Ctl53fBVeQnFjUk5Nzvy7o4KWBke6/NgzmxLEtLdtR7/K5opjQWSAnbWo29
	 Ec07hBGE2r48vKpDiHk2bdCvMT7h8fDMEzDpXjpkxWvGZQ8e8KPBmvUAf/I+ePk1873vz
	 N+m4MkioP2M1fk2Z9MRFz5F99dL9rolPyH9dHZE+Knso8/9yO1HITnB4wCDiIILNUrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvYCbP0i;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23153606A32C
	for <chrome-platform@lists.linux.dev>; Thu,  3 Dec 2026 06:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23153606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvYCbP0i
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so6027749a12.1
        for <chrome-platform@lists.linux.dev>; Wed, 02 Dec 2026 22:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280420; x=1796885220; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPQkCEoQach04X8eCuJ55L5ZP/JMfjnJDD4ekxkwAj0=;
        b=bvYCbP0imlXtOY+xRkyEmcZo+jySgnovJUbh8KsSFCofNwiUIiV0VSe5Q2UMr5I0R2
         kzRYn8ikV6Epy59mWIXnF0WDuWPqy9c79ZEUgommOwjozfD0yeSC19Ga5Jmp5U5kDRRA
         uhQ4ICed3KlLH5MESAubdbP2mx4UIUswpjaJEfsZ+tD8+shYxVWwIFnsrDwVRVzqHfnG
         Ee59LHX4FLvUeBVPXLlDfgrRucOU12qE9tGngoxqvWzOMoGwlWB7PcQNvwMPvX/R9F9R
         Hs57WLTW5kfJAlDhb0TpxcnUq7jznXZmV5t0VjcTrn2vTexLp4oEi7Nt2P5ceQlW3eH7
         5AWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280420; x=1796885220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPQkCEoQach04X8eCuJ55L5ZP/JMfjnJDD4ekxkwAj0=;
        b=R/ecg/a3a+Upeu7u3ZlDQBcfK1RmLhsaARmLb7TnSEPsy6Q1z4UCe8c4+CrvuDBYFE
         Nkdwowoc+Eekn1Lu0cpm5KvPszXcKcQ5gaMClbmp49yRqaY3NLSFhyoUYHQ8e83aWXi+
         puoKPcr9geEx2Gz5sRiEGL/RJYP/ioaCRQHYI4M2aciOG8lBsQDYox6nxvmjtwDhWiXh
         9mq350lOw81sA0lxleRpvCMlJveg8ycWFs+/hPt92TiHNTa8qzpnuvyNyinKZDMc/bcw
         uYaOK6lg+y2FZeHbKmippOUp8HxuQ/Hd3qmSidMmgeqCaVyYE32QHgP4vq+hqcHtfecO
         UPgw==
X-Forwarded-Encrypted: i=1; AL+hErE5LMNulmAB/lg657Elh1iYYziWwpFBoYFrXUt7tQqrMraL8BOJ7KpMemjFPiMkuHNCSrRI6HN0if0KgRi/+yI=@lists.linux.dev
X-Gm-Message-State: APuU4Z9fcArkkzP05mzLhAE1M0Bg7oVDr/DI9a5oHML2OIn5zT/kacJb
	qbGR5n3wPQLVtTSK2/EYrXsbtLIhvxkX4+BsaiaMaBldO8PaZWJ5Ji0u
X-Gm-Gg: AZFdTZfbR79QFpigMrT/LV1gCekCVUpIHFKyV7BDJXZpoyzhMNVjZCH12a+yKq3BeRs
	ltuJQtUqCeedKoDIZPOkTDckbqcV5Y2IGkA9S2PGYW0gtGBG5O88zp1OV/jhuKqRYqNxut42qvF
	oD7LCaZ33jQ7NDqHwR81h2/wDfPu4WIqSJpIkAdwC0ox3ttDscMZ3CfpouH1NNX2vTIv34QucW6
	7mwV/H7EaGHjntxG0Xg7pZ1bvdzD3Ud19E6ajYBd/q31glXpc8M53a+4VCRWs5usx61WVeJsa/z
	nUKrPMOCsDhgigm8pHCIZ/7mu828r0jAKUQZTFXaDfWQUraTA/umxKicNHLzPl7xld+N9F9zsTI
	KZ5SfPGx8GZBfTt7CI8AUV2TONvyWHq9PBEjOGiPPHkRFSDTDsqjwa9xrGIgJG91bpEVDB3iTpH
	mP+A7LKpSrlBYHnQun/qFsiJbMo1Bxt75yhVsX6b5gp0OuOoYAiqeXrYGBxF6TeOLKUAHS6cIW9
	NXHYVYrmgo9DDQFwgv0phB2BbsjadlFQ2DkJwo5oMNzXTB95Hf4SB+E9SyakPhMvRbQ3TAcYjFv
	aq1yc/s8/CeJw+zSoCEfk7SHf5BEU+ajHoYZJBWSNAr7tsCyeTKQsIbe5xjTeVrjG6/X9pkCNLU
	3b69tyBsQu2VoKz51
X-Received: by 2002:a17:90b:578f:b0:3b5:175:5aa8 with SMTP id 98e67ed59e1d1-3b501755ac9mr28660485a91.11.1796280420372;
        Wed, 02 Dec 2026 22:47:00 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:59 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:51 -0800
Subject: [PATCH 6/6] gpio: cros-ec: Fix firmware node reference count
 underflow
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
 Stephen Boyd <swboyd@chromium.org>
Cc: patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, 
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

cros_ec_gpio_probe() attaches the underlying EC protocol device's
firmware node to the child platform device using device_set_node()
without taking a reference. On teardown, platform_device_release() drops
a firmware node reference and removes any attached software node,
underflowing the protocol device's reference count and prematurely
tearing down an attached software node.

Take a reference with fwnode_handle_get() when attaching the protocol
device's firmware node if the platform device does not already have one,
and register cros_ec_gpio_put_fwnode() via devm_add_action_or_reset()
before devm_gpiochip_add_data() to clear the platform device's node and
drop the reference. Because devres runs in LIFO order, the GPIO chip and
acpi_gpiochip_remove() on the parent device finish before the node is
cleared, and device_del() unbinds the driver before
device_platform_notify_remove() and platform_device_release().

This preserves ACPI companion attachment for acpi_gpiochip_add(), which
inspects the parent device while cros-ec-dev does not propagate it,
while gpio_chip.fwnode is also assigned explicitly.

Fixes: f837fe1bffe6 ("gpio: Add ChromeOS EC GPIO driver")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/gpio/gpio-cros-ec.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-cros-ec.c b/drivers/gpio/gpio-cros-ec.c
index d06d74bd86d8..4a77ff3acd54 100644
--- a/drivers/gpio/gpio-cros-ec.c
+++ b/drivers/gpio/gpio-cros-ec.c
@@ -155,18 +155,39 @@ static int cros_ec_gpio_ngpios(struct cros_ec_device *cros_ec)
 	return response.get_count.val;
 }
 
+static void cros_ec_gpio_put_fwnode(void *data)
+{
+	struct device *dev = data;
+	struct fwnode_handle *fwnode = dev_fwnode(dev);
+
+	device_set_node(dev, NULL);
+	fwnode_handle_put(fwnode);
+}
+
 static int cros_ec_gpio_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct device *parent = dev->parent;
 	struct cros_ec_dev *ec_dev = dev_get_drvdata(parent);
 	struct cros_ec_device *cros_ec = ec_dev->ec_dev;
+	struct fwnode_handle *fwnode = dev_fwnode(cros_ec->dev);
 	struct gpio_chip *gc;
 	int ngpios;
 	int ret;
 
-	/* Use the fwnode from the protocol device, e.g. cros-ec-spi */
-	device_set_node(dev, dev_fwnode(cros_ec->dev));
+	if (!dev_fwnode(dev) && fwnode) {
+		/*
+		 * Use the fwnode from the protocol device, e.g. cros-ec-spi,
+		 * so acpi_gpiochip_add() sees its ACPI companion. Clear it on
+		 * unbind so platform_device_release() does not drop a parent
+		 * reference or tear down a shared software node.
+		 */
+		device_set_node(dev, fwnode_handle_get(fwnode));
+		ret = devm_add_action_or_reset(dev, cros_ec_gpio_put_fwnode,
+					       dev);
+		if (ret)
+			return ret;
+	}
 
 	ngpios = cros_ec_gpio_ngpios(cros_ec);
 	if (ngpios < 0) {
@@ -180,6 +201,7 @@ static int cros_ec_gpio_probe(struct platform_device *pdev)
 
 	gc->ngpio = ngpios;
 	gc->parent = dev;
+	gc->fwnode = fwnode;
 	ret = cros_ec_gpio_init_names(cros_ec, gc);
 	if (ret)
 		return ret;

-- 
2.56.1.915.g69d5ec7298-goog


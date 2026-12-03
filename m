Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280415;
	b=q6YeRNGLbd0oFXawfDu5AOQExYeIi+s7prMBNThXUHxsrjT653qq8iS9WHQbUSJu+3zE
	 ZIEbZRpvLOXH0iQDPOFHKWctfIonzJii3Cm1+Gf7qotxTCT8vW1QtsYr2E22ZFEoPu+b6
	 zVgwn5u30/62A9zCTONddAUqT36IDLFw/4JpKRnJeIm8JuXp6R8DNzus5hwucLstTsj25
	 tGCB6V/wm4J//jeGdFHBqw5FcM5mUj55nxuIBWK6IZBL3Suxs9Sf8u0BKa7ebezjkTVNr
	 iJV1I+CifdLJPkPNRlmrbTLWQhTSKLwWdg4HbEKYuhF/GgJYWubMLg5/8x7Hsr6zDkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PWUQKzbdaz7siun0HwbRmIPOZ8Gswe5zpfEn6ncMsBo=;
	b=N3pIuQ//kMAx3eCIE/2ZXU0gC2Q7BShsXVaNzREgbHA3kPO/PlD+aOAw4kAcL5gPqq0C
	 UOFYzyzWlPtu25iQCnKQuI4vlHVyAJjPmZoHLEHfp67BjWhOnl/D3Zr7O5TuKUzFHO3a6
	 Qr2erat8YhqcFd6Vm4nlsuyX/aE9QHG//sgRtDCd2mpvdYDtyhCCuK9f86KtZBlpEPxo7
	 ZZyVXdJig8bja0OdD9xsgwb5x7Uh4iVPQ96oGpAEhHJc/43Zugx+tii16BDMu4UmP7h5g
	 vWdEbHXx+Cip6r6+YfSOcfwuTobuOYTKP3E49RAwSr2HOBu14VJU0n/UXJv6d7a9aQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKyjP4Uj;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6020606A333
	for <chrome-platform@lists.linux.dev>; Thu,  3 Dec 2026 06:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6020606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKyjP4Uj
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413997581so9490286a91.2
        for <chrome-platform@lists.linux.dev>; Wed, 02 Dec 2026 22:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280414; x=1796885214; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWUQKzbdaz7siun0HwbRmIPOZ8Gswe5zpfEn6ncMsBo=;
        b=QKyjP4UjsJVbE9ElXIxqDJYRSJyaHe1AecfM7vL7Lzd33sTsQ0g9FNPysT8nzgMce7
         OxIsZfnA73/YyJe1UtXLacXaSiSIfgqYGq/s8PZ2iurvzH42rv6sAXOy+Q0NT+KaHfuy
         e64OT6zLP+fv0xirYimA1yGhKVgsu1tp+ZHiRxnNwLuixSzKlgVQGmtEtjOW4oCnZSzL
         jYeofuwgC/FWGdj5FJted6AounSgkDxxldUkAr4JxcCKruqqSYTkGIUwuZmIzsh0mLXY
         QFHJOFmXs1fAdVFO4zJW5jugY5LhCO9p7YfnesHR73bp86iN7LcvH+tiIjTtxe6rInyS
         yztw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280414; x=1796885214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PWUQKzbdaz7siun0HwbRmIPOZ8Gswe5zpfEn6ncMsBo=;
        b=1QK81qbDdjwShrFji16VJ8Y6VPAQwMd7K6QsLdKGSUtI82bDs/eMBgArRNfkYRXlQR
         hvmFicTVu4b6pU/Gml+GYpop+L960OPRyjDccOWBwUIbKFyHC1YORCwnLM5NrIRTfomo
         F1qUiGzgEnTlJQRL0sJHda9b7lPXFrn5oRwz47fg8kGZVwF8MF32NrT8jy523d+xHoZl
         41nXl0/JyCSNl2L9U6X4BIeyZXuLyN+cbbU65V4rxMbcc2TkPCd3BoVPjHgTm+vLW2Hn
         h/3NPGiLnu+59mg1eIFMZmC13WJi/qcBiFqc4WK5UO0Id3Nxqa1V7JWcHdt5wpBRQD+Z
         /jSA==
X-Forwarded-Encrypted: i=1; AL+hErH7xCFbbOIX3wMfVjHmt5rjGmto5jRlr8ZG56pdLb+6o25ct7AnWVUvkAAb2KD/qoS5OR/1K7XXFuOGh/fFa5A=@lists.linux.dev
X-Gm-Message-State: APuU4Z/uAaS1ccYRgV7gaTisua22YEbEtJOS70yeT4JzWWg0e7sdIfoC
	MOy5uQn1UTH2wLN7o1MUMQAwHWPCxYvX/kXFlmk1ABKSL2UDUhAAxVWQ
X-Gm-Gg: AZFdTZf61me2jmxaG/AR7sjr4tIE63CDl6KAmtU81HuVneQp8QpWJS+BM2KQ7P8T0Vl
	nGqAiOTdjOlo6DKaPokLa9+dpGy7qylgCNi2ZW1lbVd8EBn5BsVTqvGBcPb0eOTFXCeQQPnZajQ
	8TBVLAUsh0wMHyYabjHZBbwMHhJWJOcLl73wIvO4FDx+Flt8L4CvhQe6mFvOz9aHmsdlR1LvH1O
	3NW7Ko9zEBP4ylWM1POmhUhust7t6IhNV0xX6sGaWdmY7N0/bSreQyXXNhrVeoo7/meSmPvQ3VR
	+oOHyivTXrWuK1V8OvuY/MlnLXdgeKWVo/GJr6cnpNfqLZTM24Ua0ZOsfml+QtD+JeU0Nmhd7jH
	9oANBeJlZDy6XPKsMfug8OXdmoqNvmUUesKbc6chWclPdnos8MIDhB3tQurLHegkBPlDRlzyv3D
	UO5I9qu4bzvtZHQpC0PUpcQowtzRoOEnd+P7Z9OPyiZgt4+yYRYtyIMC3Cry3mD25iDFS6Mwk/c
	JQ3QDHn8TPoPEqqJboK6HqY2xMvr71/jwPtwyUzoQOInf1OMe9B3wUp6Shq4xLn0OZWHQ+WpPNQ
	iKnkz6qzQiqqOeK66GQRq4qIOS0HX1f9TRxYNEPzpujnj/7h3qxteqlS/Cc1ZR0SzUEhGuZj0oj
	9qUow2mf+DgjJHGov
X-Received: by 2002:a17:90b:4d10:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b41c8e0c5dmr37156915a91.14.1796280414142;
        Wed, 02 Dec 2026 22:46:54 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:53 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:47 -0800
Subject: [PATCH 2/6] gpio: tps6586x: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-2-3899179bf9d1@gmail.com>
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

tps6586x_gpio_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent. This avoids
mutating the registered platform device during probe, preventing
re-probe reference leaks and platform_device_set_fwnode() warnings on
software or secondary nodes while remaining backportable to older stable
kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/gpio/gpio-tps6586x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps6586x.c b/drivers/gpio/gpio-tps6586x.c
index 072557390cb2..cd2d13ac20db 100644
--- a/drivers/gpio/gpio-tps6586x.c
+++ b/drivers/gpio/gpio-tps6586x.c
@@ -80,8 +80,6 @@ static int tps6586x_gpio_probe(struct platform_device *pdev)
 	struct tps6586x_platform_data *pdata;
 	struct tps6586x_gpio *tps6586x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pdata = dev_get_platdata(pdev->dev.parent);
 	tps6586x_gpio = devm_kzalloc_obj(&pdev->dev, *tps6586x_gpio);
 	if (!tps6586x_gpio)
@@ -92,6 +90,7 @@ static int tps6586x_gpio_probe(struct platform_device *pdev)
 	tps6586x_gpio->gpio_chip.owner = THIS_MODULE;
 	tps6586x_gpio->gpio_chip.label = pdev->name;
 	tps6586x_gpio->gpio_chip.parent = &pdev->dev;
+	tps6586x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	tps6586x_gpio->gpio_chip.ngpio = 4;
 	tps6586x_gpio->gpio_chip.can_sleep = true;
 

-- 
2.56.1.915.g69d5ec7298-goog


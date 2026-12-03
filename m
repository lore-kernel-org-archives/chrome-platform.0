Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280418;
	b=uwQAFEqLPlmFSeSjRJd/McaKmPNW90nyFL+Dh2lqc6h7p09SVrbDuRWjMSsHRvDrR6IQ
	 YPStA3jQjrROoWfEbGtNJxwLUffQiDqM3vdGHrje8saz2uboWu4k5LXc6iaaA4H3EvP/c
	 8+ojO0hvjNN+kiV5AQ/YxGUbTrc+DYywLmfZnujF8QTMeuKa1zf0tBsLQv/wM0f2hbzSt
	 TXwZE9HF6wtW1yfmB4hzOAiXo8DJgk/jbeuW8FWW6KbNWuL5IkPECCvqKF41PbPkunLUg
	 O1cWsNlNb0sJi81qizNU+l1guJkW9wN44ksTuWS1lhjdQYKeV1zsL6Zwaww1h3urLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ufnxWLijZs4kfFdwX+QI8CO4BH5Ya5PdSksKPO2DSok=;
	b=rgHr2kV99HiJFUR5gdaI4N6Q7q/DiaSKHf91LgYGDJJZ46NLlQK9Jo7Gx13lXbUCI4bm
	 6oICYGBcrY6NlNyybvTLwMITTBftvCHiz34XWiECXwTs1X0QOX1MaNYxQwhLMwQROEq6q
	 WK4+9erruZG4gKptSHqWTRwN8Rwwf871u9C88h0JeGlX/CDF0lSnGG+ri7Ixu1MtN2lX7
	 //AyPKXToj4Uy0sWxx/HwJKpVfSTGc7c4HNVrWmznP8MUmNqvvSOeHWodbzF3V+KGTN6K
	 Bq2ZvaF1J3ZY7fCXmkTRu4LiC+wXTfLbb6RJFy2kVn2pHWWdOiH5f7VXcVZMeikD8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHUcANfz;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A435E606A322
	for <chrome-platform@lists.linux.dev>; Thu,  3 Dec 2026 06:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A435E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHUcANfz
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so473983a91.1
        for <chrome-platform@lists.linux.dev>; Wed, 02 Dec 2026 22:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280417; x=1796885217; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ufnxWLijZs4kfFdwX+QI8CO4BH5Ya5PdSksKPO2DSok=;
        b=cHUcANfze2RCxfdqEKdY+trcbwPlyIrMv+NXHAfF+KSMQ4F8Yzoxk7bGTBnK5Z5vgO
         DPJqn1HxL1Ib68rytF3vTMil5qc/b/u6UwtkVQRH78VbA7fPLpsVa42HxNUclpcfXI7A
         a8a4eJR52Mgrv1r3Df9L42OCvNHjYmz6gblRwNiaUloGxbeqB8gMRqeBly9xv7OLj37o
         2xjuPk9iYBphLw+BEDxZnRIidyHisTfREfJwh207tZYhPfu3Dv0JS85W8C8LNqqexB43
         gKy4+Ol/+k34WsnHqm4t74bbLwBDxcUkwOMEerR3cOB3YP/PEfqO2N3Xf1OalenU/gal
         FSbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280417; x=1796885217;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ufnxWLijZs4kfFdwX+QI8CO4BH5Ya5PdSksKPO2DSok=;
        b=XueJRx/bkGqa0EbPIDKnpXtNcKCXYyM3jXGqeGTf5iMEp/afQA9/IIIRbxursqvAxj
         oUWfA+TVrYEobJFLm7IT3bVciUMtEHovuU8ojxSgUijiAkYOmUXJVhy9hLEFYtETrA1/
         2PYR8Mzps9EYct9ShdGn+dFOTBVy2S8vqHYzDeL/bkx7G5PP7MEwj+txB4eIxC6dHHKq
         Acc6ohFnDPDVf2EsfrHNZ1A5kIzbIBqjt9jNf8mPF6ktm9k1DqramAWMVCSsgYwzsCVs
         oocDGvg8EEyFOo5UvhU2Bji8qTcREJziaJGJ7z+HSdltBYx7mkOom9VFTmkwJN2ZtLKZ
         Jwog==
X-Forwarded-Encrypted: i=1; AL+hErHVgzcW8tCdRXGYASceEcJChvk6wo2HpB6OInajKdApwLyI1OrTwXfZtmLvwLakWjS8FhOQggQ4b1K5hlh/m8Q=@lists.linux.dev
X-Gm-Message-State: APuU4Z9fEgwqN7X9tJN5reSszat+h0/tjypzvZX9QiHz67oGnwFvwchV
	8lPrWbtEj75ikKiXnv0GGt4tZfdKkS6fJRCGJwFZz45FaKpTVIeSgsb3
X-Gm-Gg: AZFdTZdJXMzeL+cy8mnk0rSrmJD0kg3oJLNzvZM4HGYYUFLjCH9AglMolrMNGuyE+8P
	aMqMKk44wamMHiwslwWzdp9DkhVqL/6ZdYv5r5Gi0noV7IoRnIrLDToXG83weidajJTbqn7RWe1
	TqEzPx/1/aE/mBMa4UaMwHeuOBTnWsg8MLevaJrIMLCu636upodqdSBpZtbw0sBIWaPY1wrI7aG
	QYa0imy+awM+LtAKObQdyz9cJzzIluFVTI0p0pJ92KdNWuso7c3PEi+j+dlomKekU3fahp6e0ru
	NFeUKKmuY5TR57Cof21jlA9uhaVlydaP+0tdQgzKumEA2iYlcnHB19FqzcbMYUWGvPrE8VdgNHT
	SkO9CqzG0nlAJZVenhQGMkJy86TIA51jl11ZyzX/NGV+qrbpOmamP48gcKy38Iv52VhIQBTzpe0
	vmCT1rcfMwuK7OxW5qOPpWadLY/LXeKDikGCQlDvZ9PpuuvF7FWdG1LYQK99cc2k4EcRlFiLtV/
	PxJr1GgvoFjYQ5NaiAtvhWA1+9H6AlD5pxS9iLVzKETCezOY6hrc6F8WBs3z8qqtD7Ac8lx60ks
	NIu4eUrATFNroMGTiL/scThHXinB7OAYn1/zJQ6tREfItiE2lHq3Kzw4Crg8ERPrTyuMcvIM/Cg
	YWHF7gsvxQr7+2g8i
X-Received: by 2002:a17:90b:4fc6:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b5cb6ee7a7mr730090a91.26.1796280416878;
        Wed, 02 Dec 2026 22:46:56 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:56 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:49 -0800
Subject: [PATCH 4/6] gpio: twl6040: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-4-3899179bf9d1@gmail.com>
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

gpo_twl6040_probe() attaches the parent MFD device's firmware node to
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
 drivers/gpio/gpio-twl6040.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-twl6040.c b/drivers/gpio/gpio-twl6040.c
index 4ec9bcd40439..5d64d03344ff 100644
--- a/drivers/gpio/gpio-twl6040.c
+++ b/drivers/gpio/gpio-twl6040.c
@@ -81,8 +81,6 @@ static int gpo_twl6040_probe(struct platform_device *pdev)
 	struct twl6040 *twl6040 = dev_get_drvdata(twl6040_core_dev);
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	twl6040gpo_chip.base = -1;
 
 	if (twl6040_get_revid(twl6040) < TWL6041_REV_ES2_0)
@@ -91,6 +89,7 @@ static int gpo_twl6040_probe(struct platform_device *pdev)
 		twl6040gpo_chip.ngpio = 1; /* twl6041 have 1 GPO */
 
 	twl6040gpo_chip.parent = &pdev->dev;
+	twl6040gpo_chip.fwnode = dev_fwnode(twl6040_core_dev);
 
 	ret = devm_gpiochip_add_data(&pdev->dev, &twl6040gpo_chip, twl6040);
 	if (ret < 0) {

-- 
2.56.1.915.g69d5ec7298-goog


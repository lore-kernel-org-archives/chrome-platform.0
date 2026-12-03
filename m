Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280416;
	b=VdcuGlSKF0JA8cwKMdFCG8RyT9HYRhYSR8DtvKtIB6yfQ0dWzADCULr1Ab+k48zj3/N8
	 kfAbiyt5v7C94KJnH8cU9LmoYL/LhX07iAKUjCmHm2EHjhEFIBsx3otAcL1CubJ8zBOXq
	 YyAAzVnqGNqMNwnp4TtnKHflTgvJniFAsnR8uV+R1pV4/b6cWwUZnuLP0jQ/HxRWt9WVq
	 WqHxZMD/eK5vTtlcCSOC/1u8BzkbkW2gXKb+L47HIVF9WKoY8jGafVw82DpgFzTASwn6E
	 YGuH1g0aguvYlvtc5qBPK007reUC/g0wOQj5XSA59kiHt1FxHPtV/IzcsI9RpvYg5Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LaIRgBKfBdlJPCUFIGV9mJBqi1YTsBZ2D1/kOyi4diw=;
	b=fTXu6JtIKBoKAiCwbmd976jSabinWcAO+JXl2ZN8Auy2ETUUKygiFeaZmU4ICWMVXNfo
	 eIjiIt9r8Vkpjb+fZKik26YaO78JYVFB2fSxvOJQq6cdjl4BvuDLjRqrWZfHIcowxYxGe
	 m3ffhOhLnRUbwKl82T/CscG9Lf8/kTUG2js1I21rhHXj4Z9ZonHPTaLRyntdY2gy3FXuu
	 GFpuCsUV4cCBsKnmxYpqjV6/iXtrxsp17FXGCmdx4mGTDW0heeKnwF9hHXXWpOQp14ad0
	 FBk9TpZvBaUnlV4Raun0xbQiyWt1YLUzIwaq1B3ZJCg8YEcXsHVrhYt9jY3gGE5ITfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrTrujTK;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A088606A334
	for <chrome-platform@lists.linux.dev>; Thu,  3 Dec 2026 06:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A088606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrTrujTK
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc751eddf25so8581116a12.3
        for <chrome-platform@lists.linux.dev>; Wed, 02 Dec 2026 22:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280415; x=1796885215; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaIRgBKfBdlJPCUFIGV9mJBqi1YTsBZ2D1/kOyi4diw=;
        b=PrTrujTKjp7dF8CXLrcQrgN0V1xTRpTb2ip4E3xvwAqOqsmlWiqOycwSQ52wtEfyYx
         hN2lzT2EzX/tR25whB0PUlZDfm3GvNwEafZ2l7ORpHzQSHpfxfI7kQY0FybRYlo7ROWa
         ycSOEg15jbyB3WmN2tSBbU3CDp+IHAyvROpissk2pwD+19kcLkai5MqDH2dUXcPHttpv
         kmvnJI8vDS4e+vOMbGNw59Fb0LbVJnU/rbg0VTRaET1wG7MV0/K6CGnub7QnBjG/iTLo
         oEhMibKZ6J4wQiLvkFe1vJDUtWKq2qFGyA2YDa6E3u0F6rMZe1YiiOzmx/gYMJOeqvOj
         YxWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280415; x=1796885215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LaIRgBKfBdlJPCUFIGV9mJBqi1YTsBZ2D1/kOyi4diw=;
        b=0pUs70TGZ+cVy+JxABfDbT5plZuuO+KGWYeqCIBKwf+aKwRXnCeKlrr1D48ON//wqI
         +PfgDlOZxzGQfi2Xdv2BuBcfMEBuGjxfoel+ValLDMFNeQHnkGfqwcEwAWkMgFccepBO
         uF0R3SXI5RmQoHvHECRLLtQT/tzN7xvXjcEoEEMp5omXU9p+14JjAz1lkld6rLgO64Qz
         tiLUOxknLV4BEU2Sx/lE/ZbjkAWfI9SRrMQLdyccxDfeymSTVl5cxWMcH3afo2uFm6Hy
         XrFcZRv5gh1UB+HDikFSSoMzslHGqWbzAUmoY6pXYioWT10U86LR0R3I8cO677uXPS1R
         ZhTQ==
X-Forwarded-Encrypted: i=1; AL+hErFXKoLoDtZ9wza9850jrTGmmE20EcUv/r+jsijhE+9cYi5h9WODI+PnsgdfrfusGlTw6TOgTKohhMBnsH07eK8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8N7Uq9nVwDQPbXxZ/nkKP9VpTK4jTh908x0Wzmldx3vGXAxOm1
	Bu7DYpfEcmKkIabSdABRfyOr0gS/cDapZEQWM5p6Yccq5ktJW0FkcVHP6kzOcQ==
X-Gm-Gg: AZFdTZfIeOw2ooEqLhBsQm0LtpeTJjgUNtv4MiJvyxRCNtglhnbRPT4hjr2ohh04vVZ
	KWg4fRsQiNxgFG6lI40tTzARQXZo7hvYmQdCBaYgOYyTRkiAVvrV/Zlj52yMqYx9QE559d3wtkE
	v8mxUtprXiDlEPCYVCnBFZeH7iZQET86nLH1vaZV1o2U8Eyf5Zc0pZs567C6m/Kl8PGmqsxGBds
	kL3Pj4cve5iwQKvXGJ2O4XyrHVN0rPNcqn3xFzzbR5Ke2l/p6BPzaL8f+HcrssCP1qjV//XMCip
	5EL4XEvKpzIui8A6q8HVjhmTHuikw+xMllXBFJ5Dw0opnl1jOhGF4+Fb1sy5Yxnv24El84/0CrF
	HZ8M5A7TSVpR31nc3PhUqyL9q4Pk/PtTUh2no1Misdor1oBoa2DR9aMgiGSWrkYAldz3zJoIZak
	q50aqrqe9kvUTPQv2jNrKLyVKgddriBo8lmL7xcp64PVUqqZ+cu9qQToW1PeUmfXGK8A/v14Fdy
	0b1WxTbLovMSgxifSLai0bcXj6d7F+N64ZPwz+yyMk/ZAL6Eo/ThtjELof9qEpIbokE1BogQwZs
	cEX9kVECaUkYb9/vPyqJ2FnjhSzc5tTwywf46a23PNX1HvJAykNLYnF7ySP5cNP5wK/91ZcHdBq
	1rTEqx+aLb3lcynHk
X-Received: by 2002:a17:90b:2d8a:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b41c95b7femr44654995a91.53.1796280415474;
        Wed, 02 Dec 2026 22:46:55 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:54 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:48 -0800
Subject: [PATCH 3/6] gpio: tps65910: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-3-3899179bf9d1@gmail.com>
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

tps65910_gpio_probe() attaches the parent MFD device's firmware node to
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
 drivers/gpio/gpio-tps65910.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps65910.c b/drivers/gpio/gpio-tps65910.c
index 884ef70a1301..ca12035f452b 100644
--- a/drivers/gpio/gpio-tps65910.c
+++ b/drivers/gpio/gpio-tps65910.c
@@ -114,8 +114,6 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	tps65910_gpio = devm_kzalloc_obj(&pdev->dev, *tps65910_gpio);
 	if (!tps65910_gpio)
 		return -ENOMEM;
@@ -141,6 +139,7 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	tps65910_gpio->gpio_chip.set	= tps65910_gpio_set;
 	tps65910_gpio->gpio_chip.get	= tps65910_gpio_get;
 	tps65910_gpio->gpio_chip.parent = &pdev->dev;
+	tps65910_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	if (pdata && pdata->gpio_base)
 		tps65910_gpio->gpio_chip.base = pdata->gpio_base;

-- 
2.56.1.915.g69d5ec7298-goog


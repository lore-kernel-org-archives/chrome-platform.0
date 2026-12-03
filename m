Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280419;
	b=MY+ufYkcVVgq1RlO0M7r26i0gLwGxZ10nFIupEMgVccRuEFDA6Yiandr+gprKMuXBkcF
	 +t9jI5wVLyo7afax3KVNOkwMWmxXqQHHtL3sRAk8Z56iGeUraU9bp6O84SNVp39XFoW9C
	 7IVtbStJyzk0sadvFINGz2Df4yWswllTs4tU4E9L9pcwm4c2ZvZ1loOtikBlva+LlK6yB
	 83AHkHbg55M72uIbV4Zj8u1MvKt9rkae4ElZzoYeX2Lq+MdOVomgtocH4I0+aLepH3c9m
	 MALtnuXflPnmq25zmmpnqNYkl+Z2VHxWDLi1oirUn2n/TEcjokoY4LtqiuZQh4C8mLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FqRiRS7IiOfs//4EoXsgh2DNdhOSvxsjxexPH0c/Z74=;
	b=Y1LKq491OCVRSrQvG05PHCeBKbLqWEPhi9JZgI57/y7neyBYAH1WHS6Nu8ehX6JgYgIt
	 AXvpBaBCDQvqiFiOCUMyYU6pFTLGod7appp0GfY4j610LKi5kEUp/p7k5Rs74xvePPegX
	 j/wIWX0fHz+v1W72Iyx6DEL7A4FpEML1Wt+7COj6QV2KiRbCCTbAZteLd6eVV8mb3HUEi
	 FDSPirJPZyPQBj6AHVYQTUyJmU38F3pasKAc7xESzQVcH+NR2WkGsKcASqTuXHqiIDd3J
	 LsfP7x/Eip76BpdaBa+36W6BFLRrAULbiObbdkNsKY21dOjlVKNHk3wPPTTpLO7MSQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltarkrZU;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930BE606A32C
	for <chrome-platform@lists.linux.dev>; Thu,  3 Dec 2026 06:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930BE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltarkrZU
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b402824d07so8889338a91.1
        for <chrome-platform@lists.linux.dev>; Wed, 02 Dec 2026 22:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280419; x=1796885219; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqRiRS7IiOfs//4EoXsgh2DNdhOSvxsjxexPH0c/Z74=;
        b=ltarkrZUjFW3s5VWCEmfCYwMg6X7IE6tqWiSegMJWJSXYiBOIBlxyiHzpjI+fD4JOc
         6JeDMCuOGwZoteX1PS3IWLPMxIzil1nQ7m8BFz/MiStLavBLwN5cYlhzanpAbZWOR1dP
         bpiQ+vrrsUVk8SDCJ+NxetpTDSTdVYtsCQYzAnHftYALklr6Ph3l4i6ElISk+dFaAtvU
         AY7PnPnbIz3NJkJAAMB8KEM3/gvBYqifGWwARaWGyk3WMLXMHZ/vk2I61qZ02IOdgO55
         nk4cxlV7kOA2ChiI8jl14QnAMi5hPwb7chVDyA/UbmyLOVFU+9nxObH6jkRyCv2MEbSL
         ApsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280419; x=1796885219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqRiRS7IiOfs//4EoXsgh2DNdhOSvxsjxexPH0c/Z74=;
        b=XEESHoFsQ803kVfWd0CCZH60Oy91WTKNVd3jSVGnlv32rbjioYOWKW9SgVldw1FwPB
         NvlYZ3RGFyEfk4WQr286JWe1bmjswudNYCqz7CUjMf+6sG86ztMgkCdsVya+czmGYUcv
         mjkaWhMO3szS1ctJaVxGbP/CYb6qH23dCR/6T0FWLp0Qn7rpfnmPZvhYGNP08r74Ju0P
         mLha2/GpQabZf0YIBhrHWZ96gsl20MFqQ4janUvsEKb+GruoKXG2q5UEeXZudTubKXLD
         cRBGFNJm7GjLtkiIaMNFmaYnAARLdFFiT2Sf2+ckHbnf6DH9ZQfIcLsMihSa7uUWcgxr
         rFPw==
X-Forwarded-Encrypted: i=1; AL+hErHqCt8uCJSkoBC80gxxasMedVLQ8gAiv4EIoI295BkQ68EHPhg5VxUmFuY5ndZr0X4aR88A/1/oN2Fv+G7/ZNw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+9m7wXxsHcqxl86H/4pwKUpEreGd7kYOq9TlowYpavil3weLZ5
	rcNEbNS85KbK4CJL6CYpJLIeWU4Z3RxC9ESFHA3H85uscV/ZfMfAQIR7
X-Gm-Gg: AZFdTZeqNSbmD0o7R64NR38nrWKYgtHLdsV8T12pgm3RAkamruQNNp2l9tFvyKN4YkA
	UFEsfobo5obmZdEjpMBFPQUIJ9QFBAiKiYppQwgJV/rFC3cz9bJR+R5PXQ+7YwoemAOaAuDQHxK
	FbVacnSncR2ouGeWz9djVOaG1wZlhlxV+pQCvy60Tc3XOi9i8KdzCQWx3XeNDl0K8PORFZf65HX
	0pPzIRV35C+hXu04/PPy834/yd6+aSWMM89P78nYsOB7v5FyUYK7dV0gJ2tBdaaWtV15rqUsJCO
	k9e/X+FAKCMYTioIMDT+1oKAPCCCJroLuXRE8C0ReZTPSMfRGqSDSC3SBByD5RMZrnMfl+Va6lv
	iA4DoPE8mcRyE7+ZVVDjmU7hZk4q2A2j8fq2b1NEInZEPdcAKq2PBg/FPA0xncrnQGffwFmJVjD
	wQ9zoONicjTKhfLNKrUJ3AJD+r/lrUb9WcaczZ1/vDdPSv12qhbQRryrAvbNDeyAJKUovvDrzpI
	XLCTKlNHXIbVN9qoal1g9PPCTXacAcsJw5jCPp8I7Keg1EZYBMwtD9EaqqXNkyo0OysBc/JicpB
	ck0gp1ThL4F7ly3PwqV+PM0ix5wgaue+A7MY6MnQCg+ORgkP0r7cK4vo2z6qxuJsobCFjKcp4JG
	re6q5S6S2hS4q2/BU
X-Received: by 2002:a17:90b:3c11:b0:3b4:1336:4f6b with SMTP id 98e67ed59e1d1-3b41c905a49mr43640783a91.33.1796280418824;
        Wed, 02 Dec 2026 22:46:58 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:57 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:50 -0800
Subject: [PATCH 5/6] gpio: wm831x: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-5-3899179bf9d1@gmail.com>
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

wm831x_gpio_probe() attaches the parent MFD device's firmware node to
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
 drivers/gpio/gpio-wm831x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-wm831x.c b/drivers/gpio/gpio-wm831x.c
index 8bc406510a0a..730a2c05f301 100644
--- a/drivers/gpio/gpio-wm831x.c
+++ b/drivers/gpio/gpio-wm831x.c
@@ -265,8 +265,6 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	struct wm831x_pdata *pdata = &wm831x->pdata;
 	struct wm831x_gpio *wm831x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	wm831x_gpio = devm_kzalloc_obj(&pdev->dev, *wm831x_gpio);
 	if (wm831x_gpio == NULL)
 		return -ENOMEM;
@@ -275,6 +273,7 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	wm831x_gpio->gpio_chip = template_chip;
 	wm831x_gpio->gpio_chip.ngpio = wm831x->num_gpio;
 	wm831x_gpio->gpio_chip.parent = &pdev->dev;
+	wm831x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	if (pdata && pdata->gpio_base)
 		wm831x_gpio->gpio_chip.base = pdata->gpio_base;
 	else

-- 
2.56.1.915.g69d5ec7298-goog


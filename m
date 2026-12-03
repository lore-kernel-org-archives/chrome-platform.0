Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280414;
	b=k7jHTI4H71oic6hVG+ikuk3WDS6cLY/1M9jqonHgedmbFb7uf5qNXwpccNYWhCJ4FrIN
	 5JdY633oAUsx7ReU257MMNo36q8OAG839R7sr3J7cMAfBlo4GPLhuSj/MHOfemXiY2q3L
	 N8uJMFTCvDTdtKhwxpL+D+Yyf6t3isN3YHMAKIw6FyJMbZge6uDlxnwuQ9ZPA3V0NJdDm
	 IS2YcL0g88wpi2EZiT3Kl9uMHZz8mbIGQh0e5aMwoNQH8JYxTBrIo07U/HOkAzj00jRls
	 RxGz4O71K3RwcXN/gmRqF5Ubdy+X43VBDm5Maz4NZDDk/R2IHLG6xzsLMl5dXQWUehQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HuTueccY3JHlyziIko0dMP4qs91lF1NRx+l4e7aSkuc=;
	b=mlomRwYRqLrHJsgL9nIsUroNk1SklukQnjaPihSfM6Zv39FMk0BwyCFepivTRywlA9fZ
	 ECz5XQVZJiwEdZ2jSRLFPpgFi9SgIJwQHy0jBeBX8rzCYhkyhR5GFq/7fu/Y0+yp6F/5a
	 NJhVd3ELNAnWgC29HPg1nXKQXIRpx+Iye4//+XVhfc0fi3thMFCBcuT7oePEyY9l/dD9A
	 NjxvQr5RIOznu7SpIZtgxzVgKaG0Mfk1pO9Ab0EZwcHm4Z6fWUov58dUEiFIxyyHggqYV
	 l9HWBcO8KILEh8me9SvuzlhtbKGYJXPRoXp56L5Cv3JiGbQzvxscR5sk5hF4ZJpMVgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIrXdrqD;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1CF606A334
	for <chrome-platform@lists.linux.dev>; Thu,  3 Dec 2026 06:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1CF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIrXdrqD
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so8909247a12.0
        for <chrome-platform@lists.linux.dev>; Wed, 02 Dec 2026 22:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280413; x=1796885213; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuTueccY3JHlyziIko0dMP4qs91lF1NRx+l4e7aSkuc=;
        b=MIrXdrqDfxN+DQlyWKKsUTA1XHdw0SLbjHVxUvcMIx5QMTY0SDpyy9QRnbsMW3nMcY
         9N3ovK69GFTq1csA6miDtUpYD6cQhBI4U3j94FKGGGjTO+DSa66bghK+HnXRzvii+Luw
         bn3h+Jc64TJkHlIWwCNhIiQkk00bKoMSVG2B3rklW7sI5eS6yxDyEkAeE3U/I8aMUcpO
         K/5mX/+B7MIiVmZenzruDhnJ78uTl5R35Q9Rsn9ZwH/JDcbSCT0SuP/ZL41BuAGbig+0
         6FVH1XZn3amMCFBC8TH5B3zlNF8+cibhXSWkrTfcFHC2Ltnbqy2eq+JjhPOJyujYvLy+
         UARA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280413; x=1796885213;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuTueccY3JHlyziIko0dMP4qs91lF1NRx+l4e7aSkuc=;
        b=femWpcaihiAi11sZAgMc9gwiJovrQ47Al9zQYuooVKv3EPEd4MyOA54HWgS5yvlbvC
         6MmUo4D8M9JOXVyW+m51fS+sCvrzAJiT6xeJpSi4yuQm2yJludwY0BKPZyZefrLPVew2
         jf9GFsiPQkmMlPXksj9GI6Lw3PVRSvMLCfjem7nVGWFCWd9ZEFyuVzZRYG4++00F1bj1
         dpIzA7CeW0gxcFGiN/MviMIzJa3yT6fKVkJ8+ARAQSGvRGHt8W6uwdvu6iuTrIYqhyFV
         3B+9VBE+culGfLS9V77O1U+PL1gpCYzNQWL0KdYRFT4VwxMJCOFqID5G/mWGIWeDIxlz
         OQlg==
X-Forwarded-Encrypted: i=1; AL+hErGLcWXQjP0bCN/orJyf2HQg9GXAn9eA3r1y4eVYGMvaj/ZO5G1gfZMk6RuSMwZHZh3d+sYy5NJWV9Q8MsiJfvA=@lists.linux.dev
X-Gm-Message-State: APuU4Z98OLKnfOZo5DdmicvM0UFUgeTlFZLz6PpYG1hf34+Zi5d/kn1Q
	0ZCg7xryLXfzxgZgRzykf7CPTAOW30AX9eUSg1Xri7IxxE1DP6ELAoov
X-Gm-Gg: AZFdTZeI4pUvA/bqtJJQTu5ZCZuEYjfeTHhIQFZQts41DVAtIEYta5WbgBWYRpgjpVO
	rsNAyZ+WU0O/5qPyhKasz0lqPPKlAZCGYwWkHuBho6jvvUSBCPWtS9o4bO014ges7fdtq8ndRi2
	BXywDeXM5exL9QQYnF9pLnF6VxiONEoFF9shf9HBNLdPImPOcZ3WXiTZTespVGqr5A56zuHyLPT
	I03nmDRUsAKeH/ZPqpNbJipRbzpmKHyvXU6O+I0zoZq5QV1/GrjbUdvIRh+WAw7p0JxaW0d8QSr
	aF4DkYH67n6VBjZav2wYn0nMxajW82V5oCJKMZSpEVduVUc2BGm5aS8yIIiUKku0kwycdeJFRv7
	fxDmQ09cAwdpASEaqsbWdXOeNSlye+23g8qVM0rqkTy+F2oewQvqV48jY5+NqjVZjq+KbVqZcqN
	1i6CxrdkEVMVsz9myF0/XMuAOlg66vQNLZGFYl+xZvRHElJKaDz4q9e1y3LE62wKb28oHVaxs48
	u1SO1tlKVXZqVnj4XPkzT3T16Rw7ChUxeC7dYgkhAHIgBn6C2X6Ob9pXEq0gE1q3QXAr6J1ev8I
	i081NCmaP56EtHeshjungrg2PK5Uq+5XORFPwKpvaDP0sjVbhx7Vp5EgJfJzHYvZ7nBC3Bb6i4e
	pvAc2JY5SQ3kWPTWm
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr21892493a91.37.1796280412611;
        Wed, 02 Dec 2026 22:46:52 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:51 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:46 -0800
Subject: [PATCH 1/6] gpio: arizona: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-1-3899179bf9d1@gmail.com>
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

arizona_gpio_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent for runtime
PM. This avoids mutating the registered platform device during probe,
preventing re-probe reference leaks and platform_device_set_fwnode()
warnings on software or secondary nodes while remaining backportable to
older stable kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/gpio/gpio-arizona.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-arizona.c b/drivers/gpio/gpio-arizona.c
index 5a6182ad804b..a84360014a16 100644
--- a/drivers/gpio/gpio-arizona.c
+++ b/drivers/gpio/gpio-arizona.c
@@ -153,8 +153,6 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	struct arizona_gpio *arizona_gpio;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	arizona_gpio = devm_kzalloc_obj(&pdev->dev, *arizona_gpio);
 	if (!arizona_gpio)
 		return -ENOMEM;
@@ -162,6 +160,7 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	arizona_gpio->arizona = arizona;
 	arizona_gpio->gpio_chip = template_chip;
 	arizona_gpio->gpio_chip.parent = &pdev->dev;
+	arizona_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	switch (arizona->type) {
 	case WM5102:

-- 
2.56.1.915.g69d5ec7298-goog


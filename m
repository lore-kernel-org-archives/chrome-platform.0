Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634688;
	b=TEWTyMkK4oZY+5HvIENhvSKR7GFnNT4Minm5Png4qgevOqU2ECJszSdqJamd4jRxZEk8
	 SQhyoDqvgrsOligAlI5Uu995ssA4Fs8ABaxC92oHjZGEVMVQTNLkR9gM8TLyM7YKoqRpV
	 A+O27PLiMaBzDatkkJyjvK+UH3i37xjHTphjND+6uYwmRtv1cMuskpq8oO9FxpWL2vCwe
	 rnyxuCkHGgM5EzQjA7ve+t54q1g377BdnMyWC2XVM+Y8py2nUxuINuOZxOkZlVfdxRCIH
	 5PCs7fMBxJ8hHY3XmRVezI3zc2NJ8JFTPd2mbz2nPt3Bc3i5+Jv2XH+G1BcdvrVGDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Pt6lYB5QRfDuKelOiBpJyx/7pl+YLVYXDGzLxcn1KKU=;
	b=IT5PBTDdY0Aq2EqufaMNQ3udQ5JGYAHnPCw8soWRhs/gKU4b1KOQ8MDJGMo6n+JEZ1fT
	 zfQili2cyWUmvaqJlB6hQ1yI9cuWogUjJLq5l6+r/8OvpD5zZLA5Ox8AH/J+Luau80qHV
	 bAQmfepBWpDrr+1rAMkgtF4AMYPdZ91jxyHfs/v+45or8F7pUm4tZL6SgthKtx4Jyaxcr
	 JCR5BlyXqyHSTYaIj2ZNnJwa2b44sJE9j22BXrHTRlsqenrcf0WH4xKvgxdsyeBpu84R1
	 9vvkjTALIHWWRb7/LtmR077yk8F4Mq9nYsG+8JYVhw1oe6XjEajzWMg+venL47FC+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UHFhjU1Y;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07118606A688
	for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 12:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07118606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UHFhjU1Y
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso8952721a91.1
        for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 04:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798634687; x=1799239487; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pt6lYB5QRfDuKelOiBpJyx/7pl+YLVYXDGzLxcn1KKU=;
        b=UHFhjU1YZb+gSjO1+sYGKCY56rVkxHG5kgQdqMg6P17o+boP2h9TZiakunZBfS+F3q
         1P8QEy1ox+MNyvEsByJMwJVt5HXwhActeHRDo5Qt2DO4xSTNFMpN2lQzTi8ck91UKr2D
         mKXw8zab7Q6oEDxyDz+TYpkGDxhnpyLvYr7IxfK2sYR3Rmoqy4wSrbClzvHq2WxA6Ja+
         zMtQG2RqWyDyIbuclsGa6U5EeV4joFJxUkQWgMkxqE3y5uCxdNY1GyKZWDJ8ghjEiak/
         4cclnetEPF8pkuQV2WV++RMKwxyJVKihB5GAESUF96+6dxT36q+fFLh7M8hLw/5Zj4uZ
         ZSPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634687; x=1799239487;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pt6lYB5QRfDuKelOiBpJyx/7pl+YLVYXDGzLxcn1KKU=;
        b=hy9pUEP0f/nOVRPHGWiM/DSXkSoSLkPQWXmzlhRTmPPIU8TaDxE9uVkz49Rsl0YCpp
         zsL8SIVfrz3Afnc9Uv1Wf/rZssdYAptiklRDgomcXJWNXNIhUefLTLknGT+Jm0OpLOY1
         eVwveAmCG7RV9bXnIZCWXYAwir4oHlQ5na2JGdiGttN0So/SgQZm9vQ2klKJG0hxaFu9
         VNZDUMY2uooSaBrOl2D3urH2YA+aMguECda6gg/N9D1REr3zkD+G1q6CCjP9e5N5A1T2
         PrQ61GIztkn+T5qc6U5zDE9StI1I0qXLrUqE57ggsYHv0f+iX4GcAuU9h+YDHMAkwcI1
         6tFg==
X-Forwarded-Encrypted: i=1; AL+hErGbaxfYgED9wrkM1DYx/RZ8+JB9110kI/HTy9x2ZMBGtPTMq4GlMFeN5+TyIrBr/AwC/zDg4pjnKl6BzxdfbOI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEfxW1QIXLbcxisEp4P+a9va6tw6pF1tzqAIE+VbYYNbxVM1lLT
	fH8V5USpr1YtXEV+wkuhbdJKi/Buo9TrTx7XoHV45GZRlZhvERrcMTPimrsDLqVCDBQtoDCX1VJ
	7BoJVPGpitVoxZfTppIwCSpWB01IrS5EvBay3oA==
X-Received: from pjbin24.prod.google.com ([2002:a17:90b:4398:b0:3b9:7c00:915e])
 (user=miguelquintero job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:268a:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3bbbaf8e1c3mr20773576a91.7.1798634686713;
 Wed, 30 Dec 2026 04:44:46 -0800 (PST)
Date: Wed, 30 Dec 2026 12:44:31 +0000
In-Reply-To: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230124433.755319-3-miguelquintero@google.com>
Subject: [PATCH v1 2/4] platform/chrome: cros_ec_lpc: Init ec_dev before drvdata
From: Miguel Quintero <miguelquintero@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	chrome-platform@lists.linux.dev
Cc: Guenter Roeck <groeck@chromium.org>, 
	"=?UTF-8?q?=C5=81ukasz=20Bartosik?=" <ukaszb@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Jameson Thies <jthies@google.com>, Ivan Chen <yulunchen@google.com>, 
	Matt Davis <mattedavis@google.com>, linux-kernel@vger.kernel.org, 
	Miguel Quintero <miguelquintero@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Ivan Chen <yulunchen@google.com>

cros_ec_lpc_probe() currently calls platform_set_drvdata(pdev, ec_dev)
immediately after cros_ec_device_alloc(), before populating phys_name,
cmd_xfer, pkt_xfer, cmd_readmem, priv, and irq. When parallel module
loading is enabled, ACPI child drivers of GOOG0004 (such as
cros_usbpd_notify) can read dev_get_drvdata(dev->parent) concurrently
and observe a partially initialized struct cros_ec_device (or a stale
pointer if IRQ lookup or cros_ec_register() subsequently fails).

Move platform_set_drvdata(pdev, ec_dev) to right before
cros_ec_register(ec_dev) (which still needs drvdata set for its
cros-ec-dev MFD child), and clear drvdata before returning on
cros_ec_register() failure so it is never left pointing at freed devm
memory.

Fixes: ec2f33ab582b ("platform/chrome: Add cros_ec_lpc driver for x86 devices")
Signed-off-by: Ivan Chen <yulunchen@google.com>
Signed-off-by: Miguel Quintero <miguelquintero@google.com>
---
 drivers/platform/chrome/cros_ec_lpc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_lpc.c b/drivers/platform/chrome/cros_ec_lpc.c
index aef287199fa7..6b22be13169e 100644
--- a/drivers/platform/chrome/cros_ec_lpc.c
+++ b/drivers/platform/chrome/cros_ec_lpc.c
@@ -641,7 +641,6 @@ static int cros_ec_lpc_probe(struct platform_device *pdev)
 	if (!ec_dev)
 		return -ENOMEM;
 
-	platform_set_drvdata(pdev, ec_dev);
 	ec_dev->phys_name = dev_name(dev);
 	ec_dev->cmd_xfer = cros_ec_cmd_xfer_lpc;
 	ec_dev->pkt_xfer = cros_ec_pkt_xfer_lpc;
@@ -660,8 +659,11 @@ static int cros_ec_lpc_probe(struct platform_device *pdev)
 		return irq;
 	}
 
+	platform_set_drvdata(pdev, ec_dev);
+
 	ret = cros_ec_register(ec_dev);
 	if (ret) {
+		platform_set_drvdata(pdev, NULL);
 		dev_err(dev, "couldn't register ec_dev (%d)\n", ret);
 		return ret;
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog


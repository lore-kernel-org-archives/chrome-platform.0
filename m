Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338046;
	b=ORwiyoryBMgw2nKb5dPJJt97OYkjaq6wGu/DzB8Zvd9WeSTFYc5sMtPXv+ScPMEcLja+
	 2nU3GV93bZohvA38fmjcN22OIur8Irnt2pNSUKP1qWgC4Si9sJpD8BLeUCLzujv/fFmoq
	 SZiQkhSh7Y6datJyZVgfiNBfUX+p0YlOStdcRlXTksH+K7KlNKj7F8156+UlcEyr2aK6J
	 zLWbIbUCirZw8mY393gUPa+dqS3QCFOUbU+0uJn5OLgPcvD2ShFZ3wsMC/7Hxw3rX4Uo9
	 PVnruqXy9kSiNCfKA9TXS9fkBYvVrW8hqRw3B7G9FG8snkAEpQXv1iRC8C27QEVJgIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=LYvCvtvpZJ5QnysVwpqLyrZ0PRmLnl9w/dkUUyD0p+M=;
	b=wJBKhC9h0kOoxjcNfV/R6gqp2Sb+GQMtQS/r1podEZErTDGU7E4gFVXrNrkqrI2Lxcoc
	 Wi5zfFZhUu/afLiH41wbIqqER4yrTrva/Q19Rp7eOb0xABu7Qh1alS1/HeygwbmmUFWPP
	 m1F+dbs7eKTKXTVOc8ZLX8lb7P1ugiid8W2olTyOO/rzQzM6tAvYmW78D6KV1ppLCrNTX
	 DzMZ/Lj8zJIDecWC03B00AxJq3vy5Tiowd8td96OgObfLfgeRQAiWBigCdl6MeD+ilPM4
	 ZbI9MLHyawgK2EMsf16jNjh7/pu4slN1X3psFwTKp07v/93y1UCGxjdjZLFjFnzW5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mattedavis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ai/l/a1n";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1740F606A322
	for <chrome-platform@lists.linux.dev>; Thu,  3 Dec 2026 22:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1740F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mattedavis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ai/l/a1n
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso406616eec.1
        for <chrome-platform@lists.linux.dev>; Thu, 03 Dec 2026 14:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796338045; x=1796942845; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LYvCvtvpZJ5QnysVwpqLyrZ0PRmLnl9w/dkUUyD0p+M=;
        b=ai/l/a1niSQ1tFVGXqtDNRP1wU9f2d4A0cBGW8ViixTr5anKufVmSRee5HOWFU/JVA
         mfJs+qMoEibcVWfY/ghYNH2/wFUPgDo3udAVFe6AWn1FhjPX/feSR5El/d8WAlUe7G07
         x2x0uhATzrRhkGaIqeSp37c82UQsfqodA7WwQfc417fMZqSAZW4MxrelCOEPr6nID2Us
         hR/qco00ue/pVHCIMGQDSRrESI7+E4+MJXziOPrHZ8+2LOjXyXHyGP55lPvwR70ouYV1
         jEHBmKht9J6XBVJpoJUSht/NIzjYSXcQj0vSaVW+2vf3bKOHqoE3pLyvwanhmvsso8UP
         jnyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338045; x=1796942845;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LYvCvtvpZJ5QnysVwpqLyrZ0PRmLnl9w/dkUUyD0p+M=;
        b=XB7WsBx52WDijrzDlEo0xGdpYYOo6KBvm0aK6X4kS/R5nMhZEPHtbv38Uwkp96/4yh
         WEJ4efuEwZM11Pez5iq6sGkg77PdQOlel0fu2ZYFPo0oPFVyixJYKfrMdfMORIUQNdnP
         xcKNeXFbx/RRCOG+P2yJ/CegzfTzNwHRy36Mf1wrs0wGD070VfGIQ2pohb0NIaRi3bXW
         TDBW8pCEvvUmxqAj5BwvdwpZJaKKVr9oC5whyaQJw7ARw1xwM1gAsE/oEGl3FXj72foS
         6L5CEON5VHHCcL5lq7r19dRCJyvuNKtQaqLnOgm5YS59T6ez8Gj7SaXvKkmYZS94rRnA
         6bjA==
X-Forwarded-Encrypted: i=1; AL+hErE0Q6k67YJfvIyK31IyLcIiTnJ11ThGtCnVQQ2NIfa9lqbMQTZmxD24nffhwHfyH/aS9BdnxLiGvRg9HHBA0l0=@lists.linux.dev
X-Gm-Message-State: APuU4Z85zw1w6Y/BR2hZpEsIldWARdyq4H98FrAlSAhs1jRYuQNA1LGp
	gQ1r/BNKE7yaANTVL4Yl/PhV2FS+4MMQuiebGcCjffdCoiKUVf20ZXFObtBGrxYWVM6HoujkFMb
	HNc39GDszX/2nh/mV94eZWA==
X-Received: from dybvu13.prod.google.com ([2002:a05:7300:f80d:b0:387:48a0:a074])
 (user=mattedavis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2214:20b0:386:548e:e533 with SMTP id 5a478bee46e88-38752107004mr227193eec.18.1796338044890;
 Thu, 03 Dec 2026 14:47:24 -0800 (PST)
Date: Thu,  3 Dec 2026 14:45:44 -0800
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203224544.3225503-1-mattedavis@google.com>
Subject: [PATCH] usb: typec: ucsi: Defer cros_ec_ucsi probe until EC is registered
From: Matt Davis <mattedavis@google.com>
To: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, 
	"=?UTF-8?q?=C5=81ukasz=20Bartosik?=" <ukaszb@chromium.org>, Jameson Thies <jthies@google.com>, 
	Andrei Kuchynski <akuchynski@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Benson Leung <bleung@chromium.org>
Cc: Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-usb@vger.kernel.org, Matt Davis <mattedavis@google.com>
Content-Type: text/plain; charset="UTF-8"

When bound via OF or ACPI, cros_ec_ucsi can probe before the parent EC
driver sets drvdata or finishes cros_ec_register(). Defer probe until
the parent EC device is registered instead of failing with -ENODEV.

Fixes: 40b17a345d3f ("usb: typec: cros_ec_ucsi: Load driver from OF and ACPI definitions")
Signed-off-by: Matt Davis <mattedavis@google.com>
---
 drivers/usb/typec/ucsi/cros_ec_ucsi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/cros_ec_ucsi.c b/drivers/usb/typec/ucsi/cros_ec_ucsi.c
index 1a052524ed83..1e7bd832ad39 100644
--- a/drivers/usb/typec/ucsi/cros_ec_ucsi.c
+++ b/drivers/usb/typec/ucsi/cros_ec_ucsi.c
@@ -277,8 +277,8 @@ static int cros_ucsi_probe(struct platform_device *pdev)
 	else
 		udata->ec = ((struct cros_ec_dev *)dev_get_drvdata(dev->parent))->ec_dev;
 
-	if (!udata->ec)
-		return dev_err_probe(dev, -ENODEV, "couldn't find parent EC device\n");
+	if (!udata->ec || !cros_ec_device_registered(udata->ec))
+		return dev_err_probe(dev, -EPROBE_DEFER, "couldn't find parent EC device\n");
 
 	platform_set_drvdata(pdev, udata);
 
-- 
2.56.1.915.g69d5ec7298-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069804;
	b=EJ6ahIX1lI/h7RyQ037cJeB3jdo4rybU45xUiiIak3buWtMfsjBbhA8EowQFJrIh+97j
	 UTBDk/r5GUsiLmnqcFqN5CKS+ORYbDjHST7rhR0RYz5Zs9y1/qgBeASNVrnxtTLluIFhX
	 UgYsl9wNrMYS9IkDHw9PU17HFJ5l2qKJrVc/UvuuNfBtjgsWmcWh0vUrl91EZGr75UgTY
	 D03HCbR3GihPsho5PsC9AP/ZfsCXV6+JCH5CJl4q4WuMnGSzS0dInMFhdC2NSXm2W3Jlp
	 +XRRpUw7THvIyRuWw4YNmhvFVW9KjTvGlEnbAiERLwRWdlo9DYTtMryk5Sa7RqTfdmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
	b=WxzdTG3HWxh2Jj3AxD6o8x4Deb6Cc3bFN6taiuvgXMk15dHOHptPmihC3VSeAeLKon+I
	 eXtwvWi9wrwizlkk5Q2xDL7uho0nZUzKWHvByVzP1mdQp8xMvXpyiNG5EkiBWmNG5j0lf
	 KCYaXzNbRwvVPbEIi5c8SRaFsx9CL6ZaXPdb5FvEnAS1VW3FmXbArW9BTOvOaUsnkEt70
	 bu8YXpYdtAtq6IoruP0XSVH+zHSO6YiBAjNVstrHhdmkyI6nRr8iWryTXiShyUangNXCR
	 xvYWLF0ghKgVcy6lGxiBvZ5ah8ltdbVZaPYXX+PLs/OeVLgUj3g4hqAfuKgaxvNMoqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IvZ5Iw4V;
	arc=none smtp.remote-ip=209.85.208.199
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com [209.85.208.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494BF606A335
	for <chrome-platform@lists.linux.dev>; Mon, 30 Nov 2026 20:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494BF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IvZ5Iw4V
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3ad907ca4b3so44203531fa.0
        for <chrome-platform@lists.linux.dev>; Mon, 30 Nov 2026 12:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796069802; x=1796674602; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
        b=IvZ5Iw4Vbq/t+cTN8d9OTWc2eGsIkGs42v8AV7olRJ6SHv777spX0zHs/J47PsMQfI
         BETPt1RhdjLLAjHduKY2MQE580W1dCQK3FXapnggwLV77a6p2rm5m98bfOAKpfq8njBV
         MPIQZ4dt8BBna6qHQjFUxvXznl4yLJ9vtn09DKsUW7aIYHonlfKCHc32nPp88J82uj0l
         uSwEWfNLVlEh/wHVf7H6TCgw0F2JNseddIsev4d2XHhW9AnAmf5ZEeh0241JssWwK+5k
         i7pDOEVBeHSj5rWMOrVNEhrbl+gZztbV5cwUrj2QAtp1LFvP3fya2+YT3UjzOSeS+Vbr
         71oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069802; x=1796674602;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
        b=LbSqQZgVo7vqpsmEaNY3yCDFx6rtdtAzp+U7ud6qiL40Ho4FU0UuUCh2brPnhdWmKj
         oLA8Cc2V08+mB/k1RN9hzNlIiBZM30+uN7CS0HEe8AQxOXY6kI2DO60S6n+h6LCnVQmy
         Y0Gy2tb9JAyezdECcBZNrDhrgp1pHfbRbXJCkDXpZqmobNaMYRfDt9VQf7xj127dYvhf
         NERMjkPtcSxsYhTfV43DeIZYCeDYB/VuNlOWj+zWsU6X2eO2cagxlRCUkJsxgGw5ncTp
         emAEsN7aOjrdW8Is+t/UjmkSJtm6RsWomR7B7/ffm27A0NIwwf1mJvAjcsMpq/pbtt2R
         M0/w==
X-Forwarded-Encrypted: i=1; AL+hErHAUh3Ih++Aognk5DCmhM9gA5Sfe2dGpbNV8RcDwkAGylAqR7pIhV6mna6qo76I0JPzEQIhmJLchCecIPd78E4=@lists.linux.dev
X-Gm-Message-State: APuU4Z9IMfZ8oogRjTypL5rsunNPwlJcUD9y8YyE+Ggby1GHsXbhzv5X
	wZ8WcaZJuBRmsKn7g7HOUnxAXUubSwvieYSY9dxWOukRowxwGF62dbVqCuy3VgeIyc0BiGG/ecM
	We80VKdsLBg==
X-Received: from ljhz10.prod.google.com ([2002:a2e:964a:0:b0:3ac:e261:f0bb])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3d0b:b0:5c1:5bc8:ddb9
 with SMTP id 2adb3069b0e04-5c1bc8215b4mr9646287e87.33.1796069802269; Mon, 30
 Nov 2026 12:16:42 -0800 (PST)
Date: Mon, 30 Nov 2026 20:16:35 +0000
In-Reply-To: <20261130201635.3600292-1-dbalint@google.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130201635.3600292-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130201635.3600292-3-dbalint@google.com>
Subject: [PATCH v3 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>
Cc: Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Daniel Balint <dbalint@google.com>
Content-Type: text/plain; charset="UTF-8"

Load cros_ec_pwrmon driver when the ChromeOS EC advertises
EC_FEATURE_PWRMON.

Signed-off-by: Daniel Balint <dbalint@google.com>
---
 drivers/mfd/cros_ec_dev.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mfd/cros_ec_dev.c b/drivers/mfd/cros_ec_dev.c
index 529a23b804f7..9cf85636b7f9 100644
--- a/drivers/mfd/cros_ec_dev.c
+++ b/drivers/mfd/cros_ec_dev.c
@@ -115,6 +115,10 @@ static const struct mfd_cell cros_ec_charge_control_cells[] = {
 	{ .name = "cros-charge-control", },
 };
 
+static const struct mfd_cell cros_ec_pwrmon_cells[] = {
+	{ .name = "cros-ec-pwrmon", },
+};
+
 static const struct cros_feature_to_cells cros_subdevices[] = {
 	{
 		.id		= EC_FEATURE_CEC,
@@ -151,6 +155,11 @@ static const struct cros_feature_to_cells cros_subdevices[] = {
 		.mfd_cells	= cros_ec_charge_control_cells,
 		.num_cells	= ARRAY_SIZE(cros_ec_charge_control_cells),
 	},
+	{
+		.id		= EC_FEATURE_PWRMON,
+		.mfd_cells	= cros_ec_pwrmon_cells,
+		.num_cells	= ARRAY_SIZE(cros_ec_pwrmon_cells),
+	},
 };
 
 static const struct mfd_cell cros_ec_platform_cells[] = {
-- 
2.56.1.911.g883d8bcb20-goog


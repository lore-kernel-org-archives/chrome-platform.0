Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730966;
	b=hUKRxSyLULEzJ9k76K1rLDC+tMVwntWsg1Rfh6b7KL4sf805nOObPJIQWtNBiPQZ2NzR
	 axNd8nFhQeLQDIXvuzURgNPhj6SAvuj95APV50PIMyN1P/YaNAHrZV5THlh9iQYptgSH0
	 zIv94hs1wT0Xxd1ExZL/x8oCHwtmX9Kcp+HcnOJAS5wC0GoJuxxZtLJcg8SHgOnNr9ktT
	 PwaXDynhJSzRquW4JpOLy6SARqn7+U9eQb+319e20BVREWyNDEDwiYKZLD/wiFW7OT4C+
	 /KPpa4/xnDlcvDgANP13Y5r2qfM9fdmeJ4Lp3efwU7Yz/u6058fW3c0OXBNNyYudUsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
	b=QB5z/Q2JX0b7hptwzzaJ6QhaPff1BGzBgbxghCG+fHIulCqV7rrI5cmjSiuMhrzdLfWK
	 REZzLTXhPqYgojOYjMlrE4ydxYE7uM7kjR31OQ9J8g3N5eAjGVz4lA06bxdTZWl0IFumq
	 4fQ6S79oE4Ypw+fCKIBh2yxmEpFQm2UOZrSTZOmEN27dcYyVB53nktXvC1WBJtmDSjvkG
	 SWOozab2y8Z+AN7knWVRvHWRJji7LJDElgaSihpz8Y5Uvmruw2ml/ETlVPM25OL3bUWVK
	 MSpeGxKTpx7Db7vRinBlXFnDF2BLyNzR3Cxp2ZtOHgFu3CUHHnRcoTobpVfQFsyVFTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MurYCBX2;
	arc=none smtp.remote-ip=209.85.167.71
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com [209.85.167.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B5B606A68C
	for <chrome-platform@lists.linux.dev>; Tue,  8 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B5B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MurYCBX2
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c3a4483731so793804e87.3
        for <chrome-platform@lists.linux.dev>; Tue, 08 Dec 2026 03:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796730964; x=1797335764; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
        b=MurYCBX2Gt3rU25Uiw0EJbW6xGa2hVRxW0t+45Bs+ShX6z4VWm19A81bBmh9GQhdvo
         qfLcAwnB6Str5x08ShwGb6HZhvouRfWnrVOrJHqoRL9dOqfPLriatwKgKhDuv8/RPzye
         D0ZEYOHXANzWog9rV1s6RGMz+x8rCDjv5lPTSMXejKNhYdackju8SMPsoaYEv8p6mKt7
         y4ze3K/a18Kozl3xdjUi39tGXt6d0B6TSRNQsUmz6B3WmBSeBODeiRImCd3UwkqEgTZ5
         XjqrdjzJRrcQtw4QXtaaoRDwgDQHIj5NFrwZ3Pb1GBWae/8P8t5wpLfs1Y5yh893gKK9
         081g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730964; x=1797335764;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
        b=LvIf857cqIaehkOjAKuc25Xw2jPAkvaenKaDGyl44mO93WvkH8EI1t0UTpY/jv7GwH
         3FcB3AZrYNP5rsMkAq2nrWmX+Gsd01SeF8hTiCtu8M/fEwjDrhEJJauqj37N+QiLCXEh
         +cTkuEOgi201966EfUpFgGxEg/E2BM1Vm1eHXnhL6Pdn4lbRGouVBuUWXT9ZLJK9C6EG
         9k1yYFftQ2JWhHXJYW7lbLxPNHUALL8di2N1d7ZjLGDEwVVVN0l2arF0fmiuGRXb4g3V
         sdhmYFnZx1khjXSpsHohI9fnyycRVHPEJCtNL04OCpCZOkI6tAb7T3xxzweFjCDpRraV
         s5Bg==
X-Forwarded-Encrypted: i=1; AL+hErH5Awf1jm4tiAh/PDnGww5la5IrAsPcEeMfva8QVIQUEefpJ0ftJGeqaAmGWnJXQNHGj5s8O3trMXuwzmApGuk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEWporFsvxf+9H4RVuNUdNLH9ehHEbPluI1sNZXlOd5pG8gn9Tr
	bRmD/A6WPdNNB8E6sfaOKKk+wO4084Ie7hHeKhU1kEXj/sLPCySPnh4HjM+FUVJcvfvamIUeI5h
	R7eeXvpdjXg==
X-Received: from ljgk7.prod.google.com ([2002:a2e:9207:0:b0:3b0:38fa:6bb2])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:1112:b0:5c1:57b9:90cf
 with SMTP id 2adb3069b0e04-5c385f40d3dmr3289387e87.3.1796730963408; Tue, 08
 Dec 2026 03:56:03 -0800 (PST)
Date: Tue,  8 Dec 2026 11:55:56 +0000
In-Reply-To: <20261208115556.3427527-1-dbalint@google.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208115556.3427527-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208115556.3427527-3-dbalint@google.com>
Subject: [PATCH v4 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, 
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Daniel Balint <dbalint@google.com>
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
2.56.1.987.g2ec0ab4260-goog


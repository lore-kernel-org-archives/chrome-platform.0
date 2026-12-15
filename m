Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361469;
	b=OS375uRW+mdBNSjssh1vhqKJqOv3jLZTwlhJcfCwnUjl+OX6l5dwVMoRbqGtil37Jdf5
	 lmwI3xUt1EmFI1SUQCPR/ULg1CdaIl8QONENKpNdIkEPmWg4JQJe7iUkw7t0txPJQ7jFg
	 TgwrZMYusgJlAB5Bhc/b15w6HGlDh7QgZj3aOilyuX6TA6ALRsPx5J/PZW0tfTNsf/0oN
	 qvb0R3217tNdFogIKQjvgzD+USPPy0kzB87mp5Al7qlrT3InjYGVDWVXvc26v/GqqhNVc
	 LNv7V/JFhSCXnPLocCOd4SQAWt6tk1XJfPzgyqpU+yHs9K7aTnJ45/iot7LrkizlnjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tY2TJnEdBxMyTPdYooaHWE4mea2FSLaO3JHIkmIy8LE=;
	b=1NQS7TGpswsUBNzycnFmuy1LXlplzChfYElEIe2eklhD7nCC7sV/qWY2nb0FhVVgn3vi
	 9jrURe4FSi3xws3CFH8uLLeT+Rsj6WJD3knakZyD3vBgtYhsH5q08NQvYgK7iq9RXwBXS
	 zRHootDLPQqjCk/d/pzbWt8Ab6QdcDS1K1Zuxu5txGoiU5A7IXZKjVy2zUwCH8WR3zGvb
	 tkyfVNcJdA4r9jFhvcL+54ZtXq8xeSzHvJbkSGoAL/a8TALfPhHgO3D1/YxiPo8XCAvKX
	 tvvL+FuZ8qkEi/b1MQs5nAvSeCpXwEmArTnW6sNzMJYv/7Ai/VnmMkgcDr5KeDnKw4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWtMUuR2;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568E4606A31D
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 19:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWtMUuR2
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-71702e8143cso310321eaf.0
        for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 11:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361468; x=1797966268; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tY2TJnEdBxMyTPdYooaHWE4mea2FSLaO3JHIkmIy8LE=;
        b=rWtMUuR2z1Bs4CBAzU4+2/xOmLz0bN0ovcx/hQ5JtJQ7Ut2POw0YWpqIHDul7wmceL
         teAeguIkhOkGl8zjHte/PCpLGEUf+RomNJmR+1yvipcBWuSjgkJTvopoE4ceYfkOAuIZ
         l2WOzyQR7nrk0/11tHqiWqF/FK/0upXmAwwjk8wZwCDc4D91I7WbQAFGw+5khElpTmod
         r2NnAWTT7xLf6eHrri3nWpgS3tiy56TuPeP/Jbg8ple91QP4KsZ1dHa092RA/C4Wtm0h
         orRURIbJQmseU9dOjiw6rmp70PuyveiLdfAVQUEjwc2W+2YeD+mgXCh50BaFZsS2VJye
         /9Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361468; x=1797966268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tY2TJnEdBxMyTPdYooaHWE4mea2FSLaO3JHIkmIy8LE=;
        b=Vg3ffZg3HGwuEJ1C0rk7O7QtSyxhrHD5FNIQJvL2JoKkYDWJwzjYBMroLP1Ho2fn4U
         RFWg9OLX+mTpQIz3YV1loJVEJg9jwO1eIzSeBbtU3Mq9/fhwpThee3YHpSDufEUiRVZc
         W89uyed1tuzFezADEkZ9/uAx6SiHN6MxPoHFnefnE/rVlcSi7S2rG+siXpRQDbkmYjud
         /hyrWXQkXgGohdNeglXb5eP3fveC7wSH3ca2GSnEcwBdWqRcqQXhrlCHrZpfvUzDnYbc
         BC4lEu4h2KbWbu4NLKTdT4CsySRcgk6RK1rlPT1ZxlMMaHjBNnLtUy046OpipPdRQBlr
         suaw==
X-Forwarded-Encrypted: i=1; AL+hErEcQ/jCLkD9YE1riO6sz1qxMG/XYrcVwADU6NxC9rcppE++4RXzV62aB6MZkFbqUKXNiYnRzT54ZdW7y+3f9wY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEn92/dyXj5AjIOG6tnhF7cglXaXEnXyMppAfliq5MDYxGprFzE
	VsfmvJz0FtepqbqkHBmzvgn51IDRTGBSlYNd+Jf7DVRtdCvKeDJT4tEb
X-Gm-Gg: AZFdTZc9tVI7OQ5qB+MOWIwHTr8Zbg24m6wmdeUdeFAswr7Ygu32GJUYYFZtkSU1NRG
	C+psr2cTJfRZOx0VHswzejxTXpPuhAW/J7Vht+I3kuS8ltMqXW4AjYbdc0rL0rVdOA67yzZTWJO
	xER08cBRE8Cra04ahj+tjp70B7M8WkQ45LtSxNpM508fkyu0V3/F73OstmUYDe8fKkOfMJaQ492
	xMuLJkTGAsh5Mh+wS1b4U4iNT1VacC94K5K+akmfa87TLvJ/9zluGl7ThQnIq9eeRBiOBZtncCQ
	xNyO92LVWCft2kbbnx8JU4mlfvMxpiewGJJpkIJ6GyCr98Baj90dvhUVXLl/aFjbz72q0+CGezZ
	gNFLYe2VdOAAlZVDFKDC4Z4hRnG96jRymjrqdS5zeH3LtY/28Y096AaR8meqWZuLl3ZS/7DmKfc
	1yueoI98qCthGWckGCV5/1KDDm+iCAJri0JJhKWjl8yi3eLLSg9OusLIwCK5aRB8rfcy7XVwAwT
	84itCc+fjk29ZydCbwR96c2oUaiiBCtJkr44vVF5c8FM7ORG58DLneT92gKiwwmV8KYL7TwYZ4h
	pxqnfnnazCuVSFzUB5GOrFdQk56XZR222wL0mc7dHQhBcTpUth1W7DeSjLljKvUDTDRUcVoJaNP
	k
X-Received: by 2002:a05:6820:2303:b0:71c:5a3c:7d35 with SMTP id 006d021491bc7-71f6a12a727mr13607eaf.71.1797361467767;
        Tue, 15 Dec 2026 11:04:27 -0800 (PST)
Received: from Xinshengs-MBP ([129.79.197.194])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2f2e70sm2452894eaf.12.2026.12.15.11.04.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 11:04:27 -0800 (PST)
From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
To: linux-sound@vger.kernel.org
Cc: cychiang@chromium.org,
	tzungbi@kernel.org,
	groeck@chromium.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	bleung@chromium.org,
	eballetbo@kernel.org,
	chrome-platform@lists.linux.dev
Subject: [PATCH] ASoC: cros_ec_codec: fix notifier cleanup on probe failure
Date: Tue, 15 Dec 2026 14:04:19 -0500
Message-ID: <20261215190419.4740-1-xinsheng.zhu.ny@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

wov_probe() registers the EC event notifier before mapping shared
memory and calling dmic_probe(). If any of these operations fails,
the notifier remains registered.

The ASoC core does not call the component's remove callback when
its probe callback fails.

Since the notifier callback wov_host_event() can schedule
wov_copy_work, unregister the notifier and cancel the delayed
work synchronously before returning the error.

Fixes: b6bc07d4360d ("ASoC: cros_ec_codec: support WoV")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
 sound/soc/codecs/cros_ec_codec.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/cros_ec_codec.c b/sound/soc/codecs/cros_ec_codec.c
index b6f7016a324a..72ce8e043497 100644
--- a/sound/soc/codecs/cros_ec_codec.c
+++ b/sound/soc/codecs/cros_ec_codec.c
@@ -849,8 +849,10 @@ static int wov_probe(struct snd_soc_component *component)
 				EC_CODEC_SHM_ID_WOV_LANG,
 				&priv->wov_lang_shm_len,
 				&priv->wov_lang_shm_type);
-		if (!priv->wov_lang_shm_p)
-			return -EFAULT;
+		if (!priv->wov_lang_shm_p) {
+			ret = -EFAULT;
+			goto err_unregister;
+		}
 	}
 
 	if (ec_codec_capable(priv, EC_CODEC_CAP_WOV_AUDIO_SHM)) {
@@ -858,11 +860,23 @@ static int wov_probe(struct snd_soc_component *component)
 				EC_CODEC_SHM_ID_WOV_AUDIO,
 				&priv->wov_audio_shm_len,
 				&priv->wov_audio_shm_type);
-		if (!priv->wov_audio_shm_p)
-			return -EFAULT;
+		if (!priv->wov_audio_shm_p) {
+			ret = -EFAULT;
+			goto err_unregister;
+		}
 	}
 
-	return dmic_probe(component);
+	ret = dmic_probe(component);
+	if (ret)
+		goto err_unregister;
+
+	return 0;
+
+err_unregister:
+	blocking_notifier_chain_unregister(
+		&priv->ec_device->event_notifier, &priv->wov_notifier);
+	cancel_delayed_work_sync(&priv->wov_copy_work);
+	return ret;
 }
 
 static void wov_remove(struct snd_soc_component *component)

base-commit: 5e7dfc812a9e2ad339e76653347242efef077f86
-- 
2.54.0 (Apple Git-157)


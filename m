Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685740;
	b=yrTzzeUvMKGQLI33kAmt6zpWsYk3mJA1ySxjkn9Hp+x2bL5HtKngNgBMbAfb2j8YYSRl
	 Bhou4kqI4zCs3saZx6RhKG0sWzubzSlj0yrwJ8piib4vyYR/xA07BpC6kvWeMzw1CBdPM
	 lX03jPb3XH2tZtR9xlx5MO3iBwpqAiOtbt0DOKsY5RY4HGt/7tIw2c6RvlSw3K/eyw1bC
	 KZ63jdgLKtov5takVy1LCvj62319F101yHi6Vaqoy/v+u5AfapzUbg6ITUzJcjoyzQ4Sd
	 3ioGSYOn7/CWQcY6lo8+VDWMmiy3kLj5lIXZrBX09IgFeIDS8187COWHlYPo+IuxEMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6ketLqth8j1mVu/N7+xzyzVKAXISbqIfNlwiyCFhemE=;
	b=vb9VI1yvhuzL4+zJHpU5+dEEHtVoEXAt+4JnQb15oUQNkyGcuR07GEHxwwYMZa6RXTQX
	 xqcDhmRArQZsdNSDlfU3QVro0mQqiOc0mVG8R0LWIDrpUKU+7Dx+Q3lDRNn5chyVHfvZx
	 qKIaEkqK4p3OGlrqlqpLdeHqKDWZjiMiuDJuCWMuZV8uvUxbf6v/Q2ubli+9Eg/Ui4IK7
	 QkGf4wxC9dJA6PuvnLFxkpl4Fo9IUfQcJIzsSMI44isFviPNxjeb5iI1AIoQ1SOfdSJx4
	 WHqz79oSZyhnF9e6N6GeVlVi48HCl0nTEGSrRZZMyvfN7mV2A8s76LQavNyAEhCHFRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CzT2GU92;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0156F606A33E
	for <chrome-platform@lists.linux.dev>; Mon,  7 Dec 2026 23:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0156F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CzT2GU92
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so10675991eec.1
        for <chrome-platform@lists.linux.dev>; Mon, 07 Dec 2026 15:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796685739; x=1797290539; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ketLqth8j1mVu/N7+xzyzVKAXISbqIfNlwiyCFhemE=;
        b=CzT2GU92eA5gEftjR5o7HkDApoEtKwEkfcCwaA1srj73qq4LKom9XbAJ++RY0gvJSv
         YeSD/3oqednr2frDjZJXarPEX6b2QS94kaZTESXbfExvar4LOYujqFw1IUaY6TtNgoDg
         Yg22smXzjgChpIxIgPRcNUn+kzDeHEGIHNhlgQBE9LkoqFeN6V9GlVWe41OEOcpi0D6B
         wCFUBYt1f/UaWkx8e4iND+Wrm/dJSICD7cwNfPx81tOyeMf2Sdh8VYsRrfpBbLUEJXx4
         uKkHwQwGZqydizqOefn9KGNscyZ7oY4p9UeDggHUM37XKCylbw61YriQ0enYaERnFJnW
         PSHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685739; x=1797290539;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ketLqth8j1mVu/N7+xzyzVKAXISbqIfNlwiyCFhemE=;
        b=XcsvhU6h1OfxHCl8NPxtXKNN+pAhvZbRzIGLmAbDYhluq++V0kTE2yNnvf3OC+S5wC
         Z7ptfYVZhXZYiQTHS3BqWsLvEJM+yrkVblV975QciF9tx+slOQlFLIwe353Se3XGY4Xd
         Kil/YdWAaOo71Jq7juGYKJpNz98kLPQm9EROkdzyaFb41ocKb3eTDxwVC6mU9CexXDZO
         spbJLbSs4KtHw+zC3CfnrEhX68xapJ8tj9EE4Qa4SEOJ3Vx9yUBNapFrkgp0Fu64fGxh
         hCvf2SzHJ2wX1bivKVE4sPWlt24/7GTuYxQ2JaTGY0tUdpvLbH1Ac3Xg4tPTOXsMqvwt
         1GEA==
X-Forwarded-Encrypted: i=1; AL+hErFpDiyWf9DOrcoyNoCrZVddX1zkUUCo/C7Jawn+yuIHmphfl0wd6zr/AkdLY/lPQ1eYvsDYcYY6AlnPGVa/Ne4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFKXfjZ46wjSqo0gBqyndgDlt+RUc63/5hGusgDYu+lJ6LCogxy
	7f7OuIfcHSVGKv0e92JzHIHpTS7Oy68rEWo9Ucj1VXTZTs9OQ/mC6SS4PS6ZlEZIzeE3pYqOUw3
	x9p4gPyPfr9SIzA==
X-Received: from dyvt2.prod.google.com ([2002:a05:7301:d802:b0:385:6c3c:3ea1])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr12043060eec.5.1796685738763;
 Mon, 07 Dec 2026 15:22:18 -0800 (PST)
Date: Mon,  7 Dec 2026 15:21:45 -0800
In-Reply-To: <20261207232146.3649746-1-scollyer@google.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261207232146.3649746-1-scollyer@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207232146.3649746-2-scollyer@google.com>
Subject: [PATCH 1/2] platform/chrome: sensorhub: Reset FIFO state on EC_HOST_EVENT_INTERFACE_READY
From: Scott Collyer <scollyer@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, David Lechner <dlechner@baylibre.com>, 
	"=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	Gwendal Grignou <gwendal@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Scott Collyer <scollyer@google.com>
Content-Type: text/plain; charset="UTF-8"

When an integrated sensor hub running ChromeOS EC firmware (such as an
Intel ISH or similar auxiliary sensor coprocessor) resets in-place while
the AP stays running (for example, following a firmware panic or a
host-initiated ISHTP reset), the firmware restarts with its motion-sense
FIFO interrupt disabled and its timestamp counter reset to zero, then
emits EC_HOST_EVENT_INTERFACE_READY.

Without handling this event, cros_ec_sensorhub_ring retains stale 32-bit
overflow tracking offsets, median timestamp filter history, and batch
state from before the reset, and FIFO interrupts remain disabled.

Handle EC_HOST_EVENT_INTERFACE_READY in cros_ec_sensorhub_event() by
clearing the overflow, filter, batch, and future-timestamp tracking
state, resetting CROS_EC_SENSOR_LAST_TS, and re-enabling the sensor FIFO
interrupt via cros_ec_sensorhub_ring_fifo_enable(). Set
notifier.priority to -1 so cros_ec_ready_event() (priority 0) refreshes
EC protocol state first while the FIFO is still reset and re-enabled
before individual IIO sensor drivers restore their configuration.

Signed-off-by: Scott Collyer <scollyer@google.com>
---
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_sensorhub_ring.c b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
index 448f11ba5e62..9409633f1665 100644
--- a/drivers/platform/chrome/cros_ec_sensorhub_ring.c
+++ b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
@@ -978,6 +978,32 @@ static int cros_ec_sensorhub_event(struct notifier_block *nb,
 	sensorhub = container_of(nb, struct cros_ec_sensorhub, notifier);
 	ec_dev = sensorhub->ec->ec_dev;
 
+	if (cros_ec_get_host_event(ec_dev) &
+	    EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)) {
+		int ret;
+
+		mutex_lock(&sensorhub->cmd_lock);
+		memset(&sensorhub->overflow_a, 0, sizeof(sensorhub->overflow_a));
+		memset(&sensorhub->overflow_b, 0, sizeof(sensorhub->overflow_b));
+		memset(&sensorhub->filter, 0, sizeof(sensorhub->filter));
+		if (sensorhub->tight_timestamps)
+			memset(sensorhub->batch_state, 0,
+			       sensorhub->sensor_num *
+			       sizeof(*sensorhub->batch_state));
+		sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
+			cros_ec_get_time_ns();
+		sensorhub->future_timestamp_count = 0;
+		sensorhub->future_timestamp_total_ns = 0;
+		mutex_unlock(&sensorhub->cmd_lock);
+
+		ret = cros_ec_sensorhub_ring_fifo_enable(sensorhub, true);
+		if (ret)
+			dev_warn(sensorhub->dev,
+				 "Failed to re-enable FIFO after reset: %d\n",
+				 ret);
+		return NOTIFY_OK;
+	}
+
 	if (ec_dev->event_data.event_type != EC_MKBP_EVENT_SENSOR_FIFO)
 		return NOTIFY_DONE;
 
@@ -1082,8 +1108,15 @@ int cros_ec_sensorhub_ring_add(struct cros_ec_sensorhub *sensorhub)
 	sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
 		cros_ec_get_time_ns();
 
-	/* Register the notifier that will act as a top half interrupt. */
+	/*
+	 * Register the notifier that will act as a top half interrupt.
+	 * Use priority -1 so cros_ec_ready_event() (priority 0) refreshes EC
+	 * protocol state first, while FIFO state is still reset and re-enabled
+	 * before individual IIO sensor drivers (priority -2) restore their
+	 * configuration on reset.
+	 */
 	sensorhub->notifier.notifier_call = cros_ec_sensorhub_event;
+	sensorhub->notifier.priority = -1;
 	ret = blocking_notifier_chain_register(&ec->ec_dev->event_notifier,
 					       &sensorhub->notifier);
 	if (ret < 0)
-- 
2.56.1.987.g2ec0ab4260-goog


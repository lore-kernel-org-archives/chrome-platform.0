Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484828;
	b=lIxggA4h35czkWe5D+H6tafmCKLW/LxrU99pJONuW3EUG1LtnH1l83mCBfwfyTRFVzGg
	 pO7XxlZ9Q1TS2Bu79BfQCsZN6EaQgpusWbbZbW7DoMWQQpnUeHaJpc1gsIs9vOc8uKT7W
	 89tEtZpO7Dkw0MSPNHHx42oWvZHrHPOuUB3YpPtGqVjDgVtnThN8O7M6hhq5c38MCPlsx
	 5yL1Be+WnB1Bl1ys3RN9bhWuP1rJQxWZ7SdzJqo9ONGeiyDcgc0OqUOG0VCm8KYyibcx5
	 zsj44p4q8ibujZqEgEdx9Qxhla0yyMdAIYtuayiq+y6WJR5mvJlHpBN0DWxJnLDZ9jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=v6a9/oMQ4WxJrfuQDPp2bxixucGIiSluJS9Mb4Qeeno=;
	b=q/M5Yd2jaNQaiJ0hMIkY8zbocii5TyC9ZbcFX3A++06Bt7H4GlEsnygzz1j+wa77f4bJ
	 WneBXRDi5S7PsEmZC0Htt4ZeWkkmB6iUYr0BdtS5bctn8znlpOFK0hx8Gy3B2htUc18V7
	 QbapR3+3tgfGSy0QAr6mpxp4pKTjUWfdYq+1W4p+Lig3vzlDEm6yxwq0YMVJsre78kcjS
	 qqG62NP1VkOgz1yPjZe1WPCWQteuZzwWirFOTaOH5U9exu63RZfIY0KKqozl+Y4M0jY5S
	 ejWff7frek6SB/USYRXkD5wnYO1WEaLZkUvZpYy1R1860752mDiZTC197zQbewgznCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=No+bIQJj;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B7B606A682
	for <chrome-platform@lists.linux.dev>; Mon, 28 Dec 2026 19:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B7B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=No+bIQJj
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so1708499a91.1
        for <chrome-platform@lists.linux.dev>; Mon, 28 Dec 2026 11:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798484827; x=1799089627; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6a9/oMQ4WxJrfuQDPp2bxixucGIiSluJS9Mb4Qeeno=;
        b=No+bIQJj1OJTngqisDnm5qNal/JBKGpjz8kd2/+4E2qNSpJqcW0ShJ02DFnh1Ug6E3
         GS/jDj1aSvbunyPX2HeIXyBS3gfuQmInc5yPeqoQwocH/pYfWDNDD+rUumSLTwqdhLy/
         GI9bsqMKWGdASKfbUnYvNWWm88EaDA+1qxEms/SH9eqcgYbEY/EBuryb0gcGpk7eX6+C
         cE8tw3hUdF1seWza95e7bdAYnVy3J1fdV4/17hRYTBPyHoTbiDjN6wE206B2Ykjps20a
         Vh51XcwKDgYMBw+ow7K2Mb3+lHT6bMjuaoCmFy6OGON6m8KqBtsHahJzBjKgpE7cqIKh
         Z2LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484827; x=1799089627;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v6a9/oMQ4WxJrfuQDPp2bxixucGIiSluJS9Mb4Qeeno=;
        b=kWKhmiBZnZjz/PgvPjHNEDkR49sfSfhqrWgeeTrke+1rSbAVq8yRPv7vk2hcMGKzjf
         o/7O1CvP0ZjPv5BAlAj80U8YRqGvThhF0jHtAzZ33eM9ATJnyP7+P60m5kRKdmD8t1Zs
         trp3tS4/5ScTMNkWesBcO1OFW/PXYF0YUKXLpKw23FYeMUqlv8aKqBSaIOCHHP3i7wrh
         j5J4p2pmvc0QE0Q/l2I3FnlS5g49npxPavBQ1RcH7XbNVkdzOnsGc6sKG2hEXLAOJrcd
         KaoxLgdOBZAsv02GnsYc/RpXkqDH424A+EiUkm90ruKbPlrOp3jaupTlTeUGpNT6OAQD
         RFUw==
X-Forwarded-Encrypted: i=1; AL+hErHjF3SpFmT2SO0DNTAByHwT4WOmc0Js2W4LHEibjhoCCw4i+RcnczkzJSt4BuS/691c6Tu+bzggHtabwLWbDl8=@lists.linux.dev
X-Gm-Message-State: AB4q+uG6+AnEaZCxFvX8dMzkssk27udjhMF+1hqD3WgujKIesNj1Y8/K
	B8zk/GpITY+4lTsK3CM0hYLHUkIm/j1+HEgOscdLzRwTafvvB9vyWKKhRGcyYf9wXdiDO8Gxj2t
	TgmUfdjrReKVqrg==
X-Received: from pjxd22.prod.google.com ([2002:a17:90a:c256:b0:3b4:861e:fb4])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4483:b0:3bb:7cba:a462 with SMTP id 98e67ed59e1d1-3bbbaf8e32amr15220919a91.6.1798484827142;
 Mon, 28 Dec 2026 11:07:07 -0800 (PST)
Date: Mon, 28 Dec 2026 11:06:55 -0800
In-Reply-To: <20261228190656.3444885-1-scollyer@google.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261228190656.3444885-1-scollyer@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228190656.3444885-2-scollyer@google.com>
Subject: [PATCH v2 1/2] platform/chrome: sensorhub: Reset FIFO state on EC_HOST_EVENT_INTERFACE_READY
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
EC protocol state before this handler runs.

Signed-off-by: Scott Collyer <scollyer@google.com>
---
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 36 ++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_sensorhub_ring.c b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
index a2fe7be96ba7..1e6d9a48edbb 100644
--- a/drivers/platform/chrome/cros_ec_sensorhub_ring.c
+++ b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
@@ -1058,6 +1058,35 @@ static int cros_ec_sensorhub_event(struct notifier_block *nb,
 	sensorhub = container_of(nb, struct cros_ec_sensorhub, notifier);
 	ec_dev = sensorhub->ec->ec_dev;
 
+	/*
+	 * Reset FIFO timestamp tracking and re-enable FIFO interrupts after an
+	 * in-place sensor hub reset.
+	 */
+	if (cros_ec_get_host_event(ec_dev) &
+	    EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)) {
+		int ret;
+
+		mutex_lock(&sensorhub->cmd_lock);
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
 
@@ -1162,8 +1191,13 @@ int cros_ec_sensorhub_ring_add(struct cros_ec_sensorhub *sensorhub)
 	sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
 		cros_ec_get_time_ns();
 
-	/* Register the notifier that will act as a top half interrupt. */
+	/*
+	 * Register the notifier that will act as a top half interrupt.
+	 * Use priority -1 so cros_ec_ready_event() (priority 0) refreshes EC
+	 * protocol state before this handler resets and re-enables the FIFO.
+	 */
 	sensorhub->notifier.notifier_call = cros_ec_sensorhub_event;
+	sensorhub->notifier.priority = -1;
 	ret = blocking_notifier_chain_register(&ec->ec_dev->event_notifier,
 					       &sensorhub->notifier);
 	if (ret < 0)
-- 
2.98.0.rc2.307.g244b56dba8-goog


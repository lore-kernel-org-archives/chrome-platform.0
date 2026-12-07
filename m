Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685747;
	b=rtIdq9wsJd8cbFymyxJ6JYQJvb1WVBuEdpxKoE15YmsNvG25pRe/+f0K6oIIsgIkIasE
	 y3We1VlxOP62RjEreH+psTcHMP/AyTRdNszOkYSfPjJARKF1qdsJYXe0TopTm23pdQX3z
	 G6U99adXhmlEYw7uOziyzY4AZfVpid8G+6vKdKaUQTn7thuW9E7nEOugLgc9CT2b9r0ou
	 MHsjjeDcBIEBHPQZ96bNzDE88/z7VO6HyLgDvTtTTMy8e9+FcvEDiMnLSYmI3VB0QnnJe
	 kqxFAnNVpdPUXDotDI1a7Xayssum5AgqRKdHdYVQgXikysXlJXvZ/MBDfxPuBztFTEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0QVXBna5aNe2ufbvYzWFqZxgT+rPZdm4acWmbVUkVU4=;
	b=T0nAqviEYcCYZ3jYkMxq+RDKodsJcJNprCQzqbJaWML8499ey/5f8BSYa4mbot3qK0OI
	 nOBYso6IgQ/vLK8m6deCV55zrWWbK0g/P9RYLKdKohSv+pih1gVwFOQPgjKi4hwWpVnFF
	 Lq6QH9+gLEbHhh/rVRP6M+Gs7Uya9v7ZnArWNj3/Z3CVgkcScQobRdpQY5zOnmwyMF6PF
	 tNqvKVKVjj/AwLwTKyfNWwKEpW2NS5FY7icUCLOackW+wg6ArJhR4plveQDw3m+Kg5dYM
	 kgOM8UBHtGULVsHTQgIGQj6mi3Wm/zdvuVuaYQGLri/K53mMl+B8M/bVhu7C2CqDptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mnjaF0i6;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ACE606A32F
	for <chrome-platform@lists.linux.dev>; Mon,  7 Dec 2026 23:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62ACE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mnjaF0i6
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so2348171a12.3
        for <chrome-platform@lists.linux.dev>; Mon, 07 Dec 2026 15:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796685747; x=1797290547; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0QVXBna5aNe2ufbvYzWFqZxgT+rPZdm4acWmbVUkVU4=;
        b=mnjaF0i6kn+SX9hLsTBb8I7oa62pfoUa0qKeRXPBX28uCBgLByUWh6Y8dhAZ4ViE7l
         njJDcNhLk9kapyP702mLKovEDNt0SNEKQf2pRQZQ0atIgdUaFH/4TN8itqjbhgjCCrli
         q24OyJPyuTJY3g1vsAjMvFllnXooEnQp/cDeIE7rLWIWZxMpR7tuD+KJr6IfbbmHeIcS
         4hldiPy4ds9Hl8N1DtM/AiXZOiQkHkPGt1S6AiZ+KnCJkK4bVs1HAS/ReUp9fBNCwUsL
         Mdw24sn0WXpV0cyOpvCC34v4W+Bc4aM54NOgEpXJ+MbfB3uZ8xZL5SLkm1LRF35cgQ5k
         66LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685747; x=1797290547;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0QVXBna5aNe2ufbvYzWFqZxgT+rPZdm4acWmbVUkVU4=;
        b=GHJUWFnb8QGLXjDBnACayzYK7eOOy+Oy6vvIzm8+qudFQDchj9QI+NgkTegh5gabfG
         TU7Yfjfp4ZKehe7DHG4oMn5WW4TwiljIpXqqp1K/G+5XQmLVo8ILNiY2giRRVNikdujK
         H6++HnjCR5hUiyuyw6q7euC2PhvgeTofwA4WCkiMOJqAK5Enf+aVhJYYBMPjDi0E7ksm
         mgNdEcrURPHRKm0qyOfH22CfqjZPQ/SmERXc9QzvrZupNxlK9ge2fSmrQRn6IIUdeYhE
         coQ3P4XEJPidqE5Ssq5d8VeTC3qUu4SYqC/bPG3RtLsyF/bQoPoEblFipTd0Ksd6LZdf
         XZUA==
X-Forwarded-Encrypted: i=1; AL+hErFffEU42Jfsbn3q2Vgchegu8EFD6khtNjHetxwDNZCxB6lgNJD6PWOp6cTvFbGut2DW4jVchXJI9MR74Fth02g=@lists.linux.dev
X-Gm-Message-State: APuU4Z988AbNS4VI626UrnqeKHbXEht2QAsb/cZnbahBZm15lHnMo2wQ
	QPNYSbQFHB77ojFlBhrXwxJz+QMmsGpyM0faLTrkCTfRmw0QkCwb3d0M33Y33Rz1Mulez8Fz2KM
	5b8EwWhdYzoPqOA==
X-Received: from pgjh3.prod.google.com ([2002:a63:df43:0:b0:ce0:ea30:5bd2])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:7785:b0:3f8:c7b1:6897 with SMTP id adf61e73a8af0-4156123fb09mr10844409637.33.1796685746466;
 Mon, 07 Dec 2026 15:22:26 -0800 (PST)
Date: Mon,  7 Dec 2026 15:21:46 -0800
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
Message-ID: <20261207232146.3649746-3-scollyer@google.com>
Subject: [PATCH 2/2] iio: cros_ec: Restore sensor configuration on EC_HOST_EVENT_INTERFACE_READY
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
host-initiated ISHTP reset), the firmware reinitializes its motion
sensors to default settings with sampling disabled (ODR = 0), then emits
EC_HOST_EVENT_INTERFACE_READY. Active userspace sensor streams stall
until clients close and reconfigure the sensors.

Cache each sensor's sampling frequency (ODR) and report latency
(EC rate) in struct cros_ec_sensors_core_state alongside the existing
cached range, and register an event_notifier callback at priority -2 in
cros_ec_sensors_core_register() for FIFO-backed sensors to replay the
cached range, EC rate, and ODR back to the sensor hub after
cros_ec_ready_event() (priority 0) and cros_ec_sensorhub_event()
(priority -1) complete. Unregister the notifier in
cros_ec_sensors_core_clean().

Signed-off-by: Scott Collyer <scollyer@google.com>
---
 .../cros_ec_sensors/cros_ec_sensors_core.c    | 80 ++++++++++++++++++-
 .../linux/iio/common/cros_ec_sensors_core.h   | 10 +++
 2 files changed, 86 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
index d03e40c91582..3fbb9ea80161 100644
--- a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
+++ b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
@@ -17,6 +17,7 @@
 #include <linux/iio/triggered_buffer.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/notifier.h>
 #include <linux/slab.h>
 #include <linux/platform_data/cros_ec_commands.h>
 #include <linux/platform_data/cros_ec_proto.h>
@@ -115,6 +116,8 @@ static ssize_t cros_ec_sensor_set_report_latency(struct device *dev,
 		mutex_unlock(&st->cmd_lock);
 		return ret;
 	}
+	if (st->param.ec_rate.data >= 0)
+		st->curr_ec_rate = st->param.ec_rate.data;
 
 	/*
 	 * Flush samples currently in the FIFO, especially when the new latency
@@ -211,6 +214,58 @@ int cros_ec_sensors_push_data(struct iio_dev *indio_dev,
 }
 EXPORT_SYMBOL_GPL(cros_ec_sensors_push_data);
 
+static int cros_ec_sensors_restore_range(struct cros_ec_sensors_core_state *st)
+{
+	st->param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
+	st->param.sensor_range.data = st->curr_range;
+	st->param.sensor_range.roundup = 1;
+	return cros_ec_motion_send_host_cmd(st, 0);
+}
+
+static int cros_ec_sensors_reset_event(struct notifier_block *nb,
+				       unsigned long queued_during_suspend,
+				       void *_notify)
+{
+	struct cros_ec_sensors_core_state *st =
+		container_of(nb, struct cros_ec_sensors_core_state, notifier);
+	u32 host_event = cros_ec_get_host_event(st->ec);
+	int ret;
+
+	if (!(host_event & EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)))
+		return NOTIFY_DONE;
+
+	mutex_lock(&st->cmd_lock);
+	if (st->range_updated) {
+		ret = cros_ec_sensors_restore_range(st);
+		if (ret)
+			dev_warn(st->ec->dev,
+				 "Failed to restore sensor %u range: %d\n",
+				 st->param.info.sensor_num, ret);
+	}
+	if (st->curr_ec_rate > 0 || st->curr_freq > 0) {
+		st->param.cmd = MOTIONSENSE_CMD_EC_RATE;
+		st->param.ec_rate.data = st->curr_ec_rate;
+		ret = cros_ec_motion_send_host_cmd(st, 0);
+		if (ret)
+			dev_warn(st->ec->dev,
+				 "Failed to restore sensor %u EC rate: %d\n",
+				 st->param.info.sensor_num, ret);
+	}
+	if (st->curr_freq > 0) {
+		st->param.cmd = MOTIONSENSE_CMD_SENSOR_ODR;
+		st->param.sensor_odr.data = st->curr_freq;
+		st->param.sensor_odr.roundup = 1;
+		ret = cros_ec_motion_send_host_cmd(st, 0);
+		if (ret)
+			dev_warn(st->ec->dev,
+				 "Failed to restore sensor %u ODR: %d\n",
+				 st->param.info.sensor_num, ret);
+	}
+	mutex_unlock(&st->cmd_lock);
+
+	return NOTIFY_OK;
+}
+
 static void cros_ec_sensors_core_clean(void *arg)
 {
 	struct platform_device *pdev = (struct platform_device *)arg;
@@ -220,6 +275,8 @@ static void cros_ec_sensors_core_clean(void *arg)
 	struct cros_ec_sensors_core_state *st = iio_priv(indio_dev);
 	u8 sensor_num = st->param.info.sensor_num;
 
+	blocking_notifier_chain_unregister(&st->ec->event_notifier,
+					   &st->notifier);
 	cros_ec_sensorhub_unregister_push_data(sensor_hub, sensor_num);
 }
 
@@ -372,6 +429,7 @@ int cros_ec_sensors_core_register(struct device *dev,
 {
 	struct cros_ec_sensor_platform *sensor_platform = dev_get_platdata(dev);
 	struct cros_ec_sensorhub *sensor_hub = dev_get_drvdata(dev->parent);
+	struct cros_ec_sensors_core_state *st = iio_priv(indio_dev);
 	struct platform_device *pdev = to_platform_device(dev);
 	struct cros_ec_dev *ec = sensor_hub->ec;
 	int ret;
@@ -390,6 +448,21 @@ int cros_ec_sensors_core_register(struct device *dev,
 	if (ret)
 		return ret;
 
+	/*
+	 * Run after cros_ec_ready_event() (priority 0) and
+	 * cros_ec_sensorhub_event() (priority -1) so protocol state and
+	 * FIFO interrupts are restored before re-enabling sensors.
+	 */
+	st->notifier.notifier_call = cros_ec_sensors_reset_event;
+	st->notifier.priority = -2;
+	ret = blocking_notifier_chain_register(&st->ec->event_notifier,
+					       &st->notifier);
+	if (ret) {
+		cros_ec_sensorhub_unregister_push_data(sensor_hub,
+						       sensor_platform->sensor_num);
+		return ret;
+	}
+
 	return devm_add_action_or_reset(
 			dev, cros_ec_sensors_core_clean, pdev);
 }
@@ -843,6 +916,8 @@ int cros_ec_sensors_core_write(struct cros_ec_sensors_core_state *st,
 		ret = cros_ec_motion_send_host_cmd(st, 0);
 		if (ret)
 			break;
+		if (frequency >= 0)
+			st->curr_freq = frequency;
 
 		/* Flush the FIFO when a sensor is stopped.
 		 * If the FIFO has just been emptied, pending samples will be
@@ -870,10 +945,7 @@ static int cros_ec_sensors_resume(struct device *dev)
 
 	if (st->range_updated) {
 		mutex_lock(&st->cmd_lock);
-		st->param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
-		st->param.sensor_range.data = st->curr_range;
-		st->param.sensor_range.roundup = 1;
-		ret = cros_ec_motion_send_host_cmd(st, 0);
+		ret = cros_ec_sensors_restore_range(st);
 		mutex_unlock(&st->cmd_lock);
 	}
 	return ret;
diff --git a/include/linux/iio/common/cros_ec_sensors_core.h b/include/linux/iio/common/cros_ec_sensors_core.h
index bb966abcde53..62683c228d3a 100644
--- a/include/linux/iio/common/cros_ec_sensors_core.h
+++ b/include/linux/iio/common/cros_ec_sensors_core.h
@@ -10,6 +10,7 @@
 
 #include <linux/iio/iio.h>
 #include <linux/irqreturn.h>
+#include <linux/notifier.h>
 #include <linux/platform_data/cros_ec_commands.h>
 #include <linux/platform_data/cros_ec_proto.h>
 #include <linux/platform_data/cros_ec_sensorhub.h>
@@ -45,6 +46,12 @@ typedef irqreturn_t (*cros_ec_sensors_capture_t)(int irq, void *p);
  *				updated.
  * @curr_range:			If updated, the current range value.
  *				It will be reapplied at every resume.
+ * @curr_freq:			Current sampling frequency in mHz, reapplied
+ *				after a sensor hub reset.
+ * @curr_ec_rate:		Current report latency in ms, reapplied after
+ *				a sensor hub reset.
+ * @notifier:			Notifier to restore sensor state after a
+ *				sensor hub reset.
  * @calib:			calibration parameters. Note that trigger
  *				captured data will always provide the calibrated
  *				data
@@ -69,6 +76,9 @@ struct cros_ec_sensors_core_state {
 
 	bool range_updated;
 	int curr_range;
+	int curr_freq;
+	int curr_ec_rate;
+	struct notifier_block notifier;
 
 	struct calib_data {
 		s16 offset;
-- 
2.56.1.987.g2ec0ab4260-goog


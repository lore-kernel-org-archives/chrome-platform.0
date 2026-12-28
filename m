Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484831;
	b=UGZUbjn2diPpOBC7L7wM0bg5SonaIjlGR1MXb6UBpZx9/YuYJENu0ckPh7TaADjhvttX
	 fiPSryNq6625HjyUnAWosWSGpTrhfsE+mpp2kipbxWPxyZLfTaHaeJYvLUoNdUjnRBY2T
	 4RUGkCizpo4wcK8CDn/z/9yWf5JIQU0mboTeE/KjcTSVvFcKQcxzXmjbGx4p1CeAVtRIj
	 FqHoqvLI1QyJBNXzrFZuqfzMRwoxAFJua0HR2no2QNZE1gFJJG18Tk3pmPsAbVHSB5L2g
	 1lJ6U1Hc/hma3WkmccShabSLbGzE99F9kwtR0Br+sybl92sqPVCw6Te5corkP5a19CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lEHdUIUHD6gZMeE1cFvO7US1ZTyNawUt6GgHZjPIz+A=;
	b=GSe4aknS/iNmoH1acUTd7uDRHTVTuUpFGOhQVGjn/N9f0xTSgR8r3ap8ugwEIu86YX1S
	 VRCqZ1xLoLLH0XoRWr8V0NE/r6EQ44sCZ3dRNuYWFlMNl0YN+wXhJCx/8Tv3/xtMji1a1
	 PnNJs4XJb7Mg0FWbNd6EiYougyUjD8QGdxnkMYRJDPQ7wyIz/m115UPzrW/Gk/er2Wg2G
	 HWLrlxSGunnaG4N9Pr6FSMcj8wyiK+aPXU8gAWfi5X4sR1/SccptiOeETU1WX7Z/S+qau
	 Z/8R6eLyu6cOOwZneEp+pd2n1NjM1zrnT37Ut6j8kMzfNlh0+n2VorB3aOGIElC7O7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALON3c7g;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B44606A68B
	for <chrome-platform@lists.linux.dev>; Mon, 28 Dec 2026 19:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B44606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALON3c7g
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1d46385cd21so501673c88.0
        for <chrome-platform@lists.linux.dev>; Mon, 28 Dec 2026 11:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798484830; x=1799089630; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lEHdUIUHD6gZMeE1cFvO7US1ZTyNawUt6GgHZjPIz+A=;
        b=ALON3c7g7dXHo9HvQtmq4emUmAQLb7sAJblUMWEpg+PqiHoHPmHk5cqI61vu1FmAOY
         8O5TdqUKoQGPOjvQF7BDIJWNPQcDGwIhAAIFXk33NeBQzWCzr6hUwyu7Kb5h4ccWocUy
         /d29gYBSqi8v7oA4D5eyc18ZI6AsPobbbO0HYfS+3fIV30lD9TrpDK38oAIrqS4czSNg
         lFtI8FjR4wGsn+qklQlS+B68Kz6XeAGB/KtPkVHPwyh/XEjFdo+9MITpFi5XvXKCAIzm
         IWJqg7+YVCPetjIeT2phYQMXKWLH3ZZa/9XcLdk/dTKKECgJufIeTgKzH9wyiXaENcfm
         csYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484830; x=1799089630;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEHdUIUHD6gZMeE1cFvO7US1ZTyNawUt6GgHZjPIz+A=;
        b=RSq4WbkZ3RehkS5U/Rr5vOUYlTsHODkjvSxOWcZNCAgKYNAqYHLbrxyObce3+WA5sK
         VBXmi3SCQ4FhFhkTgEvBqo5npX3p+8/lGdmtwBrllK3K2VszayYI0HdIHxa4SMdhU947
         NoR5kddgo7oc1ab57wDDJm27DjpQfY3SCrEspQRSrH+A9JQgnK67m10gsOWVV7D7OK6O
         MHhPFzA2xMR1rVBV2J163F0OJ16E++qkuIDZd0h2C86fnwUu6IN5Qyh3YMgTJ7a+lx7Z
         Q3UT0dY1lgvxCpfkN+uvKc8hfevKhfLXJUPPemSK0FQ1px26pj/qvLETmWO+JHr1Ygqd
         eDmA==
X-Forwarded-Encrypted: i=1; AL+hErFzGFI3h3PReD9aLn/VCjH+3GUmDpdAB709ivB9WLb9+pwgt7JISm5G1pyC9YFfIeDTY2rzgcre2V/nmsOEZJ0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEeYJxLrK+7+GHA5uU7vPw/hYLWxpZWwcWqZRIKG9y2dCLWJAfX
	XmRcJ73JW0dvZtN7QAiGFUhiEEN59wvTKCTTew0GI1pRpPu5QYW4tOnheCcByhJD2bwAbaPtDbW
	As5o+Ou7wenccww==
X-Received: from dldz10-n2.prod.google.com ([2002:a05:701b:418a:20b0:1b7:83e2:6abf])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:283:10b0:1b6:1e04:6f2 with SMTP id a92af1059eb24-1c9b383220cmr20575248c88.3.1798484830115;
 Mon, 28 Dec 2026 11:07:10 -0800 (PST)
Date: Mon, 28 Dec 2026 11:06:56 -0800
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
Message-ID: <20261228190656.3444885-3-scollyer@google.com>
Subject: [PATCH v2 2/2] iio: cros_ec: Restore sensor configuration on EC_HOST_EVENT_INTERFACE_READY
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
cached range, and register an event_notifier callback at priority -2 via
devm_blocking_notifier_chain_register() in
cros_ec_sensors_core_register() for FIFO-backed sensors to replay the
cached range, EC rate, and ODR back to the sensor hub after
cros_ec_ready_event() (priority 0) and cros_ec_sensorhub_event()
(priority -1) complete.

Signed-off-by: Scott Collyer <scollyer@google.com>
---
 .../cros_ec_sensors/cros_ec_sensors_core.c    | 86 +++++++++++++++++--
 .../linux/iio/common/cros_ec_sensors_core.h   | 10 +++
 2 files changed, 90 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
index b0204f34b702..7d1df568a390 100644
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
@@ -207,6 +210,65 @@ int cros_ec_sensors_push_data(struct iio_dev *indio_dev,
 }
 EXPORT_SYMBOL_GPL(cros_ec_sensors_push_data);
 
+static int cros_ec_sensors_set_range(struct cros_ec_sensors_core_state *st)
+{
+	st->param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
+	st->param.sensor_range.data = st->curr_range;
+	st->param.sensor_range.roundup = 1;
+	return cros_ec_motion_send_host_cmd(st, 0);
+}
+
+/*
+ * Restore cached sensor configuration after an in-place sensor hub reset.
+ * When the sensor hub restarts, its firmware resets sensors to default range,
+ * zero report latency (EC rate), and sampling disabled (ODR = 0), then emits
+ * EC_HOST_EVENT_INTERFACE_READY. Reapply range and EC rate before ODR so the
+ * sensor resumes streaming with the expected settings.
+ */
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
+		ret = cros_ec_sensors_set_range(st);
+		if (ret)
+			dev_warn(st->ec->dev,
+				 "Failed to restore sensor %u range: %d\n",
+				 st->param.info.sensor_num, ret);
+	}
+	if (st->curr_ec_rate > 0) {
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
 	struct device *dev = arg;
@@ -365,6 +427,7 @@ int cros_ec_sensors_core_register(struct device *dev,
 {
 	struct cros_ec_sensor_platform *sensor_platform = dev_get_platdata(dev);
 	struct cros_ec_sensorhub *sensor_hub = dev_get_drvdata(dev->parent);
+	struct cros_ec_sensors_core_state *st = iio_priv(indio_dev);
 	struct cros_ec_dev *ec = sensor_hub->ec;
 	int ret;
 
@@ -382,8 +445,20 @@ int cros_ec_sensors_core_register(struct device *dev,
 	if (ret)
 		return ret;
 
-	return devm_add_action_or_reset(
-			dev, cros_ec_sensors_core_clean, dev);
+	ret = devm_add_action_or_reset(dev, cros_ec_sensors_core_clean, dev);
+	if (ret)
+		return ret;
+
+	/*
+	 * Run after cros_ec_ready_event() (priority 0) and
+	 * cros_ec_sensorhub_event() (priority -1) so protocol state and
+	 * FIFO interrupts are restored before re-enabling sensors.
+	 */
+	st->notifier.notifier_call = cros_ec_sensors_reset_event;
+	st->notifier.priority = -2;
+	return devm_blocking_notifier_chain_register(dev,
+						     &st->ec->event_notifier,
+						     &st->notifier);
 }
 EXPORT_SYMBOL_GPL(cros_ec_sensors_core_register);
 
@@ -835,6 +910,8 @@ int cros_ec_sensors_core_write(struct cros_ec_sensors_core_state *st,
 		ret = cros_ec_motion_send_host_cmd(st, 0);
 		if (ret)
 			break;
+		if (frequency >= 0)
+			st->curr_freq = frequency;
 
 		/* Flush the FIFO when a sensor is stopped.
 		 * If the FIFO has just been emptied, pending samples will be
@@ -862,10 +939,7 @@ static int cros_ec_sensors_resume(struct device *dev)
 
 	if (st->range_updated) {
 		mutex_lock(&st->cmd_lock);
-		st->param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
-		st->param.sensor_range.data = st->curr_range;
-		st->param.sensor_range.roundup = 1;
-		ret = cros_ec_motion_send_host_cmd(st, 0);
+		ret = cros_ec_sensors_set_range(st);
 		mutex_unlock(&st->cmd_lock);
 	}
 	return ret;
diff --git a/include/linux/iio/common/cros_ec_sensors_core.h b/include/linux/iio/common/cros_ec_sensors_core.h
index 25af3bfbef42..97bb6e16e88b 100644
--- a/include/linux/iio/common/cros_ec_sensors_core.h
+++ b/include/linux/iio/common/cros_ec_sensors_core.h
@@ -10,6 +10,7 @@
 
 #include <linux/iio/iio.h>
 #include <linux/irqreturn.h>
+#include <linux/notifier.h>
 #include <linux/platform_data/cros_ec_commands.h>
 #include <linux/platform_data/cros_ec_proto.h>
 #include <linux/platform_data/cros_ec_sensorhub.h>
@@ -39,6 +40,12 @@ typedef irqreturn_t (*cros_ec_sensors_capture_t)(int irq, void *p);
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
@@ -62,6 +69,9 @@ struct cros_ec_sensors_core_state {
 
 	bool range_updated;
 	int curr_range;
+	int curr_freq;
+	int curr_ec_rate;
+	struct notifier_block notifier;
 
 	struct calib_data {
 		s16 offset;
-- 
2.98.0.rc2.307.g244b56dba8-goog


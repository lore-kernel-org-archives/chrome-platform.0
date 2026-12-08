Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730963;
	b=0sPsd/L1rQ6yTUYXmsWiVPzY8Yb51N1bkH0STfZU/+g027babUpw8jvZmREBOKpDhRdE
	 SwAuzFBbMcFI4Er5u3sPf4HbUlxQSizBfElVHPC5mm0oISToOV6J+8XjAJDSXeHv5nqa9
	 Oqtt8cQVHKo09YknABNENOwYuOHwBE5NBrgNqZdbVSYOfjfnSGInpbOBbPbPbUFPI19Uh
	 kQWnOmqUMHM/VyoDNml5S1cFlNSvu0lWUfP78YY9GChSH63fWfFuYCaDVqbANZkJG5XXg
	 qDuX+URvuxx1E0LyzMyVi6yNLQ89wIER7IGojUNf2Vy6PP5oKSzUwuAwsjqLW8sQuhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=swb+OkoKrtT8NRknFgv3pk6KHwqVGdSCLjWKTu9I2eY=;
	b=l9r8M+ksVBbF0sXJcz7qcXYfr8QRg4njtGj1W61gvijmJWgHfoUdjnE6Bd4Sb4Dw3wVQ
	 OfLJoghMQUIFn+OaUiVGht5r8DtOmQxxLc6CIRBtVW7ME5NkSATkuCQ7mfgB/jjM0ciHG
	 uBcGx+kChk52yymBj/Tc9cNHCdN/TKTxDTU88+7RCYSywQ2mhcazdAgfmRzdhoDZxN46u
	 tTNKWvRvXrT5zkA1dv+Ef7Fu6T6PjGRLsL0xSh+BUMCaA+ZXf+mbUWs9djQk+pKoDjagh
	 GPMqYtP4A972TAOrv34S3Ek8OuOwHVRegjuzYwocb2rWOlfxVQKnrG4QUgtH9Zc7QeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iK+SJ2i7;
	arc=none smtp.remote-ip=209.85.208.197
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com [209.85.208.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87E9606A32D
	for <chrome-platform@lists.linux.dev>; Tue,  8 Dec 2026 11:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E87E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iK+SJ2i7
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3b03d2e44ebso2105961fa.2
        for <chrome-platform@lists.linux.dev>; Tue, 08 Dec 2026 03:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796730961; x=1797335761; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swb+OkoKrtT8NRknFgv3pk6KHwqVGdSCLjWKTu9I2eY=;
        b=iK+SJ2i7G7UzUaseJoLVTmC5hbAlpcYbPC+BovaMJV1LYfVH9kAK0r3tcXcndWjYJj
         dAoMZgBfOtbfXmHQDejOZG+oGMq8CmrYfsmZzsFXH3PWpNukfrtKvCm83d/i/X2qZQXQ
         vWUi/j1u1SFkWHG5EUCfc9ynLYtiPtKPLLcSCWWPYMMtmp8zVlSn4cMGEWxdqtQ5kLJb
         eURPHvGUmseaCdmyRvWii4D7NS/6pcOHrcnl7+lkKjrI3qRTMd/5du+mz6W+NNh83bOz
         JD1w5/QICA0NJ8YUW9JDdw0923PywrtV43iU/tiLjuHKDm/lvnD9VAqZWNWNFOQDmj2h
         4VEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730961; x=1797335761;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swb+OkoKrtT8NRknFgv3pk6KHwqVGdSCLjWKTu9I2eY=;
        b=mh/qZJgCoquOjiq9bN6K11jEXMpgtUkI65HZbRm/h2zmYhmbqqcmGI5nJliphYX/T1
         vDveR0wvK/v6Jk6gqNMBBYgsRSazz8/PtYvi5TeuNXPRVaknJWc3BGC7FrjqU1bHx51j
         giPYCaMxs07wcE0eRhC6l3y+ORSaIqf9Su/i76n01X3y2i0vrnLvpFlTRfvtdR7Mr2Q6
         7Yw27M5MA2/53dS/Y/kauNI3UOSepVNTg0n+BIPS1bP64rixgtvpOebeny9M37LWcF0w
         2yqSfy22+QEpn3LNtpadmxhehsqf16VUMDjpQMNM2OJNs95NE7IFsOZLy+pQ52sIFwq6
         zkRA==
X-Forwarded-Encrypted: i=1; AL+hErHZbJyrUr5xtyAOd/uN+tW4dJSAs2e3X3A6PzlrugiMH5Bn2uvn1gBTupQtA922FDWdKMJdHAYBltr2dFq2Oac=@lists.linux.dev
X-Gm-Message-State: AB4q+uHf/GjsPat0449sPi3LBEXnhdr+U2PaOx0QIp70WUjSkKic9aCV
	jU9AmUkh6Cv/vj1sdhy5MUcLM4U2buM6L2dFH8FsgXIdM8x2/viLMUNVCoDGApdAq+zK9S7bwTQ
	6tiuGLyldRQ==
X-Received: from ljbbf34.prod.google.com ([2002:a2e:aa22:0:b0:3af:f8fe:c9ab])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a2e:8a9c:0:b0:3b0:122:d148
 with SMTP id 38308e7fff4ca-3b0040465f9mr29992901fa.2.1796730960860; Tue, 08
 Dec 2026 03:56:00 -0800 (PST)
Date: Tue,  8 Dec 2026 11:55:54 +0000
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208115556.3427527-1-dbalint@google.com>
Subject: [PATCH v4 0/2] Introduce cros_ec power monitoring
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, 
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Daniel Balint <dbalint@google.com>
Content-Type: text/plain; charset="UTF-8"

This series adds the ChromeOS EC On-Device Power Monitoring
(cros_ec_pwrmon) driver to read onboard power-monitoring ADCs, such as
PAC194x, wired through the embedded controller (EC).

Several ChromeOS platforms are equipped with onboard ADCs connected to
the EC via I2C. The driver interfaces with the EC via the existing
EC_CMD_PWRMON host command API and EC_MKBP_EVENT_PWRMON events to manage
ADC accumulation and expose per-rail accumulated energy through IIO
energy channels and a triggered buffer. The driver is only loaded when
EC_FEATURE_PWRMON is advertised by the EC.

This is a borderline case between IIO and hwmon. IIO is used rather than
hwmon [1] because userspace queries all rails (up to 64) together as a
coherent frame -- for example, to compare per-rail drain contributions
across device-state transitions (such as screen on/off triggering a
snapshot) and to correlate fine-grained ODPM frames with other
timestamped system diagnostics for off-device per-process, per-rail
energy attribution, where relative deltas across channels are as
important as absolute values. Since a single EC latch and MKBP delivery
takes non-trivial bus time, latching per sysfs read across 64 files
would introduce significant inter-channel skid and redundant EC work.
While driver-side caching in hwmon could avoid per-read latching, hwmon
has neither an on-demand trigger ABI to force a fresh latch nor a
timestamp ABI to report the actual latch time (or expose whether a read
hit cached data or crossed a mid-sweep cache expiry), making IIO's
explicit trigger, latch timestamp, and single buffer read a cleaner fit.

Reference to detailed v1 discussion:
[1] https://lore.kernel.org/linux-iio/20261120091022.1459658-1-dbalint@google.com/

Changes in v4:
- Switched energy calculation to mul_u64_u64_div_u64().
- Removed redundant st->lock mutex (and <linux/mutex.h>).
- Documented inline that accumulated_energy is intentionally never
  reset.

Changes in v3:
- Used IIO_DECLARE_BUFFER_WITH_TS() for the scan buffer in
  struct cros_ec_pwrmon_state.
- Replaced scoped_guard() with guard() in cros_ec_pwrmon_notify().
- Switched devm_kcalloc() allocations to devm_kzalloc_objs().
- Re-initialized struct ec_params_pwrmon and initialized
  struct iio_chan_spec entries with compound literals in probe().

Changes in v2:
- Dropped v1 patch 1/3 ("platform/chrome: cros_ec: fix alignment of
  ec_params_pwrmon"), already applied to chrome-platform/for-next
  (346739bcdf65).
- Replaced custom multi-value energy_value sysfs attribute and its ABI
  doc with standard buffer-only IIO_ENERGY channels (.read_label, scale)
  and an IIO triggered buffer with IIO_CHAN_SOFT_TIMESTAMP
  (CLOCK_BOOTTIME); selected IIO_BUFFER and IIO_TRIGGERED_BUFFER in
  Kconfig.
- Replaced wait_queue_head_t with struct completion.
- Grouped per-channel state into struct cros_ec_pwrmon_chan, and used
  aligned_u64 scan buffer.
- Switched EC host commands from legacy cros_ec_cmd_xfer_status() to
  cros_ec_cmd(), which manages msg buffers and cleanup automatically.
- Dropped redundant st->ec and st->msg fields, used local params/resp
  variables instead of casts.
- Added an event_size check in the MKBP notifier.
- Fixed signed/unsigned energy integration and channel counting for
  duplicate/out-of-range MKBP events; returned -EINVAL for missing
  channel labels.
- Switched probe error paths to dev_err_probe(), clamped channel count
  with min(), hardcoded indio_dev->name to "cros-ec-pwrmon", switched to
  devm_blocking_notifier_chain_register(), dropped direct
  <linux/mod_devicetable.h> include, and used named initializer with
  "{ }" sentinel in cros_ec_pwrmon_id[].
- Capitalized "Load" in the mfd patch subject.

Daniel Balint (2):
  iio: adc: add cros_ec_pwrmon driver
  mfd: cros_ec: Load cros_ec_pwrmon on supported ECs

 MAINTAINERS                      |   7 +
 drivers/iio/adc/Kconfig          |  13 ++
 drivers/iio/adc/Makefile         |   1 +
 drivers/iio/adc/cros_ec_pwrmon.c | 366 +++++++++++++++++++++++++++++++
 drivers/mfd/cros_ec_dev.c        |   9 +
 5 files changed, 396 insertions(+)
 create mode 100644 drivers/iio/adc/cros_ec_pwrmon.c

Interdiff against v3:
diff --git a/drivers/iio/adc/cros_ec_pwrmon.c b/drivers/iio/adc/cros_ec_pwrmon.c
index a477b1790394..7cf2561d75fd 100644
--- a/drivers/iio/adc/cros_ec_pwrmon.c
+++ b/drivers/iio/adc/cros_ec_pwrmon.c
@@ -17,7 +17,6 @@
 #include <linux/math64.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
-#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_data/cros_ec_commands.h>
 #include <linux/platform_data/cros_ec_proto.h>
@@ -42,8 +41,6 @@ struct cros_ec_pwrmon_chan {
 struct cros_ec_pwrmon_state {
 	struct device *dev;
 	struct cros_ec_dev *ec_dev;
-	/* Serializes EC host commands and energy accumulation state */
-	struct mutex lock;
 	/* Protects MKBP event results and collection state */
 	spinlock_t event_lock;
 	struct notifier_block notifier;
@@ -153,9 +150,10 @@ static int cros_ec_pwrmon_latch(struct iio_dev *indio_dev, s64 *timestamp_ns)
 		if (st->chans[i].latched_power <= 0)
 			continue;
 
+		/* Cumulative energy in microjoules; intentionally never reset */
 		st->chans[i].accumulated_energy +=
-			div_u64((u64)st->chans[i].latched_power * duration_ms,
-				MSEC_PER_SEC);
+			mul_u64_u64_div_u64(st->chans[i].latched_power,
+					    duration_ms, MSEC_PER_SEC);
 	}
 
 	return 0;
@@ -166,19 +164,16 @@ static irqreturn_t cros_ec_pwrmon_trigger_handler(int irq, void *p)
 	struct iio_poll_func *pf = p;
 	struct iio_dev *indio_dev = pf->indio_dev;
 	struct cros_ec_pwrmon_state *st = iio_priv(indio_dev);
+	unsigned int bit, j = 0;
 	s64 timestamp_ns;
 
-	scoped_guard(mutex, &st->lock) {
-		unsigned int bit, j = 0;
+	if (!cros_ec_pwrmon_latch(indio_dev, &timestamp_ns)) {
+		iio_for_each_active_channel(indio_dev, bit)
+			st->scan[j++] = st->chans[bit].accumulated_energy;
 
-		if (!cros_ec_pwrmon_latch(indio_dev, &timestamp_ns)) {
-			iio_for_each_active_channel(indio_dev, bit)
-				st->scan[j++] = st->chans[bit].accumulated_energy;
-
-			iio_push_to_buffers_with_ts(indio_dev, st->scan,
-						    sizeof(st->scan),
-						    timestamp_ns);
-		}
+		iio_push_to_buffers_with_ts(indio_dev, st->scan,
+					    sizeof(st->scan),
+					    timestamp_ns);
 	}
 
 	iio_trigger_notify_done(indio_dev->trig);
@@ -228,8 +223,6 @@ static void cros_ec_pwrmon_stop(void *data)
 	};
 	int ret;
 
-	guard(mutex)(&st->lock);
-
 	ret = cros_ec_cmd(cros_ec, 0, EC_CMD_PWRMON + ec_dev->cmd_offset,
 			  &params, sizeof(params), NULL, 0);
 	if (ret < 0)
@@ -259,10 +252,6 @@ static int cros_ec_pwrmon_probe(struct platform_device *pdev)
 	spin_lock_init(&st->event_lock);
 	init_completion(&st->comp);
 
-	ret = devm_mutex_init(dev, &st->lock);
-	if (ret)
-		return ret;
-
 	/* Start power accumulators */
 	params = (struct ec_params_pwrmon) {
 		.cmd = EC_PWRMON_START,

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.56.1.987.g2ec0ab4260-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578569;
	b=zJoLy04gnCWT+i/H/GNmYyrrZKAczywkSQ8T3Ny2QNXl9RhqOllxEZMEGvG8T4ls6pQH
	 txGQCAzVG826DjOuwH2/6Wuptg/hGosOQybHaEXstSbi9hUGDSwZ6S9SRSbIljZsH6JaX
	 ebPwDtKBDSk0X+zlQ/zy2SvRXkn9gAa8075t4D5sAERuBCtC+CWyXt48s7QPOKwj0Clvj
	 gvDVXJHnGXtE6PIrhxLaX4i6/u9ALclTFMBcwAakF0/AidYBlWUhtLD22y7AtmFXx2ENo
	 YMMddc5UZ9FJDeGwuhaZCQAhhLgYeOahIClsyN3mv94j1A0ADTvHGwFUXww+BJcIQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/4cwqt5fMWMkF8DDVhg6kDlmz5VF9KhleL9DNSc5O6o=;
	b=JsAhutwCqtlPG+h4jCN/Ec0+ersnFw6h4fNK5dLHfMiKN5nc7G+3OXOHVY7B4mYXpFxF
	 RzGhtEyMrBhyXguVxvXgl9anlZJAPdUEUg5VxmmJ+vH8Hf6ZfBPzEsjPwSKSvThr8aGzM
	 GeW+y9UMEARPnaRPhXJewUibO0CYA4qGrywrxnyPIq0LpDlkHtD3m9DlYocJ4XEHSdia2
	 tJkNodDoIDyUvUN+JUxfWqxBcHvbHdyqxecbvWPuCC3uXhwnJJNqQmsZCzVpk8zWY3zyp
	 6BGi57kQqmiZgVooGQatC2G6xmZR+uxOkDg+y4+p1NwrEUZG6gVSjGtRRcQZB1wNIhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TNXEESIE;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942D9606A335
	for <chrome-platform@lists.linux.dev>; Tue, 29 Dec 2026 21:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942D9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TNXEESIE
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9399018eec.0
        for <chrome-platform@lists.linux.dev>; Tue, 29 Dec 2026 13:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798578568; x=1799183368; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/4cwqt5fMWMkF8DDVhg6kDlmz5VF9KhleL9DNSc5O6o=;
        b=TNXEESIEf8QXQfdeN/6REwHwCEFbOXBPOKg8SOvCFeLMKgpsGbXZ+Lw/yMce0HR+It
         xnEyv1IbS+I6sQgF/CVZWVP687kamrQwPDAo/w4CQzZRpX0GupRT8rpJgrCwopELiOCD
         mez7NZwo9gyk/Ip2kmZtLccvVCi8ZjJAlyVj7z+N4BNsaDcqF1Cm/9dhgHd4MgWqraqJ
         3cEni9/uEWqNYk6CX3I1csmpi0lzFJNOHgvy8rn5o/Hy7+tIE9goeDIp56d+eKq/feqz
         CoV8HcA2Y/1sapUT7zuE9pl+qWxR1FWMo7nqGse5H500wAjLKAixxTjUoC0DlEIqkxMj
         l+nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578568; x=1799183368;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4cwqt5fMWMkF8DDVhg6kDlmz5VF9KhleL9DNSc5O6o=;
        b=jfdp4ZcDY7imXAMvNFBHRUyhl4llywsiUMO0sVWdlYmOvRpSQU0uswXmFV9aCdtlRM
         Hs69EP9bEkMAa3bQ3QIW9bqKEmOT8ilteRY25QsuLMTotr+Glodrq30/siu8yroV4OTB
         2I1+3ECeI8lbIFGIikYswTSdqnLYIJTD2OHynMjK8metHvRdMUiOQGd0Cvs+44diqVHY
         Z9yovEoPqCjlMArW5fgLErXyFNXMliGfoJNYcjjEJ2+p0113QWvbofliVDdukoEUHU8v
         EqgzkK5TTwwhzUMGLlEa8Vi5eDRwWFVpphnsKw+hCBOS1Rc00LxeGgRT67RKYi8pa5bJ
         KQyw==
X-Forwarded-Encrypted: i=1; AL+hErH10/10mFBOYIUgV+rnVcdYkdOmQNwf4I11N9mceygjTBIK8+W47L4GZ/ilbKlveiWfdw8HMOMrdK9wD6WD+ds=@lists.linux.dev
X-Gm-Message-State: AB4q+uHn51V8TFKUn5HZlXFHENHya4ALbhKAn1TwEhERVHDs+xfm/drY
	P10GjX52My7shION5a+IVBTlZciqyH0h9bNp4V73Qs6OWMjxHqYWFdnJyR6TgDVTNIjHU35XyHf
	Ks8KvtOJs2lo9VA==
X-Received: from dlgp25-n2.prod.google.com ([2002:a05:7022:b159:20b0:1ba:a4:a0bb])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:69c1:b0:38d:233d:423b with SMTP id 5a478bee46e88-38d233d474amr17596401eec.7.1798578567323;
 Tue, 29 Dec 2026 13:09:27 -0800 (PST)
Date: Tue, 29 Dec 2026 13:09:21 -0800
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229210923.3313101-1-scollyer@google.com>
Subject: [PATCH v3 0/2] cros_ec: Recover sensor streaming after sensor hub reset
From: Scott Collyer <scollyer@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, David Lechner <dlechner@baylibre.com>, 
	"=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	Gwendal Grignou <gwendal@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Scott Collyer <scollyer@google.com>
Content-Type: text/plain; charset="UTF-8"

Unlike a main ChromeOS EC (which controls platform power rails and cannot
reset without bringing down the AP), an integrated sensor hub running
ChromeOS EC firmware (such as an Intel ISH or similar auxiliary sensor
coprocessor) can reset in-place while the host AP stays running.

In-place resets occur both on firmware-initiated panics/watchdog resets
and on host-driven resets triggered by the kernel (for example, ISHTP
error recovery or D3 resume via cros_ec_ishtp_reset()). Rebooting the AP
on sensor hub crashes is disruptive and does not address host-initiated
resets, so the sensor stack needs to recover cleanly from any in-place
sensor hub reset while keeping the AP running.

When the sensor hub restarts, its firmware comes up with the motion-sense
FIFO interrupt disabled, its sensor timestamp counter reset to zero, and
all sensors reinitialized to their default state (ODR = 0). After
rebooting, the firmware signals EC_HOST_EVENT_INTERFACE_READY.

Without handling EC_HOST_EVENT_INTERFACE_READY in the sensor hub and IIO
drivers, stale timestamp overflow/filter/batch state persists across the
reset and active sensor streams stall until userspace closes and
reconfigures them.

This two-patch series handles EC_HOST_EVENT_INTERFACE_READY so active
sensor streams recover automatically after an in-place reset, using
notifier priorities to enforce deterministic recovery order regardless
of driver probe order (cros_ec_ready_event() at priority 0, sensorhub
at -1, individual sensors at -2):

  1. platform/chrome: sensorhub: Reset FIFO timestamp overflow, median
     filter, batch spreading, and future-timestamp state under cmd_lock,
     re-enable FIFO interrupts when active, and register the sensorhub
     notifier at priority -1.
  2. iio: cros_ec: Cache active sensor sampling frequency (ODR), report
     latency (EC rate), and explicit calibration updates (offset/scale),
     wait for sensor readiness on reset, and replay range, calibration,
     EC rate, and ODR at priority -2 for FIFO-backed sensors.

Changes in v3 (addressing Sashiko feedback noted by Jonathan Cameron):
- Rebased onto linux-next (next-20261229).
- Patch 1 (platform/chrome: sensorhub):
  - Handle state->history_len == 0 and large elapsed gaps before
    computing dy * M_PRECISION in cros_ec_sensor_ring_ts_filter_update()
    to prevent signed 64-bit overflow after >18.3 minutes of AP uptime
    and avoid leaving y_offset at 0 if the first post-reset IRQ has
    timestamp 0.
  - Preserve batch_state[].newest_sensor_event across reset so AP
    timestamp monotonicity is maintained, clearing only penul_ts,
    penul_len, last_ts, and last_len.
  - Hold sensorhub->cmd_lock across FIFO info copy, batch spreading, and
    CROS_EC_SENSOR_LAST_TS updates in cros_ec_sensorhub_ring_handler(),
    and keep reset + FIFO re-enable under a single lock acquisition via
    cros_ec_sensorhub_ring_fifo_enable_locked().
  - Track desired FIFO interrupt state via sensorhub->fifo_enabled so a
    reset arriving while suspended does not re-enable FIFO interrupts
    during sleep.
  - Unregister sensorhub->notifier before disabling the FIFO in
    cros_ec_sensorhub_ring_remove() (and unwind on ring_add() enable
    failure) so an in-flight reset cannot leave FIFO interrupts enabled.
- Patch 2 (iio: cros_ec):
  - Poll MOTIONSENSE_CMD_INFO retrying -EBUSY (matching
    cros_ec_sensorhub_register()) before replaying configuration in case
    physical sensors are still initializing when
    EC_HOST_EVENT_INTERFACE_READY arrives, and retry -EBUSY on restore
    commands.
  - Skip restoring ODR if restoring an updated range fails so userspace
    does not receive mis-scaled samples.
  - Track explicit calibration writes and online calibrations
    (calib_offset_updated / calib_scale_updated) in cros_ec_sensors,
    cros_ec_light_prox, and cros_ec_sensors_core and replay
    MOTIONSENSE_CMD_SENSOR_OFFSET and MOTIONSENSE_CMD_SENSOR_SCALE
    before ODR.
  - Register push_data and the reset notifier before
    devm_iio_device_register() to close the probe-time window where
    early userspace configuration could miss a reset.

Note on cros_ec_activity:
Sashiko also noted that cros_ec_activity registers via
cros_ec_sensors_core_register() but enables detectors via
MOTIONSENSE_CMD_SET_ACTIVITY rather than ODR (with single-shot
auto-disable semantics for MOTIONSENSE_ACTIVITY_SIG_MOTION). Because the
test platform does not enable activity detectors, restoring
cros_ec_activity state is intentionally left for a separate follow-up
patch where it can be verified on hardware; cros_ec_sensors_reset_event()
is a no-op for cros_ec_activity since none of its cached fields are set.

Changes in v2:
- Rebased onto linux-next (next-20261221).
- Dropped overflow_a reset, dropped forward references to Patch 2 from
  Patch 1, added explanatory code comments, renamed
  cros_ec_sensors_restore_range() to cros_ec_sensors_set_range(),
  simplified the EC rate restore check, and switched to
  devm_blocking_notifier_chain_register().

v2: https://lore.kernel.org/r/20261228190656.3444885-1-scollyer@google.com
v2 Sashiko review: https://sashiko.dev/#/patchset/20261228190656.3444885-1-scollyer@google.com
v1: https://lore.kernel.org/r/20261207232146.3649746-1-scollyer@google.com

Testing:
v3 was backported to a 6.18 kernel and verified on an Intel Panther Lake
platform running Zephyr CrOS EC ISH firmware at ~21 days AP uptime
(>1.81e6 s, exercising the >18.3-minute timestamp filter overflow path):
- Configured cros-ec-accel with non-default range (+/-8g and +/-16g),
  calibration offsets (calibbias), 20 ms report latency (hwfifo_timeout),
  and 50 Hz ODR, then injected 5 consecutive ISH panics (assert, divzero,
  udivzero, oops, stack overflow) while continuously reading from a
  single unbroken /dev/iio:device fd.
- Active streaming resumed automatically at ~50 Hz after all 5 resets
  (~1.65 s recovery gap per reset) with all 1,302 captured samples
  strictly monotonic (0 backwards jumps, 0 duplicates, 0 out-of-range
  timestamps) and cros_ec_sensorhub_filter cleanly re-seeding at len=1
  (dx=0, dy=0, median_m=0) on the first post-reset FIFO event.
- Sysfs readback (queried from the ISH) confirmed exact persistence of
  range, calibbias, hwfifo_timeout, and sampling_frequency after every
  reset, and verified that rejected calibscale writes (-EOPNOTSUPP on
  sensors without set_scale) are not cached or spuriously replayed.
- Verified clean module unload/reload (rmmod/insmod) of the sensorhub
  and IIO sensor modules with zero kernel warnings.
- Upstream v3 patches on linux-next (next-20261229) were also verified
  clean with checkpatch.pl --strict and kernel-doc, and compile-tested
  with W=1 across arm64 (Clang LLVM=1) and i386 (GCC) under both
  CONFIG_PM=y and CONFIG_PM=n (including bisectability on Patch 1 alone).

Tooling disclosure:
Patch preparation, code review checks, and commit message drafting were
assisted by Gemini. All changes were reviewed by the author.

Scott Collyer (2):
  platform/chrome: sensorhub: Reset FIFO state on
    EC_HOST_EVENT_INTERFACE_READY
  iio: cros_ec: Restore sensor configuration on
    EC_HOST_EVENT_INTERFACE_READY

 .../common/cros_ec_sensors/cros_ec_sensors.c  |  15 +-
 .../cros_ec_sensors/cros_ec_sensors_core.c    | 189 ++++++++++++++++--
 drivers/iio/light/cros_ec_light_prox.c        |   8 +-
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 166 +++++++++++----
 .../linux/iio/common/cros_ec_sensors_core.h   |  16 ++
 .../linux/platform_data/cros_ec_sensorhub.h   |   3 +
 6 files changed, 333 insertions(+), 64 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0.rc2.307.g244b56dba8-goog


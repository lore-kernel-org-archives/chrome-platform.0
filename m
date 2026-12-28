Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484824;
	b=H9vx0dje4adCPvOQkfC66J0q7vk4sjKjn0QHuQ00kSa9Q8zpIHbPHrZ2CmOai4WkBh9d
	 eNu/24EDjJHHSbr47DSpRvMDi3/JRM21/y838FrpwwjBdQg605U5bJe7V/sSy4R7XoABQ
	 YSyfYt/qWTCFGz5m4aiqMYUbPSxLFNUo1i8mziJUF4UJJMeBmD700se3Uz26kmLrhp+qa
	 6G3XwX9XLAxowamIeYE/E244uDKdtPNsVClC7W1onpVdFNe1eYkk2KLxnybOYrdHpwRA8
	 kmOeRACZumwdgJMVKmKaKOJr26qvMpMOD1n/oOtaIDuu4gEJYDOzDIXlNTJl9O+NOeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=w26pP0aXt+LFBSHEL0bz8pWYRYErZgiz3hw3Ri14K+Q=;
	b=k4cPz3jG1coRYigjSo+HTkVxG892Yo6mVQvuerBwr29hGggK7o3njODH6ShmAZaCBsXx
	 Y2mBUd7pjXZ+Iveitf5Zx16EO2YFS1b2VidM2EJSApbok0ln6yHq4Ysrmg/k0HIb2A4BA
	 Yq6iAYtFKF9WukPXOpShSMbSHvlcYZUs9Iv8iF4XtOPHgwWl9X10ipSNxyzui7QLjL6dx
	 gRf2CXCzlQA5FxNj9JZc5r8+b2+HxNhOrN9a5ptA0ed2Yf4sDHofK5CRZ0eGo2Jn+YRNK
	 yCKyYiwNOo+9gb9jlgm2UimXUqabqvnVLhkis/QYAez8MzgO7RG0zCYnlsYaF/vciJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C9E1rAFv;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B43606A6A4
	for <chrome-platform@lists.linux.dev>; Mon, 28 Dec 2026 19:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B43606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C9E1rAFv
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38acecf9349so9033eec.0
        for <chrome-platform@lists.linux.dev>; Mon, 28 Dec 2026 11:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798484823; x=1799089623; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w26pP0aXt+LFBSHEL0bz8pWYRYErZgiz3hw3Ri14K+Q=;
        b=C9E1rAFvAGOVz04QVkou59lM+iBY8LfWRrVBJZd28WyYbSm5ljllkP40YZ2nLyj24D
         telaUy3KMZDMY3llfyqj9Q+egtDMl0JGRXp8qdGSh53zMmMA2FSvHQBfmsQq3xij5kAb
         dHG95aWLXqhQa393KvCIwTJrNXk7CensHG7m0qkmmmDGjv15w+nnkvbPHxBV9t2qHKcr
         UVcMSIPAG6vszdCuGsG6yArP3AKkz4u0iOfNXVmxVeVHl6lr4K4JRjwYJQQtqct06foH
         sywIS3/B9KEaBfsooo/JJ727Q0VdTnPw0/pq6okY50xXGQNtvmAuPC+ETn5IFyEOiaxS
         XI8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484823; x=1799089623;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w26pP0aXt+LFBSHEL0bz8pWYRYErZgiz3hw3Ri14K+Q=;
        b=tTeIXdvJ0kJyfENj9AfvPQzg5nsQmylic5nAzEXQiuMWI+Q3avpgwXCeSpbiLOm8E+
         Ybffjjwe7c3/Ecq/aV89R/QAXWnUP8BjMk69GtFEWnYPlkxAFA9MX2/7u/nr9GjhqXn/
         cmlwsP8IEUH/qnxmF8MHMnIImD4KVsQI/l1wgryh+54X7yLkeZ1Kre6shGs3DNBWTKSd
         ElKJTxEDgCh9Xf2Hv82wyXrej4lGARc38mI2njHhMsiGqhVJREsjHbNV7arQEALA+iaJ
         ilPVp5vcSArIsqdajMBBuUaFiBqifPwylQHU3OfJ6AaUQW8G9sfQvPTbrdtfNrl+1JQ1
         sGxg==
X-Forwarded-Encrypted: i=1; AL+hErGXk+Rc233H6ah3+DOMBGw0jpk5A0jx5uxb0pPbl+ZhmXse5YlyhzEXqce+9B8T/rUwqzKByCCUQYTrcMULOhI=@lists.linux.dev
X-Gm-Message-State: AB4q+uElBzaOFYr0cn4b8FmS99Pz9UcXUhWuxOAMqo18rBmUP49E2dqm
	YX89SEi0fhOjncr57Q9QjiM/nS2lDfV407gvojEM3NZT9WSzQzA6Hw9qw3UZ1Yg4lDHEQu9lR4l
	UI35ANNt+ggRdUA==
X-Received: from dycpw5.prod.google.com ([2002:a05:7300:de45:b0:351:1933:2028])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:1695:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38b181e7623mr32790135eec.1.1798484823115;
 Mon, 28 Dec 2026 11:07:03 -0800 (PST)
Date: Mon, 28 Dec 2026 11:06:54 -0800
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
Message-ID: <20261228190656.3444885-1-scollyer@google.com>
Subject: [PATCH v2 0/2] cros_ec: Recover sensor streaming after sensor hub reset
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
     filter, batch, and future-timestamp state, re-enable the FIFO
     interrupt, and register the sensorhub notifier at priority -1.
  2. iio: cros_ec: Cache active sensor sampling frequency (ODR) and
     report latency (EC rate), and replay range, EC rate, and ODR back
     to the sensor hub at priority -2 for FIFO-backed sensors.

Changes in v2:
- Rebased onto linux-next (next-20261221).
- Patch 1 (platform/chrome: sensorhub):
  - Dropped overflow_a reset following commit 5d4991976df2
    ("platform/chrome: cros_ec_sensorhub: Unwrap sample TS relative to
    FIFO TS").
  - Dropped forward references to IIO sensor drivers and priority -2
    from the commit message and cros_ec_sensorhub_ring_add() comment.
  - Added a code comment for the EC_HOST_EVENT_INTERFACE_READY check in
    cros_ec_sensorhub_event().
- Patch 2 (iio: cros_ec):
  - Renamed cros_ec_sensors_restore_range() to
    cros_ec_sensors_set_range().
  - Added code comments in cros_ec_sensors_reset_event() explaining the
    reset state and configuration restore sequence.
  - Simplified the EC rate restore condition from
    (st->curr_ec_rate > 0 || st->curr_freq > 0) to
    (st->curr_ec_rate > 0).
  - Switched to devm_blocking_notifier_chain_register(), leaving
    cros_ec_sensors_core_clean() untouched after commit 550e9a0b767a
    ("iio: cros_ec: Use platform sensor_num to unregister FIFO
    callback").

v1: https://lore.kernel.org/r/20261207232146.3649746-1-scollyer@google.com

Note on cros_ec_pwrmon:
In response to the v1 review question, cros_ec_pwrmon currently targets
the main EC (which cannot reset independently of the AP) and starts PAC
accumulation once at probe via EC_PWRMON_START. If it were ever hosted on
an auxiliary coprocessor capable of in-place resets, it would need a
similar EC_HOST_EVENT_INTERFACE_READY handler to re-issue EC_PWRMON_START
and reset last_time_ms; that is separate from the motion-sense stack and
left out of this series.

Testing:
v1 was verified on an Intel Panther Lake platform running Zephyr CrOS EC
ISH firmware by streaming cros-ec-accel at 50 Hz (20 ms report latency)
and injecting 5 consecutive ISH panics (divzero, udivzero, oops, assert,
stack overflow); active accelerometer streaming resumed automatically at
50 Hz after all 5 resets without reopening the sensor. v2 was rebased
onto linux-next and compile-tested with W=1 across arm64 (Clang LLVM=1)
and i386 (GCC) under both CONFIG_PM=y and CONFIG_PM=n.

Tooling disclosure:
Patch preparation, code review checks, and commit message drafting were
assisted by Gemini. All changes were reviewed by the author.

Scott Collyer (2):
  platform/chrome: sensorhub: Reset FIFO state on
    EC_HOST_EVENT_INTERFACE_READY
  iio: cros_ec: Restore sensor configuration on
    EC_HOST_EVENT_INTERFACE_READY

 .../cros_ec_sensors/cros_ec_sensors_core.c    | 86 +++++++++++++++++--
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 36 +++++++-
 .../linux/iio/common/cros_ec_sensors_core.h   | 10 +++
 3 files changed, 125 insertions(+), 7 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0.rc2.307.g244b56dba8-goog


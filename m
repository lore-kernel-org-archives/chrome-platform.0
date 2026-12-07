Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685733;
	b=iWdUrUpsWbRynnXveJI4dNB8H3EOGlsVGWefeLfifRX9sBtQpuhFGI1kI0WQCuhT7XuK
	 ++Heg1MGdY0EeMtDejwY7zFAqkgrrOwf9X+e6gR+3i4A88g1/SQVuEHzihZWlIp4QyZmD
	 haguyPbXqwgoyon+lGlPpE/wgPpsJJqHAECA7b0xedbCNqxuY3V51MCyiawqrD7meqhq3
	 B8E+/+RIsGRFew09MbhqTB9VqAqdbZvpNVkJ80cntAruB6STGb13Ang0U0gsHmjabtFnf
	 HPSr6c8w3YB/GZCtvJxGeSPmmlZBiwO7Re4jelw6NTXQF/MYsOGciGNXBfXgOkVUogA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MORTkUV/4znmqWU2USTS1y91VhkqPhrDmh8RoRGGSEg=;
	b=XD+MUhQWcdQXktTX8PuFYdWn1EbQ7MTOMFkr5azWg7TyY/ilfZfyVm3pUpJ71Wd+8rXx
	 gzGmKMjI0Oet/YWieRKsA4mEhQKrW3cohCsgro97lpFYxraL86yrqECnUJSXNYsZteVmz
	 6K+18mSGffsZHfuJx4pyxLB4gRZhP6mzhmBeHDgY5H2InEVKrPOXuAR6dG4+jMM03f9aO
	 Gl3wG6MZjYMm5cMZPTUaCjHk6tIPOoFZWcb1J/wv+QvPHZwlgr4/mAKA+9LnVYkPzD8up
	 2kCLqjeXz+Uu64lewW6XRKv/1xR00mNP45TwgaEQo0jIzL3XdXbWLv+DaLTMisg8vDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tw0sgrOY;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AD2606A32F
	for <chrome-platform@lists.linux.dev>; Mon,  7 Dec 2026 23:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6AD2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tw0sgrOY
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so11013881c88.1
        for <chrome-platform@lists.linux.dev>; Mon, 07 Dec 2026 15:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796685732; x=1797290532; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MORTkUV/4znmqWU2USTS1y91VhkqPhrDmh8RoRGGSEg=;
        b=Tw0sgrOY1bEjW/Yzfc0mYGLYBUcbs2wzSC3MTMTETY5h+z4E+QmwRVaJNXlxcJzVR2
         Nw8oAjg0bZ5nvxeEIhLashy0Z9Gn33ZAbhrQgrYbe0566C7n4ZqFYw83sEieCGEePnDm
         lk17xsETsJA64XvrOUjeArnwkHa+vAJdHBNsz0Q2cai28RVNuY0oIxIc/qEBbwCnm+Y+
         uRni5v6YsRgfpKYq+Y2pzhP8HajIcQ8JWNr742mXu8ROJAmRvGvUj/1NtDROnOmuHxft
         qkwOPbA/wwyOpABdHBMMuPXHHUUHsmlLY1zTx5nzwPXCUV2arYOGUcGn9TO7V9fwSmsK
         ayZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685732; x=1797290532;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MORTkUV/4znmqWU2USTS1y91VhkqPhrDmh8RoRGGSEg=;
        b=07VlcK3kyo1tkZDTHF33YH8KrbGSB7QKt+yMJfgHwCXm3osvUkT83So/Oz41NHlwhs
         hS0rIS+34ggSRm+hg4kMwFzKVb1B06AAnStJdFIfaBrqMyO0bjSNfeXPvPV2+iVD78iD
         I29ouR82K9eCd5RMokWK0gF+rNnQiKF0lAEfhXyIQpEN4WObGBWaZcCDNKDLQZkjoJ+a
         zCTotJ9cm8/PkFdP3elibnsy6Btbw6vifOmZC0DQZRTzDbkgaSs9a6GNQFK/rid+Y+wS
         XVKZgiZ11E3F23Vr9GMfccewjYAGArUna+OIwMbM7nuxZ4zKaI7rlXZDPnuJxuDhWbRj
         ph7w==
X-Forwarded-Encrypted: i=1; AL+hErEplt+iCQYv0NpyRg+Iu6VTOfILJPdcMBhXJYh5WaFxu510JrDOFSy06bD73KJhrfbi0hFCCuENzEVvoF+GqHw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Fys6YVrnWd675+RzNZnc+1TPo2vZwRkb2as/w39ECyZ7Rog4C
	fXiTEeWNL1MPcYcfqMTEkpDhjee9zKFlMDybvPX/klu8gEpjCE7OugNMu4hfp+rLwMYOrl7he0V
	6yYWm3qmcnIqJ6w==
X-Received: from dlbrx21.prod.google.com ([2002:a05:7022:1715:b0:1ab:a092:67c3])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:451b:20b0:1ae:e0f5:2cdd with SMTP id a92af1059eb24-1b5d70fbfaamr12118398c88.28.1796685731538;
 Mon, 07 Dec 2026 15:22:11 -0800 (PST)
Date: Mon,  7 Dec 2026 15:21:44 -0800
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
Message-ID: <20261207232146.3649746-1-scollyer@google.com>
Subject: [PATCH 0/2] cros_ec: Recover sensor streaming after sensor hub reset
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

Testing:
Verified on an Intel Panther Lake platform running Zephyr CrOS EC ISH
firmware by streaming cros-ec-accel at 50 Hz (20 ms report latency) and
injecting 5 consecutive ISH panics (divzero, udivzero, oops, assert,
stack overflow). Active accelerometer streaming resumed automatically at
50 Hz after all 5 resets without reopening the sensor. Also compile-tested
with W=1 under both CONFIG_PM=y and CONFIG_PM=n.

Tooling disclosure:
Patch preparation, code review checks, and commit message drafting were
assisted by Gemini. All changes were reviewed and tested on hardware by
the author.

Scott Collyer (2):
  platform/chrome: sensorhub: Reset FIFO state on
    EC_HOST_EVENT_INTERFACE_READY
  iio: cros_ec: Restore sensor configuration on
    EC_HOST_EVENT_INTERFACE_READY

 .../cros_ec_sensors/cros_ec_sensors_core.c    | 80 ++++++++++++++++++-
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 35 +++++++-
 .../linux/iio/common/cros_ec_sensors_core.h   | 10 +++
 3 files changed, 120 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.987.g2ec0ab4260-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354456;
	b=es90BtyjBIpT3P/eZtC8bIxtogJK6HluPIMdrSvpxH7sBxWXcZ6vR9pj5+vyWee+6ZLG
	 WJ6Otul9/kZLD3s/ed7Qbmcu4mtRzjs9w+p/z2s2G6z+GcSrnk1T+9ydLSHZkN6J8Gv9C
	 rSYpR7EUHkvFjQelrZ3LfCnAX7hIVzewb2b1mloTaltk6b9RcR6boJhVekETtlAXfMh9r
	 yoTaSkaQUBZxbGK59dhvI632XmQKymaY0PIJA0eEfb4FTBIwVMN5CsivW4MVTr8vr7oi4
	 PJ2LM0kRJjnIaaGBsNehKacuL1s29jydoNmjAZyzVaaRd8C8cwxGj4oGPWloXXXQXkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wUn6+g625OpQ1g4jXlmJZqIrn9g1HXHrjfhiMXWW+Q4=;
	b=XeHXxqkGqngri1Bc+cn0rE7KdZBJIGPZkctqZ9nkjIEIDp5uFOBIyU0UNB6+mxTSkfEx
	 uDWMtQzcNmABk5ROkZ1YL1Gm3RFBjyfiUuC0iJkGvVrFXKKPxDYW6R7cJ/AmT7HFjLyfJ
	 Fvx85iSZfYA6tETHxq2LZAuC0c5WIpK3HZgGOTvXErGKlv3i5YjuVDHWTr0BSGwRvSbw4
	 iFqAHJtaVSvU3kUXdmaD5oKjfvQKJFSmZq/Muu040eH22IvF6K6mD1TzG0uUFW4e3RzTh
	 LrVr+GsCMwkTb/+lqNRvff8mIsUkrjKBtJ3M0ymxWywwNYGUq1YSqZIwJo91aPSXFgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=myHgbdi+;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DDF606A31F
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 17:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=myHgbdi+
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-863a494dddaso1829140a34.1
        for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 09:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797354455; x=1797959255; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUn6+g625OpQ1g4jXlmJZqIrn9g1HXHrjfhiMXWW+Q4=;
        b=myHgbdi+zkIu3XyiC4sPO6UalJ6mKBcXlefVCvphZPuyY5xTq1+rugv91j36TTluNo
         zI4AYHJywcuno07DRO6adyFg4uKFhxJjVTe4CNYBDKtU6hvTMvoq8nbu5ncwWIKuTtyh
         n4iFhLAxYywQbJK0N4zIybpgdT6nDAVFgE7XnfUohTYmdnB62SzJ9ZSBjRX6bIN4Peco
         uskQ9796qdvPvViQ/4XxWj7Z5aE8zxxXgUZ53Dllg1YoY94rl6mtn8vHMfQ9h1p/ihpR
         qDowwdE+skh/4FmUFwDm5HmTESnus3TuunkanTJ2P9gUK26MB7DP4VsvRHfkwMNcmuq1
         BB6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354455; x=1797959255;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wUn6+g625OpQ1g4jXlmJZqIrn9g1HXHrjfhiMXWW+Q4=;
        b=hrn9eZmEwCw8giDK4yV7cxKCQEfblOPuquTH8DjKVWEOfDxiId692RuAAgyZrn1Vod
         5s1/K7TdaQJmcvUIIRwo8ceEVz1tSCNEkLJQdMPevguH+y0aPpFfZP/0k7mzxw+CggT7
         yFsrNsKiIBKhWt++4uWAx3lMoytbSt6113z4laNZ+4WvbxU0FlwCFzD6M5hcIBUizpyt
         RvSYCzYckIGCBM2ygdLYyskLW1Mc//+lvmDfoyvQEaswHWAMPbXT+Rizb8zaDhraypMC
         1+jiy9ImB6r6tEOhKPaY1DBVHrst4ZS5qz5imxy6LNeS+DwPdvpVvhSyZPHw0dSZC20o
         rUzQ==
X-Forwarded-Encrypted: i=1; AL+hErEfrXjmREuBeHVd06d+8OEB+9rKUeUZ8WreJ1+DW8nrOOeXa53XIA1FxMZe2LQwskg/xjOaDQsLFDam7HCrTu8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH+a4CHM8QhwiSDsPO/tNtOiI5yVYt47Xi1hmxpJqj1ylnaMA9p
	g64mXeiezCMRKxNQKLtscbXhbUAjo2T8sDJXAOJwKTDBh9cynGPUlxxXXjjHiFeIzCavDZPulFR
	hCRNdqWMz9dXv8yYjYLKvTA==
X-Received: from ioid3.prod.google.com ([2002:a05:6602:1843:b0:9c7:5697:9ad7])
 (user=asemjonovs job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1f13:b0:6dd:c600:ec2e with SMTP id 006d021491bc7-71dbada022emr2194507eaf.19.1797354455216;
 Tue, 15 Dec 2026 09:07:35 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:28 -0700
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
Message-ID: <20261215170731.1515649-1-asemjonovs@google.com>
Subject: [PATCH 0/3] ACPI: EC / cros_ec_lpc: Drain EC work on S0ix resume
From: Al Semjonovs <asemjonovs@google.com>
To: rafael@kernel.org, lenb@kernel.org, bleung@chromium.org, 
	tzungbi@kernel.org
Cc: groeck@chromium.org, linux-acpi@vger.kernel.org, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Al Semjonovs <asemjonovs@google.com>
Content-Type: text/plain; charset="UTF-8"

On x86 ChromeOS platforms, the ChromeOS EC masks LPC_HOST_EVENT_SCI
during S0ix and only restores it when cros_ec_lpc_complete() sends
HOST_SLEEP_EVENT_S0IX_RESUME at the end of dpm_complete(). Because
acpi_s2idle_restore() has already run earlier in the resume path, any
EC-backed ACPI wake events (such as _Q1D for tablet mode or _Q02 for
lid open) are dispatched asynchronously to ec_wq, ec_query_wq, and
kacpi_notify_wq with no subsequent flush before userspace is thawed.

As a result, userspace can read sysfs wakeup_source event counts before
the corresponding ACPI Notify() handler calls acpi_pm_wakeup_event(),
causing user-triggered wakes to be misclassified as dark resumes.

This series:
1. Adds and exports acpi_ec_drain_work() in drivers/acpi/ec.c to kick
   pending EC SCI detection and drain ec_wq/ec_query_wq until
   events_in_progress + queries_in_progress reaches zero.
2. Mirrors acpi_s2idle_restore() in cros_ec_lpc_complete() on
   non-firmware-assisted (!pm_suspend_via_firmware()) resume right after
   cros_ec_resume_complete() unmasks EC SCIs.
3. Adds KUnit tests (CONFIG_ACPI_EC_KUNIT_TEST) covering
   acpi_ec_drain_work() (3/3 passed under x86_64 QEMU).

Al Semjonovs (3):
  ACPI: EC: Add acpi_ec_drain_work() helper
  platform/chrome: cros_ec_lpc: Drain ACPI EC work on S0ix resume
  ACPI: EC: Add KUnit tests for acpi_ec_drain_work()

 drivers/acpi/Kconfig                  |  10 +++
 drivers/acpi/ec.c                     |  30 +++++++
 drivers/acpi/ec_test.c                | 116 ++++++++++++++++++++++++++
 drivers/platform/chrome/cros_ec_lpc.c |   6 ++
 include/linux/acpi.h                  |   2 +
 5 files changed, 164 insertions(+)
 create mode 100644 drivers/acpi/ec_test.c

-- 
2.56.1.987.g2ec0ab4260-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354466;
	b=roZuzwtU3nAEVrXNIvZszJwUf6yQjBzJHvfYjBkKHmm69RK/j7CXJKbWFtYGmXmiPpPs
	 01FPHRCvvi6lE90VaUS6rYgaWlePc+hJ1xy54o5UPoZKrAR6BnjbCJ0Ip0AI/Kk88v3bb
	 bJ9qk1CCEDNW0AJl7BUYvl9iJ8SUjm9w//0hYnctzkUkmRaIgO97TYUlnhWnbZxbff2Uu
	 IT6Om/u0oaghTkkoQEz84eRtEoLFVPXuJ4Vll6DiODW7e+afxaLKm4OMVwUJfaRrUAPbK
	 eNRDykIHhVy4P7/XTjbZX9MhqIbLmNf4a3Y48pJ/fJrQYiXPSY2TpcnkpJBsk5eJ+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qlUs5lTfsssdG8xV2w1w4pY9rp3eKEb+olnD40W7LkI=;
	b=JR+uUkUJCG/b+xgDXM4Mt6urAmMaFFfED95i/aqm0SHbGjmWHlxz8a5RCtDZ+mFsN0en
	 6ScU4kxsqv6SeatcEJyFBeFCwif1ovUOjI08xXoKyx2eWc8rOFV5INaDy9kkZVmRorXDv
	 j+QltuNx8ZBc3SW5FH1LH3ZvtE0C6mWGUIgDB3nir0VxBkXrrZRTstxG9GQ9d38ja13/N
	 60LroPTxw4Avdey8vyPFUwJwZECzCwSZdAjAiIbYtZ9pMEl9AqSR2/Ct45QYYLEZQPtqL
	 160dpoLaigyhmJGSY7iv7IM22l6yt7tFtBeWL7SUrsesv+NQW3ezbastLE1InbanTWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FFlhUBRt;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEC1606A327
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 17:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEC1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FFlhUBRt
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-865ea80ea82so848403a34.0
        for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 09:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797354465; x=1797959265; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qlUs5lTfsssdG8xV2w1w4pY9rp3eKEb+olnD40W7LkI=;
        b=FFlhUBRtCmTSCzviE/FXW/NQiprfWVOYJtggnbzdJaeIz5RK5MR+Cv1/zMaU1OxNpn
         IU44B9mEKWb6GFIlh6NqaJ5DHpiergEyRbDnXFi+WG0ziyXwLerWazJLLV/FJwGmPdt7
         JDV3xwThdS3vHP9wyQNiLzp8PfwN12SbkrqM5uoIIb7XSNXnQyuc/dfiTZClR6TYjpFd
         eoBIpDDOB3HKnGwRITl29RIKEqUZaZmWyYxYxc3U1t2qy3hsPSDL7c4JVffeSE8il4yP
         waqmG9QtwribFLHhRo8KVKF+JB9LdYskkBi9ITUymN/x9iDoeHuW+PKD7J8s3ZXyw5J5
         avRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354465; x=1797959265;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlUs5lTfsssdG8xV2w1w4pY9rp3eKEb+olnD40W7LkI=;
        b=vkzDW1iEJMmLwZAdj58ZDB6/g5CsNaiyfnS2wEXhWHb14sX/vk/f6Xd+4mKnbx5/IL
         mR/kmyS9tcLVDiLLW3VpRnA3fygYnhjXxQ6HMOlhLXNMSAHJbtPneUVU3Za2VRG96lBA
         +vDytUiaR9xYLzeB8OyEKJaY/9O7yfhesP1kjEcmMEX3RIE71RT7lHUUcKtddJjQcquf
         gpCUrz3buB3IqSy155RpD8Z0uykZyBrVzflmwLCjnfrqer8jLxzTml+VhrBRyAd85iKL
         vJT+VMoKJYMcWvXlb9NMNdT7zxmMMkyDX1l/2cLS2Lm2FxiWNetshvfeyAjYi/zFVdXB
         xu5Q==
X-Forwarded-Encrypted: i=1; AL+hErEcUbnRhrHwHLRzaqpX2sF51uOjXS/5KGqTMUcfUwe62TF6l7JUwiQsItzk4FMaJbL1XjmEI77M6y6o/IEGPhw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGTIU4eYXcxLiSL9RensHoD6zcpM/pjE0TdblJ1Fiwe+pZjeeob
	CljC//IBZ+2lb9Zpp0j+YylbaUuW3OfbvBx4XI7uNpjW3etOH3FFXOujWpDLeK1kBeyOqjYYjlG
	rNDFaTw/oEEjAIOeBFpf5Zw==
X-Received: from iocot32.prod.google.com ([2002:a05:6602:c2a0:b0:9c4:a4a1:b54d])
 (user=asemjonovs job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c2c4:20b0:71d:a81d:7d63 with SMTP id 006d021491bc7-71df9d0ead1mr1473980eaf.0.1797354464959;
 Tue, 15 Dec 2026 09:07:44 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:31 -0700
In-Reply-To: <20261215170731.1515649-1-asemjonovs@google.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261215170731.1515649-1-asemjonovs@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215170731.1515649-4-asemjonovs@google.com>
Subject: [PATCH 3/3] ACPI: EC: Add KUnit tests for acpi_ec_drain_work()
From: Al Semjonovs <asemjonovs@google.com>
To: rafael@kernel.org, lenb@kernel.org, bleung@chromium.org, 
	tzungbi@kernel.org
Cc: groeck@chromium.org, linux-acpi@vger.kernel.org, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Al Semjonovs <asemjonovs@google.com>
Content-Type: text/plain; charset="UTF-8"

Add KUnit tests (CONFIG_ACPI_EC_KUNIT_TEST) covering
acpi_ec_drain_work():
- NULL first_ec guard
- Draining chained ec_wq -> ec_query_wq work until events_in_progress
  and queries_in_progress reach zero
- Bounding the drain loop at ACPI_EC_CLEAR_MAX when work remains pending

Signed-off-by: Al Semjonovs <asemjonovs@google.com>
---
 drivers/acpi/Kconfig   |  10 ++++
 drivers/acpi/ec.c      |   4 ++
 drivers/acpi/ec_test.c | 116 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 130 insertions(+)
 create mode 100644 drivers/acpi/ec_test.c

diff --git a/drivers/acpi/Kconfig b/drivers/acpi/Kconfig
index d67f63d93b2ab..444b573fa5d2f 100644
--- a/drivers/acpi/Kconfig
+++ b/drivers/acpi/Kconfig
@@ -587,6 +587,16 @@ config ACPI_PRMT
 	  substantially increase computational overhead related to the
 	  initialization of some server systems.
 
+config ACPI_EC_KUNIT_TEST
+	bool "KUnit tests for ACPI EC" if !KUNIT_ALL_TESTS
+	depends on KUNIT && PM_SLEEP
+	default KUNIT_ALL_TESTS
+	help
+	  Enable KUnit tests for the ACPI Embedded Controller driver.
+	  These tests verify acpi_ec_drain_work() behavior including
+	  the NULL EC guard, draining chained ec_wq/ec_query_wq work,
+	  and bounding the drain loop at ACPI_EC_CLEAR_MAX.
+
 endif	# ACPI
 
 config X86_PM_TIMER
diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index e08c1106b236b..5d79a5e269a5e 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -2362,3 +2362,7 @@ static void __exit acpi_ec_exit(void)
 	acpi_ec_destroy_workqueues();
 }
 #endif	/* 0 */
+
+#ifdef CONFIG_ACPI_EC_KUNIT_TEST
+#include "ec_test.c"
+#endif
diff --git a/drivers/acpi/ec_test.c b/drivers/acpi/ec_test.c
new file mode 100644
index 0000000000000..e6af720ae5067
--- /dev/null
+++ b/drivers/acpi/ec_test.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for ACPI EC workqueue draining.
+ */
+
+#include <kunit/test.h>
+
+struct acpi_ec_test_ctx {
+	struct acpi_ec *saved_first_ec;
+	struct acpi_ec ec;
+	struct work_struct event_work;
+	struct work_struct query_work;
+};
+
+static void acpi_ec_test_query_work(struct work_struct *work)
+{
+	struct acpi_ec_test_ctx *ctx =
+		container_of(work, struct acpi_ec_test_ctx, query_work);
+
+	spin_lock_irq(&ctx->ec.lock);
+	ctx->ec.queries_in_progress--;
+	spin_unlock_irq(&ctx->ec.lock);
+}
+
+static void acpi_ec_test_event_work(struct work_struct *work)
+{
+	struct acpi_ec_test_ctx *ctx =
+		container_of(work, struct acpi_ec_test_ctx, event_work);
+
+	spin_lock_irq(&ctx->ec.lock);
+	ctx->ec.events_in_progress--;
+	ctx->ec.queries_in_progress++;
+	queue_work(ec_query_wq, &ctx->query_work);
+	spin_unlock_irq(&ctx->ec.lock);
+}
+
+static int acpi_ec_test_init(struct kunit *test)
+{
+	struct acpi_ec_test_ctx *ctx;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	if (!ec_wq || !ec_query_wq)
+		KUNIT_ASSERT_EQ(test, acpi_ec_init_workqueues(), 0);
+
+	ctx->saved_first_ec = first_ec;
+	spin_lock_init(&ctx->ec.lock);
+	/* Prevent advance_transaction() from submitting real QR_EC I/O. */
+	ctx->ec.event_state = EC_EVENT_IN_PROGRESS;
+	first_ec = &ctx->ec;
+
+	test->priv = ctx;
+	return 0;
+}
+
+static void acpi_ec_test_exit(struct kunit *test)
+{
+	struct acpi_ec_test_ctx *ctx = test->priv;
+
+	first_ec = ctx->saved_first_ec;
+}
+
+static void acpi_ec_drain_work_null_ec(struct kunit *test)
+{
+	first_ec = NULL;
+	acpi_ec_drain_work();
+	KUNIT_SUCCEED(test);
+}
+
+static void acpi_ec_drain_work_drains_pending(struct kunit *test)
+{
+	struct acpi_ec_test_ctx *ctx = test->priv;
+
+	INIT_WORK(&ctx->event_work, acpi_ec_test_event_work);
+	INIT_WORK(&ctx->query_work, acpi_ec_test_query_work);
+
+	spin_lock_irq(&ctx->ec.lock);
+	ctx->ec.events_in_progress = 1;
+	queue_work(ec_wq, &ctx->event_work);
+	spin_unlock_irq(&ctx->ec.lock);
+
+	acpi_ec_drain_work();
+
+	KUNIT_EXPECT_EQ(test, ctx->ec.events_in_progress, 0);
+	KUNIT_EXPECT_EQ(test, ctx->ec.queries_in_progress, 0);
+}
+
+static void acpi_ec_drain_work_bounded(struct kunit *test)
+{
+	struct acpi_ec_test_ctx *ctx = test->priv;
+
+	spin_lock_irq(&ctx->ec.lock);
+	ctx->ec.queries_in_progress = 1;
+	spin_unlock_irq(&ctx->ec.lock);
+
+	acpi_ec_drain_work();
+
+	KUNIT_EXPECT_EQ(test, ctx->ec.queries_in_progress, 1);
+}
+
+static struct kunit_case acpi_ec_test_cases[] = {
+	KUNIT_CASE(acpi_ec_drain_work_null_ec),
+	KUNIT_CASE(acpi_ec_drain_work_drains_pending),
+	KUNIT_CASE(acpi_ec_drain_work_bounded),
+	{}
+};
+
+static struct kunit_suite acpi_ec_test_suite = {
+	.name = "acpi_ec",
+	.init = acpi_ec_test_init,
+	.exit = acpi_ec_test_exit,
+	.test_cases = acpi_ec_test_cases,
+};
+
+kunit_test_suite(acpi_ec_test_suite);
-- 
2.56.1.987.g2ec0ab4260-goog


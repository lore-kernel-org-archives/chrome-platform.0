Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354462;
	b=fnaiVgzE6Wbm3/HMB0Outu5OkTp4rahH5dliDewsLI18fwkpOcLzmklpatbC1BAd6w0/
	 V4nrITQSnvByjRgopRCvQw6Q2vzmLVihLuruyBYhJVPAv/dRFh9sj/gt6wZ9orD13lDbF
	 dZZXp7tkjL8iH+nbXHoVnx5u6d+TjQIbqNTCT8XD9UMCWRDdRtDBrd5HJQydYFfveMWdr
	 vA8bJY047gpXA6VRcYZWey8L4Zm02vTmh6EGr+HIZE5LBeqwv5UijsR/QIWiFhjK7wrfh
	 k56v8X1Ug0dAlJwNOwWVFxbGGJ6RMRvEd+gJd0DVVP34StILN0bOq4hgSR4iUt2/AdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=49bYqyVkMmPKMApbjuj2EAgtB/o3wduvYU4L5nlTajw=;
	b=Advz8mzzjLJ+GW35EORgWNUIFFgEkCjReL0uL+VXRbqlqB6+96RCN2wKCjxu+nSc7GgX
	 ynb/4A7i/H2Vf2scTrm+mIrVFyCXv3EDMv3mlcHDglk7+GAhre7Fv4ILzVIMBGuJdjCuB
	 ootyCJSxcdy9YnDUHiAZ8fOlkRFXlwD+OYz5VDY5scathzJuM99Xm2b9IUChrkiaA/Chb
	 SCOTbHJ1P7YH4F/pJ3e1kkBPb6zdXVwsVit0I4Rs+Gs52hYIwWrwcW+Ow2wr53NSsBClI
	 krTRe9B2Jfg+Qf76NFVuCD4nXAjw8j+j50to2SmhFwi3nG/3cDTcyTA7F5BXcoqEZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dolm4CPW;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95141606A31F
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 17:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95141606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dolm4CPW
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4a41f46d629so982770b6e.3
        for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 09:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797354460; x=1797959260; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=49bYqyVkMmPKMApbjuj2EAgtB/o3wduvYU4L5nlTajw=;
        b=Dolm4CPWY4YrnVi1tQNtSmkvbn4rrhq4VybP8kj/8OO8OtmKNrw06ND42zyRvR1ytM
         n2SpopXdhHEfNEtlPyTL9lUmAPHYyw4Lz+iA0AyjcMSdQN+upGUi9btKPs+BzL2Oc4Re
         jaW1fsTtG2kexLBNC3M+ZzaCTUWonrwGMqQmUonR8k4qC54x4s9p5ECUt3N10VWdmeos
         nxS0eYHRJVBxisjk+AnzWZzHjlC8GBLqpRrkxx6iJUS228k64IKGWLl0tcHTeKy++12N
         cjxcf0ZmwXSPuD/piyYe6gNhfkbrg141jU4nr8/cQkoO6DFS8wWMBqldvEx5R7qSXgAV
         r06w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354460; x=1797959260;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49bYqyVkMmPKMApbjuj2EAgtB/o3wduvYU4L5nlTajw=;
        b=leKc7233S1oVsx0QKtRCqi+tJ+Vlp826qruQbuZJgETFc6QD4AqVPVg4pgxtJcr+/0
         Ut6yDWUSwI/ywNJpSu8sLkyKet0kH39agFXxgRrt4Jl1aNS3Xwfpls4JBc05RgLwu2O1
         t3wxIfFGRyKU1TyHp8mcevzcatR6SXo0+Z/MTy/87FkumzhJrczuc0Gi2Cre3th5aZjc
         ECrVVi84kuuxSo4TTm/pIQBqfA9MNyJHtzZsjWLazHd7x9+cwzG/Dq3jk8fBTZuEoCA/
         Qedt9H+2Cvw16PflHPb67EtfXh4BntCOU+VbP2f0MeG6Hg7WLRnnI+zzA49kJYfQBeiw
         TSmw==
X-Forwarded-Encrypted: i=1; AL+hErF0+dpHxd4y4+Fp3cuS1hmO4JBJp+dFwMoQceOmA92V5+QAnG34V1cuO4PC9JahTQ/36NtEX21eja/HZsEHtr4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/5D09mxYB8ad8dJLutwpyEQgYQS3G9ybOHlWptLr6dozxTjIwO
	c7qPLQhv8TytxZ1oXymIkcBowHaf9/1iOE8G8eXwjA74YXB4pS7CgzZ/YlGR3UkOzGDBhjviFUY
	7AeAHUnr+S6QW97EwUOHzeg==
X-Received: from oicub1-n2.prod.google.com ([2002:a05:6809:881:20b0:535:ea48:225c])
 (user=asemjonovs job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c165:b0:55c:856:8216 with SMTP id 5614622812f47-581e54c6265mr194974b6e.37.1797354459907;
 Tue, 15 Dec 2026 09:07:39 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:29 -0700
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
Message-ID: <20261215170731.1515649-2-asemjonovs@google.com>
Subject: [PATCH 1/3] ACPI: EC: Add acpi_ec_drain_work() helper
From: Al Semjonovs <asemjonovs@google.com>
To: rafael@kernel.org, lenb@kernel.org, bleung@chromium.org, 
	tzungbi@kernel.org
Cc: groeck@chromium.org, linux-acpi@vger.kernel.org, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Al Semjonovs <asemjonovs@google.com>
Content-Type: text/plain; charset="UTF-8"

Export acpi_ec_drain_work() so platform drivers that unmask EC SCI
events during late/complete resume (after acpi_s2idle_restore() has
already run) can synchronously drain pending EC events and queries.

Kick advance_transaction(first_ec, false) under first_ec->lock to
immediately detect any pending ACPI_EC_FLAG_SCI without waiting on GPE
IRQ delivery, then loop __acpi_ec_flush_work() until events_in_progress
+ queries_in_progress reaches zero, bounded by ACPI_EC_CLEAR_MAX.

Signed-off-by: Al Semjonovs <asemjonovs@google.com>
---
 drivers/acpi/ec.c    | 26 ++++++++++++++++++++++++++
 include/linux/acpi.h |  2 ++
 2 files changed, 28 insertions(+)

diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index 25399f6dde7e2..e08c1106b236b 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -2139,6 +2139,32 @@ static bool acpi_ec_work_in_progress(struct acpi_ec *ec)
 	return ec->events_in_progress + ec->queries_in_progress > 0;
 }
 
+void acpi_ec_drain_work(void)
+{
+	bool work_in_progress;
+	int i;
+
+	if (!first_ec || !ec_wq)
+		return;
+
+	spin_lock_irq(&first_ec->lock);
+	advance_transaction(first_ec, false);
+	work_in_progress = acpi_ec_work_in_progress(first_ec);
+	spin_unlock_irq(&first_ec->lock);
+
+	for (i = 0; work_in_progress && i < ACPI_EC_CLEAR_MAX; i++) {
+		__acpi_ec_flush_work();
+
+		spin_lock_irq(&first_ec->lock);
+		work_in_progress = acpi_ec_work_in_progress(first_ec);
+		spin_unlock_irq(&first_ec->lock);
+	}
+
+	if (unlikely(work_in_progress))
+		pr_warn("Warning: Maximum of %d EC events drained\n", i);
+}
+EXPORT_SYMBOL_GPL(acpi_ec_drain_work);
+
 bool acpi_ec_dispatch_gpe(void)
 {
 	bool work_in_progress = false;
diff --git a/include/linux/acpi.h b/include/linux/acpi.h
index 4d5ee84c468ba..9a78bb54e964c 100644
--- a/include/linux/acpi.h
+++ b/include/linux/acpi.h
@@ -1166,6 +1166,7 @@ int acpi_subsys_freeze(struct device *dev);
 int acpi_subsys_poweroff(struct device *dev);
 void acpi_ec_mark_gpe_for_wake(void);
 void acpi_ec_set_gpe_wake_mask(u8 action);
+void acpi_ec_drain_work(void);
 int acpi_subsys_restore_early(struct device *dev);
 #else
 static inline int acpi_subsys_prepare(struct device *dev) { return 0; }
@@ -1178,6 +1179,7 @@ static inline int acpi_subsys_poweroff(struct device *dev) { return 0; }
 static inline int acpi_subsys_restore_early(struct device *dev) { return 0; }
 static inline void acpi_ec_mark_gpe_for_wake(void) {}
 static inline void acpi_ec_set_gpe_wake_mask(u8 action) {}
+static inline void acpi_ec_drain_work(void) {}
 #endif
 
 #ifdef CONFIG_ACPI
-- 
2.56.1.987.g2ec0ab4260-goog


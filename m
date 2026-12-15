Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354464;
	b=A5aSENRn96eNctfsnwznU61RKPZD0nh8UdJ8w1K5Pel7wewJZTAUJ0m08ASB4576EjnV
	 j//D/XgMIrXBFmOaWHkC635KO83Z9Qm4mgimARZyE07ZtVuB814rKTagj8SceyfJxdU99
	 xdIAsg8Z2XwdpwaDicSUK6E0PItQr8SjQGA71OuhHoUuuy8lrInydHEXoxZJi4oFeGkqt
	 tzTyuq3cM9FcbW+xRPgpViHWju2iLcdlS5jOHtaxYwrBQZNcqPjdefWjOZDyIHmkGEKhD
	 MV4WkRxH3XSRUSCd5IyzKN9cZVCsA2EDqs58LkA5vk45KUj/AMLd+uvTD8nlUKVuzFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=U1mTYeRgUIXH04iV1ICOwP9RAsqZPEkG7zbbAutmVbs=;
	b=p1Gzw93f/BTY3LeK9H1RC9BPXY1e5BczLPLgo9NHn9is1YNw6HCMaQDHeuEPiurzYuNq
	 OGu1Iq5l544XPAOMbCc6fvfk0T4cRzrw8zYwAlTEQ+IBmOBYhkg1VlrvURHClkNktIIDy
	 PyLsV9qBYn0FbyFLmcpXml3t9uOj0Y82u2eUKptHIW3iQDp/4L5zXAcSk4D0YocC11Gpk
	 3mfAEN/pmyrD6tIObWsg8Gzi6z54bUmfIMGIXOG5GSXIN08S7evIO3LlNn2W3uU6LpsrY
	 VYi4sLjsFVq8f9anT3kt0fqnp07cKOhqAl79xNSCuaxuIh+bLLeipuDuhdZ6sfguJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PLThPvP4;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E6C606A32C
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 17:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E6C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PLThPvP4
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4db3db8687fso1135300b6e.0
        for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 09:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797354463; x=1797959263; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U1mTYeRgUIXH04iV1ICOwP9RAsqZPEkG7zbbAutmVbs=;
        b=PLThPvP4e1DQQCqeHVjqY4rLkghNv46ONFsd7bs1HXWUpgRx4V1S5NJXiLVhy5SNPv
         uBApoOTnRZd57hkhNz9FkWbsKq/JnYjZgqgnI4EDH8iCzz14tZ1FvFpy+jibStI4PD0Y
         Sd6RM3RjufMW/AxpIlt2N9AnZ8B9Uc5/G+kAFL526GLrf4hg3QUY/f84N+14wlLvGZMd
         XTwcOajkpAFtzr7p5demPtYfiG4dEqz4kHqXMXpyRDe0zy0XE5k3Q7eQy3t1Jcy8s5Gb
         fKQ65eN0eP2a1UhCnNHuNnXSZ8iVjZnBZopvVFZ7ItjoiiFyr1Q1CFX0OEQHx2sY3FMa
         7T/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354463; x=1797959263;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U1mTYeRgUIXH04iV1ICOwP9RAsqZPEkG7zbbAutmVbs=;
        b=J9Wz0hUfUYIxLtQ/94ch5kvBFOxHaduTXSyeVO2TqiSa3pJE6qlRv28DsUf8nqoGi5
         ulGoxhf0dkEkgwENSzYyD+pbqIYqw8+LiUOSiS6qBNDUl/aG+PxuZprsLwxH73iiIZEl
         4e0CpRT+ACQk014xK4VvIZa8uFE8ErIjNFw4HVRWN6L9gixGRIVEsF81aR1VAZDay7un
         fwJsbrQBSHe/9+lS1Zgto4BWP0GaWL9ZgGVAoDw4zdeIT+I9ml+uYmE8vBZORika/4Ng
         Gc2TGLmTmV1h+VLw20dMjgEsvScuPpr+aKeMqAdZxmfeHkX2r9DzLJ5fVi6FZK6rhHW9
         Jajw==
X-Forwarded-Encrypted: i=1; AL+hErGevsP9VgpwnlMcinQN5tY3dXJM1e3Q9v9Cmich8E4ag4Wm8LREI0jGWsM2r3RiOfFFnRrNiCYEkXd7+oVqaS8=@lists.linux.dev
X-Gm-Message-State: AB4q+uE3AHU3vo9mXTIgHAEVKglHNcgmnO9waCGWwhVuP3E0bmQ3RAtG
	Kl88BU/MkjlNm+NrW1fD7VQwfyo5NN42tHtw57tsO+qITkv5N+PEVm5Y7JNGxzhg46CeQdghOic
	YIVNswY8wVkwPJqsdddye/Q==
X-Received: from iohk18-n2.prod.google.com ([2002:a05:6602:a612:20b0:9eb:4f60:764b])
 (user=asemjonovs job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2087:b0:71b:815c:f8c2 with SMTP id 006d021491bc7-71c625060cemr8850596eaf.89.1797354462673;
 Tue, 15 Dec 2026 09:07:42 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:30 -0700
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
Message-ID: <20261215170731.1515649-3-asemjonovs@google.com>
Subject: [PATCH 2/3] platform/chrome: cros_ec_lpc: Drain ACPI EC work on S0ix resume
From: Al Semjonovs <asemjonovs@google.com>
To: rafael@kernel.org, lenb@kernel.org, bleung@chromium.org, 
	tzungbi@kernel.org
Cc: groeck@chromium.org, linux-acpi@vger.kernel.org, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Al Semjonovs <asemjonovs@google.com>
Content-Type: text/plain; charset="UTF-8"

On x86 ChromeOS platforms, the EC masks LPC_HOST_EVENT_SCI during S0ix
and only restores it when cros_ec_lpc_complete() sends
HOST_SLEEP_EVENT_S0IX_RESUME at the end of dpm_complete(). Because
acpi_s2idle_restore() has already run earlier in the resume path, any
EC-backed ACPI wake events (such as _Q1D for tablet mode or _Q02 for lid
open) are dispatched asynchronously to ec_wq/ec_query_wq/kacpi_notify_wq
with no subsequent flush before userspace is thawed.

As a result, userspace powerd can read sysfs wakeup_source event counts
before the corresponding ACPI Notify() handler calls
acpi_pm_wakeup_event(), misclassifying user-triggered wakes as dark
resumes.

Mirror acpi_s2idle_restore() in cros_ec_lpc_complete() on non-firmware-
assisted (!pm_suspend_via_firmware()) resume immediately after
cros_ec_resume_complete() unmasks EC SCIs.

Signed-off-by: Al Semjonovs <asemjonovs@google.com>
---
 drivers/platform/chrome/cros_ec_lpc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/chrome/cros_ec_lpc.c b/drivers/platform/chrome/cros_ec_lpc.c
index c784119ab5dc0..73649069edc0f 100644
--- a/drivers/platform/chrome/cros_ec_lpc.c
+++ b/drivers/platform/chrome/cros_ec_lpc.c
@@ -744,7 +744,13 @@ static int cros_ec_lpc_prepare(struct device *dev)
 static void cros_ec_lpc_complete(struct device *dev)
 {
 	struct cros_ec_device *ec_dev = dev_get_drvdata(dev);
+
 	cros_ec_resume_complete(ec_dev);
+	if (!pm_suspend_via_firmware()) {
+		acpi_os_wait_events_complete();
+		acpi_ec_drain_work();
+		acpi_os_wait_events_complete();
+	}
 }
 
 static int cros_ec_lpc_suspend_late(struct device *dev)
-- 
2.56.1.987.g2ec0ab4260-goog


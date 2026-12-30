Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634685;
	b=TcHZ/EcAr1D/b0F5lVFQu+vamZeQpInrEIO9XkNg49dDOKOKda+Smrg3dyP7rGsIiDSD
	 z+5o/68ORb8AzvZ/67NR0i48X/LZKQ5HJ1rXDgFfWynTr0c1Z+22wCxGeoHL4MGtYS9sw
	 Zgp1UrLudlwZDMSU20yzME60Kr/wQeX1sbdBtiJ5gywMJjeg+1ekxpV48ZPaaWPnQXeK1
	 kcuM580qObLdt3PTZ/BlOdCbo0F6ZaZKBmb5cEzI2CCi/pB9KrJZoNBQ3u0SljK1ffujx
	 Ab5tF4CMQRWWddmD6mzxqXBtpJTtzVrSYPF5CIle9mXx3DYFvgSssVNvF0PyiPEzS7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QzKUFpJyvp6XvObojNjb9YNgeOYm9QIfI9G1HZezGa4=;
	b=yJ14zBy8+/l8NVcT/T/aroMaKxVdgRnbQDilk6KntTzY4ZhR8kdtNgSUdgmNt2ml8X2g
	 9bKPQL56cNxEzEA+nzrZh7gKfRC/oY1qeYQocydx25+9F9KrdcXbXjv4sLSX/C4nCJFFV
	 9yWdNxvjjdbyDu3s2t/19+3ejnEhLiNQQRWrBCl1Ho99pucpnz/5Sn4e+ti07X3mVkZ5n
	 LAjKgUVazfMtBWasWmJW4Ip4d1wyi5qWL2sKc4Kvo81l9SKnuACb65/vleeHMWEN+da2y
	 eaN0551KI/DcicPZ+DuSONf3V7uNk4ZpcXJImRzCyj4OFI8UraAtCOzgBzQX532eL0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H9Fs758p;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715A6606A683
	for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 12:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 715A6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H9Fs758p
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbf7ced1a2so4854125a91.1
        for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 04:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798634685; x=1799239485; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QzKUFpJyvp6XvObojNjb9YNgeOYm9QIfI9G1HZezGa4=;
        b=H9Fs758p+/A7Vlbh+VOK7hFkBAKyt0e2jmlufcItXe0JaCRrDpgNKfHu5biGyGhcL8
         CzreIj44LjARBjt/NSWO6Hb3Z48bx5ZuI7xd5VkIjnTWoG4HnRH7TcaSUiREApO/N4ui
         Aj7HMFiyF7QcLU7kY66DL6IHhJsCVAuejmIMoAKmy7tStRXRdtX77uROf3PMssjbSPoi
         MhAk8l6L3bfG8nBdLDjX1NoDnNEtVnXNhF+NJuTRimd4YG6J6C+ZmyLazc01aTZxd+uN
         q4Rx291fZFq8NjdUDg6WKzdr38B28BOC7U+nu6ZOM/q0LUoouOlmNoNaRN0Uf5A2Dd+G
         BH/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634685; x=1799239485;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzKUFpJyvp6XvObojNjb9YNgeOYm9QIfI9G1HZezGa4=;
        b=Ji0yrEXfP07y5/c1OJBY+N1HB4xZ8SnBXa1vyFhY8/VZpSDR8L8RzSURuXR+//qq/J
         SmF5qJvZzRw6tU5GLxlXnetB/6zxZICp6Ur5vs3bsro+KIOu5VyiDRvoj/aCe8qfxNcr
         YT17/PICjuvuZC5IKd8jLWyEo5Pe0JAtK2SsC++XOtwr/TSMBjUo08DMM555i23JrGl5
         T5ccvvxSGVR7ORvw2OApBZJbDB96wEUenlmmp6YLR4F+av2LP+YuASbDMFa1M564HkaH
         aq0GwRarTV4En5MtqL6H/AEOk+iNUwRoYr1QPElMfdHzdgbaVwWbu5znDDRjSxZzieeh
         YgEg==
X-Forwarded-Encrypted: i=1; AL+hErFc6Znk2Ek1d6hzAjO1x7h/hRE3L8USbDl5sTPsAOvPb/VIUUePbr4rSwsP5p1Us7wLP0kFAI2AbT//9QWg7aU=@lists.linux.dev
X-Gm-Message-State: AB4q+uFK3CwlyAlj91Fb/VBb6NuTqOTnkSO/+cTSC492Jrvqz0jUAaiq
	OLlovO4dOju1v1/rW3v6HeJSV2ESpLkuMftEhrqdtlIpElJrZvp/+WUPs3b+yh8FQgoOodWKFqy
	ULYhQkJevG/LWk8/S51ARYqzYHz83mLeh/0VAuA==
X-Received: from pfld19.prod.google.com ([2002:a05:6a00:1993:b0:8e3:bdf1:2d91])
 (user=miguelquintero job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2807:b0:3b9:ba79:fcd0 with SMTP id 98e67ed59e1d1-3bbbb0e7eb1mr17766488a91.15.1798634684680;
 Wed, 30 Dec 2026 04:44:44 -0800 (PST)
Date: Wed, 30 Dec 2026 12:44:30 +0000
In-Reply-To: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230124433.755319-2-miguelquintero@google.com>
Subject: [PATCH v1 1/4] platform/chrome: cros_ec: Lock ec_dev during init
From: Miguel Quintero <miguelquintero@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	chrome-platform@lists.linux.dev
Cc: Guenter Roeck <groeck@chromium.org>, 
	"=?UTF-8?q?=C5=81ukasz=20Bartosik?=" <ukaszb@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Jameson Thies <jthies@google.com>, Ivan Chen <yulunchen@google.com>, 
	Matt Davis <mattedavis@google.com>, linux-kernel@vger.kernel.org, 
	Miguel Quintero <miguelquintero@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Ivan Chen <yulunchen@google.com>

cros_ec_register() invokes cros_ec_rwsig_continue() and
cros_ec_query_all() without holding ec_dev->lock, unlike every other
caller of cros_ec_query_all() (cros_ec_ready_event() and
cros_ec_cmd_xfer()). Both helpers call cros_ec_send_command() directly,
bypassing ec_dev->lock, and cros_ec_query_all() reallocates ec_dev->din
and ec_dev->dout.

When parallel module loading is enabled, a child driver or ACPI notify
handler can concurrently submit a host command via cros_ec_cmd_xfer()
while cros_ec_register() is still probing the EC. The unlocked
initialization commands collide on the shared transport and buffers with
the concurrent command, corrupting the EC_CMD_GET_PROTOCOL_INFO response
and leaving the EC communication state broken.

Hold ec_dev->lock across cros_ec_rwsig_continue() and
cros_ec_query_all() in cros_ec_register() using scoped_guard(),
releasing it before requesting IRQs, registering child devices, or
sending cros_ec_sleep_event().

Fixes: 0dbbf25561b2 ("mfd: cros_ec: Fail early if we cannot identify the EC")
Fixes: 5ffa0dbfdc9f ("platform/chrome: cros_ec: jump to RW before probing")
Signed-off-by: Ivan Chen <yulunchen@google.com>
Signed-off-by: Miguel Quintero <miguelquintero@google.com>
---
 drivers/platform/chrome/cros_ec.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec.c b/drivers/platform/chrome/cros_ec.c
index 5d0f5a9187b1..0540ad72d778 100644
--- a/drivers/platform/chrome/cros_ec.c
+++ b/drivers/platform/chrome/cros_ec.c
@@ -232,12 +232,14 @@ int cros_ec_register(struct cros_ec_device *ec_dev)
 	struct device *dev = ec_dev->dev;
 	int err;
 
-	/* Send RWSIG continue to jump to RW for devices using RWSIG. */
-	err = cros_ec_rwsig_continue(ec_dev);
-	if (err)
-		dev_info(dev, "Failed to continue RWSIG: %d\n", err);
+	scoped_guard(mutex, &ec_dev->lock) {
+		/* Send RWSIG continue to jump to RW for devices using RWSIG. */
+		err = cros_ec_rwsig_continue(ec_dev);
+		if (err)
+			dev_info(dev, "Failed to continue RWSIG: %d\n", err);
 
-	err = cros_ec_query_all(ec_dev);
+		err = cros_ec_query_all(ec_dev);
+	}
 	if (err) {
 		dev_err(dev, "Cannot identify the EC: error %d\n", err);
 		goto exit;
-- 
2.98.0.rc2.307.g244b56dba8-goog


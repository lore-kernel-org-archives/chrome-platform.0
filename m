Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634689;
	b=wImKuHrGDpERZknFqHHkb05DA03yc/c1wCZFjYzsNVvMkwetUp+cZgbeNL5kLwiAxoTC
	 g+1ckACxahU3DRPXNTsdys9iGAjmnMuizZVEfWKK1DcvNE3nFGI5pflaRhcb/znZrsaMZ
	 jQM3Z3DFZEgYghh2iRLVTDBVKtOBq95BpO7KziEqSalnFIeZ50y+ROjbpnqVXnE5t8PAx
	 VvyTfxAH1Me3zm1tD6pgbGQqDD3J/RHexom6kd6aFqXqMyxqI6MRDOtpS+FeAQgzK0KZ9
	 vukRHKXqrsQdb2TNJgxvOpyBCXijSrxZYQ7Vhpr/WRvA79k+jD5kt0ssRB4V52Tdj+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=K24JRuGt45fYI/vV8lYyeu8MfQUQcfOmdi8h1+ExQMI=;
	b=guviErIQpkmen4Vk8L4DjMzECqNKilSnYIOQE9SSqT2xcnWRs8HNNR9Y3itC3dmaoLJd
	 79WIaa+vKdirPHm4Xjd/bxsoccntank5wMlN6Sa8WuJGKPAiDi/y7S3LnaRDuwyOMR5i6
	 02R0ZxkdFA4mujTVh86QW4WhqDIIwEjQpQGFXdJM0vZI1SgjeESZQhu2LzMS3vpgp/Y/r
	 feGJY4dSnIQCwa8MFe72gM22M3afw+K/SFFEV5eHma/U8i7N4t3krtf42mmSRUibGiMsx
	 QxSzGkNLAy5DRdSifHIKhyO538DpXXXlOnbR3H9HvhO3cxh8qDgsQPtc5DOdzh06TQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lbFVS315;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41685606A68E
	for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 12:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41685606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lbFVS315
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba79ca13cso6468296a91.1
        for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 04:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798634688; x=1799239488; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K24JRuGt45fYI/vV8lYyeu8MfQUQcfOmdi8h1+ExQMI=;
        b=lbFVS315rdE7ftfxfkgMyEcnb+BAykwoR8NvGblTKGR+eQMF8wF2hFfHX4A6tg52tJ
         P5umKltbsCltslVMeZY8/h07Pj7lO3Fesh/vu8CIY+2OtEuouws1TxPIbYOgJc0+yvdR
         sRlr+6H3yvf2vUDNYC1t7TN9K9fxiUqcdJru/Po4xq4loguVvZsx0PGmVb5VwYVPWNlg
         oIbpt4t/vjduqSO/T2ow+jjwiqdPl/6fvqfMBiqPpbpPeyghqyPnPuC5aY7AN8/QyZ6j
         WqDcIGV/ZrnXkmnYMVdyXh7QxuSUlNhbjbiKP973DjllVPIC9rL+AUD5i2rRpERVX8sb
         KiqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634688; x=1799239488;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K24JRuGt45fYI/vV8lYyeu8MfQUQcfOmdi8h1+ExQMI=;
        b=LaFBAj75R06YKI3yG2hpAmMO9+QheMsR45hgRbNFfc1lx4NkbBrukSMRSJEU+RwQJT
         5NBuBxPYV8d7+83R2lHJ+K/nmjx28yhvPbwxp31iRoTBORY7AKciAJ7cuXEYsEWpSvq/
         2Yx0Jyu06qSYxSHfCKidg597+vvvYI1jtv7u2IQ96g6DTUsSxzcPqY+5Z5SbzPUIQh4E
         LKvjPmb26OSHQkfdQvz8G4hABSbOD0pV+jfU3eVltzXE1VYcUTmEahdrt179sYMH6u8S
         DyzQUQCYlUCqZrXKIoHe9MtW7NM7Gco6nKU0K6I5p6gkYD9s1yvflVuPXNzwPoqvFh/u
         tuYQ==
X-Forwarded-Encrypted: i=1; AL+hErE3s83p6haHMqkvV8kzrrCoWMapoAKg8oaCGc2tBMyFHdrxVMux5RKPJT3izttXLiPP7pSJLfqESdyZOifbo+o=@lists.linux.dev
X-Gm-Message-State: AB4q+uGkdZTo981TqRRgGxRK/9hwYRZPR0tU9G2t0Zt2eknazXeLdtU/
	V+gFuKKyds4Z3y1YhMJBdoxZXpagMqNZlTVw4mPdkxsQA+fprlVCudjoeXhYgIJ5r7YYyKs5v5u
	/2rVoeZCJ45rJ3yfHgGzqZCO1v7w3qgqyXvi2CQ==
X-Received: from plhv4.prod.google.com ([2002:a17:903:2384:b0:2f8:6c18:7301])
 (user=miguelquintero job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1b6d:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f772140fcdmr184970435ad.38.1798634688338;
 Wed, 30 Dec 2026 04:44:48 -0800 (PST)
Date: Wed, 30 Dec 2026 12:44:32 +0000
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
Message-ID: <20261230124433.755319-4-miguelquintero@google.com>
Subject: [PATCH v1 3/4] platform/chrome: cros_usbpd_notify: Defer until EC registered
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

cros_usbpd_notify_probe_acpi() currently checks only that
dev_get_drvdata(dev->parent) is non-NULL when GOOG0003 is a child of
GOOG0004. Because cros_ec_lpc sets drvdata before cros_ec_register()
completes, parallel module loading allows cros_usbpd_notify to finish
probing and install its ACPI notify handler while the parent EC is still
initializing.

If a PD host event arrives before cros_ec_register() completes,
cros_usbpd_notify_acpi() sends EC_CMD_PD_HOST_EVENT_STATUS concurrently
with EC initialization (and if cros_ec_register() subsequently fails,
cros_usbpd_notify is left holding a dangling ec_dev pointer freed by
devm).

Match cros_ec_keyb by also checking cros_ec_device_registered(ec_dev)
and returning -EPROBE_DEFER until the parent EC device has finished
registration.

Fixes: e4ee0bb077cd ("platform/chrome: cros_usbpd_notify: defer probe when parent EC driver isn't ready")
Signed-off-by: Ivan Chen <yulunchen@google.com>
Signed-off-by: Miguel Quintero <miguelquintero@google.com>
---
 drivers/platform/chrome/cros_usbpd_notify.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/chrome/cros_usbpd_notify.c b/drivers/platform/chrome/cros_usbpd_notify.c
index 1d82c74583cb..80e5a27f92b4 100644
--- a/drivers/platform/chrome/cros_usbpd_notify.c
+++ b/drivers/platform/chrome/cros_usbpd_notify.c
@@ -118,15 +118,15 @@ static int cros_usbpd_notify_probe_acpi(struct platform_device *pdev)
 	 * child of GOOG0004. On older devices without that hierarchy the
 	 * parent may be bound to an unrelated driver (e.g. the ACPI EC
 	 * driver for PNP0C09), so don't touch its driver data and continue
-	 * without an EC pointer. If GOOG0003 is a child of GOOG0004 and we
-	 * can't get a pointer to the Chrome EC device yet, defer the probe.
+	 * without an EC pointer. If GOOG0003 is a child of GOOG0004 and the
+	 * Chrome EC device is not registered yet, defer the probe.
 	 */
 	ec_dev = NULL;
 	parent_fwnode = fwnode_get_parent(dev->fwnode);
 	parent_adev = to_acpi_device_node(parent_fwnode);
 	if (parent_adev && acpi_dev_hid_match(parent_adev, CREC_DRV_NAME)) {
 		ec_dev = dev_get_drvdata(dev->parent);
-		if (!ec_dev) {
+		if (!ec_dev || !cros_ec_device_registered(ec_dev)) {
 			fwnode_handle_put(parent_fwnode);
 			return -EPROBE_DEFER;
 		}
-- 
2.98.0.rc2.307.g244b56dba8-goog


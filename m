Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577632;
	b=WKlfCFF3cy92G3UA07h+hTePCXudENqMYSz8Tfi1DJ/y2zzcHORhSqap0yI6KtTDqECz
	 zmLjqnKSWynzmBQbtrsaHla9wy1Zz9uEtnWk2S7vcylndDhJd8PwU0NdSXA9pX3vAAKrb
	 QSl0EvbPCT6vuA4MdYfCpsyTqoOovAtwgYe/ReWgy5IH21Kc0pjg8F9963pnPvWNEZQN6
	 tOuMc0N0jJNUs0ctqKgwSHGozk2OSAQlEwrZtxBIRXGvQyMg4/EcRKRNzr7iA/gy/tDxD
	 3/M3UbRPcqvPJV0hB1bZ6r/L0uR7oxJXFuVUwnEfnZAzBPQgj04m/dA1Wa1Jn84M2Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+2ViDHpYKBP8FM0iUo3YUuGbPEzBbP7sxxnkhYpR46k=;
	b=H63lRhCz7yVgly+1tUOgsDsEQHnmIAR3xwGlNJKCbN7IqommgrKiSa5OuPoAbYaUbQRY
	 TshbUIEaE1GNC8hP/Y5m8Pw0t8cay9Vse8KPDbhTxQDne+ylzVDmnLsJS7NOuXPguEI7j
	 tji67Nj6ljxy3miNsAcYVWZuQC7/9ZrrzbgjaBJDhQXpRiwE/TkgdtZvCyEkffEK+3Wdt
	 Lx7GfHdLiKkPxv3lVB7FbliRcUkhG6YuOELAptXSK8pWVe4jnjszsmcjtF6AKfpJMWgRU
	 ZJdHNy4D/mfCLamjBMUmeAC/xBnugQlWTrdvBiE/O/s/3sVWIEv01KxeB8RhpZ4mcmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M6kDUynC;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE36606A326
	for <chrome-platform@lists.linux.dev>; Sun,  6 Dec 2026 17:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE36606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M6kDUynC
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387504b29bfso8013061eec.1
        for <chrome-platform@lists.linux.dev>; Sun, 06 Dec 2026 09:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577631; x=1797182431; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2ViDHpYKBP8FM0iUo3YUuGbPEzBbP7sxxnkhYpR46k=;
        b=M6kDUynCjarukkSv4yRTFm6LZ3O9xU4FCoHSoqxfd+SBLD746S3Ck2fY54LsKu3OIH
         QmsF4jPY8wZvKW3O+Jk+wHDtk6cNdT0D23cWbrhuqEatO2zVru5PQqyowkCc/Gh5gJ9U
         eI9ix1IJdQy94OFiIZL+CdqTE3P/foE6cU+MI3cQsVMSlMoB983nzTrV8M/jtgdLbTeK
         U172BKV2gPp/T1wvFQ/mjKiY5Fm8/mRwoJBlLUBTYfWEu2QkKqEps8lmkjXqD1t9ffpe
         P5WDXuOfxW8qhfhuwRvKwF9s2VX+4qVHaRYiFsGZSk/KFHPtwW8KpaBOJnwHVsnpujV0
         R/Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577631; x=1797182431;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2ViDHpYKBP8FM0iUo3YUuGbPEzBbP7sxxnkhYpR46k=;
        b=Z0yUyHhJIkMcimEz15gFDtk4fxJHxcGSFw7GPZPhB/BFIjUaFwI9H0gCTOZxk3cIGF
         bE9Y57EPCjjQ2x1MlBo23pGp4k5OZIv1pXBdLmrEk7b6Z8rVFb06AD5ODadtet22n4D+
         ZmUSyfPj2M46ogDH4edNAVTbyORK3Co73anDurUUBcWdobgDj6AKJeY5V3osa6JtM2/0
         leRBAf8pwxD7IYGEfWqC3lGUqDiEuY1T5cT9W203uvnh4vkwtGEMvNMEZGrsFoG4d9k8
         lDd6ohgOivIrW3Xnk4cNSvIJCnjcf0sTxq6ZZGUPG/OfnCNCtDSFDx/umrlJtl41fsLY
         DMYA==
X-Forwarded-Encrypted: i=1; AL+hErGYXTaqoS4W8tOQkgTU1Hd5YaG1jzs4iab4k6UYcbsvZ0cMPJfv1TN53t4ks0IX6p7JPAmuMbTsPQ29MOCApp4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHRmYsULJj8UjJ4knegifUgCrlwjS7qB4b+i67RaEfO6ArrAtho
	T2q8xwegwtMy3vR7Zp9zV4f54sBW+7CTx8z5VuJvisAPWMcOziPhq4UtEu38yUJr0smGHa2CpqV
	blcCO19R7AQ==
X-Received: from dybmt11.prod.google.com ([2002:a05:7300:d58b:b0:378:1191:3e95])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:3697:b0:387:3032:8cfe
 with SMTP id 5a478bee46e88-38752153c3fmr8200195eec.25.1796577630686; Sun, 06
 Dec 2026 09:20:30 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:28 -0800
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172028.3905272-1-irogers@google.com>
Subject: [PATCH] platform/chrome: cros_ec_chardev: Set .owner = THIS_MODULE in chardev_fops
From: Ian Rogers <irogers@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

cros_ec_chardev_probe() registers a miscdevice using chardev_fops. When
userspace opens the device, misc_open() calls fops_get(iter->fops),
which executes try_module_get(fops->owner) to pin the owning module for
the lifetime of the open file descriptor.

Because chardev_fops omits .owner, try_module_get(NULL) silently
succeeds without taking a module reference. Although
cros_ec_chardev_remove() deregisters the miscdevice and uses kref plus
ec_dev_sem to drain open file descriptors across device unbind, nothing
prevents rmmod cros_ec_chardev (CONFIG_CROS_EC_CHARDEV=m) from unloading
the module while descriptors are still open, causing subsequent read(),
poll(), ioctl(), or release() calls to execute freed module text.

Set .owner = THIS_MODULE in chardev_fops so misc_open() pins
cros_ec_chardev.ko while any file descriptor remains open.

Fixes: eda2e30c6684 ("mfd / platform: cros_ec: Miscellaneous character device to talk with the EC")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing .owner
  fields across kernel registration structures and miscdevice/chrdev
  file_operations ahead of follow-up __must_init work after v7.5-rc1.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  An AI coding assistant helped scan call sites, verify Kconfig tristate
  eligibility and Fixes commits, and draft the changelog. Build-tested
  as a module with LLVM=1 (x86_64 allmodconfig) and checked with
  scripts/checkpatch.pl --strict; not runtime-tested on hardware.

 drivers/platform/chrome/cros_ec_chardev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/chrome/cros_ec_chardev.c b/drivers/platform/chrome/cros_ec_chardev.c
index 18763947aaa7..87b2f693f4c9 100644
--- a/drivers/platform/chrome/cros_ec_chardev.c
+++ b/drivers/platform/chrome/cros_ec_chardev.c
@@ -412,6 +412,7 @@ static long cros_ec_chardev_ioctl(struct file *filp, unsigned int cmd,
 }
 
 static const struct file_operations chardev_fops = {
+	.owner		= THIS_MODULE,
 	.open		= cros_ec_chardev_open,
 	.poll		= cros_ec_chardev_poll,
 	.read		= cros_ec_chardev_read,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
-- 
2.56.1.915.g69d5ec7298-goog


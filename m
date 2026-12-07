Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640882;
	b=Y+0b/o4+Ia673gkSUChtx9nBegpEtfa3SwnDRw8c1KOIRjFRu/U8Ykc2rlqxD4Z1hw33
	 QT5POb32a+ItUfCrbXcykxx8hAN+98Kldo59yKbrpLW003gztFFSsxgfGgXYdYEFzPUcO
	 K8g8U91xYpzPEDaHJwsot48bUkFl2I8LnJmZo2njNYPO+MlZ5ZUGAGRyeX5MzLvKIX/u6
	 P3lIjLtMnj706Dm4+qVgMWXUExDkxvjYQ4oOsDTiOY3wKZTzBWat4X0YwchBC/0peTtGE
	 oLq/t3uzWtWukhks1+i2aUWA4FfqU5GgwvV48vjioU4gEH/13JVMOl3IFFjlmiQCRaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640882;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=D6zRRDqH5hE28ouIA8Avac5UgAfFP6gPm3ZQ0sga6Ho=;
	b=IscOIBPeazBPISoLNUi5e+RwUxJEwygp6O+sIqihTzN0KikDt4sC01q2HM1U6915F7PR
	 w5wB7Vj6Ga/ACbX6xyrP2UpCxUpgdZUimsK0NS88QkKHqz5GqFXts/3ocrI+cBNzzWsb2
	 3WOxiKl+LBtQCmb5E1tlTxLD4+dahsfbsGT6gVPRF5J4TWrrXHDyPz8HCtCLozm0WPJsz
	 tZ3GNxUZIwp4tqrc8PzvfYGUArl187TbplEYI65s2RseI29C4zREjWy3uGnDXkvfFY1NZ
	 06orrm7QMT/IZmgnUQusJkWbHys9qbHQpA2C7yBxAhk2rYmXc/XdlQHE3z+uaN/VW4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8IJaDRT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712A8606A31D;
	Mon,  7 Dec 2026 10:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8IJaDRT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796640882;
	b=GmyeXZB4Fqa+m5kuhBB/mSvhdQvarPCGQedjXCglNDrlYiiNqLz5NCNol8kHYvUIqklZ
	 VcyOn19MJfyW72Qy1L6XukXlwu2pZvNOGzE81VgrObQeDgnmMgvzR24GKofNp+FEiTHcH
	 ap6VBaGHlnh68iibHZqMxcnc8L8pDnjWX5i4tPr5G3HNC0aDRsJyEZUrD8JbgddRU5R0P
	 0qNwKVLSFyBA1pijI0B6SZFfio+0ZcbQ93Hz3cV3ywxDqUt99VUYRUpxBfQz46CVhQ6mq
	 v0rfI1eBmTPGERhe/IpIwGwtPlRZdWKYw8I/5lLmwkRmnvdDFbRxny4nN/Vc5SRmCmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796640882;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=D6zRRDqH5hE28ouIA8Avac5UgAfFP6gPm3ZQ0sga6Ho=;
	b=18kg3dhmyn1P8fl9RuJFem37XRSro3Vfxh+MgPJyIf8Ap420Hmf2Za0WJbxJZYGjYK4u
	 BT4wiA5yx+qG1h+8Qiy2p0bxuNtSJU45R+SHj2xaarPrVMsNFacuKoBw9ekj9rQDOt5tI
	 Js2pPEF5AVsMXhzNW3f8evlT+6Hsa0Ohwo2gSBxJwpbYyWJ8HYPWi3uTS//QjnC08MySO
	 THC6sLgfk0FFOIggfmoOiLhuv1LWgrNcwEWcbXhM3fh0RX6z92FqNtfdC/R09Pp/2IRRe
	 kcYJlj+TecWXvjbRv6yK/d3Fxr1C6IyClrQtzzn3kYc3F6EZgMcdnY/zvgorPtRclEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B81D1F0093B;
	Mon,  7 Dec 2026 10:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640882;
	bh=D6zRRDqH5hE28ouIA8Avac5UgAfFP6gPm3ZQ0sga6Ho=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=Z8IJaDRTq3QcmFbjkf2ICU17iA/gz5W18L2F+xuzq0+0nUiOhzvNNS4oRrCP/SoOp
	 1oy9VZ7IZDKvtHSwZjM87JJM5LtlLFuAWYMTkLrs/p9Wu3S5UyhqZRKNj72X4AvKJX
	 tVB2OX71h5OHsX0g0t5tkd0mwYVjdM9BNzlANPkvRFKyMPK0fkW/Y8GhzcCHMEUZT4
	 heb2UhdN1OiD+CtCo4KcqqRtpL3iVsuuCfRkqmtsUhq3iRZGJeDDOxfqFHALlKcVZd
	 Y06+yOLXMfz8BLtEMOM+MSSIv/r2vQQJux+5fC0XQgu/6Xo6GGRlHtZ4xUuF6/qyrC
	 aYyzefLXax20w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E24AE50C62;
	Mon,  7 Dec 2026 10:54:40 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org
Cc: jthies@google.com, akuchynski@chromium.org, groeck@chromium.org, 
 chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] platform/chrome: cros_ec_typec: fix altmode work UAFs
 and ABBA deadlock
Date: Mon, 07 Dec 2026 18:54:39 +0800
Message-ID: <20261207105439.380-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796640879; l=1749;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=WoDiyZzMgR1go+sTZjJtn8z34W2C/i8mTllsp4CMnqk=;
 b=8XzsSRIxLPgFMG8S3vt+OpJ20yI/4T75Mytu9sMtQsa3IL4f63yQZ7SBZVm69UsGWHW4IjjRs
 XUb1YIP+jc/Ad36jVgOsPhX6FWpb59ezwsqg1sqEADiZPWZKt/rFIkR
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This series fixes three related concurrency and lifetime bugs in the
ChromeOS EC Type-C altmode implementation (cros_typec_altmode.c and
cros_ec_typec.c), all reproduced and verified in QEMU KVM with KASAN,
PROVE_LOCKING, and DEBUG_OBJECTS_WORK on v7.4-rc4:

1. Drop &adata->lock before calling typec_altmode_vdm() in
   cros_typec_altmode_work() to eliminate an ABBA circular locking
   deadlock between &adata->lock and &dp->lock.
2. Register a devm action calling disable_work_sync(&adata->work) so
   adata->work is synchronized and disabled before altmode release
   frees adata and alt (fixing a slab-use-after-free reproduced with
   both DEBUG_OBJECTS_WORK and KASAN).
3. Disable and re-enable the paired port altmode's adata->work around
   partner altmode unregistration in cros_typec_unregister_altmodes()
   (fixing a slab-use-after-free in dp_altmode_vdm() during partner
   hot-unplug / removal).

All three patches have been verified together with W=1 builds (0 warnings),
checkpatch.pl --strict (0 errors, 0 warnings), and a KUnit lifecycle
suite covering DisplayPort, Thunderbolt, and real typec_displayport
partner-then-port hot-unplug cycles (90 cycles total; 0 KASAN, 0 ODEBUG,
0 LOCKDEP, 0 WARN).

Bin Luo (3):
  platform/chrome: cros_typec_altmode: drop lock before
    typec_altmode_vdm()
  platform/chrome: cros_typec_altmode: disable work on altmode release
  platform/chrome: cros_ec_typec: disable altmode work during partner
    removal

 drivers/platform/chrome/cros_ec_typec.c      |  9 +++
 drivers/platform/chrome/cros_typec_altmode.c | 77 ++++++++++++++++++--
 drivers/platform/chrome/cros_typec_altmode.h | 15 ++++
 3 files changed, 95 insertions(+), 6 deletions(-)

-- 
2.43.0




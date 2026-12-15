Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377701;
	b=LiC1ACOlrSDpMzTDbGIx+AJjQ6eghL8wehARan3fPSz93EzSdckYdgSY7+zrw5uUNLvR
	 5PNvil+te0Bn+yQHLicEbMJsJ5o+UiONHA/on/yIWl0VGJmZ6AWKuvVHZmDtEoREskndt
	 wqunwDACZWnrd37GcW7q7gDdcRaN75bJpwWni4Ruy1GJkj2hYelZoXlq2b5TSybX4wXFm
	 8rsMdPcyaAg1WIAbIgchw6T+PLb3rzhhLavJaVLFaUccxtP003vrzW1KJdiEYh78EEPtr
	 npR9dQhmk9amyaPYqgVab4YAjIFDGpAgmWBMizpeRXqjInLd5JzBXyHsDDCZEVqeSQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WNyQaYQ5ACQk/i+xk+IXsmnNNqQdnt/bgDFLuKI0D5s=;
	b=lbot1Q4S+SoZrXloMRB3CrsO5Ep3D+H94M1wqlDaFkK20L8HG+h5LEZ1zTfG2NWsC1zO
	 LZ53Xrs0yKld7NB+HFRvpFYfSbEtov0OjzmQl0kEiqsZ9QwEv2Ik3Vohn7wajXtHk1max
	 qQFTdwqhQYceScjLM8kVUUY3haQl7r9WhwPUDNdeked/eARQViM9X2iIlKyEsSHkvKiEd
	 +IAv75nkD9uvCpRslzGj8mnTK8M6cINi+kLhFOHL7nf8XEPA4eGCwMY4THy0LdB2YbREh
	 ZnCkBxDPW8FEytT/8mAi1j0gZ75xscwy2kClLmoSPkmx0zb5jRpYnP6piIDsezaODVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmMLC4Gp;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A19F606A31D
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 23:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A19F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmMLC4Gp
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b7bf7aef7eso30677b3.1
        for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 15:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377699; x=1797982499; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WNyQaYQ5ACQk/i+xk+IXsmnNNqQdnt/bgDFLuKI0D5s=;
        b=NmMLC4GpYheu7WS1bfqwa9waJeqYB/Qs6q/ciQtE3FtHx+48b/t2FVMrTvuhpv1Cjc
         v0wa19ywor6DmmI6BA87wouAbWAEruMxge3k5mOdmjkxF+8vlkPMo2d19xSO4vhTar6H
         dj7LNu5Baip6gReN6gzX0/q8Hv/OEWUnVGG2unHmZdHOPv0otL9+Nc67wW7JrcLfsVeq
         pb8jEQcGRB70I1dNxv1UWJY6IZSw8NHBA4Qwi/zMtx4dMUGIt5VTltIMfmtEv1jRsP7R
         +xQKysm511bOOuXhGP73vxm+hAq9fU5rOmALWs802LCAsaKiBaIB474cfMy1kZuNuj6F
         S8SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377699; x=1797982499;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNyQaYQ5ACQk/i+xk+IXsmnNNqQdnt/bgDFLuKI0D5s=;
        b=vwn2JSI8ejPXI+hktS0IEtjWwTlyaknn4b3izb0smkpZe4f9oq4mk00Wmn/smJiVvi
         9GB804bTRS5YpIXK8hJx+0nD9Eylxbtv24xa/o6qStFeJnEihzWUnKlJDEx225EStlw1
         pLuUbPMI+pRlqtFbCd2ggqlMmfNOIiOmuppn3efiJ0JblEWCIz3UsUwxC/U9MxyKkMxK
         3Qd0nlrw+8ONg6+nHdHtGy7oKiUSa+CMngY00xk6pIKN/QHATvRM5qsfymKVat8rvdfW
         Gp+u0IGRmcU//QVFlg9MdteTQbZ0CsT0qwJv+Z2wILQ+mH0U/OywUn4ybzsLkoQC5NKD
         Fntw==
X-Forwarded-Encrypted: i=1; AL+hErHUoM73ouG2/G9UAD2U/MyE6F/rv9cUwCe7Z8RJEdLCZzaJNg9Z3bIiqF+zgcfGxTxDH3Yennhg/tComN0fcgU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGAC2IB4pX5BumitqZhy95pt3qHrDuEEVSPcG2hcJytaXDBdba3
	48M9RYAlfhR3bxyos63GDIJ62Zbd1XIXVhj9Dw2THUUXc55SajMLJA6S
X-Gm-Gg: AZFdTZd2dyPHVtvCDwiK+L+YRK/VB4/yO/DY/pPInAThWPJ85vnOr92vM+zgJm1TeBW
	S/wIu83XCEg4qA4112tF5EioD9+wQZ5H30oIFzOTtjMdlN9v7CZBgclHILn95oSTHynYW1l48oT
	Xc5tbzNN1ePpwzJTGzqRyYswZhRO7ruDdD/Hj/zABgcmWyU4/4tF91OKx44YP0idJODm+Ja00TN
	HNbv+FuYaSyPNq2JT3kbqY4qZjiLCBXTdwKqibmkSldMWHcqQCDO5G4+d1279IMzqHww3l6Tb7D
	I9n7b0lh0+kPOpSejGv3xA76TQGGsQ+EWzw7M2YM+GScojp/eEyTmnnu+LMKsqVdzzHxilxFev6
	nOmTTHM2Kq74BI6VMZZ2D6D1rUoBVSu5IvX0ZcPSEEQSv1fIHdeTlpspAHfxUD+WgiPYMWncPna
	PKCXHHrO8oICp2NiKDISHPattm5b6DrXxoe2QaRsCa9efnp3JxfuU+x5hY1CIDh4I0TsBS9uw/5
	l60bPReMW51qrhQiFpjqxxgt7drIXUmXCXnXtmYW1cF947u0yumtY+wEUcPmi+zIktpHB3kBBRY
	l92lcqqnLK95awBVLfBnkfioCn+nH1m67l17ohq7zCBYN/Pv/LGrLsKStpxre9agkVWSZKeXhQa
	c+reb8p10emnDBEWX/l2aJbDlI1UMmpnmssOXU5Pow0SCdxLYPw==
X-Received: by 2002:a05:690c:f88:b0:8a7:6a41:12db with SMTP id 00721157ae682-8b7bedb314cmr1134667b3.7.1797377699462;
        Tue, 15 Dec 2026 15:34:59 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:5497:db8b:7c46:96c9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8356050sm16355787b3.1.2026.12.15.15.34.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 15:34:58 -0800 (PST)
From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
To: linux-sound@vger.kernel.org
Cc: cychiang@chromium.org,
	tzungbi@kernel.org,
	groeck@chromium.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	bleung@chromium.org,
	chrome-platform@lists.linux.dev
Subject: [PATCH] ASoC: cros_ec_codec: cancel delayed work on removal
Date: Tue, 15 Dec 2026 18:34:39 -0500
Message-ID: <20261215233439.64358-1-xinsheng.zhu.ny@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The EC event notifier callback wov_host_event() can schedule
wov_copy_work. However, wov_remove() only unregisters the notifier
without cancelling any outstanding delayed work.

Cancel the delayed work synchronously after unregistering the
notifier to ensure that it is no longer pending or running when
the component is removed.

Fixes: b6bc07d4360d ("ASoC: cros_ec_codec: support WoV")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
 sound/soc/codecs/cros_ec_codec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/cros_ec_codec.c b/sound/soc/codecs/cros_ec_codec.c
index b6f7016a324a..2e3cdacb2ba8 100644
--- a/sound/soc/codecs/cros_ec_codec.c
+++ b/sound/soc/codecs/cros_ec_codec.c
@@ -872,6 +872,7 @@ static void wov_remove(struct snd_soc_component *component)
 
 	blocking_notifier_chain_unregister(
 			&priv->ec_device->event_notifier, &priv->wov_notifier);
+	cancel_delayed_work_sync(&priv->wov_copy_work);
 }
 
 static int wov_pcm_open(struct snd_soc_component *component,

base-commit: 5e7dfc812a9e2ad339e76653347242efef077f86
-- 
2.54.0 (Apple Git-157)


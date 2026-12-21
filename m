Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877407;
	b=u4eqr36VFcLO8dun2VQc+zwsHry6A13gDstx303a4A+x9hybm1liQuUSzvKV/uQh14ba
	 9BiHRvFYM9X19DGsN0rwK8XhBJ9DSP3VpNa7mW5gnw0yGG2sjW3m6rWe4d0o82uAx/4lt
	 L9653zhK6/6qCJ25gH19Mp/zKU3cnbN7DafxWX3AigPXPyU1aO5u1BHv55zaFESo43Qm7
	 ylgIUl3JrAg0uT8lqNCjEXMtW/leHORj50U4FiJnl092phv1ULiAuT76RbbkCgDdy/WFk
	 lZ0Mdb3sS6JPXlxcbN5Yx1F1etjArh68AaaB4Zlyp2cZDDkXHY1V/7a+aan8dGZTIuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=LKlPvcENL7lvXhj4FJBdSiQn4+RK3EABeowAfSxwL98=;
	b=2tygzCPNrjBIn5gXzxjHMnk7xbSqR92y/+lYyNka6Y8NsWP4TpdOfQGsQAZUAtAoUYRH
	 O+Duz0R5vqrg9GNC6Ct/woZjxoQItJ2uGsgKYLhIUX1SzfLEnrsttWcQPvYz7lmERm1Yd
	 QkAprxlbjO1h46Sz1HPDbcemR2E0PblyALtzks+JUHYWt3nlTfgrQ3eHfdlDN2+qd09kF
	 p7AtsXpAumVYfV7yGtXiAaooEY0IXCedfAT0Y/MM1eGGtyT2RF/4EjqUgS6C51YGl4oX1
	 y2UVewXmggqpUZwMZqtHZbiO2GCjcoEBHATasK9o14uHPCJHtxUMmwWZG4xZdKc9F2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CLaOHEbs;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6C9607B8DF
	for <chrome-platform@lists.linux.dev>; Mon, 21 Dec 2026 18:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6C9607B8DF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CLaOHEbs
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce145bd7so823673f8f.1
        for <chrome-platform@lists.linux.dev>; Mon, 21 Dec 2026 10:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797877405; x=1798482205; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LKlPvcENL7lvXhj4FJBdSiQn4+RK3EABeowAfSxwL98=;
        b=CLaOHEbspyIgETSt33lj2169/olwgguOPxX78W/X0kwKGyRdsSsHgtwR4p0oAxwUog
         oQAkyFKRwxR5eMkqGt0h381sxCBOxnx5XAwUT9H3YRluvJpH3mB9szvM4Y9eQGMkrrgP
         bhyHN5X+P06tLw2JmlYQl8qO5OhoTae+3tPdNyCUEJMd64rWWmXwBClxkh0xxuDs3vQP
         BGkQKSXMEjpj4UeH94ze6LY9CiECgoO56xNPFLIiBob8VUxbZH1fh1JVRnPg1/Jplmoy
         trgtp+ZPCIqCq8gtdQSJhACzj4Bz/MDp0v6L08pZGR/J6iJXY/n7PmnUqxb3y1R1SVYQ
         1/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877405; x=1798482205;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LKlPvcENL7lvXhj4FJBdSiQn4+RK3EABeowAfSxwL98=;
        b=tX9j1Zo+QIx+25Tn+sGTChqzzenT2v9y2dqjLcjHnQMjZNmc/hg2AmoF52yxkKKZ9Y
         bMPKyqfS7uEesJaN0yCY9A31zVyx1DF72GGhuwQuYQdzzd36ziAXFO+5IcBY26/8ROUL
         3xRY2mKAM2MLQoA2+dH8/BWJmraHJLi+KWxQZati5lpzL2SWpFcFXHVvg/aiJ31qCMxE
         ia/QG4buiE8WDSJ4i2fcBWA954EBYQdhvWG5sNDj/t4lpAEObYKn23i6QTcukXYETvqi
         rjsRXP71QY/7bwcgjBHzLHbcFoHzQqJpugaJ3zwnLb3QJZ7kew0hWbPmPCZixuOPMvEr
         65UQ==
X-Forwarded-Encrypted: i=1; AL+hErH0wggpcGaDOdRuqQhzeJG55YMaX+NWKT7BV944FgSovqHS9kS/Csefl1LdhKnVGc/HGj2Mo0cjRZLuE31Cmd0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFN9lzIkIAo4G7nuJkK5UNqfanp/ZYukwW2xPHRSnUyc9Sx+Zp+
	MUrXRBFHBdq/QrN1Gik9r2xrgMNrpjSxJDzwXd5KbCVy+BK9X+bniA7iZAlgz6P9iQE=
X-Gm-Gg: AZFdTZcYU8p1qwvojsNb37vmLz7kDfUs5OTjYroJcjHHLCgo0qYP/FOZ9odJDZojdLQ
	z1tCppE6DooksFvGdgv0bv3Xyz1BVRBUim+5Mh3oJMHfcfP6g+lraE4OaNUe1PhSzGHZIB3SVUG
	rMmfeedhQT5tCQ8630o2sOueHyWEfz4ygYKJjPGbq2Hm8OH/yQscgA6j5MkIjs1iWthwKKDWXMG
	nob2ISOWXDyzTZCmFNg1jJHz72em7fLcLoRvCz3Pqsq8Jy7dBZUXRL+I+/X+4XejUB2CtprW+oF
	VB51bkIHsgZw4Mta1vSOZpsOJwqer8WZg+aYsklRmb0FzyDZm5N70NOEs+eFlDHlAGmkGJncQlA
	kzly9Sog0M6KsfkrIBnfWSoOVuKvzqJ3OkTLP6e8q7NlLmmuEjyg1LZ9GEaDPz0wRRcpQtfPeNu
	SeFOfIyEB53/9KIliUVJDUTbXUpA7LkApfs7BxoIvYWgDXpi4SCOxUQOPhW9VRtiQKAA2KLDo+Q
	/y0lOwHJrRmBnRoNqWXMs38iekVK95yE9KrNBkh3+4km3KUUZ/JhJeKg6oo3mPVX/D87lkaHwYa
	dT51qddsZNm6YgqjDHkBBwLjHfNFD3Q2sRGpmGlW2b6n4JhdqwQXA08MPQazJ8atkyiVKBqaobm
	Stblu4zXBW+jM9sJGGn37oPU4TWxylWUqSNVMSiLSzF0LGCZWfjwHA34eGcBg
X-Received: by 2002:a05:6000:420c:b0:4ef:a59f:69b with SMTP id ffacd0b85a97d-4efa59f0841mr7334114f8f.45.1797877404760;
        Mon, 21 Dec 2026 10:23:24 -0800 (PST)
Received: from localhost (p200300f65f125a08a1e0613b61f67ce7.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a1e0:613b:61f6:7ce7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm11983237f8f.1.2026.12.21.10.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:23:24 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Cheng-Yi Chiang <cychiang@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	David Rhodes <david.rhodes@cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Herve Codina <herve.codina@bootlin.com>,
	Kiseok Jo <kiseok.jo@irondevice.com>,
	Hyunuk Son <hyunuk.son@irondevice.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-sound@vger.kernel.org,
	chrome-platform@lists.linux.dev,
	patches@opensource.cirrus.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 4/6] ASoC: Drop unused assignment of *_device_id driver_data
Date: Mon, 21 Dec 2026 19:22:57 +0100
Message-ID:  <cb189c6b6e98828ed1c2acce928c9b378703c6f1.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=27225; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=bCuiEdSePcOHLXec+nUyAooL4a2fZ6FBsLMji48LYew=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrKW6HUL+iaxHYP/3jUXsOWn5pBt1PQaYu2hRW2 p5lNQAfYw6JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayluhwAKCRCPgPtYfRL+ TlQUCACGNg1dv/kPRZM4zpyjEqNwuUgvR+nJugQuJAlZjhZEHiqcMu75MiJC3tAtADNFoz/JuH6 zC9O98TjuYT4a83IFGybWC+7ieTqEqRSTkCVTVOjoi1+Wh+h25xHqe7i681+ep6Jnl5t0dTMaNz hMWUU6d+9BKlLFfyWRfRHLsjffEODSPUuHV0OrMkNwyrPycOs2cMNUlJ2vQ20otdfIeKUo1GY/W aZaG8DbdRQcqUmot99qvl/RFYuM3XGm6PvUSlTRCZT3nSww4Pgc79QwgHsnL2LaSisF/PyJDtEv YBlAn+8Jdum216KVOyldfpYlqm397myCpyCHid9n81lKOg/9
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

These drivers explicitly set the .driver_data member of various
*_device_id to zero (or in one case to increasing integers) without
relying on these values. Drop these unused assignments.

While touching these lines use designated initializers.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 sound/soc/amd/acp-es8336.c                 |  2 +-
 sound/soc/amd/acp-rt5645.c                 |  2 +-
 sound/soc/codecs/adau1372-spi.c            |  2 +-
 sound/soc/codecs/adau7002.c                |  2 +-
 sound/soc/codecs/adav801.c                 |  2 +-
 sound/soc/codecs/ak4104.c                  |  2 +-
 sound/soc/codecs/aw88399.c                 |  2 +-
 sound/soc/codecs/cros_ec_codec.c           |  2 +-
 sound/soc/codecs/cs35l41-i2c.c             |  2 +-
 sound/soc/codecs/cs35l41-spi.c             | 12 ++++++------
 sound/soc/codecs/cs35l45-spi.c             |  2 +-
 sound/soc/codecs/cs35l56-spi.c             |  4 ++--
 sound/soc/codecs/cs42l42-i2c.c             |  2 +-
 sound/soc/codecs/cs43130.c                 |  2 +-
 sound/soc/codecs/cx2072x.c                 |  2 +-
 sound/soc/codecs/es8316.c                  |  4 ++--
 sound/soc/codecs/es8323.c                  |  2 +-
 sound/soc/codecs/es8326.c                  |  2 +-
 sound/soc/codecs/es8375.c                  |  2 +-
 sound/soc/codecs/idt821034.c               |  2 +-
 sound/soc/codecs/ma5311.c                  |  2 +-
 sound/soc/codecs/max98357a.c               |  4 ++--
 sound/soc/codecs/max98373-i2c.c            |  2 +-
 sound/soc/codecs/max98373-sdw.c            |  2 +-
 sound/soc/codecs/max98388.c                |  2 +-
 sound/soc/codecs/max98390.c                |  2 +-
 sound/soc/codecs/max98396.c                |  4 ++--
 sound/soc/codecs/max98927.c                |  2 +-
 sound/soc/codecs/nau8315.c                 |  4 ++--
 sound/soc/codecs/nau8821.c                 |  2 +-
 sound/soc/codecs/nau8824.c                 |  2 +-
 sound/soc/codecs/nau8825.c                 |  2 +-
 sound/soc/codecs/pcm512x-i2c.c             |  8 ++++----
 sound/soc/codecs/peb2466.c                 |  2 +-
 sound/soc/codecs/rt1015p.c                 |  4 ++--
 sound/soc/codecs/rt5677-spi.c              |  2 +-
 sound/soc/codecs/rt5682s.c                 |  2 +-
 sound/soc/codecs/rt9123.c                  |  2 +-
 sound/soc/codecs/rt9123p.c                 |  2 +-
 sound/soc/codecs/ssm4567.c                 |  2 +-
 sound/soc/codecs/tlv320adcx140.c           |  6 +++---
 sound/soc/codecs/tlv320aic31xx.c           |  2 +-
 sound/soc/codecs/tlv320dac33.c             |  5 +----
 sound/soc/codecs/ts3a227e.c                |  2 +-
 sound/soc/codecs/wm8750.c                  |  4 ++--
 sound/soc/codecs/wm8804-i2c.c              |  4 ++--
 sound/soc/codecs/wm8960.c                  |  4 ++--
 sound/soc/codecs/wsa885x.c                 |  5 +----
 sound/soc/codecs/zl38060.c                 |  2 +-
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c |  2 +-
 50 files changed, 69 insertions(+), 75 deletions(-)

diff --git a/sound/soc/amd/acp-es8336.c b/sound/soc/amd/acp-es8336.c
index f56fd3ae3482..32b2ebf2737d 100644
--- a/sound/soc/amd/acp-es8336.c
+++ b/sound/soc/amd/acp-es8336.c
@@ -296,7 +296,7 @@ static int st_es8336_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id st_audio_acpi_match[] = {
-	{"AMDI8336", 0},
+	{ .id = "AMDI8336" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, st_audio_acpi_match);
diff --git a/sound/soc/amd/acp-rt5645.c b/sound/soc/amd/acp-rt5645.c
index 5c38fa11db7a..fe0f4e0ef09d 100644
--- a/sound/soc/amd/acp-rt5645.c
+++ b/sound/soc/amd/acp-rt5645.c
@@ -176,7 +176,7 @@ static int cz_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id cz_audio_acpi_match[] = {
-	{ "AMDI1002", 0 },
+	{ .id = "AMDI1002" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, cz_audio_acpi_match);
diff --git a/sound/soc/codecs/adau1372-spi.c b/sound/soc/codecs/adau1372-spi.c
index a12961e2fb1e..fd3279ffb756 100644
--- a/sound/soc/codecs/adau1372-spi.c
+++ b/sound/soc/codecs/adau1372-spi.c
@@ -38,7 +38,7 @@ static int adau1372_spi_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id adau1372_spi_id[] = {
-	{ "adau1372", 0 },
+	{ .name = "adau1372" },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, adau1372_spi_id);
diff --git a/sound/soc/codecs/adau7002.c b/sound/soc/codecs/adau7002.c
index 3bf48a80153f..98daa4306032 100644
--- a/sound/soc/codecs/adau7002.c
+++ b/sound/soc/codecs/adau7002.c
@@ -103,7 +103,7 @@ MODULE_DEVICE_TABLE(of, adau7002_dt_ids);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id adau7002_acpi_match[] = {
-	{ "ADAU7002", 0 },
+	{ .id = "ADAU7002" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, adau7002_acpi_match);
diff --git a/sound/soc/codecs/adav801.c b/sound/soc/codecs/adav801.c
index f734c71211da..e286e6adf020 100644
--- a/sound/soc/codecs/adav801.c
+++ b/sound/soc/codecs/adav801.c
@@ -14,7 +14,7 @@
 #include "adav80x.h"
 
 static const struct spi_device_id adav80x_spi_id[] = {
-	{ "adav801", 0 },
+	{ .name = "adav801" },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, adav80x_spi_id);
diff --git a/sound/soc/codecs/ak4104.c b/sound/soc/codecs/ak4104.c
index e23b40e6ed93..3154787df990 100644
--- a/sound/soc/codecs/ak4104.c
+++ b/sound/soc/codecs/ak4104.c
@@ -325,7 +325,7 @@ static const struct of_device_id ak4104_of_match[] = {
 MODULE_DEVICE_TABLE(of, ak4104_of_match);
 
 static const struct spi_device_id ak4104_id_table[] = {
-	{ "ak4104", 0 },
+	{ .name = "ak4104" },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ak4104_id_table);
diff --git a/sound/soc/codecs/aw88399.c b/sound/soc/codecs/aw88399.c
index 1050c56497d6..5ae4967aa0af 100644
--- a/sound/soc/codecs/aw88399.c
+++ b/sound/soc/codecs/aw88399.c
@@ -806,7 +806,7 @@ MODULE_DEVICE_TABLE(i2c, aw88399_i2c_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id aw88399_acpi_match[] = {
-	{ "AWDZ8399", 0 },
+	{ .id = "AWDZ8399" },
 	{ },
 };
 MODULE_DEVICE_TABLE(acpi, aw88399_acpi_match);
diff --git a/sound/soc/codecs/cros_ec_codec.c b/sound/soc/codecs/cros_ec_codec.c
index 63d29d475636..f67da65c62f4 100644
--- a/sound/soc/codecs/cros_ec_codec.c
+++ b/sound/soc/codecs/cros_ec_codec.c
@@ -1062,7 +1062,7 @@ MODULE_DEVICE_TABLE(of, cros_ec_codec_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id cros_ec_codec_acpi_id[] = {
-	{ "GOOG0013", 0 },
+	{ .id = "GOOG0013" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, cros_ec_codec_acpi_id);
diff --git a/sound/soc/codecs/cs35l41-i2c.c b/sound/soc/codecs/cs35l41-i2c.c
index 4b19b3063ca4..1402128aeb0e 100644
--- a/sound/soc/codecs/cs35l41-i2c.c
+++ b/sound/soc/codecs/cs35l41-i2c.c
@@ -71,7 +71,7 @@ MODULE_DEVICE_TABLE(of, cs35l41_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id cs35l41_acpi_match[] = {
-	{ "CSC3541", 0 }, /* Cirrus Logic PnP ID + part ID */
+	{ .id = "CSC3541" }, /* Cirrus Logic PnP ID + part ID */
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, cs35l41_acpi_match);
diff --git a/sound/soc/codecs/cs35l41-spi.c b/sound/soc/codecs/cs35l41-spi.c
index b1be68441287..d1b82fea7f5d 100644
--- a/sound/soc/codecs/cs35l41-spi.c
+++ b/sound/soc/codecs/cs35l41-spi.c
@@ -18,10 +18,10 @@
 #include "cs35l41.h"
 
 static const struct spi_device_id cs35l41_id_spi[] = {
-	{ "cs35l40", 0 },
-	{ "cs35l41", 0 },
-	{ "cs35l51", 0 },
-	{ "cs35l53", 0 },
+	{ .name = "cs35l40" },
+	{ .name = "cs35l41" },
+	{ .name = "cs35l51" },
+	{ .name = "cs35l53" },
 	{}
 };
 
@@ -73,8 +73,8 @@ MODULE_DEVICE_TABLE(of, cs35l41_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id cs35l41_acpi_match[] = {
-	{ "CSC3541", 0 }, /* Cirrus Logic PnP ID + part ID */
-	{ "CLSA3541", 0 }, /* Cirrus Logic PnP ID + part ID */
+	{ .id = "CSC3541" }, /* Cirrus Logic PnP ID + part ID */
+	{ .id = "CLSA3541" }, /* Cirrus Logic PnP ID + part ID */
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, cs35l41_acpi_match);
diff --git a/sound/soc/codecs/cs35l45-spi.c b/sound/soc/codecs/cs35l45-spi.c
index 76f46dc5ab2c..3bbb890e2bb3 100644
--- a/sound/soc/codecs/cs35l45-spi.c
+++ b/sound/soc/codecs/cs35l45-spi.c
@@ -55,7 +55,7 @@ static const struct of_device_id cs35l45_of_match[] = {
 MODULE_DEVICE_TABLE(of, cs35l45_of_match);
 
 static const struct spi_device_id cs35l45_id_spi[] = {
-	{ "cs35l45", 0 },
+	{ .name = "cs35l45" },
 	{}
 };
 MODULE_DEVICE_TABLE(spi, cs35l45_id_spi);
diff --git a/sound/soc/codecs/cs35l56-spi.c b/sound/soc/codecs/cs35l56-spi.c
index 9be173184a9d..1a6a3b2d0207 100644
--- a/sound/soc/codecs/cs35l56-spi.c
+++ b/sound/soc/codecs/cs35l56-spi.c
@@ -51,14 +51,14 @@ static void cs35l56_spi_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id cs35l56_id_spi[] = {
-	{ "cs35l56", 0 },
+	{ .name = "cs35l56" },
 	{}
 };
 MODULE_DEVICE_TABLE(spi, cs35l56_id_spi);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id cs35l56_asoc_acpi_match[] = {
-	{ "CSC355C", 0 },
+	{ .id = "CSC355C" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, cs35l56_asoc_acpi_match);
diff --git a/sound/soc/codecs/cs42l42-i2c.c b/sound/soc/codecs/cs42l42-i2c.c
index 89fed8c5acf6..23900fe2135d 100644
--- a/sound/soc/codecs/cs42l42-i2c.c
+++ b/sound/soc/codecs/cs42l42-i2c.c
@@ -72,7 +72,7 @@ static const struct of_device_id cs42l42_of_match[] = {
 MODULE_DEVICE_TABLE(of, cs42l42_of_match);
 
 static const struct acpi_device_id cs42l42_acpi_match[] = {
-	{"10134242", 0,},
+	{ .id = "10134242" },
 	{}
 };
 MODULE_DEVICE_TABLE(acpi, cs42l42_acpi_match);
diff --git a/sound/soc/codecs/cs43130.c b/sound/soc/codecs/cs43130.c
index 13a5d9245f0d..7c1c08b3249f 100644
--- a/sound/soc/codecs/cs43130.c
+++ b/sound/soc/codecs/cs43130.c
@@ -2821,7 +2821,7 @@ MODULE_DEVICE_TABLE(of, cs43130_of_match);
 
 #if IS_ENABLED(CONFIG_ACPI)
 static const struct acpi_device_id cs43130_acpi_match[] = {
-	{ "CSC4399", 0 },
+	{ .id = "CSC4399" },
 	{}
 };
 
diff --git a/sound/soc/codecs/cx2072x.c b/sound/soc/codecs/cx2072x.c
index 0ad205dbcce4..51ea819da286 100644
--- a/sound/soc/codecs/cx2072x.c
+++ b/sound/soc/codecs/cx2072x.c
@@ -1692,7 +1692,7 @@ MODULE_DEVICE_TABLE(i2c, cx2072x_i2c_id);
 
 #ifdef CONFIG_ACPI
 static struct acpi_device_id cx2072x_acpi_match[] = {
-	{ "14F10720", 0 },
+	{ .id = "14F10720" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, cx2072x_acpi_match);
diff --git a/sound/soc/codecs/es8316.c b/sound/soc/codecs/es8316.c
index 9eb3d2f196dd..8c70b53f8c0c 100644
--- a/sound/soc/codecs/es8316.c
+++ b/sound/soc/codecs/es8316.c
@@ -922,8 +922,8 @@ MODULE_DEVICE_TABLE(of, es8316_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id es8316_acpi_match[] = {
-	{"ESSX8316", 0},
-	{"ESSX8336", 0},
+	{ .id = "ESSX8316" },
+	{ .id = "ESSX8336" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, es8316_acpi_match);
diff --git a/sound/soc/codecs/es8323.c b/sound/soc/codecs/es8323.c
index 4cd9ddc48412..d7612f95da3f 100644
--- a/sound/soc/codecs/es8323.c
+++ b/sound/soc/codecs/es8323.c
@@ -800,7 +800,7 @@ static const struct i2c_device_id es8323_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, es8323_i2c_id);
 
 static const struct acpi_device_id es8323_acpi_match[] = {
-	{ "ESSX8323", 0 },
+	{ .id = "ESSX8323" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, es8323_acpi_match);
diff --git a/sound/soc/codecs/es8326.c b/sound/soc/codecs/es8326.c
index 23e6f2c888ff..78b201bba4a0 100644
--- a/sound/soc/codecs/es8326.c
+++ b/sound/soc/codecs/es8326.c
@@ -1522,7 +1522,7 @@ MODULE_DEVICE_TABLE(of, es8326_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id es8326_acpi_match[] = {
-	{"ESSX8326", 0},
+	{ .id = "ESSX8326" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, es8326_acpi_match);
diff --git a/sound/soc/codecs/es8375.c b/sound/soc/codecs/es8375.c
index 7bb6c8d3a778..fb748b261f5d 100644
--- a/sound/soc/codecs/es8375.c
+++ b/sound/soc/codecs/es8375.c
@@ -777,7 +777,7 @@ MODULE_DEVICE_TABLE(i2c, es8375_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id es8375_acpi_match[] = {
-	{"ESSX8375", 0},
+	{ .id = "ESSX8375" },
 	{},
 };
 
diff --git a/sound/soc/codecs/idt821034.c b/sound/soc/codecs/idt821034.c
index bcbcf615cf40..3a76abffcc1d 100644
--- a/sound/soc/codecs/idt821034.c
+++ b/sound/soc/codecs/idt821034.c
@@ -1131,7 +1131,7 @@ static const struct of_device_id idt821034_of_match[] = {
 MODULE_DEVICE_TABLE(of, idt821034_of_match);
 
 static const struct spi_device_id idt821034_id_table[] = {
-	{ "idt821034", 0 },
+	{ .name = "idt821034" },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, idt821034_id_table);
diff --git a/sound/soc/codecs/ma5311.c b/sound/soc/codecs/ma5311.c
index 0cc683177282..f3f89770ad67 100644
--- a/sound/soc/codecs/ma5311.c
+++ b/sound/soc/codecs/ma5311.c
@@ -2269,7 +2269,7 @@ static int ma5311_i2c_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id ma5311_i2c_id[] = {
-	{ .name = "ma5311", .driver_data = 0 },
+	{ .name = "ma5311" },
 	{ }
 };
 
diff --git a/sound/soc/codecs/max98357a.c b/sound/soc/codecs/max98357a.c
index 0510d47d50eb..392cd186c2d3 100644
--- a/sound/soc/codecs/max98357a.c
+++ b/sound/soc/codecs/max98357a.c
@@ -160,8 +160,8 @@ MODULE_DEVICE_TABLE(of, max98357a_device_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98357a_acpi_match[] = {
-	{ "MX98357A", 0 },
-	{ "MX98360A", 0 },
+	{ .id = "MX98357A" },
+	{ .id = "MX98360A" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, max98357a_acpi_match);
diff --git a/sound/soc/codecs/max98373-i2c.c b/sound/soc/codecs/max98373-i2c.c
index c7c728f7983e..61ec28c32e31 100644
--- a/sound/soc/codecs/max98373-i2c.c
+++ b/sound/soc/codecs/max98373-i2c.c
@@ -607,7 +607,7 @@ MODULE_DEVICE_TABLE(of, max98373_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98373_acpi_match[] = {
-	{ "MX98373", 0 },
+	{ .id = "MX98373" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, max98373_acpi_match);
diff --git a/sound/soc/codecs/max98373-sdw.c b/sound/soc/codecs/max98373-sdw.c
index a1b8820849c3..bee8ef56c0e7 100644
--- a/sound/soc/codecs/max98373-sdw.c
+++ b/sound/soc/codecs/max98373-sdw.c
@@ -840,7 +840,7 @@ MODULE_DEVICE_TABLE(of, max98373_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98373_acpi_match[] = {
-	{ "MX98373", 0 },
+	{ .id = "MX98373" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, max98373_acpi_match);
diff --git a/sound/soc/codecs/max98388.c b/sound/soc/codecs/max98388.c
index 7d465939423f..eb26d53328cc 100644
--- a/sound/soc/codecs/max98388.c
+++ b/sound/soc/codecs/max98388.c
@@ -1005,7 +1005,7 @@ static const struct of_device_id max98388_of_match[] = {
 MODULE_DEVICE_TABLE(of, max98388_of_match);
 
 static const struct acpi_device_id max98388_acpi_match[] = {
-	{ "ADS8388", 0 },
+	{ .id = "ADS8388" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, max98388_acpi_match);
diff --git a/sound/soc/codecs/max98390.c b/sound/soc/codecs/max98390.c
index 537134bc6414..8c1ece22f93b 100644
--- a/sound/soc/codecs/max98390.c
+++ b/sound/soc/codecs/max98390.c
@@ -1124,7 +1124,7 @@ MODULE_DEVICE_TABLE(of, max98390_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98390_acpi_match[] = {
-	{ "MX98390", 0 },
+	{ .id = "MX98390" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, max98390_acpi_match);
diff --git a/sound/soc/codecs/max98396.c b/sound/soc/codecs/max98396.c
index e8bbfc2667dd..fb46c777e8a5 100644
--- a/sound/soc/codecs/max98396.c
+++ b/sound/soc/codecs/max98396.c
@@ -1919,8 +1919,8 @@ MODULE_DEVICE_TABLE(of, max98396_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98396_acpi_match[] = {
-	{ "ADS8396", 0 },
-	{ "ADS8397", 0 },
+	{ .id = "ADS8396" },
+	{ .id = "ADS8397" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, max98396_acpi_match);
diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index 5a753500c556..aabc547bd26b 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -905,7 +905,7 @@ MODULE_DEVICE_TABLE(of, max98927_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98927_acpi_match[] = {
-	{ "MX98927", 0 },
+	{ .id = "MX98927" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, max98927_acpi_match);
diff --git a/sound/soc/codecs/nau8315.c b/sound/soc/codecs/nau8315.c
index a4f4ea23222c..465c85e59e4b 100644
--- a/sound/soc/codecs/nau8315.c
+++ b/sound/soc/codecs/nau8315.c
@@ -144,8 +144,8 @@ MODULE_DEVICE_TABLE(of, nau8315_device_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id nau8315_acpi_match[] = {
-	{ "NVTN2010", 0 },
-	{ "NVTN2012", 0},
+	{ .id = "NVTN2010" },
+	{ .id = "NVTN2012" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, nau8315_acpi_match);
diff --git a/sound/soc/codecs/nau8821.c b/sound/soc/codecs/nau8821.c
index 7f1394983ee6..6325a1a26173 100644
--- a/sound/soc/codecs/nau8821.c
+++ b/sound/soc/codecs/nau8821.c
@@ -2014,7 +2014,7 @@ MODULE_DEVICE_TABLE(of, nau8821_of_ids);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id nau8821_acpi_match[] = {
-	{ "NVTN2020", 0 },
+	{ .id = "NVTN2020" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, nau8821_acpi_match);
diff --git a/sound/soc/codecs/nau8824.c b/sound/soc/codecs/nau8824.c
index 45a06069056d..08b3123b8a37 100644
--- a/sound/soc/codecs/nau8824.c
+++ b/sound/soc/codecs/nau8824.c
@@ -2067,7 +2067,7 @@ MODULE_DEVICE_TABLE(of, nau8824_of_ids);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id nau8824_acpi_match[] = {
-	{ "10508824", 0 },
+	{ .id = "10508824" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, nau8824_acpi_match);
diff --git a/sound/soc/codecs/nau8825.c b/sound/soc/codecs/nau8825.c
index 03768e099e0e..0640c9c9bdf7 100644
--- a/sound/soc/codecs/nau8825.c
+++ b/sound/soc/codecs/nau8825.c
@@ -2978,7 +2978,7 @@ MODULE_DEVICE_TABLE(of, nau8825_of_ids);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id nau8825_acpi_match[] = {
-	{ "10508825", 0 },
+	{ .id = "10508825" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, nau8825_acpi_match);
diff --git a/sound/soc/codecs/pcm512x-i2c.c b/sound/soc/codecs/pcm512x-i2c.c
index 836865d11d22..af6e26e37f88 100644
--- a/sound/soc/codecs/pcm512x-i2c.c
+++ b/sound/soc/codecs/pcm512x-i2c.c
@@ -62,10 +62,10 @@ MODULE_DEVICE_TABLE(of, pcm512x_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id pcm512x_acpi_match[] = {
-	{ "104C5121", 0 },
-	{ "104C5122", 0 },
-	{ "104C5141", 0 },
-	{ "104C5142", 0 },
+	{ .id = "104C5121" },
+	{ .id = "104C5122" },
+	{ .id = "104C5141" },
+	{ .id = "104C5142" },
 	{ },
 };
 MODULE_DEVICE_TABLE(acpi, pcm512x_acpi_match);
diff --git a/sound/soc/codecs/peb2466.c b/sound/soc/codecs/peb2466.c
index c9b8a459c795..5e39e32e020c 100644
--- a/sound/soc/codecs/peb2466.c
+++ b/sound/soc/codecs/peb2466.c
@@ -2038,7 +2038,7 @@ static const struct of_device_id peb2466_of_match[] = {
 MODULE_DEVICE_TABLE(of, peb2466_of_match);
 
 static const struct spi_device_id peb2466_id_table[] = {
-	{ "peb2466", 0 },
+	{ .name = "peb2466" },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, peb2466_id_table);
diff --git a/sound/soc/codecs/rt1015p.c b/sound/soc/codecs/rt1015p.c
index 3bd48b7c8b59..c1510a4e9f1b 100644
--- a/sound/soc/codecs/rt1015p.c
+++ b/sound/soc/codecs/rt1015p.c
@@ -133,8 +133,8 @@ MODULE_DEVICE_TABLE(of, rt1015p_device_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt1015p_acpi_match[] = {
-	{ "RTL1015", 0},
-	{ "RTL1019", 0},
+	{ .id = "RTL1015" },
+	{ .id = "RTL1019" },
 	{ },
 };
 MODULE_DEVICE_TABLE(acpi, rt1015p_acpi_match);
diff --git a/sound/soc/codecs/rt5677-spi.c b/sound/soc/codecs/rt5677-spi.c
index 0b2166082437..c05a1977c400 100644
--- a/sound/soc/codecs/rt5677-spi.c
+++ b/sound/soc/codecs/rt5677-spi.c
@@ -636,7 +636,7 @@ MODULE_DEVICE_TABLE(acpi, rt5677_spi_acpi_id);
 #endif
 
 static const struct spi_device_id rt5677_spi_ids[] = {
-	{ "rt5677", 0 },
+	{ .name = "rt5677" },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, rt5677_spi_ids);
diff --git a/sound/soc/codecs/rt5682s.c b/sound/soc/codecs/rt5682s.c
index 60f4ccd982ee..18bbb02676a1 100644
--- a/sound/soc/codecs/rt5682s.c
+++ b/sound/soc/codecs/rt5682s.c
@@ -3346,7 +3346,7 @@ static const struct of_device_id rt5682s_of_match[] = {
 MODULE_DEVICE_TABLE(of, rt5682s_of_match);
 
 static const struct acpi_device_id rt5682s_acpi_match[] = {
-	{"RTL5682", 0,},
+	{ .id = "RTL5682" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, rt5682s_acpi_match);
diff --git a/sound/soc/codecs/rt9123.c b/sound/soc/codecs/rt9123.c
index f71742f8e5e7..7ed41388c863 100644
--- a/sound/soc/codecs/rt9123.c
+++ b/sound/soc/codecs/rt9123.c
@@ -490,7 +490,7 @@ MODULE_DEVICE_TABLE(of, rt9123_device_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt9123_acpi_match[] = {
-	{ "RT9123", 0 },
+	{ .id = "RT9123" },
 	{}
 };
 MODULE_DEVICE_TABLE(acpi, rt9123_acpi_match);
diff --git a/sound/soc/codecs/rt9123p.c b/sound/soc/codecs/rt9123p.c
index b4cde6531806..6da0fc20cc1e 100644
--- a/sound/soc/codecs/rt9123p.c
+++ b/sound/soc/codecs/rt9123p.c
@@ -149,7 +149,7 @@ MODULE_DEVICE_TABLE(of, rt9123p_device_id);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt9123p_acpi_match[] = {
-	{ "RT9123P", 0 },
+	{ .id = "RT9123P" },
 	{}
 };
 MODULE_DEVICE_TABLE(acpi, rt9123p_acpi_match);
diff --git a/sound/soc/codecs/ssm4567.c b/sound/soc/codecs/ssm4567.c
index 2628e291a970..bb7f1512de49 100644
--- a/sound/soc/codecs/ssm4567.c
+++ b/sound/soc/codecs/ssm4567.c
@@ -501,7 +501,7 @@ MODULE_DEVICE_TABLE(of, ssm4567_of_match);
 #ifdef CONFIG_ACPI
 
 static const struct acpi_device_id ssm4567_acpi_match[] = {
-	{ "INT343B", 0 },
+	{ .id = "INT343B" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, ssm4567_acpi_match);
diff --git a/sound/soc/codecs/tlv320adcx140.c b/sound/soc/codecs/tlv320adcx140.c
index ba1013b40fbf..e9d43c1c4267 100644
--- a/sound/soc/codecs/tlv320adcx140.c
+++ b/sound/soc/codecs/tlv320adcx140.c
@@ -1338,9 +1338,9 @@ static int adcx140_i2c_probe(struct i2c_client *i2c)
 }
 
 static const struct i2c_device_id adcx140_i2c_id[] = {
-	{ .name = "tlv320adc3140", .driver_data = 0 },
-	{ .name = "tlv320adc5140", .driver_data = 1 },
-	{ .name = "tlv320adc6140", .driver_data = 2 },
+	{ .name = "tlv320adc3140" },
+	{ .name = "tlv320adc5140" },
+	{ .name = "tlv320adc6140" },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, adcx140_i2c_id);
diff --git a/sound/soc/codecs/tlv320aic31xx.c b/sound/soc/codecs/tlv320aic31xx.c
index c9fd93e26468..1390a33c6c02 100644
--- a/sound/soc/codecs/tlv320aic31xx.c
+++ b/sound/soc/codecs/tlv320aic31xx.c
@@ -1480,7 +1480,7 @@ MODULE_DEVICE_TABLE(of, tlv320aic31xx_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id aic31xx_acpi_match[] = {
-	{ "10TI3100", 0 },
+	{ .id = "10TI3100" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, aic31xx_acpi_match);
diff --git a/sound/soc/codecs/tlv320dac33.c b/sound/soc/codecs/tlv320dac33.c
index 75bda2cc8c71..8730bfc59f12 100644
--- a/sound/soc/codecs/tlv320dac33.c
+++ b/sound/soc/codecs/tlv320dac33.c
@@ -1533,10 +1533,7 @@ static void dac33_i2c_remove(struct i2c_client *client)
 }
 
 static const struct i2c_device_id tlv320dac33_i2c_id[] = {
-	{
-		.name = "tlv320dac33",
-		.driver_data = 0,
-	},
+	{ .name = "tlv320dac33" },
 	{ },
 };
 MODULE_DEVICE_TABLE(i2c, tlv320dac33_i2c_id);
diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index dfd16ac19469..756d97242899 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -438,7 +438,7 @@ MODULE_DEVICE_TABLE(of, ts3a227e_of_match);
 
 #ifdef CONFIG_ACPI
 static struct acpi_device_id ts3a227e_acpi_match[] = {
-	{ "104C227E", 0 },
+	{ .id = "104C227E" },
 	{},
 };
 MODULE_DEVICE_TABLE(acpi, ts3a227e_acpi_match);
diff --git a/sound/soc/codecs/wm8750.c b/sound/soc/codecs/wm8750.c
index 439763e3944e..d6f2e08adeb5 100644
--- a/sound/soc/codecs/wm8750.c
+++ b/sound/soc/codecs/wm8750.c
@@ -775,8 +775,8 @@ static int wm8750_spi_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id wm8750_spi_ids[] = {
-	{ "wm8750", 0 },
-	{ "wm8987", 0 },
+	{ .name = "wm8750" },
+	{ .name = "wm8987" },
 	{ },
 };
 MODULE_DEVICE_TABLE(spi, wm8750_spi_ids);
diff --git a/sound/soc/codecs/wm8804-i2c.c b/sound/soc/codecs/wm8804-i2c.c
index 3c49abd33d28..e504f1f77435 100644
--- a/sound/soc/codecs/wm8804-i2c.c
+++ b/sound/soc/codecs/wm8804-i2c.c
@@ -46,8 +46,8 @@ MODULE_DEVICE_TABLE(of, wm8804_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id wm8804_acpi_match[] = {
-	{ "1AEC8804", 0 }, /* Wolfson PCI ID + part ID */
-	{ "10138804", 0 }, /* Cirrus Logic PCI ID + part ID */
+	{ .id = "1AEC8804" }, /* Wolfson PCI ID + part ID */
+	{ .id = "10138804" }, /* Cirrus Logic PCI ID + part ID */
 	{ },
 };
 MODULE_DEVICE_TABLE(acpi, wm8804_acpi_match);
diff --git a/sound/soc/codecs/wm8960.c b/sound/soc/codecs/wm8960.c
index d77397d8efcb..c61e83622914 100644
--- a/sound/soc/codecs/wm8960.c
+++ b/sound/soc/codecs/wm8960.c
@@ -1578,8 +1578,8 @@ MODULE_DEVICE_TABLE(of, wm8960_of_match);
 
 #if defined(CONFIG_ACPI)
 static const struct acpi_device_id wm8960_acpi_match[] = {
-	{ "1AEC8960", 0 }, /* Wolfson PCI ID + part ID */
-	{ "10138960", 0 }, /* Cirrus Logic PCI ID + part ID */
+	{ .id = "1AEC8960" }, /* Wolfson PCI ID + part ID */
+	{ .id = "10138960" }, /* Cirrus Logic PCI ID + part ID */
 	{ },
 };
 MODULE_DEVICE_TABLE(acpi, wm8960_acpi_match);
diff --git a/sound/soc/codecs/wsa885x.c b/sound/soc/codecs/wsa885x.c
index 2582b4945a9b..3becdd9ac43c 100644
--- a/sound/soc/codecs/wsa885x.c
+++ b/sound/soc/codecs/wsa885x.c
@@ -1519,10 +1519,7 @@ static const struct of_device_id wsa885x_dt_match[] = {
 MODULE_DEVICE_TABLE(of, wsa885x_dt_match);
 
 static const struct i2c_device_id wsa885x_id[] = {
-	{
-		.name = "wsa885x",
-		.driver_data = 0,
-	},
+	{ .name = "wsa885x" },
 	{}
 };
 MODULE_DEVICE_TABLE(i2c, wsa885x_id);
diff --git a/sound/soc/codecs/zl38060.c b/sound/soc/codecs/zl38060.c
index a9bf18f80714..4acfede6314e 100644
--- a/sound/soc/codecs/zl38060.c
+++ b/sound/soc/codecs/zl38060.c
@@ -622,7 +622,7 @@ static const struct of_device_id zl38_dt_ids[] = {
 MODULE_DEVICE_TABLE(of, zl38_dt_ids);
 
 static const struct spi_device_id zl38_spi_ids[] = {
-	{ "zl38060", 0 },
+	{ .name = "zl38060" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(spi, zl38_spi_ids);
diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
index 2f4f73c2c44c..af4fc8e143e5 100644
--- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
@@ -1901,7 +1901,7 @@ static int mt8901_afe_pcm_dev_probe(struct platform_device *pdev)
 
 /* ACPI HID of the MT8901 AFE */
 static const struct acpi_device_id mt8901_afe_acpi_match[] = {
-	{ "NVDA9022", 0 },
+	{ .id = "NVDA9022" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, mt8901_afe_acpi_match);
-- 
2.56.0.rc1


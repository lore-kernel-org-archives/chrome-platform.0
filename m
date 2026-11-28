Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875307;
	b=cBx74/xuAt2/MWYNCULLeMC+eHJIfRaClTwPyDx7GwHKX3SffKR9UCZYhB8qSZcbitjS
	 dbQ2N6uy3DAhHzLK5VdtHnXDKnzY3faYwLXuFSxC2lC2F1YBgJ54rzsPbA1E49dX3IhrR
	 Xjy8lkyTDj8i7N0ByOzy+3HfjZs2dRsriWK5wjVLXC84/5ugG2AJY1RMsL57bGFn9fPQl
	 yBPJygNuHBWEkjTqUm7DL8kZ4gqKKCeHyeIMUB6VtvzhjjTfceMiplovApJMSVYsjHpW9
	 uegc19kSiORJB+V7yBrccgiT3nTZ6hSnP53FKPS7qTiNjyGRmJ5ZaDHJNYi9gnNCI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HJn84ZfJNZIuHrzv0CHcIfvwZwaHinXtB9Ojn/nATMM=;
	b=Fp5r1Iiv5ZNcjvCbPjz0zsVITDuPp5jKW1CvoLAVkj2uCBxbSql7etT/a5TDFDODPfaY
	 hI9XgcaKlhj7arMc3NQYmzJOIrdJR/JlrQu+YK27TzuEiqlD2euU8QCgvam2Lzyy0zorO
	 X/WzFMXQWEJk7DJNGOTthPyEFv90ccqbUnUtglt+1SXMXZQYKlfFB+y3Kpco2W1Z74HEm
	 aSjb/uUNxrDHII4foDhVf6uKrrGuom5pPxl9fxc43CWLboDKikfmhkbA02GPzB5KfCIl2
	 0dfPwwoWyq+XqVpl0d665XXcFeRg3IsOpgiuVt0/AQvFoIM2rEJTQRd7hyzLOWuNDRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVESSBEN;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5824606A324
	for <chrome-platform@lists.linux.dev>; Sat, 28 Nov 2026 14:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5824606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVESSBEN
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so145315eec.1
        for <chrome-platform@lists.linux.dev>; Sat, 28 Nov 2026 06:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795875306; x=1796480106; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HJn84ZfJNZIuHrzv0CHcIfvwZwaHinXtB9Ojn/nATMM=;
        b=CVESSBENI2fnmtR5tNahGr9pNtL6Tf+gUoUq3Z1s5CJAwlTvcsqOOdhUjFl5PvMW7W
         H7M1h36tFSF1fq++OElAw3S+9Ngc3f23sv+OzOthT835RRue9EX8VqexW1v3X22fTrOo
         dAsBD4+nHrUq9yRJzOwAIvLCOKtx+jVq4FVmnj3BBp0NzdlcnebQf5fP0hNvOtswF3g6
         YLbRJ9oImce8VqAm9bvPqyAp2yG1ZGl5smJMeqciYpK7a8JvBmfhN0CfA4dIwF5eTSOI
         KQiBc1febRx3L4MQPNhpUC4v4xTwLrJ+5gCleO01UGhVPchnqmuOnTrgWe4MnUmxQw/Z
         yQPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795875306; x=1796480106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HJn84ZfJNZIuHrzv0CHcIfvwZwaHinXtB9Ojn/nATMM=;
        b=qnqhEtQ4YkEZ8KC5TD3T89Jz1fP0zoAvKSHY9eMdu81+F1ymZTlXqx/ZEWSQUgKOgb
         kJ0IoW9k7W2t6ZieXSd13XvMvFL7Ep+eEA4glr9eOd7CttAzfFEBMGtmw9LcvILdNuXe
         qGjwfppgcyUXOCn7gZQQ5wVza113rHpTF81kNUeAbPKcIZ0FwEDRzkk+o7KlI1D4bsah
         aJ1+elp0IB5yoAgYMaTf3757Duq18CZsCXCtguFxMmVuS4Z2BeoiLSFJQIzncBtGZvvb
         hMBJ5ibcYK/5qYLdlx1asnkv+DWwpTgjbIVpAD3ga+3MIUz8m0Mt2zbFOSdTfIxzu+qY
         xohg==
X-Forwarded-Encrypted: i=1; AL+hErFlCgBX74QPwPqkcG8YctHWpasqLZVP8r8fisMmAphkUrtiPUOgvVQJuqMIciKFCM8uh90E7eu7Xe5HAmqIKzs=@lists.linux.dev
X-Gm-Message-State: APuU4Z/16Q958iUSYn++2VuQq3BDYZr+owFXF7TiQUA/XeAelUSQl0LB
	4ka41SiNKAkikBP5MJPLlazAcOlD0aLlAt6h7dsk6mt1wkljnN1lZCzZ
X-Gm-Gg: AZFdTZePJ/LAPC36zyzAMu+UFptqPHmU4FvOik1yb6kya1gFHGBxwZixIEQgm7fnurJ
	oSJKMKKBIexwAKbowdUwxUH21vVwN9FEd9P+sRmWkgMXb3ZhJBkcne9LJ1KOSVtePl+rSd3T71Q
	AaEdcfxD5/hhTDzwKJRyTT7LvM7dWohkTuFNELArFS29eYo1G+omJ9PRe98pCmhlqWQ6qcwOstU
	6eNGmvTLeAVnA90uL8ebOWbm4vn3ryNhHIhQDJ/GwWepkqCbCk7pBWELIOwxDXVwiOvyjiuXFo8
	Yr5Aq7DCV1XMyb4VOytOn9B/ANw+4cZZzgvwLYiTN1dDTmSJkoY2IWn/9DgZ0/X/EeDtUngaGl8
	etlvAz6Ir0FZFTkEGhomj+ssIGdHu+xhv+PhLYYo7urZsqLvBhS8YhOkapq66+9TjsJyDlyBL7D
	lYUSaxDhvHIgGIzRvh7rtracwWW80smoZKHAiexSbf14CSq4dXBO2l8omnii4xB61LAUbpwrXuk
	KWXt8oSGOhXQN4u+RPXAgFvKK2T4LDE8QLX1I3kJUDQGTsihQcOto1hcoT+o+RICCuWTLojXDjz
	m6Fdk9d7CeRBL+IjTZm0C10fWQUvgPQ1bpjTz2CGfcl1QRx58pmuFXQlzZZHVWpwu/mBsmyMi3k
	O5QjbWUUyKhAZel97P9SQCURDJDnk
X-Received: by 2002:a05:7300:f797:b0:386:95e7:848c with SMTP id 5a478bee46e88-38695e79009mr24469794eec.7.1795875305781;
        Sat, 28 Nov 2026 06:15:05 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:241f:982d:147f:bf76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm87185893eec.6.2026.11.28.06.14.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 06:15:05 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Leilk Liu <leilk.liu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-spi@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH 1/6] dt-bindings: spi: mediatek,spi-mt65xx: Add MT8189
Date: Sat, 28 Nov 2026 19:44:25 +0530
Message-ID: <20261128141443.13065-2-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261128141443.13065-1-sinha.aryan03@gmail.com>
References: <20261128141443.13065-1-sinha.aryan03@gmail.com>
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

The SPI controllers on MT8189 use the same IPM design as MT6991, so add
the MT8189 compatible with mediatek,mt6991-spi as the fallback, the same
way MT8196 does.

The vendor driver's MT8189 data differs from MT6991 only in not setting
must_tx. That makes no difference here, the driver then just supplies a
dummy TX buffer for RX-only transfers.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml b/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml
index 3bf3eb1f8..34e833745 100644
--- a/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml
+++ b/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml
@@ -41,6 +41,7 @@ properties:
           - const: mediatek,spi-ipm
       - items:
           - enum:
+              - mediatek,mt8189-spi
               - mediatek,mt8196-spi
           - const: mediatek,mt6991-spi
       - items:
-- 
2.46.0


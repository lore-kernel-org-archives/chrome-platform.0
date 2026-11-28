Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875321;
	b=0bT4YrvR+3F+daoOOvXXmRHNQv5p5FD3wuyikHCviVXKX1ZNrM76PsVRMGCpsOgBwe2r
	 9d+vOoP/2c3eUDFJ4b4ENpHAjm1uKpPuanBqwYNzmK8NO+X79AJuBniEOiPQHUbfAi8Dj
	 ftyJkNdq3Cu+CoKrJdAbbpEdqTccOHMkwHHCzTgh6ADJCNybMIKY4r0ky2LwmXFLF6VLh
	 IhB3We3JJmllBzWbOqeJVI8TA/fpand9WxXM7iC+VVrB+LWEKo/g+jvSlFoQhbId5GiH1
	 LYhQbyjJdnbA9JYfOIPEzEYIdiVB03FYnIDYk7Omd7Iw3eId9JckDUXa4UkfgtAxWDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=he4/rKCDgbdZk3ll2x91Vj1rujh0RIHLy9dZg3Zrwz0=;
	b=tAFg7f50xOXH+WoEnwa8CjCsEM2Sy4U2Ai9H2fXlgZzh+PRebzLWS/GNuUPTV0r49bVy
	 ABdrrIK2OL+aMG2MluqpQH1gOD0PC0K9UpJSfCBzsTVBnk7kID1us6NjJlZZ6V72Z1oA6
	 fpTccy9li8L8oDj6F37lov2WZJib7+yJZPCoQuetV/71qgMfzU89CpvZmIY3n5xLkd5MF
	 Z6+9+cSUwtBOFB6PTE352eqd88J+Uin/4/TtViIiqLIHy/uvIsNJpdENgSXj6PIMTsZDG
	 07RVSsvqVR3e0jHFPhO12h1UK2Oj5bKNHQqlfBjRe7nrUMdCI2/XGaslniNI0amPRtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGXSlUG7;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC127606A324
	for <chrome-platform@lists.linux.dev>; Sat, 28 Nov 2026 14:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC127606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGXSlUG7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so7906994eec.0
        for <chrome-platform@lists.linux.dev>; Sat, 28 Nov 2026 06:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795875320; x=1796480120; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=he4/rKCDgbdZk3ll2x91Vj1rujh0RIHLy9dZg3Zrwz0=;
        b=TGXSlUG76poa6c3Sn0k1VfNyawOo0FCoRtrGraWtcHhA9x1q1PA1UlODtWO2lcplsm
         XroSwI/aXEmn4zpKgK4noJgWkbn80V3BoTKAVGpSfBAft2dxjmI+GgTJ2U4ZCXw1BVC2
         UoeEIp4Q1z9XRvrBei6FTf2EB/VgLk1GtfJtuXwL7ig8BtkIU0o1X217WXLPpaNJyCjs
         W0DiIj+SRjICh3qnFcn7ayS9nrKfveKDD+JSS4NyGquuZPUQLpx08cKXDpf8ENvOzHEN
         M6LRZdARNQxchTMbxmQ2R74EM9cYUgJthww9gYLzdhSuJo92JBzJKf10NBXLRB6x5Gwp
         R0zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795875320; x=1796480120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=he4/rKCDgbdZk3ll2x91Vj1rujh0RIHLy9dZg3Zrwz0=;
        b=lvJu36628L6GtaItWFrPZxCfhOMSGlsSExxWFWDKymWRt+I8DTdyhNf1DljtvQFT0X
         Gab8IbL+AJzThg8viiiIHB10xWV8RBNL3Ih9MrKsBPXZD/G7jlxXJ/1a/oN3ydCJyNln
         UHbb1Wmq8BjfoZQNpkxqAkM78GYbCe87coVVINvASVRsKvLm6jKzHSYIhzHLW5xYR12+
         +RjIGRi/CkkHiPZYiRK2chn4HMGap2kRUNJrdKealIv48hP+E+ziBXKcxholGC5cG1q8
         31gZorM+dfpaHeJjYAUCg3S86LbPNhYRdNI9dKpiBeg1dS+6y+cQyMFTqvlVxqZq/gYo
         G+pQ==
X-Forwarded-Encrypted: i=1; AL+hErHKGD/zTUxwbDZEBDWk5IXFt/Wg/TI/0EcgwYOtDlwKAYkItQ3yYGsm0YsU6GcUn6+s4VgsGVqMaGKmrhR3GCs=@lists.linux.dev
X-Gm-Message-State: APuU4Z+LPvY/5O9lF1JZ3KMknSd1DKCNAvuwrXotK2zJ5FbqvZoUAp2c
	K8eD0NhUgq60VoWBK7BjR/THhGpAPRKj3g13HbTXwh6vkENJjItZQJsW
X-Gm-Gg: AZFdTZdYOHjkvrSRuzdERrXSvp0b9bCdE9YmPaa+LMLmhuoP7HTj8HCLYE3fiMsFv2u
	/JGBV4QrHp3K76RB60xE2REAwtOBCjd0UWikM3nnTg4flT7s52jCzWUriBwDT2fDP6SolGCCz7W
	MAmcCQjO/YYFg3FDqI1+wUZch98crY52omF4IyDvGInDMgcngL149k1S9nK8i5Vb+UU3wIlMKAI
	sd8loyDnIFfozs56SsRyZKWkRvrYaD6HmCjoJhse8qI8gOwS0ddYQ55FbNiBwgDwAfeV2yc0IbB
	Zlcsxkw3modqtyabj8Pbs3ktfemehuT4YPClMC1iwf0HNsGlzGNE/OS6sFnSrv65sC8oEZgUjj4
	XJ0WkroivKLrrIQRavkBLiPqmW2JmSEcn/Mk/BEceNGANdR5n4XA35cEpsfRSvbZFF5gfP5oWh0
	r4TXwSTi1cRLyPcA4fM13HspHyocRv5cjpMsJIPuADIVcXYKRJT8tG3SzcO5oqETZUn00BlU/h7
	OwqkotBJBCJkJN+2duBSjJekDWo+kX+S5EaOIfrY7noEL6jBSXJWtsLgDihQiibNjJJ9/WQvFFY
	niUnUAfqmTW+fO2wUZ5vkVJOvAMechA8an7z+GU50PZXOV1ExwUOI7htg+ItNCbDv4i2RHr9eD/
	OQYpB4q9fwPKIVrbg4XzEFcFz1lPG
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr16717778eec.7.1795875319705;
        Sat, 28 Nov 2026 06:15:19 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:241f:982d:147f:bf76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm87185893eec.6.2026.11.28.06.15.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 06:15:19 -0800 (PST)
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
Subject: [PATCH 2/6] arm64: dts: mediatek: mt8189: Add SPI controllers
Date: Sat, 28 Nov 2026 19:44:26 +0530
Message-ID: <20261128141443.13065-3-sinha.aryan03@gmail.com>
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

MT8189 has six SPI controllers. Add them, disabled, so boards can enable
the ones they use. Chromebooks need this for the EC, which sits on SPI0.

The nodes follow the downstream ChromeOS kernel's mt8189.dtsi, with the
clock providers renamed to match this file.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/boot/dts/mediatek/mt8189.dtsi | 84 ++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/arch/arm64/boot/dts/mediatek/mt8189.dtsi b/arch/arm64/boot/dts/mediatek/mt8189.dtsi
index b64882a93..e0883da15 100644
--- a/arch/arm64/boot/dts/mediatek/mt8189.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8189.dtsi
@@ -484,6 +484,90 @@ uart3: serial@11004000 {
 			status = "disabled";
 		};
 
+		spi0: spi@11010800 {
+			compatible = "mediatek,mt8189-spi", "mediatek,mt6991-spi";
+			reg = <0 0x11010800 0 0x100>;
+			#address-cells = <1>;
+			clocks = <&topckgen CLK_TOP_UNIVPLL_D6_D2>,
+				 <&topckgen CLK_TOP_SPI0_SEL>,
+				 <&peri_ao CLK_PERAO_SPI0_B>,
+				 <&peri_ao CLK_PERAO_SPI0_H>;
+			clock-names = "parent-clk", "sel-clk", "spi-clk", "hclk";
+			interrupts = <GIC_SPI 459 IRQ_TYPE_LEVEL_HIGH 0>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
+		spi1: spi@11011800 {
+			compatible = "mediatek,mt8189-spi", "mediatek,mt6991-spi";
+			reg = <0 0x11011800 0 0x100>;
+			#address-cells = <1>;
+			clocks = <&topckgen CLK_TOP_UNIVPLL_D6_D2>,
+				 <&topckgen CLK_TOP_SPI1_SEL>,
+				 <&peri_ao CLK_PERAO_SPI1_B>,
+				 <&peri_ao CLK_PERAO_SPI1_H>;
+			clock-names = "parent-clk", "sel-clk", "spi-clk", "hclk";
+			interrupts = <GIC_SPI 460 IRQ_TYPE_LEVEL_HIGH 0>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
+		spi2: spi@11012800 {
+			compatible = "mediatek,mt8189-spi", "mediatek,mt6991-spi";
+			reg = <0 0x11012800 0 0x100>;
+			#address-cells = <1>;
+			clocks = <&topckgen CLK_TOP_UNIVPLL_D6_D2>,
+				 <&topckgen CLK_TOP_SPI2_SEL>,
+				 <&peri_ao CLK_PERAO_SPI2_B>,
+				 <&peri_ao CLK_PERAO_SPI2_H>;
+			clock-names = "parent-clk", "sel-clk", "spi-clk", "hclk";
+			interrupts = <GIC_SPI 461 IRQ_TYPE_LEVEL_HIGH 0>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
+		spi3: spi@11013800 {
+			compatible = "mediatek,mt8189-spi", "mediatek,mt6991-spi";
+			reg = <0 0x11013800 0 0x100>;
+			#address-cells = <1>;
+			clocks = <&topckgen CLK_TOP_UNIVPLL_D6_D2>,
+				 <&topckgen CLK_TOP_SPI3_SEL>,
+				 <&peri_ao CLK_PERAO_SPI3_B>,
+				 <&peri_ao CLK_PERAO_SPI3_H>;
+			clock-names = "parent-clk", "sel-clk", "spi-clk", "hclk";
+			interrupts = <GIC_SPI 462 IRQ_TYPE_LEVEL_HIGH 0>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
+		spi4: spi@11014800 {
+			compatible = "mediatek,mt8189-spi", "mediatek,mt6991-spi";
+			reg = <0 0x11014800 0 0x100>;
+			#address-cells = <1>;
+			clocks = <&topckgen CLK_TOP_UNIVPLL_D6_D2>,
+				 <&topckgen CLK_TOP_SPI4_SEL>,
+				 <&peri_ao CLK_PERAO_SPI4_B>,
+				 <&peri_ao CLK_PERAO_SPI4_H>;
+			clock-names = "parent-clk", "sel-clk", "spi-clk", "hclk";
+			interrupts = <GIC_SPI 463 IRQ_TYPE_LEVEL_HIGH 0>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
+		spi5: spi@11015800 {
+			compatible = "mediatek,mt8189-spi", "mediatek,mt6991-spi";
+			reg = <0 0x11015800 0 0x100>;
+			#address-cells = <1>;
+			clocks = <&topckgen CLK_TOP_UNIVPLL_D6_D2>,
+				 <&topckgen CLK_TOP_SPI5_SEL>,
+				 <&peri_ao CLK_PERAO_SPI5_B>,
+				 <&peri_ao CLK_PERAO_SPI5_H>;
+			clock-names = "parent-clk", "sel-clk", "spi-clk", "hclk";
+			interrupts = <GIC_SPI 464 IRQ_TYPE_LEVEL_HIGH 0>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		auxadc: adc@11019000 {
 			compatible = "mediatek,mt8189-auxadc", "mediatek,mt8173-auxadc";
 			reg = <0 0x11019000 0 0x1000>;
-- 
2.46.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875328;
	b=1YmuIEZh9bVCdtNqnS4EO6v64pdjCHAdypOPt4dFHxQ7zDIKn7GrenTgg3DRton/t4q7
	 aQ3ceR3F4I5uoQJ15R6sdx+t1P8ydzvmVCRr+KBa1FfDDVg6jJQk5pZvLDktW7ceOFwwP
	 araPxUEJ/95rWcBitggQnQiNyQ0MusARmlk3wt841ffq3TGH+tEdFXINxWmiZVz9dwkJA
	 UmhS1yaLXt7oJHY5DfHqxg9i3Ypgm0q/P1AeoiXSujEgZL9QSdOo0q8e6Z8tFG0yfOfq8
	 N22vBKRVCH5svkMSFxihrSOu6cWEmzWg5K1UErY/zl9i6RpDXKO8wQ1Eh2RpY2g+pFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vKok+0ThrlCjoRPesLMsSdjxyl9vGfxVogmiolLgcN0=;
	b=Ro/Vz8JexzxdmAYT7Q8zTKOBzP89XeRfEZVpoW7ZTxNTJIwat55vWlHImrJskRzjGOKy
	 YNOvvd/btzmlVQ0OQUV3fmr7DU1A6EGRR4ssCMKUJgH92alb4Kbd+u7JiWauOaBRusEnJ
	 Q0bdH1TLayHAsIDVjKQsZRSqnC85e5Ul5IsKpExoyg4AQ7ovoy0rpZRlwg9BtQNxdXCBQ
	 /qPqC34F4UnobjBTUHQ3DMYI1K8lfJxNVaufmPddjv+qD/lw+Rv2A1r5AD4aC4NXqoWHN
	 kBkfvz7AM/K2LH+/Qu4qane5j35Zo5EHeS3/pjZ/euJJbjsml0V+PGKDQicZ+rQj21Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7Jo6dva;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71489606A323
	for <chrome-platform@lists.linux.dev>; Sat, 28 Nov 2026 14:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71489606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7Jo6dva
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so7907199eec.0
        for <chrome-platform@lists.linux.dev>; Sat, 28 Nov 2026 06:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795875327; x=1796480127; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vKok+0ThrlCjoRPesLMsSdjxyl9vGfxVogmiolLgcN0=;
        b=u7Jo6dvaLcMQ856+oH2+SReRi/REBUxk8Ad0aMds6dsO8Z1KHWQBp2WFuGxDwCXiQD
         W7aplFL2vgPBcTXSvBEq7wmP74W42657uDU7EYgovT4yp/ZUFU/C5oVdEUDRhUEMpkLD
         fPEFDshUveG9frJLLhvzpsu6qpa1VYP/jE4NYEVEHdaFJed1yxnYx4E1Nn7iKNjXsDtb
         A85h0m4vXuPgNOswtpSpZu0ojiwAQmOuO5uCz8j8FKZg9VbSfKw9DOf3mrfMyY236XZO
         HdlqpW0UV+tDDx1cHHXpwRvY+YjlxAY4EcjLLB/uOS+7U4geKhokPWrmDeNU7oLvGTSM
         c0Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795875327; x=1796480127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vKok+0ThrlCjoRPesLMsSdjxyl9vGfxVogmiolLgcN0=;
        b=dsrua/Ks3Hg7IvrHvzfR5rhB0Q8G03aQniUjIahJbWcPLuLw3qDfGDlcKrWLEAq+F9
         OLdbeeT4xM1R6p1WHvUH/ryi6HeDOAEDltJfdFDuk0EBPEXRPrlvNiZnXEt8sEJuB8OI
         pZ0+fm3ep+jFj9Vy0zJ5ppU/zyhHI9NkkqfU3fmeq2Ha1UFDUfkCohxfG5bV11ktgI8E
         /PnZ5cGgD+1mdzw3fx91MI+IjAQnI1Oe0TuRqfoQNe+/YGRx8B6SDrQE04dBpPP8TUhy
         7odtYoGzk/WRBFPkXc+FRY+O+mY07ZWRLO+ZHl+EDXnraKmxmSon1/36q4BOYimMEO4b
         MooA==
X-Forwarded-Encrypted: i=1; AL+hErF8g+JVdZmwIMtlhOmKoYV5jRGiLIUf2lm5fuXLdjGddzPB5TueMxa7Ze5X4vhW4Epw3DP0NVZj/S4dGdWBH+A=@lists.linux.dev
X-Gm-Message-State: APuU4Z/9woUzPw6CzcTKFpvaKepgzJ7KwFI6Br9JlpjeZT4lsaWloIwu
	8MNrYCgzMSgCJsFknHEaW6BdkxwkAQCXYPIQUnw6w9VMYkyyOx2CM1P2
X-Gm-Gg: AZFdTZerZF18jxyuA1UvACmsMf9JjSKXlZ8g3QbPqzmCg5uN2JaWcdRvwpSvy+3p8mS
	4Ob0x4k1lZlKgLFTwp9aEI3sDDmq9VVTa+o4l46VVvNSuDjE1MNxDWxJFAP+1k8hfkMjtMonLLf
	xbMroSrcgDpOvjSwuJJtoBgWIfkS18IGhDKTGKU/YoVC7DZELFB/YEykriJ9QFbTUpHsHfv316M
	F7m6sjaN8euydCzUjaLfo+3ikOEDbwrJzeqvKXadgC5+iFgcI1dskVNeIA7jR2VzWBOgy7xhBQA
	GvGDaOFnT9LU2JdbqgjjAVtVTE2KwGQJa5wLbvSNlKx80hPFGBDECIxYB0kBmQl4rRONdE964iX
	OSoBAb0KXfrseOOHHW1fX4BrnJmYS6pbDf/XuH7lJczE6lOkkB+s1z7VJCpAPoBPfLpYt9Jq7Rc
	rh9tQEuBmfJPGRv3xqhGN7A7gnFnUcKmcaEd9Re+Eoq4sEA1svDIk1tDoPz2pWVT8lsuFVNYoTs
	0zuLUMOH0bB2lj+7Spxmn9u0m/Lpv7wCB+geitJAMfWjMy7ajJki8X1JC8qykSq5bJJt3J3OGjR
	6Oty39aiuo+l2spEOuOG53oTwLdKX+8s2puVuPI/ESyD4E+LblYqq5KUNxkZ7rDj0aZVJRzgSj9
	YaqFJ39vaFqFKwQU+UTL5KB7ANK2q
X-Received: by 2002:a05:7301:6405:b0:37a:cafa:6d78 with SMTP id 5a478bee46e88-3856ff54addmr30382725eec.33.1795875327352;
        Sat, 28 Nov 2026 06:15:27 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:241f:982d:147f:bf76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm87185893eec.6.2026.11.28.06.15.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 06:15:27 -0800 (PST)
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
Subject: [PATCH 3/6] arm64: dts: mediatek: mt8189: Add watchdog label
Date: Sat, 28 Nov 2026 19:44:27 +0530
Message-ID: <20261128141443.13065-4-sinha.aryan03@gmail.com>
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

Chromebook board files need to set mediatek,disable-extrst on the
watchdog, like Geralt and Cherry do. Add a label so they can refer to
the node.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/boot/dts/mediatek/mt8189.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/mediatek/mt8189.dtsi b/arch/arm64/boot/dts/mediatek/mt8189.dtsi
index e0883da15..8c80a1b1e 100644
--- a/arch/arm64/boot/dts/mediatek/mt8189.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8189.dtsi
@@ -1014,7 +1014,7 @@ power-domain@MT8189_POWER_DOMAIN_PCIE_PHY {
 			};
 		};
 
-		watchdog@1c00a000 {
+		watchdog: watchdog@1c00a000 {
 			compatible = "mediatek,mt8189-wdt", "mediatek,mt6589-wdt";
 			reg = <0 0x1c00a000 0 0x100>;
 			#reset-cells = <1>;
-- 
2.46.0


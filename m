Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875352;
	b=T1ng2i5dmsbDOFHyUQlXO7ZonJYoW3MXeB+I3TCYGXiFD+b6ia18Lqcw7evDKzbo5lCM
	 QHJ4HXpUKQ7yXVsN42WvSAJsNiZyJZNr3JCJLyXo9HqMZXsfBx8G7vOI/6FNmPPReqgMa
	 VRiRBQr2Ezzev/XGBZyz1nXlI/L+iv6MXWZEGwyggITWOSfGKWruRddsEtWzlUPkVnmY7
	 pxnx/WRRnATfQOF0c2C0Foadv7OLkhqNwLYWOEqLPxCVr+0AeEQF8vr0aubJJf6nPuwXB
	 4IdCAkd91/tiPaAQk05aCFpoR4pjCRk3BCoRIWDDJZyUJ2QpEny/x2g9EfNuG52SVvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
	b=lmejAnkGaR2AINvCxDj64T2NBd5xRgjLaTUFYRnDLo9PWqp98c28frybL61w1l1vlPHo
	 4hKTddg+jC9PDcZSbEILaB7C69RSETBbHhUWW0h2KFPnT7cFlyCZqGdjyWtrvwgBUp5vS
	 QO9rAUdJlDZ3V8x1Z0tZruSfhe+0pIReHjWea6bVS4yXnK82aanDN7FkxwYKjVU90VY1n
	 I3B8BhJx/ZXr18QpjpBcoXGH8e73M1QiB5c/GYK2h/O6A8X3DOLkhygHHFtaSlAGehiVN
	 sgLcRxJyAXaWtRcDEuq9HGrPKKVUUkjoeA1omuy3brgzhlM9cS0r2M0VlddHfkzzHxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTkn15Z5;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF961606A321
	for <chrome-platform@lists.linux.dev>; Sat, 28 Nov 2026 14:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF961606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTkn15Z5
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385c497bf94so10143309eec.1
        for <chrome-platform@lists.linux.dev>; Sat, 28 Nov 2026 06:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795875351; x=1796480151; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=MTkn15Z56L0CR7XcJSCRL/l0K5EKPbT0agpTstBtGWndypg6abnRBuJ9PYImMsQfLA
         0AR4ZZ82ElmEt+kILifspH+lyWIMPX9UkYntDq0/rc6Pgn5l2XcqJ1RuQdKNMLrGhS1c
         VKK9DE02SQSuQF8H4DiRuBQqW+8lBten6pACS0bvCduFdkr1sIwtsoJwDGRgCKe0j7g8
         bv+8bSz4bCt4Sm3fLjcrLshRl8hsxnVaR8OG1LS7E4GWE6mwWlZtUxEnRYLbXJ5odjGS
         gxZTg7koZgKLyIUGZa452jYRsy8ogytqzBD1COcHkcRyPF+rxixw8PK39JUZH/Qt5tF/
         OlJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795875351; x=1796480151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=o5eiAklrEbqIyVX/vk2fIpnc1Tma3dn/RWxLiHHa3dix1Y2/upJTfkReWG2ha/E4H+
         ayxX2wXpc+VZvJlgt0WIAFhPH35ZmRbVXKeFLaHwjJKAcCp6T18Qrve0MXwog79CUeTC
         BbFj7Umo//P4HImnnDAyoV3AEhTIzoKk5miz6NR66a7+U+ouJrNIEfDdF572Z5Pqftdo
         hj9rUEyrUqdmRU5I6CzXyVPSD9UJYOWx9zlZZuiO96ZN5J2VTTECdg1TRvJrDbpr2Sfr
         YvS7zEF11JPLdSkjI/4EdxBJBSjUbwNr5NmkjryFyvrBfF0NZ58PGh8y2t+XBNfYEBq8
         uNwQ==
X-Forwarded-Encrypted: i=1; AL+hErFFOdZTBr3iTSP1wht0jo0sYDqMVBsuoj+weWZ2kV4ApKbYUYbpAnz/ujiT8w8XOAUf7HJ852ZodKdbPsJlFhk=@lists.linux.dev
X-Gm-Message-State: APuU4Z/KXuvWW9FC5smxln1x/PQGlwhFx4Cx0E7CQ5s6h960w2mIFiHd
	N4mpzJc2FCsXMB4fvff+jAItjjEtI4e8WZSB4VR0uCWzBbArre4DW09Z
X-Gm-Gg: AZFdTZfI2jAQE1qfoNcVb1m+cdvoDmh7cMgvppi6HJju/orLQ6O8QDFMlTCctxPTS/k
	mrcc8XHGpiMhEbEily85R9Pu83L/R47F2xpfoAzYv4S+Ypxa9JRQ9dpptX9O7oFBRa1YblL20ss
	Auwyhsd8jZmRp+0hnOKiM8ci6K37cKI2HUAwAXfRDa1NHUsv/9LhF7RZzCtew7xGBLwUMcGSbme
	bxepZgI02SleZVKtFeCYpx1qj9ypxE96WZKUuJh9gGucYgSu0C6prfeD4E9/aPSui6FI4Ax0aT0
	naJpm/qQu5sQk7Pq7i71j+w8WsrmdIcHWF/yzl7kOEBzj7+cN/4Citb3H79NFs5bNcUGFONE5vp
	W8/5ZYY1k54dSC3FuqtuvKUzx7E4JdK3SpcDMVS30o5OV80/aZb4Bo7UYeAH4+lb/FljSQqDau5
	tVyXPCq1fFdLbIWAZQYGo7czA6JJDjVUwewiVAnU4yBSP8KqkXmwiuuaJJhC/SIy9MCOIrMSrs0
	Ofs7nHg6/IFATPCdmyVVE5zN1K23+cwGWGGgyZSz7ETO3deVS309acCEFDspCEoqs200Pw8Kn+e
	cv1F5Z2hOMAWHUnuir2g5hPRvV6JIYkST9niW88ErRyXu5qOlzmrATzYP8bBGTQ7YcGBPx7hcv9
	uczDHgvdcxcU5ot0Fkx+FPtQpZ18cepZPJoBPkqPuKzNyrsnmXg==
X-Received: by 2002:a05:7301:3a82:b0:374:ea35:9069 with SMTP id 5a478bee46e88-3856fb67380mr24839784eec.39.1795875350839;
        Sat, 28 Nov 2026 06:15:50 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:241f:982d:147f:bf76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm87185893eec.6.2026.11.28.06.15.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 06:15:50 -0800 (PST)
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
Subject: [PATCH 6/6] platform/chrome: of_hw_prober: Support trackpad probing on Tarkin
Date: Sat, 28 Nov 2026 19:44:30 +0530
Message-ID: <20261128141443.13065-7-sinha.aryan03@gmail.com>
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

Tarkin ships with either a Pixart or an Elan trackpad on the same bus.
Both are always powered and expose no reset or enable line, so the dumb
prober can pick whichever one answers, as it does on the Corsola boards.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/chrome/chromeos_of_hw_prober.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/chrome/chromeos_of_hw_prober.c b/drivers/platform/chrome/chromeos_of_hw_prober.c
index 54d894161..215fa9adc 100644
--- a/drivers/platform/chrome/chromeos_of_hw_prober.c
+++ b/drivers/platform/chrome/chromeos_of_hw_prober.c
@@ -111,6 +111,10 @@ static const struct hw_prober_entry hw_prober_platforms[] = {
 		.compatible = "google,steelix",
 		.prober = chromeos_i2c_component_prober,
 		.data = &chromeos_i2c_probe_dumb_trackpad,
+	}, {
+		.compatible = "google,tarkin",
+		.prober = chromeos_i2c_component_prober,
+		.data = &chromeos_i2c_probe_dumb_trackpad,
 	}, {
 		.compatible = "google,voltorb",
 		.prober = chromeos_i2c_component_prober,
-- 
2.46.0


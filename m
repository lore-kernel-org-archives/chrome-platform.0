Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996320;
	b=I86xKunapnOP1v8vHqtTknUnw3I/W7aKoihCgMHFAzPy9+uYmOdy/sZfB0MhmzGW91b/
	 7uNc8yTOf8upNia+NU6WRMQhuiaYwRpbhY52XoVfK0p9zOKtENNRF2Vp00tw/2/z8GxTD
	 it6LC6ny65/jeRQJwvYTSg87y4pSOwy+smCYItiPNhFvt3c+j3Y42x7xXnlFNUAlavOJ/
	 5eTFVaBY+Pf/XTiAk8z0oljzqr++K4t2JlJg7JqZfcT/xbZMnmmBv9i5RxpvptJ9RQRa4
	 +QV/283zBTyaeavie1nyCbWxELDvlHC2rr4QW2Hm1bRZ8Yg1NHNJPocRmu3xaGZDOXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
	b=RvMysaqJTICKqGAEAkGdH45cUmisOiTPgR5nHdDqhrMWRRjXWvONKpR58mru1jvQZHiW
	 jb949qq9Rwzxcx0R9Pr6RuVz0qQYY+ki5qLIeoUBWopFr+lSIHSJS0sYUdRdI8LotrV3U
	 4cCWgL9zvjQXF0xojjoJjgvSQEIAxUNRRxqa46c+9S7uRLcKhkUgtWK3xu19cABP/aoQ7
	 ZsM/Ngxnkk9otIGR+CLTvqngABalFmQ/6iloFW/7RvknLMqcyXi+4NwTTuVLiD4eJa7yH
	 +r9SsXBfAY6VwIZP7VOjXXmYdrGkfbJznNowxlCTd8o4rd3AXPN4CWnrWB4wVtWAIAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OV0y7T4D;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411D1606A31D
	for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 13:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OV0y7T4D
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso656504b3a.2
        for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 05:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996318; x=1797601118; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
        b=OV0y7T4DC2KPJKlmOg5SJvU3zN/QBF20xKJFfSQ+0VQevorUUJodrZR0hugL7TwPxX
         Bv33GV1bEVXJhvLMScC5AvZKAkwjc3M3sSNhNHaZtHsn6Ux6XXxaRDDdjWdq2UQnDMSn
         yl6rlwKzlFt8IZ7MIHqNZMO3Pvjvfjn/CghfolIwN2VSEmDICvPRyJooruMqxpg//rNH
         C3jv2vnU3KInRmIH+5E50hKKzpHi3S5AZRu3ZBZqSpWC6GMQcCws3qHmy26PHMQWt3cG
         9dZs67IyE72NE3KT79EG2JRh8PqGnyFyPRSZlf+gtZokGZY/FPKY1Lt50RfuZ5D13qYI
         ZkBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996318; x=1797601118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
        b=x9WmhDnItWCXCgivHAikQvKMaEh+pZtrXSbamIsvr+RfYBg81XZ7NX9NSzbclkLhSr
         gegtjPKaDZFvbyWUU/QwOUHiLCvfAcnrpCmZWy4bvALJT4LIY4d0f3Setf5Em579mENk
         7TJt3Nc19cJfHu6drwmgNFimqtAhE9+PnsS4LuUvo3j4sTE3zqlStiUbZHZ68a+MbQft
         5KBeNdYeWlSc1jYMs3GqJQ0hGAh9QMKqpQ+UQhYL9pCfPiDP8VEpBoxsYWc9RSUHphOT
         k7GAzJ4alw89yN0rK5JkPjLplDzvvw68wM4ssEmljeAL9noo2WZyDSpLaLPxuTMyR5ni
         GwKg==
X-Forwarded-Encrypted: i=1; AL+hErF7ZceKetnYcFdpVuq2evXPAhz2dKMVT8091UfRofSEQax8xWvyotOfGnl/KIVHwmVrzCTf3eEio0HPnIC+wcM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGEbUdQeTxs6OwmVgR0kGT6y0ia3WErc5rctiVEm8ljqUIoIVJD
	JZPy+NfeQ2wU9kzVRQbJKQZ52KCGfUHWNqEsSNwpoao5Sn2xAnPVIxl7
X-Gm-Gg: AZFdTZcI5t0Em5fO0KcDi7blLz9Un051Fl79WAMqxTBCJeBdUn77pAHz/Cm70g3tc8M
	rrsw6Z0YuowWPelPzHK+Z8seD6SSrZVsypeZeLkOj7SiS/AMHVDeM5OuwvJjy+oqMY41JOshFA4
	pQkQPBJT1gXwCG5f++Bjzdi9EFgBDAb3cIg0gjZVeUGuU8Zn0HUx4NFsWE601h1JGqf9AESuHhc
	qiwLxYlf21s58ACqQ4F1ysp9bZEzRNkJRN+o9Q/nQpU3LqLK+vkQG48aIKRH4gDjrJMWNOQE10z
	T5cixdaiei/IkTrNyZGruTmSW3n0anBPOVQjFsZyK0ua0wg4BpUYn1BcTv1kSxXZQt8sDv0nIbd
	LVyRyo4kbw6cdvveq6q8WVqCID5SWWG++ts1XXmsNLZuND+9KERpMwQVWRLWCTpJBV4NqpG1+FE
	7BDbXx29/xbFFq+0RXJlJ+eAlpRyyFDjb/wIJa67FYVzJruNavRPENGDo8lRKqI+1l3dD7ZEQ2E
	fqXkPGcimkmx4YhaL7hUTme2PPXCkioHGxXj9lW0hJwdZ8rWeEjQfWAaNs+4olKLVI0O9ltbuKh
	izwB7qiRxx3/HUO/w/3RqiBxrl9MHdxh7bn6l8HCNUeRk7MJN48RhTe8eIU/6AsJj7+UkzCrHwU
	DTJGyfVHl4v3RBJMh5Bx6GvCSvQWt
X-Received: by 2002:a17:90b:270e:b0:3b4:fd89:5f54 with SMTP id 98e67ed59e1d1-3b8ba811a64mr2301947a91.44.1796996318584;
        Fri, 11 Dec 2026 05:38:38 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:38 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: arm: mediatek: Add Google Tarkin
Date: Fri, 11 Dec 2026 19:07:41 +0530
Message-ID: <20261211133756.18950-2-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261211133756.18950-1-sinha.aryan03@gmail.com>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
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

Asus Tarkin is chromebook based on google skywalker platform (mt8189), model no. CM1405/1406

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 5a4779d9b..700dc4293 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -390,6 +390,10 @@ properties:
           - enum:
               - mediatek,mt8188-evb
           - const: mediatek,mt8188
+      - description: Google Tarkin (ASUS Chromebook CM1405, CM1406)
+        items:
+          - const: google,tarkin
+          - const: mediatek,mt8189
       - description: Google Hayato
         items:
           - const: google,hayato-rev1
-- 
2.46.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996289;
	b=zFHuUydkuyh8+LEksT0laTfxDd/Zjl9HAgB+UxXowLfeA231bcz25BXl2v5vs8HQMVJP
	 W5MjwrQXl2HIoutmgWX0pcc3ZLBt+zwAMHmQmq5bfM8reuDouq8YgRTd/gsDihweL9OFF
	 i7u0HSnB1UeMWt4p30FlIdjswUIb9JeJ4faOI+nsMMZtQ19jBRN5w31eesF7EN0UOb1//
	 gbBWr9S3iEPJEOYzieCpELjvRaD8GECkG1VyeNzOW0LMqrR3+zh6xmAKLwKCj/WMMoHgR
	 sUMISbEKpsEez1jnzRP44gYch0773MDouDzEhUli/6FmzstruqssAIqvIFsxF6xnaXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
	b=lDW66GZ/4YFektVhNTY2hLJWpkRGBYKNZNFNhv3LbZJt7lj4ZtGitTMqHTjqBM9J7auy
	 ttKl/3f/Ie+eVdV1ZjQRj2MAkxwqqjoZ8sJFx/gMGE5Ie33c+OUYteT50ydY7Wto51HZ6
	 8yk9XcGhXgHQE2QFcPBZnHmgrQBq35aJh/eMabY2UdVUMX6674rIaQb6luYIUrz1gMQMK
	 hUvTTJJVCw2gU42Ki7Rj/MMcI13tddEKhttDBoEJKe7aqm2kLlTLl5igCVDFO/P2ifwOi
	 gJcI7iOPPNsjdvQKrmHJgd7qTB97B0GBxiCilgxHdf0le4L1YvNZxknCFx7qmSnBWKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lbz2n9QX;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC12606A327
	for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 13:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC12606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lbz2n9QX
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdece95eca4so346471a12.1
        for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 05:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996288; x=1797601088; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
        b=Lbz2n9QXf3xt7NS9KHHkU9wUuVq8bd1rYs/43hsJMgfMW29Zma4NutJ8i6FWQJnNtl
         wAkqVY3rWpB1apDfLvD2hugKBx6cLk8bQwbZi/bdUlAYO1Ohgv8e2Bl/aQbvDNKDOojR
         nqO/x54hcUBd2WrtfQrMDqW8gDvQiLNzDI7hQm+qZZrhfV5H01h7Ip1teSYj+W9HIquW
         bbnxXmo0Mi302ZxNjf+5LkYww+T/SDs6u8vfBvBgWwq9EDCwypJ169Q0klHDOZ/JGGjT
         h4Aw9/k7Xv0Y1RsGQ3tqCykpTcEd+2VXaPaEF8WCEPD7iYLqeOI2Q7ilSVCaLXOg1SNu
         GUPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996288; x=1797601088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
        b=pnZTxzsZZ74TNbkIcCOVINzL/p91LiGSeVceE/1lAhFp3KGJcX97uXpZ6baV2Vj9HO
         8U1lzBeELrW2gXjG6bIT00jrvORmwlsm71+RpwOgFTZgFM/+gL9Ev9pI7ZVMBnKDzsmp
         xtxvZhDYlbyv6S+mnX6YCT2TSUhESZ6lqW16CnySRGknKmieZR14eJnc5tIDy8de+YRg
         5+2Tx68DNPD0dg8KBXHrmetal++fltqK3kYuD82iIEnT5RwkpbjH1XrBYkODTOfFflQf
         niaXYeP1fEhAr1L7PQFtMKNNwN7sDHlKdnUHtmq0RPhreNeabR+9G9Wr9Xt/aMWfpSCI
         A6hA==
X-Forwarded-Encrypted: i=1; AL+hErFNqLoSKH4qEAmH4+aDykzL9BsuAkCLp1cCoIxbne1aits/5W3IBx0BJGG8224YO1CqxKXYnW5rxDNdTYurCbA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9SGar+h7XpP4Z5u7/xApPSihl2VHuQekWl7t02BlqsYDlQC1r/
	HkvaFSKkOf4ZJbULYl0hCocxuo834wTmRg3Ezcl0m+xp6eMMt0fzdQL6
X-Gm-Gg: AZFdTZeq5j068CC+XYIaRF2NddfxIHkAcc7lHprGs/+nJjk8KTScSiGYca/NMvU6U0C
	19Mu1kCMmZac8ryCnzBFLgNVQMq8kVn4bMwE0BWgC1quIiJsCo8SBL7B380xtXUDoKEmY5+C8cg
	WB96mQS3iZnqptmKbRfM/YTpwGwC6mo/jCHRYfu1nji1ipnMR2VpuXdiJVGo9oCGT4p+D8w5bDM
	R7azev4bLTLBLcay0+MAaL13Ck2IoctNj6VeQy/SM9yPYQZ+8IYw9nJogDNJCoDAgtQFRMCrDXZ
	FOqk6TmhRH0fdkLma6k0gXVEXYiifMhbjysNPITCYip0r78NpDzOlAaZYf9adiilbsCvcipsMxS
	4TowNrydVar1vpaGD7v8ci/7CHkRe8etdSo/E2Y+phqDaMWAG+sGkcYseARvc0bIe9giXFVKCFe
	nKQqlavDS3NXIA5esq5uCu7nxk+5ZaaCtEbJyd/4kTVOZTKgjMAsOgX8/7rVqyLW0Oc1IVCJtSx
	vQyNzkKGDWEK3TPIZ/Bsk0YI5dHlq8jQFjcx+yC4QFFVQvFe7ajwyehXY18/YMMwMDBP7qr/s26
	t9Tnun6x0n9Smk4ihP+hjB0jfcwuFRaqyRY/qagBqwva9V7qPsJgevp++YrA/fdupUHEMs1ABWa
	1lVIiyujvapgrRpIFfEqjrDFETthM
X-Received: by 2002:a05:6a21:328c:b0:3e2:7030:9080 with SMTP id adf61e73a8af0-41f31e89eb7mr2742867637.47.1796996287687;
        Fri, 11 Dec 2026 05:38:07 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:07 -0800 (PST)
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
Subject: [PATCH v2 0/3] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Fri, 11 Dec 2026 19:07:40 +0530
Message-ID: <20261211133756.18950-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

This series adds initial support for Google Tarkin Chromebook, which is
 an ASUS Chromebook (CM1405,CM1406) based on Google's MT8189 (Kompanio 540) Skywalker platform.

This series adds Skywalker platform dtsi and tarkin board dts, and ChromeOS hardware prober for its
second source trackpad.

Tested on an ASUS Chromebook CM1405

This series is based on next-20261210 and depends on the Genio
520/720-EVK series v4 [1] and its prerequisites.

Changes in v2:
- Rebased on the Genio 520/720-EVK v4 series, which now has the SPI
  nodes and the watchdog label, so those two patches are dropped
  (Louis-Alexis)
- The SPI binding was sent on its own and is now applied (Mark)
- Picked up Rob's Acked-by on the Tarkin binding
- Link to v1: https://lore.kernel.org/r/20261128141443.13065-1-sinha.aryan03@gmail.com

Aryan Sinha (3):
  dt-bindings: arm: mediatek: Add Google Tarkin
  arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin
  platform/chrome: of_hw_prober: Support trackpad probing on Tarkin

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../dts/mediatek/mt8189-skywalker-tarkin.dts  |  62 +++
 .../boot/dts/mediatek/mt8189-skywalker.dtsi   | 453 ++++++++++++++++++
 .../platform/chrome/chromeos_of_hw_prober.c   |   4 +
 5 files changed, 524 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi

-- 
2.46.0


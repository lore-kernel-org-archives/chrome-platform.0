Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996335;
	b=tbfh0CGmRk1DPIai62OBcfGk7UE9NZmRVME1jFtXzZ0Kof/PLlLQr4kh7oIvumED3Cjm
	 kC9fdblSFhYeaImXf5FkPJtkoP7oyFXkwrZVNQ/AVD3hRDhKOtXleXSBaHR1WfIJg4wSk
	 +2Cf3883kQY5gqbWJFEGzb3ZagEeTWBkXxasHWX5Myf92YBFUXq0qpRX/8aBg8yNPcLgb
	 rwbSPPxwmLmclySHDxQdRibtaXvYMuwx/yjoyyvCi/vD6DDXx35OvamhKpYeLhApkZspP
	 5r+iTovOyDLyQr+Y9b285Uu3zoeOWNIStMpENaOOCTdGBqzn3SpYTIKptnuLeElD7/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
	b=mlR8oa2qDTFpxmRZtcRWLlfWtIsEtLNPEB918k8zPmo2bMhyX2I+JXb0y6s/9wzuAVEF
	 cxvcOmCUeIJsfXKx84cKcChI49vcF2H6mJjCkDDobXRR4esqUa9AlS3Y9afc75wktCrct
	 TbiL2IgMYK3AhY/t8lThZ7my3lpFsP5/TzL29KIBMVjDfe/nJRmDJJ7gN3sG68FTV86gM
	 t3V77mdsn3hz1A4AwEaA+9Ib1+Bg39O33tjV7jvLDt8P644IvoQNpvNeTG18em/aPQa8Z
	 Qicj91NsZROrnggeY0/tK1l7n1d45BL9d6EX1ufWhhZoCZ52owzm993TsUOHeoVtsfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kxmS7DQ;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64905606A325
	for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 13:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64905606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kxmS7DQ
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdece95eca4so346731a12.1
        for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 05:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996335; x=1797601135; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=0kxmS7DQWWiXks1q/bGZ3FQBsc0VA/Q/twcBlbbVEwpITfWdJrNeBH3Dj2l97bCsnM
         IIsus67BKgFGzvhEfuo+bZ29XZqh2+T32Mkn2yFYrJ/9Azj7oKSqSHZxR7dKoBMLdIjj
         lLB4Yc4qPVwmkjR5garcGbtuvhBtIC5Ytm+li8QgFivXY8rgEMsFyARWtPPPBAEKLJS7
         LCv8qmn3A/VXVG+4KEc/uf28uF5NVTDFmKCZjUQN27OocGZTwoHVmM0qFKaU2y5IqBpW
         QUvPMsiWoZkwQv+JFH+9k5YxiRESSXh1X4LcLPXXCowNxVL8TlNDJbbMgUQ34t0mDb4E
         19TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996335; x=1797601135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=Q/BtT1MJwuHPXcP0LxBj1SIAnNmt2kvA8Vt2jYez5Xax8QYgEVxPzIyOJK1JFaL04x
         nQqBZKaotUedez613HKLvKxGXPlGKQTF76lby/ZyuXpM1hyyGlDyAQA63O/Cet7K4LSP
         SeKqbH0+amZ96HDmqnNXaG6g7po4OyIGpt5fEc0JhSZWq63cI9ClcMpeV8x6ZW8beJB2
         Y+sgF/IwVR69NFvH0hJK/baqKgFZsupro27YcYxJqpqdir/DG6lziM/jeP7HauVomJhn
         tV1wOjAg2y7Q1ArkEdl73uvDyaHfPuTgV3asMSetRKrw8mAuhM8M2KQQy2X0ROxzIZB6
         q7Kw==
X-Forwarded-Encrypted: i=1; AL+hErH/Oic3YhC16Hlr0hYTsSNdUkqCmP5nKk6OIt7TqS91Zga21zYUb5SFmoEADnFACaawopAIuxD+GOYS9KIc+P0=@lists.linux.dev
X-Gm-Message-State: APuU4Z84LjwdwKErZ6nOKXK6z4xGOjgdt29MjNvVcB5btZv5KRvzdlBp
	0Fejlep90CJx4cHbKGkrSOgV1fYnzl8ocmhcnPNPKawzU0jraZLYCZYr
X-Gm-Gg: AZFdTZcs/Vurohv4R8xkXtrpGFhx9yU3s3OlD8eKHVVxyIXmySqhRw3o1Vp8XMVBd+u
	vtdPyYEZhxSDyQkgz91t2KvPz+UNWRXpM9ICz/GqR/562fGFMfNrla6+zYiSw8iSbepHbBpW2b2
	UsBXaM1arZ/ezGrJwO/NEK7BKrpvjUtkp4nirhaQNysVJ85va1l+B5plSnPUP3V7iiK4L10vDBF
	oyCV4RfWgBZeXRF5EkN0VdzrGh0VtxZ2BCYlo2vJKYPFSSQF7UNfX2erVeFhgccWtsNLnnz2YjW
	eL6qmNW0H5RAIGPa1d1cfacKBVB1Ltn/Awvc3l9MJ0/NBHCKlXYwM0EJUoLKgufsZEUCNVNhcUs
	Q6VjMHuki6W9CJbleESjrv/wfKNOHUmw9kkR37iWarTC3jPQzN2he6jVAf+KTXvttKxqHnidlrE
	JO/h5KtDHxX+tICKq/klTvz9pAslscVwQ1pRJbCDnef8F5Mc6QhEw5lIKTJ5yHWEKBopMueAKG4
	wJeLXU7llHQlM0yR2jbLXiezJY2Zyd6fiT9DriB7jISjSa1TkpbqqWhO5sS9cW0gVM6O7B44Hh9
	iKUIBDEg+bO+iWCn1LHSzcF/B0UZsAqzs0VXsz94kLn3/vWpNwBC29JXNqBm2YGKETXqAz7M3tz
	9pUHtbj/NbxTWytQJxzRTH0PM8+viw6nhV5yVwDJA9IVXMsg5EQ==
X-Received: by 2002:a05:6a20:7d9f:b0:3d3:adbf:7781 with SMTP id adf61e73a8af0-41f31272710mr2946246637.22.1796996334663;
        Fri, 11 Dec 2026 05:38:54 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:54 -0800 (PST)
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
Subject: [PATCH v2 3/3] platform/chrome: of_hw_prober: Support trackpad probing on Tarkin
Date: Fri, 11 Dec 2026 19:07:43 +0530
Message-ID: <20261211133756.18950-4-sinha.aryan03@gmail.com>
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875337;
	b=rLEDcYFQxEcjLis3n/4VEibNcAJp/5KQ11SLqtZgtNGNwzszpC/zpyHxuTCB17G/kLQx
	 j5DSAgAn7vexmx6M8+q+NJHHAuhqNEt5nc8I5P2TOjNYs0hd7zhQQlOYpYsMJ5USPEy79
	 6QVyhV84FueNQYsWdj6SoiNMFZo+Ql3WlWzOcAb1m4cCDKiPs015CX0rZpYkyzU4C0o1r
	 xgnRIuedvZPPiMZJNvgNPY0F+m6ykgdjf/2/4xaYSmgNFeVcQYhShw55D0+5D+uyC3lKB
	 Q5xLzwf++h5h7G/Xl0mKg0ssyxPYM27P76S1c4dfZhKts2KR1ZcBGufInW24pNbRxFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=br8y1ax6OFKs5nz9DJGClVjlFiP1LYJ8/qThDtgJpY0=;
	b=q5alZIn/AuDDoUS0iSifgWv6qPNK00+EJYMWkfAMjVHkpuRBM4C8VuSBD70K+sTPTdBA
	 iCpMH++F4iH0tX0bCAzmE/qqVPaMYCcHvHVU/R4srDSag20RassOgENZ9ItFila8u9nTC
	 iaOdGT4mZiiCAaZD0OTxhszTRbFo2W9lAif84I7I9/oFGrvSAnIKGFsGQkRB2hK+3dVh1
	 0VwsnJQh6hKMa5OUd8e/NTgaPIm7BcaLxqu7LDkcBJzXYB9oGZlxbvS3dXrpppRdylFXG
	 QBfjCdqwqodCDTSvG9/3GQXmhp2YAEuly+9hA/jaPJj1bGsDywF0H31e2qsHXkJ4DQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EU87ncNK;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A804606A325
	for <chrome-platform@lists.linux.dev>; Sat, 28 Nov 2026 14:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A804606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EU87ncNK
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so6874496eec.1
        for <chrome-platform@lists.linux.dev>; Sat, 28 Nov 2026 06:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795875336; x=1796480136; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=br8y1ax6OFKs5nz9DJGClVjlFiP1LYJ8/qThDtgJpY0=;
        b=EU87ncNKeb8TJhRIC3JLwaIqifJxST3TsLxhUZgb0naPe7EGxjxIa+6krmsYwnRrgP
         d8SxUqaRnqM9ilEg/d5dGCY8rs7lMr4PWf+43ObU+UWQeafVCJDx8W+u44vF/L8B7o3m
         LfwJ9bHMN75Sn6cAUjws5m/1Q/T8thtyvwHweB6yijLnY68mXd4DeNAlxsFQMIX13k3Q
         zHaovdPe8p6IXqL7xCcctwPLtW7ypiFQwrs83mq9Kmxxbyo3cmCkWWjaRZ+smz+gy9ii
         6iixOaRp1lkud7abqna56sDWOo992aFqMOoZJuM4IQtTaKTBZ5PovVr/WGfmRSVdM5Rw
         LVTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795875336; x=1796480136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=br8y1ax6OFKs5nz9DJGClVjlFiP1LYJ8/qThDtgJpY0=;
        b=PX2HxLX2PPmn8ZJbZzKvTpGhc36NG++tbE8prJ710h2yN7+nS6U2OSdQY4oKYiuLMw
         F6qFktbXE0PnbCkub/23e8g4yJnA/v1K/ZoMGyBeGa3aI991kD95octbfgiiya22wf6I
         9Po5LexXtAKCuzjWNcJpfrRsesWnB6s7wYhp4aKpi1B46pujPzJ44oIcs59Gb5+Ke0x+
         2pH78hzwEZGQ7UHPYTmtxEC5dt04VsepFhr3eEgrjnzQp7E1wLwPnq/KfkExk0DW744R
         k0+Ex3srF44Pbo3h04ZMUGBJNZbAT+qcKtzo+Xk4YkRmU0tVawPJQ2yYgdEVcl7H0L51
         uw8w==
X-Forwarded-Encrypted: i=1; AL+hErEMnVLMbpWiL9t0pon9hfADuAbm9zT3ON/wwRoZWbjJ4ug4MqfEX6y8PafU/nqmyFspv0qgnX7vR19ZFTk9vXk=@lists.linux.dev
X-Gm-Message-State: APuU4Z86j8MVcevrz3teX/us/peaZr/uWq0i/6i+K2cr/MZTP1FH9CDl
	Kn+5Kcv5sR5P9R5YYtjw2YePBe+fwqbc3t7jUm57uT0vHnpKpBQui9fs
X-Gm-Gg: AZFdTZdSpMp71u6pf4SRtSK8/gizcH2s8YwDV+J+osANrR0THKhvry70SHicX5RWjih
	a9VjD3NJd0eSPmge+/Q3km62PYcwW++STe5+OgwexgPklHCgILQe9wAy/G+3OsG0k/eW/eytQVY
	IbTaItZtyJ4u83R7XrWEUkT/tKIjNik8M/lmQgQhMObTEylPcQvksEebVMEm1XrlSYfuKroKgDF
	wuqZCkOJNyUCrTw7hEmRwwDO28DjXiNW3q03uWC+SdiiKGBLj2+SZW1fwX+A4GwsKG0cPBQcUt7
	Unc1dCyEYYx5U8/pTHb25YowdawRfqkl7tFawK5EHxQ+ws/CT3ShRawkYRH2zFM9PpAqed2e1fF
	2MoLkIj1RCsY8EZa/tujjsf+MXbehmE++6DQXT/d5k3yfqVP3Eh7jKOZKMcD8RIB2YjsLmQiYPW
	0B2szsfQOvU85Xr+/ut0WyunVjQosKusKEZZpgBRxOVAEbDHA+gE6EttvHydll++Ul4HAW5ghjb
	CYGCfebw4zwvCAh4EHtD6MERbzqoVgoo50/oNPDjvb1fyrNXFxH7iSWjJ7WeWfHGbmULRRU/2RW
	JUZh11VyYtycbK+KaDIYOpOhno+AwYrS1eqd6uE1qV7y2y7WpfwgyQSaE2BiO0YHyM1b5mrASWz
	V7shCfqd3tF8taqTtxvKF+4j2ISC1
X-Received: by 2002:a05:693c:41d2:20b0:386:ebc5:4747 with SMTP id 5a478bee46e88-386ebc547e4mr5532315eec.11.1795875335508;
        Sat, 28 Nov 2026 06:15:35 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:241f:982d:147f:bf76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm87185893eec.6.2026.11.28.06.15.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 06:15:35 -0800 (PST)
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
Subject: [PATCH 4/6] dt-bindings: arm: mediatek: Add Google Tarkin
Date: Sat, 28 Nov 2026 19:44:28 +0530
Message-ID: <20261128141443.13065-5-sinha.aryan03@gmail.com>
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

Tarkin is a MT8189 based Chromebook from the Skywalker platform, sold by
ASUS as the CM1405 and CM1406.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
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


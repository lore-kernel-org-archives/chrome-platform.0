Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292658;
	b=5AZzgbJlaB0FXAsAvjKs7mlDox8LOMnPr8f1rOTiE0Zb+RzgQBvZMe+NzhwqbXLR4VuL
	 G1HQPzScycKgy/ZynK0ncXd5AiB7VGnZr+hBK7oxElsK2Evo18ngnjbQMRlLRYInA/MJE
	 +VrMeV9QUTrg1xKdsJ2UJ9ElFJKac0TAXDNt+MgkasSFcgluGCbr09bGb4qdPd/v9fYzP
	 AkrQfC5h4DHzKmUUJTFy+y8bMp6+5m1tjot3pxfQu9DQOq++yDMJl9rJ14hh97BqfFKP1
	 ytxp+sCnScCguAK1J/Kl30kuTvx2PJhM4FqTxpGFEEvyo1J1GxvQb8/0JoPYHPq0GEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292658;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uvLY8FZgttQr5VCJRJtosq0na2y7U+Ti6G7xw2WLG/M=;
	b=1tj/ZemQImYk6DecTWhayKMmDULq3/5m8n/xCtoCVQ4R/hGPM4yuqHG/GOwI4baFPgGq
	 9g9LtF6IFKgux9bWYiuG/UZQukejFcw7PR+5G1PCM0nF0QUdNs6bDrRmMBD7UvsfrvbLD
	 gmvDT5FLhimVWY5h6HOyIUXdSAz+Vkjqu8D8RyjZyo+x4r2YT4wLziYGODK3EgAwjG7Q1
	 l5DzU8K8VZgm0AHJ6z2+S8vwcO78ExeGhx1mmxbFo/Jt+CvL3UVKJ435piSPaco/w5SIE
	 eQ0hU0Q5vjnTamD83JCOMlLuoCoq4ksnjRloTICnQ2CATP/yZV/UaVR0kVUiPgEdg+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqBPqjj+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9589E60A3831;
	Sat, 26 Dec 2026 13:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqBPqjj+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292658;
	b=lvfi4JskyyBScHiMcE7MqMAKdvB8ZfjvzcA9NYycG+StzUce2JCGiLkqzWRMBjLUX48e
	 k8/jtY6zrLF2i2gDi7RyQNM6Jg24B+TU5gv+dg3QHgjDUgCM3G6iqQUL55diMfF8n6ZWZ
	 w2jg5K2tX4NZULN9fVxI4PDMJjxHERq2sL0iaWd9/8iUOMsezOKEdThatAYEshYvyf/Lf
	 L1YLPYQ8vK7wWinUoCBMsd1SI/a5WjDJrDB/VDQphSPvlsyF4VQBI/IITRt01vSANIV3r
	 Och9Gk50psKvtsFcEmY7m/pTvgS8CpKLhvR8KJx/W8oAvNX/NrHx872EasQSOlcxqfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292658;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uvLY8FZgttQr5VCJRJtosq0na2y7U+Ti6G7xw2WLG/M=;
	b=O00VOG/b3wlypIDBkPISpdSs+/8WowsXp8IX+jp8PpdNh/l9zY7GIiUmmnn75zykGuOO
	 dM5Q+9ynuIODsRG87LurRfXavmpKv/2LdGc1I7WR35i6J9gdnaZQzCjnaBfetKK+mWIM1
	 MpJBMyvGNBd7APZLDiyfeZ7RPleRw8LtnBrZdy6+xeTTLYKI3iVX/EbO2Jp0tjx3oP714
	 rjC+fDROr9p5nZttChrFl58dJpDiPyA37WgKBI8Sf8CpgJbyJz+RXoDrOhK5t18MXJCUf
	 cQ9Psl9g3XTY3zrid0hGiJZ4kaA1/KorlkbLdWwnxB81+p0pvPgqhWxptNQ+oDRbbPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8B0B1F00AEA;
	Sat, 26 Dec 2026 13:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292658;
	bh=uvLY8FZgttQr5VCJRJtosq0na2y7U+Ti6G7xw2WLG/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FqBPqjj+j6GbIhyLbtyUi7DMs0RmFmyGumfGv8khkI47efLpOC6wdH5iKu7KZBUTK
	 Q/L1zu26F4yvs9aL1kgt5Ez/wUd/OIv7D+bWMbZ2aYKLbTvpjeeM3VHdLfqP9r84on
	 B9iktTrXs1yUcDWcLr+b9zRkICwbt+CdCt0RKVo1PSaC71FXeZnNyREiTqFLqcKRKs
	 GAqeRsBuFFoH+c7Rwmb/qMYcTa7ompMn1Z23euLc2wYncUPrrCzA2Y+zA//+0k/u1R
	 cx6F3PFK8owr0JrfFDNoRo5yfC7Y1ol4m/ZSiHWolRFMv0jWWG6vx3g9RjXwhl2tgo
	 5TbWVqOvIXaMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6386057D32;
	Sat, 26 Dec 2026 13:44:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:59 +0200
Subject: [PATCH v2 27/35] usb: typec: add the Active Cable VDO 2 field
 accessors
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-ucsi-glink-altmode-v2-27-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
In-Reply-To: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 RD Babiera <rdbabiera@google.com>, Benson Leung <bleung@chromium.org>, 
 Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, 
 Pengyu Luo <mitltlatltl@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bjorn Andersson <andersson@kernel.org>, Jameson Thies <jthies@google.com>, 
 Andrei Kuchynski <akuchynski@chromium.org>, 
 Tzung-Bi Shih <tzungbi@kernel.org>, Sven Peter <sven@kernel.org>, 
 Guenter Roeck <groeck@chromium.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-usb@vger.kernel.org, chrome-platform@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=886;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=atWAF5xA3ih3/2R94Y1UJ3wiazoNr7YFVruwOCugIKc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SgROttRn4oKpHzWiWcdyOm7HVLd1AVEsM95
 SzDse7cx4GJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EoAAKCRCLPIo+Aiko
 1eucCACTb486mAFkL2RJVLbLR2wmFpSMzOhI32OMYjzKQVxnGtvroTkgLHyz5jllb0zm5m60TEA
 YmiOHscKRMZ4bPwW/OpFrmuXk9a/PNLqbnFZWv7fyoltHcGeEAgpDPMjFxarN6NoCSnjw+WbVNk
 nO/1iMeL5RFnl7S3HFUIe9jCBIIlX3LXB0TvbI7/ADyt4ty7nYrxDTJYz0qh01G7D5C05cS5xgq
 6Wmw4gZGJBjUvpocvb+Jk7nxWl4X88O7aot2h4UkavUPL5UFnO2NvMUBfuWOFgttL4/FOHaJC+u
 ByVzBf94saxWVSYH53/GlSvl5DUq3VH+uC92UCxNMUkundcX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

There are macros to build the Active Cable VDO 2, but none to read its
fields back, so a port manager describing the cable from its identity
has to open-code the bit positions.

Add accessors for the physical connection and the active element fields.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 include/linux/usb/pd_vdo.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/usb/pd_vdo.h b/include/linux/usb/pd_vdo.h
index 5c48e8a81403..b0c2f65407ff 100644
--- a/include/linux/usb/pd_vdo.h
+++ b/include/linux/usb/pd_vdo.h
@@ -440,6 +440,9 @@
 	 | ((hops) & 0x3) << 6 | (u2) << 5 | (u32) << 4 | (lane) << 3		\
 	 | (iso) << 2 | (gen))
 
+#define VDO_ACABLE2_PHY(vdo)		FIELD_GET(BIT(10), vdo)
+#define VDO_ACABLE2_ACTIVE_ELEMENT(vdo)	FIELD_GET(BIT(9), vdo)
+
 /*
  * AMA VDO (PD Rev2.0)
  * ---------

-- 
2.47.3



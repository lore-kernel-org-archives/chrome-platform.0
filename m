Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358090;
	b=uxacbQIYmniSiSjWFdfRWSF718rhApsfdSwFBGfW1q4/JCEyROvXOELSu52+l4mci4RW
	 PgHKCzXv27OIvu3xS1rtCnOZu3Y63RwmfoXpThVjmbCxDOj3BvUe7cJT8jr5R1BPiwS2K
	 Llwf0Cj0p+LV7ZO4bpY0JJ65rc9u09w2gHaP6iPfP4vofO47DatFdleFMykmTTCYNuIc6
	 WR3Vs+flELhvaxJCxfrRIsOKo6Z2KNSvDNGLN293JFybxBfWR0ARkLU+6DuBgxeEJncMs
	 p7dHtqM40aNKgQLn3oOpD/Oi7RNDVNu6rtyPMlTNkXKZMeC1yhJ2XKdTSK2ST6QOAVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358090;
	h=DMARC-Filter:DKIM-Signature:Subject:X-Lms-Return-Path:Content-Type:
	 Message-Id:In-Reply-To:References:To:Cc:Date:X-Mailer:From:
	 X-Original-From:Received:Mime-Version:Content-Transfer-Encoding;
	bh=NdwjPWpn4BXG8MnCjtKlzvuSUqne8dg0gYpIbZWu0uc=;
	b=Z2te3DOHpC5hi7jqUcHHV2L5GqfU3s58hbfvA6T1Y4/3hsv6rBdKGReDcuDmHxyIHUvS
	 5qbwYym1R7i+OhTvBjoBl6zNRpYCy5pO0ffxotjSvzwZNFbhmLWJcAqvT6n5FAw/klEYX
	 0fvJiMSv5EpO2/ZFbqwsGjlGWj19nvarrGR64jNAP+dQAI8il9UlbLcX3+zL2y+b3M7Ki
	 oywkZ3z1dWneldqfQok6v7w5zJzW8YO5gZ5n9XIxp00po2dUIWotVX3zlCs2NhfyD/Zk3
	 iToz5Mo+UE+iZtVxJc/Pv8FnOR/+7ka/FslzCFTQuie6Vt5cBkunPzOLPsAluZVMHUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=TpzE3pV1;
	arc=none smtp.remote-ip=209.127.231.29
Received: from va-2-29.ptr.blmpb.com (va-2-29.ptr.blmpb.com [209.127.231.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44AB606A32F
	for <chrome-platform@lists.linux.dev>; Fri,  4 Dec 2026 04:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=TpzE3pV1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358084;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=NdwjPWpn4BXG8MnCjtKlzvuSUqne8dg0gYpIbZWu0uc=;
 b=TpzE3pV1myWV1YZfCz8uWFj9TehHM9TS0WWe4gToxgasFSVbtaihPIKM1u6XH3YXqQPXrg
 6TFo6gLvDkxefHH68oaE173uL7Nri3st+Q7PH4Jm1y2IZ+oqgaxQUZGgslu3Gdb74THxL2
 zcTFiOV2xwbtNY61VzFaAaGHVo0iunzft4AF+iv3cENoYZtUykY0IbCTFNfwHoff/HK3Ov
 vW80Vn3QLobsCZ6NC7am1kOjhtAjApG7PimjQgksgwZJ1yVTFTngqVn99Vy5pUkT+nW/9F
 dRw2rCHMAxkm/EKa+HD+3C+GfU8G2wIvozgUVytGI18OtU827rtphKKrTeueOQ==
Subject: [PATCH v2 01/13] platform/chrome: Correct LPC EC readmem bounds
X-Lms-Return-Path: <lba+26b123fc2+3476cc+lists.linux.dev+yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261204042112.2985112-2-yang.wang@deepcomputing.io>
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
To: <linux-kernel@vger.kernel.org>
Cc: "Benson Leung" <bleung@chromium.org>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, 
	"Guenter Roeck" <groeck@chromium.org>, <chrome-platform@lists.linux.dev>
Date: Fri,  4 Dec 2026 12:20:59 +0800
X-Mailer: git-send-email 2.43.0
From: "Wang Yang" <yang.wang@deepcomputing.io>
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:21 +0800
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit

Reject offsets outside the EC memory map before calculating the
remaining space. Allow fixed-length reads ending exactly at the
end of the map and reject oversized reads without underflow.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 drivers/platform/chrome/cros_ec_lpc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_lpc.c b/drivers/platform/chrome/cros_ec_lpc.c
index 1e683e90a9df..4ddd3ca0effa 100644
--- a/drivers/platform/chrome/cros_ec_lpc.c
+++ b/drivers/platform/chrome/cros_ec_lpc.c
@@ -417,7 +417,7 @@ static int cros_ec_lpc_readmem(struct cros_ec_device *ec, unsigned int offset,
 	int cnt = 0;
 	int ret;
 
-	if (offset >= EC_MEMMAP_SIZE - bytes)
+	if (offset >= EC_MEMMAP_SIZE || bytes > EC_MEMMAP_SIZE - offset)
 		return -EINVAL;
 
 	/* fixed length */
-- 
2.43.0

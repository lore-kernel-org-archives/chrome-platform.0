Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292661;
	b=EPS+7UpaqwEoYoUMsT6nkA0Ol4GLQLEpIHz61AfzUZ2A91ujfQ6r1J+ZDR9W8E0YUQe1
	 IFKlTZATRaZayxnQ1pKsX4h+r6RCNUcgSTgcBJA7jEwiNlI6cwnQrGn/AvJERQxAXAR4H
	 Ciq9fV//Aea7SIU3bVfmXGRon0D5xZOMazzvkSuWD+Qr2CX5BmjCQp4vEnwe8E100LmsU
	 AD0abZMIds60+fBZVd+9AGTk6eZY9Kunyoo4eyPg33SXDD24BX5rI8tPn8QBjeo6HkuJH
	 gkFVOm00tcOHfYEfNsjLnXVohAZWR33mDQDj8IdsWwtWX28Jo84ljGE8ogmiSMkWi3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292661;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=i+HEmZ0vEQOR8MZLn4UGbY30Nnt92pxeBfwGGRAMPdg=;
	b=XuPwXrKvbboE4FbEhaVVNRJRn6HoSCEUgM9l86ZQ+7Gq0klQXFBiuYEOl/A9HtawbT0/
	 Bc6Vas31Kkn+KvNGSEYryHSE/H5GiGBwM662j1F5G9UGSF337ahMjgguQ1nWLBSjBI+LU
	 25mVZUsBUB9S6eQGfv1KTSTzqEZ/3+424fniCUK0tnwzaaHzYc7PnktiNxnK3YLaXcR14
	 /LwrXw9RT27qaWOi5inoJJxX4J8tevUGU4hj7PmL/D/7xD90OwPAeYpeVdJPPBAZZP1Ec
	 tcxH7SmjSXakoQVTWeoqTVqaKJK+bR8Ux0LC6YxQ6Z9aj19u4T+7nZQ68oGMw/AKkWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJh0osUr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D754460A2615;
	Sat, 26 Dec 2026 13:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJh0osUr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292661;
	b=j5qMfW0IATodjQo5ICZ1JNWjsa1AOkOk0JZ24gKI/J+VgjLfU2KnC/rzs1tFUWvN78nZ
	 +mPmqhuhGLcjJ9QUmEkg747LM1FMwiejXn7V7n3f/INzte95+x7kB2tVW3U4Bi+F4JOrU
	 yIBxa0/BJzXg/S1VrkXTrSLwGhUfkbm0gBGiP43OvvgL5Ns+/WCOM1JEr+CUNbwXNp5fS
	 bpuuLXoKSRO4oL+CgCiZ8oiQCb+34ZMnkRHrCLOLnuHZ19idcKpeBBGezGqKZPvfB9iHj
	 WnVrtp9s7C6W7UmHMM1Fx6RENpVx+m9L7YOdhr+iJrCzzXPsHlp3oRRhCyCoGQ9/SsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292661;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=i+HEmZ0vEQOR8MZLn4UGbY30Nnt92pxeBfwGGRAMPdg=;
	b=YBm/a60s+OWkFgSbV/Pg20TlsOltsUVmpf7z8UZWgTj7QHdcIPHMyOVNmfyq9lmGj0Cy
	 i5Kt5ugfdA3Z8JKbnX57TovtM6whKN7DvYZ1oL7+ZH5u/92HQr9oMUZlnEk56sLa+D+tT
	 35ByK7+c/m45615bsBhcaOEXA1Dj21btsuhcjuXw3qv0579iA95bw333NbWJGxu72jyDs
	 ySDxr2IOV69+ibYdmYkGh3oAIvYrkaI0EUb+Tynmn0pHmkrhTg+GCM2f9osac1BqCGL7S
	 ZGEYEHUH+raAAvnjfOCIL0HwGzbHQIXMMT/PXOZbt4nAHfVfbHjWYUKsU2Q6NaLXCXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74F741F00AED;
	Sat, 26 Dec 2026 13:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292661;
	bh=i+HEmZ0vEQOR8MZLn4UGbY30Nnt92pxeBfwGGRAMPdg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OJh0osUru31WAhfuTN8IMwsRoxyLLO1tRCKq3QgrQfBYWpiVn+SG4gklAWgmdcDEy
	 dPNbYf4hfQ2SepFSU6Wwt8ubKDCqn5kKvf2a8uG1xz9fzxynBx4bJLR+MtoAd6Uvjd
	 K2tLoYSgLLdPNCExHeEoqVZsYa+rC8V7FyM94QmHAbMWL1xX1CX2vSuc5BgicweUa6
	 cYe+/uTBG7RbwQapvOre0sdIuMgjkhTE9O8TJTOWsLvRsuvunenzQr0LEnE8J+eMiT
	 gt3pEBx/ue59/Fp7PdswLoWQOzFqipSHBX9oO0cZY2EMKAaNEoNgdQeLmG0GYXDMAz
	 e+9kLldFMUbZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F274557D46;
	Sat, 26 Dec 2026 13:44:16 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:44:05 +0200
Subject: [PATCH v2 33/35] usb: typec: ucsi: glink: simplify notification
 handling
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-ucsi-glink-altmode-v2-33-1f61ceb72f8f@oss.qualcomm.com>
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
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Dmitry Baryshkov <lumag@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3490;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lpWtBnSqhCKlFE3nwWI9Jru0ggtPa8rIl8uEODC72JY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SkSHWOlv0/nhRbNddDVOBxq/N7HDT8LOzid
 Koy8Vv1siyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EpAAKCRCLPIo+Aiko
 1Rm7B/9Rl2X0uBOygNSr12Sjd/MZT7MIabYWeQ6Ta+jP6eHFszGTZfamG0UGfrIdRsnNsQ4PSyC
 jzf7k+XADfRHHZdLjmOu56oYY2ZNfMutM2amrjxP2G/ZdMGYv81KjPzWGf5Ie6Ax0ncfaiy5O0R
 2AKJogpngRF1UR0JEND+qUL+jnBBXqAUsN6BEKBfcIfBREFS8vXIIRqLurugArmcs6pL6Ag/OlQ
 9UrhcCtq0dYSeX4iaxxAkh84TH793ahGYamKZe1iXQuNHtuNaIHd1DPafeHWa11rm6hHdT1etq8
 8/jDOWnI7MXY1GFl8RZhR09notaIsURtChlKVUpKuHnmb9CQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

From: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>

All platforms except Qualcomm SC8180X pass CCI in the notification
message. Use it instead of going back and forth over RPMSG
interface to read CCI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 44 +++++++++++++++++++++++++++++++++++--
 1 file changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 470745d175c5..03a525f3792f 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -6,6 +6,7 @@
 #include <linux/auxiliary_bus.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
@@ -300,6 +301,21 @@ static void pmic_glink_ucsi_write_ack(struct pmic_glink_ucsi *ucsi, const void *
 	complete(&ucsi->write_ack);
 }
 
+/* used everywhere except sc8180x */
+static void pmic_glink_ucsi_notify_ind(struct pmic_glink_ucsi *ucsi, const void *data, size_t len)
+{
+	const struct ucsi_notify_ind_msg *msg;
+
+	if (len != sizeof(*msg)) {
+		dev_err_ratelimited(ucsi->dev, "Unexpected notification struct size %zd\n", len);
+		return;
+	}
+
+	msg = data;
+
+	ucsi_notify_common(ucsi->ucsi, le32_to_cpu(msg->notification));
+}
+
 static void pmic_glink_ucsi_notify(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, notify_work);
@@ -334,7 +350,7 @@ static void pmic_glink_ucsi_register(struct work_struct *work)
 	}
 }
 
-static void pmic_glink_ucsi_callback(const void *data, size_t len, void *priv)
+static void pmic_glink_ucsi_callback_sc8180x(const void *data, size_t len, void *priv)
 {
 	struct pmic_glink_ucsi *ucsi = priv;
 	const struct pmic_glink_hdr *hdr = data;
@@ -352,6 +368,24 @@ static void pmic_glink_ucsi_callback(const void *data, size_t len, void *priv)
 	}
 }
 
+static void pmic_glink_ucsi_callback(const void *data, size_t len, void *priv)
+{
+	struct pmic_glink_ucsi *ucsi = priv;
+	const struct pmic_glink_hdr *hdr = data;
+
+	switch (le32_to_cpu(hdr->opcode)) {
+	case UC_UCSI_READ_BUF_REQ:
+		pmic_glink_ucsi_read_ack(ucsi, data, len);
+		break;
+	case UC_UCSI_WRITE_BUF_REQ:
+		pmic_glink_ucsi_write_ack(ucsi, data, len);
+		break;
+	case UC_UCSI_USBC_NOTIFY_IND:
+		pmic_glink_ucsi_notify_ind(ucsi, data, len);
+		break;
+	}
+}
+
 static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 {
 	struct pmic_glink_ucsi *ucsi = priv;
@@ -402,6 +436,7 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 	struct pmic_glink_ucsi *ucsi;
 	struct device *dev = &adev->dev;
 	const struct of_device_id *match;
+	bool sc8180x_glink;
 	int ret;
 
 	ucsi = devm_kzalloc_obj(dev, *ucsi);
@@ -461,8 +496,13 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	sc8180x_glink = of_device_is_compatible(dev->parent->of_node,
+						"qcom,sc8180x-pmic-glink");
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
-						    pmic_glink_ucsi_callback,
+						    sc8180x_glink ?
+							    pmic_glink_ucsi_callback_sc8180x :
+							    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
 						    ucsi);
 	if (IS_ERR(ucsi->client))

-- 
2.47.3



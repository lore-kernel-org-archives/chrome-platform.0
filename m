Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292653;
	b=lQbhnCxJTsVUMk7C3nC9Y4vltplkS9RbB97ZHLcDiyzUrnLaKPyg7Uj/9dJQbDRA0oU3
	 kV1nP2Jj/j3o3UN3SiMJN3TKq0g3FK2riWqiGGjc44HYDgzD70emSGqvaOL8lxtOaaRt/
	 sSh+MUb56ZqHsNAg6IpnPiSeuuzTXbavJy27TCn2abBMi+y9sXzLrlBQJWunTfr1yXz88
	 +5GuotqJVKEYcPVHaJ6F98pSqFipPOwLkcn9lLX5PyTCiUw7qi6uuSVPstzwe2kCbZf5P
	 e8Rms7YWARBmaIZh9AgqcLHLkYuQqsZpbjF9BVkGBMgcgoj19cB0AnvJhQyWnxEE5iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292653;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FJcgxTUCnNwiXAa+7SGwb78s8hxahtW8bZPm3Fvy7eM=;
	b=lO8Yh5AMA4q3PrbD0tR3qNUuCzJj5dzgyJQyVIIdDDMCJnmgaJT6K+5b6qYqjWFr9i5j
	 13DY3VGavv8JyFfVqPOllNBp9OvQd7qj713lG9hYJ8e5WrSwi5hjDdML6OpPNDaEgXPjH
	 BhNgMsVZo/ivd8O2nHxr1yp+bJdJInn12P0LySsBsS/+uDqnd0PQShX7LWb2uS4U5kDW3
	 2MMJHql/c+WNNoikJR18XZseXfvVhKc5h10ZHERi1s47D/88vkJ3QRCuQt2gpCvgpqZs+
	 57myY+lk3keYOPFwoutZ07zomLbabdKBWH86Z0HUjRQoN9FbKApZKSBRqcYCGr80NPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8uqvpe4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD0C606A31F;
	Sat, 26 Dec 2026 13:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8uqvpe4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292652;
	b=yQUuQITuWH2uaE5ri4VoQbhDgBAVljenjEBOz299brxjEilpg3zR9z4BbgFGnpxhFGvu
	 3TzobeSrNb48njTAfoeGHyd79vNZ12H4sJOCWPDIEPYqAhFZSyJ7NbbKh+4KuUnzj2ODi
	 X8v151GHSNFA3C4ATGT88MjyZ3ZMAK3GDkv+Hzt+bT3nBXprUt6n7EidUgESst3dQmugy
	 CpgDbNQruktN+JHYVE3/Zn7CP4+V5VUBRYfZ+jrTq/aloO/KE8E9eyZKqVb8MCO0Fq5vK
	 OmnYyWaRCszfT+2T2VOjvL8I0Bgoupe2wcSExiD4iGiwdtCKOMWy8JjMgWLBPnJdZ9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292652;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FJcgxTUCnNwiXAa+7SGwb78s8hxahtW8bZPm3Fvy7eM=;
	b=PrQFVCMNqfnKfvW3c8KH/AE0t6ekj8uzSrvXXgwquc/YBKCLy/VyvgG9oKNNBworpijK
	 dCAURknNBy47zUy5jCqAbkh3ZmjoYfSxhv7T67K5PLPySP4ULl3khEJgIJNuB+5Gh278p
	 Z4ZmvUziiy23XUQQhczomZW92zOVkL6U7gjUqlWyJCFgyLSOShB6jR0Sjor9Br2J/+Gob
	 udGPF7idrVl8RhYb8y6/PkgwHLkCTr372MTlD1KuudHiF2tW0UX2FS+pNfWvNcY8oFePY
	 OM+J+uqJ/bFCudPGomx8lmW2vcvcaSTO615wf8g2qGJhFwLScTiVuxbx9nNFjeQPREQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F3221F000E4;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292652;
	bh=FJcgxTUCnNwiXAa+7SGwb78s8hxahtW8bZPm3Fvy7eM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z8uqvpe48jTaMz9rBb5+sfHo5HPoUNFKuSCbqBX4/ktIcpYgzIS9i1E1jJDO1hHNc
	 RMqFFg3HHG5OvhZpcRKEyjuCCMQwDHa6ADhDZA7RBxjQmcfEnOsH9DhPqClf/ixOkw
	 9MLVhJqDWzT6cuAtfaiYBIUePdkMReT/KFoTgGVlQsoqY3zLQoCq2bKXR8oLFNyvI3
	 VxuUdOg1FYF4SW6nR8pgCCbofDqOtw3YkiZAz7Hz9v7J2bVdIffXU/SuCbPPj3V754
	 4Gal/zj7+Hm/OJttyY/MRzKFuto8EdG34Pr7r7zT6e7N/hFcFg7/oRCuWkktBc/XWl
	 Ho2uDrOi+GmMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BA2C57CFE;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:43 +0200
Subject: [PATCH v2 11/35] usb: typec: mux: ptn36502: handle the audio and
 debug accessory modes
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
Message-Id: <20261226-ucsi-glink-altmode-v2-11-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1363;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2tiMmyOpQoTC6LoSTEnLK7WWqnkD4n+U+ww3VkuJTrY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SV+wS2H+4FZZMO22iDVYguSJnXTADq7ltUQ
 BL3cjbE5CGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/ElQAKCRCLPIo+Aiko
 1RrVB/47bbFdh6NR+QErMw5GW4VJaIOALwhFrylrFo5oILs2GPqyXTM3wrefrHTa5QMHvyTdtM0
 tWOKhVrNLFX/OmDKqj3omdtm3La1Y54YM19RFc7fEjHqcxNjo0hYUS/n8hn9Pa06BeEEZZoXS75
 PwilxZVW0j5PvaFHyeH7hu2Q5lerGF8BxDNyUnAFQcDX8nCZH4CIF9YdmquLqT6qV98EfbUBvt8
 i63fpkg/WGfdPsW0ROgJ9Gq0p7ELqMHAjEVp0BGIjb2ebsGAZ4TaUJ9vKayDPxO96SnPulCAyHj
 UYVEhzrvD5m31UM4rQF5B7TCf34rpaUjZZm5sbxROL892mKh
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The retimer rejects the audio and debug accessory modes with -EINVAL,
without passing them on to the next mux. The port drivers set them with
typec_set_mode(), so once it configures the retimers as well, setting them
fails before the port mux, such as an audio switch, gets configured.

Neither mode uses the SuperSpeed lanes. Put the retimer in the deep power
saving state, as for the safe state.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/mux/ptn36502.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/mux/ptn36502.c b/drivers/usb/typec/mux/ptn36502.c
index 0c39bfb863fa..7e83c098fec7 100644
--- a/drivers/usb/typec/mux/ptn36502.c
+++ b/drivers/usb/typec/mux/ptn36502.c
@@ -82,8 +82,14 @@ static int ptn36502_set(struct ptn36502 *ptn)
 	unsigned int ctrl1_val = 0;
 	unsigned int lane_ctrl_val = 0;
 	unsigned int link_ctrl_val = 0;
+	unsigned long mode = ptn->mode;
 
-	switch (ptn->mode) {
+	/* The accessory modes share their values with the DP states */
+	if (ptn->svid != USB_TYPEC_DP_SID &&
+	    (mode == TYPEC_MODE_AUDIO || mode == TYPEC_MODE_DEBUG))
+		mode = TYPEC_STATE_SAFE;
+
+	switch (mode) {
 	case TYPEC_STATE_SAFE:
 		/* Deep power saving state */
 		regmap_write(ptn->regmap, PTN36502_MODE_CTRL1_REG,

-- 
2.47.3



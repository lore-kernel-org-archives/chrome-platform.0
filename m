Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292653;
	b=HrD8MBXK3mu2IXvtvvmsHKEK6UqfH5dGLifvl1MBOTIG5w7hAtBZBmhVpq9UBDwC4YKg
	 E+kCyFmQrzmI8CB7BJuSYTzL398hcQMLAzlVXGzvDVPUHdqkbWx6maC1nJ2L3bAPYLQS6
	 5v0iUKbFeosCNnhjsRXzInIFIk0Ly92W33hTx7NaOXa3TW+grKsN/eSBNMYz7CNfGA6mP
	 91mLrJ7pj6lv1ZZYuKivjL10bOdUzrG2KjzMM5G0g+ttWopH13yxeyxZzdCUcsuSu64Vl
	 qds2uHTte4ZZ7rEcRtBqmGbc7gnZsT3MjmNPIlh0YLIBYCniv2RQ8zNaWyI0VkiIrxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292653;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5vMpYEfMnbuMLj9P/rsGpGNGLvomn2Z6S5PPBZnXDWI=;
	b=Y2Em6ZWjEeJB20E0WumyvEn3Om7hL7ISPbFHKYHnGafxUmrPN4RRLkhV/J+r22ePcr7B
	 gX8k1aegQtx+0XVFDaWhnjwHinOMxIS7vVI4i3yhFOn/ahp7VECd/IA1RYqHH/wZfcK1X
	 omSs+pIuQWWyXD9J786Oc/jnjqZdtTcCP7vJdz1vPN5JNX3OdmAFuW1SOthVwfQNV71Db
	 uQNLmDhRKPr4Y2kmqgCLBtoivOuz5VtqSOXJr2NwshisDnMxU05+mWtG2OH+8gP2rwBm3
	 /z1kx5NP68F2lfdvlzNYssO42q1+L8SwlAmxhkRVvGW2LzpajNBYMJp0epuYbXHNx5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnK5qOl2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C43860A2602;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnK5qOl2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292653;
	b=bVjHlVcFyOL7aJnGz11KHrOJKSsFb/YxZjf5mLy4H2s1aG+VLn0XKpl6FasCQM0jraD5
	 BEMSc5ExrPgA1UdE0PcXLxDkWRXtnfH+nBX30dDnB1lRkgfVY0ZhijwH9ud4qsr8vpv4n
	 IIwFUtYmyqRNfsHhgd5rnOH3trtbqAATIg3igWz3iI3crqOFp8FuAlREbSA6vmV6QHgAx
	 0tSahLLYrFOl0QeYOcAfmrUkCjZfbvQw17pIVQd4LPXy2qYoQ5RB/Wc9QNDp3E3Sco4m7
	 lSlRMaLsT4HaBPWlCh9hNqXIaM2Kh6IKofsYb5Oh0QDFg5yCxeOIq7HpDScUnKp00CA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292653;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5vMpYEfMnbuMLj9P/rsGpGNGLvomn2Z6S5PPBZnXDWI=;
	b=KsgcEYAbm19vfilYnE+nq+Hl+ZJmPO+bbnsJ9PmH9GAfqSpNg8zAHWTB2Dfx1FjUlJEB
	 xcllx44lwc00ImXtlgAWT2TO5eP0VpyBUlutOprrg/Bq3zuJ1UfRZqcLx+Iv1n3gsfegi
	 NsdnXu4K5AfdCPlBZ7DOULBCRO0eZ9+n3TChbhMmJvfE/G3HOliVWj7EAYqaelpn8pH8k
	 HPzYVV2reshG8Z3T8W4IHcOgyo1fjYdr+ayvdRmXYXUBMSZGT2367/94wT0dHqvAyWkfV
	 b8ohA/edWwVSQy4278S0AGt59acW7TsdJUpVFJivcQ7AK+n6iuvt52W/Iq2pzggChCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B1271F000DC;
	Sat, 26 Dec 2026 13:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292653;
	bh=5vMpYEfMnbuMLj9P/rsGpGNGLvomn2Z6S5PPBZnXDWI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QnK5qOl2iL6xymgaLPNSy3LsA7nX4wJ4/xQVbIY75EYPv7G3R4NWj6YnxtIs5jmnw
	 iu79w7ToBIpDIQlLC/QNTjkQFCLh5P0e6E4pE/T4CVjcixHP1Mq22/OA33jsdq30MT
	 MwY/DCNnUnuc4szDdscvDfZZ0McVtz1g+bbHptTtH0WN57rFAe9ZktX5x0GjlIYr3h
	 1/Y5eQnqGAMPrn6T/3oAtYFQ+bZBBq8nCTGDnD1QqrKOzluBSsOWTvm0+IB3JmUYqE
	 5kRcmAb4rirB86aD/TqJcQy4lgGq3d3r/ucxGsBtDf+wfqdVjSuxOkpUpTE9LvXN1o
	 t7Jhd84Mkt9rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC38D57D03;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:45 +0200
Subject: [PATCH v2 13/35] usb: typec: Handle retimers in typec_set_mode()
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
Message-Id: <20261226-ucsi-glink-altmode-v2-13-1f61ceb72f8f@oss.qualcomm.com>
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
 Dmitry Baryshkov <lumag@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1455;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9e400buSQcyycc1NLXnpWiVXm+FoMPDrNAZZclbrxXY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SXmz/Nlk3cXRST/Dii2H58a8jG/nVxpFEZk
 SQc9La/oxKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/ElwAKCRCLPIo+Aiko
 1ZQMB/9yVZqTR5h+Fpw57jCE3ND8UhiPGkBE+3Eg2TL6jiLFkdZ1RuMKILoLkrklGGAzJTPQQnq
 A6wMZGIzKjzS5mq2Pj8/PpVA5T9oJ7YQv8XaqgG//DQvfJM2r8tZM4fiKi5AHOYXeobChxQWF0H
 /2o6B5uTtJ0yCaopJdD7oLyDIzQvVx+aq4Z2ZeOLlGtHwqD8TSbKo9+YABhFOBXEaKHBcS1K/p8
 onMG6+4c+KOK4Wirs/U+/lpT7oAAgijhacnvds20LI5bJfHMie/lS1NV4yNKvu99oItlRSkSAXc
 yzFORWON0uiDAJN9b6U6LnomdC8/5ilmZEf4e7wP3sWPwyFq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

From: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>

Make typec_set_mode() also handle retimers in addition to muxes. Setting
the USB mode requires retimers to be configured in addition to just
switching the mux configuration.

Reviewed-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/class.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
index f95418d020b5..ee7eca8a1a5a 100644
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -2500,14 +2500,21 @@ EXPORT_SYMBOL_GPL(typec_get_orientation);
  * @mode: Accessory Mode, USB Operation or Safe State
  *
  * Configure @port for Accessory Mode @mode. This function will configure the
- * muxes needed for @mode.
+ * muxes and retimers needed for @mode.
  */
 int typec_set_mode(struct typec_port *port, int mode)
 {
+	struct typec_retimer_state retimer_state = { };
 	struct typec_mux_state state = { };
+	int ret;
 
+	retimer_state.mode = mode;
 	state.mode = mode;
 
+	ret = typec_retimer_set(port->retimer, &retimer_state);
+	if (ret)
+		return ret;
+
 	return typec_mux_set(port->mux, &state);
 }
 EXPORT_SYMBOL_GPL(typec_set_mode);

-- 
2.47.3



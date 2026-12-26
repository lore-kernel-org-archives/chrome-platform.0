Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292660;
	b=E8hXlMTe37KLCXy8kNXh6JUlWyZUGhLLooY8dyU3IQuSfNkwGaZknUy0D5Gc9RQQDsML
	 1t5T6sxha6UhAxsjhVHiTBQsMsLB3XJdhjEB5xLiRXEruXkwbUgTwt69oeLgBiFzbbMSh
	 LTpZzXzYhiyx+S4gndN79NRZAZ2bHFz+2J6LyPzDW5EQnLZyyVjnDGeY3Y6dATskoBoxQ
	 M52FGT8M0jBtNoU/8e+UALj+jVQ+E6Zjh6f/ad7JwCxs8Ng7pWnS4W9El+Yj4mJ/W545Z
	 uR06kPNqsu/yqBYpLO3qNM5fTg/AjwCkePr4xQHf2eP811uvQ9V9SMjNI500fLnBVbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292660;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HYSffdp/VS9pttbQVpJzAmpia42A0GBUlozBP3oN2ts=;
	b=ucl6yfwKRZ7zYeZwX9sYUSnTqVpyE8FudWjQVR2XviYGTVBZGKzVj8BFNEU7S4Dqkql5
	 UImSOaKjSFx2KjSEnw0yz92ySfqWNS88trQiAP7pgiwq2wQ1WQtYUz78RDCDT6xDt/JsV
	 K7Z7COWqgpfZ9KIfgscCjRuhyO9WBJreYSST5JGc8uqDPGCWTAhnaaHv9Fr2GIPLBiFUn
	 Cd5gCrmYizP9xu8vTLC2eDcNcPZmxRVgCwNuqaFHmhI6mX63OEprukWE/c7ep3prRXTiJ
	 MGih61wv7aqI3oqa8+y3nbhUZ8iTv1mBGXHsJu5yK5qD1IDjNTXtIHkeuyUt09+ce6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+Nzt8U2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3540F60A6F57;
	Sat, 26 Dec 2026 13:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+Nzt8U2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292660;
	b=IRDYdesqxJWSDnbGW5JGbJna/IBoPATmfAyozCTpci6lYMpMOE84P18PJA2cfzLSiIRT
	 43l/0Sr+yUNZ5/oiQ8XMyoA8j6l60OmnMr2f3+plk3OIJMpFYvZC4g9XSZ+2i7o1Y0Flb
	 /sh+SjIs/S6Jx5O+8ekaCGmkEw1Jn+4cKOd/9qHgER2L+pNhoJBwWRCRLi7h4U0UF4ie7
	 IYv0iuWrj7xu6MgZwS/MuaT0nU/4eqViGWYLX95W/0uYOQFj+tTquLx2CdStm3akkscjm
	 ow35PHBzMLEm5B0q0iuuA8YF63sXhk7r7m11M/NeKofzU1CvgSTtY0NH++W6+ViYRaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HYSffdp/VS9pttbQVpJzAmpia42A0GBUlozBP3oN2ts=;
	b=ecIJz5Ck6EPXa0X+UxOB0XM76L3uGRpXAq6ze18o4Rv5jtyWSbsepi88ZwwlDgdNGbbg
	 M8NgXUhu/bRXwf3w3/yEh3kWOzM/gjSl/aikwKkoppyR2n2WH9D8TERjkF9FMqCrBV2q3
	 yO2Q4OiBCD7MGZ9u6rqkSEBwtpjM+riZBT5fQO8G6dLzqS+KqH5GbefrE1DueEylFwege
	 fRjl4E8dUezIC03dmSDHogLF3IGak+r6KG6fFMtHaxvjvQcMvLyABGMYUBNE7c39O11un
	 MrSGajBGHq7fXCybY8UR8Pr7gFf7AgrKPB4hN4x0N50lAMtq8UNoYMsQXGxetVeFG3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9865E1F00AF6;
	Sat, 26 Dec 2026 13:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292660;
	bh=HYSffdp/VS9pttbQVpJzAmpia42A0GBUlozBP3oN2ts=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X+Nzt8U2dY3yw8AWMoRIETACwqgbuUzCb2xQowWaYNC3U3VVqmtC1sotlZxgvzmbq
	 2FXSJ9bzNxSqmEt4UdS1pn+UvzXpABvGWi5Z6Yiwl+qXEV5Gv6uLUl3u4F344fMN6C
	 UfeUJTzahv/LO7hCUXKqolbhBeUslzBUreD9ozIbLgeW8SuwBTURJh7JGdSlG9BhyU
	 XqFdD6fgSaiKCFEbPbOX4rziW2Eel/Idfs/5yWuIkvQ2GRcU1FgZzenJxZ/eqJL+TV
	 wE0Jc+nrf+W9049FKERw+8jEKOFQTNtsELmR16bsL1/XGXtcNiCMk0FA6A01jpyMAP
	 WUfvwJUJJg/gA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24FDF57D2F;
	Sat, 26 Dec 2026 13:44:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:58 +0200
Subject: [PATCH v2 26/35] platform/chrome: cros_ec_typec: use
 typec_enter_usb() for USB4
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
Message-Id: <20261226-ucsi-glink-altmode-v2-26-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1104;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2wYGJS+AH3Aj3Z+jgFBxDnb+OcHCyQOOehPgGD9uOqY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8Sf2L/1+kk/ZZCTOXg22mX1xEuLqa2eHiLPE
 oimmsbBXqaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EnwAKCRCLPIo+Aiko
 1VsLB/45cubEUzPnld3PoAD2opcoyAbGNH7G3bpividVP5pTGlfq7knzYvLw9op+iRkE59RRFIK
 yDL7yINPYhfFuB04m+Gz3il1WPxiN0/bdPE0PpFFDpelKPDkmHtc5sSfzD5yCiOqiQ6uZqyyl90
 TaZF3H4jbNyOrjyoYNQFpjaWtsLj+R/rzQI4W82P3VjxshrvyvEE1NAxHA/SI04gLg8L2+KMg/w
 lnqvy4pNnw+o8c722VSsqsnCDEvzWB91p4XDtcJbTDaaI0MA1ZPHYFKkRD/Y1Y0Y3LZX4vL5IZs
 gxhGBtx4zHcbapTJ1evIzeB3KIGdsI03TOB8vpa0YLA82MEZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver configures the mux for USB4 directly, through its own mux
handle, but never passes the USB4 state to the retimers, unlike for the
other modes.

Use typec_enter_usb(), which configures both with the Enter_USB data.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/platform/chrome/cros_ec_typec.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/chrome/cros_ec_typec.c
index 4e2c6a1fdf71..b97c18a14e5d 100644
--- a/drivers/platform/chrome/cros_ec_typec.c
+++ b/drivers/platform/chrome/cros_ec_typec.c
@@ -772,10 +772,10 @@ static int cros_typec_enable_usb4(struct cros_typec_data *typec,
 				       USB_PD_CTRL_ACTIVE_LINK_UNIDIR);
 
 	port->state.alt = NULL;
-	port->state.data = &data;
+	port->state.data = NULL;
 	port->state.mode = TYPEC_MODE_USB4;
 
-	return typec_mux_set(port->mux, &port->state);
+	return typec_enter_usb(port->port, &data);
 }
 
 static int cros_typec_configure_mux(struct cros_typec_data *typec, int port_num,

-- 
2.47.3



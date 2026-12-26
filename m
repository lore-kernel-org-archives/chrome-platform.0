Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292660;
	b=uhvxB41JdR5YNdHf58AnYHg/p6K8V0Q1vXQk8Ywp8YyaRHlL+UrbwMPSQ6JqaXo3ug7T
	 W4go9r7h5AkIZVgzl69TYP4I1XhF/WNB2zllw9cSa3zyqk1KdcNFB3CAoZ+C0eE5WddQR
	 V6k9H1VyTGQNKDG8w29mVB4xE8zS+gfdMECLYYFkc2jg0NrPT45Bijc25z2A3Gh8iAMdO
	 ojHTGzTtIeUOXCeEMe+SyBFyMi6ZUuxQaIt8YsprWFRn3eNlHjkLn40DBUf6RYmra6fOh
	 ycToENAhxC8ctzlXZi6dtvcxwvj16+sq5zB7tqBXzsl8lApFnQWlsvVtBEm4sLx2Xhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292660;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bGuhBUkvBhy0ZSc6iaupm1g9wuuS46PQHf2HB3ODai8=;
	b=vGFt7EL7g8aQAAX90hyv/6CfmhyI4DGhGFm0NxsxT5cXyY4DdUfgxnXXLl1Neq2aNIRa
	 SU+bMQwL/Ya1tw3R58YIh1h8WN6avcABUp7Qq98YG2YVo9pWVYvy31iANrPugF7y1kTkX
	 tQoGHJnrkEBhGI6srS7JsFBEUoTF1ejFPFhBp/DUVzNDdaymD0FldRB4SiIdViRespmKY
	 ghpBRIBTeZwMW4p/kdy1qyTUwNz18QzbTT8tws2WCZjsPBhTcr12FjDlPIYyfWr/fc0Jb
	 EBSnN1l9MmtaPwoaqWRGbp4LqqGrgGR8u/6vXmjJnwTYEJfFCjTISh3iUG8UQxG2n1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Til7HdJG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E57606A326;
	Sat, 26 Dec 2026 13:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Til7HdJG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292660;
	b=A+KqL9PjhUo48xZoSaKSrn8JLOsWy6NGIP8S1CRRNQd5oxVS3VdNfPB7v+5rHTUplnQ8
	 /3ga5NflELsOdKnTEkrTvKMKhmv4qEUK/jm9RaizhOASvCOOoKJGIzieWBMJgNT3UZ0+p
	 exp3rsSSIwts1lftqbSDKTXube5r155zhpmwNj2GwmCJgpAASilP1RbHB+87Evtdd7XdF
	 Z2usFJPtYqneV39eQUNUomriWlngL6xYPuXjUWIGUk5rtJ/zvkxqbNlHWNSMVpfZiWUWH
	 eiMLxTgOpJvOnO3gdDFLM8HxBRcbsWBtDUkiFyM/4+CV92kIuCVOXvvVACm8gG9sO6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bGuhBUkvBhy0ZSc6iaupm1g9wuuS46PQHf2HB3ODai8=;
	b=T6ULneaNASLrrRRwJeSFahgxKwHRgLlyzGVVzWBHyG700up6jAP505qWJ49N3OhwTRX+
	 inJuhinlSG6IUOe/9u1WzUyRQWXo4p81pG8gS9sMFF/xvO+QMW76nt1aH+GkUxfQ9chAj
	 onbhUDgKmYzvawz1brZ2V9C7H3rnN3eVA7ZDKEw77cKckhyDita1KR6cFb62WgijhLx4g
	 8dCOeY0XyoksW4BuFiWq5gtXzPYm6UQh9aNdhoL7pReJbffBAEZlWG0iatfOydMr64a8e
	 3dvsNLLtHguhFdIIRp9mguFAMY6hy0v8zGwixTfCBwk+epzL2eCBYIzhmsD491ILUng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5270C1F000DB;
	Sat, 26 Dec 2026 13:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292660;
	bh=bGuhBUkvBhy0ZSc6iaupm1g9wuuS46PQHf2HB3ODai8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Til7HdJGXqlfaJHg7EeryWlblKzMOWA2VbwlkCwb1Fa9PDsc5vwkyky8kilHr7xSr
	 vheoanu3TBOxrk55skrp10PfLNR2qVP3ypSkLETaNReqWhp1YWVOVTuEoi39pHotPT
	 +gm3prVGXEllQXnMdGRJ60RFYiVeuMSp/eiry6ZrosyGm8cVF3XTCxUjVvN60G9P5d
	 eBbQD5IWiCcgBHI4zj3ltqeCCFKhy5Y10OX3N4qalY9AeWX+KUQFIc9HmFyxj7cdEy
	 iaSZWAMC9ggIsEKTnHU57zWfRpRS2I8gbf+9RfIS19YIWUl6PWX1tNQnD1QYaZoDuu
	 CnRPIbCLvahyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF1EE57D2B;
	Sat, 26 Dec 2026 13:44:14 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:57 +0200
Subject: [PATCH v2 25/35] usb: typec: tipd: use typec_enter_usb() for USB4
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
Message-Id: <20261226-ucsi-glink-altmode-v2-25-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1050;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=eKcxhD6xXY9dDsfHyvK9G7nOQpAp9U21uHxwELPM+A8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8Sfv6aSo3Gwc+sM7W4DlP2s57t6O1Vk1isyF
 4ByXM17OlWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EnwAKCRCLPIo+Aiko
 1cKOCACi6jirxNikughXStQQuWhpHmPGng0Zhu+RFZL83U1BenWpGdMZYNIias4ckzkc5YSsadb
 6KBJZZjGOxQ2nfC3OjCA9oXILMw5ucWjEbFeDGfTHbfypk7Btltnh+9v4L1E3x4nPVbtOKCYXgw
 ib9YwcjbCzwX0o4SBvLzU++Ccd/m46ijoxsbloJjUIxTpW4EPRxGzJA8It2WQgChWgK4fa1vXoZ
 UT8YjLQ8fpLD1ke7tHqCRK3g2Z7THzT4aeoWz+7RnyF0nWTEbLROhRxumHij2Hpd4wkapEvLlzX
 XVsz8aLvNOJ79hIMRESjjSwBAcJq1oPzXYVVyaKfMJaEU72U
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver configures the mux for USB4 directly, through its own mux
handle, and leaves the retimers of the port unconfigured.

Use typec_enter_usb(), which configures both with the Enter_USB data.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/tipd/core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
index c9a8f28fc4b8..f4becf7af743 100644
--- a/drivers/usb/typec/tipd/core.c
+++ b/drivers/usb/typec/tipd/core.c
@@ -758,9 +758,8 @@ static void cd321x_typec_update_mode(struct tps6598x *tps, struct cd321x_status
 			!!(st->data_status & TPS_DATA_STATUS_ACTIVE_LINK_TRAIN);
 
 		cd321x->state.alt = NULL;
-		cd321x->state.data = &eusb_data;
 		cd321x->state.mode = TYPEC_MODE_USB4;
-		typec_mux_set(cd321x->mux, &cd321x->state);
+		typec_enter_usb(cd321x->tps.port, &eusb_data);
 	} else {
 		if (cd321x->state.alt == NULL && cd321x->state.mode == TYPEC_STATE_USB)
 			return;

-- 
2.47.3



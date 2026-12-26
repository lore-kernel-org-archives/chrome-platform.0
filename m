Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292655;
	b=gwotJlCd0bGVXH6DvvcGvNUvWqRybQo6/ULev5wMbSlUgHo/4o4MLxgBpst0krHmtXHr
	 h2fdZwiyCWNi31IJmuTKkz3EqcxOHONjN+n43K9UMwGwU6noewnVzPEkTfehis/yzPOJ1
	 VMLEKbBNCzx7RqgFRvhRlEYeXlBBCHNuJb7P1PLMFJidpefQGdbf0Pn7scrMU5GOA4TPb
	 lBz1Vr6dlzRy/MKizrn62hY2ulfqWmg9ldUFVs1Iv2U4J1gbKlQMSAZdf5V58hMz/td1C
	 Gg/s+4PVuPO4wZXoxwdxOygBbG13k4Gjx4Ngbc0T/KCZk0Re4W6p4+5fMrcI5KJFmPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+SkTZJB9vnT99p92c3UohVRJ/K0uaC4jN9K5JxprsCI=;
	b=cSMSYWmKwhacMMKp5CBDynGA/YNqKM70i/JmDn3S5iqSUcmiNLmzzEqF5n9IT+OromIh
	 siSZXu+o0rO6ZrBd4myUVoiA0X5MnUih1mUcjbmHxcINCNC7IU8Vt1NlAowVFdDsMgRMg
	 hIGEu9QEMzqzNmJkwIBSfOC2Rru77wFgI7WAiKJ4SmufAoE24f2Mfudg/HSKwIPdjYcj6
	 Rm8+wxTwaqWiAwJ1RI53JdGyQQksCDb5fulG3FsjVLwSOl0epd1rEibx/axJMVuowEI+z
	 cgU6niJcuPvWizg9M1zIEBKnmSiLhFC5bMxuEK1cLTWuVUwGmwAo3Hn+tlA9sUMICNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8cYVZ4j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F1E606A6AE;
	Sat, 26 Dec 2026 13:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8cYVZ4j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292655;
	b=YkML/3xG9t4LZQ6v9g+8+O7emmnhcUdNM7rx+2vQzBR8K1WcleDz1b1XH/y9uL641jcx
	 TpniYN8DRG6HRcbRSjGJCMKSVlieQdPB5uEKF9Npqdi0hNUnS4ZAecEnEvfgY1bF4D2Tg
	 8iCWilkJYTMToZ/nya4wMtgJMCB8OW7ykLSqXdAnekT5k1aC745rseRFZKQlatVkgJOPK
	 fM28ke5SiwJv0ql7K8RQGZGaRPUsnIZ3qBI2N3vj8CVgEHuj5h7QWL+eOMsnYqGf8jNeY
	 snS0Ww4M2m/YmGusRUw973/UNLmngfbiwfzuLB4NN2mVB3yg7R7QnBhobdF3qzH/kGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+SkTZJB9vnT99p92c3UohVRJ/K0uaC4jN9K5JxprsCI=;
	b=W5a9H2D2YFAwIMixwrrC//Q1ecByKygCdZtL3b0t4Eo77VWHv/CYXeZvdEZLeMvI2auk
	 nrL1HvwmTCZc+mkAH1QUlS3YX4u/OyYOGG4jYzY9zGGmH++qvrZZgVb40vLrG5BAmqGaX
	 LMGkRdMCzy2VnFe0IkuA5FKbgQex+OZUVGTiPBT18KBAg6CaXujhC2+3zrzF5ZgQ4GYox
	 LzwZaul7WE/XsKbUa3G/fb3g2rt5UGZr7utoAvgDDJYVOHEJZ7udaUO9fifPofZ6hvFIX
	 uQOjbZFzq+2X9oB7sf6SlRzPE9+Wh0CYfWMT5YsSKHh9UEJR55YWHVaYSuOIfEhy0yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F3C121F00AEC;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292655;
	bh=+SkTZJB9vnT99p92c3UohVRJ/K0uaC4jN9K5JxprsCI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j8cYVZ4jFArJCdZAulkiGYJVIItjp8Ixg1t8N19cpTGorYpnGW+fNMw+7YKGQwREt
	 qX8+3LjV0vuI/wg7VaAOn4S71guMnRCwqPSAd4rTHns8vXs9myRUtoHAmYXajfq8eD
	 z8wGV9ngHc3EBocCr8Uj8kjlCM+vxiqCu7wPAaV8DZO8eLwVOGbviB3dO6qs5Bi9BZ
	 kiEzuOnjfU40j/MxfYuMZzBlw5Ec0cpLiF0ooJJpFYrb9AhgFPSs0YCz8tcIh4qP4v
	 FIeV6LfLXEBg2+MkAHV0ONzhxr4LvEpQluHrA9A9Y7HG7iM+w2aChXspJ+f2PYTopY
	 TtuzfurHutTWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8091057D1A;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:52 +0200
Subject: [PATCH v2 20/35] usb: typec: ucsi: thunderbolt: acknowledge a mode
 entered by the PPM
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
Message-Id: <20261226-ucsi-glink-altmode-v2-20-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2621;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=M3Ihl2Zh9zFkKW5zV13La9kcHXqMjLooddKHzX0+XEc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SbzjpxNy6Sor5jAG23v88LfdY3++NCdqBxU
 X1vXe9ECnCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EmwAKCRCLPIo+Aiko
 1bb1CACI+8Oa+bd4P0fuuEpTZJt0zn59FRzYZPMjMpAzouKZX5l5oDbEQsAnQAX8Tz0jOHkFjTb
 QZaDrf9s0lZdResV1V5Hu3UZc3ckWPyJcFwSvUDjKwHRqonGSa0VQNiKNyC8I0THle0wVCM8vxZ
 htkNjWKctEn2WkW4UUwX0+/zZlgvgY7c/U9PoLNYaDqMd0QgHpHds4jYAii2Yti0AakrmbJ6sqs
 69bJY9ALnZpwjox+P5ut/JwKpSqzX8gwgAmS9crLlRXhlNhIcnaDfWFKVdKpwz8kfqwLheTQID5
 sSxXdnxYAei0G3KhhqzvRFVXL/I+ms7lJsPX9mnoRytVMOcL
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

If the PPM has already entered Thunderbolt mode, the Enter request from
the alternate mode driver returns without a response. The driver then
never sees the Enter Mode ACK, so it never configures the mux and the
retimer for the Thunderbolt connection.

The mode being entered is the requested one, so acknowledge it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/thunderbolt.c | 44 ++++++++++++++++++++----------------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/drivers/usb/typec/ucsi/thunderbolt.c b/drivers/usb/typec/ucsi/thunderbolt.c
index 6641d536197c..a419a9a4b640 100644
--- a/drivers/usb/typec/ucsi/thunderbolt.c
+++ b/drivers/usb/typec/ucsi/thunderbolt.c
@@ -43,11 +43,26 @@ static void ucsi_thunderbolt_work(struct work_struct *work)
 	tbt->header = 0;
 }
 
+static int ucsi_thunderbolt_ack(struct ucsi_tbt *tbt, int cmd)
+{
+	int svdm_version;
+
+	svdm_version = typec_altmode_get_svdm_version(tbt->alt);
+	if (svdm_version < 0)
+		return svdm_version;
+
+	tbt->header = VDO(USB_TYPEC_TBT_SID, 1, svdm_version, cmd);
+	tbt->header |= VDO_OPOS(TYPEC_TBT_MODE);
+	tbt->header |= VDO_CMDT(CMDT_RSP_ACK);
+
+	schedule_work(&tbt->work);
+
+	return 0;
+}
+
 static int ucsi_thunderbolt_set_altmode(struct ucsi_tbt *tbt,
 					bool enter, u32 vdo)
 {
-	int svdm_version;
-	int cmd;
 	int ret;
 	u64 command = UCSI_SET_NEW_CAM |
 		      UCSI_CONNECTOR_NUMBER(tbt->con->num) |
@@ -61,21 +76,7 @@ static int ucsi_thunderbolt_set_altmode(struct ucsi_tbt *tbt,
 	if (ret < 0)
 		return ret;
 
-	svdm_version = typec_altmode_get_svdm_version(tbt->alt);
-	if (svdm_version < 0)
-		return svdm_version;
-
-	if (enter)
-		cmd = CMD_ENTER_MODE;
-	else
-		cmd = CMD_EXIT_MODE;
-	tbt->header = VDO(USB_TYPEC_TBT_SID, 1, svdm_version, cmd);
-	tbt->header |= VDO_OPOS(TYPEC_TBT_MODE);
-	tbt->header |= VDO_CMDT(CMDT_RSP_ACK);
-
-	schedule_work(&tbt->work);
-
-	return 0;
+	return ucsi_thunderbolt_ack(tbt, enter ? CMD_ENTER_MODE : CMD_EXIT_MODE);
 }
 
 static int ucsi_thunderbolt_enter(struct typec_altmode *alt, u32 *vdo)
@@ -98,10 +99,13 @@ static int ucsi_thunderbolt_enter(struct typec_altmode *alt, u32 *vdo)
 	}
 
 	if (cur != 0xff) {
-		if (cur >= UCSI_MAX_ALTMODES || con->port_altmode[cur] != alt)
+		if (cur >= UCSI_MAX_ALTMODES || con->port_altmode[cur] != alt) {
 			ret = -EBUSY;
-		else
-			ret = 0;
+			goto err_unlock;
+		}
+
+		ret = ucsi_thunderbolt_ack(tbt, CMD_ENTER_MODE);
+		ucsi_altmode_update_active(con);
 		goto err_unlock;
 	}
 

-- 
2.47.3



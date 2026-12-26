Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292661;
	b=pxf261N7bwttJ7hzy9nesOELMrZF1rzXFqyx4riIrvkaTP/2PBo2+oHRXT7zdmvD6lEl
	 y2kQ/9/a5w4SA8ToYQn2MjXC8gx6GYUb4IeVKt6F4wdPKk2Tnl+Zm304qwZiORHjceG+t
	 cT8WYdloQpBPNyTVIy5P5rTmqe7+FgFvVks88/qsNGDUVcdysZYISPoSrG6Q/VNypmTOS
	 wSllM2AzQurBnhmvjnEcuYMKzIpKq1vLh8YJuzeGxlRYRmY+4BtB9Cuw47ylF/J2yx3PM
	 iGYlUxJu9H1B78cqvQ19x5hYgDIM9+B4d1LXrdOYXYu6QIcssisAizf6OKFdfB71pjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292661;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dd/bKFqg2Xt82AFh6JmiETszOYkv7+LIHoj3TFhphLw=;
	b=thfXNLCi6hPDHdHhGQH1ayy3sFncrEiYKT9yY7wvQuD1Sty2PqdJObL5/FJWDKiNRdLs
	 cyiflLqWQPdQo9IiyUkKxqSopms9bAS1ONR7t24gdoruiiuFsnKBXlhWi9DKXyZU4C4Xo
	 wD6YsgZLx2RB2hyHGRXcV5+EKosemSOVd7Mt4D07fgIWaoVflR237LlcKrUWrr2W79M9e
	 Idwjy0hm4hH1rRa5NauJAP0jXb0UI9etfs/fYN8OOCZuhzb9nqQwnC7Z7IgCm/BP8GiTy
	 +1MSr51RHw/5X++C8j4FcaPkVxD3AjO+bRjZ+sjkC/zMLK2olRyXNdc+zWT9n/CvARQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6WNqAxn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD24606B467;
	Sat, 26 Dec 2026 13:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6WNqAxn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292661;
	b=sx5DR15axHCEzvO0CzVeY5/N9jq0mJ6mA29R0rvPp/yEwP631yn9bwqDakQ2BomwA9CN
	 /O2AMwgpz05iMqXt8opMqUZYJfQ8pJSaJYx6r1xsmjlh14DwRgibqxblEHs0X6YUHgUF+
	 8MWdHPGTUc/inXzh3B6TxuGhWrhDCqba88hHyLulGqCwyT71AfyLfzn5eZYPeC6nhY8ns
	 HrgoQgRoC/tfPZP/9iYEVxDWownKmIGukM5DeivpthLS+AN27IC7/W4svhymTmDvox/8A
	 +jZ1L56z/fA4gHHWwaKsVRV5vizf9toEBH4MnnZcV7TvQNqlR9xobbV/kzzP7pp9bGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292661;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dd/bKFqg2Xt82AFh6JmiETszOYkv7+LIHoj3TFhphLw=;
	b=NH9u7VLEYchjMQg51AuROLXJeQE789gVrW7pDaWE0bKmzs55mT08JQPFKGoPvJJyb93J
	 mYiJGYRe7ak0/MuwPkZqTum5XIWw7vfCS5Q1O1UGe0XxejG65lgsZeDP+3VacCM0uPBkt
	 v5Zj+OvDyvW/1wN3Z8v3RnLuI+fOFCk1T3ASbG4LFRVXpoj7QTevXrxhlFwz2TwyViPEe
	 KhsXliE1zaviCWjMJDIqNObpz2gL2L0QrIwNA+HeRTQIAUANIRC7s3qcCRfIBsIY4AhsH
	 PiLabXonvLAfcu7Zi4NBYmVoAJwT/Q1CcJTQQV4jRIJRoMwNuBId5KHDquAbhKZUzuA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 616781F008B4;
	Sat, 26 Dec 2026 13:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292661;
	bh=Dd/bKFqg2Xt82AFh6JmiETszOYkv7+LIHoj3TFhphLw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T6WNqAxnVMGJCgrh2BPZx1FeG9KPfJ+bH+pDU+EDkPoGnVQSgaPn2U5t2xXUORbBz
	 AXn+JW61UtNnpaydt11yE0nxBgs5HDX8gjIVcvd5brY1NONGpfm6P18zIxiYnRHsnj
	 aPA7NOWkQivwftIlXwlzmqFQzR9z3chMnRF3qMpYKsVaULx0K8gD92A074p6LPfbj5
	 is9xOlAk9erlhVVaBvngd2/GMBnoRcOII9D2euFYnVO6Kpf7izmItTrS3lH1fcBpbs
	 gqTO7bYG5vtuU7xD8orJ9r3Env6MW2fu0FGAeHbj539lCAlEvfu1sd/gOXHbFmSngD
	 IW/H8iSFPRsIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E07C857D38;
	Sat, 26 Dec 2026 13:44:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:44:01 +0200
Subject: [PATCH v2 29/35] usb: typec: ucsi: configure the port for USB4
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
Message-Id: <20261226-ucsi-glink-altmode-v2-29-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4321;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZFam8GJbkK+ouO9T21pX66i0lHPQjse80EJ4UxVtq2o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8ShIcGbpZKbs8MqCLitoma5oN9+VUmO9EN++
 Od9WdLpGXqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EoQAKCRCLPIo+Aiko
 1VcTB/4sd8xTe5fCWub37Bjtu/0nqoiVVDuSvyeRyFlrR1C/9IP7xZ1zp0wmTlxkcaCfA4KZvvE
 an1lU3d6+fj6MIpZY0k1pKF6p3yI32If/br/ljY53MgMr3II4uoRlao3FUgr1Ns99UD7H9ySGG+
 9dvck0Lsn1/HKS+0cDq8kh04TIWhwpzs1obaJYmRZNrILPaHdkUO6YqQcoNn1ggF/qiCC/37cjC
 jUZ8wAdG4II4O/qNURLQjMN40He56nuA2UeF05Eef+iDW33ZwREkLwZYHRujlVUsbug8Xa9LR6V
 II+O+MlqBwir/LCYi/wXfrFPKlgV7fjK1oR5KIy+OgYwnX/i
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The core leaves the muxes and the retimers alone for USB4 partners, the
port is configured for USB at most. A glue driver has to configure them
for USB4 itself, which makes it a second owner of the port's muxes.

UCSI doesn't report the Enter_USB Data Object the PPM sent. Build it from
the cable identity or the cable's Thunderbolt mode, defaulting to a
passive Gen2 cable, and configure the port for USB4 with it once the
cable is registered. A PPM without the cable details gives nothing to
describe the cable with, and its glue driver may still configure the
port itself, so leave the port alone for such PPMs.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 81 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 79 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index d8971d571658..1351d5a1874f 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -6,12 +6,14 @@
  * Author: Heikki Krogerus <heikki.krogerus@linux.intel.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/completion.h>
 #include <linux/property.h>
 #include <linux/device.h>
 #include <linux/module.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
+#include <linux/usb/pd.h>
 #include <linux/usb/pd_vdo.h>
 #include <linux/usb/typec_dp.h>
 #include <linux/usb/typec_tbt.h>
@@ -1408,6 +1410,76 @@ static void ucsi_unregister_partner(struct ucsi_connector *con)
 	con->partner = NULL;
 }
 
+static u32 ucsi_usb4_cable_eudo(struct ucsi_connector *con)
+{
+	const struct usb_pd_identity *id = &con->cable_identity;
+	u32 speed = EUDO_CABLE_SPEED_USB4_GEN2;
+	u32 type = EUDO_CABLE_TYPE_PASSIVE;
+	int i;
+
+	if (id->id_header) {
+		speed = VDO_TYPEC_CABLE_SPEED(id->vdo[0]);
+		if (PD_IDH_PTYPE(id->id_header) == IDH_PTYPE_ACABLE) {
+			if (VDO_ACABLE2_PHY(id->vdo[1]) == ACAB2_PHY_OPTICAL)
+				type = EUDO_CABLE_TYPE_OPTICAL;
+			else if (VDO_ACABLE2_ACTIVE_ELEMENT(id->vdo[1]) == ACAB2_RETIMER)
+				type = EUDO_CABLE_TYPE_RE_TIMER;
+			else
+				type = EUDO_CABLE_TYPE_RE_DRIVER;
+		}
+		goto out;
+	}
+
+	for (i = 0; i < UCSI_MAX_ALTMODES && con->plug_altmode[i]; i++) {
+		u32 vdo = con->plug_altmode[i]->vdo;
+
+		if (con->plug_altmode[i]->svid != USB_TYPEC_TBT_SID)
+			continue;
+
+		switch (TBT_CABLE_SPEED(vdo)) {
+		case TBT_CABLE_USB3_GEN1:
+			speed = EUDO_CABLE_SPEED_USB3_GEN1;
+			break;
+		case TBT_CABLE_10_AND_20GBPS:
+			speed = EUDO_CABLE_SPEED_USB4_GEN3;
+			break;
+		}
+
+		if (vdo & TBT_CABLE_OPTICAL)
+			type = EUDO_CABLE_TYPE_OPTICAL;
+		else if (vdo & TBT_CABLE_RETIMER)
+			type = EUDO_CABLE_TYPE_RE_TIMER;
+		else if (vdo & TBT_CABLE_ACTIVE_PASSIVE)
+			type = EUDO_CABLE_TYPE_RE_DRIVER;
+		break;
+	}
+
+out:
+	return FIELD_PREP(EUDO_CABLE_SPEED_MASK, speed) |
+	       FIELD_PREP(EUDO_CABLE_TYPE_MASK, type);
+}
+
+/*
+ * UCSI doesn't report the Enter_USB Data Object used by the PPM, describe it
+ * with the cable details known to the OPM.
+ */
+static void ucsi_enter_usb4(struct ucsi_connector *con)
+{
+	struct enter_usb_data data = {};
+	int ret;
+
+	if (!con->cable)
+		return;
+
+	data.eudo = FIELD_PREP(EUDO_USB_MODE_MASK, EUDO_USB_MODE_USB4) |
+		    ucsi_usb4_cable_eudo(con);
+
+	ret = typec_enter_usb(con->port, &data);
+	if (ret)
+		dev_err(con->ucsi->dev, "con%d: failed to enter USB4 (%d)\n",
+			con->num, ret);
+}
+
 static void ucsi_partner_change(struct ucsi_connector *con)
 {
 	enum usb_role u_role = USB_ROLE_NONE;
@@ -1438,8 +1510,10 @@ static void ucsi_partner_change(struct ucsi_connector *con)
 			typec_set_mode(con->port, TYPEC_MODE_AUDIO);
 			break;
 		default:
-			if (UCSI_CONSTAT(con, PARTNER_FLAG_USB) &&
-			    !UCSI_CONSTAT(con, PARTNER_FLAG_ALT_MODE))
+			if (ucsi_partner_usb4(con))
+				ucsi_enter_usb4(con);
+			else if (UCSI_CONSTAT(con, PARTNER_FLAG_USB) &&
+				 !UCSI_CONSTAT(con, PARTNER_FLAG_ALT_MODE))
 				typec_set_mode(con->port, TYPEC_STATE_USB);
 		}
 
@@ -1519,6 +1593,9 @@ static int ucsi_check_cable(struct ucsi_connector *con)
 		}
 	}
 
+	if (UCSI_CONSTAT(con, CONNECTED) && ucsi_partner_usb4(con))
+		ucsi_enter_usb4(con);
+
 	return 0;
 }
 

-- 
2.47.3



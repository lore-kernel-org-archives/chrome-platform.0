Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292650;
	b=CnY0mekjGvxypN1Z2sJ0l9fagOrLBVRUV/jDAtavvnssofoNKIel4yvmki04E5TeWKzQ
	 FnGtQ5WBZvNRt+dA7jsalAA9mTfbn4aXUywmHAWbCjEVk1tEmSkaYsJVxYSkLktkrmC/M
	 1jIBokSPgC1Fq23Q17RyLiq1JMkil3Y4f63NNglkCnGyBCWiw+fENhlJDTrEyeTZ2Yk0n
	 XJ1Yl205ANkTzLj2v+mo+V3dKORtZNPd8ydzzY36MeKE1AQQFlsjBkQpXtp80cYhliyUt
	 wqqnr+ixk2V8M3qeH2xKtMcsDtD6B0MfFGdadYD1vs3fXXkkG6fvdWeU5zHyjt1o3uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IaSmLW+hxogADZGsi4z1xvSFhCEwYJ8pq36ASJZM9xM=;
	b=XFWIbTJjy1QxO5ukx/j7AAQSDAcwNzheZF0Zd8BbEpSsEtLBB3ptxKAoA8Y7xxP2PzlE
	 Kb2d22IuGhnd8nnaUbBKZfMyEmgnRpelsUzYhyZihpPhnL7FG4FZxlzxqxkfoc6okQCoG
	 vQq7JqH0PqmBcNuibpIG7il+kZOVKEOvU8n32YUADw+t8YGlpZI4AU3632u/ieXqS5MVy
	 zeQ0NPwdEg2Z4Nc65YhanMfLuxlzoOJSOnipU62UT6U11aFXenC+pfm3EzT6U0xnyf+Hv
	 hlXpqVCH5Xy7YnBeemhKn6jBapWliaETSiiVVwpLYygyVaMAaQgQiwZTf9lAI8J/GKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z23m0RO1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E63606A33F;
	Sat, 26 Dec 2026 13:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z23m0RO1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292650;
	b=bIMzF4aLKouieGGOPVrEXUKvP8TkE1kuxkis/hJu1YaZtkduSJURVAsYdktL2PyOYV9j
	 RIq1UNwKiK4AxAwfWBeLPjRajbWVi9fz1c1Z8jSoPjdRmcm7htURYVDTxRBzjG7Bam1I2
	 +JxNbft5Tx7nRYlfL1ifeZ062My9kOI0EY1JYPa8bgi4tSOG4pukqobyjsMigpxBanQNH
	 Tox1V+m4gGNcKXcpgsfdPi8TO2EVFpF4DY6T+Y2a2Ta3TwZBO/ZW8yiwlv/0VoJPeWL/E
	 VMRdlUuKM+C4CeYCnFdGozKeu4BYtQre4B74NsvpAhgVJMxAoaUna834uVMRoLw8v9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IaSmLW+hxogADZGsi4z1xvSFhCEwYJ8pq36ASJZM9xM=;
	b=cr/OrtX+CLum9xtCyYscgt0/2NZSON4ZnHHgpN0WbSleaWJLR3u2Cy3PF0rcoDsa8W/B
	 D4IYcg67JOaoJNEjf/PGXm+H1PSlQiPGHBBctKo34eFd0vda09cX/kIOqFkMYdeXHDE9X
	 e403KB8KhyuL/MLbgJY+thadbn87XiI6ToipdZba8vtNsgVJes0zT/pMxB2W19/qdAtvw
	 304QrIoeRiikzCHm5CjzMYd/YDvrtfpaEgdZJdzI8a69hrjgluUzdb+ps3dEsMeTQF/jH
	 bcvv5vST54nYcn7GXy51z06ZOF3SZdcmW3Y0PpC7QyNG6okUBrdrFq3Ne/G8spnIUQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDCDB1F000E4;
	Sat, 26 Dec 2026 13:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292650;
	bh=IaSmLW+hxogADZGsi4z1xvSFhCEwYJ8pq36ASJZM9xM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z23m0RO1H/f3NGGP0OvO7f5HPLKCWVtadIuCEFXjpdVR1tUsoHZjsNzDNyvRtBvoi
	 P03yzPrhNx9BijPPlheP2JinA72k7fce/VkFEj8t2JczDUNggTUzBH13n7RzkhtXg8
	 0HlcAjZw6krxqw8t/BHyLcmQOfeIIGlBM7zgIhEp6btr+c4Wmbz3cpc6zB1ymBNYtZ
	 uU4vTuykL3tkMaHb8yfS58Q/bXrgK08VNoTzKXhVt6OB1GF3ZgSSBo/5CebUlL4WF2
	 WoR5umrCd1Rdt1F2x89/RHGKzekU5ll27u5Z1z5yemO/eu5QzK5o2h17kGNqg34rJ9
	 Ylde30/FdHdOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45E1B57CE6;
	Sat, 26 Dec 2026 13:44:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:36 +0200
Subject: [PATCH v2 04/35] usb: typec: altmodes/thunderbolt: set the mux for
 a mode that is already active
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
Message-Id: <20261226-ucsi-glink-altmode-v2-4-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3505;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=rAmqP6OhIHsss+/iMbjDJc6njsXqPndY9TTOfmWD5vk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SQT17sofAOQ5Hjq6f5Cy17RFkTIrUex+ER1
 lBbGS4O6PuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EkAAKCRCLPIo+Aiko
 1QCWB/0UDB+6I21DGVvgvrD9XqOud8onrvHQGPiEu9+6F/L9Yq6rUDrunDKsMIR3RWYQ4rMjJ74
 HKhP7Wi/Be/+n6jd1HZ0IzhbzBy+1W8UPRz74doaslOejt99wKK5ZWh3w5UbgYGTYzjnmSTQbgL
 vKpnTks+VC9+QcBth3PpOVs1GAtGC0ieNeMO4IKrh/kmM+PngDcgQqMQhsbrrMNy2aKWFtzLBwZ
 S9GffCJBHNjMOMb1uxpvLvcrICvlTBf87Vnz1TTMBqMS0Pu6x3pmuQjTMwMDDk/ETCK0/DrP51O
 wpVdF8hj2mO0ODsBCe9dsZT75MwTtq4P9LvnfHmRoFesr03h
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

When the PD controller enters alternate modes on its own, the port
driver can mark the partner mode active before typec_thunderbolt is
bound to it, for example while the module is still being loaded. The
driver then tries to enter the mode, but typec_altmode_enter() returns
early for an active mode, so no Enter Mode ACK ever arrives. The mux and
the retimer are only configured on that ACK, so the port stays in USB
mode.

Configure them from the probe path if the mode is already active.

Fixes: 100e25738659 ("usb: typec: Add driver for Thunderbolt 3 Alternate Mode")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/altmodes/thunderbolt.c | 34 ++++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/typec/altmodes/thunderbolt.c b/drivers/usb/typec/altmodes/thunderbolt.c
index 0fb21c6fac58..2926024a31f1 100644
--- a/drivers/usb/typec/altmodes/thunderbolt.c
+++ b/drivers/usb/typec/altmodes/thunderbolt.c
@@ -19,6 +19,7 @@ enum tbt_state {
 	TBT_STATE_SOP_P_ENTER,
 	TBT_STATE_SOP_PP_ENTER,
 	TBT_STATE_ENTER,
+	TBT_STATE_ENTERED,
 	TBT_STATE_EXIT,
 	TBT_STATE_SOP_PP_EXIT,
 	TBT_STATE_SOP_P_EXIT
@@ -42,6 +43,19 @@ static int tbt_enter_mode(struct tbt_altmode *tbt)
 	return typec_altmode_enter(tbt->alt, &tbt->enter_vdo);
 }
 
+static void tbt_altmode_entered(struct tbt_altmode *tbt)
+{
+	struct typec_thunderbolt_data data = {
+		.device_mode = tbt->alt->vdo,
+		.enter_vdo = tbt->enter_vdo,
+	};
+
+	if (tbt->plug[TYPEC_PLUG_SOP_P])
+		data.cable_mode = tbt->plug[TYPEC_PLUG_SOP_P]->vdo;
+
+	typec_altmode_notify(tbt->alt, TYPEC_STATE_MODAL, &data);
+}
+
 static void tbt_altmode_work(struct work_struct *work)
 {
 	struct tbt_altmode *tbt = container_of(work, struct tbt_altmode, work);
@@ -72,6 +86,10 @@ static void tbt_altmode_work(struct work_struct *work)
 			dev_dbg(&tbt->alt->dev, "failed to enter mode (%d)\n",
 				ret);
 		break;
+	case TBT_STATE_ENTERED:
+		if (tbt->alt->active)
+			tbt_altmode_entered(tbt);
+		break;
 	case TBT_STATE_EXIT:
 		typec_altmode_exit(tbt->alt);
 		break;
@@ -190,7 +208,6 @@ static int tbt_altmode_vdm(struct typec_altmode *alt,
 			   const u32 hdr, const u32 *vdo, int count)
 {
 	struct tbt_altmode *tbt = typec_altmode_get_drvdata(alt);
-	struct typec_thunderbolt_data data;
 	int cmd_type = PD_VDO_CMDT(hdr);
 	int cmd = PD_VDO_CMD(hdr);
 
@@ -206,14 +223,7 @@ static int tbt_altmode_vdm(struct typec_altmode *alt,
 		/* Port altmode is last to enter and first to exit. */
 		switch (cmd) {
 		case CMD_ENTER_MODE:
-			memset(&data, 0, sizeof(data));
-
-			data.device_mode = tbt->alt->vdo;
-			data.enter_vdo = tbt->enter_vdo;
-			if (tbt->plug[TYPEC_PLUG_SOP_P])
-				data.cable_mode = tbt->plug[TYPEC_PLUG_SOP_P]->vdo;
-
-			typec_altmode_notify(alt, TYPEC_STATE_MODAL, &data);
+			tbt_altmode_entered(tbt);
 			break;
 		case CMD_EXIT_MODE:
 			if (tbt->plug[TYPEC_PLUG_SOP_PP])
@@ -290,7 +300,11 @@ static int tbt_altmode_probe(struct typec_altmode *alt)
 
 	typec_altmode_set_ops(alt, &tbt_altmode_ops);
 
-	if (!alt->mode_selection && tbt_ready(alt)) {
+	if (alt->active) {
+		tbt_ready(alt);
+		tbt->state = TBT_STATE_ENTERED;
+		schedule_work(&tbt->work);
+	} else if (!alt->mode_selection && tbt_ready(alt)) {
 		if (tbt->plug[TYPEC_PLUG_SOP_P])
 			tbt->state = TBT_STATE_SOP_P_ENTER;
 		else if (tbt->plug[TYPEC_PLUG_SOP_PP])

-- 
2.47.3



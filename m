Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292658;
	b=FC5sYCxjjA9mKrIMjCQ1KkzNp2H5Ni+RkDxbPl0YPuta3i3GYqVA9ZyTfW2iciad2JUn
	 nYxsQOtaHuhaphy/Dl7pUBvMZMLCdMWHXR5dlBZX8cnV6boY2PwDkg2N9wWys/572DEiT
	 gPvnzkMJezjluNfW4Qj4SGyVfoBVME6KCQJ+duUX1cKBj37TxtvdznE0rRIKowBzsD2nu
	 jbnm6YTWVxKgi7tYl7QRv/Hop6lrdnhFmyRN7rOTDDWTR2eJqi1SDJ12Rc0suHPRte0Bj
	 RzUwnp+mjxEl1vy+sTFurUUYi/guHQE4/02rGRr30iSU9etqVeET0HSBjdDZ6X2s+dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292658;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UzNiw30+N0sji8AmUAe3bS9eOyUlNDzg6rDvLDZCSkQ=;
	b=2jY1U/DqWizvWRxZQVr+aGfkpE96Jn382cG70+3QaOJD9/cBQzUCOjBTEO0ovRxOZuVS
	 s322CphbStj9YvBZDUd/Ypk/YuvkG74AOgGNScdgVD9moOGPLVgpyaufbcXoh/AESkVZS
	 NKVk57IKuumpGSypcbs1AT5yj4uZ0vPvbjziRvPr3oFM51dW7upS2H1XdcAWw8Hiu2ly9
	 lgqkK+U3xoiDQXqhP3cLZPXhP8z3WTsKa1zalycy7o+3uXIX6Sv6EtfdlI9YnPLlRBf/A
	 Elahne3cSrzzhR9dl3YDGwHFfOLLiRTF5ErYCXyTLwYO64B/aFCQoJgbvyGTZ67L+NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbhMzjXw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5068360A3801;
	Sat, 26 Dec 2026 13:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbhMzjXw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292657;
	b=Kmr0IvhuQbXVwWM7JUH37pqSjlAOrP2cy73IkGWYttJHL0kq6oZPPP2z5Ror5aQWy5V2
	 kJvRgbKZIVAgZsLJHK90Mx7Rwgd5+XCUCGxuNvgUz2uPDKeKwANoDqsi+56QO0nYeAiwx
	 vkfhPxbM7SfrtRNLcYWbBwR3zddee6CJZoh5v+eXRykGF3aN3gq/QDvBvp9QhffPEpd72
	 0oKCLPNxTPq2Etx9nDsKXMvJsqGXrQSiBsQxeu96OWPOwBX2Ils+rnfdpjYj3BvPiSY4n
	 tEkiAsf1bc89ltNhpPCTRpYozp6w+GkAv3vag18GJ43i0lPEOQ8tHp36yl3KM/sKHPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292657;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UzNiw30+N0sji8AmUAe3bS9eOyUlNDzg6rDvLDZCSkQ=;
	b=g5SRR/y1NN+rHsV1kg5KmXDddSBx21DWpqONkqdopRUlA+rsXXnc5epBA0DvDi6/FEDV
	 lqmq9Z9aliKwdIofeVvUS+wCf9v5u8fDkYfcaWeVfW5dt0m2XJgN4qKd5Svf4BANChOzG
	 dS1SzLaRlucSKDj8dakch6b39qg8H6jQw+q8krVS4UySazJ/DhE7VcoFCgK+tYglw0+5C
	 bGT9uECmwJYUW4UHdTXVlwmFFOWyarnZU9rlLeJyw3FDFAIRU5lA0owC14h+rw0eLjwDa
	 6boeY54wPTNuFMNbLGc0SJMAEv5jeTn+foimyayCEqlSLl+2bGehtGX75yG+OrfVJGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA5341F000DC;
	Sat, 26 Dec 2026 13:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292657;
	bh=UzNiw30+N0sji8AmUAe3bS9eOyUlNDzg6rDvLDZCSkQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jbhMzjXwhlRsRx0+NJXj1711KOBSly8DwLMRDP+tw+bEYXYC7UWeD4jT/3MOdrp5o
	 xYjDbx4YV68fYzajiMAO8B1qcQLecsJI/E/laN0qswKXCfrPSpgZSOUuE/GrQ7D8ZW
	 KJrKm+UNaKybwNuTLPstPa8fAprmczxo/L98J8SWoL5C1EVsnN2krgXvuiTJ3MSy/R
	 FHtb+g/wpxgGHodQcdCf4LoJqk9lDOAnrHPLOfGRO6MYlxNsvHkDX27vN3RfMa9oXo
	 PYg9tPGMgAqiBmfPl8wuBPMsgYGd7K2XeZR0HBwQshEDDlMUwnIm8rfR6LZu3KvUIG
	 nntPF47raSKHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 511E257D24;
	Sat, 26 Dec 2026 13:44:14 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:55 +0200
Subject: [PATCH v2 23/35] usb: typec: ucsi: thunderbolt: follow the PPM
 entering and exiting the mode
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
Message-Id: <20261226-ucsi-glink-altmode-v2-23-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6160;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Odf2pakX+NVEpiUMG8qY8Fz3ESPZlvOzcNRogwiO0dk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SdTbJq6R7u8UBmb2ETJSOD+p15dYBlGs3Sa
 I6mQOxSt1qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EnQAKCRCLPIo+Aiko
 1TSJB/4zN7WOstMlWczkM7PES2TflR5cjLFfoXVO8PmZ3i9MN1GE4eYxl7AEesrJOYTpzyJWpbo
 X6eTCu5eR2m3PrcaklUU4tupkx4afH8iPD1s6BZnDhpOS25PQWSXIE76kT8QIYh1UiSreMe0w95
 kI2hd+Oj57HfTzk7tk2D0s/n4ySDTeM8Nmj5OQprkxARJfHbxiZneN7vhEMIwKDcUN4PAxyzAjf
 bHD+MVdm9DPVPk4y+LYq7a0R+9TrBqiV6XxkWFCxVTe7pxtnKjwa6q3Ke219V9/CLbcV5yhDBPS
 Nt+r5/atTjDVnMbhzq2a3HUyPulRsRHH9vW6yHu59qkXqQwQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

A PPM without alternate mode override enters the Thunderbolt mode on its
own, and the partner mode is usually active by the time the Thunderbolt
alternate mode driver tries to enter it. typec_altmode_enter() then
returns early, the Enter Mode ACK never arrives, and the driver doesn't
configure the mux and the retimer. When the PPM exits the mode and
enters it again while the partner stays connected, the driver isn't
told either.

Acknowledge the entry and the exit to the driver when the PPM enters or
exits the mode. The driver refuses an ACK while it is busy with its own
transition, retry until it takes it.

If the driver isn't bound yet there is nobody to acknowledge to. It checks
whether the mode is active when it gets bound.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/thunderbolt.c | 58 +++++++++++++++++++++++++++++++++++-
 drivers/usb/typec/ucsi/ucsi.c        |  7 ++++-
 drivers/usb/typec/ucsi/ucsi.h        |  4 +++
 3 files changed, 67 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/thunderbolt.c b/drivers/usb/typec/ucsi/thunderbolt.c
index 470e210c86b2..3976f651929f 100644
--- a/drivers/usb/typec/ucsi/thunderbolt.c
+++ b/drivers/usb/typec/ucsi/thunderbolt.c
@@ -26,6 +26,9 @@
  * @cam: An offset into the list of alternate modes supported by the PPM
  * @header: VDO header
  * @sop: Cable plug the VDO is for, negative for the partner
+ * @ppm_work: Work acknowledging the PPM entering or exiting the mode
+ * @ppm_cmd: The command @ppm_work acknowledges
+ * @entered: The mode entry has been acknowledged to the alternate mode driver
  */
 struct ucsi_tbt {
 	struct ucsi_connector *con;
@@ -35,6 +38,9 @@ struct ucsi_tbt {
 	int cam;
 	u32 header;
 	int sop;
+	struct delayed_work ppm_work;
+	int ppm_cmd;
+	bool entered;
 };
 
 static void ucsi_thunderbolt_work(struct work_struct *work)
@@ -120,6 +126,7 @@ static int ucsi_thunderbolt_enter(struct typec_altmode *alt, u32 *vdo)
 		}
 
 		ret = ucsi_thunderbolt_ack(tbt, CMD_ENTER_MODE);
+		tbt->entered = !ret;
 		ucsi_altmode_update_active(con);
 		goto err_unlock;
 	}
@@ -195,6 +202,51 @@ static int ucsi_thunderbolt_vdm(struct typec_altmode *alt,
 	return 0;
 }
 
+static void ucsi_thunderbolt_ppm_work(struct work_struct *work)
+{
+	struct ucsi_tbt *tbt = container_of(work, struct ucsi_tbt, ppm_work.work);
+	int svdm_version;
+	u32 header;
+	int ret;
+
+	svdm_version = typec_altmode_get_svdm_version(tbt->alt);
+	if (svdm_version < 0)
+		return;
+
+	header = VDO(USB_TYPEC_TBT_SID, 1, svdm_version, tbt->ppm_cmd);
+	header |= VDO_OPOS(TYPEC_TBT_MODE);
+	header |= VDO_CMDT(CMDT_RSP_ACK);
+
+	ret = typec_altmode_vdm(tbt->alt, header, NULL, 0);
+	/* The driver is in the middle of its own mode transition */
+	if (ret == -EBUSY)
+		schedule_delayed_work(&tbt->ppm_work, msecs_to_jiffies(10));
+	/* Without a driver there is nobody to tell, it checks the mode once bound */
+	else if (ret && ret != -EOPNOTSUPP)
+		dev_err(&tbt->alt->dev, "VDM 0x%x failed\n", header);
+}
+
+/*
+ * The driver never enters a mode entered by the PPM, acknowledge the entry and
+ * the exit to it instead. Called with the connector lock held.
+ */
+void ucsi_thunderbolt_ppm_update(struct typec_altmode *alt, bool active)
+{
+	struct ucsi_tbt *tbt = typec_altmode_get_drvdata(alt);
+
+	if (!tbt || tbt->override || tbt->entered == active)
+		return;
+
+	tbt->entered = active;
+
+	/* The driver hasn't seen the opposite transition yet */
+	if (cancel_delayed_work(&tbt->ppm_work))
+		return;
+
+	tbt->ppm_cmd = active ? CMD_ENTER_MODE : CMD_EXIT_MODE;
+	schedule_delayed_work(&tbt->ppm_work, 0);
+}
+
 static const struct typec_altmode_ops ucsi_thunderbolt_ops = {
 	.enter = ucsi_thunderbolt_enter,
 	.exit = ucsi_thunderbolt_exit,
@@ -260,6 +312,7 @@ struct typec_altmode *ucsi_register_thunderbolt(struct ucsi_connector *con,
 	tbt->con = con;
 	tbt->alt = alt;
 	INIT_WORK(&tbt->work, ucsi_thunderbolt_work);
+	INIT_DELAYED_WORK(&tbt->ppm_work, ucsi_thunderbolt_ppm_work);
 	typec_altmode_set_drvdata(alt, tbt);
 	typec_altmode_set_ops(alt, &ucsi_thunderbolt_ops);
 	alt->cable_ops = &ucsi_thunderbolt_cable_ops;
@@ -273,7 +326,10 @@ void ucsi_thunderbolt_remove_partner(struct typec_altmode *alt)
 
 	if (alt) {
 		tbt = typec_altmode_get_drvdata(alt);
-		if (tbt)
+		if (tbt) {
 			cancel_work_sync(&tbt->work);
+			cancel_delayed_work_sync(&tbt->ppm_work);
+			tbt->entered = false;
+		}
 	}
 }
diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 801611296a65..a2e13d7a375b 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -364,8 +364,13 @@ static void ucsi_altmode_ppm_update(struct typec_altmode *alt)
 {
 	struct typec_altmode *port = (void *)typec_altmode_get_partner(alt);
 
-	if (port && ucsi_altmode_is_displayport(alt))
+	if (!port)
+		return;
+
+	if (ucsi_altmode_is_displayport(alt))
 		ucsi_displayport_ppm_update(port, alt->active);
+	else if (alt->svid == USB_TYPEC_TBT_SID)
+		ucsi_thunderbolt_ppm_update(port, alt->active);
 }
 
 void ucsi_altmode_update_active(struct ucsi_connector *con)
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index cceb7397ad14..ca89d67d26b1 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -660,6 +660,7 @@ ucsi_register_thunderbolt(struct ucsi_connector *con,
 			  struct typec_altmode_desc *desc);
 
 void ucsi_thunderbolt_remove_partner(struct typec_altmode *adev);
+void ucsi_thunderbolt_ppm_update(struct typec_altmode *alt, bool active);
 #else
 static inline struct typec_altmode *
 ucsi_register_thunderbolt(struct ucsi_connector *con,
@@ -671,6 +672,9 @@ ucsi_register_thunderbolt(struct ucsi_connector *con,
 
 static inline void
 ucsi_thunderbolt_remove_partner(struct typec_altmode *adev) { }
+
+static inline void
+ucsi_thunderbolt_ppm_update(struct typec_altmode *alt, bool active) { }
 #endif /* CONFIG_TYPEC_TBT_ALTMODE */
 
 #ifdef CONFIG_DEBUG_FS

-- 
2.47.3



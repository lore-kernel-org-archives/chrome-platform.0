Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292657;
	b=icQ6lAl9IoCUzjGKe874gMOA4f7ipCnSbZfQy4Q34VqwN1hxN57XqlkS9szWiwavqMUe
	 F945tX3nXuEEpFp8XBIYhaV7CgkSusTEj76dOhHOpH5kE91e9ceU8vqEJP74cG/X1oyC6
	 stxXjf5QVFeHLPybqXebcFMRIOBAaW+jmMbfV3IqYFOf/pdBafXj9mXbBIKZuJH8soV7i
	 6YiYEkoS5JBxTGZNzE2OXzD3IrYEi3HOKppSnV+JlPFUqWTe0dhK1qno6BYqcY3oncdQt
	 vnb6Hrszpagi96avmh6QAe1pR/uHXBqnBM9f3HMsyLrZiFMEcEGb+3sPJdpOaxWDsgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292657;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8cMIInSy5rJt3I9L70O/Ci61jkwiYcGHw7Rhu/BD0bM=;
	b=imk3EBpBF1dTNx5fqaJBNz7KLLokV54+oXJJ5l5g468IoO1SQZrD5dXVw3sXoL16TSX9
	 i/1HpvYSk8RPI7ePXHhoZ/LSzY+xTMj78JrD0Iw42t8ATIZIvjxlBbBG8dl6Tp3EDX18e
	 aPMfR16bQ+WrYONXLY0f5akURoesqVXxXT/l0WULXhyEdKTrUd4UDJKXKKo41WycpfuG5
	 m2j2fay+2os/QpUvspRwbgbhYm/m0R4HO1+QAy2ckp97hCux1KQRjNtt+hwK1Tfl2HLj/
	 Zu356caAyPBJP9W0nYlCxTKarYfIML4yGygqIlyEGeaCBsJ/Jsocjl0y/yTE+m6YNiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMLt89IH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EB460A3811;
	Sat, 26 Dec 2026 13:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMLt89IH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292657;
	b=LrmjtTHFE9oRhppiuQ1bPQZVRsURvV3wffTEfvU3DaIQpCRXx53ljmrAOwvvWK3WrMrC
	 G2b/1xARByvnqgrcKCek19x+OoWKN32///DQTDmsAi8Yd7haAin4O5dBedHcQuznuPWBD
	 wQ8hgj++rbmU0AlCFFX9ycnsellFg1bzq0RkAhZl+pJXk/KZC3sJsUdKL3uKTzR7eCsM/
	 CMQn++cuhDV8VuN9LElX5Th8AM2otMXz6UTHYmcOIkkBxyXo9WskVNXiAMchINwtd4RAk
	 +Tl8ldIzO1y7IXWi67QIiArvMExNS5no9RzVMKTAbtyeaH/qK6YW78EyQbnZ0AFFCFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292657;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8cMIInSy5rJt3I9L70O/Ci61jkwiYcGHw7Rhu/BD0bM=;
	b=mKjt0uxGezZ6AR+AFpHf8ZZ/2//ck9Gl2AqHhDOQKzVx14jMdDou7dteKvae/yhdfSJX
	 ioudspRCElxT4lu+HfAaFN/jBIPVY+r08S+xuEFXMREcp6MeukFJVVun60a/6CFb0POoX
	 9+oWo4zCCocj/HNJWjY0047Dzx80Vg0H167grbKh7IpAerd/tzB0rakgTRmb62nh7ujOw
	 tMvkpOizWUwXGhegsBs9y/eIWcsesfobIIG7Yj1zwRwNOsQq+1JEdBTcIg53GL7IhtjQs
	 h6DrwOZZaXGVn/qbg7KFxNksZYblhU+MYjki3UTWQvrh8mMCCVXKMPAC6fj8dE3s8Fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 438301F00AE8;
	Sat, 26 Dec 2026 13:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292657;
	bh=8cMIInSy5rJt3I9L70O/Ci61jkwiYcGHw7Rhu/BD0bM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kMLt89IH+sIueZEvCoho1BkjrVAItSvrVSDIjXcN+2VPc4mbyTGbkgvtHAHjSgSUm
	 jjND1PDPMVALXweONSgL2ItKBWeWrswsIUAh0MA5Ay+LvrE7inpH/X59ru2u28or9C
	 LmTNGKP796hQIjcwqDiaHymaowIkWpL2bXYUn9I33joIqUavrPw37QSa/mrYVhHZNr
	 KMRsLjCXBM1QPRRmxJJxnNSaEogju8p3Vdzz+eDyWneyiJ7FIlGXzsszVRK+HGjWev
	 jPTj7zsXUh8TaO2h9BszCDw6yZvchQ+GSZ0e765rToRCxTAKugJongD1Dvn5MhWHBQ
	 W+BxNg0uudt5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF6E857D1D;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:53 +0200
Subject: [PATCH v2 21/35] usb: typec: ucsi: thunderbolt: acknowledge the
 cable plug modes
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
Message-Id: <20261226-ucsi-glink-altmode-v2-21-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4344;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qGwQv8NPZDpEzQ5sayvDkrpgW291uGvpOgUFl6XDK9c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8ScPEZ5nTnzxlbRAlwo41rF0QOcHCZn12MIx
 FLMoO0qUzeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EnAAKCRCLPIo+Aiko
 1dudB/4nAHjMa1vSqpYtfLUsbpuFEb7zz4H8/CHvVkA+K+VbVm2vIfh5mUyKcZqhhkcaa7gFBFh
 cP6iRChKyCNG6aM8jJXfA8hGsjxF244k2IGq7K+bcw0zsH28UeSxMVRMcqOhBJQw4lGp/76bWh+
 626sbLVAli4BoBDge0HNPVCptSqqs10EoBcAIVIKerOMp8b0rTvnaz9bsRSwr0BBcB/3C7UrJnU
 pLccfFtUIdXjbnR9Cd9WthHUNMfOUsf2s7hQTlTmEeWNX0ynl5KvIa1kq6qy0aRb5RSPWW8Q0mw
 BcaWNUCbcYaDIh3V8Tiyq/5vbZUBcZhqjmx8HFPgxTp1HVP3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The Thunderbolt alternate mode driver enters the cable plug modes before
the partner mode. With UCSI this fails with -EOPNOTSUPP, so the driver
drops the cable plugs and doesn't pass the cable mode VDO, which tells
an active cable apart from a passive one, to the mux and the retimer.

The PPM handles the cable plugs together with the port, so acknowledge
Enter Mode and Exit Mode for them.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/thunderbolt.c | 56 ++++++++++++++++++++++++++++++++++--
 1 file changed, 54 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/thunderbolt.c b/drivers/usb/typec/ucsi/thunderbolt.c
index a419a9a4b640..212ed421dc13 100644
--- a/drivers/usb/typec/ucsi/thunderbolt.c
+++ b/drivers/usb/typec/ucsi/thunderbolt.c
@@ -24,6 +24,7 @@
  * @work: Work structure
  * @cam: An offset into the list of alternate modes supported by the PPM
  * @header: VDO header
+ * @sop: Cable plug the VDO is for, negative for the partner
  */
 struct ucsi_tbt {
 	struct ucsi_connector *con;
@@ -31,19 +32,25 @@ struct ucsi_tbt {
 	struct work_struct work;
 	int cam;
 	u32 header;
+	int sop;
 };
 
 static void ucsi_thunderbolt_work(struct work_struct *work)
 {
 	struct ucsi_tbt *tbt = container_of(work, struct ucsi_tbt, work);
+	int ret;
 
-	if (typec_altmode_vdm(tbt->alt, tbt->header, NULL, 0))
+	if (tbt->sop >= 0)
+		ret = typec_cable_altmode_vdm(tbt->alt, tbt->sop, tbt->header, NULL, 0);
+	else
+		ret = typec_altmode_vdm(tbt->alt, tbt->header, NULL, 0);
+	if (ret)
 		dev_err(&tbt->alt->dev, "VDM 0x%x failed\n", tbt->header);
 
 	tbt->header = 0;
 }
 
-static int ucsi_thunderbolt_ack(struct ucsi_tbt *tbt, int cmd)
+static int ucsi_thunderbolt_ack_sop(struct ucsi_tbt *tbt, int sop, int cmd)
 {
 	int svdm_version;
 
@@ -54,12 +61,18 @@ static int ucsi_thunderbolt_ack(struct ucsi_tbt *tbt, int cmd)
 	tbt->header = VDO(USB_TYPEC_TBT_SID, 1, svdm_version, cmd);
 	tbt->header |= VDO_OPOS(TYPEC_TBT_MODE);
 	tbt->header |= VDO_CMDT(CMDT_RSP_ACK);
+	tbt->sop = sop;
 
 	schedule_work(&tbt->work);
 
 	return 0;
 }
 
+static int ucsi_thunderbolt_ack(struct ucsi_tbt *tbt, int cmd)
+{
+	return ucsi_thunderbolt_ack_sop(tbt, -1, cmd);
+}
+
 static int ucsi_thunderbolt_set_altmode(struct ucsi_tbt *tbt,
 					bool enter, u32 vdo)
 {
@@ -159,6 +172,7 @@ static int ucsi_thunderbolt_vdm(struct typec_altmode *alt,
 		tbt->header = VDO(USB_TYPEC_TBT_SID, 1, svdm_version, cmd);
 		tbt->header |= VDO_OPOS(TYPEC_TBT_MODE);
 		tbt->header |= VDO_CMDT(CMDT_RSP_ACK);
+		tbt->sop = -1;
 
 		schedule_work(&tbt->work);
 		break;
@@ -177,6 +191,43 @@ static const struct typec_altmode_ops ucsi_thunderbolt_ops = {
 	.vdm = ucsi_thunderbolt_vdm,
 };
 
+/*
+ * The PPM enters and exits the cable plug modes together with the port, the
+ * alternate mode driver only needs to see them acknowledged.
+ */
+static int ucsi_thunderbolt_cable_ack(struct typec_altmode *alt,
+				      enum typec_plug_index sop, int cmd)
+{
+	struct ucsi_tbt *tbt = typec_altmode_get_drvdata(alt);
+	int ret;
+
+	if (!ucsi_con_mutex_lock(tbt->con))
+		return -ENOTCONN;
+
+	ret = ucsi_thunderbolt_ack_sop(tbt, sop, cmd);
+
+	ucsi_con_mutex_unlock(tbt->con);
+
+	return ret;
+}
+
+static int ucsi_thunderbolt_cable_enter(struct typec_altmode *alt,
+					enum typec_plug_index sop, u32 *vdo)
+{
+	return ucsi_thunderbolt_cable_ack(alt, sop, CMD_ENTER_MODE);
+}
+
+static int ucsi_thunderbolt_cable_exit(struct typec_altmode *alt,
+				       enum typec_plug_index sop)
+{
+	return ucsi_thunderbolt_cable_ack(alt, sop, CMD_EXIT_MODE);
+}
+
+static const struct typec_cable_ops ucsi_thunderbolt_cable_ops = {
+	.enter = ucsi_thunderbolt_cable_enter,
+	.exit = ucsi_thunderbolt_cable_exit,
+};
+
 struct typec_altmode *ucsi_register_thunderbolt(struct ucsi_connector *con,
 						bool override, int offset,
 						struct typec_altmode_desc *desc)
@@ -200,6 +251,7 @@ struct typec_altmode *ucsi_register_thunderbolt(struct ucsi_connector *con,
 	INIT_WORK(&tbt->work, ucsi_thunderbolt_work);
 	typec_altmode_set_drvdata(alt, tbt);
 	typec_altmode_set_ops(alt, &ucsi_thunderbolt_ops);
+	alt->cable_ops = &ucsi_thunderbolt_cable_ops;
 
 	return alt;
 }

-- 
2.47.3



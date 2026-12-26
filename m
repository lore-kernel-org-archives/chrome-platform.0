Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292659;
	b=scWnlOammFrXg1b2nx6rOwhgSd9zPyMVAtDT7u1x36MbDVbosZuSYDSN2PRnEfwnZ/UA
	 URTs4ZvSnya3O9Na/oTFdo15Ejio9n8tOeI1FR+Izap0U/mMdSnipOj8D7H34Q9qlErA0
	 /Fgs6KDLHWNPT+75OslcDjdIELdjFrnhRC0JvPGTR/zTKBWv/cCS3Mr6Q4oQeHDe9m9+V
	 Aw2yhLLosxxno9kBPewxYUTC/FFMmqEnXO7tOCLoIHg1M5zGfGKJOPrtEmpAj2onvUZW0
	 WBc8m9DCsMAYsj2mKEBOOm0cPdV2zF/5E8pnJQYvRUI1doXORaRIN9zGrtLqB9DYnJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292659;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xR3IRZw3dJj+8UoYrUOyLWYr1dWLpL2QcLXe0wzu3ag=;
	b=bTtJUUKnpsirmAHhgjCBupCuohXQkR8LEBTb64gby52TZIOi+jjC/kzKcX/Zfsg0JoyA
	 FouMrPD9DhR0KkEqGRfF4EIsE6g4Ltl13A0jMIFMRxJFqIWdDzrMHerzl/Qra3f6qodkq
	 onGZfmTfzq6h9mCdlUFabi8uhufRdvkLp2einplCtud+tV5J7NCz7TrO636oElVNU1H49
	 OnnHDJwu/dx4FZqI8Yq+cEIVmY5cfkIygXzEBC3+1O/hu6g4lUxPKuzc7vSynearFzXvm
	 WnK5H+qfahBfF9PFWPoAhsPAjgDeNq7lb6FIyMrioGpyOEu4ZC+kineDCD0jydRe+iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyjH6s7B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C85606A320;
	Sat, 26 Dec 2026 13:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyjH6s7B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292658;
	b=mg0s9aQU+WFGVt+7AiPpCjwGQ3EGp5XsHc0iSWDdhmZRPguF7eqd/GLF3WHHGTalbfmo
	 LwzHR0EfOkh6aTVBKZ/GvacfVkSUCVPR6Rcn50KwbVp3hXHc+KZq227hlbAEM2O6pZhhw
	 l79PXwACp9+Zcx8DVbYuA/4ZLfpRFLg5ahQigGc0CpW3DRCJl4gnrxoII1m5JnNEUheBW
	 qL0dXCDl7lGmGMKOWuocsIcwMJWI/ql4yP+Nt15ZRBEcKZAcI8YOiLlPJCv3lzjtCt21/
	 3WPmUIzAJ41Ezxs5A8GhkiaW8IvoeBVhri1dMAuOggh2rcSzAHnj7iwrcQc0YkiijXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292658;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xR3IRZw3dJj+8UoYrUOyLWYr1dWLpL2QcLXe0wzu3ag=;
	b=vHkUN8l/MZPU5xx780fzfMb/S0ZgRQadO/x1gtw7eyxja6LkY+z8A1pWAmxY34QqhD2P
	 MNbEXeafKMBS0KBfDo3Y8sGDrE3Vr9mBRat1ZQZt3P9jxnO5OJaHFpyYc4NkGxucYW6Hq
	 SYlQsOaB2ZBV/SmKfdEH74WOXYTIux81gz2OLithaYKoDw8KXdQAJAv8RWCxEz8gG5ZNf
	 rlwDFwW6gM+sH15Dwryzs8aus9I50OyG0jGzwujIYqEl9QoOzS0xpqNADmP3UlVwxpaC0
	 IDJBFA8jqp/mceSVwoFjOC5PbFvWVsmlTaW/ffZRNn9YSSc2FosdoxAxsiU8ISH54YA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 113EC1F000DD;
	Sat, 26 Dec 2026 13:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292658;
	bh=xR3IRZw3dJj+8UoYrUOyLWYr1dWLpL2QcLXe0wzu3ag=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nyjH6s7BKeG6iFv4aJHgSeezkmcIb+KgCzT0L45S7PcMRlMjqHok4NXo2jpGG2DzL
	 bKxxwinOHyFQwKnvJaUa/UP72xBpGu6fJ7Bw1Rg46zYoN5Wu3HhXtn3zqDxnh3Bhhh
	 leooG+imgWq8yhe7cdxdWR+B12a8NnOjnQy3u9GVEjXzZlMTSsJAcIuIWBXT4p0cZK
	 ArT0bEFXBaRcnGD/xxB6z3t3xi73uir20afMZ+kAqcGDvzPODOPRYnyzwLj9FG8nXO
	 c3K/GgnoQkrs1Q3CChDrIperbZ6mf9w0OEogkBJIwgEr2/SItl+03j/L4eu9hll0Ay
	 2spePHk418xaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 91DB857D28;
	Sat, 26 Dec 2026 13:44:14 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:56 +0200
Subject: [PATCH v2 24/35] usb: typec: add typec_enter_usb()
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
Message-Id: <20261226-ucsi-glink-altmode-v2-24-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4156;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qVgqRByvv2vmxpag0+BGUazW8dAtw/MJT20W1D7ul+U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SellnUaIEMF8lsRhc+fFMjJk5vjaicF6e4J
 KSODxyWpu+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EngAKCRCLPIo+Aiko
 1c5tB/wPuiXGNVsBMo8IZdYDgWcJSC1hxsEdSMmfKTFElL6PvGme4+AnWwePl/D1JG2bPj/GMOm
 XDy4PQ8B7RtlereLJH/IiH1qix687HMa61MqWoBu3/K7/k7oV9+stYohYbbAVm8pMxhiOtVCifx
 0FsAjq9L3MPDZwMVjWhpTECBOFKm2qR6hEnnDxOvLd/F6tkG8omFfj30pu6MXxhhDJ6D4XjRdh+
 QqfJ4wrvIUxYP7yaChy5KjZfWbO00otHPPQVp/sdELF02/uwpwe2aM0Xhn0OeWKR57WAl1clAzw
 Rp5BNKAhLTl6W7fFUrTyVWpIhOA08R0KleQz3YZRVg5g5UNX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

typec_set_mode() can configure the muxes and the retimers of a port only
for the states without any data. After the Enter_USB Message the muxes
and the retimers need the Enter_USB Data Object, so every port driver
supporting USB4 looks up and drives its own mux and retimer handles.

Add typec_enter_usb(), configuring the port for the USB Mode entered
with the Enter_USB Message and passing the message details to the muxes
and the retimers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/class.c | 57 +++++++++++++++++++++++++++++++++++++++--------
 include/linux/usb/typec.h |  1 +
 2 files changed, 49 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
index ee7eca8a1a5a..4a4d6f6d019a 100644
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -6,11 +6,13 @@
  * Author: Heikki Krogerus <heikki.krogerus@linux.intel.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/slab.h>
 #include <linux/string_choices.h>
+#include <linux/usb/pd.h>
 #include <linux/usb/pd_vdo.h>
 #include <linux/usb/typec_mux.h>
 #include <linux/usb/typec_retimer.h>
@@ -2494,22 +2496,16 @@ enum typec_orientation typec_get_orientation(struct typec_port *port)
 }
 EXPORT_SYMBOL_GPL(typec_get_orientation);
 
-/**
- * typec_set_mode - Set mode of operation for USB Type-C connector
- * @port: USB Type-C connector
- * @mode: Accessory Mode, USB Operation or Safe State
- *
- * Configure @port for Accessory Mode @mode. This function will configure the
- * muxes and retimers needed for @mode.
- */
-int typec_set_mode(struct typec_port *port, int mode)
+static int typec_set_mode_data(struct typec_port *port, int mode, void *data)
 {
 	struct typec_retimer_state retimer_state = { };
 	struct typec_mux_state state = { };
 	int ret;
 
 	retimer_state.mode = mode;
+	retimer_state.data = data;
 	state.mode = mode;
+	state.data = data;
 
 	ret = typec_retimer_set(port->retimer, &retimer_state);
 	if (ret)
@@ -2517,8 +2513,51 @@ int typec_set_mode(struct typec_port *port, int mode)
 
 	return typec_mux_set(port->mux, &state);
 }
+
+/**
+ * typec_set_mode - Set mode of operation for USB Type-C connector
+ * @port: USB Type-C connector
+ * @mode: Accessory Mode, USB Operation or Safe State
+ *
+ * Configure @port for Accessory Mode @mode. This function will configure the
+ * muxes and retimers needed for @mode.
+ */
+int typec_set_mode(struct typec_port *port, int mode)
+{
+	return typec_set_mode_data(port, mode, NULL);
+}
 EXPORT_SYMBOL_GPL(typec_set_mode);
 
+/**
+ * typec_enter_usb - Configure USB Type-C connector for an entered USB Mode
+ * @port: USB Type-C connector
+ * @data: Enter_USB Message details
+ *
+ * Configure the muxes and retimers of @port for the USB Mode that was entered
+ * with the Enter_USB Message described by @data.
+ */
+int typec_enter_usb(struct typec_port *port, const struct enter_usb_data *data)
+{
+	int mode;
+
+	switch (FIELD_GET(EUDO_USB_MODE_MASK, data->eudo)) {
+	case EUDO_USB_MODE_USB2:
+		mode = TYPEC_MODE_USB2;
+		break;
+	case EUDO_USB_MODE_USB3:
+		mode = TYPEC_MODE_USB3;
+		break;
+	case EUDO_USB_MODE_USB4:
+		mode = TYPEC_MODE_USB4;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return typec_set_mode_data(port, mode, (void *)data);
+}
+EXPORT_SYMBOL_GPL(typec_enter_usb);
+
 /* --------------------------------------- */
 
 /**
diff --git a/include/linux/usb/typec.h b/include/linux/usb/typec.h
index 10a783b738ef..b1ada82b4380 100644
--- a/include/linux/usb/typec.h
+++ b/include/linux/usb/typec.h
@@ -353,6 +353,7 @@ int typec_set_orientation(struct typec_port *port,
 			  enum typec_orientation orientation);
 enum typec_orientation typec_get_orientation(struct typec_port *port);
 int typec_set_mode(struct typec_port *port, int mode);
+int typec_enter_usb(struct typec_port *port, const struct enter_usb_data *data);
 
 void *typec_get_drvdata(struct typec_port *port);
 

-- 
2.47.3



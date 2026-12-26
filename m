Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292661;
	b=SphioOwTNrneqCkoc+bkK87sOoGcELKl4MupVEBdTQiuZXndlw1wASw58ZXfCRZ93THo
	 zjS10Ip/8HKhzfCT/qdd1dg5WQza/dRM0W+vTeuA8130sgf9Q0d42OuHYl8XAkNCHVooe
	 Zjf91/oaB52EB/KmGvXlZIN2GLgQdBX5UUyCau1cKiy4kItb3bcCT+ccn8VxzA/m+BQUK
	 xvO2JHqnZUcbsUZwAVZWLBU4CquM3Gij42E3MiwwmFOzxQ44k+K7z2AGYsC+NU+8Rpc6z
	 fIRtNSbH15XgDkdxUGyvmFf3aau8rUGBAPD6drwdyvkmiLd46QoKaIdV9mcmjnOoDwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292661;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0l/jIHVRpdNP2inJiOHkrwqgCTBH1DceekZyUgmf9d0=;
	b=5XGSLKcrMA3ecrxiRbDBHC5RMgsiOFBtjOtruOUhIXuI/+1rUBOTqixzg3iA3BfH/V29
	 w7uEFdKDfIbCGd4gMG4lA9hAX15ukq4ySFhqL6VTKRPsZjfBF46GxjsQyiwbK+IvYkciB
	 cGFu/itAQRntYpvRQ/lEy41QFmZy99mwbMkCsxS9hoLg+ocNyi8vLamuY30SXbgbNQXf9
	 oyAOp7WcmSbWXs0239nUGmkSDO4eqax2u0Q6s9haIaFIuRmNry/rA/TPlBKRt654wsAL1
	 g1EuYqowQ5FYc0u32tREQkKY/LQkpdWRtbe/RZ/+Rjvr2nUC8focgOeq5A8Hs6h84JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mS+jK5BE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE65606B45C;
	Sat, 26 Dec 2026 13:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mS+jK5BE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292661;
	b=v0P5TmyD6aroph7V7YFBZ6atOcp6rYe8kXtsDHokLv8O4zcnAZfSLcexPkxhiUiqzbE/
	 iUUoNNH3qJOPYvdA+q/mA7zgh+9TtFMGDu5ql8MEV5z0k1IfFvjFYO2fJxaMVt8MFsupc
	 yVruSpQVfQQGg+6LdUExEAETKhCZNk82rDPky7u1SrTQftSbQ4Qzp6SvF/vCOTdLCM8QM
	 rJOxFVWKf5Hk5jg0fvCPXSgk/KI4IgoFF/4lk3NooJaP0l+2wZ82z9r9nf5XnXLUqGUUr
	 CP/UMRvQOMBhU2rwv4iPmp7RpyJ0Q/+RJfEKb5hfkfagUqRt/BoCsHPvWIDvLHCOxQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292661;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0l/jIHVRpdNP2inJiOHkrwqgCTBH1DceekZyUgmf9d0=;
	b=iqn4W6JyciVSqPcKDqpQTsaCVHLfxrn12z5f5OZg2VaYj4kUnctk3TdZXhiMNRrGzIz0
	 aN5sDvtQRBuAFWXAkFM3cs991/0lZrHDjClqhH9CQcxvo9rgqfB1aPtBZgh9VIZjnv2cJ
	 9Ca88UGcChDAUhjFZEpnYlzAhuRK9i6KI2JI/EQBpPM/AykVVo6AP5PGQlX50s9b7weNv
	 v4s+b+mXkT5V0S0fGCEqkSUQcXzAkil52IkQsEm6XjFd5Fy8anpNQ3Yddh1yG4ayV79EZ
	 v4LkSlYinJRVZD4p5satO1nak9cVfFN3qGfORtjGmCwv6tjyqiy5veg+9/znBK5s0Ww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 404A41F000E4;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292661;
	bh=0l/jIHVRpdNP2inJiOHkrwqgCTBH1DceekZyUgmf9d0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mS+jK5BETapA8Z3vNW4sFD1H+IrKPFFe96eI4IpMnlgriD7lZiEMQ2orNouxDrJEz
	 Eqr7FxyE7WFbBBaOrC/eBx3EDua/UZuL9GUGQgsKt9H9cGfw+1yAo9ESJMxnsN3liC
	 Nw2aLt0XScsxvJga00cqszO5AJwjsTMl/XC4CYxSaOcogjovPHSEKnSgNN9xGeCUqX
	 kY+bXygOcTUMNoAINBo4aS6XxGKaPYbntX+UZlp78abhGYC7mtiDunnC/mMLxlWExD
	 RUGkaRnbGUQ+eJLgEL79EO3cyn8T6z/UfCkvPlSJU9pTupvX8xwJ+HnN1tRnr7wHta
	 zgmfY6muGb3ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7C3C57D11;
	Sat, 26 Dec 2026 13:44:12 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:49 +0200
Subject: [PATCH v2 17/35] usb: typec: ucsi: displayport: follow the PPM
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
Message-Id: <20261226-ucsi-glink-altmode-v2-17-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5034;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uHEn5AjmIejf1ydUh4gB8vq4ZkkOfE0WHgYbRIJ9Xcg=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7b+kZkGe7t1e5V262deWBkd/aYqO2tCqYnblSK50s5jl
 43FU3o6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjARx372/wHlmUESb6y8pzX9
 ZvJsfPhqQ2zm0/SyBIkmgYvGy5uufrDlNRbrWX3f+JLw53P7Vm6xylJ61nVTYreRWkrDlVd26c1
 y7HNu7Zm04NXUmeznqxa37ml4v/yW289Gu9h3H5dWWd69s/VOcy4/l1veiqc8fWfzmHYXzrELDF
 62ZNWckNP5bcZzeRncYyZUrs/g+S+mf3bFHJvIW1UdnmZ5h51vL+yatPRwnEDI9JD6bS/idB4sP
 JtoxWe6RdvIifm5Es+GSQmlttqmDVIfj3zruvbljWCSKrvmQVmWBsZ2l7Sj5t6nd/1pXpHH/JVP
 iV/n7Okr7KfVPesTwkqj/8zJE9nJpHG47GK2qdAni4sVAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

A PPM without alternate mode override enters and exits the DisplayPort
mode on its own. The core marks the partner mode active or inactive on
the CAM change, but the DisplayPort alternate mode driver is not told:
after an exit it keeps the configuration and the HPD state, and when
the PPM enters the mode again nothing lets the driver configure it,
unless the Attention arrives after the CAM change.

Tell the port alternate mode when the PPM enters or exits the partner
mode. Acknowledge the exit to the driver, and pass the last reported
status once the PPM has entered the mode, so that the driver configures
it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/displayport.c | 42 ++++++++++++++++++++++++++++++++++++
 drivers/usb/typec/ucsi/ucsi.c        | 27 ++++++++++++++++++++---
 drivers/usb/typec/ucsi/ucsi.h        |  4 ++++
 3 files changed, 70 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/ucsi/displayport.c b/drivers/usb/typec/ucsi/displayport.c
index 330373bd3cc7..79f4408fedd1 100644
--- a/drivers/usb/typec/ucsi/displayport.c
+++ b/drivers/usb/typec/ucsi/displayport.c
@@ -445,6 +445,48 @@ void ucsi_displayport_remove_partner(struct typec_altmode *alt)
 			FIELD_PREP(GENMASK(23, 16), dp->pin_assignments);
 }
 
+/* Called with the connector lock held */
+void ucsi_displayport_ppm_update(struct typec_altmode *alt, bool active)
+{
+	struct ucsi_dp *dp;
+	int svdm_version;
+
+	dp = typec_altmode_get_drvdata(alt);
+	if (!dp || dp->override)
+		return;
+
+	if (active) {
+		if (!dp->initialized && dp->status_valid && !dp->attention_pending) {
+			dp->attention_pending = true;
+			schedule_work(&dp->work);
+		}
+		return;
+	}
+
+	if (!dp->initialized)
+		return;
+
+	svdm_version = typec_altmode_get_svdm_version(alt);
+	if (svdm_version < 0)
+		return;
+
+	dp->data.conf = 0;
+	dp->data.status = 0;
+	dp->initialized = false;
+	dp->status_valid = false;
+	dp->enter_deferred = false;
+	dp->attention_pending = false;
+	dp->attention_sent = false;
+
+	dp->header = VDO(USB_TYPEC_DP_SID, 1, svdm_version, CMD_EXIT_MODE);
+	dp->header |= VDO_OPOS(USB_TYPEC_DP_MODE);
+	dp->header |= VDO_CMDT(CMDT_RSP_ACK);
+	dp->vdo_data = NULL;
+	dp->vdo_size = 1;
+
+	schedule_work(&dp->work);
+}
+
 /* Called with the connector lock held */
 void ucsi_displayport_attention(struct typec_altmode *alt, u32 status)
 {
diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index f1b1ca5fd448..565dc3886ac2 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -352,6 +352,22 @@ static int ucsi_partner_task(struct ucsi_connector *con,
 
 /* -------------------------------------------------------------------------- */
 
+static bool ucsi_altmode_is_displayport(const struct typec_altmode *alt)
+{
+	return alt->svid == USB_TYPEC_DP_SID ||
+	       (alt->svid == USB_TYPEC_NVIDIA_VLINK_SID &&
+		alt->vdo != USB_TYPEC_NVIDIA_VLINK_DBG_VDO);
+}
+
+/* The PPM has entered or exited a partner alternate mode */
+static void ucsi_altmode_ppm_update(struct typec_altmode *alt)
+{
+	struct typec_altmode *port = (void *)typec_altmode_get_partner(alt);
+
+	if (port && ucsi_altmode_is_displayport(alt))
+		ucsi_displayport_ppm_update(port, alt->active);
+}
+
 void ucsi_altmode_update_active(struct ucsi_connector *con)
 {
 	const struct typec_altmode *altmode = NULL;
@@ -375,9 +391,14 @@ void ucsi_altmode_update_active(struct ucsi_connector *con)
 	if (cur < UCSI_MAX_ALTMODES)
 		altmode = typec_altmode_get_partner(con->port_altmode[cur]);
 
-	for (i = 0; con->partner_altmode[i]; i++)
-		typec_altmode_update_active(con->partner_altmode[i],
-					    con->partner_altmode[i] == altmode);
+	for (i = 0; con->partner_altmode[i]; i++) {
+		struct typec_altmode *alt = con->partner_altmode[i];
+		bool active = alt->active;
+
+		typec_altmode_update_active(alt, alt == altmode);
+		if (alt->active != active)
+			ucsi_altmode_ppm_update(alt);
+	}
 
 	if (altmode)
 		svid = altmode->svid;
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index 2526572915df..cceb7397ad14 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -632,6 +632,7 @@ ucsi_register_displayport(struct ucsi_connector *con,
 void ucsi_displayport_remove_partner(struct typec_altmode *adev);
 
 void ucsi_displayport_attention(struct typec_altmode *alt, u32 status);
+void ucsi_displayport_ppm_update(struct typec_altmode *alt, bool active);
 
 #else
 static inline struct typec_altmode *
@@ -647,6 +648,9 @@ ucsi_displayport_remove_partner(struct typec_altmode *adev) { }
 
 static inline void
 ucsi_displayport_attention(struct typec_altmode *alt, u32 status) { }
+
+static inline void
+ucsi_displayport_ppm_update(struct typec_altmode *alt, bool active) { }
 #endif /* CONFIG_TYPEC_DP_ALTMODE */
 
 #if IS_ENABLED(CONFIG_TYPEC_TBT_ALTMODE)

-- 
2.47.3



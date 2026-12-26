Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292656;
	b=bbe9IjgfnvJMRWrzjuEjblS2miBp2AnWier7r0T3w8tHFrT0FYLJJkqT30NRvOY2pgRg
	 ySvp9+LdyQKJ6LWbuKCS6O7ZNuf7Iwu1jvTBNy9WjDeD8FV97+kdjVuUM+yk4kTZKrr1C
	 9BS2avGiMK8WbMUs9HrojLYnWFxEtcqrwk/HfJlQTXQbPov1BRm+vExvuCtgAsBGnIpWU
	 DLOsHm2z00dqB1lNvE7rPXGGNRRMJRbYIw+uRql4JdyLcyxe1owIRXNlbhBnzgqNtvkcR
	 FhSczjEWSA71rl5FIrtq3jC39G1xRvKNGoVHKh8lO+3Duo5sNHHh7C+Kpvnilq5AAWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292656;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KSul5wlhWWXuahn/gcOUpQUH0xIMZjGTvUMpGRi6av0=;
	b=jfaiVTPR88gf/aPhsXdF2t13mqANZtvTkhJtpJMKfSfQ8HMpu52v5JhUDSA7lMi0+dJu
	 zPr8MZs3Bko1m9fr9qBgTGgd5ja1sHmrie0zGo6FljAjtG9Z7i8Bs+6Fi6PETGCSdRq5k
	 olfet9g9CDMSLvEunxc6p+OoZufWRDbT3Oh8+dcYLRgZpzTITAwtVctwZZqMrZdt0rvlK
	 4AepBU0D86Tmzc0PtThLMFM2dAvXxsYkD73U2w0oiqCW2xKmgPBk7iPd20cF2yKaYypAI
	 YMCMjRYqMKD9HTH7svu8BGLV+YMsC4dqTWhiUnsOm7eYYrux6T75sV0FBqLSLbOV6tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DU1HQaa6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A991A60A2635;
	Sat, 26 Dec 2026 13:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DU1HQaa6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292656;
	b=nENykbBXNyysXXNHHGmlJet8QNk2023QIFMVhLBJeVY+tYBVut4vJ35Yhwk8n0gzdaUj
	 Po4lOOWA7km6wAshybjn4LziLctCS8HY7yZR/UlHyignPejWT4aF7pMxrqTOGWQeN65CY
	 wfzEP6sQ8gdNkLhETsGwOIda+n7u9GPR3sjA0q7DlHLOZJ/ADrwqWHmWbkLCR8gyd0oJF
	 2SnBNwFFqEkTVGLaL8AHMMUvHCdQ/V/sgVQNaYwCXteWuEDVizCvOJpvXGeS3MvoPl69p
	 b5lWRh0MfX0IpejbLeJdHqi6nd2wXxZibkUzwEOaXu6OFZIvfI4mThv4LUip4+sofaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292656;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KSul5wlhWWXuahn/gcOUpQUH0xIMZjGTvUMpGRi6av0=;
	b=vys7r/tJhP+50BY4hQ0mytN5OFBQ/qu+O59GH6k1xqBDIyJIiY8vml6K1MlewNWGvGix
	 53ikU9kI5qTzdv2BHmFxf3PTkTJmOLM/b8FpPHdzxt1+GVrFV3Dab0f3VOJIWwnUiKlYO
	 e4ljWJtr+J0BgPylMaUu13SBs6qTWp1+4kmYCshMqOkhsQY/C8tzBoW2ORDXblRkyumRi
	 ZhyyN7fncmnE/T45mxACsJQ/YqnSBgjMJU3g4tIn80f7+QfUdejhk41SifeH1Sg+KNQdr
	 AI6A2vASn8O884JA2hC3KQlW47T89WodBfqtENRhtEhyg3opDF2Hsgu4bbFDJRl+HnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B47071F00AEB;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292656;
	bh=KSul5wlhWWXuahn/gcOUpQUH0xIMZjGTvUMpGRi6av0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DU1HQaa6Oq09+3ioBzeFQihEqmYkqxkCPtNJXHNHGKuP8kDPn3JhzgzPL+OWKtuXb
	 jc8bguH64j5bPvq8MvdodqX4AA83dVSkib/tj+pcD5qZRuisEW4neiClTeuzaKv6o1
	 szwZo0+OL207rWmeauFf0NiNAtSVnal3XJrBCXg4tEVgstTfe0vFbv3Ply9pXFTjf8
	 Vxxg7ZnoMqbM2is9wVND2KCOOsvI7yxuLEyCyeAmeV0gqe7I4+AzD0HnXIt4+mF2v0
	 Anl8O+WVtuu7iWFuS9qUNKYJPfpWmCjiaN0nMN8h1COrZhuXmxLNnpkRBCnjrOPfKi
	 rvQ6aOSYSzjrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4116157D18;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:51 +0200
Subject: [PATCH v2 19/35] usb: typec: ucsi: return to USB once the PPM
 exits the alternate mode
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
Message-Id: <20261226-ucsi-glink-altmode-v2-19-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1658;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+cgj6SzSyCUPvm2IGpJoWxxdMshf+8Wfcptf05wN2Uc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SbQgUroOjm3iGsAkR5bZq1kZqEaqmhPpPqs
 0ShLweMbteJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EmwAKCRCLPIo+Aiko
 1azICACdjEpyhBISusKK21wIZS+22wmZXhMCjuqrwTwKQwlNYyQp/OnIeaPfr2aRAx5n2AvyX08
 feeUlWxzc6XHVW1aEdrdr0KONbHBYNXwluaifc1/RsdqG/r6Oq75JwK+K/Cy/HKyZEGbrXBSu6N
 w3125B9nINDbwsOfNZ/flwo7IvaLRfWQIjhFuiKLyxChjY8+AG8PkB6d4XtihaE4yiv7Wb9EwHs
 B/056LEWaiY32HerYI7KLnEt5oZ8H+gLPIgOXttQfeZJOZ5scvcWaYsNScVMLQNomWmcfJ8yfI/
 T0fDNqHZqQabc2jX8czV9Q+4R0qIO7Mgox8aXj8MeRDVMZPO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Once the partner is in an alternate mode the core leaves the mux to the
alternate mode driver. If the PPM exits the mode while the partner stays
connected, nothing switches the mux back: the alternate mode drivers
don't touch it when the exit is acknowledged, and the connector status
is not changed, so the port stays configured for the mode the partner
has left and USB doesn't work.

Switch the port back to USB when the PPM leaves the last active mode of
a partner supporting USB.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 2ec6aa207830..801611296a65 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -371,6 +371,7 @@ static void ucsi_altmode_ppm_update(struct typec_altmode *alt)
 void ucsi_altmode_update_active(struct ucsi_connector *con)
 {
 	const struct typec_altmode *altmode = NULL;
+	bool exited = false;
 	u64 command;
 	u16 svid = 0;
 	int ret;
@@ -396,10 +397,15 @@ void ucsi_altmode_update_active(struct ucsi_connector *con)
 		bool active = alt->active;
 
 		typec_altmode_update_active(alt, alt == altmode);
-		if (alt->active != active)
+		if (alt->active != active) {
 			ucsi_altmode_ppm_update(alt);
+			exited |= active;
+		}
 	}
 
+	if (exited && !altmode && UCSI_CONSTAT(con, PARTNER_FLAG_USB))
+		typec_set_mode(con->port, TYPEC_STATE_USB);
+
 	if (altmode)
 		svid = altmode->svid;
 	typec_altmode_state_update(con->partner, svid, 0);

-- 
2.47.3



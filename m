Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292655;
	b=i449zRVANBibASapIlc2uV5FhBkrhIXFGKe5X4mK2Ho4beCq4vvEac/qTYzjO+qAxQ2G
	 LjG7pQrw/xoq1FSuBybMXV1jRq3vwCKo8Est4imVUt5e16L5Bzfg0PHzh4P/aNJYdxdwU
	 aUCIxsX9BJzUL7gUSmurBnElFhxmW44Wl5CNOCzPjKo+v0DPoRbFELvDVqTrvHOyl5b+v
	 muuL1R2SdXfCZTYSMl+1n6MyH+XYhkElpU5ryykKNbwAGSxw1g6Y8wY70rusIGCJDULuQ
	 c4ntT1feNXPSpY5LsSnWiDTRMmraz8sHSI5dc58fbCGrDhZjxCZu/ZwgW2I8++ND2/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GQHmT7pZ2dCaWBTQWE7+Q5bEIf72qpfZmh12GqAMkek=;
	b=f4VpTqBgazkMZuPClgSfSXOvbJfEG6tBbWUeZd8872u7i/bLHbZGKKxmL1n4KGYR++i1
	 AQmbwNcZ6qsngqgpGNERw8bmSbUHyZtBIXWT5mN8qF+iLnpFKNjM+NxXDjVUbQEdu35JY
	 ZGlA4Wi3ghPPhOmb1iZXrN2UqJ8qDwQHnLYeEdbAk6w0DkiOUIWZb/EoZCYt/eNkJWr2W
	 xN5l8oZmPs2T+1mAolzJ/sF3O6gifzogiSI07OxWwCZZ8RfAomczhky5FHoBA+R2WQ1Sd
	 sLljuwBhHVxAcGnAQnXGOQENnOezgLCVeZrS2sNQ1KBICUyhFiknDUabWhe2sLKTIFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8PE6zQW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C216606A6A5;
	Sat, 26 Dec 2026 13:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8PE6zQW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292655;
	b=zLWQqaLBAZxiEOZyeN+70GimdkDzFMtJcBi5rcOJabfBoDeBRnl686HioIQMbXbQ/D1/
	 slAV3KUDvmGvgf5hqiBN9wPGcac4ZucpQ5z4caRJgmWlKfrD5DNi7TlI3YLoYOF+61TEP
	 S1+ftjUzMNSKYI0fXINyxKeoT5kwY9T3wKF55tLMyd5cBIopxmUkpwJ74EgKekyhlUx9c
	 ZM3D9HL7H8LTd+vccF9uwjbsYApIX2sdiSiKDsAwWXqxlr46qkXYjdyfOExQC1xj0g/dm
	 rbYiPnZPBOe7OSN8IUkeKVWtUEe5pEusa/51cLiM8SDznwP+FL0y+CgbxzLuc/7Lc7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GQHmT7pZ2dCaWBTQWE7+Q5bEIf72qpfZmh12GqAMkek=;
	b=skrIoTL59plZWd71v4CxL4WJGKNkYYqFuLT5EsADw35Gp9LrpwaYCF3A8izsH509k7HM
	 GPHSEGs/OAbeUwtnPY8JLpXL7a4ZGiXZaLYMfWFkyyqtbgjyT+5yI1pxb/G7rDk9r9zXU
	 Af7NnmUtDAXBRnTUBqfISOJbtxqZz3BHeVAybwxuYRxkCOsxlQQlfQqmKt5tEHHE9a4Rk
	 5CGxOQUd9G+buJyW60sRO2yDwmfv4zUoIJQjD8z9BhoYpfKL8PZlPRnOHfyZH2QFOeCkj
	 glfIRp2plIdQb67P6bxr6RE0QEBiXzjsx1UHNN6D4htAjpg2N7S24MWCqnPoiHipm4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 78A3B1F000DB;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292655;
	bh=GQHmT7pZ2dCaWBTQWE7+Q5bEIf72qpfZmh12GqAMkek=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z8PE6zQWh7aSTIFDGgV4enAFIp7ctbYplNP7wj0VQ90u88oAJfUfeFIDBeWfNsZQc
	 OBrvjZZ5vdUGho1saoyn5n42NWbhlpgUt2hqBc53tYWixXqVkGrFAxSZLmqx+etf1o
	 BqZUxPdFUzHqu1va4vGTblTcTW68qKd51eHo1aKc4d7FtN9+9nZ0hKcynVTWHpumbR
	 AivVBmrx/Tcvj6x1JFMOY3uSaEiO/woIScpucGE3t+fpKR768++hAYgVSrRrD08wtr
	 Qzvfrc5RmiFo2/a5+panA7BTdxXiap//ph+ZpKeBJO1wQ5siWq4svRJaHgJzkG0U+U
	 F/OfnmiOrsOiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 029BA57D15;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:50 +0200
Subject: [PATCH v2 18/35] usb: typec: ucsi: register partner alternate
 modes reported later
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
Message-Id: <20261226-ucsi-glink-altmode-v2-18-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2327;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=g5x1JBwViWpzS7g5UaAFbiH7qbLQLeSGHRt+/e3JzIk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SaNEWtV1dufDEqWndKSG4Sjnm6gV3iWS0IG
 SAQxI8i2hyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EmgAKCRCLPIo+Aiko
 1TAMB/9srZEaOuy77T0dQF9EBJCdqBN5PRZUqfxGttuWXseDOc2+0GSTo0PNMwEaMd/MGhbyeIE
 BFQfTot9/t3IsimPK3WC0W5jXxQugK1/YLXa+Hm/aFcTJ3/DEKwdfr9Bfi36vOr6pNwUmIBP81Z
 /RSdWOHcALnmqpKvrxav7VaD6viOy+nVT015BgykCMGDS41JkWjSzqZn/VFeop2gRqoPFm8sGq+
 ItLfNS9y3XoN1sSbyeaFRgeWBt30ezsDKa8TzL7Y6bYchh7hefN0Yn5PoXF4bS7v6im6Khekvbu
 GRcv70t5FTrHlWhz5QTwy39L7HgR4H9uRbYL44jLOirUZ+Qf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The partner alternate modes are read only until the first one is
registered. A Supported CAM Change means that the list of the
alternate modes supported by the partner has changed, but the modes
the PPM adds to the list afterwards never get registered.

Read the list again on each change and register the modes that are not
there yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 565dc3886ac2..2ec6aa207830 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -756,6 +756,19 @@ ucsi_register_altmodes_nvidia(struct ucsi_connector *con, u8 recipient)
 	return 0;
 }
 
+static bool ucsi_altmode_registered(struct typec_altmode **altmodes,
+				    u16 svid, u32 vdo)
+{
+	int i;
+
+	for (i = 0; i < UCSI_MAX_ALTMODES && altmodes[i]; i++) {
+		if (altmodes[i]->svid == svid && altmodes[i]->vdo == vdo)
+			return true;
+	}
+
+	return false;
+}
+
 static int ucsi_register_altmodes(struct ucsi_connector *con, u8 recipient)
 {
 	int max_altmodes = UCSI_MAX_ALTMODES;
@@ -771,11 +784,12 @@ static int ucsi_register_altmodes(struct ucsi_connector *con, u8 recipient)
 	if (!(con->ucsi->cap.features & UCSI_CAP_ALT_MODE_DETAILS))
 		return 0;
 
-	if (recipient == UCSI_RECIPIENT_SOP && con->partner_altmode[0])
-		return 0;
+	if (con->ucsi->ops->update_altmodes) {
+		if (recipient == UCSI_RECIPIENT_SOP && con->partner_altmode[0])
+			return 0;
 
-	if (con->ucsi->ops->update_altmodes)
 		return ucsi_register_altmodes_nvidia(con, recipient);
+	}
 
 	if (recipient == UCSI_RECIPIENT_CON)
 		max_altmodes = con->ucsi->cap.num_alt_modes;
@@ -805,6 +819,12 @@ static int ucsi_register_altmodes(struct ucsi_connector *con, u8 recipient)
 			if (!alt[j].svid)
 				return 0;
 
+			/* The list is read again on a Supported CAM change */
+			if (recipient == UCSI_RECIPIENT_SOP &&
+			    ucsi_altmode_registered(con->partner_altmode,
+						    alt[j].svid, alt[j].mid))
+				continue;
+
 			/*
 			 * Check for duplicates in current batch and already
 			 * registered altmodes. Skip if duplicate found.

-- 
2.47.3



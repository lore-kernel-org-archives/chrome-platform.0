Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292660;
	b=S+0/P9Z1iC9rPd0KF0K3iT7ZPLyGefhrD1Xy7OouclDhhS5EDI1TkwFVtHK3o2ryAWpo
	 WJJJNQ9nXKcPbG97AsbFwdxD23ljKl5ddMucJQN/TgYAhB96ZVza8pFV7yf6BDG9lzcN/
	 wuH1ZTOf77W2ypuTvb8OWk3jp3t0cDLQ30oVHiGQAvXmxFPuOSz5X2pfqbIED4Jp+og4N
	 fEAMlW3SriJYoExzopZbEQy8fAAt4Y5DhDACNL/6At0wtWnXBNHcwvYBQs6QOk30rezj5
	 TCHpSs/9EJJVq/naKxcRhBhngidC7UuvmakzWmleSaiqnJef70NQdLPGyndTjRjDO9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292660;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iP6TetoGlc5yOfIp4lEsbrqf3osFIcKwlnv1ARqUjWA=;
	b=xnYe/PrfTtZVYmH6BOp4DBMmd1RRtf7doarfSYmKlvOnsk91ikmo6wGk9CLNd4eZtXV/
	 AShLMe8o893Ihgt+IYbNHAC0Qr0bHBFru0sFSMJM51QptfhRAouE+3VsFuNxhT+OY28zy
	 aFhc4HxizKpl+G2Pl5dzU8toRXMu23C9+L5MQmRiaQR54J27A3GJRXOLxg3fIIVhue0h5
	 hFw0cvwpCg/yBbWfuJ6mlnhcnx6ecXhY0s79JpN0gNEaiGAgWvuSTfzoUJNIJpSQ94VAF
	 jbKAivMZ2BYXcP5n5ohJo4mS+wjkjGj7YIXL7ZFaZGAQZHBT6rJhePgcLQJGruy9X4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+TAEQVo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C6F60A6F56;
	Sat, 26 Dec 2026 13:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+TAEQVo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292659;
	b=HK/yZICNMzbSCejGDBR9tDE978ZHy/pbB9zddKPkzOnJZNvyS8Jqv2KCly00ojK60cK2
	 KUxP/Vd+jslbp4WN6boYjfzgW0isTY59oI1eFNZ3O9sEIRmsw9RI6p0uIpaYE7yvuFsUs
	 8DtiBypYqrr2Vjn62/58dEbPFq1d3NUHBiUb1Df1QqIz2J299B5r6QmXXwkA+sP4TVX/J
	 mKNd9+sItYNDPBqOWgz+KMHTmT0Wo5sw70KSMeNz1/QQ+3r1MX1xisU1EEXqRI91VfV0D
	 aK16sHo3Iu3HgLii8Hnyec+a1KMRduax9ng3VKA5TNqm929KBtoaxUSZpIBNRspxjvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292659;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iP6TetoGlc5yOfIp4lEsbrqf3osFIcKwlnv1ARqUjWA=;
	b=FfCfWFN8Z+0T7mxOSDfejeB+s8J2puTqkroRs6e5IcUSjSVco0e1EPeHF86xdczaSApp
	 /xy6HHmFGq/nFYMJ+FSBC4rUD97Wqjx5CCup0Un/v/cT4CgpqeJIW/+YWIKLo10jGLvT0
	 /5Er2yzURjSVsbLAzzv1+ueTxI48Ee7E4Ai4/NkpqMbrXgtnWd/5XoObFeW2XYPtUB1Id
	 ELRxWE5qtHckYQjYACdST8G+BJ7mfGvgojL0VxkboWhP4EDYXchwr5eeJbz9Ebi6S0SwP
	 USrh1JjXC8KcbAItgGqQpTLgYhh2/GhMqbo02OYKrfW42wdW0arpycXrTFtR8LohDsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 276031F00AEC;
	Sat, 26 Dec 2026 13:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292659;
	bh=iP6TetoGlc5yOfIp4lEsbrqf3osFIcKwlnv1ARqUjWA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l+TAEQVo7h5iFcfHm87jbE4JHYJTiPzC0UgmqLi4yYifv6I9TLCwuyVpPL1iQ6KM7
	 TWA5casid11XnsUty2ngf00Gfnp/ylbVZiEhpvWQJ8F75KIfy0Ks56aU+lDzmWKryr
	 D5M4XJSh+9ePw7lZHzaSq2QWl7iysbM+eItzMduhgDHtwtIWEl8kMd2S3NEnvlWDDU
	 ruF69kT78B8SjF4MJSp/TMJNCo/nRleYs0hdJhOjuUbUFVCdBNUA8UsQGkil6hhtuc
	 sT8pdVT5PWRE2fGAX8S8KB3g2nqNmFcRZTYWASEdG8H2TmKFES3JneGTZ2uMyPabyE
	 /jAxzpMStBb8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A186557D35;
	Sat, 26 Dec 2026 13:44:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:44:00 +0200
Subject: [PATCH v2 28/35] usb: typec: ucsi: use the USB4 partner flags
 reported by X1E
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
Message-Id: <20261226-ucsi-glink-altmode-v2-28-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3717;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=6URh0N9rcZmOoryNZ2TClGqflyz0Lq0rWFAlMc87/e0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8ShkUD11lKrCLUDHy0Q36jJrh5o/Sfrc3Bt4
 1C5SP4cwe2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EoQAKCRCLPIo+Aiko
 1Z/iB/0YZJLPiyfg0tQAvnt/Jd/isKAaDATmtpu98vwHEi4tV/upjINrPdiMuCyntwPZnUfrbiN
 7cVR8bR8vfLgYCjNVNNDISofJr8jZhqq1g0U6Obwz2iwUEkDDmLRJSWYZqcwhx1jjwOhyMmWDH/
 9jAJJqFH5zBcH+cXmSx6FP2rMScDn871kIb3FekWLpIhaVh1e+CcXNqM0/tCxe8pFlsbn2X79lW
 EDDWivS9iiG+NAQCqasCgMCHZQHTn6WkHCTAlac7suX+fI0ZMhHpD1+kY84DhhTEr00fwzyMpJA
 O7VVqOSpswSCgZb2piQhBEd5qrdmAbycHLIRq0MZFHXGms+9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The X1E PPM claims UCSI 1.2, but reports USB4 partners with the USB4
Gen3 partner flag. The core only looks at the USB4 flags from UCSI 2.0
on, so the partner never gets the USB4 mode.

Add a quirk to honour the USB4 partner flags below UCSI 2.0 and set it
for X1E.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi.c       | 23 ++++++++++++++---------
 drivers/usb/typec/ucsi/ucsi.h       |  3 +++
 drivers/usb/typec/ucsi/ucsi_glink.c |  3 ++-
 3 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index a2e13d7a375b..d8971d571658 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1328,6 +1328,18 @@ static void ucsi_pwr_opmode_change(struct ucsi_connector *con)
 	}
 }
 
+static bool ucsi_partner_usb4(struct ucsi_connector *con)
+{
+	bool flags = con->ucsi->quirks & UCSI_USB4_PARTNER_FLAGS;
+
+	if (UCSI_CONSTAT(con, PARTNER_FLAG_USB4_GEN4) &&
+	    (flags || con->ucsi->version >= UCSI_VERSION_3_0))
+		return true;
+
+	return UCSI_CONSTAT(con, PARTNER_FLAG_USB4_GEN3) &&
+	       (flags || con->ucsi->version >= UCSI_VERSION_2_0);
+}
+
 static int ucsi_register_partner(struct ucsi_connector *con)
 {
 	u8 pwr_opmode = UCSI_CONSTAT(con, PWR_OPMODE);
@@ -1372,11 +1384,7 @@ static int ucsi_register_partner(struct ucsi_connector *con)
 
 	con->partner = partner;
 
-	if (con->ucsi->version >= UCSI_VERSION_3_0 &&
-	    UCSI_CONSTAT(con, PARTNER_FLAG_USB4_GEN4))
-		typec_partner_set_usb_mode(partner, USB_MODE_USB4);
-	else if (con->ucsi->version >= UCSI_VERSION_2_0 &&
-		 UCSI_CONSTAT(con, PARTNER_FLAG_USB4_GEN3))
+	if (ucsi_partner_usb4(con))
 		typec_partner_set_usb_mode(partner, USB_MODE_USB4);
 
 	return 0;
@@ -1435,10 +1443,7 @@ static void ucsi_partner_change(struct ucsi_connector *con)
 				typec_set_mode(con->port, TYPEC_STATE_USB);
 		}
 
-		if (((con->ucsi->version >= UCSI_VERSION_3_0 &&
-		    UCSI_CONSTAT(con, PARTNER_FLAG_USB4_GEN4)) ||
-		    (con->ucsi->version >= UCSI_VERSION_2_0 &&
-		    UCSI_CONSTAT(con, PARTNER_FLAG_USB4_GEN3))) && con->partner)
+		if (ucsi_partner_usb4(con) && con->partner)
 			typec_partner_set_usb_mode(con->partner, USB_MODE_USB4);
 	}
 
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index ca89d67d26b1..0236819e85b1 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -531,6 +531,9 @@ struct ucsi {
 
 /* USB4 connection can imply that USB communication is supported */
 #define UCSI_USB4_IMPLIES_USB	BIT(2)
+
+/* The PPM reports the USB4 partner flags below UCSI 2.0 */
+#define UCSI_USB4_PARTNER_FLAGS	BIT(3)
 };
 
 #define UCSI_MAX_DATA_LENGTH(u) (((u)->version < UCSI_VERSION_2_0) ? 0x10 : 0xff)
diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index c48f467aa464..470745d175c5 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -380,7 +380,8 @@ static void pmic_glink_ucsi_destroy(void *data)
 static unsigned long quirk_sc8180x = UCSI_NO_PARTNER_PDOS;
 static unsigned long quirk_sc8280xp = UCSI_NO_PARTNER_PDOS | UCSI_DELAY_DEVICE_PDOS;
 static unsigned long quirk_sm8450 = UCSI_DELAY_DEVICE_PDOS;
-static unsigned long quirk_x1e80100 = UCSI_DELAY_DEVICE_PDOS | UCSI_USB4_IMPLIES_USB;
+static unsigned long quirk_x1e80100 = UCSI_DELAY_DEVICE_PDOS | UCSI_USB4_IMPLIES_USB |
+				      UCSI_USB4_PARTNER_FLAGS;
 
 static const struct of_device_id pmic_glink_ucsi_of_quirks[] = {
 	{ .compatible = "qcom,glymur-pmic-glink", .data = &quirk_sm8450, },

-- 
2.47.3



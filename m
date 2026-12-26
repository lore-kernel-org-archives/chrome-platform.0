Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292657;
	b=TOry3IPBd7cPtiPjEHOZvcoBE/X9IV+qVGCq5NnJSwFVIoRk/iFgF/uF8I6I0O1ufnha
	 6T5lhHWEjz5XpuTp9w5PVSEL/DEC4YHI2smboWsdP+9MeM0Hx6tTgu0ljoPDgy0zAnpPa
	 BV+KCXEWVWu1HC1dQPWj1Q+rmQp3qKaVp5rdiVvYeYWR1dOpEn9NodDxKoz/X85l2ZYjQ
	 pewp+Mfe1M+EkXqdK1LnEVddQ27AxhSb9dNp9EirpcqskV+ykB66MXyQY06qjMo+8F3Dk
	 R36qMcfy+C9INA0kvtBRyWPC0tC2Q4Lp4Gy/bvMjlvzzEURL8bVXvivftoynWrzr5/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292657;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yfB7Uwxjb/hkZe+EwsethCdUU0BpviWFRS/ZIkNDCLM=;
	b=IukxYlE8mQ3kRXa9lyAzD2e8zRwk1t8XIgygvpL36AqO932UH+i8H9S8L6Qa6YYX8HyQ
	 VduFKU/mV66cvBrtzArrBafXDiRqBa+bOUCTnylRIA4OHoJ+dX2JGC9AygWHYrAeb3T8z
	 hxYU3Ua9OheEFeDHuC0EkJB18jZLQuUtJodCvV+rUFTPi0TlMGrhxcEoyzfxooWa2tQPw
	 2YnUCR5vPkJKKSQ6uclPGXMP/QbMT5PsHcsEAmQz4YpFCWVU68EaPvpNcOlOp28deGW7d
	 XGFMWXqTn0QiGJLON4H2UAd8oo739rLxAo0ONFMm+Jhqg6RZSbfQnlNxZQVqJOdOtIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h134uF+1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CCC606A689;
	Sat, 26 Dec 2026 13:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h134uF+1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292656;
	b=AH+I1X0bfxVablk3M72CnIA5ZksFwEsEcY/RfsI6q3Rquzl+YEfXPKNh7iI8mLiXioQQ
	 7gRpqwOU1qlsA6pLKHHyYKgHMQSpZxmFGETMOulA/o9vXRpq4r0NB7R2qjTR4NEK7BJNx
	 Cp38jBbplUYhXrgWDwr0RF5jOcXYhWhaAkKSn1Q0qF7ZC6qZpEUkVdtwbUKRa1J+srLpc
	 Abn7QZ+2wUFnXO50BqaqMADC34w8EdmhUpKyuPJp2jRy109mJPMg0wP9rhpT0HF21q26R
	 xo9WpSDiAlJQEo7bABaBuO2Tr0eWKOjQKb1gXT7lZVdMyOVs9B2HgE5rtVg+y4wplww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292656;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yfB7Uwxjb/hkZe+EwsethCdUU0BpviWFRS/ZIkNDCLM=;
	b=m/ROGsK0pZBI5G1DWBO3a1pxJbAzVFtPIE979ya8E6gz9AboU1s2vEpi1VLfRfh13Rme
	 OaRDMeNyCV9/cKcNnjDL+dH9WBlc8hT/B7b0YcQg0eivJz6HiSAhr06NySZ4feqlgX4P/
	 gVXtQ0CuuxRKxiOeaaLZ9sARFIBVl3BIGmAvRt2CoG+bNs6sR/cGVNW7/LAg4NwY+OKcb
	 QGu5MgsSgnszJzaZn7Jq20hGvzus8Ttv29Ftr/QsmVFpd5trDw/0f28wd2ggex21c8xmY
	 ujFeTj3QzT/znr9L6lM/7VGzlQ++BeExifb7IxIiMrP7rEc/b8p0zQ2pXpkDUC4aDvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 863441F00AED;
	Sat, 26 Dec 2026 13:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292656;
	bh=yfB7Uwxjb/hkZe+EwsethCdUU0BpviWFRS/ZIkNDCLM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h134uF+1fo2Vz2s4Imsulbp+Ty3CXKjddbCt1rwmC4EFkwTozPqKfUeGlOa+bC4FU
	 g0rN68EPKvxtt23MXG8GY35tlApG+jC4PJbru44pL2ct1SKGfYtA2idvY8HYWTNApd
	 p0M1kD5aqtTEN8zq+FDTUCMh4ESZamGAYTGfroZVuL/xmF1cV+EhH0unWw23GkDHpH
	 dB+AbF+Qd/9KfdIV9H/tpPVX1aMHUfKS3j2Mxh0jAE2uQWRpl2MgRzvnlVaYBtwDqf
	 TxISpSyx/ghQc3zqXMTcqH5k8kLbNBJ8f/z3m1vN3elzaUaPkxhtsT36vJkAQxkMJQ
	 0lhEpRYyz/nrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1126B57D21;
	Sat, 26 Dec 2026 13:44:14 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:54 +0200
Subject: [PATCH v2 22/35] usb: typec: ucsi: thunderbolt: support PPMs
 without alternate mode override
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
Message-Id: <20261226-ucsi-glink-altmode-v2-22-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2593;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QJ7svhV8EJ3TXxgsy/xaGLkh3Iiu7NiFgxG3TlRN+II=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SddvR8lMWzq5bbFq3iOYRbUMVp+YAfubTJ2
 KQ5YKHBAgqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EnQAKCRCLPIo+Aiko
 1aa6B/0RQ+dIQ60ahQ8NYfa/jTJExGFpHjSiSQxK7pPgvUHlIBmvUBxVhoIY/qu2m7VmDdXQe3S
 umV99EkSp95hj6jWVt/easxnVwnqyYEITmhWGVi+NsHy5EO0vemuBSFolHKk8GyHDaxhmShYfLn
 jdYNdE3b2u5atrTJkSyIYwBEJzlfLsDXGdzo0CQXIcFuXoXLvsE7RoYFetaruKKpEk6YhHqMK/D
 g4/7EmFHz0MUsnQ31/bPSOeRF3EcfytzqpQDfbKh7YZPf2uD4omaZ1nrwkWrbS7rzE23HkviE/Y
 pQLNj1EosZS2H99YuHT8v3riN//XbRbGiM+VGZgv4CvRgHr4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Without UCSI_CAP_ALT_MODE_OVERRIDE the port Thunderbolt alternate mode
is registered without any operations. Entering the mode then fails with
-EOPNOTSUPP, so the Thunderbolt alternate mode driver never sets up the
mux and the retimer, even after the PPM has entered the mode on its
own, as the PPMs on PMIC GLINK platforms do.

Install the operations regardless, as is done for DisplayPort. Without
override only the mode already entered by the PPM can be acknowledged,
entering or exiting the mode from the OS side stays unsupported.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/thunderbolt.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/thunderbolt.c b/drivers/usb/typec/ucsi/thunderbolt.c
index 212ed421dc13..470e210c86b2 100644
--- a/drivers/usb/typec/ucsi/thunderbolt.c
+++ b/drivers/usb/typec/ucsi/thunderbolt.c
@@ -22,6 +22,7 @@
  * @con: Pointer to UCSI connector structure
  * @alt: Pointer to typec altmode structure
  * @work: Work structure
+ * @override: The PPM supports alternate mode override
  * @cam: An offset into the list of alternate modes supported by the PPM
  * @header: VDO header
  * @sop: Cable plug the VDO is for, negative for the partner
@@ -30,6 +31,7 @@ struct ucsi_tbt {
 	struct ucsi_connector *con;
 	struct typec_altmode *alt;
 	struct work_struct work;
+	bool override;
 	int cam;
 	u32 header;
 	int sop;
@@ -122,6 +124,11 @@ static int ucsi_thunderbolt_enter(struct typec_altmode *alt, u32 *vdo)
 		goto err_unlock;
 	}
 
+	if (!tbt->override) {
+		ret = -EOPNOTSUPP;
+		goto err_unlock;
+	}
+
 	ret = ucsi_thunderbolt_set_altmode(tbt, true, *vdo);
 	ucsi_altmode_update_active(tbt->con);
 
@@ -136,6 +143,9 @@ static int ucsi_thunderbolt_exit(struct typec_altmode *alt)
 	struct ucsi_tbt *tbt = typec_altmode_get_drvdata(alt);
 	int ret;
 
+	if (!tbt->override)
+		return -EOPNOTSUPP;
+
 	if (!ucsi_con_mutex_lock(tbt->con))
 		return -ENOTCONN;
 
@@ -236,7 +246,7 @@ struct typec_altmode *ucsi_register_thunderbolt(struct ucsi_connector *con,
 	struct ucsi_tbt *tbt;
 
 	alt = typec_port_register_altmode(con->port, desc);
-	if (IS_ERR(alt) || !override)
+	if (IS_ERR(alt))
 		return alt;
 
 	tbt = devm_kzalloc_obj(&alt->dev, *tbt);
@@ -245,6 +255,7 @@ struct typec_altmode *ucsi_register_thunderbolt(struct ucsi_connector *con,
 		return ERR_PTR(-ENOMEM);
 	}
 
+	tbt->override = override;
 	tbt->cam = offset;
 	tbt->con = con;
 	tbt->alt = alt;

-- 
2.47.3



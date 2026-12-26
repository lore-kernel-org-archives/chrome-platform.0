Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292660;
	b=YV2TH0n+1EvH0bt2mAE4uQX/4xb7BW6vPDdaslZSB2h3DoslLTShYnEqu0rLHX78+kGD
	 Tw0jdf0by5fPjZG8uq7lTyqSPa0j+L32O/CtO8F+ue2nrS8vC80PXoka0BhgmN/KS0t8M
	 wkLEZ7fJJo4bLd9VJz4orYLa4xr6WM9iU8ljEX+Zj2ePW4qodItG0RMn0wNDZ+62Ngj3n
	 jqdcvM/JiFZLPduTD4BmI4kcvBqqWMkrwu+fkn/0GhKsK0vFnqs2dPPEZWBahC2L06seq
	 7gwT82xUAmZJPwJ8T4HWPq/q3QM0mXfUCs9kiHDwChXlzIjbtUo8T+qW9X9V4Vcw2kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292660;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xp2DpIxrlgRY7jlgjbdqmy+wYkKW04M/u33/3HJvl9M=;
	b=qDBso1l2E+BUwqpA6ATtMzx5i2zN/MFkFaGykSRlgDPXG7MR0vcfs+6bAfCPxHA5mU+5
	 I+f1JwYyTQOl4YCLOWwvRc9jlGuhD0Qoax1MhpGFU39XJ24ja1A0A7u1qhv/ixvZrdTja
	 LAikSiosIRzd4PvsX6GBv6fcn5m5Gi0XIU2P2F81oz9XXgOCyLWFIdVk3sCgX3tuwgM13
	 YQ5g3PkzvwzJRaQkOLoyIjV5jEjn0h/WwPj25dXfaC6J6tCzcMSFh0PAExhGWy12Mya0B
	 g1umtyPuMZmRDBDkkYyOQu3HvOm33baTxPsMsJ0vd9CIJxniCvMmoHyry50tFh3zarQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmgXTB3w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D61E60A6F79;
	Sat, 26 Dec 2026 13:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmgXTB3w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292660;
	b=I9q5hibJqxRwnHfdUqHdagj3+LLGBWUSv4isRjFYIPOwcbu4XS1wO9nI4zukvvNASizb
	 zNsKZTcqxloLANvUi8cWyLdgOn7eZsiZ+PjyzdK5WJogd3SYLr/wsaCd9VybMXuJKiRI7
	 eb0Jutm7GG1+YFW5lU/UHAHo66RtZljyRE2AicgNGOCP36jgHMsVYcWiaYB/0sfUO3JWh
	 oeedndYMTuIrdSMayw2EUPUbFeQgq+QFefEXuRyCEwF6vSluqt32E5r6H1vMo1Q0Gs07v
	 3p4Brctu43q6hJKxd15Xzqr62IG20iaNyGUazect+zAcsMt6fkNflLNSUNDhYxzY7kg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xp2DpIxrlgRY7jlgjbdqmy+wYkKW04M/u33/3HJvl9M=;
	b=1bEG7DQimH1qpm6WOhkue/zu2OadpdocfQX8vTEt2Qk3fIA5mQ/VFDU34uwRf53oHXJQ
	 8fEPNoHTltyuPzIOCzrl4yHagd9BAsUWQEkihdh++vlti/kw0VL3LdkcxLI3Db4xmkO+a
	 tRIP8hMryDRVxKGdpD6ekm9kGE8p/fD3Lh0A3MPqH5O9Xv/tXC6KrARlKF+tLSD6J17vk
	 xgXI1tL5GJzua0w7PYvabu0eGal1XVsfRJWHS97xz8nJ57blTZgSLh/W4LUube8TPzWz/
	 09u6q0ASRCcsc4x1eeVWUNmuD0R+iBt20Rhn69YKr9VMbg10OqBm371s9++elD1p52A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CBFB1F000DA;
	Sat, 26 Dec 2026 13:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292660;
	bh=Xp2DpIxrlgRY7jlgjbdqmy+wYkKW04M/u33/3HJvl9M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mmgXTB3w7YEZP6U3gALMxG1t8YWvOL6VBU4fbHur8cSjDPJfcbodjw3qyiWxUDdgf
	 UFXTP8getWK9OSDIUPio2zIKgMJz+vQ+TEPbcg8GJXwNZxhxJ7+U5Mzufeq2GyQ9rs
	 xpFql2CEqLyXWg1mz0A89ozRPvnALtQOE1B5EuH1mVKkXkk4+bAl6vasR/cKuzz8zp
	 PkMInaHUbvNb7pyIzr32H+Ip16oyyaQeTtRx5sEiZ4Mmpw8eHif7w4iqC1LFTZKD+1
	 qasKmxWLcrlrBJ5sufRKonf0DIwRU/gUBf5mk3q1SFvy2RQxqkPy2rBouTr+fp5COj
	 8TidvyJ5m6xgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACF7857D43;
	Sat, 26 Dec 2026 13:44:16 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:44:04 +0200
Subject: [PATCH v2 32/35] usb: typec: ucsi: add a quirk for the alternate
 mode status below UCSI 2.0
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
Message-Id: <20261226-ucsi-glink-altmode-v2-32-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1977;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=gS7ZklPHPbR4C+LraoLxaVs3VNSZ6NvNXMrI4s9Ym40=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SjkiY6hXS/sAkbac/cvBZDroWwr9IW4R9Al
 v/MRCIFkxKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EowAKCRCLPIo+Aiko
 1T4xCACGYXH9mMRQQLpVYbSctT19NzgCv0sg15wMC9wPd6vP+aKJgfusUMM+Tqmu12OKniUegde
 6gpZJofrZXt1myGePag8/HDfnYsiBhSICI48udVa6Vl6pLk10nELx/1dKM2PCA6FiWqeOMl9ZNy
 mf+rzH414oAsqbLTdKGi/IardmTwbSFS4N2kNTS1P/KE1XZfGTll6CIJjQtjdLseMiDEr8BrcOn
 aCiN37yRE60Of2aFrlmjFFgNe46fSepzxpyGuj/y4VQZiSX2BDiyjLg9mG0qe/Lpf5yOccdCP9h
 bH43fgerqwL0zfWR8bfVgz2BBqyWoVNnWV70KuAoy9bOTfuO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

GET_ATTENTION_VDO and GET_CAM_CS were added in UCSI 2.0, so the core
uses them only with a PPM reporting at least that version. A glue driver
can answer them for an older PPM: the PMIC GLINK one does, building the
alternate mode status from the firmware notifications.

Add a quirk to use the commands below UCSI 2.0.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 4 ++--
 drivers/usb/typec/ucsi/ucsi.h | 3 +++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index aef139205006..6f47d432be4e 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1632,7 +1632,7 @@ bool ucsi_cam_cs_supported(struct ucsi *ucsi)
 	if (!(ucsi->cap.features & UCSI_CAP_ALT_MODE_DETAILS))
 		return false;
 
-	return ucsi->version >= UCSI_VERSION_2_0;
+	return ucsi->version >= UCSI_VERSION_2_0 || (ucsi->quirks & UCSI_ALTMODE_STATUS);
 }
 
 static bool ucsi_attention_supported(struct ucsi *ucsi)
@@ -1640,7 +1640,7 @@ static bool ucsi_attention_supported(struct ucsi *ucsi)
 	if (!(ucsi->cap.features & UCSI_CAP_GET_ATTENTION_VDO))
 		return false;
 
-	return ucsi->version >= UCSI_VERSION_2_0;
+	return ucsi->version >= UCSI_VERSION_2_0 || (ucsi->quirks & UCSI_ALTMODE_STATUS);
 }
 
 static void ucsi_handle_attention(struct ucsi_connector *con)
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index e10448e204c1..bd69f3ec4ca6 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -536,6 +536,9 @@ struct ucsi {
 
 /* The PPM reports the USB4 partner flags below UCSI 2.0 */
 #define UCSI_USB4_PARTNER_FLAGS	BIT(3)
+
+/* GET_ATTENTION_VDO and GET_CAM_CS are available below UCSI 2.0 */
+#define UCSI_ALTMODE_STATUS	BIT(4)
 };
 
 #define UCSI_MAX_DATA_LENGTH(u) (((u)->version < UCSI_VERSION_2_0) ? 0x10 : 0xff)

-- 
2.47.3



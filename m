Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292660;
	b=3PoRQ7valFGPZHz6yzR/FqxK0XvPVNO4WhszF3SzIaKukjlJeIHahqpRR+Jyll1r/HLR
	 xhSR2EcXn6qyMtYXhPxu9GYBT+HtR73aq9y8ph/jz9Bjl9MefHN9SUb1dURqJ1WWuCk7O
	 TI8gwDk1xJFqkxJWu2Q2Necjk0hwq2Amn6etSLRJ5B6y8TtGV9N5EBCPATJtGRxeqbhIE
	 nmBH9WD9R1ZsJTAUI3H/MlvzvVR3r88sEc34FoNttxSmgP7iQr9QpBeDQeu+hxJEKQpIS
	 1NUq1gxkAYUPPAYvMk/+dxUmYhzxAUyPB6mCHmfFU9SjEXc9cOwG+APKqei7/NmlUhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292660;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RtNXW0ySeHLT1K8IQoU/Vx3Iivb6XCYYfO0D1ca1XWI=;
	b=QIwOURCD8Rb7Z+SiW4Xs4MrXlzWCY2WWXNtDaRQtDdsm8K82etsvCYqvKicyeqxPHt94
	 q85xOB8HEgjkyf+oMVL/7SOYi1ylky+HD4T075uEETbDIJggJYRcwdTCWtl7lfd1Adbhk
	 yRFsQ9/Vz9LjcWdmdn8qZPYsbLxdcVIx6Opa1nADmf89RnewXoACKIm0gML4U8Y/ThqGN
	 4v+ax8MN8pwNtWj8yuq3VbpsiSg9xvTAB/nENxrLUNj6w8i79GSwP3Tj/PzQf2403ZPen
	 pjAiTciQcsQWhwoOvbnJdU472Lh1ZSlf9tPSrYYt6VVoAJkw2hSz8NEvOIjEXPAkKqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dL/BYIpU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3BB60A6F7E;
	Sat, 26 Dec 2026 13:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dL/BYIpU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292660;
	b=wT0l/NYSji3w4t/Q/cgq2Bqd8qvlhFnXXg570IUOE6Ea27+Eln9R2PvIFwk1o7RWsaRf
	 /lBP81TsLD5heIZQ/hCZvw9Lm+XfoyzM7vAkqxVRc4EJHPQHVp2DyR2vf9KLwi73fzkRW
	 7CbWWUUl3S4UHiNxA4E8DzHdJ+68h72GwQt2rhO/PrkWA49jIXZAsmnjP1M0SIL9M0UNJ
	 FRTa8I1khzrhFCeXcgcDXf0RGZDLVLQlZx5MBX+cn66zvNvu9QhiIAqsgFCE4ekbMjRfi
	 Mb0K4HnUQ7ns+e51+OYDinbaOe7116vAt4usDH3t5k+hJ8LHZh9M6m/qWHbKzgMXokQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RtNXW0ySeHLT1K8IQoU/Vx3Iivb6XCYYfO0D1ca1XWI=;
	b=mp8Kxwupg02jaVjCPCoqVoV1siHgt0u4ns6YDwoiwu0TFy0/eUT3k/YdUI2xEfWVVHJb
	 Xkp646cofFYrP4LaGEa8w8aANu/Idzi0TpZ+Rqed7GrQudbajB2cR6gGiDCarN00uPGd7
	 ELXkzVputzHtPvRppvjuYmbs+/ze/lDCDdJf87RuFH9JTIYycKHHydSsRit1l5GQ+mWE4
	 P/p1ETfl/JVXJrC0ulfuixrGSEuItCPBj6UwC7/iu2RRNTJ69t3II+pemswpNUOuwOvd7
	 +tk/I08gNmnbyKx7LbV8MJOErXavf/ACUIBdKalEIXi4n+vexnjiBCvbrsn+Of9dMFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E34E31F00AEE;
	Sat, 26 Dec 2026 13:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292660;
	bh=RtNXW0ySeHLT1K8IQoU/Vx3Iivb6XCYYfO0D1ca1XWI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dL/BYIpU4nSS/KUIFe4Vv0dlmShycIHCeAvJ54/dSdJU1VgJHWho0dy55iPHDjeD6
	 UIrl4mXa23DQ4yyRSM1i6hijRC0qc59NtWXFqQ3FWZaHdDDsRbn5n4oqTZ1ZD5RF+Y
	 X13zhtPQH4ahSe7gOmmrCA7lFz/8Hm7cm9NndAEtQIPrYrB0VQN7WUZRkIGSkN+QXz
	 SGXLYHUxh6vmx5xmDuZ7ew1Adjx7jiEZHZQiu0DfJ7bYKFx9I3lJOX7wysf01DTkhJ
	 fs5FxB3DLROMHpUWDlZ2nUBR4tHjFllrXqmZUACiIXKAf/OHGLxkr8LsN212Ht2O4C
	 0ZPb8HrMVTCbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CE6657D3F;
	Sat, 26 Dec 2026 13:44:16 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:44:03 +0200
Subject: [PATCH v2 31/35] usb: typec: ucsi: add ucsi_registered() callback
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-ucsi-glink-altmode-v2-31-1f61ceb72f8f@oss.qualcomm.com>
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
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Dmitry Baryshkov <lumag@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JIQrJ/PGBjSL1J9nAghmWVWfF6e3Q2BKz+9uP+UNxwY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8Sj1WYq5tOxky5LUb0p4UR/WKxkMgCJONuar
 Vp3M5b+35qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EowAKCRCLPIo+Aiko
 1WIWB/wIIZ5eoioBTu6USU+1J8+b99GjkKhonriOpbIfiFIHRe9MUvwwMF+jF5k92a4TVy85fiQ
 tOGxlqg/xzWMSR71MegXyW0WCTOpnCLhj+8WfLVizLszlAjh4yB7vigw2jDyur1G5I2BX+61r6j
 tPY0/N8+kMWO/P+hCs+KUOU+ArNSGSafPZiXfnU8BYMNnDjSRBNeM4CORrWFpw4cSxddYkaHUSx
 ED8vg2jRohNmIY3YsVot0W4jSmTmC/1hqb3nj6blDCduTEsPvnpJFVJC2X5cYOXcUk8BBuux0BA
 F0vWNXBOnKRq1ego29DfWLqPzFUrIxIm3YPet/8Tbd18lhtQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

From: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>

As the registration of the UCSI device is performed from the scheduled
worker, the glue driver isn't notified when the UCSI registration
succeeds. The ucsi_glink driver gets alternate mode notifications from
the firmware that can arrive before the connectors are registered, and
needs this event to handle them once the connectors are there.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 3 +++
 drivers/usb/typec/ucsi/ucsi.h | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 3a1d646df891..aef139205006 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2398,6 +2398,9 @@ static int ucsi_init(struct ucsi *ucsi)
 	if (UCSI_CCI_CONNECTOR(cci))
 		ucsi_connector_change(ucsi, UCSI_CCI_CONNECTOR(cci));
 
+	if (ucsi->ops->ucsi_registered)
+		ucsi->ops->ucsi_registered(ucsi);
+
 	return 0;
 
 err_unregister:
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index 46a38ebd0c3e..e10448e204c1 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -73,6 +73,7 @@ struct dentry;
  * @connector_status: Updates connector status, called holding connector lock
  * @add_partner_altmodes: Start mode selection
  * @remove_partner_altmodes: Clean mode selection
+ * @ucsi_registered: notify host driver when the UCSI interface is registered
  *
  * Read and write routines for UCSI interface. @sync_write must wait for the
  * Command Completion Event from the PPM before returning, and @async_write must
@@ -94,6 +95,7 @@ struct ucsi_operations {
 	void (*connector_status)(struct ucsi_connector *con);
 	void (*add_partner_altmodes)(struct ucsi_connector *con);
 	void (*remove_partner_altmodes)(struct ucsi_connector *con);
+	void (*ucsi_registered)(struct ucsi *ucsi);
 };
 
 struct ucsi *ucsi_create(struct device *dev, const struct ucsi_operations *ops);

-- 
2.47.3



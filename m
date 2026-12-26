Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292654;
	b=aMtIuJno3dAoBTUPN39okPv7FKd43tqUA6M8aKDc0/ke6m/K+llddPam+r0S/0kxreAD
	 CZUIZeWG40Nhu8/2tCJilNP/4wMtf8O+YLHiU8tzkBHYIoqy/hPyaON/mnTsunBhdft3X
	 osp6wSq5znSElU/lmOQSBWahjaTHzMmmqKa+Lxl4qbRYJMR0zKK6vutiLz2Er0nOB/1D3
	 NYUCX1Z2wvkGxA7NybSMKZYptDGuHzS1zLcf0yOD6MVKSUpUvqBXIdd+VAVxZ6fcYGVr3
	 t5fwK+eax8Rxzo6lkGmDJf6GQ/yorLhVSwO9oWZNfr/shbWC/k+o8GUEGacDSHfuHeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292654;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EBETrP0LJH92FS3z9I7vfWk5KNVqxw23zpsrKdAzfYA=;
	b=eh6Geo/EsljMZAAvaRL/6FCBy4rEf4BdKWXE0ZwPKQcdM1GBnhOaVcd3KXpybBCP0Car
	 le+cYQ+ZTqRMNW9WzX5EuSV7+M7pQzv81inKzeb+cT8V/JKvI5aJwlTH29xTJs0xDeL2l
	 EZ5uYz/eu4ZGWktb2wNW/LbqFYH1VyQUFFIsQdYQLNT8PALSvR3eV24rj/P1ioYQHYkar
	 dgePYuiO+DJBm/WtzpCgrXNAkhOGBA19oiHKnD1Ay8oMnDgYGMV6A2tGy4VRSYERQy2Bn
	 YjWMdFte/RuZijK5rvQdcBJNhuLgxmLsjx1odI66EnDgoocj7bbCQTGcd3fuQcaSi1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gVYEXNJ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CCD606A697;
	Sat, 26 Dec 2026 13:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVYEXNJ/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292654;
	b=X11T/5zSu874lPUq00oBqZGHnmNLiNizqQ3eE8ttc8qE5VP6jm0aXSnT+PcW+ovH/2gW
	 9pMEgszWeWdmp5qF85QGtFXh7ZhFl9Y7TyRvY/CWwy+JhbnWoowo25ijvopvzyby2DwgY
	 M5/V+Ut+NFAN7w9Vdj2BGmXRYOeXHSmsVYA6qk0gY5zWTx1LslePg+W5ZG2a+Lt8krM9A
	 Y0YgUEsRTNsgpbm7GnnxyT4OzAf9G5Dzu9t/k8N/dmMbqGT9UjtymhFMySQsOahdOvVnN
	 CSX4x3D963a6C5NA9eDUbqwHbvWCItOLmBwHk4O1rLfFhDe6ABGv0Wt3wkIfPP4CyZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292654;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EBETrP0LJH92FS3z9I7vfWk5KNVqxw23zpsrKdAzfYA=;
	b=cjxJgtBLGlD7N4sS4A/4sXAZQbXCxA8E9PHJ9Hd6+TTVLPPLJCCX9+MztHOZG0sb1Vp/
	 fSrKiu8ToSq1g254/oWGj4ROXxTE2u3WmdYGZrXIZOxbifIDX1B6lDLwCgQqtHGAQKepC
	 pkN5DGHaDlSRP47SFD5xmoCmYVDW0If/dsrlIO9zlsKQVEFlnSKnRvU5oNUKhgzM5DAcg
	 JgFKtWoEsh7Ebf0Of6NWMZq/wtoSNaVy5VzcJwfKziDTl6QH8yzD8y9lEOmrYHbAwyT3I
	 wfRClHZUVW4RPWoV++so2mzb9WmCroYqr3yqiYI/kseJCyXLXFEKsfoy6nJu1mcYBHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87D931F000E8;
	Sat, 26 Dec 2026 13:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292654;
	bh=EBETrP0LJH92FS3z9I7vfWk5KNVqxw23zpsrKdAzfYA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gVYEXNJ/dLs9y0QQGWslI4SJr7n/9c0vpOXAapuRgfPGRIztiGhJjww8b7LufCKr8
	 ovO/mdGoHcW9yclx4ERShINEg6qAd07tiThiz1jOOcZj4rpBudiVVMJoxiiScnfK4u
	 8paBvVCkB8SqKx31hSNnbsYWJa71GobMNN0AgGpM9Vdr/3WwOAtdbrGEgstVdqjcAS
	 0I+LXuVS8OilST1+fd7Flj3msgTPmoEPj4dWEzAOAMkJo5DH7Fm5TPBjGGCcuJVEH3
	 lccKq/kU1p7+8HUu4cRCVAUAZaq24qgqzc7Rg20G+iABjbD5Hl/qy8cH1k2CRvhAz2
	 8iI21VyRdCZUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 12B4157CF1;
	Sat, 26 Dec 2026 13:44:10 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:39 +0200
Subject: [PATCH v2 07/35] usb: typec: ucsi: glink: check message data sizes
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
Message-Id: <20261226-ucsi-glink-altmode-v2-7-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2405;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ye5RcRr3RkOvG/E259JTN1zuNkNflGcs1FEYgqhtXK8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8ST19fDRMAJkuduzcctT+lRWCMeExh8+r5bd
 DVfyif5xBuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EkwAKCRCLPIo+Aiko
 1dwlCACBEfmUDWsFvoIZVuH6WQWH4WnF3a22OQlcBk3jtS6ArALhcb5kRsZHAk3SUx64wcoDvnw
 SJByXRWNq2/6Ors97MgzyxlWo1s3ZYM3kNpqWRDBujmXeRSppMXD4s9mSI8CJyCLqnux3Xhx9Z9
 p3W9nVdjM51R+0GtKYxEXICJMUoUkYS4DjzwHvLB3WF/pxT8LYDsWO3CCM8+seOSLgx5hAcLjuo
 hTgJ5qAIFzUF/zp0IUQoZyLT/nnkTyiNxLLxUHcnDUtj8siVQmgDw2YpUY8Lu6JI/k13F+CPLDV
 Ohvbz3Zfr7uWtUrQHiOK0MXS3YvIrRYx4mrngC+yb37cdtv3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

From: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>

The driver gets data from the DSP firmware. Sanitize data size before
reading corresponding message structures. With the exact size check
the read buffer length no longer needs clamping, drop it.

Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..a9afb0224d44 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -238,7 +238,7 @@ static const struct ucsi_operations pmic_glink_ucsi_ops = {
 	.connector_status = pmic_glink_ucsi_connector_status,
 };
 
-static void pmic_glink_ucsi_read_ack(struct pmic_glink_ucsi *ucsi, const void *data, int len)
+static void pmic_glink_ucsi_read_ack(struct pmic_glink_ucsi *ucsi, const void *data, size_t len)
 {
 	u32 ret_code, resp_len, buf_len = 0;
 	u8 *buf;
@@ -270,12 +270,10 @@ static void pmic_glink_ucsi_read_ack(struct pmic_glink_ucsi *ucsi, const void *d
 
 	resp_len = sizeof(struct pmic_glink_hdr) + buf_len + sizeof(u32);
 
-	if (len > resp_len)
+	if (len != resp_len) {
+		dev_err_ratelimited(ucsi->dev, "Unexpected read ack struct size %zd\n", len);
 		return;
-
-	/* Ensure that buffer_len leaves space for ret_code to be read back from memory */
-	if (buf_len > len - sizeof(struct pmic_glink_hdr) - sizeof(u32))
-		buf_len = len - sizeof(struct pmic_glink_hdr) - sizeof(u32);
+	}
 
 	memcpy(&ret_code, buf + buf_len, sizeof(u32));
 	if (ret_code)
@@ -285,9 +283,16 @@ static void pmic_glink_ucsi_read_ack(struct pmic_glink_ucsi *ucsi, const void *d
 	complete(&ucsi->read_ack);
 }
 
-static void pmic_glink_ucsi_write_ack(struct pmic_glink_ucsi *ucsi, const void *data, int len)
+static void pmic_glink_ucsi_write_ack(struct pmic_glink_ucsi *ucsi, const void *data, size_t len)
 {
-	const struct ucsi_write_buf_resp_msg *resp = data;
+	const struct ucsi_write_buf_resp_msg *resp;
+
+	if (len != sizeof(*resp)) {
+		dev_err_ratelimited(ucsi->dev, "Unexpected write ack struct size %zd\n", len);
+		return;
+	}
+
+	resp = data;
 
 	if (resp->ret_code)
 		return;

-- 
2.47.3



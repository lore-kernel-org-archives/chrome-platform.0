Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292653;
	b=CbehStIytSaN4FjNmO/Zd+AevjJkcAlsLyJ6ZiMANr6ztrCDlXG1l+tQA+0agk4T90TE
	 jHJyM8IfGGkejpvLM1lbYiJAxXrvtz7dy6G0rqFhPDEo9QB2n16MdV+pMDW5XacMtk25g
	 2nd26fSsIKbB46Wh2JdqwqdOy8/SjreAyWorzPlQIhfLaBgRfcIP+cWi+GwPOzneAGarv
	 AyIW+3M0DPnFuitHSZbk6YW4VrELfGqHj87Hd/fiwnnq1OU8xInQAD/CSVTBW203zz5/J
	 NJD6vNUZlyi3LxtXk33LYl7jJdmz5F5aGyWTtO+vFUIRxAFWIujRElG5Wu2YEWg+vlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292653;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UEWfunueZKVZxhRXuqAOeY4fpQnGAcHri+hgfn5hDqc=;
	b=lcPVUt3yacoPuKvExByKyp5Jp8nh6y0BF9lLQON0TOdSZaCaQ3/pAOHkE1FYu2DYth8p
	 4qip+GKeM7ughSPfqV3roM28bL2ElMCQRq5V+QNbLiaO9qVRk/N4CDS/05kmpCDyiow38
	 iw2mKEcVfBGOURyb0oANwqSAMcvaUn+eeZMmwIOk4bJ+Cop5C8lQJZvIUH4HijV2GvlcT
	 8RpHYJ2OvEDNrfZEbDiGwMkjbHv9x9tfZmnSOZGYvHiwe89ev8SwTkcJUW42/+y1Af+/T
	 PDZgzx3iTEINXHIdONd4yV8BM3XbLW2NxzdHVchVWHwFpKarJ3Kjw/nZuLs4VqMAeyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch1sJLIF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CF5606A337;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch1sJLIF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292652;
	b=qg3bVK8EFhHNZmBpdgSLnMTOyWpyefenurUFjxBxB2DqIoPwzCgI8JEKYu7rHUs/NwxY
	 zSoSV9S6XFMiZhrbYH4AtSo5n3i5RLrHmM1Y2yJauWMv+9GvGhTfKzWpNjPaFIj0Ua/Bn
	 gCk2mV5VCqUN3BAgo3wLkMwOEZniTXJDqd4qsGWQFVjr3L2ze1K5XgYCUE1kJwVdR/lJ9
	 qaIoTGo0XS5Xbh3G02hibWbuCJj5v8hXU9jrEfXBVhIiC/owo47pAkYWrHL/OVUQWqCT2
	 G3mY9PZtABjZbIec0DQKcuGZTa/8QkjKwECILPq9oioHGr09JQ3Hd2FwatZIGilTqWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292652;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UEWfunueZKVZxhRXuqAOeY4fpQnGAcHri+hgfn5hDqc=;
	b=h1PW7XBC5uoUqMRpfsMwQdSbwyA0rL0Vve58iUowPF5pCBjMN1WD5PinhJM3DIPzOjCy
	 V3g5T9tnpnRh1Z9IevpA1THRHrVYxlruBDVK08iPdrl2X5ji2kproMtd8yCePhw+japQL
	 XQcfIWPmIFN/dMoCCJEPGgsn2SnkmiKVqYVr5qgA/hoV8TkEUMF3MinhSPy+CLZuxY6N0
	 rt4AmKstYhUa8dwEg6KzUMzoTNRii81J2oGPd10FVElbbd8KqJDuyXk+ZnXeq2wk/Pt6y
	 zChbuzXUqLMsGFNI4jcZzTQbs0ZlS6llFJQ8zjs5U9IDQWs4MrVn1tslvoFwFk3NwAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0177D1F000E7;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292652;
	bh=UEWfunueZKVZxhRXuqAOeY4fpQnGAcHri+hgfn5hDqc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ch1sJLIFvh6JrtWwmWu2nkyrZ2/3txFEMfPNJc8pynLvZskKNA6Ii6L8SR6xkGLfF
	 nlm9NbL/t/1HYwqfHLjv1vGW2XqdZacyAwH4v9qgGPMioFMe653EKHSu3ljT95n7Eq
	 XKc5C7qwERVx4EGElnjuc3YINtjhA3ySN38l9SMNWMqTS9C1lLjUlgsivYTawWmg0f
	 Mt8WT/YHNCDvHq/HNqMJJQgFdI886oS9v+G6dkUdBUbRvd0WjY1tmhCAuX05bV73NO
	 YRkc3DEMqKZcnWdkVWvE+IbqHzok7TiFoK86XubxVriOXTsL9HixLe9CpQD0oW90lb
	 Sr8/eEJThr0Vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D98857D00;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:44 +0200
Subject: [PATCH v2 12/35] platform/chrome: cros_typec_switch: skip the
 modes the EC isn't asked for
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
Message-Id: <20261226-ucsi-glink-altmode-v2-12-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1260;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=XQGOdvJ98xHgZovUR/Wfh8FDgSrXvSmI4+qd0dxnxyc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SWOS78nlV3uzu0MRiuDNxTGSMOaqff+1M9o
 npg2ues9H2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/ElgAKCRCLPIo+Aiko
 1RwbCACOdluUEJNeOrmsMocpet9eRnbgWwm/bPl7TI8UfTgLjIcKQhSAaq3TFvL8YOlmhU1rIt1
 66A+8NmkUVDETmg7rDKW84LOdTdUI0+eqkuMIE7s2s92wl0LyBgfQQr9eHqdFTaROrFqZtY+ugN
 9Pmb7QC2DmLCSF9SsnRIbkAGqk+02HBuZyhbQokgabz5x2QODDhqMImULbDb7JCrJG7IN1+iNFd
 G65KZtZUq8wr6lXk5b/sjJkU9qqbHdhvYqTq7I3nbhK95Lnz7a9KdUK/gyYX82nnXp5bPI7Qqtl
 wabcxV02nVcwMYDGk4B71L3H2DFwqsNhoap3t57xH/kDXa6f
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The switch maps only the safe, USB and DisplayPort states to the EC mux
flags and rejects the rest with -EOPNOTSUPP. A port driver configuring
the retimer for an accessory mode, USB4 or Thunderbolt fails before the
mux gets configured.

The kernel has never requested these modes from the EC: cros_ec_typec
doesn't pass them to the retimer, and the muxes ignore -EOPNOTSUPP.
Accept them without sending a request, leaving the EC as it is.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/platform/chrome/cros_typec_switch.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/chrome/cros_typec_switch.c b/drivers/platform/chrome/cros_typec_switch.c
index 81e2857ab452..69d7e1a89fa4 100644
--- a/drivers/platform/chrome/cros_typec_switch.c
+++ b/drivers/platform/chrome/cros_typec_switch.c
@@ -113,6 +113,10 @@ static int cros_typec_configure_mux(struct cros_typec_switch_data *sdata, int po
 	u8 mux_state;
 	int ret;
 
+	/* The EC has only been asked for the safe, USB and DisplayPort states */
+	if (mode >= TYPEC_STATE_MODAL && (!alt || alt->svid != USB_TYPEC_DP_SID))
+		return 0;
+
 	ret = cros_typec_get_mux_state(mode, alt);
 	if (ret < 0)
 		return ret;

-- 
2.47.3



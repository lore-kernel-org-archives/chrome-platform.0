Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292651;
	b=j3iBh0pIB2Ti9sif9A6UilDEb/W9ohP6UTSZtf4sQCEIXBPjeTSAUqdnWWKtfK9PFsu+
	 ZwSVGKqibSfC+v+P3YiO8uWX3wM6uhS5/fx4RmiS76R5p9ignFcTD/kLapX9MG2Td4f2Y
	 jOIwn6E6UiIta/hhZ5kruo6Ozrr5ZDHSCr3xOdb1oFV9WRZ1ql6Rjo5nx43aMyfpwgnXo
	 Ad/3fPP2zEaDlVJPaJlJtVmzrt4Ei9fAjvA3j43LF1M2sGylBFcaPVwGdg6ehzKhTTZTJ
	 tzybuhVbXNl2lVyXdS/6kPTbhawK18lf0g4F/NtmtcE1ecHyiVXGBooAYMFfA0YJ9ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292651;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zEc+ivLK+J1gzvqhNnJVxn2sNWYMNGcHXQBddue8izs=;
	b=VrDxt2QtqX+aqZuClK3P2u7jZnySKMQEdzbDqU93Jb9gEbZphYvPmpTkoVP51Q1hnDq9
	 soBEuHfKJB0s05P7t3w8nuavhOP2giDVW0skr2kKAmBU5WLvxEuceUBIwNKIJrGEG6JKa
	 Cupugn7P2zoSZuhCdLqCjo+UQo3kxf2zB9KW3zXJI0gwf5KIHu8ujey0KrkGUObsZm3yO
	 Yl8GnyR7PLhxNWuGqLoiOWc6ep2s68oLLuL+14yJ4w+6MpApWp81lCQo384/iV96iUmAI
	 iCI7BiUiNUEhd+4J2yjJuI3qYBcNifKDdsw4iogySf+AnIeJhU/t3FjAAU6ehyOMSag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QKMy/sfA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3A8606A68F;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKMy/sfA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292651;
	b=XIfn/Qmg2wmV5qKQP/OWgdVOX98h9gopo/HWTAvq9lD6ehkTVL98sqBnwE67aahRIztD
	 7+dORGeWOrkp4+1/amL4yG+aPi9uNUgxjGzeUpRjRTlxDOgspQcMelseJrIyHafW6szXj
	 /B6SRf8eEqcHCO28CTTZfJlwOtgIoqlQNJ2/92U6GXI63fUKWlFKWz3n1izu87kWXUWxM
	 iY2XTdzTZMI6HLRrEY0yoLGpav/NOdGGryIqXVJict6y6Sv5L+KsGCpmQJZi9E8S/XW3i
	 4lcdygCa8IfCmnGcUZ2l+ncYE9DskN/4IeJJFi3mJCyGLXk4/a2SCr8VhYtI3giqpJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292651;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zEc+ivLK+J1gzvqhNnJVxn2sNWYMNGcHXQBddue8izs=;
	b=Ioe1jkvv9IrdXus+BNv26gDAVRRkiZKLy9dhJ9ZpqFhJ5Co/Lxw/KdHOVeF7vW6bbxJb
	 N7Ia6iLAaJzklzcOE2SMkGzWnRXVQRIxzhqUUd8Z3NbEKfGcDVr1tN/isrx72KczCmz4+
	 aFAKP33mjOl6qV3b2t4ZluWAOLSupTFI7RljEn7iW9p1vPD8IZf90KDnHXGiabMBggMtG
	 uEG9G1xTl3EP+55xvwtuyI4/YQMIvOs2Hs8Tf1TCU5AE+6h0WStpQv/r73qKQfrG0/LdE
	 P71rpC/gdhAfW1mdbHUWVzO3rFJC8o365OiegdRywraniY/jrVjzjb5YgUsM4obMtjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4AA381F000D9;
	Sat, 26 Dec 2026 13:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292651;
	bh=zEc+ivLK+J1gzvqhNnJVxn2sNWYMNGcHXQBddue8izs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QKMy/sfAEXs+cJylAHGFoW3XdRZeuboQg8xcWJG6Wb+60SB2KTIOPH7iBct3F6Oys
	 4i/h2khZ5qYruwbHK33UVtlYnTjgFfikaeo5/lGLnh/ub6jiC3//HPqycu0KYDL6VL
	 V+5LINAzrpYt76F2QMZ9rfwrdoW002p5/gRBBDOqSTixYMSCOCuTsFXFzNx2t001bs
	 TskDzzUv18CFkJEnizo2aJpO9HjDaPLgoRNdyCuSXFtylWaEL2fgstOnMhsn1Qa2/a
	 Ntu7XE+4WFcnYr+jGWYpaBgM6/r5KxPpRPoBCmvk/D/+TF8WIXa2juOaSWXy1Stjle
	 cap4nTPSVZUQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C75E357CEE;
	Sat, 26 Dec 2026 13:44:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:38 +0200
Subject: [PATCH v2 06/35] usb: typec: ucsi: gaokun: leave the USB and safe
 states to the UCSI core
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
Message-Id: <20261226-ucsi-glink-altmode-v2-6-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1478;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EYiAhOeQjMhAgDx6EaEcVWc0XDGldBjWykSBQsPyqew=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SSvE6EgBcsJmHZGdMXNkk1WcDY2jwthJJny
 nS/2ZIgzSeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EkgAKCRCLPIo+Aiko
 1UdPB/9RWsTWi+uYtgl3e/zWu0cW8W+cG5TMPejFs78pMUlpoxWApZM8up5oe6bp29ASJolBNXm
 dq2qEjq4PJuz6n/Tahd7rvHoAFfJf+FXvef1m3yifTRZM/ciHmRpfO7vKkfFub8g3BoaL7EOrFE
 pf5D2kd5zKMq+Mc3FZor8G1eXA0ie9e4ctaKxAmI1Ep0slNknTLL0/TjVk5S6og74HHOOm/par4
 OXleCg2vLxp5PtjvJSj9ssKgzdHCd8WZTCifAB0wQPROUFAuRWsjN+HXW35quK36wdO0X7Kv0m2
 LDN/GYCoe+DW6zozGvQJZvfisCp7XN1God4LT4MxmMhnkKwB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The glue programs the mux on every EC USB event, including the plain USB
and the disconnected states. The UCSI core sets the same mux from the
connector status, including the accessory modes, which the EC doesn't
report. Whichever runs last wins, so an EC event handled after the
partner change can switch an audio accessory back to USB.

Only program the mux for DisplayPort and leave the other states to the
UCSI core.

Fixes: 1c2b66a7d725 ("usb: ucsi: huawei_gaokun: support mode switching")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index 6a9d50c1c11f..dfa57e78266a 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -322,9 +322,11 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
 		return;
 	}
 
-	ret = typec_mux_set(port->typec_mux, &port->state);
-	if (ret)
-		dev_err(uec->dev, "failed to set mux %d\n", ret);
+	if (port->svid == USB_TYPEC_DP_SID) {
+		ret = typec_mux_set(port->typec_mux, &port->state);
+		if (ret)
+			dev_err(uec->dev, "failed to set mux %d\n", ret);
+	}
 
 	/* UCSI callback .connector_status() have set orientation */
 	if (port->bridge && port->svid == USB_TYPEC_DP_SID)

-- 
2.47.3



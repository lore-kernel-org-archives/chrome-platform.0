Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292650;
	b=e0rh7H4l/xpsfxA9Ys8ajL+PDaM/P2nc1GkjZqN6g6xx/Uh0ECDii2foBXsSxEDar+CS
	 sK15GzSCHndSr1587qY0UjI737/LTJHCrI051jmfckCoTMtOrhG1LtRfz1fvV27FiOkMC
	 9B8Kbq18vWBL9ugSExKUz8aEuSiHSXsw4f480Rz7aMw1lJIjcOOxcGvTCpN7Ztcjn52Da
	 L7J0f+YiLj1/sGRYnH2JcOd/9AXHtZJdQtcoSnVtAK45qgY6K/2ROuHhzaw5PL9M6sxAg
	 0sLNc99Uj9QHlPhEEAF/kWbZZGm4k4aINeQ3m7ivQcN9OFwbal2jFGQ2OP0xwPSHiIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bs00vPMxYs3wxxae1pJ00Gze1r5nz7oGIkF/9S//ZgY=;
	b=xGbNdzvjNCV4pVMlhAVO7AzF6wD55PB0l1gZXbXtcBHy072vagjatPyJGgZ1uTVtXYvM
	 zj/XOO6eRDaQJad4WtDdtLUXej7F0M7dtBKlRLTz5mrxJZj+vETbpWQaWjYN/lbFgXX+e
	 bJZy5WTZy0jqcHBk6qJhSTVI4BlvRtKlQqMNWFKsS8tejLS7Pb4wYiqNRbws+J2hcGaKt
	 Kjl36oL0kNts+igWaPiZdNg1vc/iKos/v617z3Ff2Qjzmcl3gufqWrw8CfMvKSECPMad5
	 taOCVH9ba7dhxM2merarspL6CsEgv0X1SNz9cGXpIFWSRJcVkO2en7YJps15l1NMzYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIBmZ4ls;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED463606A31A;
	Sat, 26 Dec 2026 13:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIBmZ4ls
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292649;
	b=rjcW9UEqUdo917kDsB7W3yjCL9EZ7SXpQTf2Z3Pv3/REChVLAAoLCnwzgWTY9xjqIYTF
	 QlywzalSOJYPXvgXZ81g+BSp1QeA7SIfIYgYJ3VHnyBkm5NDJ5bSXeqEbWVxuIzf856TI
	 waLC9JO6yYpMMcs/Hv7jWGNKfT4xwvSjezKP194MF0jGY6ePINWo5jy4pSaQnz3cwPgx0
	 SkvRAFfEiRqDRSnyCs25AJCsU5nzqwJZUIpP/im4LXCEMIiQJg+bzZ9XRkOqnwO6nWKWx
	 r3eOplHEt92Z5cIGf0OiuR7gub+2xtkQkmcYQx5DFTPSceQLtx5/DJ0zhbJlGkXuXVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292649;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bs00vPMxYs3wxxae1pJ00Gze1r5nz7oGIkF/9S//ZgY=;
	b=ZKK6Ruro4WEukGeBHOxWXeCMOrlo8NT7Q2/T0gx/COfjPDq5zJEmxUYJ9m/cFRehg0FE
	 ZjEPsbsQAvO7M5Ev+y3LSkkvDz8uzMAk3rC0y/bWjb4AMDwDb9XDQFYUrLZoveedYOb2M
	 1tGfwmNBkNSGAC2Zl3D6GLudRdFTTUweXx4BBocbtOU9PoXKAg2As1tjWJ7N/uNvG09T8
	 5IEASReOnQwvIlqyZErhSAHhrmTXOEkB5cFjKZc5MOfAJTsCfShPfyKxb5ubAxUfTkIcx
	 iaQEGxMWDqzQLls+Wi6xJere+uhOZoGDg1K+u6RUVSLww4w98H7VeuY7J6ItufZO+cA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F35A81F000DB;
	Sat, 26 Dec 2026 13:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292649;
	bh=bs00vPMxYs3wxxae1pJ00Gze1r5nz7oGIkF/9S//ZgY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nIBmZ4lsKpMxpSOgyx667xDnDlM+7WntQ/UqmqalYX/F58GPDo9Lb98+zRhMGrXiW
	 yohrtPGgFtuVZ4huxjNwZu4j3m3NeNnJDtxKZXCJFZR574Jr8yzL6uia4DBXLVDQZ9
	 0WLANOOKJO8GDThK1N9fwxhhR7Bv7rcuU2mvE1wZUnrQVnu08xKJBWaMPYEdbTbPdO
	 4e+/u0SE7+aWysKejdmE5LDV1haWsKJ1ioKnJQ2VjAmFNwsr5P6aGbbYpzI7LzDj8Z
	 eZxpqh+1lyhwSR0/4j3uSTWAqed3ewVQ8xdVrepxzcPV0HXijMZiFKJ5hUxTDOc2rX
	 p12QP/77HJvNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 793D057CD2;
	Sat, 26 Dec 2026 13:44:08 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:33 +0200
Subject: [PATCH v2 01/35] usb: typec: altmodes/displayport: set the mux
 before signalling HPD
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
Message-Id: <20261226-ucsi-glink-altmode-v2-1-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1624;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=OWOpRedAE+zZds7F05xLlHR7mJ59j3799HSJlzrbnfs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SOGta+JneN8WeVSCJIfvHaAMvdgobpiqNOG
 yirCswkPP2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EjgAKCRCLPIo+Aiko
 1TBRB/4lHNnRBjAfV/7T08f0gS0Jlt4GI7BJX7yNKuUCRWE4tgNzOzc4Jy+t4VDMv6ccFQxCSgi
 ytmk4g/Jj+E/eZl5xBktgpr4yHxUjqQQQ0S/3lvbQuRnAXb73HtcST5tsSoHPG8mm4UL15QTcAC
 7WtKaj+dDYGutNHvho8P57DznIVt1VvSDo7gxdYiQ8gPOJs3ePATOcxZMCnW/LI4lKCkNglNAXT
 c4iT3nG4IdKjAgBHu1IMkhifshmqplRqOPKcuE0j/qUESC60cG8oi6kDdw0lp8QAZpA41d2D5DC
 fRjUiQtrbAzlaN+DQOZtUCtO/qEgMtI+gLRKe8RUVrX6XpAE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

If the HPD is already high in the status that leads to the first
configuration, the HPD event is sent once the configuration is
acknowledged, but before the mux is switched to the new pin assignment.
The DisplayPort controller starts the AUX transactions right away and
they fail until the mux catches up, so the sink is not detected.

Notify the mux first and signal HPD afterwards.

Fixes: 5a5ccd61cfd7 ("usb: typec: altmodes/displayport: Signal hpd when configuring pin assignment")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/altmodes/displayport.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/altmodes/displayport.c b/drivers/usb/typec/altmodes/displayport.c
index 0b4ed1d41f2b..7708a3dddd28 100644
--- a/drivers/usb/typec/altmodes/displayport.c
+++ b/drivers/usb/typec/altmodes/displayport.c
@@ -203,8 +203,13 @@ static int dp_altmode_status_update(struct dp_altmode *dp)
 
 static int dp_altmode_configured(struct dp_altmode *dp)
 {
+	int ret;
+
 	sysfs_notify(&dp->alt->dev.kobj, "displayport", "configuration");
 	sysfs_notify(&dp->alt->dev.kobj, "displayport", "pin_assignment");
+
+	ret = dp_altmode_notify(dp);
+
 	/*
 	 * If the DFP_D/UFP_D sends a change in HPD when first notifying the
 	 * DisplayPort driver that it is connected, then we wait until
@@ -222,7 +227,7 @@ static int dp_altmode_configured(struct dp_altmode *dp)
 		}
 	}
 
-	return dp_altmode_notify(dp);
+	return ret;
 }
 
 static int dp_altmode_configure_vdm(struct dp_altmode *dp, u32 conf)

-- 
2.47.3



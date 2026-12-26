Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292652;
	b=Hwg0EmIqpgA0dHznwa3lkgIIpeSKhR/0tNv2u/F9z5ebkAR6wVM3NkgMkus0g4wkjHNJ
	 1Xq8RUK8kxX85r3IPEvVk0F0o0oZiTM4Ob4f4ZeOVswrVYr1e8I5+UkNFiEVKjOmowaDX
	 53PIvbnqJW87G01v8vlQB+fmWauRC/6zOpQzPKvcNoroGueWlJgN0xdc7pdetpBmXcWQN
	 284NNQg7i1OTMaJOnKkTnSQdCPgc+cVKzIzw4duKcM9ftjE348u08FDFHKaQtRdVAWEgT
	 400tLjDWK+8Xhsu5Cq+kHPPmd0fXGgcoSDp4vdWVYeo+1cjGErYqSdiwd5beScit1qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292652;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bJC3A1vR0zSXO9owHLYpQg23KKZV3jQma3SkdWNjjD0=;
	b=yeKlEUseLjv3FW5xs/8OF49O6MFLoCwZGKYxbHf9kVBWdispfnRJoLtdWHWJLWlmjug6
	 VQgOCzTroFTF/0MZ8YgGzg8dSOW3d9QRTbQEU4K1yiMl1S2PFfOiE3mmyheN8sK1PRO8X
	 TyU1KrrWZPitQUntWJHb2tS4jsKMK6AB5hF06RrUrFZGconj4Z068xS9DiwTCuIdsiTsV
	 0m24iyAUZTFasOUwORIkl4HEYpT4DTH17b9mTfVPaqML8RAZsx26cWott2KTEsxQp2OMu
	 7qpYdjAaLjNcNpx/Ad6Sg19WXXiwain4lpLU+xyD1i4eWHMzWSzkQ87yiJzd1oMvllg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQBoh6Bk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD1A606A687;
	Sat, 26 Dec 2026 13:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQBoh6Bk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292652;
	b=OkCzjPDZ7knJ6u4BNNF4vVU6TiECota8cbVihzTWV/LeosNvca6UQAJ0rqYGKX//Lm5P
	 T6lIv7Ks5FTK4pbCu8hSbtm0TBX0WAXgpbKV2pjTfNBQFAQ5wTmw4ExEyNIHU7qo1IgwT
	 kQU6UZ84MtmQKvA3aXA26FV8SUTxZdxCqFKWagpSLyPBnrhgyAR7K4a9eJ2t6EQW7rU3a
	 XqUNJFClgbIzWUQLShSvxM6azwEfyYkdrUsmjt3YngsWHxFqZ8Vbee4k466ezr+/rFI4O
	 9cj0hBWSQvH2+Mj/64hO/FzEMXEHwut14bZYGHeL55hknVY+CsrTYi5yGajk5RtHBAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292652;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bJC3A1vR0zSXO9owHLYpQg23KKZV3jQma3SkdWNjjD0=;
	b=aEyu44sZEsXeWWMfJ1osTqSj5Ang79Q4Hg9bAB8wYzcgMcAZrdbZ6qavL83VSDVxTzqv
	 UAwGD/F9Qwk3f+sfR2dvOjq/LSQ3CY9h8GulKJ1QSLBGh4mHCyqaNgv6sk76c0qPB2Wux
	 CrxO3hwwHIlG1x7qxIOC6KVnmpmTNQyPT4CwsPd7nkZEAm0eMOoGbgs6joVbcwcdVwjGE
	 YLno6y+iyfORqCA+2a8//ImrMCt+zYG8+4YUiSZQUFdjp9wGdD/e3QV2+GKorZ07czUI6
	 LliYjh3JQafgeBu1OeB51ARlD4sQB+0TJiAOeuFgxsEbw8h7GEIb8iJVJ9tER5q75Mw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1265C1F000DE;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292652;
	bh=bJC3A1vR0zSXO9owHLYpQg23KKZV3jQma3SkdWNjjD0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iQBoh6Bk/awg25vUGa91Wyx7oCa/T4gVaGjo2TdytAj5EpkfSLUO2BPqyZYYdKPo8
	 EJeXZaYMc/nhJWCSl+BAC1BpwFjc9b+MgTvYTK0TdB00NUixK871YafSJ3OsE91Zhw
	 iNdDNleAEqnB5AKr65PNjMn5zkx/fuKdcaIC6QpIBH4IYOnb4JZoFT7NbD7l0GmvMw
	 3ccKO+5CIUO1/7fNIM99O6PPdLxDtrIhFIY2Uazl4UEovPC0uEusg52axJHyVN+cNn
	 d5rw1yg9dJMQs9lUoCAsvqU7/n6YkhI7UjPTlXiqluQ7wvHh3IQwiCmNah927loE7v
	 NwRTeMqS65/TQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9233657CF8;
	Sat, 26 Dec 2026 13:44:10 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:41 +0200
Subject: [PATCH v2 09/35] usb: typec: mux: ps883x: handle the audio and
 debug accessory modes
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
Message-Id: <20261226-ucsi-glink-altmode-v2-9-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1131;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=fzmsIeSzdDxpgawMHxeRWavelfHOthqSF7JAnqQt5oM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SUHhPCHASngZeumaxrpZevXCN/OD6iLwST3
 UoyxK33BCyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/ElAAKCRCLPIo+Aiko
 1T/LCACZyVrwmL1iJ/Tm1IipCiScGXYmoDG4keHLsNEsGIasqhmdf+70q+5L7tFxmJcjvlYRQwp
 oyTcSiJrocE3PYjzyQd8LWuPBceZFkOvAoy3KmjpTQkrQ61QLOWydVmegXvw9jhhsajpbp+XJeN
 dOnRvFqDGSRgCpKnOoZ0xt+nuX9oRQ/Im3ueZKX/s7XS1x6g2rTZlICWLgGA26irlQ9uM4C0/OC
 EIeH8f8J4/OY9c0r0iUp2PucSIzlnZaXhn8kvIUefBv7fIAi7bVilVmYiPzk2Xjs5hLuMt+N7UM
 ynisYXc007g4766kCEnuUlkI9reGAgJUQaxIWtHPCfcK1ZWx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The retimer rejects the audio and debug accessory modes with -EOPNOTSUPP.
The port drivers set them with typec_set_mode(), so once it configures the
retimers as well, setting them fails before the port mux, such as an audio
switch, gets configured.

The retimer has no configuration for either mode: the audio accessory
only uses the USB 2.0 pins, which don't go through it, and the debug
accessory signals are up to the accessory. Reset it, as for USB 2.0.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/mux/ps883x.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 66072a08d3bd..7dcfe617090b 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -283,6 +283,8 @@ static int ps883x_set(struct ps883x_retimer *retimer, struct typec_retimer_state
 			break;
 		/* USB2 pins don't even go through this chip */
 		case TYPEC_MODE_USB2:
+		case TYPEC_MODE_AUDIO:
+		case TYPEC_MODE_DEBUG:
 			reset = true;
 			break;
 		case TYPEC_STATE_USB:

-- 
2.47.3



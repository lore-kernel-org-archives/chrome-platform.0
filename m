Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292650;
	b=UWtyhcfbrSXfts04mNsSBTFkXZkp5oKcm/Hxme8JzumJhHg6k5uxo9Bcp1e4Y5LZ8gY+
	 Xt8LJQEPewyVzg7MRaYA5HWjCHru5kUf/FO0xs33lZS1zPYxD+29kKL8MpL6u1w7P5kTW
	 8RORobsFX2K3B02QcVGvQCuK7De3uhTLps7REkpQMvvGMWpiRJOGu+I2msiAfoIk7qNgZ
	 NrKrndSYHAR5qSdGfCHFxVw7kmvjPxbJVT8nA0KYb32EBAUFlauXQdoEHdaMjM3FKWBwu
	 ZfLqu5s9hTqNoGvuvSTRPAe6FjCwSubKHndqRYHXJlmH7nrT7sw+zraX2YKiFNo90CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UJmwlPfxY6CCEre4Azicd8438n/4ewQ0Npn2gUKbgn4=;
	b=Rlq8ZNGYLzYmYA/XOEJglyyGjMptch7pvUWewMnO7bQsODTrooFoUd/jPQaslwq7pJ4V
	 I/juNnEgU91KY4AtJxRxbHwS8ObsEAYItLzhpbLpTptscqffCXbs35iaAzVY7Fdi3aEK9
	 Mckk7RH8eZvtjy0Q5r8BlAj0mTF/562S435BTvsb8PrY1J/ANFveRct7Ru3ivdkyndHCg
	 msBHkcqpuOSwHzIo0f+x3JA8JcOLdfJhbaW8YEPAApoFh5sm5LZehd5Hd/vC8JhAbF3yI
	 5ApHL4IhZJIroPKyWBbtRTV+6LVUIrFpc/MvInkZrEnOX1Fa4gRsx48stmr9WWvXf5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkJBlcww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFD2606A331;
	Sat, 26 Dec 2026 13:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkJBlcww
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292650;
	b=ku0JF1iHzId7BKg0KPIBTm0elGsv+hRe36Qra4domZyohS+8G9FFiUldxnUP44wDPffI
	 pObjv+OZ+pYqpZZlgfz6UU3oB7WDa345MA/f6j0MoraXv3dOT+/r1lJl2WytBirg5ebf0
	 fpwTzZbv3X+s6PdvUKw0Qvo33zig2oHvhLGp+D/H3CFylXY3RVkpikcuMQd6Cs4aPoBq7
	 jjcNv9e35YFPftvFp7PQVLgSUy+T74B0EuX4EK+j15g8HAQdJHi1/qVp3nk9H+52BrHd2
	 rsreA2ThDvJWiafxe6liI2HFEDqyRZILUvJ2DSzB5rWHSaYI7Gvq6R3I7m32kqSvpQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UJmwlPfxY6CCEre4Azicd8438n/4ewQ0Npn2gUKbgn4=;
	b=2Mv7O9pLj/70UHw1j7fG4vnOx6qwWCQ388zofri+8mK/msIsdMWTXfiX2k4ARa96HRcW
	 rWiMVUWIlEamC4JYFDy6Xq2aZ1bq38YP/8e7tCEfH2pMTN8cIdyyGQh8oyCAf28IKmmxl
	 4iy4e3XLGL6YDk5PYid5vA5DQoAjMitQsHV8jWRwG1AeFUtmXuqZzUA38GzUwHPSW6Qhb
	 j6Fv46Sd2AnCpVSMI0o6ZeWh+6O29EDSBB/YaVPJ1vQxoYyLX/cv84TfpEEO2NrFkVdiR
	 BRnyNwkw5I+q79iSJbIMy5n8NI5lsCtamVzDQm568qVWYSiTbSk4CDLaXWoxm9d4l6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 40C2F1F000DC;
	Sat, 26 Dec 2026 13:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292650;
	bh=UJmwlPfxY6CCEre4Azicd8438n/4ewQ0Npn2gUKbgn4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VkJBlcww/I/oNyrfr99HgXkV40RIaisBagMHqTm3bNkZFqrjQdbKrITDWRXvs5YS+
	 9g3/FVMMBwckMlQjs0F9pK/4fh93BLVPMnloBos5BsVJLzKebzdMILraAT0D6bXsVn
	 1hUoQJufwvMlmm39F17pitLggp+1/OWivxdAoiBjMFFoMQVF1Q9vtzhYAVExSR4F4Y
	 YlAJnizUBZDzcT2ThB4XE+CfkllIgPS5z+lo1IS0tP2cx/2RxgcxkbNmbYzYLGzJvz
	 sVOJP1Arhnf6Y4kQpxsZhVLA3bLKZ5kBJ+xmDN3usxL6TeAbrucq/z6nURIE2fRQYv
	 WegTMICaKC5lQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BAA5D57CDE;
	Sat, 26 Dec 2026 13:44:08 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:34 +0200
Subject: [PATCH v2 02/35] usb: typec: altmodes/displayport: don't enter a
 mode that is already active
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
Message-Id: <20261226-ucsi-glink-altmode-v2-2-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1609;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=eNkTuKUvcE/o7ajpBHXSkoGBRjMYOKKkJ6Ea+hdvzNg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SPGOYOSmjc+DD4VTmfubCUF+d7SCyC4f/Yd
 OI640hj5iyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EjwAKCRCLPIo+Aiko
 1dauB/9p04Vf10Y37ASMlQI3aNcipimFN5mh1gEzz69U7TLN02pQyYV1eAre4wAYqDs+uiLhJKl
 m+vxadeYfcQdYX8Zy3gLEZWKmwohRI+lXSS+DUL3BULU7259dNN0sjqTzqND3ciVHXAM7D1MX8k
 sjl5+itwDEKpg2Dppfzsl/XprnZutmc83/4xdBhFsXEubexyT+QF2veZMGheXIk/gmaJs48j56B
 CScDoV7QhgH27bhkfixg2+7rW9+z7CQuVMEjwIKmc6yNhvXzcL+xJFMHbplBuQYblts96yl/mOP
 ZNlcVWef7pML5ZCD8trp3+iUlamNVMM+QyCgI7qjHEymbSSb
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

When the PD controller enters alternate modes on its own, the port
driver marks the partner mode active as soon as it learns about it.
UCSI does it right after registering the partner modes, cros_ec_typec
on the mux event from the EC. If typec_displayport is a module, it is
loaded from the uevent of the new partner mode, so it gets bound to a
mode that is already active.

The driver then starts by entering the mode again.
typec_altmode_enter() returns early for an active mode, so no Enter Mode
ACK ever arrives, and the driver never sends the Status Update and the
Configure commands. The mux is not set up and HPD is never signalled.

Start with the Status Update if the mode is already active.

Fixes: 0e3bb7d6894d ("usb: typec: Add driver for DisplayPort alternate mode")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/altmodes/displayport.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/altmodes/displayport.c b/drivers/usb/typec/altmodes/displayport.c
index 7708a3dddd28..0e05df9424ec 100644
--- a/drivers/usb/typec/altmodes/displayport.c
+++ b/drivers/usb/typec/altmodes/displayport.c
@@ -844,7 +844,10 @@ int dp_altmode_probe(struct typec_altmode *alt)
 		return 0;
 
 	typec_altmode_set_ops(alt, &dp_altmode_ops);
-	if (!alt->mode_selection) {
+	if (alt->active) {
+		dp->state = DP_STATE_UPDATE;
+		schedule_work(&dp->work);
+	} else if (!alt->mode_selection) {
 		dp->state = plug ? DP_STATE_ENTER_PRIME : DP_STATE_ENTER;
 		schedule_work(&dp->work);
 	}

-- 
2.47.3



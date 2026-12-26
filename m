Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292651;
	b=Ajllw2eIzu2l7J/vgIf8J674F8IvDktEySnZMIa15rgEOl9UsO7vNiJFo7S4oEGlRln2
	 XZU81/5QQ643zy4CMWsO30rHEoMj0761tnoPFb6OuzqxS1HAmQ3DJP9QmoWGer2WKmDpI
	 oK/tjPvNQmLrr2sMP50FGoDGxMGMMR0Xy4xncn+jUf8Cw7APDFId12Sd/Jh6klBmz/qog
	 yFw5Jqq6ijbyPCNnG+56q6UABJmdKbwD7Kv6r4bzjD6Y9XyuvlqdVYqh1Jm0anAW9LHZI
	 chbw0852Os3idhlso12rTe79qdDuisb/Is64B299LCtTfc5JWdTAV+m+2NWuao9VyaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292651;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+pVycnhFNruA3hn9JDFkZFU0F/vtoS/4PeiYFS65LKM=;
	b=IlLaOAjAy5AsMNZtIlI9cR5r5RX2LsAjD/t7qv+JXWEQBt6huY/AIuqCK0H6oo6Q0LaN
	 9FUVof5T10WWR8/CJ+xLlLSC1r/WVs9g8nU+/uXO2Sge8PRGzEdSFkQVGfeCmIl41XigE
	 gWJ4EvU7rbxTnFC4wqjsA6XiM9omwSfo9Kb+zgoYjXLMgyptxOQuDu+ULEiJ1BD/EcbVR
	 D/0/uWN+7YJdIQAgSksrMG5uLTAfytKGgzIOtiHDt8N5COz0iCYkT8CVlRRG9AvH/KFFb
	 FLbWvQwFM/1U6lBNjTPr7qR/koa/RmEAaNFQ0nTs5kW2eMD7+pxq/od1+b6dTpjenwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEztC8nx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2150D606A68E;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEztC8nx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292650;
	b=SmGcE6uJV6/A/D/vSLR6QVqnUKO+PMzPB5E2WB2D70axODzeWvLhhN67/hOfYEWXwqli
	 Las+fkUxTCJJHSQQKjQY+1pemGfywcmapXkUnIfbScj5BbqVJ9+X0VkR8xu/KOkKAOKDD
	 zOPjM0aSMkz5k+OGm3miOxR3BluGo61sEZDXzwdF9CybK4BH+fxml7tYPwKiOszCY4jtf
	 zg+kwU29R/YAVTCociMLK+YDhKqdrfLD28SrSbqCad4d1LDE9NabaGRgNS1I5pGSAi9Lh
	 RAX5qWYdFpP+6alYGeXVSYEcOv2DkGRucCqrP21XxnXxws+nVW7Ly71tbok0SlUpn3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+pVycnhFNruA3hn9JDFkZFU0F/vtoS/4PeiYFS65LKM=;
	b=1o+Q7C6vlIFPFPmFopXu7xxIKsUPBOIRBL84lKrgDNE9SW7IwHuAZrTyo0ATRzdVBmbA
	 9v2p8IrxtXHFzUf7e5KL8AXD2jOMGqzzv+gexGHP4qBt2dKicCHg7K4upvPFX1ENJyhOz
	 Sbth1X8i/s4R3eTSwUzylL1+WkWEDou8cEJ2KCQDDA15VVzBBqjEL5F4egpokfPk2uajG
	 3NgjN5kF8p9OAYnPYcKxIDq4zoB1Xfqy09PFxeTP6npSynjj1+Bma8zPZ0TQ5LxvGQV1u
	 PjV101k5z8egQPotxYTTi2d/MUw8l7vIUCXwrYsv+d2s6DRrSxVkx4T2IuGV/GyrIHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 206ED1F000DB;
	Sat, 26 Dec 2026 13:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292650;
	bh=+pVycnhFNruA3hn9JDFkZFU0F/vtoS/4PeiYFS65LKM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KEztC8nx6R6o0xOph53VFdqv8jRUsk1BgCvwWgCjXNxX7Y9fplJO71QAo+G6wE9+T
	 VMWDeZvi1NgZgi/R5jgYlBvTbcBeF4nCMnQSSNHXmhtzHlH04WfAozQoFbqdD8EZKY
	 J3H1N6HHrAIHZcFXqBV34v/4TJvt+TRm5IzAVv2BlKte06nUgstJqufkRu8wzkABxB
	 bNIF3pMfinS5wU0dhFRG69nCwngLLspqfaX4xfOhaCjfFJLQkHbJcptwSqi6SF/++T
	 rsXc5hmhNCtdUKYF40JIpe6RHcPxhLOj5PKc7Hf57CaPnspQA1aLy/mLMYdV0RclGm
	 T/vXdfz693FbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87ADC57CEA;
	Sat, 26 Dec 2026 13:44:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:37 +0200
Subject: [PATCH v2 05/35] usb: typec: ucsi: displayport: let a rebound
 driver configure the mode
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
Message-Id: <20261226-ucsi-glink-altmode-v2-5-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1644;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/MFrFRL6MGdGxIO18EqGKsFpVGzrkF56LChcjT2wUd4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SR5GPDzrfzJADJFCnwzBmema6X8zrWPQX8R
 awor/icGpiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EkQAKCRCLPIo+Aiko
 1es5B/9Jg7WCTvDu0YWZarjyeTUErUG3MxCSdsBHSWUZcZvBxuypdcAD3p2xMUCUj/lpaA7CVsE
 1i3Vriwr68rEmiMmYGZndHtuTE0Voi2mBToYRPUiea7Ol9AtNw8p8mf18abThke2Eg0GCnDTEE1
 somjb6p9cLnEObNm85ZjOx3KR9xJry9zItwfl59ibF5agjsq0jNqbL6CEbV0TAKgZIFSyFvLvX5
 +vkTGy9fZEW++Jo5NS2ILXOIQoy/20fk8PgJX7SyRuSKrSWoHi+F2SVkfKLWCE9lxKUMe+U+0iL
 0tlEDIC+zbSa8gpN3XYoh2gbluMhjbQLFffOAE5m4H68ZwPg
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Without alternate mode override, the mode can only be entered and
configured once. When the DisplayPort alternate mode driver is unbound,
the typec bus marks the partner mode inactive and moves the mux to the
safe state, but the port mode stays initialized. Once the driver is
bound again its Enter Mode is refused, and the display stays off until
the partner is reconnected.

The Enter Mode only reaches the port for an inactive partner mode, so an
initialized port mode means that the driver is starting over. Let it
enter and configure the mode again.

Fixes: af8622f6a585 ("usb: typec: ucsi: Support for DisplayPort alt mode")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/displayport.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/typec/ucsi/displayport.c b/drivers/usb/typec/ucsi/displayport.c
index 2111c7f70a6f..4f2fc9b07e6d 100644
--- a/drivers/usb/typec/ucsi/displayport.c
+++ b/drivers/usb/typec/ucsi/displayport.c
@@ -57,13 +57,10 @@ static int ucsi_displayport_enter(struct typec_altmode *alt, u32 *vdo)
 	if (!ucsi_con_mutex_lock(dp->con))
 		return -ENOTCONN;
 
+	/* A newly bound alternate mode driver starts over */
 	if (!dp->override && dp->initialized) {
-		const struct typec_altmode *p = typec_altmode_get_partner(alt);
-
-		dev_warn(&p->dev,
-			 "firmware doesn't support alternate mode overriding\n");
-		ret = -EOPNOTSUPP;
-		goto err_unlock;
+		dp->initialized = false;
+		dp->data.conf = 0;
 	}
 
 	command = UCSI_GET_CURRENT_CAM | UCSI_CONNECTOR_NUMBER(dp->con->num);

-- 
2.47.3



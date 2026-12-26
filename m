Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292654;
	b=jJOOmLgkqd9gFx3oIKAk1wEE7rcoSmwtCgQfbTaHM3VJnIm1uVpSoN2ZkrNpHjrbBfb3
	 82ttLwCuItNsmzkH/WQ4agYAXQEmncpxrZD2H5fGZu1OVytU1ClygApiL/tW9G7eRNfXA
	 S9Xxtj6ldfJL2Cw+f5X6WtcqCQpxfbNEHTaaoDXcBtdWzNpcAgI82bHO3b+eiRO3tRtoQ
	 JzFXtQHTRDYWP3YN0cfZfuvJ6Iys9fRTEWSSAE8GINfFfVH92EHRUEmU1Yi4av/GLFtO0
	 nbMvbE1yRxPPLdFMTXvbshLY83dpfmj1NHQT3QQpgzzF0Nz/40aS9YVi5u2G9kMb+nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292654;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j3tmUOKD4a9FEEqIjOH3j1Iy2v+lL8J93YczxLC2vyk=;
	b=m3usDzet1B74739RO/9QjGNe2cd91qRuOQuiNiYFQIJaXJXtPT7Ihx5EbEl45sAHsxE4
	 mCzPyFVhL/0sMNoddFcqtoVYWAx6WlOpxtxXRRpK69UmvFiZB5M9r06EQpRLFgm44kg2B
	 Agj95Tpbdy9ipBTczQ6xes2pAi4/sbGH9knGU3n/aMCRFy12pIZoCIyBNueAajWaX9HxT
	 Refj2JiLXE8U2d5zHimsKh/2AcnJ+bdVGuRHtmxcEeyiMv4cQaHWMYsjNPTyuLj7x8guH
	 zNR+1JXzHuBQ/L4tp69hgbxuNuTwpLQbK8UfjPGbDTa0Z3+AhyZBGEbSCXMYlGf02iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbvRS3jj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BB260A260A;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbvRS3jj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292653;
	b=en6/RoAnqjwHGG//II+cGjnZJjFkdo4dEY3+klfw0ho1KiuUGtO97PU47GqfknM8gSYy
	 vZhjcc5ais4Ny8TSGLPc5qAACdGK9kKXo6SJDIZKiNBdFIxcwFw6nWYS9QAQ2j2u9FVdp
	 QpeYUKcnch/aNvFV5J1+sGDbTUlz3cvb/seEtExQFKdW24DwGy/dOjl4dkln15+wOkLjR
	 IzkhW3izU0FyGOurtqFQfpM3OC+hVqaCe80s0MCkX06a3fOP14rYHsdqy9AyCBE8Ztsfv
	 DTOiaFfOiWv0x4AA7JHzF0XhcpmNiew53kJ5ka9NKeIi+MjcoEPi82jRnZ3mFPigbYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292653;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j3tmUOKD4a9FEEqIjOH3j1Iy2v+lL8J93YczxLC2vyk=;
	b=w9IEtCMiAu4TU2ohDZaq1pDDNAWAShlw+g9bPjamoLspL5rYMPWxVj7syMUDr2UMXW1+
	 2KPwnpLBK1JAiQZXAq7smoCtJEHhWIFjP18yCS82AB+Oa34TFZFTz3ivu98soXaMx7nQE
	 ficJO/ogcYnwqyQAAJImhd/R8JrOXR7zeosTTL8HoLxkVuvbKboFQV4s7ommtNQoRHjve
	 85uhPspxB5aesCEaiAwNYCUyYOH9dIxsNktB5uOgFKyP7/QbT5vN1G/5pRZBjXMI/Dk8C
	 9uRXp+uv41G4rfT4YY148rp6YhkU2Hagx7sG2iRB7PR/Xx5B+XAAd1xo/KgVE9n9i7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 72C5F1F000DD;
	Sat, 26 Dec 2026 13:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292653;
	bh=j3tmUOKD4a9FEEqIjOH3j1Iy2v+lL8J93YczxLC2vyk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SbvRS3jjurgQ6uCm2sCtlxIF77B9CkOskDjCJ8aq8Znh59lnf+tY2+UAgXkd5szAR
	 knTVt6ey3Eu0/kf9UKWR5AXpHx71mmBfr2pqzUCVhW6fsHxozctOW6N25ohcJnVLs1
	 6WU6SIyF2A1jvckAIq7PVuzxAfluBexKh+dnkXTNE5Usjq1FyWRIPkq1gYYVcNP65n
	 PraSe5NKUp93wLwGCEBKLBRtxlmrAgVsIVsDXhD0M+rkszFcBhwhJMzmQIpvUgAjSn
	 g0Tjej5JAv4bwtCVeTcTiJwcgKZ4OIIaxsxONkZ3RN5Nr3lkqnTWvA/cPTl9t5i98e
	 PZru779K7pSqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBF0E57D07;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:46 +0200
Subject: [PATCH v2 14/35] usb: typec: altmodes/displayport: reconfigure
 when the pin assignment goes away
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
Message-Id: <20261226-ucsi-glink-altmode-v2-14-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4584;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=i/SqTBzejtQBM8s25oB7myDUH6kAC1REXplvJwAvDWs=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsvxJej1lE9tB1BOyBnDJagCKRBmtWTnSL67ldnbAUTNV74b
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrL8SXAAoJEIs8ij4CKSjVjwEIAI2u
 pUd3UcV/BqWVSzaTOguDk1dbiXiJzvWGpsYCyaujZjgllT/fBnDcEwqOSHXjF6mAIfB4pfUcz0y
 sQCZrv/bFEreAuZdhfyH6h8u+DijJouzk403bwHPC6Il/vTh/pMeNr6z55PdWejF/7axxLFsq3l
 P3D+LOFYYLti28z4Z0BmFkCoJFODAZ7391Hhn4nLrE5jDuo/9DK4kl3wwJkH91pq+Cq/JAiGjzQ
 Rl1p0TZTHeCuJ/8QSr5tB35WbA/3BhffMh0K6ekfuC5YQo7Mo9FH2fvvyw+ZN/o7cph8AcuYAtO
 jgwkWTAv7OeG6CCDGH0z+rmTa348i0tMZaraJ2o=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The pin assignment is only selected when the mode is configured for the
first time or when the connection changes. If the port can no longer
use the configured pin assignment, as with a PPM switching the pin
assignment on its own, a following Attention only updates the HPD
state and the connector stays configured for the old pin assignment.

Select the pin assignment again when the configured one is no longer
supported by both the port and the partner.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/altmodes/displayport.c | 58 ++++++++++++++++++++++++--------
 1 file changed, 44 insertions(+), 14 deletions(-)

diff --git a/drivers/usb/typec/altmodes/displayport.c b/drivers/usb/typec/altmodes/displayport.c
index 0e05df9424ec..0dee4faf5d63 100644
--- a/drivers/usb/typec/altmodes/displayport.c
+++ b/drivers/usb/typec/altmodes/displayport.c
@@ -96,9 +96,37 @@ static int dp_altmode_notify(struct dp_altmode *dp)
 	return typec_altmode_notify(dp->alt, conf, &dp->data);
 }
 
-static int dp_altmode_configure(struct dp_altmode *dp, u8 con)
+/* The pin assignments the port, the partner and the cable all support */
+static u8 dp_altmode_pin_assignments(struct dp_altmode *dp, u8 con)
 {
 	u8 pin_assign = 0;
+
+	switch (con) {
+	case DP_STATUS_CON_DFP_D:
+		pin_assign = DP_CAP_UFP_D_PIN_ASSIGN(dp->alt->vdo) &
+			     DP_CAP_DFP_D_PIN_ASSIGN(dp->port->vdo);
+		/* Account for active cable capabilities */
+		if (dp->plug_prime)
+			pin_assign &= DP_CAP_DFP_D_PIN_ASSIGN(dp->plug_prime->vdo);
+		break;
+	case DP_STATUS_CON_UFP_D:
+	case DP_STATUS_CON_BOTH: /* NOTE: First acting as DP source */
+		pin_assign = DP_CAP_PIN_ASSIGN_UFP_D(dp->alt->vdo) &
+				 DP_CAP_PIN_ASSIGN_DFP_D(dp->port->vdo);
+		/* Account for active cable capabilities */
+		if (dp->plug_prime)
+			pin_assign &= DP_CAP_UFP_D_PIN_ASSIGN(dp->plug_prime->vdo);
+		break;
+	default:
+		break;
+	}
+
+	return pin_assign;
+}
+
+static int dp_altmode_configure(struct dp_altmode *dp, u8 con)
+{
+	u8 pin_assign;
 	u32 conf;
 	u32 signal;
 
@@ -114,25 +142,17 @@ static int dp_altmode_configure(struct dp_altmode *dp, u8 con)
 		return 0;
 	case DP_STATUS_CON_DFP_D:
 		conf |= DP_CONF_UFP_U_AS_DFP_D;
-		pin_assign = DP_CAP_UFP_D_PIN_ASSIGN(dp->alt->vdo) &
-			     DP_CAP_DFP_D_PIN_ASSIGN(dp->port->vdo);
-		/* Account for active cable capabilities */
-		if (dp->plug_prime)
-			pin_assign &= DP_CAP_DFP_D_PIN_ASSIGN(dp->plug_prime->vdo);
 		break;
 	case DP_STATUS_CON_UFP_D:
 	case DP_STATUS_CON_BOTH: /* NOTE: First acting as DP source */
 		conf |= DP_CONF_UFP_U_AS_UFP_D;
-		pin_assign = DP_CAP_PIN_ASSIGN_UFP_D(dp->alt->vdo) &
-				 DP_CAP_PIN_ASSIGN_DFP_D(dp->port->vdo);
-		/* Account for active cable capabilities */
-		if (dp->plug_prime)
-			pin_assign &= DP_CAP_UFP_D_PIN_ASSIGN(dp->plug_prime->vdo);
 		break;
 	default:
 		break;
 	}
 
+	pin_assign = dp_altmode_pin_assignments(dp, con);
+
 	/* Determining the initial pin assignment. */
 	if (!DP_CONF_GET_PIN_ASSIGN(dp->data.conf)) {
 		/* Is USB together with DP preferred */
@@ -161,12 +181,18 @@ static int dp_altmode_configure(struct dp_altmode *dp, u8 con)
 
 static int dp_altmode_status_update(struct dp_altmode *dp)
 {
-	bool configured = !!DP_CONF_GET_PIN_ASSIGN(dp->data.conf);
+	u8 pin_assign = DP_CONF_GET_PIN_ASSIGN(dp->data.conf);
+	bool configured = !!pin_assign;
 	bool hpd = !!(dp->data.status & DP_STATUS_HPD_STATE);
 	bool irq_hpd = !!(dp->data.status & DP_STATUS_IRQ_HPD);
 	u8 con = DP_STATUS_CONNECTION(dp->data.status);
+	u32 conf = dp->data.conf;
+	bool pin_gone;
 	int ret = 0;
 
+	pin_gone = configured && con != DP_STATUS_CON_DISABLED &&
+		   !(pin_assign & dp_altmode_pin_assignments(dp, con));
+
 	if (configured && (dp->data.status & DP_STATUS_SWITCH_TO_USB)) {
 		dp->data.conf = 0;
 		dp->data_prime.conf = 0;
@@ -174,9 +200,13 @@ static int dp_altmode_status_update(struct dp_altmode *dp)
 					     DP_STATE_CONFIGURE;
 	} else if (dp->data.status & DP_STATUS_EXIT_DP_MODE) {
 		dp->state = DP_STATE_EXIT;
-	} else if (!(con & DP_CONF_CURRENTLY(dp->data.conf))) {
+	} else if (!(con & DP_CONF_CURRENTLY(dp->data.conf)) || pin_gone) {
+		if (pin_gone)
+			dp->data.conf &= ~DP_CONF_PIN_ASSIGNEMENT_MASK;
 		ret = dp_altmode_configure(dp, con);
-		if (!ret) {
+		if (ret) {
+			dp->data.conf = conf;
+		} else {
 			dp->state = dp->plug_prime ? DP_STATE_CONFIGURE_PRIME :
 						     DP_STATE_CONFIGURE;
 			if (dp->hpd != hpd) {

-- 
2.47.3



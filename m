Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292653;
	b=HYJ0NK9Ui6pYHHcX3alcMSbyxojADAkoM/0YZctH1wKGDt10gqthmKG2OnOwscx+RRTp
	 I3Wq3A8cvFwN07tzd78XVburuWRr1r+mc1OzTkdow7HSYBaEyJYrfG4rwpecsSRK8A9+o
	 r/xh0XwVy4ZyyN/9u1BNVfVxECBV1RPUTAC2PgwKarQRpaz3YkUC+CspeMz6HRbO2rv7W
	 ZOxCIM6U/5wBc9h+TYDGv49+9yBkaPPKlDMDz5f2/nmlPcQir+c94fbL3OgBQx/rgADwE
	 jOsSVdO3e4B0tEx0HKSK7Obpy78MAvrtQsKSyEDgU0ixydUoBtHbdkjdlY6FNXrrgeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292653;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=klWKomChir0CU3uiG799LmYAquFEcWXDfYvLlnfh5dE=;
	b=oHtBFvwN6tVUTCKnTRxD3v8mPsl8KlsKZVz7c83staYbsstckB3U8KB1/m51p7gXAX/y
	 3jIWtus99JCj7AJaBiX05hCzLqwFbpjRHws9o2tptjAUa9t46pM7lgXNKlJMiszCBXRek
	 MUiyPbRrZ4e0Ijr3FWtlsNdggTCk63CBfsCctm+IdulqKiG9MNC1QcQ99fSbx0P0SfVFK
	 zSlSwHWYvHxqd8KOIuPzDy+s52JL8sfITQ4edDQvYCy774/cgYIv0qpGk8h/DtFerp8os
	 QaYr1dfQa21UJEusF+lhq5vYAQiuCIweXwlmgoa3s46b5YpjKxvvmN84ab7QsMyLS7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYh8WcMr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487C1606A6BA;
	Sat, 26 Dec 2026 13:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYh8WcMr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292653;
	b=BOhFNVixpqB26FqhocBrw668bMwQaVHpxsEJ3UWgtUHeqyh5IgSj1nrF4JfDmDj+7VOX
	 ldrXcsqPja+urg7AEVUXhiMi4QUBN5DVKiHLX8jj32r4uC9jOPl73FjHe0NK4gdRFkyeF
	 a17d2tPfG5V20d7DtPWobtEhQqY7KGX60nRR4oEmXCL9C5MECwPP7zNww4yJTsErvINyp
	 DkawDQYrNecnDZEKH2Ap5CeTIKzZu7bACebQgs8Ae7fAND8QdkHwTc+HvtMUynnfWvFki
	 nUVqV6WprhwodWtDW7koz9TUj+uL+wyqPJmpFqqfGqa7PresjYEWau+4ddPwi7PxBMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292653;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=klWKomChir0CU3uiG799LmYAquFEcWXDfYvLlnfh5dE=;
	b=0sozPK+Z5tmewDJsiW5selIYK/dEsrWsdQ8NZ4ejxUCngtD542pYU23rpdWkyIgmwfNi
	 ntFtuZHi+tJxK5Mio0i1UtXIAE8AoGwVPoZgD51UaXgePY9WSC8zcN2SfZnu9aYkzP/pn
	 o9eydxMX9F4wxvo5SKsK2z1JQE5+hIP6x/humEmPHd+f/4bKxEB+aC9a+nloTr5zPVB1Y
	 GoiNLxQxPIve1QhJ7XjFKTZVjL+zO2/DAEIcAZsBPoq7tZ4xvqefqbj9qnTvc3jq8a1Fi
	 33jeY7YyIcX0sH3HuDZFRVFYBKpu4/g3AFtamVfUV4cRIEvTxodp4Dl1J49h0wykDMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E7301F000DB;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292653;
	bh=klWKomChir0CU3uiG799LmYAquFEcWXDfYvLlnfh5dE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AYh8WcMrKg9VHYdJ1NhfAac8wZ7b68xe3y4QGdrI7/qK3F6pJfh2nVXnxpQ9KZm3P
	 KLrHanmRn+o0emnKB2puxONqqGmtVu2NwyiZIIWSLiTCg/b1Jb8DAFCGrA8M24rBpI
	 RL9rIucBZc/49k1yPf9E+Z5WIscz34KIZAijvCdOuLO+G0fgp4vXYPj42Pyq9FJGtZ
	 Ijoi3OCkf7GD+qzmLFB+H7PZREQ+rTCVapMrlRSbny+uI4XePSQO6Dm8lW0XccfY1D
	 Ej2F064DPaCMtqXEQD+n/1uBd/Zv2i0ongmi4aC1qtjz49+a4dqc+5+oORfoYTBbF3
	 ace8yhcAEUcxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF13557CFB;
	Sat, 26 Dec 2026 13:44:10 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:42 +0200
Subject: [PATCH v2 10/35] usb: typec: mux: nb7vpq904m: handle the audio and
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
Message-Id: <20261226-ucsi-glink-altmode-v2-10-1f61ceb72f8f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1381;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8L1rwUtbJk22xQB9VoRDkqBWQQLMHvcngIMEjIyoTZg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SV4RKqKTz7faPKmYQCAOHhGK4UP22g3GKJA
 IIu3GTEnBGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/ElQAKCRCLPIo+Aiko
 1dm0B/9O+Aba3ao6v6gvFZs9JX5FCEzUTiL25MzjYC2j2l7rSSj40N1GYhGMWtPn7tTIXEzTz6X
 vDV4ci238siHLT9NPxYkbRdSVQt6PuKyNzbfOOdFc4REwcrHrjzbHneTbH8eLIW91M2ganBRAXs
 RJ4qQShY4AEUT3+Dlu4pRUvOQe5MNKm01vi2ZgKUm9TDKCMr66IUMblBOJqnMuNubS1EStBwTYv
 kEXc0G7G6zBdtRem2K81fm7ODCMb9LxD7BMTSDRbYCetn6SAuTV39gHP3tC0zabUtuVM+58QT6l
 rUnpJQ0kztqsAS4dJ9/3eQIQVNKeSDAeWKXO5BHRfV+S1QoA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The retimer rejects the audio and debug accessory modes with -EINVAL,
without passing them on to the next mux. The port drivers set them with
typec_set_mode(), so once it configures the retimers as well, setting them
fails before the port mux, such as an audio switch, gets configured.

Neither mode uses the SuperSpeed lanes. Handle them as the safe state.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/mux/nb7vpq904m.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/mux/nb7vpq904m.c b/drivers/usb/typec/mux/nb7vpq904m.c
index d1856a3fd60c..f710e14028c6 100644
--- a/drivers/usb/typec/mux/nb7vpq904m.c
+++ b/drivers/usb/typec/mux/nb7vpq904m.c
@@ -107,8 +107,14 @@ static void nb7vpq904m_set_channel(struct nb7vpq904m *nb7, unsigned int channel,
 static int nb7vpq904m_set(struct nb7vpq904m *nb7)
 {
 	bool reverse = (nb7->orientation == TYPEC_ORIENTATION_REVERSE);
+	unsigned long mode = nb7->mode;
 
-	switch (nb7->mode) {
+	/* The accessory modes share their values with the DP states */
+	if (nb7->svid != USB_TYPEC_DP_SID &&
+	    (mode == TYPEC_MODE_AUDIO || mode == TYPEC_MODE_DEBUG))
+		mode = TYPEC_STATE_SAFE;
+
+	switch (mode) {
 	case TYPEC_STATE_SAFE:
 		regmap_write(nb7->regmap, GEN_DEV_SET_REG,
 			     GEN_DEV_SET_CHIP_EN |

-- 
2.47.3



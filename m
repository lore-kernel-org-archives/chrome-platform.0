Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292652;
	b=VXmQF6mqpdWnfAuX0AtN/EPF/4Hzy2URH8E2Ni8HiKk2dSXdKoOlbrxvfNvC4bhKEiz7
	 BS3vMNE3gca0ACtMnGwdPTKiAhR/i2UpdY31Z2vTXPbiFYrd5FQUluNCmgNqC4O4E0p0Q
	 27mODaNT0f2X4LAk1rsuCZhTOy4xqHLmnX+USVY5vnwR0nOhSZaPKPH0gMlTh4Erk85De
	 bvLAte+tFHrUaon7pnTr94Pi8qWpvMzFQchL4ZizZzLwKCC5o5HTGNSE95APfZ3MfAu+J
	 qyYKTA2wlcjHBhRfuNc7rxhAQI5PsWvpTt87LvlqlC6DROhQsBSKUkpCI3g/p7bYD4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292652;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cgQS2yOb8L+X+tJ1A7A2pZwdxl5P0tZCtjZ9BkQcR8I=;
	b=1i26+EQD7NN6ptzNBioKpulkHLaHFCmm0IUhAkf0GklEzs77Rh6fsgdGTMxIzjP3QKax
	 iRWswqTwkgkKguxvicD2L4OER6u1PGT+18F9CORHx/T5X1gN8aUM49EkpvtT/Pw2lRPWk
	 zAOOyFL1hAYqbm1BTYp6KOS5QEHJj/5lmp9kG+2pqXOtKg8YqNBybcnzh2ZOmKWqDHgxS
	 /yo2Mc5ccEJzEoeoDYtlv5BrZXRqAKKzfDgUsoY5th/jJZM+Y53jfD9jveaqpPYNQocKM
	 aDzEkQg1puhWoXXpatEIKthA6zFv1iKFTrNepvj5LUFHLuZPYZvgst2dh1hXQHPv2RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UY1cN5BH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C93606A336;
	Sat, 26 Dec 2026 13:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UY1cN5BH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292652;
	b=wbO82yyYqnf+TRmtEI+mYMvLENRnTw5yK8Lv6zxm3cMNojhxA7KSMyMkT/uN2acNUuEm
	 CIBRg6ppGD0rq6Et+eJt34AOOt0lL7AILzbTMKWqsguWGyWc4tyHPsTNu60wKbgzqSE+4
	 K2UU5rPRZ5n8y2Eof7ckqNbPDqb3Wc6JR1yTpHHOlHVsFZw9dQJrV5KrTeYPHm72Gvxm9
	 0QThPR4KkRMaRJcAdTBoNbTUbdn21OGl/rUxiY66ii/YcbwaV5vk+oT4eSdxN5KEVMdZz
	 MjzPd3ie0ksCnhrokADbZo/BBQ6DqKDC4Nu86DaN62xvbJeSFtCT9I1B9ZxSZi7NkiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292652;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cgQS2yOb8L+X+tJ1A7A2pZwdxl5P0tZCtjZ9BkQcR8I=;
	b=hICRaVL8Aqc8NL6X239SBKcisJ1+5itKkEyFulRtOvSUwdjXH4upuGtu8RGrdoR7UGY6
	 2x80376I41W01c1rm0gqxG5vuU/9nEMSBXw6qip+z1MRgY/r3pjX7ppSVx6MSCWnaeDKi
	 rfKXP1+Hb4ggJTtyCt++h58TaMeSM1yUxJD3sYAOb+K18uCEkttOlJ03mPE62QVYT+HmP
	 a+i1UVROg0LO4hqvH+FP2XTm48yVdYvZ/QO4OXZfqNi5/L7Mm0AqQaun4SVJEYPVNARau
	 HifKqAfHq5M6KwBL5ghjUVNU/qj7G1f6jDmMBNmPYzF0bFN9csu0tC5+jkaz7I98Jcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB5AA1F000DC;
	Sat, 26 Dec 2026 13:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292651;
	bh=cgQS2yOb8L+X+tJ1A7A2pZwdxl5P0tZCtjZ9BkQcR8I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UY1cN5BHi/hl5J0rDXvo+YmD0RVX+rkU11peYtyj1cNzjwKyI7QrBCQIxle3hqNed
	 UuV0XPg7iQl3ikJrq1m1lNS5WamJw43e0OHIs6CHQ8bCRsUIF75Uf9S4XGLzZ2Yjiu
	 izVMPFWCKeFJBv14hkCti1eDwBKQIVECDyzhNtGfnQFirRydubEkphQ0hIVg4QHOlq
	 fqXrutuhprhDX1m6LSRAYw69nQsPWBwNPgVShQvDWeYU4mqzZpazcr6d+eMwCo+uS5
	 a0DM9oO99YsoEYIZfs+uZTrlhSXlIecCi14aZfPjizwxP7c9F8vKpiCCPBCgFOwOe+
	 0YatMcWJDLcdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 525CC57CF4;
	Sat, 26 Dec 2026 13:44:10 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:40 +0200
Subject: [PATCH v2 08/35] usb: typec: ucsi: glink: use le32 for message
 data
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
Message-Id: <20261226-ucsi-glink-altmode-v2-8-1f61ceb72f8f@oss.qualcomm.com>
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
 Dmitry Baryshkov <lumag@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2669;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=etcoz0Kvcsw5Xf/CKstOHbKozpk+LvpHW5hQPPzgBg0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8STZ7cFYJzmSzXPrYjl8jiqIeI3AZZ2ZqP1U
 14B9MuzBIGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EkwAKCRCLPIo+Aiko
 1bwUB/95cI6/HGcLKQWcvGc6SdujzFL5h+++8z4c2dHk7boxbLjDpQf52jaOKn3fw6JQ/NcNVVb
 Xb9FEADKchN3DpMr4ElW5sWicmw8tlnBZJ6PylJcNxE8bHP0EqB/GzQeswFVnYofF+FDVkm4yU/
 TchbEWe91K3PsV9kXPdV9ybqHLF31RUV2pBDuFWzqbB1hN/bFvYEeg9SVJYGtdEQEZdRacxpD7b
 QwD7Z5NCk0ciR2yru1Oj71rhQylJaHffRHTbqawBbCp9U7mXUanj4Tioy2Q0vfesp/Eifb+nyFP
 MHp3YvvxEnUMaiZCwsdPiX/yO9QuMjFQnYgFro90BO5max0v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

From: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>

The message structures as transferred by the PMIC_GLINK use le32 for
data encoding, the header included. Correct struct accessors to follow the
lead of the main pmic_glink.c driver.

Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index a9afb0224d44..c48f467aa464 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -36,7 +36,7 @@ struct __packed ucsi_read_buf_resp_msg {
 		u8 v2_buf[UCSI_BUF_V2_SIZE];
 		u8 v1_buf[UCSI_BUF_V1_SIZE];
 	} buf;
-	u32                     ret_code;
+	__le32                  ret_code;
 };
 
 struct __packed ucsi_write_buf_req_msg {
@@ -50,13 +50,13 @@ struct __packed ucsi_write_buf_req_msg {
 
 struct __packed ucsi_write_buf_resp_msg {
 	struct pmic_glink_hdr   hdr;
-	u32                     ret_code;
+	__le32                  ret_code;
 };
 
 struct __packed ucsi_notify_ind_msg {
 	struct pmic_glink_hdr   hdr;
-	u32                     notification;
-	u32                     receiver;
+	__le32                  notification;
+	__le32                  receiver;
 	u32                     reserved;
 };
 
@@ -89,9 +89,9 @@ static int pmic_glink_ucsi_read(struct ucsi *__ucsi, unsigned int offset,
 	unsigned long left;
 	int ret;
 
-	req.hdr.owner = PMIC_GLINK_OWNER_USBC;
-	req.hdr.type = MSG_TYPE_REQ_RESP;
-	req.hdr.opcode = UC_UCSI_READ_BUF_REQ;
+	req.hdr.owner = cpu_to_le32(PMIC_GLINK_OWNER_USBC);
+	req.hdr.type = cpu_to_le32(MSG_TYPE_REQ_RESP);
+	req.hdr.opcode = cpu_to_le32(UC_UCSI_READ_BUF_REQ);
 
 	mutex_lock(&ucsi->lock);
 	memset(ucsi->read_buf, 0, sizeof(ucsi->read_buf));
@@ -143,9 +143,9 @@ static int pmic_glink_ucsi_locked_write(struct pmic_glink_ucsi *ucsi, unsigned i
 	int ret;
 	u8 *buf;
 
-	req.hdr.owner = PMIC_GLINK_OWNER_USBC;
-	req.hdr.type = MSG_TYPE_REQ_RESP;
-	req.hdr.opcode = UC_UCSI_WRITE_BUF_REQ;
+	req.hdr.owner = cpu_to_le32(PMIC_GLINK_OWNER_USBC);
+	req.hdr.type = cpu_to_le32(MSG_TYPE_REQ_RESP);
+	req.hdr.opcode = cpu_to_le32(UC_UCSI_WRITE_BUF_REQ);
 
 	if (ucsi->ucsi->version >= UCSI_VERSION_2_0) {
 		buf_len = UCSI_BUF_V2_SIZE;

-- 
2.47.3



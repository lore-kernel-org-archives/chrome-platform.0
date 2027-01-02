Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874320;
	b=s0KVQnpdb5NQbnsJ08ZP0PgJB/6z3kxMYgCZsmoHmEWt0QpDh1PcEswPQWpIhGsfP3g2
	 Ixha5It4xpOZSkBb5pkIT3blolSiBOjQLhnOY8gAALemy4DcmQ48JnNvHEvXQML6ZaWri
	 AgHL2nb5St48xYVoqJKyeGp0GxtwXI5/bKc2xcB+P8s6LCb/0OvyuTDaTjjIDVUI1yO2k
	 iJSTB8OGgLVt/8gRvFjzoZInJi7d0cg+EEUSl8qKrzfibAryt8HDKtxCm34XUp2iLJz6F
	 0Tzh8Xnrbbn4K33h3Ft27q3X7G5u7hXk2CQs6UtJPO4cuhUPH3iIg9tUbbBPVx09niQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
	b=eiJjAa8goeNA0g3xbYyw2WJyBa35q3oAaopIi8U9S4o4WMa1AGWUJBz+CyXLYohB4bkH
	 lFJeBG3nn+3RFZP+pm/f853aPqXbJlhT+FCZbRjpmol1tLPjLDMTXdaKOi+HV07tWbzzi
	 gg8L6zOfriEdEBmm7BFtqL/gdLkklqsq3Bh6LxLLLoxKgcI8gSM1fl+e/yZcRNmVrtqMK
	 HC6tfV2JmzzYk0qfXWHN2jIrKwZJjvIsRQOKAAk0MKE7PnmZp/6wjJCJb1JIRCMhDyLKr
	 x22spI79XWNuxrlwN2b8uSuQWjqKh10PA9X973jEuqmOyduAZymWIV2olQH8h1qjikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9KHbFu6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AOGnfvRF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97F9606A685
	for <chrome-platform@lists.linux.dev>; Sat,  2 Jan 2027 07:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C97F9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9KHbFu6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AOGnfvRF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026jsII006737
	for <chrome-platform@lists.linux.dev>; Sat, 2 Jan 2027 07:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=; b=F9KHbFu6rkael3wm
	9DBYPhhkEz3n1CC/dTHJm2ILHgYQY6+NZrnX8FAWVh7t7jIUGy/4beou1bq08g5e
	td9v1XnKw73mqIm8FEkYSfR/Lz4S7VQCiRiVafSdMF6wV7RwHN5uUbZzcU4Yqkn+
	2y0+maLN3h0T+Bp3htD7TfDlLhM9Gf/08PFmM1g8/I0MkydbLEKfNGPyuDogVZCj
	XSvb+uUefHPDgKtm3xxXSoLg5VDVBIPLVyioem/PUEwSJvkSV8R9TL0O49kfXe5k
	SoPMWwa/m3jnldxsC4UHNLKhtY1pumO/cMVW7H3ODeB9zs+TQNszaAf5lVSOhRq7
	kC+kgQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxth9g6dx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <chrome-platform@lists.linux.dev>; Sat, 02 Jan 2027 07:18:39 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso5905077b3a.2
        for <chrome-platform@lists.linux.dev>; Fri, 01 Jan 2027 23:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874318; x=1799479118; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
        b=AOGnfvRF1JLKuZEChRQv2/UWcf45sMCOxktYHgwzbMyM99uXJ6cDK+CWg3qTG9kEKk
         TYxsH1I6U6EVYM54vKOu6R2Wczcla3hM3Sl8TrZPtcLGmF59y9Hm86iaE6wOFQmSrdaO
         /6K+y+tYm44YhZmjZuCVlglt/n1IoCr7NLjJBbCd7eG3ciOO1MDWAuiHqrtsRPNkKl5Y
         8TerIpvW3R3JCuhDLQbwHQxQKia6e0G9xIKfKttQWlB7FOIE3c/N78rrgwoKPBDOYyK7
         zax5JnJDGjS6jBN79GXeJzL3AKQbqxsNVnbb0BYJyIs2g8c9n6+Mnp6JJ9k4bhBPH/lz
         ZjgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874318; x=1799479118;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
        b=f+roDRBDP2nekPZ9ksDfv14Frh2B8eG9gkig/qZAEthU+UfslIqNcfkDNhN0+pabtO
         rM9QxC7IunOCAAjK9HeMwo0PXgIJjKGwYnEo395VP3zZgoV8OPB80kPUPu1B01lKVc4Z
         5XV3qBeQuRQcC2RCdZCkCy0luRBPcGz89oFt+dWoj1M4T92nY9KdL/vqLaC8H2KPDXRc
         bn2NRGot2JIsoEuJeyOG/Juzd3EWPA+J4BgnvVSYPoW+/22vqkhwNlJR/6X45SN7bZ9v
         9Xk7Wrvkr6X+fbMvphEiPB7mhMt4WOjyv7T6Ykuk9Nap/7G6pjZ7wee/8IKtGTvsyqOI
         9Rdg==
X-Forwarded-Encrypted: i=1; AL+hErGgqBAC9oDbCABqo/U5JlTBDV1OodWf4QioRzI3J3Rm5Yt8wwAQAJX7+JxiWNy7mRK9nKmiCqeEr5XUQawmbuU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHzS13KGtClGKEveUUp8M9wEcG+YDgQ5JZ9Oj4dLy0nvOmjJQNv
	D+V4QgFGZcKpQttvW2nFVWvOjbKeG78LEuoqPLiDR/KYe/X2exLl8iugyl3bdrlbaJlWd4Uz7Dv
	13ESE9RPXFzBaHT6V7ZTaSEc2ociPGDBB4R9lC3Xslg2V272FkidjdJu4VFwb0QhyWtyNlw==
X-Gm-Gg: AZFdTZeJnX7NWZ9XgQNNDznYkAdc1Yxnqzb1vjWCheCbpS/no1La7DZmubVSZtA4I+4
	epbJj9pk+43RHwWTTGWdRBbuK75/QOv1wG1hTg/X9hCdssUphhTfVVCIxq+Mx4xy/o5tNnCH0df
	UZTKfCrSds/jiS6OGrTZce81MQex1VNle+5hRazh33pQb1ohh889mcB1dT1Q+jkYe9oXFwk2+r0
	/QAzXrIW6b+XEuReRtyv61fddFF9NolbQUaXL34rZy9xRkWYH1HcO+bry4uOSy5t/DM9WPZm84L
	6Goflv74IprVVrHgkaR/c2SQqw/Ylan+0Bn2CH5Y2exXsvSHWZKrE0GuKKEXnx3ArnpxCKlK6L2
	lmWJCUhccoqyfocS+CXW6bjUuUP2OiUydzMVVlOHDcI1xjOY5uNpDIUqUfkRVfuDklKpMd9Z69G
	CztghbQEr5D2CAS3T4uw==
X-Received: by 2002:a05:6a00:2ea3:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8f274d734f9mr23978097b3a.30.1798874318248;
        Fri, 01 Jan 2027 23:18:38 -0800 (PST)
X-Received: by 2002:a05:6a00:2ea3:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8f274d734f9mr23978062b3a.30.1798874317617;
        Fri, 01 Jan 2027 23:18:37 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:37 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:43 +0530
Subject: [PATCH v18 3/6] reboot: add parsable tokens for power state change
 reasons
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
Message-Id: <20270102-pscrr-framework-v18-3-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
In-Reply-To: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Neal Gompa <neal@gompa.dev>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXztBRUXPLr3pW
 ZuPpDnFg9z189CGp4mZZhnafGaCo/Nd999RVaiJ9I+QtADBvTRjnwjfncmvuEc9byNYaZQGeuzo
 3WAkB9ft2KS8/M5GaPmZMzeMLfx7seQyFBAryxjsp1AYSvoPXaU80TltHwjE/emtks4+7t3Imjn
 NpoqXyLeCgZq3HAXOSsXfjiRdtX9TPMi36yGCw269mtGvjB21lFl9duaLFPRf8H1/Ywxex1e4zF
 KiHrZTaX7nG+hjFRQ2r/q6kUJiGaMS7V+Hsekx/LS3fQrHZaeo3glWvhV2lSi6jeY9HTzy7DEDq
 M2UscWiogHLgOxRnctxEiYdPZ/UM8vaf9KRd3SFwCV1AX2rQXUaR3oa+hKJqM27sw3HaI636MtM
 Re2ucqfKmXY6bdUNwMhp6QnC+a/wVoOGF09Fq8/MpIuar3O8gx7cml5IAjWYc0lExUFZ7hMIpLa
 xAsw1pD5ZHe/uMBGrlw==
X-Proofpoint-ORIG-GUID: 9B_zRidqLsHWqK9Y2EfiAKEOeljEc2W2
X-Authority-Analysis: v=2.4 cv=Z495j3RA c=1 sm=1 tr=0 ts=6b38a4cf cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=0cSYWeX8DinV4I8qkw8A:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: 9B_zRidqLsHWqK9Y2EfiAKEOeljEc2W2
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX+fIvAOyrMEQx
 TSbPC+klj8DjWW07+eve277jq7ERfo2fFlMea5zDeQR/nfeqLa5/vkFxCv3NpjDLbCiLArCIO1A
 tWUEyyZN9NBp6ua+KFMMhrcr4ZkodyA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020028

psc_reason_to_str() returns human-readable labels that contain spaces
(e.g. "over temperature"). Those are fine for logs but unusable as
values in a space-separated sysfs list or as a write target.

Extend the single reason descriptor table with a stable, space-free
token next to the existing label, and add psc_reason_to_token() and
psc_reason_from_token() so consumers can emit and parse reasons without
inventing their own string table.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v16:
- Add Reviewed-by tag from Bradley Morgan.
- Add Reviewed-by tag from Daniel Lezcano.

changes v15:
- Add Reviewed-by tags from Matti Vaittinen.

changes v12:
- new patch
---
 include/linux/reboot.h |  2 ++
 kernel/reboot.c        | 77 +++++++++++++++++++++++++++++++++++++++-----------
 2 files changed, 63 insertions(+), 16 deletions(-)

diff --git a/include/linux/reboot.h b/include/linux/reboot.h
index 190b5838fda1..b0fac2258413 100644
--- a/include/linux/reboot.h
+++ b/include/linux/reboot.h
@@ -244,6 +244,8 @@ enum psc_reason {
 };
 
 const char *psc_reason_to_str(enum psc_reason reason);
+const char *psc_reason_to_token(enum psc_reason reason);
+int psc_reason_from_token(const char *token, enum psc_reason *reason);
 
 /**
  * enum hw_protection_action - Hardware protection action
diff --git a/kernel/reboot.c b/kernel/reboot.c
index 53a095553827..b93da3ebe96f 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -1099,34 +1099,79 @@ void set_psc_reason(enum psc_reason reason)
 }
 EXPORT_SYMBOL_GPL(set_psc_reason);
 
-static const char * const pscr_reason_strs[] = {
-	[PSCR_UNKNOWN]            = POWER_ON_REASON_UNKNOWN,
-	[PSCR_UNDER_VOLTAGE]      = POWER_ON_REASON_BROWN_OUT,
-	[PSCR_OVER_CURRENT]       = POWER_ON_REASON_OVER_CURRENT,
-	[PSCR_REGULATOR_FAILURE]  = POWER_ON_REASON_REGULATOR_FAILURE,
-	[PSCR_OVER_TEMPERATURE]   = POWER_ON_REASON_OVER_TEMPERATURE,
-	[PSCR_EC_PANIC]           = POWER_ON_REASON_EC_PANIC,
+/**
+ * struct psc_reason_desc - Descriptor for a power state change reason.
+ * @token: Stable, parsable identifier without spaces (e.g. "over-temperature").
+ *	   Suitable for use in sysfs values and as a user/kernel contract.
+ * @label: Human-readable description (e.g. "over temperature"), for logs.
+ */
+struct psc_reason_desc {
+	const char *token;
+	const char *label;
+};
+
+static const struct psc_reason_desc psc_reason_descs[] = {
+	[PSCR_UNKNOWN]		 = { "unknown",		  POWER_ON_REASON_UNKNOWN },
+	[PSCR_UNDER_VOLTAGE]	 = { "under-voltage",	  POWER_ON_REASON_BROWN_OUT },
+	[PSCR_OVER_CURRENT]	 = { "over-current",	  POWER_ON_REASON_OVER_CURRENT },
+	[PSCR_REGULATOR_FAILURE] = { "regulator-failure", POWER_ON_REASON_REGULATOR_FAILURE },
+	[PSCR_OVER_TEMPERATURE]	 = { "over-temperature",  POWER_ON_REASON_OVER_TEMPERATURE },
+	[PSCR_EC_PANIC]		 = { "ec-panic",	  POWER_ON_REASON_EC_PANIC },
 };
 
 /**
- * psc_reason_to_str - Converts a power state change reason enum to a string.
- * @reason: The `psc_reason` enum value to be converted.
- *
- * This function provides a human-readable string representation of the power
- * state change reason, making it easier to interpret logs and debug messages.
+ * psc_reason_to_str - Human-readable label for a power state change reason.
+ * @reason: The `psc_reason` value to convert.
  *
- * Return:
- * - A string corresponding to the given `psc_reason` value.
- * - `"Invalid reason"` if the value is not recognized.
+ * Return: The label string, or "Invalid reason" if @reason is out of range.
+ * For a stable, parsable form use psc_reason_to_token() instead.
  */
 const char *psc_reason_to_str(enum psc_reason reason)
 {
 	if (reason < 0 || reason >= PSCR_REASON_COUNT)
 		return "Invalid reason";
-	return pscr_reason_strs[reason];
+	return psc_reason_descs[reason].label;
 }
 EXPORT_SYMBOL_GPL(psc_reason_to_str);
 
+/**
+ * psc_reason_to_token - Stable, parsable token for a power state change reason.
+ * @reason: The `psc_reason` value to convert.
+ *
+ * Return: The token string (no spaces), or "invalid" if @reason is out of
+ * range. Round-trips with psc_reason_from_token().
+ */
+const char *psc_reason_to_token(enum psc_reason reason)
+{
+	if (reason < 0 || reason >= PSCR_REASON_COUNT)
+		return "invalid";
+	return psc_reason_descs[reason].token;
+}
+EXPORT_SYMBOL_GPL(psc_reason_to_token);
+
+/**
+ * psc_reason_from_token - Parse a reason token into a `psc_reason` value.
+ * @token: A token as returned by psc_reason_to_token(). A trailing newline is
+ *	   tolerated.
+ * @reason: Output; set on success.
+ *
+ * Return: 0 on success or -EINVAL if @token matches no known reason.
+ */
+int psc_reason_from_token(const char *token, enum psc_reason *reason)
+{
+	int i;
+
+	for (i = 0; i < PSCR_REASON_COUNT; i++) {
+		if (sysfs_streq(token, psc_reason_descs[i].token)) {
+			*reason = i;
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(psc_reason_from_token);
+
 /**
  * __hw_protection_trigger - Trigger an emergency system shutdown or reboot
  *

-- 
2.34.1


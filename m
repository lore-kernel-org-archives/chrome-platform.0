Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874303;
	b=IKOab1wLsGzi+tbIj1IuNPmSgWFtllTrGjmdb+bqnrXf/Cat242QgXirZHU0FhLrgLTR
	 YXrjqxyHuK4QLWmeXdeVcNbCO9yVwrffs3KRdAVa8EvzY1qN50qSHcn72ZncZEiCKNMQE
	 G/V9mfiXWcnWoYW+2dy3EchmBE8iTxw0HhFReOwcyc2TA+ysUFPRuHvRvgZwVtVBrqzS6
	 2qxeCqwLVMryCgouUEqG6OjMggrNBbKiR2v4BJIk6qrvQAdqjg6+YDxtokgv/N+Uxchqc
	 Pa+KMvWiAgr3XTXywAaewX2W/0GrEVN5kqo5uafMGHoKxvyZLDWmJMJBky/ViCgpJYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
	b=LJrHQYv6DDqEmgtx5+hBXcmjcYQWygR/TdS8aqsAoclkJiC2W3JwU7n+wYCWDBClv9u7
	 ud0chqqzSSZwdTJnn1wrRxroP5pzdmGYoLE3+eDb51MI4cs/226l+Zd1CWI+M5vML42a2
	 1u3QTcUgVh8OvcAGfATP3EQjJBRYutbotozUxyhuXgLhwlhnZCCKeHiu0EEDFEjxLp4bI
	 gxjsFAjn6pesHGuF0Cs8KzmWEBXwEUk740gTByHb5R2eAF2D4yikH+SjbhBJda6qhAGdb
	 mesL5JNEA9TSmPluJHb/W6MTZufUbua4XK+BDb2414m6lCPFR1AeQWHK4prmTL1TdXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bi0Uu8NS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DE4606A683
	for <chrome-platform@lists.linux.dev>; Sat,  2 Jan 2027 07:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8DE4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bi0Uu8NS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kVeJ3304263
	for <chrome-platform@lists.linux.dev>; Sat, 2 Jan 2027 07:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=; b=iqPNCAL0EOXPVH3Z
	h+S0m77SAnMBT0PYHj0K29MycLz5RtW1K5FynOmRDPJVAguYYbAOwgnwyPhDvA1D
	Gp47Kn930V2krNv8YGSAkd4gFVvF/W6gtsiZ//UW5uUKC4vtwjr41kmN+LHucvhs
	v5SdoHURbl2dQ66i+6vHE/iiBGzUDySB8V1p4+QB3IImwVyAze8VquabCy5fIStq
	QU4Jt8f3gO/gcrMqvPvpoELaYBhWStShtjc4U+YHuA6hXMH26d1zYMGfF3vufxMn
	8M5ILsDXhM6dVKifQ/QsFY8d1vAc6XpP/ToUf/xoQj6PsLKInUKttEP2UcLjHMKU
	9Je+dg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxpknghra-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <chrome-platform@lists.linux.dev>; Sat, 02 Jan 2027 07:18:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso7788693a91.0
        for <chrome-platform@lists.linux.dev>; Fri, 01 Jan 2027 23:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874301; x=1799479101; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=Bi0Uu8NSe/zo35Tl/4jUOXHRoP4+MPk7fjg6agmBE5ECdxFRokmE/F1pYgLVqC0g5J
         JAJilyhksQT9JHRULfVC1P2GdP5nHzSKbmonE0NRLipr2aoRJXEUxfc4f/qKhFUcFpRr
         +K/xHCN+ELKg5+/ZMUuV98tq+w+3nFwMzxk7+2MLl3B7P7UwKh/Q4UyO5VAZHwRwk1+W
         3BQJ99+Od7KJro2Sd/kcpYdS/EQL4PfHpT96/QhU0SDHsIaSvqzrvDxwRR1DqS78LceY
         2YtOOqMtjr+V1PksS7CcCRbt0mFuzjlYzBzBNAfiyK8FAswIUI4oijdc16GDGPC+njXx
         wHMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874301; x=1799479101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=ncHC9hfa9x2f+hn4aTuW0m1Fq57hnSQOH+4l4+Iv7KwqQnZ6PE96di3qGHVmePYXZ2
         4UUq3u9xfsZcNeou8T6Ny3AsnNZvXt7CSiF79ZFeqfyL8rTHhIUb78NtFXMr66lKpsff
         fdToEU6Mele72cZnIGMMpBWGM3qRPMnGWQu9CfQjaC0CrgHhqYNehN9Giy0ARCV+9BNI
         8jCMSZ9pKDVjGxibIe/hLRL++gBPHsKb4yLzbSkfQ+C3dAw/sQN1ylMwwL1xzpuICkpx
         BKkAemfBA7EgwcAO7/vZlzLKR/sZ/gnNtB4/SESEi5FUOAEZmFpFWn6w9x51rPXrBRMJ
         /mDA==
X-Forwarded-Encrypted: i=1; AL+hErGyAAjrTeURP6H+9To52Qr2wcbPZsWI0CaIGdhX3SQj7KrCvh8oSoaA3rpPir0PIqV99C87JlYGsm9MdMMcbVY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFO3ypuPGHv7jiZeZZWaSTAatVkjV2DO0TDW00HpR8uLBmQtpAc
	n97W0+7aP0/IAgJne+q7Y86sN/NNLYxrrYZBB6374Ts2fy3jvA+fQfu6ERzXFox9v8lvT8Jf4nI
	QXO0Ld82qiXmoC4D9GF0f1BLmJZGSdYX8anqGOoWhf7uQvpMVYZZCFGg67dGVBvYKuW7n3A==
X-Gm-Gg: AZFdTZdAdOVwXiI5ItRzLWWcVj5wOBlHab93d9fL9HRWAmppQXPfMf+iRB6jD5vQdIr
	BEt3fI2pcMI4Yyhozra0o7nG7GEiXuAnFn5u+YHTt7/DUixHnsjw7ranwjU45tW1aS/+6guleS9
	bvg3bnGHU+DTTqL9sPlXTyiOw2/6gLy+mSYNL50Mb9Sr68PbfWBEj3TpFEPCldf2OHBwmRfeDDR
	hiOGhR62jK/KiDejSVoX2DsDDX8eoBu09DcvlOWMWITih5QLRuSBa4Xla5Xlezm9Jjg3z29PgVc
	FXrBN3lCF0Axgr7wg0fA1pY6eNHmoqEr3aIM+zzH/IJkgQxLOta1TwEwJUhCBR7gWkw5fVCOYvB
	uEsLXvi8kFr0eyFMeQ7FUWVekfp8MmSCcZBovMouEwDug9Tvx9tEouSHVDbgLrA3JFMX2f7ltRJ
	Gp5aX5EuLk9InPA8kFNQ==
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680930a91.61.1798874300707;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680919a91.61.1798874300154;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:19 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:41 +0530
Subject: [PATCH v18 1/6] power: Extend power_on_reason.h for upcoming PSCRR
 framework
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
Message-Id: <20270102-pscrr-framework-v18-1-51cecce4faf5@oss.qualcomm.com>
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
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=bcf+w+PB c=1 sm=1 tr=0 ts=6b38a4bd cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=QX4gbG5DAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=7kjejDXy1mYeYQkWB3oA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=AbAUZ8qAyYyZVLSsDulk:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX1PLG5K83qF0p
 2dVWBJO46faZe3EQS1O5ZegzmPwKMhCBe7NrOFhZg2+GforVNdtJ7Cp8tMzXyH3OX6MEflGnFsM
 oFI3OykMRyHBlyF8Bg82LqxmHqJRVuU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX7tOIfGfTjcRN
 RtmO4iJbA3aNS2SY5KOh/hENG3mRwwFoyPKTrJvfpZjo4eHWlzsYVrcGzOiq2N110h66AqJJD7c
 2AdD3SeoQ5PhhXokpFeeW9kSfDr0JhYNpJMtqlA4vMM7DatPkADWBSspZTAonObIeBAvKH3PXx7
 fO+3leZwxnd8e74zo9jNpPINujCfk+65uxFdhpYFa+i7/viSg9Zr7ROvxsCZhdxmcdR2+njboKM
 AxxHnifYcgFnsyw25LyftYMnvSKs+K2H+OciQNEbVrkzxoF67HCQRa0+Z2fDd7MYIY8rWcKMmcY
 BGB5N04Qcn4PBAReMStcfKAQwynhyBTIWyw0lo9VllFOStw0Hypl43I0SbG75J4kJcq2egEWPxp
 nLv/afKGeJIfj4+2MaVIucHbsLkn7tMvkLVSyIbEPnubkHkrJVUmTV3roTstdbx0KOEfT2o4gqU
 LuDLULkXnKN38dytdBw==
X-Proofpoint-GUID: r6hEegn8na-o3WeGFwtc0FznvOME7zC3
X-Proofpoint-ORIG-GUID: r6hEegn8na-o3WeGFwtc0FznvOME7zC3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

Prepare for the introduction of the Power State Change Reason Recorder
(PSCRR) framework by expanding the power_on_reason.h header. This
extension includes new power-on reasons:
- POWER_ON_REASON_OVER_CURRENT for over-current conditions.
- POWER_ON_REASON_REGULATOR_FAILURE for regulator failures.
- POWER_ON_REASON_OVER_TEMPERATURE for over temperature situations.
- POWER_ON_REASON_EC_PANIC for EC panics.
- POWER_ON_REASON_EXTERNAL for an external reset source.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v12:
- add POWER_ON_REASON_EXTERNAL
changes v10:
- add Reviewed-by: Sebastian Reichel ...
changes v6:
- add POWER_ON_REASON_EC_PANIC
- s/POWER_ON_REASON_OVERTEMPERATURE/POWER_ON_REASON_OVER_TEMPERATURE
---
 include/linux/power/power_on_reason.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/power/power_on_reason.h b/include/linux/power/power_on_reason.h
index 95a1ec0c403c..13e61ace14f5 100644
--- a/include/linux/power/power_on_reason.h
+++ b/include/linux/power/power_on_reason.h
@@ -15,5 +15,10 @@
 #define POWER_ON_REASON_XTAL_FAIL "crystal oscillator failure"
 #define POWER_ON_REASON_BROWN_OUT "brown-out reset"
 #define POWER_ON_REASON_UNKNOWN "unknown reason"
+#define POWER_ON_REASON_OVER_CURRENT "over current"
+#define POWER_ON_REASON_REGULATOR_FAILURE "regulator failure"
+#define POWER_ON_REASON_OVER_TEMPERATURE "over temperature"
+#define POWER_ON_REASON_EC_PANIC "EC panic"
+#define POWER_ON_REASON_EXTERNAL "external reset"
 
 #endif /* POWER_ON_REASON_H */

-- 
2.34.1


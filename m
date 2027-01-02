Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874346;
	b=FmP2N8EdI50kId3rfLPObaMAE1MLQ5WaOMbqlDbiLV2CSa9KBdcydfxs15ILLfjCG6Ch
	 xhgUjmZ40B/9lqjyasuTN2ujAlC8bkPkG29mwI1QO5ZP+mDwWjdGXxSdXEZTvIJi/nSjm
	 DINnG5N4kdPlWLdpOB2k+VklJZlCu3L8nkSS6xaWult9r6uKQnkDwuj042nYA6A+SL+OH
	 nUtNytVqJ9rOTYsuTxb5nGC0eUN0SlaP62kJov2U7AdVliYT+syRcs5DHNDPb/YRcKAiL
	 LH8Np+8p60RXjavxcjVA44x4VhxH0YgA/cM1ZRlOxstC0CUBiKdjodMUxLDx8Pfzwqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
	b=r5tLG49JlZeWzUGnVvp3jjZXkpT1Lu/xBlm7vzuTUs8xb1fLjnYT0lAt8sQAP7YBONjC
	 zbbQiGgAmijt96//zjXsj7ULVj2R8xuc2VX1v7CxYAFjMUTteYxy+am4hmHcMRLpw3vvL
	 YfTBGNLEViGHYYjTaqGFAXoFwa8byTrpfOT+z4WQIz3IOeiJ5lCxUqDBQYoV/GOwnvxQ5
	 kdpUMiaetEsakwoZQmGXnnic5gZMhjDE821sjf4XFDVOiSTxTX+0k3rFUqH+cI1W3Ja3p
	 WAiPO1jesuWmR92g98ivF1JiIZrAttfl0/EzFWXNijTHC5+TYhC+3qxXqSBHORyWhIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9Jzm6MO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBlRUq8k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2356E606A685
	for <chrome-platform@lists.linux.dev>; Sat,  2 Jan 2027 07:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2356E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9Jzm6MO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBlRUq8k
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026koaB2846218
	for <chrome-platform@lists.linux.dev>; Sat, 2 Jan 2027 07:19:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=; b=j9Jzm6MOV9nONeMp
	3H3cp0akeELOj4omT2XfIZs/FNC6YATbEAz7y0D2OppAXOiDGCsvDyA45Uj4a+Cs
	IxSf2mc3CAVlfPxKWFuTIm3V6o/FqB60qD/wMZLCfgDTSDhcf0srQXPqASg0XYnW
	tsNxZXImkJQq3LzUCPkTAaBWS9TTgzq5vQTQarCJfPF0xd3kMHPjAhqHyCLQTTIN
	e7oA1h9ngJxm52TUkF6f5eSEgjqDsLzXfFzbEh7zO0LR8YnUaa8Ey3GuvnO4c4aj
	uzPqGIZU/313NM+HhkkVAPQcS24xLc4TMeNOF+7y1QXPoyPtCDGYYpWJkJOGzaBH
	Zooobg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxrtygb85-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <chrome-platform@lists.linux.dev>; Sat, 02 Jan 2027 07:19:04 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f250928625so9135742b3a.0
        for <chrome-platform@lists.linux.dev>; Fri, 01 Jan 2027 23:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874344; x=1799479144; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
        b=fBlRUq8kY0Y1h1i0VbJyjR7IPdY59CAY7D2hVGyr6jFugswz1sfayqxnYWnlj0l5pg
         TosMUmkf8Eai3+QqngEMMFATkoSgIuM6pNithtZtm/bGozQRBhd+36KpM9a/B+JNuLmt
         jr8in5ROQeRHkgX+73MFEYMUN00ytbrCa4tF2WjE8ZV0rp2rkR5ZugaV/4SGLuLAn3EB
         1qyohUAUwP8ekfQsyDfe9mMNtfaN+ZL1T8EhU4axIeY8IVQ7Dcz+kWfjCDW18AfrFpDX
         uVbDE4bbbE1VapfZQN483/RTv31wwpY241gG6mtf6iS7h48rI3IEpJ5glieMWltJeYM1
         7DBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874344; x=1799479144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
        b=OWS5LWnP/reamNixND0lJ4qHChSSMk3ggTxtNXD/np5uExUhcEiErSSWLFoU2xb82d
         QTf6ZhaTdg/TxFSb5tDudETkpkrfvpD/SFp46R/qmtrnQbfZ7xc6qr2yeRE8lJS3shva
         457JFaSBWP6Q9vvVZDpACp6p1ipLQgh4/VB/PfG2t0SKOjDl7kGd4B+GQvjbbW8vFDoB
         FzXRI87LYUiQEmKBTTnTcmxjs38mbSg74+6TTbi5B5UQ6MzpiMlOotNtP5jwo439Se72
         ntSqHFmoS9zqDdIL3Ni7v0HWc9F7KpYqcb+itZWVO45Oc7C91OVyuFMtGsoifjY9g2wQ
         fjog==
X-Forwarded-Encrypted: i=1; AL+hErGpq30RvBSXfrKT97JLEuRu+/8vISDDO3qMvtUpdTbxvLBFHUb8dQN15XzJ5QPnUW/tCRcKFjx2IOWFhxl8Wgk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFUngtBEdYLALgIdWAcBLHCYXjBCm5RwnyVBR+jvW3cEGE12KgF
	9B5Pn3xhIkp9jboBeCzTUwXpsJUiNM85o9tSoZKoF9/ZDaoERzhbUehfS8E0r45m6PQIhen88Nr
	UXUKphW6LTEf4u+5GzA3DzR7sB8I7LsIbsk07QPIGw3bQV0gddR62q0E6cOkratMvIOzNkQ==
X-Gm-Gg: AZFdTZeyyJU6y1UgdPL81OHX3HDffu8NmwCazYiM5Zt6bzy/C3evq3zhI6LKoy7/dAm
	/cnf2MzTkbqB+eYQSIO+7VlVC0s6XQFrC+yR7LvDduaOQz5qK01N9L031wZSoH2RGB0fHTNEHiU
	a57DGDSRujWvE8lymeAh0A+MZNaHCrepUJiXNX2W+zft+ydT8YuD9VJp5k0dYy010XUKyiFdHH8
	jnH6nUF1jWEbKqCJH6yvSGJ58rxFnZq60MbV/m4MJuPvNPDSxV4kNO5hx3Kn/hJ/fHx6khhSXSY
	rdjstxv3b5UUsL97XzA6tZeXYY1TwDvqV4Wd0ODJXQ9X1RvXtPL1odc1Hk5M3jeYr+NCMmfUUlZ
	okg47SsXg8YhM1m/liCCavRdBSjtpA9SgW6c/jybAysgcyeMLllgvGoLFwAYy/QnkFHcemsDE6B
	3KF0b9mY/TeFKr81Bnsw==
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr27383530b3a.35.1798874343881;
        Fri, 01 Jan 2027 23:19:03 -0800 (PST)
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr27383506b3a.35.1798874343209;
        Fri, 01 Jan 2027 23:19:03 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:19:02 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:46 +0530
Subject: [PATCH v18 6/6] Documentation: Add sysfs documentation for PSCRR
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
Message-Id: <20270102-pscrr-framework-v18-6-51cecce4faf5@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXw3V+f91SMv7o
 7cI7ceC7XJGb9aPwX1pV1q8bzbocIzsnIH4JXPA6aWZDtSKMIY+RonCqDbJc6xRC7YPXgbVGcWT
 zEnuqqKh4AhmRLPc2JLlt6BLAG//k3WeWShTVbwTtlOreJXXbpc8JzjDR6bT9tDvFdn24P23VaF
 fExip0n9A081/AYP1aDsOmMSpx1g/7Vzt8XFjqWm5KOpJN5Mx1ktAD8J7FdAbEYXQPvmJtc1RKR
 UISaRwA7xaAtAVFzz5+KlsIkGadZbXFskh1TUqMJUC7Mo3mzk+rqYRWGNxQI95PzIH7o6ZUfJqW
 5P/Nb0RkkXQzKtwyB9AkXPLbTzNkLGfBLuwubns+2cl9U4N988D4U3N0Y619PGBP4hgaoh1bZGF
 KhvwjojyJXOQV54KdZdZltjjiwKaqia0swAJDfT02I2iAm5iPFf/9taCmM3vZP+u11gD0QPGkdM
 mMzlsHpCLGpjJMZspww==
X-Proofpoint-GUID: DCgp8ebpHYkkmbFHvfNrX4_phwuNPt_Q
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX127/yihAiH62
 VZjC4CuqBvM2uFDIM5CpEZwdhgkrxyBIOdEdjhvob1oYV4VIiXDl7api3+9PtnR/psZnAQAjmt0
 CtsAaWnVwUvWd9HR2kjNEFYN/9IWOiw=
X-Proofpoint-ORIG-GUID: DCgp8ebpHYkkmbFHvfNrX4_phwuNPt_Q
X-Authority-Analysis: v=2.4 cv=K9W3jCWI c=1 sm=1 tr=0 ts=6b38a4e8 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=eG3WmpGALsbKIvMRAg8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0
 bulkscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020028

Document the Power State Change Reasons Recording (PSCRR) sysfs interface
under /sys/kernel/pscrr/: the per-provider directories and their name,
device, reason, caps, supported_reasons and record_policy attributes,
including the stable reason token values.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

Changes v18:
- Bump the ABI Date: fields to January 2027.

Changes V17:
- Add Reviewed-by tags from Daniel Lezcano
Changes v15:
- Add Reviewed-by tags from Matti Vaittinen.
changes v12:
- rewrite for the per-provider interface (providerN/ directories with
  caps, supported_reasons and record_policy)
- rename the file to sysfs-kernel-pscrr to match the sysfs path
- refresh KernelVersion/Date
- drop Reviewed-by: Matti Vaittinen; the documentation was rewritten
changes v8:
- simplify and clarify example sysfs value comments
- add note that not all values are meaningful on every system
changes v7:
- document expected values
---
 Documentation/ABI/testing/sysfs-kernel-pscrr | 108 +++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-pscrr b/Documentation/ABI/testing/sysfs-kernel-pscrr
new file mode 100644
index 000000000000..6509f8e28037
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-pscrr
@@ -0,0 +1,108 @@
+What:		/sys/kernel/pscrr/
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		Root directory of the Power State Change Reason Recording
+		(PSCRR) framework. It contains one subdirectory per registered
+		reason provider, named providerN (N is an arbitrary, stable
+		index assigned at registration).
+
+		A provider is either a hardware reason source (a PMIC, SoC
+		reset controller or watchdog exposing a reset cause) or a
+		recorder that persists the current reason across a power cycle
+		(e.g. an NVMEM or RTC scratch cell). The set of reasons is
+		deliberately not collapsed to a single "winning" cause, since
+		resets are often multi-causal.
+
+What:		/sys/kernel/pscrr/providerN/name
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Human-readable label identifying the provider, e.g.
+		"pca9450" or "nvmem".
+
+What:		/sys/kernel/pscrr/providerN/device
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		Symbolic link to the backing struct device of the provider.
+		Present only for providers that are bound to a device.
+
+What:		/sys/kernel/pscrr/providerN/reason
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		The set of power state change reasons observed by this
+		provider, as a space-separated list of reason tokens (an
+		empty line means no reason is recorded).
+
+		The attribute is writable only for providers that can record
+		a reason; for a pure hardware source it is read-only. A write
+		records one reason and accepts either a reason token or its
+		decimal index. The tokens and their stable numeric values are:
+
+		==  =================  ============================================
+		0   unknown            Unknown or unspecified reason
+		1   under-voltage      Supply voltage dropped below a safe level
+		2   over-current       Excessive current draw / possible short
+		3   regulator-failure  Voltage regulator failure
+		4   over-temperature   Unsafe temperature detected
+		5   ec-panic           Embedded controller (EC) panic
+		6   power-on           Regular cold power-on
+		7   watchdog           Watchdog timeout
+		8   software           Software-initiated reset or reboot
+		9   external           External reset input asserted
+		10  rtc                RTC-triggered wake-up or power-on
+		11  reset-button       User reset button
+		12  cpu-clock-failure  CPU clock failure
+		13  crystal-failure    Crystal oscillator failure
+		==  =================  ============================================
+
+		The numeric order is stable ABI: new reasons are only ever
+		appended. A provider may support only a subset of these; see
+		"supported_reasons".
+
+What:		/sys/kernel/pscrr/providerN/caps
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Space-separated list of the provider's non-default
+		capabilities. Being readable and storing a single reason are
+		the defaults and are not listed. Currently defined:
+
+		========  ==============================================
+		writable  the provider can record a reason (see "reason"
+		          and "record_policy")
+		========  ==============================================
+
+		An empty line therefore denotes a read-only, single-slot
+		provider.
+
+What:		/sys/kernel/pscrr/providerN/supported_reasons
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Space-separated list of the reason tokens (see "reason")
+		this provider is able to report or record. A provider that
+		supports every reason lists them all.
+
+What:		/sys/kernel/pscrr/providerN/record_policy
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RW) Policy used when more than one reason is recorded during a
+		single power cycle. Present only for providers that can record
+		(see "caps"). Valid values are:
+
+		=====  =================================================
+		first  keep the first reason recorded this cycle (the
+		       root cause); this is the default
+		last   overwrite with the most recently recorded reason
+		=====  =================================================

-- 
2.34.1


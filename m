Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874329;
	b=tVSJdR+w0D1N+ZxMr6K49kkDli4buFeOS2e5A+/4Rpc+Z1NSclbaj1lJvdew0L6kmuJM
	 fzGoMlNzwtsW7NGh0NrrNyS7AkPcRRVMZZw/cjjyZK50IBzIpn4Sknjpep2r4NJNVIrId
	 Lhlx5NB1LuysGJvtqYEqpivD0eBIc0iAzGLtZMq/to9FIGebqOAghLd0JQtH0HiqjIc17
	 jPnx4t6N/NLDNTVZLwj+UnnxAWswmSlVft5P4eb/BnHpwin7F/AE6A7dwCaDsVCR4bqv5
	 Hnht6oa0E83ODDO5EqDDn/fm9z3vUvTQJ+tyQC5zxahfatWLZovqiPt7dg70Znvhxbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
	b=bJb/FhXIDm6uYGglaj1/qLSPZc/Ww5589yLaXCKunJydEmgcZ68Fb0i4CyVym3kb90x9
	 qMUsCisYvkhwhn82X4XRzxkP3Kt9nGt84rWKqHJUbBHZGzyu4KNbxNI4Wf85A9lF7Fetm
	 T7/QqhHznvBU58L1t8/oG6vMGwyQLagM+dIl+afiVHvtFstQkh18G1z2PAm8miIaI1aUJ
	 W0T/2ed6yC9wHt4OpF/8CvPL7GZS217OriHdYd/uFohVnVl1EoLLwEGbOkfb/ni7CIdfT
	 t213N3MVEIiqmukkhPSg8A+cAccPX2F0WIFJ0tmHCatBrXwO92Jylt1QDRcuidgqf0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rm5ofsNq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zk1Vepmn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EACF606A686
	for <chrome-platform@lists.linux.dev>; Sat,  2 Jan 2027 07:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EACF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rm5ofsNq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zk1Vepmn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026lAh12266715
	for <chrome-platform@lists.linux.dev>; Sat, 2 Jan 2027 07:18:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=; b=Rm5ofsNqPLIS+TMQ
	+/4b4BpyjKmBSMBUrV2qWVWWatJmzCcFcCT5C/ttjwW/8waty1msihgRkenoUqnF
	YkfNycrBAr8h10RqcGtIZiaegudaxnVwPyTVrYfLfLbXgoM3en6SFgKyzpy0jxVP
	HBIZvGitIGcp0SYnpdBl5DtiQTOJD4Zgihh1hbZEfIwRCH5KSqlbTqo03hU6rU80
	9g8pYJKHxMnvYPt4XLXNokNuyl9NsPOqFcqZ4djBUc929ha3CxW904/VW7FUtzgU
	68WZZkAGe1m7zGNwFcEd8EBig30ieFXhBB8377GGOGUzczhHfVD8QBPnSeLXJ26E
	EYqPQw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxrjj8bwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <chrome-platform@lists.linux.dev>; Sat, 02 Jan 2027 07:18:47 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso6789018b3a.1
        for <chrome-platform@lists.linux.dev>; Fri, 01 Jan 2027 23:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874327; x=1799479127; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
        b=Zk1VepmnahobN2NCTSDACc0UreIPkaWwOZzoL5youkFghVxivxpANS1ZNOrJVVe0Jj
         0VEvsvR65KJRG4AAuZzSTgityMHFh6LxbazMt21aeBU1P0PJGR4z5in1p/vCLnGkyNQ/
         jFk8EngJ9Y1menB9ENO0jO0GfI75RHlBpFrh1vCa49noDwzRQXOjZrbg+pH9N3zNbhCq
         5C6qcgS5YPk9WEOkkys/Iy6xxMbAgNCTMwX3F0ku/atpiC8DXYvIsVWOthGqE0UIiILY
         onAsQ1xe3C8fQRV8RmqZRYtDH7Z1Mu5mNTgUlhs6eyo4iGFKnX/gm71nczp0foglpWif
         JRYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874327; x=1799479127;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
        b=U8cOKJyypRm04rT0YP+3gLLuO/H+pSJfzqkIWSBYm07VBxGWaSy9Rh165WYOOtZgkJ
         Q3Ey1clIDg9r6lHBV/SbQD1GV5zsUuYfl8dqJ3bTeQWRSCrF8SsJqYAcBLNxrAm8gFmu
         6mzgvyINqmqq99GYvFbSmPkFdUXWjfektaTvb9ShMk0yOhk5lJPuqOOlSsrP5+aG/MaA
         76xesTFt3rGGESwJjMOWz1EIbjbq+ObqdZmMaBjd7OP6dIW7AiC08AWeROD6+yRyWs7b
         hrzinGQaRJoA0WOvOqxmKcOYtBMGt0afAcSb51cjypReQqvrTr+RZNqo5AE7L4kfOu9y
         WtNA==
X-Forwarded-Encrypted: i=1; AL+hErF5K+IFKulqO9djqS6zAjcZxRz524AGsEXVdV/M1R2dp/1XBsZpSvLelcVowuUc8BZTuPntKvu4ugTqNKOR08I=@lists.linux.dev
X-Gm-Message-State: AB4q+uFwVR/+g8YxiPjRYtAz3g/e2qfhL9RDW2P0gOIrR6eFOS+gD+La
	fiRs62/By/oBemqYclYlvbh3sS40tib45SeFIS6L1pepZaS778XtKuyJ0KcdNREAPVdXASYGY+4
	w2RLLwWdqnjvjiwJ56dnCiR39Rk4ujFXdFkx82msJx4vws7LxMB9pl+/VtfHw6I5vUOQXhQ==
X-Gm-Gg: AZFdTZcpD4r8H3DiM+oopSPBUCed7BVGTKhmtbn7PxoVnr9AejZoTHJuRH0QiV4inXY
	RGiKg9j56XT1cpLKcUynXmRhnSQSVUDjAyR6Cj5jQQaEZBREmG+lLzKYCSZWGGywCl2JtvXxbTH
	dd07R5O6Fw0dSma+GFO9I+BH9Kaw8ahm0n8a84MioHvJjRhygryRpP5Y/i6VsGhXRcM+0Wz7nXB
	2aIHHtT0A5oQ8vw3nteJMZkfTIS0E0GJooCEiooBD+5RDmsa8wJQFGSkGpiA4WMmHIktgquriCG
	IXXjTF68tZPPIbwxHImgSPRYgbWGQAPxlRNY9CqXque49LvFNU/dlCpoNKHU8aosFYd7TBUvHgu
	9gQBu5bpUbESKi0d9aj8JCLQUZjX7ahgcSAl6DPhD/e93D9pbQrhcQ7nqhNRAGDJy0hlPqXa6oi
	qjqDh5b1RWNX9did/tzg==
X-Received: by 2002:a05:6a00:4c19:b0:8b5:94e0:91a2 with SMTP id d2e1a72fcca58-8f274d802a5mr28555641b3a.10.1798874326586;
        Fri, 01 Jan 2027 23:18:46 -0800 (PST)
X-Received: by 2002:a05:6a00:4c19:b0:8b5:94e0:91a2 with SMTP id d2e1a72fcca58-8f274d802a5mr28555621b3a.10.1798874325926;
        Fri, 01 Jan 2027 23:18:45 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:45 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:44 +0530
Subject: [PATCH v18 4/6] reboot: extend psc_reason with power-on and reset
 causes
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
Message-Id: <20270102-pscrr-framework-v18-4-51cecce4faf5@oss.qualcomm.com>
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
        Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: UaEKTOR_co-dP3LwaChUofBJxdozBS0Q
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX9E6WkxZdHsdi
 vmWu5FneG1wmHuEZrjU/9PDIk4k/KJKNGhV8SHyNNEsa56tOv0ppTZdYsUhINTqJFquALjljoc7
 G2KhPPGH0CoZ0XLkMGhmp2ROKSkebXg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXw1ggLEbd7nsr
 QtlzKTX9l74zPgG4VOQq7ECZQJmvfD5kKX1gubeuPXQ4/9/GIFZhCyZCCXej1areJlsG/NAGILa
 rmJ99BJFzDjpMzhOD2xXRj8L0PsrdGz/YmUMLFAUpoty+FHaQfTKHn1cy83wX5Y2tdvP8hoWvJb
 SccBCPKGz5uQBwcpDOV9KKoGTcY18BOfdDgnUoMbEABXwuivB+/bWMt1VeKO13fwAdupzCWF9MV
 IaPCaJN5c+Qi7bVDHGikkP4ge0vvFriRSGTpRpBBk1KoCVft7JxBF9GMecEehQiZUKHRaii1Kzc
 DvklcXvqtDbYTRc1klTMStfyKdXeDLmu0sPZ/I3It0IvvXUhlEcb6fbBi4xNf/7FgbyVg3wAvGh
 k8PjaMWyiAb+8Qejs+fZ4QVmme41+2phUsiIKXZgFM32wFd7DW40uDt/VFbcL9Ob5LHv90pvngs
 mdHQsrZ8DpGMCELDoZw==
X-Authority-Analysis: v=2.4 cv=QbzzLcbv c=1 sm=1 tr=0 ts=6b38a4d7 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=Vje9-6R8i_NmrIIDdkYA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: UaEKTOR_co-dP3LwaChUofBJxdozBS0Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 clxscore=1015 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

psc_reason covered only the protection reasons. Extend it to mirror the
full POWER_ON_REASON_* vocabulary - power-on, watchdog, software,
external, RTC, reset button, CPU clock and crystal failures - so a
provider can report why the system last powered on, not only why it was
shut down. New values are appended to keep the existing numeric ABI.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v16:
- Add Reviewed-by tag from Bradley Morgan.
changes v15:
- add a static_assert() tying ARRAY_SIZE(psc_reason_descs) to
  PSCR_REASON_COUNT, so a future enum addition without a matching
  table entry fails the build instead of silently reading a hole
  (Matti Vaittinen)
- Add Reviewed-by tags from Matti Vaittinen.
changes v12:
- new patch
---
 include/linux/reboot.h | 34 +++++++++++++++++++++++++++++++---
 kernel/reboot.c        | 12 ++++++++++++
 2 files changed, 43 insertions(+), 3 deletions(-)

diff --git a/include/linux/reboot.h b/include/linux/reboot.h
index b0fac2258413..a3ca139f48c1 100644
--- a/include/linux/reboot.h
+++ b/include/linux/reboot.h
@@ -227,9 +227,28 @@ extern void orderly_reboot(void);
  *	notify value ACPI_NOTIFY_CROS_EC_PANIC on ChromeOS EC hardware); the
  *	kernel only relays that report, see cros_ec_lpc_acpi_notify().
  *
+ * @PSCR_POWER_ON: Regular cold power-on (e.g. via a PMIC power-on request).
+ *
+ * @PSCR_WATCHDOG: Reset caused by a watchdog timeout.
+ *
+ * @PSCR_SOFTWARE: Software-initiated reset or reboot.
+ *
+ * @PSCR_EXTERNAL: Reset asserted through an external pin or reset input.
+ *
+ * @PSCR_RTC: Wake-up or power-on triggered by the RTC.
+ *
+ * @PSCR_RESET_BUTTON: Reset triggered by a user reset button.
+ *
+ * @PSCR_CPU_CLK_FAIL: Reset caused by a CPU clock failure.
+ *
+ * @PSCR_XTAL_FAIL: Reset caused by a crystal oscillator failure.
+ *
  * @PSCR_REASON_COUNT: Number of defined power state change reasons. This
  *	value is useful for range checking and potential future extensions
  *	while maintaining compatibility.
+ *
+ * The reasons mirror the POWER_ON_REASON_* strings in
+ * <linux/power/power_on_reason.h>; keep the two in sync when extending.
  */
 enum psc_reason {
 	PSCR_UNKNOWN,
@@ -238,9 +257,18 @@ enum psc_reason {
 	PSCR_REGULATOR_FAILURE,
 	PSCR_OVER_TEMPERATURE,
 	PSCR_EC_PANIC,
-
-	/* Number of reasons */
-	PSCR_REASON_COUNT,
+	/* Append new reasons here; the numeric order is ABI. */
+	PSCR_POWER_ON,
+	PSCR_WATCHDOG,
+	PSCR_SOFTWARE,
+	PSCR_EXTERNAL,
+	PSCR_RTC,
+	PSCR_RESET_BUTTON,
+	PSCR_CPU_CLK_FAIL,
+	PSCR_XTAL_FAIL,
+
+	/* Number of reasons. Must remain the last member. */
+	PSCR_REASON_COUNT
 };
 
 const char *psc_reason_to_str(enum psc_reason reason);
diff --git a/kernel/reboot.c b/kernel/reboot.c
index b93da3ebe96f..5cda915a28c9 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -7,7 +7,9 @@
 
 #define pr_fmt(fmt)	"reboot: " fmt
 
+#include <linux/array_size.h>
 #include <linux/atomic.h>
+#include <linux/build_bug.h>
 #include <linux/console.h>
 #include <linux/ctype.h>
 #include <linux/export.h>
@@ -1117,7 +1119,17 @@ static const struct psc_reason_desc psc_reason_descs[] = {
 	[PSCR_REGULATOR_FAILURE] = { "regulator-failure", POWER_ON_REASON_REGULATOR_FAILURE },
 	[PSCR_OVER_TEMPERATURE]	 = { "over-temperature",  POWER_ON_REASON_OVER_TEMPERATURE },
 	[PSCR_EC_PANIC]		 = { "ec-panic",	  POWER_ON_REASON_EC_PANIC },
+	[PSCR_POWER_ON]		 = { "power-on",	  POWER_ON_REASON_REGULAR },
+	[PSCR_WATCHDOG]		 = { "watchdog",	  POWER_ON_REASON_WATCHDOG },
+	[PSCR_SOFTWARE]		 = { "software",	  POWER_ON_REASON_SOFTWARE },
+	[PSCR_EXTERNAL]		 = { "external",	  POWER_ON_REASON_EXTERNAL },
+	[PSCR_RTC]		 = { "rtc",		  POWER_ON_REASON_RTC },
+	[PSCR_RESET_BUTTON]	 = { "reset-button",	  POWER_ON_REASON_RST_BTN },
+	[PSCR_CPU_CLK_FAIL]	 = { "cpu-clock-failure", POWER_ON_REASON_CPU_CLK_FAIL },
+	[PSCR_XTAL_FAIL]	 = { "crystal-failure",	  POWER_ON_REASON_XTAL_FAIL },
 };
+static_assert(ARRAY_SIZE(psc_reason_descs) == PSCR_REASON_COUNT,
+	      "psc_reason_descs[] must have an entry for every psc_reason");
 
 /**
  * psc_reason_to_str - Human-readable label for a power state change reason.

-- 
2.34.1


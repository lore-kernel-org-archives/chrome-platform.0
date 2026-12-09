Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825629;
	b=QY+oXVUcaSX4tuR8rsTgTinvxclJki7d60SifwqaizrLRMwk6iunFy2K4vpwIzfnMTab
	 sbcZ75OnSOmJGZeIhR+c+ywzII7KsQmiQF9zS4DIwbODYMCwoubbX5rKmznh1QhJCExAE
	 NbqT2gnHHPrsaxrHGvaGcEqd2DT/LFcIn7A/p05E7HDTwIObxw6nn3C9ZLGKSeJmLKXMB
	 U4BBnay52h36Smpc7uLSjgyfO6gnpbuceDZwYdPj2xmy1ziSRkDlT6RenLbVLJ1eRTWsZ
	 ElGSS1ZLXozKug2hJoodqeeEOI3F+tX65xjZp8pLhJH/XveO7DpCwIYRXmgkg62sCog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825629;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=;
	b=RN8X9Bd/1CZxr0sTCQua9YCOnBCXMvhSMUxyloFCGI/fXJl88dm8gI6ry8u0hWQu8KMr
	 rnY2VUp8mEpYMLQK9ykgfd+3Gy+DyhK5/1GI5FukMTMnpdIgG+3hetKlsgYdR6qSKkosi
	 1VgihHwx4Sst4YfFutzJUD1hQ3WTZuLcO9H0JgtM1yt5VyjJTdEesSDz9GvS/1OsWlsCd
	 xN722PLOxUu3+3uravdtvE4T7cqfefi5OHPYYL2o7wvjruGUU7pIVkB0+rJBuw9EmUHol
	 liX1FxfHlEpBofk8bl93oRR2czKakR4evXroBuLR6ZOznG33qVZ5WL5QKW1pgvLde1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5En8B5x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WTAIQ/jh";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E61606A32D
	for <chrome-platform@lists.linux.dev>; Wed,  9 Dec 2026 14:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E61606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5En8B5x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WTAIQ/jh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMc81498682
	for <chrome-platform@lists.linux.dev>; Wed, 9 Dec 2026 14:13:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=; b=o5En8B5xDmJiIfiq
	++n+zhzwS/ox2guvQrg49mQQvdNSrmraUdnzGmMYRJNiMYem+Okjjpm0xw+sKW4G
	G8Mf631Kimou+fPo/Ats1GWZRICCxNqIEF8Tu70MNlcPjYEpE3QgU1qyIHF0PmAF
	qs7yC65XAhwNmDpo/BD4oGu3PNQjeLesmNYlZVyXDrp4XCpiKcpPjXuYpBikb/Xp
	xDsA/mHgrYxtaGUpwlwPfENFGhvc+hbYM0SEXyrB0C9/geQYPMIq5XTWs5OhmCct
	zJvuSX7Wo3euUt/RxhzCKakcOPc5Kb9J5oVRLkCZPQL5dhoYZE0SoZd/9O7BZPMC
	aR6nJw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1c1dy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <chrome-platform@lists.linux.dev>; Wed, 09 Dec 2026 14:13:47 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f033ea9894so242439e0c.0
        for <chrome-platform@lists.linux.dev>; Wed, 09 Dec 2026 06:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825627; x=1797430427; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=;
        b=WTAIQ/jhJBiePqIGIiNl3XMpi67lOA0IABrmqUKxsh1dBk7YLswsMOuirncAsqWw5e
         gYhikZ+n87jFr2AuYU6go2KuWNGap8V0o7lCItqEnjZwUjvfXwIDwWPAv+z1Fv8YhpeR
         BznIAMfFhPwQzA1wREORlpiZiETizk2BhMfIXd0yIAzxWChJf+bOKwgzUc9SPJM4qnma
         moLhu0CNTyDZej2OZ7Nt3YQ3iQzaktFCAixF/Ewv1m0dXg2aVNDSswWugdq3bAVe5mPJ
         5f7JPNddFQ+uhteT4WDAR0ibyI+hzchr9xiJx32SSODFLQA2NGWIjlx+sYQSCB+AFlfy
         8cFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825627; x=1797430427;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=;
        b=e9TijgFHsUAc/UjpmNCFO7Ai+IrbD91HL8X3GS+VC3jG8RFank3H/Oul1HEboCt2j1
         Ft1X5/WxLug4yuQlQ5ZaCFZ3ZT6hyaYIIqMxTTHE7Ypp57uBKhU+IJ4k+WOXk4v1cqyr
         ZG/TZCtLAe3/fogoHVHZqvesLC9rdTuQs9E3ugHChCygzvJuP70Pqk5lgJdx+6c9Ug5U
         Aq+yDtSsQGux+ty0rG0rURT6AHOQxBcANz82H7tlFYtbSxBK8FExDRtJ2/pakr+J9IeJ
         27BuHprmB4yXKbcR0GB4Pl6h55M0lJqN5+QEuTsLtOr7Eoxq7vkNzasoAgAbiTCJYvxQ
         j3nQ==
X-Forwarded-Encrypted: i=1; AL+hErElY5u78w+UnpzT8HCIuoPcWu5SSRWriagTcviQSu5Yz5mKT28ZonwOTtnCEA1nUjJgjp6MLxG4Ah8ZSpgxl0A=@lists.linux.dev
X-Gm-Message-State: AB4q+uF98bGf4DNqhg7xvyctxtpV6H+bmDnlR3+vhTepod44CAX3GJ3r
	QLvpCLKVlh6jtpZ+t/EbWb0iydBNBNHaX3bcs/6UkG7+tXcFcM5v5UydfHGdF6qLKfNAE+NEGUa
	EKERJQJx2YYULVRBsw/mCOw2Thfl7UCoFdiXJAsPgyB+0/o2ZN5adXFicEGe0iN7gJ0GJjCU=
X-Gm-Gg: AZFdTZfiPZ/7FlzjnSrmEWhF39yNuwXE5kVM0XSz/cPd5zbwIXSnkFZzHaKWmuznsM/
	tFxHb4MxfeOV/+nqUtGKsCPO9Ro2UGVf12QVQYvfO9/xWXHnARgWFWGcyScToJwSpBHy1zjFKxd
	lVe8DvOe8TpQ64EcZOtyw/9wo5jDQrPTWQda49vPLEvLIV0u3VUT2sy0Y1zMiuzZOndgWnelvDx
	KHxV0v8E03bXu+/mGXpgecMwKep3XciZqCRu+0lKWZIntDyXVsr+A6+GRaYkvI5h0BXjkcbVwKF
	VKscZg3og2UelhgwfY6zTwUBmZ+wW5Qt8Jv7T2QOxtuiMqJLa/SDxyABAP+l67ydBVy7gfz6kbf
	TJoFGcsS9JOIkYxzRKxBVZvsZew81lUuJnZPeXgnL+O34lms70YJB6PMfTTw7c73GriHfls4hEk
	wMS36iSqqUVynGRfGimKOuHiuHIx+p/lGOeMqWXrtx42El3ItwnmMK8c2winaj7A==
X-Received: by 2002:a05:6122:7d1:b0:5f0:4c45:79f9 with SMTP id 71dfb90a1353d-5f0532b4cd0mr903583e0c.5.1796825626671;
        Wed, 09 Dec 2026 06:13:46 -0800 (PST)
X-Received: by 2002:a05:6122:7d1:b0:5f0:4c45:79f9 with SMTP id 71dfb90a1353d-5f0532b4cd0mr903530e0c.5.1796825626199;
        Wed, 09 Dec 2026 06:13:46 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm6932756f8f.37.2026.12.09.06.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:13:44 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Benson Leung <bleung@chromium.org>,
        Guenter Roeck <groeck@chromium.org>,
        Stephen Boyd <swboyd@chromium.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        patches@opensource.cirrus.com, linux-gpio@vger.kernel.org,
        chrome-platform@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
Date: Wed,  9 Dec 2026 15:13:42 +0100
Message-ID: <179682561941.60750.11879208105143838005.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: DvgWu3PoDuyWQotZF4WuwJTSRtDyfh_H
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b19621b cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=l1JXMoQDoIAOFqskHboA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXwEXCTRvjN+tm
 O3i4koDdUzns56lARhyHFeWtAOanH6F5owUIvEZYRqiH95OMLMYJ/rK+rbMNywU39R7EBKBHSPM
 vNtkCF/scPzYuZwh5xMx+RQrraFdY4ABQ3zZlt62vOVNzyU7kiAYGvH9YtEpif677DeOeq6iS4c
 f1EA40A3ElKDxkib121bUDrvc1vf+s4oZveFrwStIwvPIbYfN+7TP0Krz/uq+96tyxVbDfj6r/o
 8dcObkIxK+cL6TfJtYO9201AQ301AteSFq5u5NU1586AMjMjdFsKvL0tqpZoqQhpArdWvjrs+dr
 2spUiqgmxD/pvUBWVQ7KD7qpjZ2R/zz/dMVHfln/QRbQH1z4tl2HqGEBMnyCp/8F+vfc7sNlSO/
 6XVDBDC+FIG/lTJhaTQM5z5x3RYabzf9/OxR4f13eRrkdQ8vcmmyK2geR9eLAnP1YMDqhKcFDDV
 GS7DZZGjSht1Pr/1U7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXy8NrLf1o8Vko
 pH8xMRHPa3uAUxRwFzPIQd+TvA2sUCGGKdyU+vBZZkEXdBAytmPqdHaG1pz27aveJNUpjeHzk3d
 Kmzc6Mhv8EKNMb+8Gk7UTLhEEvujDGs=
X-Proofpoint-GUID: DvgWu3PoDuyWQotZF4WuwJTSRtDyfh_H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1011
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053


On Wed, 02 Dec 2026 22:45:45 -0800, Dmitry Torokhov wrote:
> Several GPIO platform drivers attach a parent MFD or underlying protocol
> device's firmware node to their own platform device using
> device_set_node() without taking a reference. On platform device
> teardown, platform_device_release() drops a firmware node reference and
> removes any attached software node, underflowing the parent or protocol
> device's reference count and prematurely tearing down an attached
> software node.
> 
> [...]

Applied, thanks!

[1/6] gpio: arizona: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/8edce2e7f1d290d35a51655346ac688586626085
[2/6] gpio: tps6586x: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/50bba14282a4310dee292d6d915454bac4a94825
[3/6] gpio: tps65910: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/00fdbd466ed9d96d7e4b3443cf616e222118bc34
[4/6] gpio: twl6040: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/c34e9d5ef37bc50fd37dbb4667c6314140ce8336
[5/6] gpio: wm831x: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/6c1b116560b1173598d32418526df872fc77c861
[6/6] gpio: cros-ec: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/f4ee27857a15981315d22368eada361cc21a988e

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

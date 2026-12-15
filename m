Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350136;
	b=Sye+dAOtShSIvr1knucnZtFA5bzhSPol07SGib+cCmKwBJcHY9naeaS2hXyvWcxecca8
	 o/Bs0kkZi1ofdeXYq2cIbuu9yUMV111UuussBgV97H9wMqlVmN87in5sslNAlTFwUdhBl
	 6G9XO1tpS/out+AtqyLOiVib17bzkbu6d/8UXRCIzlnblBPfksNI0opPedGWSKXYVaaBM
	 72ryJ8fM+MOt4P5obzFVnSQJ8Xr5vU/QpuqKbHauukp3t5bKTB+NEob51JTbygL/5GOwn
	 oiwgKhFPa+4xCnGJlRa6ElKDixCeTz7rEwIXuqeadU3ASoZJ86dtF2uYD0JaM91dDkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
	b=vZSVj3Z7dwxzvyo7EEqdwtcAWN4gKEkfoKkchE9E4CEkhyENV79vnBhcFeghdvQYbEI4
	 iOi4LpIvv3UdOgwyMWV7z3YdlutaChj4JqhBhfs3mEBJe90QCevQC0ApzZXxiYDorCVB1
	 DH54dFpeKl4+Z+t60YEA/D0hrsfnTAi5w+JE4Q+3nmAdu0B3gM2+OWiTe+YvWaDcVIhPy
	 a9GiiOvkwbKWxmx3mU+2XhgdkDOp+VKPwX8YhpMZryAdUWoKDyBMb+sDOxnOk2ywwwWu9
	 Ud2HvljgfocdKAnq7olAQFHIFDDe7IqJ00XIJbes9I4+os7AfKJQtMhVLI6HX3AC7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lZLVKOMI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gaZoTEah;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9F4606A32D
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 15:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lZLVKOMI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gaZoTEah
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WRQ866896
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 15:55:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=; b=lZLVKOMIkhhXx+6Q
	oBiaprA1TjqK2TJR/3lXofFVYMiea+Gx3+sw9YqNt5rc2rzh5NPLxe1I+YYhDITz
	wDnmpNBXCwlD1uflJaC+7jDPu00W5i6CQfDrRcjv1N8vMvHlu8TtYFJqdNZCh2T1
	vieytRv5dPYEllALu/0DjnpPO6syzl4FWdg/+Z2W+WoAuqIJeaGE1KlKDoX7nx4f
	qUg7ZSqguk82i06g1LLwBF5sbeOfNNWrgolmYGTYPpAQPk2hluZ2DGRESXQTUizB
	aFB8pk2hwo09tgZPnJqz9KzFUMSKe8lkFvOm9FM/b9izeohEwG7k5Noe0AmM99kE
	etn3RQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0apks-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 15:55:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e8d663d7aso17401921cf.0
        for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 07:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350135; x=1797954935; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
        b=gaZoTEahGlRa/wwAM95e20k094R3qFv5SQznJLxNRecV+PUeVn85wsrLDRbLO7GXSF
         6haSxWXo2/GiRH6O5r8jhVBhpOP4D4MjK7fwdRzTepefvVjmgLyY/vHYQYh3gCsiMmin
         z4bn2PAF9N3wVflVz+D0HzoidPSjtftOqQmbtCszuHu3D3D7ByX3RYnMGEnhjZTE8sq0
         P6mkrcbjtLTjtjzMl8SUekttdaBYAYdC+r+tN42fLExdVOBeWrG77HVD2tvqTViGJ/IK
         stV7nrD4I37f9KlZ1p+WwzLGvxqoXpj3InC1vsblwYgtJPpBaxeCPVmdDO3zSKqKGhks
         WkGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350135; x=1797954935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
        b=C/lX7AWgMK/kK4ORC9NXcN3L4HmoRuax2ykdfqJgTw/awuYNWuNa7FxlpqIx+2mLsE
         DTaDhjNrzqXtFix4vmJKZtCVv0Gi7DPvMlA3hE3AFScSXdn4j9Cx9NZ9VtypvFS9T4Nm
         fkOzuFFTZL8iMbQlDFVyuh+Vo106Iojh9B5Q50rtZmihiDbxrppYDaY4HW0r2nDJUkh/
         am9SzQDfCeeY8MtHRKo/yZ7R4+zvTH1C0U4Gdgr97f3WL1siMRpi/LLTr8K4v2kemoVr
         Ktsh+0uS4XAvnPkpXcsfYNVYsSLklpS9iZb0EDATz8vxjo7hDJR9ND5NGtqoj63bKmXG
         AQPw==
X-Forwarded-Encrypted: i=1; AL+hErETiHD1rEMh8P1XRc3i9YoVJeyOKyMPayj2ORqDsLWK9yRCUhsx73JuRftV717H3xVYcK/HW6HPd7NxJLzwCXM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHMmQe8xw+7fFjnbjYBZtrr2C8sLvEa7qVYZYPGS+7+wfJr7OPh
	IWI6+AA0EWJGP+Xs+yalcFYFK5EKZesLeTN7SbzJ/NWOQdB5I7kotUDl8sBwBGoM5TyuIx5+AH7
	h5LKIYHsO7oVPBHAR3YKzBuk0Q6LjC2P3vvQcNCFnzk8jvoGzifjKoyPVOn8QkeLMR0okyog=
X-Gm-Gg: AZFdTZertkVJV+MmBHe0BJZ3tQ0npbxt0qT3ea7yGX0K6kRrzCTZSAcbPs9wZAZudSe
	MXz9KHCthqvY6y4/bgh95cQw5TDnALoQ9RSsN3kkqbSRP7651BuC6n5sS+FfKRLWUMvp/qkkcka
	A3TV494F+z7f9qL3pqM+8Fn7K9u87WVPrheIejUaLDYm+qOQ348QZgX2bS64zVpemkN9yjf8Ifz
	sBTOiysQV7LOgN2HV8MzVdf6jtKgJ5YEBR0taC567Huol1xg5E5TrLyXaXbIpzCaChIixo06Q12
	4KcQRIiDjq4TfDi/1liepr+1yGtAZSSvbrJsBBbMPgiECj9EsLmXbwANskvoE4UiXQIwltqBXAH
	O2rV0BY1m/fJk2hld69ptNCHlubFMhYC+90wREpgALdUe7QUzZGjx0NG3QCszOln+HCtOLsJH+G
	ddw1qMFaQMMptRyQ9T2scbKtPOxEDQfTOz+vo=
X-Received: by 2002:ac8:59c1:0:b0:560:260d:ca3 with SMTP id d75a77b69052e-560260d0ec9mr97931701cf.16.1797350134512;
        Tue, 15 Dec 2026 07:55:34 -0800 (PST)
X-Received: by 2002:ac8:59c1:0:b0:560:260d:ca3 with SMTP id d75a77b69052e-560260d0ec9mr97930871cf.16.1797350133842;
        Tue, 15 Dec 2026 07:55:33 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm89129625e9.12.2026.12.15.07.55.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:55:33 -0800 (PST)
Message-ID: <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:55:31 +0100
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>,
        Bradley Morgan <brads@mainlining.org>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com>
 <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
 <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: PG7jOWz3pFbo5wyw3YavB0MEwsgrjcnl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX9a6ukJ8N+oJX
 11W2G/iFJfqHeQfvO5ypAMKHHlXv2cWUdApolY18BVJCz0qTaPdx2we770FiCa5nLD3gM6rwhL/
 cIMe8BSRMDrQU1+WJSSymOJUvrDcrYCP7JctX/bLM6pCZTU7cgMR/zgw8vLTcXqjP5AQ7p0L248
 MED7O1dtg4QvvK3zMXzN1xcP4R5pSXjPVANUUaIkOf0OYsB2e7orfVk83cD9RVXGx5CkUnrRt+I
 IS+GGaJhVi8O7+y7Pg+kBbAiU+h8QsbkNwE86g83fAHlDQPzxeJH9/8YrnR3+x+QcRH3MBZ/r55
 p1B2AgG7MGXN88NmikYozdQ/jWD0FiMQubeJQ0AqbZ9aA43B9afMyadfALfCZ3Rl0T+vyGgbrr6
 hwn1XITjn+P09DroElXdSsZ0hZd0JA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2162f7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=i0arM5Q4bOdGGHDWnUIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: PG7jOWz3pFbo5wyw3YavB0MEwsgrjcnl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX1kV6F+osMnF7
 PUAFp6q9xWtAuWpi5f0i8so6XqU2TFiDPfXfCIogmrqhy4ZIY4KjXzmvNqCjtNbdjz6lJV+Md53
 3AaRsz4gnFjr3iZOitKcRe+SP7mAsF8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150063



Le 15/12/2026 à 16:24, Ulf Hansson a écrit :
> On Mon, Dec 14, 2026 at 10:10 AM Oleksij Rempel <o.rempel@pengutronix.de> wrote:
>>
>> Hi Greg, Andrew,
>>
>> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
>>> On 5 November 2026 18:22:07 GMT, Faruque Ansari
>>> <faruque.ansari@oss.qualcomm.com> wrote:
>>>> Hi everyone,
>>>>
>>>> I believe I took into account all the comments and got the different
>>>> reviewed-by tags from the different maintainers for the changes touching
>>>> the files out of the scope of the 'reset' area. Is it possible to consider
>>>> this series for merging ?
>>>
>>> This series looks sane enough to me. I recommend this for merging too.
>>>
>>> Let's give akpm a try because he does loads of merging.
>>
>> could you please merge the PSCRR series through your tree? I wrote it
>> originally and asked Faruque to take it over, so neither of us has a
>> tree for it.
>>
>> The series spans several trees, which is why it has not landed in one.
> 
> I was expecting this to be routed via Sebastian's tree, any reasons
> for not doing that?

The series is posted since Oct 19th, Sebastian is unresponsive to the 
different pings from Nov 2nd and Nov 5th. He must be very busy.

Bradley suggested to ask Andrew to pick the series as the changes touch 
different subsystems.


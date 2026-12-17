Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489078;
	b=Gl62avI6mSPMuG8/UTUyenCNevP9YrjAdagcGkaBOgUC3qYCeXhxR5b1CDNIv6VPNqLp
	 v06mOB/YXCBzmoRfP2menDluEQYzAuAaaflpE66SM/AI0vdhFWtOXWpk7qeO8AZ4ZLUcy
	 vJCRc8hvCXe9DWTtbj/qu5bFgT6rb2+5qJwA3JvP4bHg3AGNfL57gXGd/zxZe9UwCqP5t
	 echqX2I9DYnbZ7e9Uuwpaoh/dnbLEe2ZcfL47p9NUFNuAF/MVcYnA8XewkSilmC3L1JHc
	 e7GS+c9Gu5pNL710LtSqq0T5BM+ZvKbvrIcJz1DeIir+jKKxtnq/DELtXLDjBYSadcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=;
	b=iqRExwzD3k1UPpz9YdAaDjIQuna66W+vo5hok8CBgWR1bhzOW72T/AujoWHyOKhYP/th
	 PFguoPrR9KhKimnzt/mFuigtQfX06VZW7VLj54bnegdyGH4bCxodGgdmJvaQiUQapY1aD
	 7U70GMLGTWs4qGRlgFekL0cobcTo5NAtxi6moXq/LaAKtwhtOz+6/s+6FpgKgwTu0B73I
	 2NMEuJ2SLrVP0AJKs7+dhJBZubGKQny6eEIk3G5r44j7CEFTXrkPg6JzTTJNsKUFX+B3C
	 BtOz8ZOarQmXbv6kf57FfiLl6ZNov/lqVnoyHLQUuK4ZtqW0kCcR+ERY6ez+oIzA+Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gOIjx0/2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2Jp+po2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE99606A32D
	for <chrome-platform@lists.linux.dev>; Thu, 17 Dec 2026 06:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE99606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gOIjx0/2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2Jp+po2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b8fI2229447
	for <chrome-platform@lists.linux.dev>; Thu, 17 Dec 2026 06:31:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=; b=gOIjx0/2KSxhIO8k
	rEx8iriT+tHtjzg3LbznOOapln5AISNweW6U6AYlzackbUX2qXs49HD9z0yxOEgY
	EtI8PFeEAtlVPRQWNSS04JF9HrPLzf2GMEKMXjFxEFRD0Z29OO51p+w5nnpcwXSi
	wTaqKi3iQmdqvSCgmGRWhLRHaowVl8V4KvsQVGJ0qUpboG+l1m3MQ0tdjG+ozNll
	Ca9WooJ4YsCKqw+Tbjg9fqgOgSgubPki3so1KNAb7pkMT9qmFfWPVK9C5J3makH5
	xNbVWq7g2pf0M5+PMYe04WVABWhGAyv3v0QEE6tnznseOIfNMJdBWL0Am2O8kqec
	cC4e/w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e2grd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <chrome-platform@lists.linux.dev>; Thu, 17 Dec 2026 06:31:17 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso541046eec.1
        for <chrome-platform@lists.linux.dev>; Wed, 16 Dec 2026 22:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489076; x=1798093876; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=;
        b=W2Jp+po2NeKP2QHbOmHllqg9XmY5/wgK0j/Z01y+Si1sFcjvd4g2+IInp1lFqF7/60
         r3C6S8N4YH4h5XZhzbzwhtW0hQPI+q1jtpJaycw8TQCc1ZEBbAllRANpRqm26RP0iI37
         SuMkoGPV7uaGrmgxVHXBb7jVMvayxB6OEFttoY9BrTrfA2zMGYrlVtC0ShKcSnwriLDt
         HeGvIavxx0EdhRUNXzVK1vwbFeMvJyI10cidSI7jm8GtyvRA+idALERboT1F0OvK8BLv
         PgUrQ3nns5drICl52trZqDMAXl0UYlsKcEbMl709Ck2MuEinZIAXKZj/tHgA9Pk9uOXC
         4ztw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489076; x=1798093876;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=;
        b=fCN09fQlFEaZnDpfNFT+Jia0h69QOl3ViHJL5LFF0rk2uD4CxyelurrqvjsWPRrLMJ
         +hLVmtwu81SkTQvWNJm8jitoage6tZyCVfKH5G7n2nNnNqiTCTCsDtJcnMF8cHQC3g+w
         sC/6d+WE+G1Ib7a59hAFoSwVdmQ2qc7ck3u5KJo87dvWvS5z0f2U6XhGOxldwNZiBHVa
         RXP/GlAzB8sUAsrnGmEH4x6K36Gj0YQxq5RCNONahm9HU7uWqtE/miTxYvHkW86slNi6
         OAxQ2bF8b/Xn1EsPLjUTyyhnJtVydzjkBvbAaWx9WW6xbuyd/Wh28XEMnnFE8Ko5Sghh
         sDyw==
X-Forwarded-Encrypted: i=1; AL+hErHdlyBPwf99oRR6mkpbdgPXF90M8AGd+Ums8SMgh2NnkFTCfEBmTSK+s2+uSaYnsZcVTQAhEmUkjqss0BxYDnk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEITx40n5rrP7PPV42Rf0by/09UiMq5wvWoR0z79TGMFT4zL1sw
	Y3mQHQYkDCDcUG2BWL2/Kj36jknzY6t5s41qnKZmzscDDW/aPeHZGuNfIwUWDSyXxCV2y6guZh1
	X9OIKsKpGl+2CFD+58wpN4AxYCswB7GcDNu57YEPcknED1vVrS+Koky4gElpR6UpLA1/fLg==
X-Gm-Gg: AZFdTZe9Z/jiwchTZ60gk0/cljy7VCYLJjHuuCOC4IMLxUU48eeZst1XNdm1cfhfHFG
	/dtP3gHaSGrpsqOhlmFz566rTack0Qo0ipogA15/m33t27tnBLZJWP9dqKYfX/ziTrEX+ilkOL+
	OpJHJi90Rqh0p4PaX2cCRjPvCQjmVcyuYYXn9MF14G4PzR9XaI0gq1XDcoHH5lC8F5BlWmxzbAT
	ZKKmlAj8kuaV0x6y1mEHBRUedaiGs8GnqxNOWxzkJ3GXVvpeNRMpvfTk3Dul1HSOEeY6Pko5pCu
	thT0SADqAsNlNz2W9Q86cGhOpWgvCzn01toO4yW7BGZvbm82ExW8V3UFnCk2a0Sq6ERn0NlbrEn
	y/iffI2+xOz3gluuqG+OJ7QdaJpe3FYrBWSA6MbGHxSjkgwejPWP/47IsUih2/3KXbXRMyzPvHU
	yDCPl/fdK/rMVQugU=
X-Received: by 2002:a05:7301:6884:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-38a7262d78amr1063444eec.16.1797489076163;
        Wed, 16 Dec 2026 22:31:16 -0800 (PST)
X-Received: by 2002:a05:7301:6884:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-38a7262d78amr1063415eec.16.1797489075510;
        Wed, 16 Dec 2026 22:31:15 -0800 (PST)
Received: from [10.218.24.172] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm17853635eec.6.2026.12.16.22.31.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:31:14 -0800 (PST)
Message-ID: <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:01:05 +0530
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
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Sebastian Reichel <sre@kernel.org>,
        Bradley Morgan <bradley.morgan@linux.dev>
Cc: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        akpm@linux-foundation.org, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com>
 <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
 <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
 <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
 <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev> <ayHt_maLIjz7onaH@saturn>
Content-Language: en-US
In-Reply-To: <ayHt_maLIjz7onaH@saturn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b2381b5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=K77K02VTY8rowxkMp-EA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: Du3-ykpeCLbg2qcN8Mvp1lbGdeemUs6O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNSBTYWx0ZWRfX1Ut7Tk0l5kra
 u0tA007K5cSqOyZZmSk90ZnGx49XgY0cIGEjYxv4m1sIry5iDEOOraxGGjVt0a3kRHHLnv4vevi
 SY5PScn3+M3kGjI+UPCv3GpbtquD7GQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNSBTYWx0ZWRfXwuWrPHU4FHVP
 M0+BMIVROXFity16w1+GPfpJY/8sRMz9/r+cTBKVJ6D2qndQbaID2kHzNfv8RukgTSYaAOwd421
 pjno4YFu//hdBGJVpRYYKy5qkTMyfUFillhDrlVmdAEikvPJC/7ibrdtkOkE5kz8eVkf/vaq0ua
 kdATI6VCiSABvTMFxwlT0OxopPyrHdk7r2n99ilz4+ES4SgvMqWKhSe8cyp4RRzz1RSzZycKr8c
 N4UYci9c3x0ODKXw6toDPukXb7nIwk8bDt4dwHUIYZh3LVlK3htVpV9ZRWSqxV0wVAiClangun5
 Ps3AIMaMTMH8R6KCUvmncb47Eob/xyfiJurcMvKG8dDPwXBmgsEMUo0SWcw7QSIKjHf8dJf7GJf
 NwNBr++oQL0wtsckJVh5idAx+jvLHjRfBThif11YXc55F6y3ysoZKuPtBGb2OqK3aLFrGwq9xMU
 ro3OWn78lInIcKtHfbg==
X-Proofpoint-ORIG-GUID: Du3-ykpeCLbg2qcN8Mvp1lbGdeemUs6O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1011 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170025

Hi Everyone,

On 16-12-2026 07:33 am, Sebastian Reichel wrote:
> Hi,
> 
> On Tue, Dec 15, 2026 at 04:31:18PM +0000, Bradley Morgan wrote:
>> On 15 December 2026 15:55:31 GMT, Daniel Lezcano
>> <daniel.lezcano@oss.qualcomm.com> wrote:
>>>
>>>
>>> Le 15/12/2026 à 16:24, Ulf Hansson a écrit :
>>>> On Mon, Dec 14, 2026 at 10:10 AM Oleksij Rempel
>>> <o.rempel@pengutronix.de> wrote:
>>>>>
>>>>> Hi Greg, Andrew,
>>>>>
>>>>> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
>>>>>> On 5 November 2026 18:22:07 GMT, Faruque Ansari
>>>>>> <faruque.ansari@oss.qualcomm.com> wrote:
>>>>>>> Hi everyone,
>>>>>>>
>>>>>>> I believe I took into account all the comments and got the different
>>>>>>> reviewed-by tags from the different maintainers for the changes
>>> touching
>>>>>>> the files out of the scope of the 'reset' area. Is it possible to
>>> consider
>>>>>>> this series for merging ?
>>>>>>
>>>>>> This series looks sane enough to me. I recommend this for merging too.
>>>>>>
>>>>>> Let's give akpm a try because he does loads of merging.
>>>>>
>>>>> could you please merge the PSCRR series through your tree? I wrote it
>>>>> originally and asked Faruque to take it over, so neither of us has a
>>>>> tree for it.
>>>>>
>>>>> The series spans several trees, which is why it has not landed in one.
>>>>
>>>> I was expecting this to be routed via Sebastian's tree, any reasons
>>>> for not doing that?
>>>
>>> The series is posted since Oct 19th, Sebastian is unresponsive to the
>>> different pings from Nov 2nd and Nov 5th. He must be very busy.
>>>
>>> Bradley suggested to ask Andrew to pick the series as the changes touch
>>> different subsystems.
>>
>> yeah, but he's seemingly busy too.. hmm..
> 
> Sorry, in AI times I receive patches faster than I can review. This
> series has unresponded Sashiko feedback, which looks correct to me:
> 
> https://sashiko.dev/#/patchset/20261019-pscrr-framework-v17-0-69ea6cdf4731%40oss.qualcomm.com?part=6
> 
Thanks a lot to everyone for the reviews — I really appreciate you 
taking the time.

I'll address all the comments in the next revision, including the 
Sashiko feedback, the ABI Documentation timestamp and copyright-year 
updates to January 2027, and all the other points raised in the thread.

> Considering how much core code is touched, I don't think this series
> is stuff to be merged after rc7 before everyone leaves to holiday.
> 
> Assuming the Sashiko bug report needs a new revision anyways, please
> update the timestamps in the ABI Documentation (and possibly the
> copyrights) to Jan 2027 and I will handle it in January after rc1
> is tagged.
> 

Completely agree, no rush — January after -rc1 works for me.
Thanks for offering to pick it up then.

Thanks,
Faruque Ansari




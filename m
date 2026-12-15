Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348311;
	b=Ub+lfCbEdu1Jf0LZ2VVMdyuKp9mwYrAT6xlgMRtDFgeYVohx1ku0pED4fa43LEA3erSO
	 oxNVAz6xvjzTvLDmWUU7MnT2dJBGkuEjPZphO8kPe0Q1h7e0KvNDsJaJ4E5uXGpdYfPkA
	 KxPmbUjkJ8AaAinth7qi0lE5hsGG40b7yytjYZvi3RvgU9KZyaUfEJ3JPpRDL3IELXDp8
	 WgMjCNmnBKCSpR7dhb+kHoVS5nVE3PcosL13pBbQgGK4oLJ4OPHGzxSahtJ+TKgSTJDTD
	 ejWD1MZ4zICd2kw5TwMrF5wIrZ4YvxP+fieVjK1OkjJVQALvorM1+rBVnQFEIDtWfyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348311;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
	b=e1ZDZf605YVEzwOreaGkSuIao1T1AttfcT24r6kaDB1mJPSSLDFgCRIpq/pwWhz868sA
	 4+hxiBnpfcXLXMjO80IxHwy43Zl6V6X2ILtepW4iJMxlViAcN88YJnV5zD0UrssD+uWn6
	 IERGp2TZcybYUIFRxpZLbSjhEXbjwjt6Qpklo0i7B4ehvmM1auWgMuDIVcg80BVZon3Qr
	 Qx+WwnFe+/nN7ONG9N338ElrOS2Uu9nh9bs2F80eqbW/AfU10Ft1t9RtmbwJmhiRGJR7q
	 6jLrm540J3phFIq8zAEv+l6rC2ToqTuzojePRGV/YV2ShQbMYgn00Rz6+nm+Gf1aOmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GmnlS2Tr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H/h5wCo5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFAC606A321
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 15:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFAC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GmnlS2Tr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/h5wCo5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1qDf469255
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 15:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=; b=GmnlS2TrCLFpWyfI
	nbM1trbUbKHlconZmttqy1GG3IfBDCpm5BFRnf5PCwUI0jVhd1EZSiAP5eiv3/+M
	aFh4MjQ4vmK0NLFzux6gOk+IkH35j8K0eJmPBTCFG8oXBPtQUtpeon4ixGDs0o6F
	xvIjtY9zZwIP+lOh3LK7BNLBQafUUoSKgOQq055+ycwb2f4M8B4pvgl2c+IThXsf
	e0UDSqVvHX1ipN6VsNxMQ9jZ3yFsayYr+YluROc8Yv4gExhXBGaK4Gzyb2w9A5qB
	FayTSMOg3gNVW+Fbb8xzKrAFZs0gRj3Ek/8rcCH1A1LJkWdqyu7IWP8tey3949ro
	Zlq2KQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt3fg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 15:25:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17b9759d2so14422735ad.3
        for <chrome-platform@lists.linux.dev>; Tue, 15 Dec 2026 07:25:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797348309; cv=none;
        d=google.com; s=arc-20260327;
        b=dtmMVBRtkE8judjLQa20XrhHta3b4rsUltgn5aNYtQ/pF8HPdIYFW1gyy+PPsdESfb
         hX0awiKGtaNfgHf36nLDrVNZ3GA6RWevNHwJWlUW7KPLI0FRZ0DG44S13F1Ze4EUXfES
         OhhJIT0BR39Gpjw2aCLGf3rlW3qQov++CAkGqCiosG0BGGwstnblcGNkY3kNXfMQNkKT
         /i86rNrfGLsZ+OmYo7/9f3kDZuJq8UjdQj8SAF6FCCl/d008B4Of/hEwk78Uh0lKXmO2
         wUvuWBQb0VaD+DN5wfvILG/5qqiXFRilLYJPXrw0qEdwgoUwnNhQxR6ITkCMdx1eY/nt
         3o9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        fh=dwOkwj9yY3IabKZ4VQRJDpJPcVlmw+ft2pxM7rNuFvU=;
        b=busOoOBfROv3UbOUtAwGsBLIkDGwS9oLHRRauiVkkLZ693o0bTSC+7dZYbWkGxvi89
         cp0QK5n19Y6k08keihP3vUuFSN/M5WGSsPqwl3sGXEFOu+JESJC/qrg9rvjgQc3jMSi6
         I6V1CdI9BxzKGYoXbBNdca3sbTJT0tmiaPsJGZ4LhSA9ygtMKHwyzg8rPf4DgfVPZRaP
         bOdwzsEMeyxY+nBVAtyQ/qy3dx1qvgtGFjtAaNxi5oWR3Biri+PWR/R7E8veuWQ14kSU
         UvqqXaZXH4S+KEf9zVBrGuAo8K8fIuEspMVdiKo8GhH1LRxrns6TnpUI1rumVZWp8weM
         VVnA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348309; x=1797953109; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        b=H/h5wCo5zGJp3nrJvNJ114E5fdwdftlaFxmuxvPWPZY7/qUe5MscK8fo+f7xXM5MEh
         G6KTr/P7JZDe6R/KDD/BxnyGLFXElq+PU9Me5LrFfbJGp43rjDDFmYcJGv5LiLabgs6y
         Iy9JLWgyogMOg6y+cfq257cxj6mfkRF3cAbdyWH8e3+i1TntlCj/ULLuxnxil/fdSIPH
         YxhCmH2/upOuv8VaxuvESCiB26QEM+EBqveBmOdKPHSY/b6xYmQbXo8dw/e3gcnAm3FA
         d/s3eoM+McePqYzo9+27vN9RSARY4bu4Opdx1DzOgn/tJAg1cwZm7K2DHnUrlQ1cIdHO
         /5Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348309; x=1797953109;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        b=GoEBDesx4k2vYQysNZaJMTiTMN5ZhnjW+tcwb34rHY8mtg172lKyA/qFyiobZo586R
         lgbkm3T5iprnSF3Ga9nKBytHAYKk+Z+0Km+tTxnYuXuRh5NUe4Z1QERa/hQDsL1Hxofz
         U0fYXIC9hOLzFa+d/iwzA9VyNfziAeHDx2rStzAWACafOotUp5PTBRr5k+PNwc6XQSRI
         sHcNNzcQSaS/r91Nw7BC5KX5eC10VHsMF9qLGbxvrsMHHI/35wWOyX3GVSXwhSdctQHs
         gL6xirm1TkSpvx95kADN76Q8JVEfu2A8qaS/kmsMxwJFF2Tsm6veDAXAp9KzHeV7mQZM
         Th0A==
X-Forwarded-Encrypted: i=1; AL+hErGavKE3wLXyOcqRhmaTP2QHkvUhZCYGbQxnljphvzWP2XPHyT0j4OddRq5gEdapN0FcrrtB6LVgsK5pB+naXvg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEebgeCZY3ZXp79HjwswraDi+Zz8psj35Ermgv33WN52sCUmFwQ
	opKUFQuzUdp5rW5bWVC3wvUzZGgES+QB9c2HRXo2ydbLumIa95LtChvHJDeOd+WkAYW+eJAZonV
	+iyaFZZeaJHB0jYW+CrYwl6bFb5CMCa9BfgxFZfRCL8Jmr9a2Vxg89Vex6U+SHV6AMGmZXAQOJh
	EB3i0a+LxPWqcJ6O0RDntVoJHrqn4Egu3NtJmA4K4aSkcYuw==
X-Gm-Gg: AZFdTZcBeKyTmJVlHxGEjjhTor2d8Zk5PjiYUYEQ69Plr5ZLSu3ZcH9rjnhCsq9rLbA
	DnzHZJD087XIggMcuTff5Uc+5RoRzUkpcAzgOwnnIwO74g6Sd39glmnrJLo7+L65LcRQNzPKg6Z
	pJI+TdM+NIe4sPIwEKClm1vAke7/CPDrMe1TZMX0qitR+Tpl/XROzP8dDiiiJItwVHikPS
X-Received: by 2002:a17:903:2ce:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f504802db1mr29497675ad.31.1797348309065;
        Tue, 15 Dec 2026 07:25:09 -0800 (PST)
X-Received: by 2002:a17:903:2ce:b0:2f0:b56f:d865 with SMTP id
 d9443c01a7336-2f504802db1mr29497135ad.31.1797348308404; Tue, 15 Dec 2026
 07:25:08 -0800 (PST)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com> <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
In-Reply-To: <ax-ygsVKYVAGFGU-@pengutronix.de>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:24:57 +0100
X-Gm-Features: Aa3M54qevu8uVUMgiVpYRuZrQ2YSR9B79SgIBKEux0hvHyCIBkvwWxIos2V4JlY
Message-ID: <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Oleksij Rempel <o.rempel@pengutronix.de>,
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
        Ulf Hansson <ulfh@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>,
        Bradley Morgan <brads@mainlining.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 0Tx7NhH2H0mGWu_MGFwz3qq-v77RiDLj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX5/Z4V/kAevyb
 BOU6T+L7SdCRrgEXXVW5RXUiMOYFBqxwDj6/xoyT/EiAYDiDum9X1vXhM5Whan5TBl8Lb7s9ieK
 5CwG91KWPrBcoREwKe8ztrSCj2h6PbI=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215bd6 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=5rNmgTNk1nC7loBa7fYA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX5yVDZDoWwZmw
 3EIB0ESYNCb15GI+akK7cwohntlrOeFGpJpWyouEpyj8wuYdjJNOWz02+X3fTfYW71Q/DlkIL5C
 DXC9VEKwcgxkXV6arjsjHZexTNmmBodKzot3Vh5yqC6sXUbx4ruzJDR+g1J/TRdeExJp9wmkzHj
 9M5gieTC7f9WOt5r4c2CneNG1Kl/d6b2COIRbppjgRq9YeuiKgisfy/I7Q0K246oFzghn43L7hn
 KYHm/1enCyRgHsRSO5Yx85S4b12rTnSeuaxGc2rbrwVsX+RfH+i7QLWB5tB3PTUvshj3httu7oe
 SA349oLDxKsPEu3Lz50sTa1WztaUY7WSywzEcOYjnTtRVaJrzK+YkbDLjbjnqfuxhIna6bzULQz
 eLloo8RzHSmA9sryu13c50dI1nSZLHCVC1dDS7mzMYVb/MQWHKwIWx8G7Cg72eKf+CtExWXI9mJ
 o4HMC0D1pc3P2onwyAw==
X-Proofpoint-ORIG-GUID: 0Tx7NhH2H0mGWu_MGFwz3qq-v77RiDLj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1011 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150061

On Mon, Dec 14, 2026 at 10:10=E2=80=AFAM Oleksij Rempel <o.rempel@pengutron=
ix.de> wrote:
>
> Hi Greg, Andrew,
>
> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
> > On 5 November 2026 18:22:07 GMT, Faruque Ansari
> > <faruque.ansari@oss.qualcomm.com> wrote:
> > >Hi everyone,
> > >
> > >I believe I took into account all the comments and got the different
> > >reviewed-by tags from the different maintainers for the changes touchi=
ng
> > >the files out of the scope of the 'reset' area. Is it possible to cons=
ider
> > >this series for merging ?
> >
> > This series looks sane enough to me. I recommend this for merging too.
> >
> > Let's give akpm a try because he does loads of merging.
>
> could you please merge the PSCRR series through your tree? I wrote it
> originally and asked Faruque to take it over, so neither of us has a
> tree for it.
>
> The series spans several trees, which is why it has not landed in one.

I was expecting this to be routed via Sebastian's tree, any reasons
for not doing that?

Kind regards
Uffe

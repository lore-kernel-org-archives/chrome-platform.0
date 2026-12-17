Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492629;
	b=CcuP0SkAUgj6AzaaRr0uenPcoKShQrCsLWaJEsDioxSaKJbCHfypWrpTeddVjOlgOojp
	 /yWDauyxXebgXT4gMLUu06gUTc6wxIdZPJH3o59plbr5idak86+lNLOuuUDHSFwjHv8QI
	 uqOAiZe8f974s638MAPaFAP5jRwaHsDViAqDszW+qHeaUreF5RjH73UT49ahfvVNU+653
	 HLSGYJYEhL50HUeQu2v5VvW2CBjbD7oC1Bahrl8fviK6rD0Yc+bqig7sp7eqphmDHw3LJ
	 LhDgBFWsD71NU/GtLg7Sfyt30mp5k1wB5cS9TLMW0Ch58R4OlA/y/3WxTwexhVL2wVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
	b=ZOtGKeTCyw1GYBtduLHlPEeK+krdgnvLkPA2oJ4u3EucvuoHq9Cs4m67aUMKuuhNJa1q
	 WgMLYBRJl+QeM2GBDWsKreiVg4nqNim70V91n9LVH2NkaqOSk0VzNvrpRmPCfc7XzQgmQ
	 vW2ogR0HyBxclrO3PV4y1EkniecQ83i41ekjpg+cDPauGuG2uncxxjw4KcUG/CGjGxD+i
	 IXKez/sQewfW/fmPx6g+cMsLyoYvD/aHfGTzpPXKyIMkPlqyIq8s+9D3X9EFwtbcjAKNH
	 VclKlANNmRSm5GKeurx9fnyasSns9eSLhQQ6bJfcvDUACgiXdn3Nv44dblqrv85wnEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdpFA7qv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C369C606A329
	for <chrome-platform@lists.linux.dev>; Thu, 17 Dec 2026 07:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C369C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdpFA7qv
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f0c6476ba5so316748b3a.2
        for <chrome-platform@lists.linux.dev>; Wed, 16 Dec 2026 23:30:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797492628; cv=none;
        d=google.com; s=arc-20260327;
        b=aZjtKQnmLjFKsRVbgB/swiqaEqz4nySc+SYGAIR+GpPmBjlO4mNbU675xyREO/aJsd
         KDOREqkm5S0ZwFiq4DD8ls7GMKzfp3TMezZRLIeaZEQ+9ZfBfkqUL/7htmHXeGZ/saxt
         tdZpxtzTpML63fPkMJQaN+4YUgGToHJNw/AAYsPKQAtpn1eRJ3n6HYXBbWs8XjhuXVtW
         Nmat3E5KtUdXvjYZ0Ul/pGqHBfh9vDyaNlmW06955TZbT8+i7V26A0LtHdritIYbvjux
         vtNWZePMIHolFD5TbfPT80h0ZpYVLKW63G0mQA61G/zF5/JG19YAoe5KGXEiB58R4MoM
         enfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        fh=ntFb2psMTARo3Ozr/WrQis1DXt9bj/I3Zu++HwEXju4=;
        b=DIMHL/lR7KBQB+J7sksDCuLs/krrB52+FAvDg22ztf6EbPM1CZ8Sh4fTiajrMtqw7/
         U6FqbbRTyoWcQrkwIPEDLwXaalyGDr0jgSukGrZpbT6YQH66+9vCS5ld6UpJmzFCtQ47
         Hh1wUqdpLdlNsS4cZJXX8/nS7T1R5wXtVPcUJlgW1M+KiEiNVcH0GDD92nv3SRIY5NIG
         7u4NJB0T9JlzJDBKJLOWKm7QQX0oiKWhK3lsqk35FQK2ugLzNjjIABpqu0qaOIH3W1Ll
         9lHx8uNw068eGmVkGW0QoZykDxqEONkClx1RZoztdgixGGf4dNmmCDzZ5mmgt1UJig73
         zZiA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492628; x=1798097428; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        b=PdpFA7qvhBvSQv3kxtNLQCBPB9Koc59NweafP4/vj9kTnV/Xtsak7jM/H/tn/rJf1O
         MyD6mEfxIriUPwKqvqpMD2maPWbdZjYOkWtNQMSCwa6bNxG/GM7F8+333TQtnQeVOEvh
         CRpbAfe+eSkKB4sPtngMHi4A4KHPCwCcYwTX+rg5HmH1YGitE/ekjv2/Yp4gOvhKgxLB
         FMjxTG1yojaCbsDn16oShNBO1Q9kHyjR6/9APqwIi09QRh3Rvg+zrFWA5e+GyOHA+34N
         OplfFJV5bp1VgJ4p/f2Hu2ouC2Y7Ad9rYjkYiooJ6gr8D24D1mJufXrZP/wvZBYQxql9
         PytQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492628; x=1798097428;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        b=RumYZlLkSQbsHNjzLthirQb+/mr6qFnzHDFLZKdzfFrZSrfPFhEvlIPdqhRnTEozaM
         vJtqFA7p3cFBx3xtCCOidqT8E98sXahNs0g0QjgenB7VKDJfkXMyqYqhE8+aljzMZCQz
         5wyp9H38g81bP20gmVUb2o1ZZf0DqU2uID0aylt5U8VTe3vmmYT8R3O/OQQD9VBtAJH6
         d8K14dpzfv78sYHskv4RE9WViaTFYcNcjAnZKbTz449HCm8Z81ZMLrTrjhg/ZiOYChW8
         dZ2MOxIWRvgUjj9DQVATtbOXJzklXzBlIHD+V0zKmBQRWDPcs2Uic0ixgYbeESqRRrPH
         m7Yw==
X-Forwarded-Encrypted: i=1; AL+hErH0+P3da4GvPrYgR2LJiejyz580i3euUBN1n2WVfaXTTsVVPGzcbA5gbytqNX71DEX6iPtFjdilRyDEbPFO0pA=@lists.linux.dev
X-Gm-Message-State: AB4q+uG7SpUo49778AmEwLBLaIJd9/M9sXLmVAyqylHW+pOzi7me7bwG
	9hI/41McHU4a+mV9ymYQ6FawxQ1wJEfrCwIhoDssvO/XHd8uAmQHjvxcavOTOfJqqN9DVU+gYym
	qip37BJBxnE7hEmV5gja0JH4dAkH6tc4=
X-Gm-Gg: AZFdTZc7ho5ECnWLklN9Viw/KG5n7rUVEFY+QI2p2qot4hpU0hP+3iDVNhPSZCLQ4+G
	G6OW3bMBxVaOpcMewqS/CKcKrEM4zM1fd9D9l+i6dGO7Ra3Go3PCEXzgKxqS4X7jMVRUl/3Y16r
	8Nf2httQe2CuQl7Z1YD9E73t+hfUN450ydKr+oNi98bs2h6vFAbAFK1N8cEUrRMePpn70QkzGW3
	SVoD/6wijVjgeQv6Nrr8YoL3MB8ESNRestcwdgVP6dpNggczlqOfB9wsmhyEIlbZAfGI5gG/0gB
	YLoZ2GzvP0jokgP/AfWd/nfIqvPHe3gsH3V52prnubiOb5pVMoe3uJVKiRsd4Ur086aBuXgl/MO
	fJRj8GgJJjSekeE4pcva66dTvlG/TN3JhtETSJtNBhrJu08Il8KF3llJqDoClYRT7+eTPkp3ecP
	VurbnLJBQihtLzxzgn
X-Received: by 2002:a17:90b:4c89:b0:3b5:728d:2d18 with SMTP id
 98e67ed59e1d1-3b96f55add6mr843295a91.2.1797492628151; Wed, 16 Dec 2026
 23:30:28 -0800 (PST)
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
 <ax-ygsVKYVAGFGU-@pengutronix.de> <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
 <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com> <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev>
 <ayHt_maLIjz7onaH@saturn> <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
In-Reply-To: <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
From: Matti Vaittinen <mazziesaccount@gmail.com>
Date: Thu, 17 Dec 2026 09:30:17 +0200
X-Gm-Features: Aa3M54o1ljZwJ-jqRKh6UvZq8LcpRiPZtAlYEX3YYRXvykRTxHkdO0iZVT_6NBU
Message-ID: <CANhJrGPT=OcZzDW8bb-mMNS-m_vUgFWSZNscQE9Z-W+hdHS=vQ@mail.gmail.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>, 
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org, 
	Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Guenter Roeck <groeck@chromium.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev, 
	avaneesh.dwivedi@oss.qualcomm.com, 
	Umang Chheda <umang.chheda@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>, 
	kernel test robot <lkp@intel.com>, Francesco Valla <francesco@valla.it>
Content-Type: text/plain; charset="UTF-8"

to 17.12.2026 klo 8.31 Faruque Ansari
(faruque.ansari@oss.qualcomm.com) kirjoitti:

> Sashiko feedback, the ABI Documentation timestamp and copyright-year
> updates to January 2027,

I have never quite understood the copyright year updates. Why that is
done? I have always thought the copyright year is the year of the
first publication. Year when the copyright begins. I might understand
updating the copyright year when major changes are done, if it is to
avoid copyright expiring. However, my understanding is that the
copyright expiration is something like 70 years? Thus, to me it feels
we should keep the first date just to avoid the hassle if someone has
copied the work and published it _before_ our advertised copyright
year. So, to me updating the year is counter intuitive. Well, I am no
lawyer and there may be reasons I am not aware of. Hence this genuine
question why the date should be updated?

Yours,
  -- Matti

-- 

Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~

Discuss - Estimate - Plan - Report and finally accomplish this:
void do_work(int time) __attribute__ ((const));

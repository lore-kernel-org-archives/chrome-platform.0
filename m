Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736227;
	b=g0mEzrtTYbwJ68MbPlK2sz1ugGduO0zTcpfUv394jDxXkBEhUo5aCJgLE4ZrokGRrfTr
	 PpH/adP9EiirJhXoLrGKdWbAABvKj1vX/Z8mNm7PpbDLozuuz9umq/1dTbCIsKxtkuD6u
	 Tjy5c+GODf4e0H9ywLR5cln+QM//p049JZepLrWRXZYI0Emglc1apLi6yVioMXBHjkaWM
	 +UJMbn1AusEXBwr7exXnncp7POBv90LWVT3lKakVDySf4TMWqMTbLpn7ESx4CkvrH8UqL
	 F/KKYABCFkvh1oAu5iHvLO2WMx/6hnLhesSnDo4mURsqFe47dWqc3TcrcmBglzZlhZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
	b=Z/O7KpbahVofFYrKupvw77bR91pBw8gbC2ZnOmmcL2qoqNr67K2M+L+mu/ZZcMU8cfVV
	 jN6QVJXMUEwByuEwOamq/Meewogu/K5ALd81oNX6dymnvC+Cc/mZdhVTVla+/XRQyRDZ8
	 rh/6ESBgOvwyaXTEJoriwGg3HKQ/FmU17f1ZAgRZH04/1ANSTdBRaxVYdL+dRZP4kfGRz
	 n66W8PKvFFok5jro99gzMVT5/4PjhBD5/YMT4lnuCZnvzSanHH/jByRoOvCoQPxlg+n+1
	 r7TCzjdMmIMCENsri9kGJkf+cbCLuITFjZlIHz1hurjeRvn5ONuiPuJegJuOTJ/RFhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ee620QRO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E010E606A32D
	for <chrome-platform@lists.linux.dev>; Tue,  8 Dec 2026 13:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E010E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ee620QRO
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so959553b3a.1
        for <chrome-platform@lists.linux.dev>; Tue, 08 Dec 2026 05:23:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736226; cv=none;
        d=google.com; s=arc-20260327;
        b=SpwNjjGpjmmZnSFf2kRGJw2WkZTQk55uuZJnwsl31ymwkKTQyRwnTGogYfI0CriYeR
         ihe98uMYztbaoPpWLPdKD0+Tfv2qn/gHEy5DvMlhf+jzI/JtTQsklhGeVnNsOiNFdQ4l
         s6h4e39DDGM/6tv2Nadu/ykhW/rYeL0W9UGOK28SMQyEpmZMuC7hp5hTD4SyHRQ/zury
         9zz0YzH5+YnR72GVt/I3SfVr/f8AHP7W8AgaZlHfG6zvmSKE4KdP7AIOBfvu1z+9SjY5
         GcPrE9Q9y5L767UmxEfObP2G2kbkR0PLjU5HS6T1tP1b5LJfPGwy6CRD2jum5EYyt3g1
         Ar6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
        fh=/gBa7JwIQQHO7vpYKp2n4mtJVr0DyTSwBN35m/UGJUs=;
        b=I2eOrPJy75EWRexLuSwRIxTKOnq9mgPkkce2kAVHSZdzrgbuZqMJ0SuhpHLa4JSaCo
         FCgWcJ++q1BCCURo5IsWAxWcvchz7Gj2AVPpsZl0It/71lFYEhlAfl1L5TztHoc1mQbk
         bMuGwGAYllGr+Ju0CwcThKBkRlv4YutegnjhK2O5ROo0Mlkx1ZpYCuvyBIbKdnb+2kKe
         RICzXhItJ/guwqU38nGpp50DEQr7fHE0g3aNUcFFWU1rqlH4c0YHvZr2ShshqkS4a8dj
         M6jj1NVGAUEYy63Ona54vzJYKs5c6Smr2LUzPwkQ97g7AnXAfd2LFUnv72gHyEOqYUv5
         KMng==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796736226; x=1797341026; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
        b=ee620QRO+3/Yv0/FkwcInrc3AE4T9I+0/9np/K1b6vI93cWJ2hhzxRACm35T5DM+pi
         fDt5mzZXim3mV9nAJagwGwywXsIMZBhqRoShcqVi0Vzyi8paFML20yi0+TBTd3OaFJh2
         gT38XQqNzH7tdj2NgGpsd3ebh5fxhn4UrT+dA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736226; x=1797341026;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
        b=YXUE3NtD9MRb6PBG376C2XejeY6kDlJ+LJm8X5k3NiYTcb/33LyUmJrLf/MnHkGawa
         5UICTqWWvfI9Ry5c6FYhzTzTKWE5UtsZ/oAO4GG26VoxZxBpx89MErD7cMj9yUPLSDqf
         1sr4h+jzzSuvU1tPBCbD7veoeGbVWfa0aR6B+rIICkyZvSkPAdRkgqjVCOsJZT/n6e14
         UqhmLfnpFbXdbNcOXZWH/f8tpsaXT/uCt8hlWclOmm4KnY1dDxUHwNg+42i//6OTvAsO
         hnNbGigCY/5u9jrWtTHQnxgfljJ1aJqUH0a7wSjf1XwtEwK7tvUyJbTRPXcZnQX6CA+n
         aU7A==
X-Forwarded-Encrypted: i=1; AL+hErHQp1PvEzTiEwRhL1HZO3miK00edLvtmsqqxv9L7K52F7+p80TzQJiR3p+5xqiFRW53UoK/gslC1GDBUJ/n38A=@lists.linux.dev
X-Gm-Message-State: AB4q+uFbFEL+7PAQCY5+VgPBX3nP5ICAMxeFygEEEQLsaE/8JT51Y64q
	sTGUA9UqPRpZXC5yQXnF3OJxLHdWdnBubpEDaxwOXdS38UcwbHsCrfCyRniH9qP1OdDW+Ty5SjR
	Ki6WNyFi/Fx40EqQHFMZnebidUgn+EL6Bm+FYA6x2
X-Gm-Gg: AZFdTZeKCrsKrnm9KeW7uAY9ztvQ+xUg934NGx8yDPUadQiyxOYyPDE8izDYTFVzrzq
	6E3pBLA88mo9Q3GqPaHoJ6mfXCLy8K6Spjpio/eLgA+y/y4ciuZ64irQArrA2Ct8Kzq5792jMLr
	8w91pqZj/BFGnFRJ8oRtjLQCNc5UumiYPh+5/SfmydifVasxNBCvZcgSP8L2BqHLdqirz4pBV7M
	cPsC7AG146cNBkx+hLKH4OSYAznn77zqGSo84XGF8Tf+ecTU7Q6ZP8gXmI3zmEf7Pcw7VE5330m
	ctC5eAzINy3ujEk+GYVG1qdR8tGuk3z328XtuzCvPEn9wQRdfIzsRJ5EKNbkuCtWz6KB1OrGrcz
	x7mTAoXLPT2WRkMFu3z9S0nV1rwitktVgG4Nr26DVRKHbNr5oB8wOGReU3+060VyVn1Hu
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id
 98e67ed59e1d1-3b5e0603ab7mr11034492a91.19.1796736226138; Tue, 08 Dec 2026
 05:23:46 -0800 (PST)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207105439.380-1-luob87709@gmail.com> <20261207105439.380-4-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-4-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 8 Dec 2026 14:23:35 +0100
X-Gm-Features: Aa3M54oi7w0m5fMl5GpNwsmHI5DHZv_iO08YBdu5RPpaGZPp5-4mXIeXix50C54
Message-ID: <CAMMMRMdk1vfR1wfyc9exgyymHDEdemGEeT-spqB7QsjaoheUoA@mail.gmail.com>
Subject: Re: [PATCH 3/3] platform/chrome: cros_ec_typec: disable altmode work
 during partner removal
To: luob87709@gmail.com
Cc: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org, 
	jthies@google.com, groeck@chromium.org, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:54=E2=80=AFAM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> When a Type-C partner is disconnected or ports are unregistered,
> cros_typec_remove_partner() -> cros_typec_unregister_altmodes() calls
> typec_unregister_altmode() on each partner altmode while the paired
> port altmode's cros_typec_altmode_work() may still be queued or running
> typec_altmode_vdm() into the partner altmode driver (e.g.
> dp_altmode_vdm()).
>
> Because typec_remove() clears adev->ops without waiting for an
> in-flight typec_altmode_vdm() and device_del() then releases the
> partner altmode's devm-managed driver data (struct dp_altmode),
> cros_typec_altmode_work() can race with partner altmode teardown and
> trigger a use-after-free in dp_altmode_vdm():
>
>   BUG: KASAN: slab-use-after-free in dp_altmode_vdm+0x312/0x5b0
>   Read of size 4 at addr ffff88800a577448 by task kworker/3:2/60
>   Workqueue: events cros_typec_altmode_work
>   Call Trace:
>    dp_altmode_vdm+0x312/0x5b0
>    cros_typec_altmode_work+0xd4/0x270
>   Allocated by task 66:
>    devm_kmalloc+0x74/0x230
>    dp_altmode_probe+0x156/0x710
>
> Add cros_typec_altmode_disable_work() and
> cros_typec_altmode_enable_work() helpers and bracket partner altmode
> unregistration in cros_typec_unregister_altmodes() with them (also
> resetting DisplayPort per-partner state). Disabling the port altmode
> work item before typec_unregister_altmode() drains any running worker
> and prevents partner driver removal from re-queuing it until the
> partner altmode is fully unregistered, then re-enables it for future
> partners.
>

Thanks for pointing that out.
We already have a similar patch under review.
https://lore.kernel.org/all/20261018023438.3902617-1-mhun512@gmail.com/

Thanks,
Andrei

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736045;
	b=Q/Qy6RtRT+/zH9k7VMLyGxfzuqqp8PqjCSqETC2/Kaj7NfjNnVC2pcS5pvbwd83BNm10
	 Q2JrxgymsvIGI70Tee4y4E2JSn87G1LJbY8HvedU7I36nlzoLp915vcTmdni1x9y9CSPT
	 WFlaqH+AVL+tjGQALADjRauMmq0pNeZncxBwO9Ii7hhg/s02eNtsy4a9iw17gRz86IQN1
	 06hlwuzD3GIeIrMhQHH/ARjeoccrQshwuGh9glCQhr55hi5ZtR74nlSvMkWUsZOd9/2vD
	 9mroBwbqO5CJ8AGFQ+viOaMBl9g1JGiTwMh9DxxQvHbsw3FGuPCAuCOp6D3K3KTFoBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
	b=RVld6m9b6KLj6Sn/sgLAYnjdofBEgW/TM2FYo4Hkl9qg5kTsgDVTHX5pc7E0E+c1AHOX
	 IH24LiJddGGie0gX0l8PsmZtQTUIYGlYaOuKqVaD1QpG6Tn+B2QIKwsxsoD1f9X45e6z3
	 ckU0POaNsgd1sYhurEN9oYFzrrF7xEU4qxbEhG8AGLf81gIxxbt1a/fBwrl821R26Oqmk
	 ylopI/9CduYE6DXC1gRxXfpd5PasW2qevkejWMlWzXVl/L5cyN98p4yiwrPI+8xO2RLID
	 DSusPGYNDOqPUbUiGB/vsBJrucZ1oC16Sd5qD9Nw1xw2kW1VD6QWv37243M/sT7tCPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eqONyRYY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4A8606A32D
	for <chrome-platform@lists.linux.dev>; Tue,  8 Dec 2026 13:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B4A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eqONyRYY
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so1493337b3a.0
        for <chrome-platform@lists.linux.dev>; Tue, 08 Dec 2026 05:20:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736044; cv=none;
        d=google.com; s=arc-20260327;
        b=Tyh4juTteFht0PTBURgj+kfNLh9Db+lEkISa3iqwz4hqPCGFK2eIL8hZ90/TK229hE
         Ks8+4pUjTnhYrSPrfGkKO09gTwR0GccoOSiyDdYY8HsYbFsbgURPeVYleXETG94pJ2kD
         lVqdAIfFx+fjywiZU0L1jcWWzUvFlTtMMtoafWcWKK0kbLNKItJJ/cCELz1IOkHSVaFc
         ANJkbX/Jye6IYDeHa2Vr/epy9snVOvaj87v1yZhuk7UpiL727QQOfZZoObWH6g0H/x6Q
         wzDtoI6L3Gsdm0uplwE5nyp8b5y6KwFbL+eszuB2EzRO2/Qb955qzSidJnxuaMhik7TP
         Csvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
        fh=E5VY5nrRMHFQBUB3eZaLp6UTvTUosEki4XIfb5xKMBw=;
        b=KmD0Flmi3mE1q1aOxGKlIH+p/auc7TafV4WM80BluaTF8mB2Iiryd7g6LMLQxPOvHo
         7Op4tPotYFBXWPccJ8MzqgWDpgYUoZQDiqJLxqrPDUBjxKMefhm0AtdcxtR0dWgOjf4e
         YhiUW3gEZaenVZZr1eOxkQ6TInwHixs2wfaBSKQhbqjxQ5htxBgaZNIerGwAjfnM2Nc1
         vMT41j1Ore+8oprn2Rzkge/8bHOTDIQO9i/uWW0m829V4iPIrEbjela0En1MJUi8gPtF
         gY1l2Jz09iwceDTr3bwG79ni1Zi2YYS85cCaocTZv2D4D12JT5+3Sbf3ks3lZGNzj42b
         y+vw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796736044; x=1797340844; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
        b=eqONyRYYlRmx1rjJdPUbiMmVJScDTooxX+oFtijtL4ymh4Y7b/4irmYt8Jva9rsyUB
         UYBkgJGNKrO4b2JUVc1oXwk904g/Gw2KqRKD8VR+CUCPevw199DAR8TSffjB+qXhNZb+
         odqVPkVkqdxKO74cwb9uB6s/rB/0MF4OYc9og=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736044; x=1797340844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
        b=sQgq65J7kn8Eq6H/HgJpo857AjWI71H4dxtPUD1JGODbtz5/F/CNR4KYB2KtZ65tB1
         AZc6ADYZ2siEtkwc/ExXhOcd+hnwayuDmEM2xDfaZ28UthQRuJlSc2yTTXmHgkHS13Iu
         FLy/nK0zBysJepO0DMigBaP8sIktIwVSmMTon0hZojAMapF6sDc5VbNwtsQxkR4YPjHe
         6rbLPlOGf18wmeJ4fqEY301C/xQhT4pDlLrRBmfmRS4+L2LEpVgN3VKc0yxE0ARd2kNO
         Oex/6UCP6VSr+FZ/CDR3afVIK4MY8NII7UdOc6/4HGzm1ZRT2A64vNXrfQ+I1F3fDZ40
         K6TQ==
X-Forwarded-Encrypted: i=1; AL+hErG0DiI+dIn1MMIJwB8TjqlHElQyHDgjep+7gEqwfoh5xPUkcZDAypZlwXbUacUdQ9CgseoNP1UAJ6QjzmoB8n4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFYt7NtDS99vwPy4u+et8uGJHe2oL4xqXnDk8BOtyBFNxBrweO5
	p3vTKnCkZq6t/IDG07oniG8NtsmsaJ4I4SAgG4cSxIEtjTS0I6eNp5u5f3VN5aw7UsLElRYNtyH
	/6Rx9j+U0FUNtB47caPpj7X63DjUQj5k0q4TvHxFz
X-Gm-Gg: AZFdTZe4BIlC5D/QZgfZWbjwSFVP+rvvTsEECvgirvzlj4x0doseaIG4RLB0kvJNDiI
	jNMASLmym24pJgWzVGxFOCdtRwlo8s/CqJI15z6oqKcMtQqn+JYr/8kUPQuthDa1/+YEWiwG4O1
	RTOeiwg09JFRPW3clq63jWU6MQJQ3XPV5znWppkibBMeDtNbVc8nbXGJNYOSzjgt9zYi/BmKQX8
	5QRS2jkBSxlD19+fJtnrlgdnS88VZoJJ/RJzbvmtlPlF3DtYK62GGtMu2mLAlZGe29N5JkL89Wb
	8ZxArjizXPcjvpjPZQI1/3XekDtqKCzSUaVz/M3sdqBqIc3YmtsSkNnYKA525fIexb4dJifnvuW
	k21qWybefMm2Sy39zgwKsIHiycsutfkAp9lo0A/Xd6HIK/xDfVKM6+Sv26Ki+iZcJyfM=
X-Received: by 2002:a17:90b:4c0a:b0:3b3:afdc:2e5 with SMTP id
 98e67ed59e1d1-3b5e0622a72mr12287145a91.30.1796736043436; Tue, 08 Dec 2026
 05:20:43 -0800 (PST)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207105439.380-1-luob87709@gmail.com> <20261207105439.380-2-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-2-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 8 Dec 2026 14:20:30 +0100
X-Gm-Features: Aa3M54o6lzpqYQLWlEofbPcVFXwWX2YbyDwXGuoBPILCHlDmfFDkrv2b_bdn1yA
Message-ID: <CAMMMRMcw0tdrGQMHbmjV3AHXzMxPXBrOGv-Y9qOOfc6ke=J6-w@mail.gmail.com>
Subject: Re: [PATCH 1/3] platform/chrome: cros_typec_altmode: drop lock before typec_altmode_vdm()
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
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
>   but task is already holding lock:
>   ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e=
0
>   -> #1 (&dp->lock):
>          dp_altmode_vdm+0x64/0x5b0
>          cros_typec_altmode_work+0xd4/0x270
>   -> #0 (&adata->lock):
>          cros_typec_altmode_vdm+0x2cb/0x650
>          dp_altmode_configure_vdm+0x144/0x1f0
>          dp_altmode_work+0x60e/0x7e0
>
> Snapshot header, vdo_size, and the single VDO word (when vdo_data is
> non-NULL) under &data->lock, clear the fields, and unlock &data->lock
> before calling typec_altmode_vdm().

Hi Bin,

Thanks for the patch.
Agree, there is no reason to call typec_altmode_vdm while holding a mutex.

>
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Fixes: 3b00be26b16a ("platform/chrome: cros_ec_typec: Thunderbolt support=
")

How does this patch fix 3b00be26b16a?

> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/platform/chrome/cros_typec_altmode.c | 22 ++++++++++++++------
>  1 file changed, 16 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platf=
orm/chrome/cros_typec_altmode.c
> index 0d06fb2..a93f80f 100644
> --- a/drivers/platform/chrome/cros_typec_altmode.c
> +++ b/drivers/platform/chrome/cros_typec_altmode.c
> @@ -41,18 +41,28 @@ static void cros_typec_altmode_work(struct work_struc=
t *work)
>  {
>         struct cros_typec_altmode_data *data =3D
>                 container_of(work, struct cros_typec_altmode_data, work);
> +       u32 header;
> +       u32 vdo_data =3D 0;

Could you treat vdo_data as an array of length VDO_MAX_OBJECTS?
We risk a stack buffer overread if vdo_size is ever greater than 1.

Thanks,
Andrei

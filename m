Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736218;
	b=Tf2hPUw6srkKhGjh+RS2RI87dncf5Qaim2HUYbjrnuc7UASaRLLfgAlMVimrnWuev3az
	 TWev4PUd/oveFSkzWqg1uHv3DLX4FQI+vRsmzNdS1OPxd1ZhVf0L0MLlyaCUAE4AYMuVj
	 JZLAYAhTOAFG0izq+KhEbm0zj+3hNmoChhaJDJqQzVjIeh5hlltoZpp1EwPUfL/Rl8W9N
	 hJNc+Rhpyv/SuI+s1Z38wLrRkTwcUntODTBzyyQyZPfJJq+oj7ZmS+SCqJM3S02olAHRS
	 rIsDNeSmnGntr3wMwGMljjrxYjGkZnEPvKgWvVFB86uppf4uKfcxpP+te/zDEiwZ2Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
	b=f01o0rFjxw0uo2RwhJ6Ga2DCV2zffwhxP6jG6AyqPNu175A0Gr8YPYhWScGkltKe0/Gm
	 tNCbvfvJ5x/VNq147VIneWPJpuO2rK1V0RczhCCwLOdhhQW93L4DJ3lgSp4PVFB6tQDfR
	 3f9m9T/rris7ispuRuI6OdxrCDMAKxUHNrFyMmwP/DI2G3lqkpTNY8h22e9fkgV+otU+Q
	 5Mzms3HtMPij5k7Ft5rEDStXzwYC+3632LEyGYtWox8rdN2iYXundhPPKmP9Ji57FLUkL
	 8xdx1ltu3dB1p7H7lQHC/+xWJdzkv7Q6MWn/A7lFjBu5/5cUt7inbIY+xhbDpeKytew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=igsMHmso;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D052606A31D
	for <chrome-platform@lists.linux.dev>; Tue,  8 Dec 2026 13:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D052606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=igsMHmso
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so2022818a91.0
        for <chrome-platform@lists.linux.dev>; Tue, 08 Dec 2026 05:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736218; cv=none;
        d=google.com; s=arc-20260327;
        b=nFOVrePSLWxJ6nsmMl9FYL34V5Ss7YMxBdN3yzaXOtx1xQgy/ePH01TI5kxKYcYKMf
         iuQ7nwYkIP83at9LtN25GWiF8IhTFRh85Tl37KrczIGoVb3fO2G5RprHf2u+ZvIRVY4V
         hOCPtyTFFBl29UaWd7T557gWxsIRHzfoyyWuTKRkeXdpFIkq0/e0lEI6WMF1wUatSHJc
         sPjWdTNH1G+dXJeGK3Oncvpp3pViFfhzaelXCUjXeHlnEtQsj4Kyf0ovRXD2D7WDWlOG
         c/514F3DiG5KJvsyWIeQEAyfO+uvfMETiXdXC0yE/Qn9VlPXypjzdx0MqojFBtNrS/Hv
         yz/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
        fh=p3AAzxFVey5xabL9qhfMsMFVU+EgYsN3AWO/fITEcGo=;
        b=nMtinDSRpEKNXbEfPqcXEPxkjNeuFSPV/YkSJX0FUL10BTqbET6+LmSS5LaBZGuLFp
         CIPFDkF+8SrZ8uAChAHW1kEWkvR++Ue8xRKuNh4ACBv3XzqgCOJpg3jsEczsJg0yfXIJ
         0z26V9hSHV8Ji3WZnx8UJM8FyFjQ3T24y6Ksl5fk92Sy7kKPdOv8d03UZKI3aM/taMvi
         q01zs5sAzUnSGkKAhQ7z3pzUw70pbIWwo1wf7GOx4AFjDRvfpMk1FNnW5s7WlgZFocPI
         4mw6SBB1gMGfv9HwqPiydQfsW0THv/q6fxBwf4ANGVNUYaT1LiUgTuuhgNkJONAXAf66
         pJhQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796736218; x=1797341018; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
        b=igsMHmsoFPzx5I+dXCdnVBVijTIPvgTcVxAp8osNruSgEpJAtKagauqk9tXOeTqxjO
         XfXX/QheNgHpk73fCa4Tvy2dSCUYdE8KyMVZX8LZ3SdCMlX+MAt0DwgbmH8g8ezD3R0t
         nxjNpOxMiYTo77CRV0RCqDPWxA8wDz43kNvR8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736218; x=1797341018;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8Enc09C0qIfjZguJtQZZa6leeZlzfyU0VlTw8b9g48=;
        b=BodFHzi8QtWGpBTzcMfX76toTcKPeYBNoKgEGG6ZRcg9rus1VMJ+OJX3F3mU+pHy6X
         Zir01ei/FJ3hRIehl6mbhMQUwy7z/L8kEkAkIB4/EDmgJsOzX4FPUH2K6I5tpjSzOJ8u
         SweFEn5o8wNQrdUMDJnBY7cCgxPG2J5Q1q+8ZQVVUXW4bsHbpRz3Num8/Z1f1TyLi57n
         v0CqFfJ3vGanP5Q7F+/qpIlR9GPfYPZ0r9H9nod5tg2/T/KgWbipPiIV8ZQIw49cCDvQ
         d5AYc5oq0tqdbCHl+mMTuSwm4apCqrCpxiYzQ3s4vo/dUDg6an9MAPt3aapt6XzETM2N
         XRLA==
X-Forwarded-Encrypted: i=1; AL+hErGyBjNFhn8esip0PC6zelq5DMCJJE+yquxqqMWLDerYEAaKwkZNGcXQbryxT8fKLBhBfohn0Wb2eCyEGhc/FEY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHY0WiYd8wd3N9uqCgRvUHfcksbmx9Phau0WTtZuw0GAnQVR08O
	V/9JBxlJB8av3qCKY4iNhA8aXebKuohAd6XnqzgZarr9odhfgpZCnVQbSDwZ6J0YDi3vGoVdh7B
	O03CqY0Uyz1XpnJ2fgW/NSIT/D+KHnR48GeC19+RD
X-Gm-Gg: AZFdTZdDRYYtFeFRacnMxDxCBdbDA08WJ2rL0Se5Sace9MoO65Or+nEgfnKJ+89mAu7
	qzTLqacwgtJZ5viWvSr5jeGnIZlxxdI8yN06IgC9aQwTSy+kRtCvFMZSxd9FwFTzbhqhCGy/cCg
	IjYrfL5Jew6xMKwli3BnFjtkE2wvKDgdn5BMaZf8TDwcZmt3R58P4yPPAOPqSNXRRVg/dEVkhRP
	n+s3/1RcKjoIchpE8yc2FTAg85iALud31i/2VNCnGX2vNGTvF2Z++UVSsXzCUbg7Aky+zzgcEdh
	hgi8EeQpg5fpj6z3ygzs1eo7eKiWz29loMwKtgxV70Nbl7YkOiHVRzIyTkAEbkgKUant7vDCeA5
	KUZktD4kHSlPolermJmETLx1CtsV4eKTUP5fvGqQL9m8n/imkEfSLalpHxHc6md/ZAF4=
X-Received: by 2002:a17:90b:240e:b0:3b7:e613:3408 with SMTP id
 98e67ed59e1d1-3b7e6133e0bmr4976795a91.4.1796736217793; Tue, 08 Dec 2026
 05:23:37 -0800 (PST)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207105439.380-1-luob87709@gmail.com> <20261207105439.380-3-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-3-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 8 Dec 2026 14:23:25 +0100
X-Gm-Features: Aa3M54qfJs6ZqDaRyN22h3NohLBm6e65zm4S9QckIVVUq49dNTyGQX8_BhQ4y7o
Message-ID: <CAMMMRMcruyJ2WG7J3CxkoJHb4_aaAtoPR9-r3Or3O4ZVwh-f6A@mail.gmail.com>
Subject: Re: [PATCH 2/3] platform/chrome: cros_typec_altmode: disable work on
 altmode release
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
> cros_typec_register_displayport() and cros_typec_register_thunderbolt()
> allocate driver data with devm_kzalloc_obj() on &alt->dev and initialize
> adata->work with cros_typec_altmode_work(). That work item is scheduled
> from five functions (six schedule_work() call sites):
> cros_typec_altmode_enter(), cros_typec_altmode_exit(),
> cros_typec_displayport_vdm(), cros_typec_thunderbolt_vdm(), and
> cros_typec_displayport_status_update().
>
> However, adata->work is never cancelled or disabled before altmode
> teardown. When typec_unregister_altmode() unregisters the device,
> devres_release_all() (during device_del()/device_release()) frees the
> devm-managed adata and device_release() then frees alt while
> cros_typec_altmode_work() may still be queued or running, causing a
> use-after-free of both adata and alt.
>
> Reproduced on unpatched v7.4-rc4 in QEMU KVM via a KUnit lifecycle test
> that schedules adata->work via VDM/status update and immediately calls
> typec_unregister_altmode():
>
>   ODEBUG: free active (active state 0) object: 000000009f944d51
>           object type: work_struct hint: cros_typec_altmode_work+0x0/0x27=
0
>   Call Trace:
>    debug_check_no_obj_freed+0x4b7/0x600
>    kfree+0x2e0/0x530
>    release_nodes+0xbe/0x120
>    devres_release_all+0x105/0x170
>    device_del+0x574/0xcf0
>    device_unregister+0x12/0x30
>
> And with no_debug_objects:
>
>   BUG: KASAN: slab-use-after-free in dev_vprintk_emit+0x336/0x350
>   Read of size 8 at addr ffff888008498008 by task kworker/0:1/12
>   Workqueue: events cros_typec_altmode_work
>   Call Trace:
>    dev_vprintk_emit+0x336/0x350
>    _dev_err+0xda/0x110
>    cros_typec_altmode_work+0x1b3/0x270
>   Allocated by task 62:
>    typec_register_altmode+0x124/0xbf0
>    cros_typec_register_displayport+0x43/0x360
>   Freed by task 62:
>    kfree+0x308/0x530
>    device_release+0xcd/0x240
>
> Register a devm action right after INIT_WORK() to call
> disable_work_sync(&adata->work). Because devres actions execute in LIFO
> order during device_del()/device_release() in process context, the work
> item is synchronized and permanently disabled while both adata and alt
> are still valid. If devm_add_action_or_reset() fails before
> mutex_init(), disable_work_sync() is safe because adata->work has not
> been scheduled and disable_work_sync() does not touch adata->lock.
>
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Fixes: 3b00be26b16a ("platform/chrome: cros_ec_typec: Thunderbolt support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/platform/chrome/cros_typec_altmode.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
>
> diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platf=
orm/chrome/cros_typec_altmode.c
> index a93f80f..4cbfc44 100644
> --- a/drivers/platform/chrome/cros_typec_altmode.c
> +++ b/drivers/platform/chrome/cros_typec_altmode.c
> @@ -37,6 +37,13 @@ struct cros_typec_dp_data {
>         bool pending_status_update;
>  };
>
> +static void cros_typec_altmode_work_disable(void *data)
> +{
> +       struct cros_typec_altmode_data *adata =3D data;
> +
> +       disable_work_sync(&adata->work);

The partner altmode always unregisters first. It also disables this work
queue. See cros_typec_unregister_altmode() function
https://lore.kernel.org/all/20261018023438.3902617-1-mhun512@gmail.com/
or cros_typec_altmode_disable_work() in the 3rd patch of this series.

Therefore, calling disable_work_sync() at this point will never result
in the work queue being disabled.

Thanks,
Andrei

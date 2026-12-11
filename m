Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998507;
	b=4iTI0+SV7X/v/xgJr7uuk30Wqvoj0c2ar/ljMhDfJsxbGJY1pk+TUlYQIKQVO9FZITCH
	 Mmp7N/vpUbYIs21tYkJQ6knZNj3w7wwZyWFF3oI+Ovj3Grkz2AIrkbX8aIlT0Izi2L0rL
	 r3jf0zq0fG7ExhE3DrChuqFthFx54Pdl4i3jTZmK8cxg7hRl6QBuGvMJFSD4BzBI+H9zb
	 QdXq9LcUnXHjv1+bG7qEi1+zvN3SWOuULVDAGIsJv3W5P69lNO7i1jc2/AZEBQHHwqGY0
	 s2Sv6dnGexP/VahZA8qpCiQNn8Buk6X6ta+wPmWeGB1WrSszCAh1duFmZDB+LoNLcbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
	b=5SpfX2MUgwQv9PIv0kNDExoBFSGxb+gEfo471MD77Aeqgud4bUuYf02mD19HIZ75nzwi
	 DZ41tQgYztDuWNJHeaql861Sbsmm4h8CbAwOuGt5D7Rb8Z96PoDqAVnvFVhse335VmqBY
	 qm1e9f2D6kJqB5rY3lX2olStOVeKHVsG131PFI2mpziYFu+c+nueEpbXrHWTVi8nLi+j0
	 j1VmFH6N5E/49lqBQRCjGSnB5/oDr/BoQjdG24l2/qO3XK8pl/7ylIqlSIJ/MHmB+yX6F
	 B1Gh18ZKWzjTEy+S/i8KbeLE5/yJYcM80dfgUnsKB8BPeUdCliQXX3K8UefOr0wrklQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Dz2aCji/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E1E606A32F
	for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 14:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E1E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Dz2aCji/
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso541158a91.3
        for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 06:15:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998505; cv=none;
        d=google.com; s=arc-20260327;
        b=BOPYCiZHuRX7AyXESGTnc7pVv8KHQKFyvdTp6YSTNjuX531eX7JS/WDz2FReBOsgAb
         2l6SO9+9KgNU8PO6omD9H/WWu9UT5g20E0CZHus/lt3578sk/Vi51mi+ftyImyd7OqbO
         PjtvZsyFWsc+IKYdjhWTfjkI694UYYVOxuF4oyxXaVZJExCExUFOv7Xo4IW7zjn6zxkc
         Oi9lD+FpB3FOwuV7V4/2z7Nw/GLsVqC2W9RfeNs9HbrGsvdN54hsylnn2dV4EvdWZA7D
         7aI6Htah6JHUkJQAtWU+c+Qv6QsZ/36iaDsQpz7d5qEX3yr7/SSxlB/usk7G0zm/VY5c
         wrug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        fh=IBWtPWV26dRnCa4ipCJzt4ZhUyoZyR6Azqf2Z4Ne9Uw=;
        b=VjYxMyMXbc645inN82kKTn83G2ZUMIlZhZ39ZDbV2H9CsonBmu83Y7OCCTrCo1PPD6
         2SiYe/quFEkB4Up7Fn86DDYcybILX0I0jf7F27uYnjeaef7gMPON82zfDyNKpzrLKRNA
         XLkc/wej3hQ0I/62AOUeIToDPjeFddIj4+iLKRyH3E5wULL6z6LSlnifn2B1Y341Jp8+
         SGYI47g/8Hvth5eyUOL8O5FRkss+Pjxf/Uzhjg+YZBVLyufqsgshNqSYgls+lXfFj62C
         q+oFCEmQvt0F2RSDkqMs9CquQ7MBbser53m3DjQWr42tTrhGfbEkogVYJqILJgS0PttZ
         AGTA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796998505; x=1797603305; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        b=Dz2aCji/UrtJchbAemAgDVUazKmkAqWZvBAykUR76cBEQ2pnvi7wf/0Y/NIuHLtW9b
         drg2cchQtuKNF0+6gBLEwdsHvul3fX5Z7+JLFQFT8kS6J/EYFUOfZCSlVfKSHj/LDbKx
         MbdHcKNTZ1ArNUZfbUcBISjsxGl0Wv8DFUopc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998505; x=1797603305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        b=TEZj1CzU0Mm19yhy11hzVe482RbV8ayHxvwYAQL/fuN3StRVA5vyuaJ3G9hn/2q3cV
         NT+d5SDuTq1zrxaD5OS4PwHRuNdl61T2gm7YK1ifgCWO2q78/NmjCstb7cnypYRK92/U
         vryrwo0tdH8ygqp3bwZozi70nQx+jk2NiVR6Sw2LPOnabmnbHa8VqhkzHx6E4OjwbUSK
         0ajOoPFxIkiGt/6f333OySYQCXsPYzJ1Z460YxFds7T5YRxokbG1NZthaFZjx6cz2mT/
         2VjHorqL/V+HnGd+prkioPK68auR5MceSt5rj96qWQsL/sqlvXz2fI7BkvnRWwX1tAec
         8FFA==
X-Forwarded-Encrypted: i=1; AL+hErGy5sbXhKp3/UBSYxKelxOzx5nf4ca8e1kU1m4adw6FNgc7oOHGSGyYijLbQ/Pn3BIobynjJC6AyHN8fRNzB/w=@lists.linux.dev
X-Gm-Message-State: AB4q+uEnd+Yd2EQwcRvGvXV735U0fIdJrd/RFOfjMRkoQpchRtyLl4Ed
	2+xZIK6XVw3Wxh4RPbszMxXGqY/gqvU+ywi7I668beZqmGhoeSn/nJfbkiel8PREVIk9xPp0jqV
	yRw8u74Y8IkcZ5vazkzhcnoJ10F9IwUGxVLvp0IVR
X-Gm-Gg: AZFdTZfIWI8LCr7qOK6WIn4ZgHT+Alb5YpI3m5W4TeopyMEcVHja27Kf4NJHmJfJKZ8
	BoSi8XXc0RTaedk+8aWYraREXtdBszaXOhiAKveQpQJq53twiDZjeeRl9OI4RcWAk3qasRCp8De
	y4sCVEQJUy9YiP/8e7iGerpA+i0yPOujLi1hEiPhPmRoUQrksWlvbvfHBxGV/KT014cPY96RgW+
	5L3h4Z3jEfT+uM34QMDj1DjQdWFf6H/FTjjLoQ+Tr+bAwpVZ3W5Sv23j0gVkWTg/cEjL8ISyEyA
	e2J3XWnrfkhfr0ULlKleys6be/TDiNBZjo5mTahS0ZxD21HnZVwn5zUYkGT/HFKPX4kdH/uWeMg
	ania3vQT1LEU2SFQRQZxdsRD5QXTpC9p9lCtwvf5e1Wyjy4efyCt1ht2hTsmxT20L6KNyRdVueA
	z14qBUd7Dqynoj
X-Received: by 2002:a17:90b:4a03:b0:3b5:c654:bd84 with SMTP id
 98e67ed59e1d1-3b8ba803374mr2744891a91.60.1796998504843; Fri, 11 Dec 2026
 06:15:04 -0800 (PST)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209050231.387-1-luob87709@gmail.com>
In-Reply-To: <20261209050231.387-1-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Fri, 11 Dec 2026 15:14:53 +0100
X-Gm-Features: Aa3M54pOwBU6xFTNv9NU3RBaYxGqtHvkIrkBVpRxGb5gIKOkgkmXyLtr4aFRKwU
Message-ID: <CAMMMRMdam6yDOi4HOgYZwHg-zD2+De1xPnWtXTpxA2Wq-hpJgw@mail.gmail.com>
Subject: Re: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock before typec_altmode_vdm()
To: luob87709@gmail.com
Cc: Benson Leung <bleung@chromium.org>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Jameson Thies <jthies@google.com>, 
	Tzung-Bi Shih <tzungbi@kernel.org>, chrome-platform@lists.linux.dev, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:02=E2=80=AFAM Bin Luo via B4 Relay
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
> Snapshot header, vdo_size, and up to VDO_MAX_OBJECTS VDO words (when
> vdo_data is non-NULL and vdo_size > 1) into a local stack array under
> &data->lock, clear the fields, and unlock &data->lock before calling
> typec_altmode_vdm().
>
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Tested-by: Andrei Kuchynski <akuchynski@chromium.org>
Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>

> ---
> Changes in v2:
> - Drop patches 2/3 and 3/3 as partner altmode work teardown is already
>   addressed by an existing in-review patch.
> - Copy VDO payload into a local u32 vdo_data[VDO_MAX_OBJECTS] array
>   (clamped to ARRAY_SIZE(vdo_data)) instead of a single u32, as suggested
>   by Andrei Kuchynski.
> - Drop the unrelated Fixes tag for commit 3b00be26b16a and keep only
>   the Fixes tag for commit dbb3fc0ffa95.
>
>  drivers/platform/chrome/cros_typec_altmode.c | 27 +++++++++++++++-----
>  1 file changed, 21 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platf=
orm/chrome/cros_typec_altmode.c
> index 0d06fb2a7d0b..f94340b643f8 100644
> --- a/drivers/platform/chrome/cros_typec_altmode.c
> +++ b/drivers/platform/chrome/cros_typec_altmode.c
> @@ -41,18 +41,33 @@ static void cros_typec_altmode_work(struct work_struc=
t *work)
>  {
>         struct cros_typec_altmode_data *data =3D
>                 container_of(work, struct cros_typec_altmode_data, work);
> +       u32 header;
> +       u32 vdo_data[VDO_MAX_OBJECTS] =3D { 0 };
> +       u8 vdo_size;
> +       bool has_vdo;
>
>         mutex_lock(&data->lock);
> -
> -       if (typec_altmode_vdm(data->alt, data->header, data->vdo_data,
> -                             data->vdo_size))
> -               dev_err(&data->alt->dev, "VDM 0x%x failed\n", data->heade=
r);
> -
> +       header =3D data->header;
> +       vdo_size =3D data->vdo_size;
> +       has_vdo =3D data->vdo_data && vdo_size > 1;
> +       if (has_vdo) {
> +               size_t nr_vdos =3D min_t(size_t, vdo_size - 1,
> +                                      ARRAY_SIZE(vdo_data));
> +
> +               memcpy(vdo_data, data->vdo_data, nr_vdos * sizeof(u32));
> +               vdo_size =3D nr_vdos + 1;
> +       }
>         data->header =3D 0;
>         data->vdo_data =3D NULL;
>         data->vdo_size =3D 0;
> -
>         mutex_unlock(&data->lock);
> +
> +       if (!header)
> +               return;
> +
> +       if (typec_altmode_vdm(data->alt, header, has_vdo ? vdo_data : NUL=
L,
> +                             vdo_size))
> +               dev_err(&data->alt->dev, "VDM 0x%x failed\n", header);
>  }
>
>  static int cros_typec_altmode_enter(struct typec_altmode *alt, u32 *vdo)
> --
> 2.43.0
>
>
>

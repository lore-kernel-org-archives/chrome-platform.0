Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035956;
	b=RyiSoCmcvD/9Lbi9zpT8RXkoh4dE1wkrSw8c0IJILFoWt07jYrK4IQ2BQJqwasH+9ft9
	 IHg0Oj5ZXr0sZETEcZcczclo69qTapOCIjf1rNOXRF8z+Cyj79i/lsKbntMAUjIyyDMa3
	 IDpVfc8ygFkq+z3KJXK1n+oeZe6wbly8tzw1IYhNkvDP82yYZconHLKjkEOIRHZM4wPw+
	 gjBeJegtBkjKBdUOXWeP8ytFe7zhIQj22gxsLRNtfSsPijAf0bl9i42f9mJxM7gAlyilA
	 p3JDFOUGFASBp3bxpIra0TTiJLPCIVz5AU+p5GIIUb8hC+ebSdDUzOeVX5HsE5gPZLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
	b=blFGrFBYPncRjwNcOWJwShYRGTVpY9CN39SPRotgum5/M8Hck7sVMz3o1g3w0CmkHD2F
	 kfgB+XGL9R3xIv6mOOGYWSV+VCzB2H+IRP4MyE+m/pbRoXvGKmuMe9hBEEXmZ6EC846Z2
	 wxeOSA04DHbWwIJki0V3avIv/Is/AbKXStLYw05jPCv31wdvhAqqvvn62+3hf0dnpmtHf
	 MgBkepW0d6cRXmCt9oRcN5ZIsTWdYP8nSsabD6yxO/axCJBvjceQebWSvXWHDqVMdKOa5
	 4ltWGy9DFbgAOLRAcqEkpC1TuHRl3Nwp627d7VZeoehEugz2um8OsavQ41xtQfpfEWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=m3OUY3jB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3C7606A333
	for <chrome-platform@lists.linux.dev>; Wed, 23 Dec 2026 14:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3C7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=m3OUY3jB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f776e574d7so12933395ad.2
        for <chrome-platform@lists.linux.dev>; Wed, 23 Dec 2026 06:25:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035955; cv=none;
        d=google.com; s=arc-20260327;
        b=nPJeGbUBghTnRX14NHC12Qsqu9j3T2Gx04Y016G0WMB0lxTx3e9pRg9hzmH886zwhx
         EWDqFU+qU4KKsej7Vql8UaH6zfhWH4DDxJo2tgb14trlInchwvsABwa29OmVWXHiVTiZ
         46dPbaDbUQuKObsKeoebt/t9m63mRzR6OxwMrd3pmg96xAmXV9+taYX8BDeFaptDqo80
         HC8xhVQoEvvpTn2HG07u+6LsVEXkysFXkMaxIJvitJrgbhK3YquKpIniEHZ85m1ksf4d
         P2Xme8mYN4OaxpGK562s8HdG7I/nVU+28KxvQZIzRzdcmbRxbSSkwl3DEgZlnhGlMr50
         axlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
        fh=73J0Oyh6V8QuGR1ogdk4dgQYTlGs33RKQCJJzfLg1cc=;
        b=JU2tPT+hQM9Z6N1s97avbszUVIoTPAmlujVgVjS8PtCXPBcLF20KPOO95wuZqUIrnV
         pp4v+OBMRbr3TUT0HKh2CT9oadOuUr+p0Ynn87wVQI2e/qwhPLh+oVnJVTzziWEXADgW
         dewxqPkGEETouEvmJv5L8/bpEUn+4NyZgaMtdveVSNAcY1z3LDmGL9x1TWmMmEo8ynSp
         1N4EgvD+/yitITI1Dfy1yCB2/t4i3Qn6yqNw/fg4Jd+GXNlq5BP7qYTjwiuSfRQv+RNO
         ZZjhqk2L6nSseK0LXI6n5Rvsb1/JZe6af6rPwPrTD3lp/rA769+fMk89Y3CViM2uzRrC
         valg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798035955; x=1798640755; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
        b=m3OUY3jBNrdhWZq8NHE7GU/7E57A3koSS/qw/vP8Ad+YlKB8BaQyftWH3a66Xf1k0S
         ZZg6IJioeilMZIyLnbnjVwUYewlc4Cs336Nlt4tgySbhN35jZtJf8WSUCZnpWtA6+DNn
         zGo8jPPTA2a60sTpq7XO7Mu4W6U5sQuh0G4qk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035955; x=1798640755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
        b=gJiWaBwJlCkNpzT1HAaj7vbdwik0TfIC0HZhMs/IUfsfA1wGtxGBEyg71fTr/KP90t
         Oq0/VjEhAJTUqoZPhjAVt5DHz4+tDdNhZEBOUfHZ8tIfficmzPLPX3VRDCD7NMil09Ev
         ZEdxKt2EJW7CUAYFjXCuFqe6GCKlv91dmuJvLa4bf4fg/y44Jsi9KEYM1mu4m5pTcJyK
         Nwr8HMZvViyDUxCVA6wANMTjuHMB0lNs2p16Gu7eoyuz3rza1uGd+dU4gPf37Xrh1QLg
         K91iU7IRXkNSyTKfAyH4Q/majtPSgUVdXyBt8TvLSggBne2BF85WPOSzAYP84+bhx6bb
         HqFA==
X-Forwarded-Encrypted: i=1; AL+hErFv1u9mJniqYJSUkDpK214HjY9NqfPVQ8NdkC13rTJgLqKwORKfFhgdzPxSQZQ/Y2r3VeHy3i3nWgD+PsuonC8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGtlUCGNQ4ZAjkEfOwwVDOflCkA+O8nvgexNVZwA0QCdHDX6Cj/
	ly8pdmu3gop25lLXGZ7XbJIaz/T3KK01alIJwWvLi84lQ+KS19yyGAsm52m4FxZ4D2wK2J8m7M+
	Uwccb7Cyk0KxQzwhYjeAiLy8EYRKQ1SArQyuAXTMd
X-Gm-Gg: AZFdTZdd0u16DG7s0fzpqsfmOBbSWahv1Io4vnULdG1wRUi5t2uoqbaO419r8SE9sAR
	ic5WkviTFCmCRKCDIykhXl5biAktutCQw51ymgBlue4/a6pq/CFWziqOZaC1c4Lrzd50opNPMfz
	LV0unrh1d/ezd7hrla5Vk/GhFXdapEr5gqwiReXfDCtwmNWO5nKDYhLe5wUMGk0bWyY05NeAx1z
	hU2ZqSmLmRJTqsW6UgAucj7FdJMl85UT4QeKg4ISp12DqYu/TOlzslV4tJPHD0maPtvi0HbiJwi
	6yZU6mGfNgIjDLFwr9h6bpbTnk+CphT8l9yt407x7CAqC1FHy+Zjthdm7wI/IJ5wmMzaWrMYl70
	tS9sSz69MKWMyF9rizt3El/+iAE8yQfWHy3tNVR4BHCWdvvp/cVtJI1nx90OFEwvATMzAMUWMQE
	SCPyKKcR+tQpaT
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id
 d9443c01a7336-2f77210e1afmr48322955ad.20.1798035954693; Wed, 23 Dec 2026
 06:25:54 -0800 (PST)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261018023438.3902617-1-mhun512@gmail.com> <CAMMMRMcBT1TgmOYyYO8dJsLsdzqBiyUU4=S7XzE2zhYh_hpP_A@mail.gmail.com>
 <CAMMMRMeA76TfQnCJN66K6+VtNGE5YG1cNi-TcVhrEJpdT9EdnA@mail.gmail.com>
In-Reply-To: <CAMMMRMeA76TfQnCJN66K6+VtNGE5YG1cNi-TcVhrEJpdT9EdnA@mail.gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Wed, 23 Dec 2026 15:25:43 +0100
X-Gm-Features: Aa3M54po3MjoyxYJyRiCtApyLA13AFiSQaNEiqAgukDV8Sn0VYybZPouS2D2sr0
Message-ID: <CAMMMRMfHBcXfgaZUsJTtjgqwiLch7C=W8RqV0QgA6MpvtoKUAg@mail.gmail.com>
Subject: Re: [PATCH v3] platform/chrome: cros_ec_typec: Stop altmode work
 during partner removal
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Benson Leung <bleung@chromium.org>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Jameson Thies <jthies@google.com>, 
	Tzung-Bi Shih <tzungbi@kernel.org>, Guenter Roeck <groeck@chromium.org>, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Ijae Kim <ae878000@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 10:33=E2=80=AFAM Andrei Kuchynski
<akuchynski@chromium.org> wrote:
>
> On Tue, Oct 20, 2026 at 10:21=E2=80=AFAM Andrei Kuchynski
> <akuchynski@chromium.org> wrote:
> >
> > On Sun, Oct 18, 2026 at 4:34=E2=80=AFAM Myeonghun Pak <mhun512@gmail.co=
m> wrote:
> > >
> > > DisplayPort and Thunderbolt port altmodes queue work to deliver VDM
> > > responses to partner drivers. Partner altmode unregistration does not
> > > drain this work, so it can run while the partner driver is being remo=
ved
> > > and access released driver data.
> > >
> > > Look up the corresponding port altmode with typec_altmode_get_partner=
()
> > > and disable its work before unregistering the partner altmode. Keep t=
he
> > > work disabled while the partner driver is removed, then clear pending
> > > response and DP status state before re-enabling it for a new connecti=
on.
> > > Use the same cleanup when list-node allocation fails after registerin=
g
> > > an altmode.
> > >
> > > This issue was identified as part of our ongoing research while
> > > reviewing kernel code.
> > >
> > > Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport sup=
port")
> > > Cc: stable@vger.kernel.org
> > > Assisted-by: LLM
> > > Co-developed-by: Ijae Kim <ae878000@gmail.com>
> > > Signed-off-by: Ijae Kim <ae878000@gmail.com>
> > > Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
> >
> > Tested-by: Andrei Kuchynski <akuchynski@chromium.org>
> > ---
> > > +void cros_typec_enable_altmode(const struct typec_altmode *alt, bool=
 enable)
> > > +{
> > > +       struct cros_typec_altmode_data *adata =3D dev_get_drvdata(&al=
t->dev);
> > > +       struct cros_typec_dp_data *dp_data;
> > > +
> > > +       /* An altmode without its optional implementation has no work=
. */
> > > +       if (!adata)
> > > +               return;
> > > +
> > > +       if (!enable) {
> > > +               disable_work_sync(&adata->work);
> > > +               return;
> > > +       }
> > > +
> > > +       mutex_lock(&adata->lock);
> >
> > That won't be necessary, as there is no activity at the moment.
>
> Hi Myeonghun,
>
> Could you please send V4 without `mutex_lock`?

Hi Tzung-Bi,

What if we apply this patch and remove `mutex_lock` as part of
a subsequent fix?

Thanks,
Andrei

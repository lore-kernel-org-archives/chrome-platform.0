Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796627808;
	b=R/XYMnsuOzG4hr8xuIA+4W/O+lj4SO+0HdNG5I8ZqcS9XhkWdBeEIANw3P0U4SpiiSuT
	 ly3jXVa8YOxtLFbbYwhXZLhGYucCzXbmtqUbMjnftMl69FhX3/CPXA+FSgATZBan2RSG+
	 qlg0VL0ZQB4PYGckcTF42CQbA/egQFU66go+mikskQvqnhsRKpRw4fQ2OmPkRFEKbn3dg
	 vViCTbW0jwO6THBFtneqXLq0VDn2aPdyLkqdup0J8DEYkqz71n55sYWkyEq4lUbRfblf3
	 IGS6U3GeVo0Zvb5bzRwzacLurF4IEDYzuju4KMKeFUsZ+q/EveZY7ITTx3wLd2xZ6CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mC1F7Fl5SW1ELFGx00NvGpwCmsQnhTTTsASQEteXLu8=;
	b=CIoh1ncUdUBd4z+MgeWOMPce4M6psIeXk8H0Gpgvx81RtYj2+SBpT0o6aCIuTceFRtbI
	 59W56s0JQOyO8a3rcDyclPWTf648KLjKJwj+kCIKzLQWnMu6769/8WHhOoX/Jd435MN1A
	 qEYdLF2aPlWXKNUr4PKiwILm1ifrEqMzv50MTtGZfwKY7ibFaX8G52bXEZ/7x/3JJyD8c
	 6JLmUR1fv/WB4JvYZXpDFnEb2aVTO+2thjbgvQWQixoaOdED48k15zDH1rQcjMbG9r4t4
	 jfkxooiWM4fMbUU9N9oPiE0LkmucTELjeXoLKM/I4MOW8tJzDiCrXAAPSi9SvXmlXjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XEitKlmO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACE3606A31F
	for <chrome-platform@lists.linux.dev>; Mon,  7 Dec 2026 07:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XEitKlmO
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99e145569c6so531101241.2
        for <chrome-platform@lists.linux.dev>; Sun, 06 Dec 2026 23:16:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796627806; cv=none;
        d=google.com; s=arc-20260327;
        b=cGm6fvZrpwemx73DCNHQAqtIJMR8JeMmIgey1WiE4tGVbrEuMAYgvrH87hyo2Ognl1
         sAQ+4U8Eh0NBgWTFQZec6eYVoQ7wGmSF9dEAAkPWhRV40HUYAo9sA31OiWYmuuhXjrgo
         n8Ughh4fLd1JCoiYaOcpRXbd0JRrIMyI+4wvOaua7K8tA4g7q+Uvg7sSXGs20M5Lfvhz
         J7NhfbyloRvJjiu84v0z6Zn2D7IInMECu8aGzuXk35u0i5/8Ro/FmA6WI2mB+xyryNgc
         Qu0n3njalr+yVSMKttxNkwYxjJDwo52yZedpWhte96WDc9f+qWsGiPLo5t0O/h6LMgSd
         QfCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mC1F7Fl5SW1ELFGx00NvGpwCmsQnhTTTsASQEteXLu8=;
        fh=HLWDC5E/F9kn4wLtb9+n+7NGi0KgYbBoFDS429vQC5w=;
        b=gIcBvumljBWwRvdM9AE3TBaZuM9dIwQqvkZ1GlLUi2CK7TliZ4PjynJdjG97fcGlBU
         99hsis5Lu0CH0pENoYjsj8IiZKNaj56W/Svt+GveucmuSvOkvApnLVwYs7Dv4GUkkhqf
         ovYCTJd4T67Yy6lBz74Iv6Joc9MJjGa38Z7OQcPl1E0cjcAU9yWjkgYB82YjCag1+QX8
         cONVuGBH/b/K43MihIJhwaxuP/Aop7c0eMbR8Q9jkANLycF0b+2IZrHLg/XIzsFFH3FD
         NmYFQdioxFgfgZZF/LcjgKRm254nrf5q5y1nyUkh64MqbUP4RiNn7yuczI5gfo9LihwZ
         VMbw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796627806; x=1797232606; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mC1F7Fl5SW1ELFGx00NvGpwCmsQnhTTTsASQEteXLu8=;
        b=XEitKlmO2GosSmWs+VqlOLrh4MznwYFKqeQyaNrlhC2Hp8qmMKQa6EtuKjkFhYt+W5
         QDJ9TaQTAOgcva1zVFRkruLXA1cfSx4MSES6GNX+CbJGGOTNUj40nHwIVX1Qw6eJlZP6
         rGar9Hjfs6Lw6smGxGKOWvGjkdIqhE/u0x88A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627806; x=1797232606;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mC1F7Fl5SW1ELFGx00NvGpwCmsQnhTTTsASQEteXLu8=;
        b=TsZHG9F4Gio4KZWMq0c7QsjL2BkCO7KKGEq/B8w8AHADM/oBxXp0K8FEUo6TBR+W3Z
         DY5kJEs35wBzYQeo5DPidpGKh4WG6R1rF9aa7/zeeeE7WK3fGzq0wOK4nV6m1smINt/P
         XkmHpMEjifx+paIYMVO/gDJWIq8cktcNSY4Qv7fCsnH27CvVpEThhWCLjpSnj8RqADlD
         2ZDa3HRyVzDeRLWPIMO8CEtBraIwAA22uaXpN8q6HNiWvK5aElFqkF01rbZdYvQSIfP4
         8bxxS3WKAymGgPScK9TJYx90+Ct0FF8S9nSyKjtYIXAvb/9v42uvZnuPYmlEJ7SLq1Jd
         uPGw==
X-Gm-Message-State: AB4q+uH2i78ynGqr8eI3PemLAOUz7Txw7m45OIKUlAYte0iHCSl8YxhA
	mmCababMjp3UMJWH6mvZNmsAZiJP7CTMVcdmadJSkEF/1IulOXWb71cK3iLGtRknLlebnFBbM0J
	4O6ahWxnsLMKdkt4WK4OwXSfWim71Oua6x1Gicqy+
X-Gm-Gg: AZFdTZd3Q+MAcvj9iKEhTeKtOb4ibaIB1TZ2XQ5SHxkuze6Uqh1lzgyFxSzvI3/5uvE
	bB47Jvnln4c5tLXutQ6xfuRhQkzvxGOoUrKdPl4WKxyXgSRgSsYcFTm7iQx1yKd0oIVfpzWzrPq
	WvGEd5BTT0RIvRYCqgLUSPPJACkHWuyuqRvugMDPJqJytkxkU3/GIyQ4V0NQrycvKHVdvi1yffR
	0n88p96CdF5PyqGLJBOrXl3kCcuvpf5u7KrHH+JNudHoxHmK0ZP0CNT1NJ60Ax2fU3SZCvSu01N
	fbjAYAce8Nb3ZXk9Dy6PR/a0/2OZuT6EeqR8QeocqI1t1X7XHKiKLBke3lC6eEsITcroVyOwNCq
	iSTFjdmT5sG+r6ekQnHlV2jQ//FKZjCxK3bZI
X-Received: by 2002:a05:6102:5120:b0:7db:2005:4c14 with SMTP id
 ada2fe7eead31-7db200551d6mr1136199137.33.1796627806066; Sun, 06 Dec 2026
 23:16:46 -0800 (PST)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
 <CANLzEksA8_40XbxoaMOk4_bbde6PjHXp+GrYut3gEC2fKxniYQ@mail.gmail.com> <CAJnA-v6R-iCM07BpGR7Q=c3Wza-dYH27bnOmUQ0+HzMWQMtohg@mail.gmail.com>
In-Reply-To: <CAJnA-v6R-iCM07BpGR7Q=c3Wza-dYH27bnOmUQ0+HzMWQMtohg@mail.gmail.com>
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Date: Mon, 7 Dec 2026 12:46:34 +0530
X-Gm-Features: Aa3M54qYoEGXVfb_3DxlhrhiH-aUBwuGb1KNowUmxUZDZ4jRF3r0exSzVM0lkyA
Message-ID: <CAJnA-v7xFjBw_ZS7w-vNqznUuCJqiGnK0MDwqH3szYaH4A6_wA@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] platform/chrome: cros_ec_typec: Re-register cable
 on late SOP' discovery
To: Benson Leung <bleung@chromium.org>
Cc: chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Jameson Thies <jthies@google.com>, 
	Andrei Kuchynski <akuchynski@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Guenter Roeck <groeck@chromium.org>, Prashant Malani <pmalani@chromium.org>, shivakumarmar@google.com, 
	bleung@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Benson,

Thanks for the detailed review and suggestions.

1. I'll expand the commit message to mention the Brya/Redrix and TB4
dock scenario and why full cable re-registration is needed instead of
typec_cable_set_identity().
2. I'll add the Fixes: and Cc: stable@vger.kernel.org tags, rebase
onto chrome-platform/for-next, and include all current maintainers
from scripts/get_maintainer.pl.
3. Good catch on the EC_CMD_TYPEC_DISCOVERY error path in
cros_typec_handle_sop_prime_disc()  I'll change that to return ret
directly so an existing placeholder cable isn't torn down on a
transient error.

I will send out v2 shortly.

Best regards,
Shiva


On Mon, Dec 7, 2026 at 11:46=E2=80=AFAM Shiva kumar Martalu Gachanti
<shivakumarmar@chromium.org> wrote:
>
> Hi Benson,
>
> Thanks for the detailed review and suggestions.
>
> 1. I'll expand the commit message to mention the Brya/Redrix and TB4 dock=
 scenario and why full cable re-registration is needed instead of typec_cab=
le_set_identity().
> 2. I'll add the Fixes: and Cc: stable@vger.kernel.org tags, rebase onto c=
hrome-platform/for-next, and include all current maintainers from scripts/g=
et_maintainer.pl.
> 3. Good catch on the EC_CMD_TYPEC_DISCOVERY error path in cros_typec_hand=
le_sop_prime_disc()  I'll change that to return ret directly so an existing=
 placeholder cable isn't torn down on a transient error.
>
> I will send out v2 shortly.
>
> Best regards,
> Shiva
>
> On Sat, Dec 5, 2026 at 11:40=E2=80=AFAM Benson Leung <bleung@chromium.org=
> wrote:
>>
>> Hi Shiva,
>>
>> Thanks for sending this upstream!
>>
>> On Fri, Dec 04, 2026 at 09:38:48AM +0000, Shiva kumar Martalu Gachanti w=
rote:
>> > When the EC negotiates with docks that trigger repeated VCONN swaps
>> > (such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
>> > Currently, cros_ec_typec registers the cable sysfs object early with
>> > blank (0x0) identity VDOs and marks sop_prime_disc_done =3D true.
>> >
>> > Subsequent SOP' discovery notifications are then ignored, leaving the
>> > cable identity VDOs blank and core cable descriptor properties (active=
,
>> > pd_revision, and plug type) stale.
>>
>> The overall approach makes sense and works well in my real world testing=
.
>> It would be helpful to briefly mention the user-visible impact and hardw=
are
>> where this was observed (e.g., Brya/Redrix with an e-marked cable and a
>> Thunderbolt 4 dock, where blank cable identity prevents USB4 mode entry)=
,
>> and note that re-registration is needed instead of
>> "typec_cable_set_identity()" so active, pd_revision, plug_type, and plug
>> altmodes are all updated cleanly.
>>
>> > Update cros_typec_handle_status() and cros_typec_handle_sop_prime_disc=
()
>> > to re-evaluate SOP' discovery when a placeholder cable with zero
>> > id_header is present:
>> > 1. Allow cros_typec_handle_status() to re-invoke SOP' discovery if the
>> >    registered cable still has a zero id_header.
>> > 2. Keep the existing placeholder cable if valid identity VDOs are stil=
l
>> >    unavailable on a subsequent check.
>> > 3. Once valid SOP' identity VDOs arrive, tear down the placeholder cab=
le
>> >    (along with its plug and altmodes) via cros_typec_remove_cable()
>> >    before parsing the new identity and re-registering the cable cleanl=
y.
>> >
>> > Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.or=
g>
>>
>> Please include a "Fixes:" tag referencing the commit that introduced
>> cable registration, and CC stable since this affects stable LTS kernels.
>> Instructions on how to format a "Fixes:" tag are here:
>> https://docs.kernel.org/process/submitting-patches.html#describe-your-ch=
anges
>>
>> Yours should look like this:
>> Fixes: 8b46a212ad11 ("platform/chrome: cros_ec_typec: Register cable")
>> Cc: stable@vger.kernel.org
>>
>> Also, it looks like this patch was generated against an older kernel
>> tree (probably the chromiumos kernel branch chromeos-6.6, given that's w=
here
>> the Brya/Redrix board is on ChromeOS).
>> You missed some current maintainers. Please rebase onto
>> chrome-platform/for-next (or linux-next) and re-run
>> 'scripts/get_maintainer.pl' on the patch file for v2, which gives:
>>
>> Benson Leung <bleung@chromium.org> (maintainer:CHROMEOS EC USB TYPE-C DR=
IVER)
>> Abhishek Pandit-Subedi <abhishekpandit@chromium.org> (maintainer:CHROMEO=
S EC USB TYPE-C DRIVER)
>> Jameson Thies <jthies@google.com> (maintainer:CHROMEOS EC USB TYPE-C DRI=
VER)
>> Andrei Kuchynski <akuchynski@chromium.org> (maintainer:CHROMEOS EC USB T=
YPE-C DRIVER)
>> Tzung-Bi Shih <tzungbi@kernel.org> (maintainer:CHROME HARDWARE PLATFORM =
SUPPORT)
>> Guenter Roeck <groeck@chromium.org> (reviewer:CHROMEOS EC SUBDRIVERS)
>> chrome-platform@lists.linux.dev (open list:CHROMEOS EC USB TYPE-C DRIVER=
)
>> linux-kernel@vger.kernel.org (open list)
>>
>> For a single patch, "git format-patch -v2 -1" will also generate
>> "[PATCH v2]" without "1/1".
>>
>> > ---
>> >  drivers/platform/chrome/cros_ec_typec.c | 20 +++++++++++++++++++-
>> >  1 file changed, 19 insertions(+), 1 deletion(-)
>> >
>> > diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platfor=
m/chrome/cros_ec_typec.c
>> > index c7781aea0b88b..8cfce61965674 100644
>> > --- a/drivers/platform/chrome/cros_ec_typec.c
>> > +++ b/drivers/platform/chrome/cros_ec_typec.c
>> > @@ -859,6 +859,22 @@ static int cros_typec_handle_sop_prime_disc(struc=
t cros_typec_data *typec, int p
>> >               goto sop_prime_disc_exit;
>> >       }
>>
>> Watch out for the error path right above this hunk:
>>
>>         ret =3D cros_ec_cmd(typec->ec, 0, EC_CMD_TYPEC_DISCOVERY, &req, =
sizeof(req),
>>                           disc, EC_PROTO2_MAX_RESPONSE_SIZE);
>>         if (ret < 0) {
>>                 dev_err(typec->dev, "Failed to get SOP' discovery data f=
or port: %d\n", port_num);
>>                 goto sop_prime_disc_exit;
>>         }
>>
>> Previously, "port->cable" was always NULL on entry to this function, so
>> jumping to "sop_prime_disc_exit" (which calls "cros_typec_remove_cable()=
")
>> was a no-op. Now that "cros_typec_handle_sop_prime_disc()" can be called
>> when a placeholder "port->cable" already exists, a transient
>> "EC_CMD_TYPEC_DISCOVERY" error will tear down the existing placeholder
>> cable.
>>
>> Please return "ret" directly there instead of jumping to
>> "sop_prime_disc_exit", so the placeholder cable stays intact and the
>> "PD_STATUS_EVENT_SOP_PRIME_DISC_DONE" event remains uncleared for retry.
>>
>> > +     /*
>> > +      * If a placeholder cable was registered earlier with zero ident=
ity
>> > +      * (e.g. when SOP' discovery was delayed by VCONN swaps), keep i=
t if
>> > +      * valid VDOs are still unavailable; otherwise tear it down befo=
re
>> > +      * parsing the new identity so it can be re-registered cleanly.
>> > +      */
>> > +     if (port->cable) {
>> > +             if (disc->identity_count =3D=3D 0 || disc->discovery_vdo=
[0] =3D=3D 0)
>> > +                     return 0;
>> > +
>> > +             dev_dbg(typec->dev,
>> > +                     "Port %d: Re-registering cable with valid identi=
ty (0x%08x)\n",
>> > +                     port_num, disc->discovery_vdo[0]);
>> > +             cros_typec_remove_cable(typec, port_num);
>> > +     }
>> > +
>> >       /* Parse the PD identity data, even if only 0s were returned. */
>> >       cros_typec_parse_pd_identity(&port->c_identity, disc);
>> >
>> > @@ -1064,7 +1080,9 @@ static void cros_typec_handle_status(struct cros=
_typec_data *typec, int port_num
>> >       }
>> >
>> >       if (resp.events & PD_STATUS_EVENT_SOP_PRIME_DISC_DONE &&
>> > -         !typec->ports[port_num]->sop_prime_disc_done) {
>> > +         (!typec->ports[port_num]->sop_prime_disc_done ||
>> > +          (typec->ports[port_num]->cable &&
>> > +           typec->ports[port_num]->c_identity.id_header =3D=3D 0))) {
>>
>> Thanks,
>> Benson

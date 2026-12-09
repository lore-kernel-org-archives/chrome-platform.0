Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808276;
	b=Hq14M76e/UFtiX8qXDhklz/l3/tGO7FrXzwg35/+AkCT1sZVwPt64E/eKl9KyORdJckg
	 U9VVvQP/nXmoi4osKtA+gPxpN7V+EwLELvh1VUMgSyqZ4UCS6NjHjBC/i7QYyn4JeokJg
	 SbhhQ0Glt0RGxr+1H/3pEy2PJFn1bu8tFsG8GwaDSccmYPIgKAx5Tvw//d3aoX2cuQUJF
	 Xbzd6JEgLL10z4ncirdX0rW7IfMUYluAtYJeO29Jtal0alSuTlhjQ6tv6Q13TouRxRlyZ
	 CD80/RgAl6nVJV/+owNRq+2+4BIca83dHplAHXTlsW+JERC4cfg7i3TJ2xhrqt/7taQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tsPNCgXOFLcoO5c7q7AUy0QmLir5fnTmRNx774NSD1E=;
	b=EjZIDbUemigS2B9JW/E1hAmTjx2QolQXGW32uI153NKtE7LGZ1jJujXVhchhen65L02b
	 Wx10LjEpNPbCA4fKdeI7Fo5j7kiMxMP3sITgsLCbUIEhtDU0wRm9WWs3YLlWsXE8FhJ4i
	 kY3Yeu2Ztg2vSLBj4Pt80PcvaLJ6z0ZRNh9EG1+2134AsQ5y9Hp+fG81cgLZi3vapSTMI
	 mMCZAsma1tlvV1KbfiAkvIVGlRVSw6pbPIf/6G/n/5Ribbrrzc6veXWn6keRwnm6ql2j5
	 QhOUkcl/OA+lylv73fJuQvQi5QDAOJhZtgIEpj7uaWIit0rISvxE7PxNDO9HInMmAZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojR71ruh;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54076606A31D
	for <chrome-platform@lists.linux.dev>; Wed,  9 Dec 2026 09:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54076606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojR71ruh
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2f59de176so664386b3a.2
        for <chrome-platform@lists.linux.dev>; Wed, 09 Dec 2026 01:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808276; x=1797413076; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tsPNCgXOFLcoO5c7q7AUy0QmLir5fnTmRNx774NSD1E=;
        b=ojR71ruhx9sZYBkP+7/qcSY0kVWDYbA3HLZg5Xaq6pt4P9yzaUTkD0YXfzLDDpulq0
         i6SK7FGD2v9aG8V8Al3iF7YN1btPY1bXCkGihSV/EG/Y8uOdZhDspf46Z5mv/gPMycX0
         eb6mmI1naOCjwimRjFrvj3S6UVGVZa5BFMauV1gSH3M00S1T8lzuU/QxrD3N5ascXNt/
         1Y1m2F7KfYGfz2Ccv5Rur1QMJhdB576EAmq4PsGZ0qhDLRWBXm/QH0sgqsnCww5zarqU
         szQAPozsEx5U6qaEkp3CLOuS5GtdycqqlGfPJVusUcXLtQlc+rOzm6dqOcItrOS2vQJF
         MSKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808276; x=1797413076;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsPNCgXOFLcoO5c7q7AUy0QmLir5fnTmRNx774NSD1E=;
        b=ovfboSf7wnJo0a1eYf80Y1yoG6CKRzJpj/+AJ2MpXS/BUWXflTvxHIpv9hJcOwCQWZ
         TeCy4ThJFTyw2FZdurXkeSpmyId5NZE8MavnDlXH+V4PowJECNqu1DlEZmyZ7fgpO1pI
         +/VCylDPcnRPb8AqH74yPh267yr+AFftS8mouz0mBKBeJN5G3GqeCb5Sx+TVRYiMBHue
         JGzYQEqJCyyU6wS+T+2HKJf2Gll4tj2TkiejNWSMXWnL2cwaGtlI+Ueopp2OzX9IsKWi
         fXW1J2fGm/Auk/DjQf1aqsXAWc486ZaMkNKVti1cSyhRGeh4QUwIQoipNQQOHb0gWFyB
         4ibg==
X-Forwarded-Encrypted: i=1; AL+hErF7ziD6fTDtkmroyURaN9M6crC5Bsfq+Sc2xlv1VAzAJUHzBGtgC/0Fl+zBYaNfsyohjOlm0D3TkL/ilwh4Teo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBbYYnSOKYizncqOoqkhzbUJR8mucwDciqOaiHahUkOXQ77Yc9
	nhMPg8MifU1MkHShBp12mZ/rNHxTnHxLXLSlHNhVfOe9GAaG00f5GuCh
X-Gm-Gg: AZFdTZdnrEe81w3QkfqgHgjmsj5s9artcgmeYOCXm54TqY5DcrRGqcfjBbcSDmp30RX
	vfpp+gg7dtsjuhrXHberNWXZElv3dJe1EB9xRR1+hxcr2TqjFnVL953dpqjo5xaq8mVgsBv0/R7
	f8cu1AsS8/yf+2uJiKuOUsLsMmABFYi9LLdb9I9zwemnAEQOzK6PsjEWhYujbx54Q/OzjmWiBxF
	srM3uIlb+aAbdI4R5NpXcLQWMh3PlzxudsRP73/H5K6hYGEEHZ+hFLOU4UmsxFp0UNswsVldbVK
	daUtFzsE0WxPmXHpPpCOpKUyDTld7O/u1nLAlnCIhcuMo7jsdobz+xb3p1I0WaWco9cmJMUydzL
	xq1P3q72cGtslImge6PRyH08ksk76PUXD/TflcF7tLdP7xtS6dVk9/TKfDnQBvJoFvgbuhhqStX
	azw4yOJ7/nOuefpn5GKFS8KBzY8rFdyf/Lck47r2aMDTwmAI1Zqq06BM6qY7zTklNFfNYjoA+bp
	1+KqxhVxNejWN+LQrj8MHeUd//XYFIBcS6UmNWVdwitlTrzEMuXXBAiyeJeaEwsOXphBCZrybTL
	p+OJ+KI9LX3gs7ocuTJ/+v3JaXCOV0HX4872qJz+VnCycYMTcQ==
X-Received: by 2002:a05:6a00:1793:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8e4fbf89cf8mr2646546b3a.34.1796808275552;
        Wed, 09 Dec 2026 01:24:35 -0800 (PST)
Received: from ehlo.thunderbird.net ([2601:647:5e00:4acd:5db2:5fd0:518d:1356])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88ff213sm1313003b3a.7.2026.12.09.01.24.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:24:34 -0800 (PST)
Date: Wed, 09 Dec 2026 01:24:32 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>
CC: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Linus Walleij <linusw@kernel.org>, Benson Leung <bleung@chromium.org>,
 Guenter Roeck <groeck@chromium.org>, Stephen Boyd <swboyd@chromium.org>,
 patches@opensource.cirrus.com, linux-gpio@vger.kernel.org,
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
User-Agent: K-9 Mail for Android
In-Reply-To: <euxmula4n6fkp4qrlouv7tbdnypkjtsldydbflwwqkvmb57d7f@pt3swmapg7lj>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com> <axFcB-FEomsVgqOe@ashevche-desk.local> <76b37401fb46d112333b5490740b6dd1@gmail.com> <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f> <064ce56003fd08a2e4c8b5bb3326c001@gmail.com> <euxmula4n6fkp4qrlouv7tbdnypkjtsldydbflwwqkvmb57d7f@pt3swmapg7lj>
Message-ID: <9F67C7A6-3C8D-432E-A315-12004E0B389B@gmail.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 9, 2026 1:14:08 AM PST, Bartosz Golaszewski <brgl@kernel=2Eorg>=
 wrote:
>On Tue, Dec 08, 2026 at 09:18:46AM -0800, Dmitry Torokhov wrote:
>> Hi Bartosz,
>>=20
>> On Tue, Dec 08, 2026 at 03:43:27PM +0100, Bartosz Golaszewski wrote:
>> > On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
>> =2E=2E=2E
>> > > I'll leave the decision on combining them to Bart=2E
>> > >
>> >
>> > We can keep them split=2E Do you want to address Andy's comments in
>> > another revision? I'm fine taking this series as is=2E
>>=20
>> Please go ahead and take it as is=2E The only code comment was a line-w=
rap
>> nit in patch 6/6, which does not seem worth a respin=2E
>>
>
>It seems, there's a comment from sashiko too?

It is benign=2E Uevent will print (null) and nothing bad will happen, but =
if you prefer you can drop arizona patch=2E

I may look into how cleaner test the node (or maybe set it up upon creatio=
n) later=2E

Thanks=2E

--=20
Dmitry

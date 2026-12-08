Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750328;
	b=4gUkp4eycUhlpj8SKZ6eM5i0I6XLGRJCLtYViiyhPvzh1+oW7mtKtnTtqFpedc1blqsO
	 4bykOkjZGSn/HTr5loj3/kAftt1GAGdThrmQs+MfxCVGMpTC5GTi7C0cmu+Um8WcBu43Y
	 fJSDXYtFdO7Q8nTd829B61Vq9y3W0X0bISD6cxwpoI7A6dvRWh2llz/dIN3PfEL1nU8pt
	 w34+MB0rUuwJLQgqNDM3VIopMhPrSkdAo7CI+UlTstuFNH7lEarOG2Xqa1Gg+QBMaaqQk
	 OPQeLO937YhujtE5i5raY6QuLQBRqCh36vU8EgLqXgWvuFGMVKyke0CYivh8/qLpCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=Y0hXyO4RxSoirISW/8gaPH+ov+/3zg8kZuH2lz3MLJQ=;
	b=DCqAuZO5DNLVtfspJE6zUsziMV1GKI0RUfBdqo5RDgy4uGqS57NGfmz9FlrenzJmDFmO
	 eJIDyemcZ/4rQKH8nYRBUv8rd8lGiS2gSXyhuKOq+NuuvRQCoDdbk0w32Q81/52Cnbg+r
	 3S0TmP3uQu9ngv+SdoMDMSDgfSMY4k8pB+625GCT2M/z4DWPFt9YvxoNluGhn39fmw4TI
	 YuYm8hc8Xa4MnL/jmmA4EeSg6drh7pUgsrlq5DfQwjwzG8a47mohQBaNBDx2odPZKXwxC
	 UKCBoAKWN2GNjdr4k4BYigEJyhT66GMnE/I18xuOidffeACNK+56CFg1o1663A+3LWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xj5hTEZe;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFCB606A32D
	for <chrome-platform@lists.linux.dev>; Tue,  8 Dec 2026 17:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFCB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xj5hTEZe
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so295295eec.1
        for <chrome-platform@lists.linux.dev>; Tue, 08 Dec 2026 09:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750328; x=1797355128; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0hXyO4RxSoirISW/8gaPH+ov+/3zg8kZuH2lz3MLJQ=;
        b=Xj5hTEZeedgOmOYG1bjPoq9Sj3wSOM2dvBpOm6FgGdN/ugWhux9JUYUfgUlsyjlmTx
         Ons4Lx22hmWu7Q5Qv8J5UhPNOG+cF8uR5CrJEtrZGvh87XTDh7kgs/DZe2wtO5XhVeVG
         EW5M/8cNGS9TL93mg6f7tQco51K7W4CcAGEbeQfcSZjrzEJFij27w+dRemVXWfL3/syA
         zQAd1/6VeRXbQTY6vPVPIXF9+2v6hKUyKnaNPbO9XHA3SpSW74AurY9NDtnFfO9n8oB2
         Am10pmVk5u+w//zN0X06p8edhYdOmhEELPK7O+OvGgNKR99/xoyJxSCeYZtihARjDIuN
         Tqkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750328; x=1797355128;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y0hXyO4RxSoirISW/8gaPH+ov+/3zg8kZuH2lz3MLJQ=;
        b=ROYuq1uiBGj9OFO5aQ96s9VwBtrcuU9mBWbWj2jVW3Ef9a1efH9v96R7tlN5AN6YrU
         Q9Bfx6MnOHhN3F5b6F5Qn/HZPNqQbLnjX5SUEOAHQS5kA9KoXRZvH/9dFCRNNkpmMpjx
         oZParo4tpy1JtSFx2nvl6G5Ks0EBFYnxaJx9W5omY/z3Bfx0aHXx6hVwdVyQaJAHzncv
         Z29zMX44DwTbIWkh9WOfeuVTs0VWoMyyy1KRvg/f5Mknu79E+GAHFA8ZXIx6y54dAIlM
         QX6IF54uDaFqK8/CMLP1IMTwp5kaivp4DC0tuUfpaXXTOD5SvaGOjjaOQA2HSwc+5/+0
         v10w==
X-Forwarded-Encrypted: i=1; AL+hErGFkDDaXz9ObrWBlvSloC7vBtoGmTG5/WzSwZ+BKZVyOIoqAKC13sUFbq5MccUAOfqdBV+0Tu5nWbw/1Rg0BIQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEd335bwm/iRYH7D+FsZSbDjqVumu2lIjAiSVmi3Wc3eLJNsO6S
	0lpeodpCGgdrfakY1L3EMMG3u5EG5g9PPQXcbN53GlspUqArRFPC08+v
X-Gm-Gg: AZFdTZdDsk0NLXhfVndH9e3JhXqH1aacz2Qd4LWGEO//jrctOwGXm45ZEVNOmbD6Xgh
	buL7BGKOMHhmnvdK3uzG7r12iEsqbKk+MGqTdd1oPCoQVHKbIaXSw5CESTRSpZpInx0xTjQC4vV
	L/fjN84Z5UZA1HvhxBp9vpISVAVDgpKbodQkL7gDJzxMqEmq0yAD8NmvassPFdGxNICMeOiSKhY
	x2RIZ5TeJmPem9yU1JyiXCAL7EdUNfgUZBG83tIevoqtrchX7ouwY9P8vtt1bxRK23or4Jatrhe
	8irO3PLUUhkkC+zHfhoTjNPf6+B/W/0Mo2Ng7XqdkdgEUd9+t8Ek0qw2aaVQrtYEpsj01rcchao
	lOJhvTiU68BwJ9pI+PZ36YB5glFkhRPAkXzGvRxv4d7WcHWVyUkNpMiANzH1HeKjV9mvfg0o2h7
	yrxeMZsitlP1oR3QGWvcWjruBIZaUtEstlS0I6beCb2Y98cNaIm7sa/jZHm9HidqS6fmB7yck3F
	yhYpaQpBhpfrS6WA7k+YLAqTbMgNdakwBmLCxdRLrzynSCjZKlaOTcdL/hx9b9omToTe4i/Tdtb
	aN4uAdePWNu3yoRV8xWcbRxl72D+odRrJqh/X3sqCwAUfXk4ltHRkJc3CW+YGARlgtVCrg==
X-Received: by 2002:a05:693c:40d9:b0:387:4867:8052 with SMTP id 5a478bee46e88-389bc104d05mr251127eec.0.1796750327676;
        Tue, 08 Dec 2026 09:18:47 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c78:e592:4d79:e43d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm58373961eec.11.2026.12.08.09.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:18:47 -0800 (PST)
Date: Tue, 08 Dec 2026 09:18:46 -0800
Message-ID: <064ce56003fd08a2e4c8b5bb3326c001@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	patches@opensource.cirrus.com,
	linux-gpio@vger.kernel.org,
	chrome-platform@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
In-Reply-To: <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com> <axFcB-FEomsVgqOe@ashevche-desk.local> <76b37401fb46d112333b5490740b6dd1@gmail.com> <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Bartosz,

On Tue, Dec 08, 2026 at 03:43:27PM +0100, Bartosz Golaszewski wrote:
> On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
...
> > I'll leave the decision on combining them to Bart.
> >
>
> We can keep them split. Do you want to address Andy's comments in
> another revision? I'm fine taking this series as is.

Please go ahead and take it as is. The only code comment was a line-wrap
nit in patch 6/6, which does not seem worth a respin.

Thanks.

-- 
Dmitry

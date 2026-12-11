Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995653;
	b=32Vo11bn45xNquDLTRkuXyWCeXJEW4+5mfp7fsqIyiyg6tUb3UH3j19szmSOVQ/Nw062
	 tFS4XG9GNxp31GrTy1XckkD+vpEb2qWmVjGoiW9/FejX4LE9hckmKfCWbTLu7Nx2Z80iL
	 VW/lqKd8h9rX6GaNKogYqRUOIbFICDXmNe3fHapc0sakFtWiwHGf80zQlsz0aY1jL3S/8
	 IkUuDbdTP0rwfUEkC+KdCGD3TqqiA7LHxeEk0JUkFCouFihh/UorPnKCCVSbtDuwUTmu1
	 9mCRysl5Zeaukst4ERivl7XDZpnmVC8IxGJtPlCM2D/sEXLGKXsVfosNLw88hQQ2URg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
	b=L2dxnl522oVp+mYwFYZP1tZ7InlKRTW8dcmQTTlYeT6OywDoFxX12uAZgwtLrHOz83oM
	 KDQ4t+Cp9zSJgz3Oj6FcLSaA8waMlwmSd9P9loQNfwLveYkvA9xHE8pKHODRwm6SJSLEL
	 uK97tiOtTuqeQratczfv8O4SsVxJTG3RZhNzZ5AC/gAHzfvHQg8tfYkNJslJwX9UxRATY
	 raxeHMTRFBpo4bL0J6cv5Bs5EtRjRb9aRCy5dL18utIemCURn2SqGL6SiMwJiA5MxKJf9
	 RIs5WYZoV4OzR1z4+ciC1AA7nuDJTFRWhM2U9hNK2J6fshIUiotZ0rbV0C6FgiE0D4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frGb7ktK;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0164A606A329
	for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 13:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0164A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frGb7ktK
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03920c477so8071725ad.2
        for <chrome-platform@lists.linux.dev>; Fri, 11 Dec 2026 05:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796995652; x=1797600452; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
        b=frGb7ktKT2LQzxaI+EugvRTLHTfabowaSaM0Kyz9IVqWNgS5/4I055TWXTv7XDPGMl
         GD8x6fEz7RRj8xkAI2XJJCkgrTQ0jDJDzNU8rE09zcARY0FvaC6IJkgbOcGso2yFQTfu
         O/vSnltVBG6dJzIrxPPfrwhp5iWIxCJX0AHjvSuZdB/vi2u/g/XiV6wnHYraCngQ1WFt
         gjscqEk8TiQEOG21WfHzzm2P7D9BCIYt1HghaVnN24Cp6QG8O7Hy71bYpaR764bVT3iV
         2ijFwUMC3lUVsai/L7CVAdlr2EAzkbpUHeb94J2eXpv6sRCKXmk3jgNfGmLKaZyrZbXg
         YNzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995652; x=1797600452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
        b=hCaVTK8BhfUVa/33AivI1YVWRv4Hs2I1F3lcfibU09HP64GPAeyZ8VJFeVKW7GZLG+
         GFv+s1XC55WEgC4xX0As/t7Y3Ay8j/iLeUaC8OpbK3m5+xtG7cGdi7Gevhf9be3Wn43R
         gAI8FkF4++34C1YwKfvedYnGpTaeElUKvI4jPXrUYL0H66iEXHH1pvseMUnePqveFEn2
         SlIhrxl0EJNfFhNL5Ys7xHV2cv2ppjJ0T5unq9mRRpuxXm/r6AzbfIP9h0lz6LbvRu3q
         dS+xpCGaj941m56SOjJSR4eFKmurvqo5H7nxN6K0eWdh0pZ9Tnz90H486MH4ppjurg8M
         p+KQ==
X-Forwarded-Encrypted: i=1; AL+hErG/Va1zZL+iMeLS1tqpFzeBMrYw+0yBDTY7YJdn8A7KqyTPzEEKfdd5cONCObDtDy4nGvqDYtf+x0/SfW/vnnI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGv9MHwJWWqBwOspoPmGLSKSyDRBG/jrqF9yZb7NNXo9wTs3J7B
	5aPDZ5g3EU6jb4RPOfoNbVUsK9rCWc+3t8EhajMTotUsoJvV9ggqDIsY
X-Gm-Gg: AZFdTZfaun/QgTJWCYcV1C5Yy2oQ5z6Qf6+75I/myCVEz1wTQqaYun1rlnSbFSEfdSE
	rcLrAIbCrZYlOpfA3JQavfUVboND3prPpo9QFEFN5mrDiHp+PZe3/G72T96H2kTjAoGvlGZIC64
	zxlQOs/J29oxp1BYMdtiykw8xag9qjbEL5tm1hyhQNZ+Q9VVdmL0sTo26N6I1yGlTtjnWnBrX2O
	VPDLR7aWXT7vbzCsdgptwpiMmTjKXX7s/5ErcrhdmidO8gkGVv6oWOJYblKDu7KhRcbEqYIg9ZY
	S3KT05nl2MITf8sqgnYipk8Z0RBrWkSHD5Rd+SE1J5Zhs5Vz4/fiav/m4R3wD4AppqQRUkU7VFY
	9+efWWXh6NAwO9huWalyN81HzF/aYXciFGCb+RRmW48zCjGFfBZaXY3kvx2xPA1ZDp1tdaBrtYT
	rZMDcrC3L/cCVUbVjyHZmW7X2HRii1K5C0dAt/KDyb/E/p1HPIt0Zoy0oWWdi0+LvlGhCmtgxTu
	rTcBeyc8fsJgaPC8DRyYZy/cXnIlBvLqt1AE8NLUeb0yT0zJotsz9WiyOV9SI8d5h/k/RajPCgM
	fP+pYUqrjS3S9xDweKWvyEcWyAjAWDnEht0ugNrCJBEk/x+IBzb7h4CL95pIDYdvJzQHyBLFZfh
	08jcF7GHY+8srcV8LQ/q88Fg/zOlf
X-Received: by 2002:a17:90b:1847:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8ba6dafb6mr2099208a91.19.1796995652275;
        Fri, 11 Dec 2026 05:27:32 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm3921910a91.1.2026.12.11.05.27.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:27:31 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Fri, 11 Dec 2026 18:57:13 +0530
Message-ID: <20261211132721.18564-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
References: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello Mr. Eyraud,

On Fri, 2026-12-11 at 13:56 +0100, Louis-Alexis Eyraud wrote:
> But since you've sent yours first, I took into account in v4 [1], that
> I've sent finally today, some of your mt8189.dtsi changes, so it would
> also simplify your series on top on my series and only have to deal
> with adding your board devicetree.

Thanks a lot, that makes it much simpler.
 I will now rebase my change on your v4 and drop the SPI and watchdog label patches from my series, so the v2 will only
have the Tarkin binding, the board dts and the hw prober changes.

> Out of curiosity, what is missing for PCIe so you've could not enabled
> it on your board?

I left it out because, I saw the whole SoC freeze when the PCIe controller was
built in and probed at boot, with both T-PHY v2 and v3. Later, when the controller was built as a
module and it loaded after boot, it worked fine and the Wi-Fi came up.
So it may not be a real problem, tarkin has a MT7925 on PCIe, So I will try it
on top of your v4 and report back, same for USB with your usb series. Thanks!

Thanks again,
Aryan

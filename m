Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233220;
	b=jx/Vj+eFSlIiUO8fOhCFVLom0+jkNiIaLKgmCDcItF1B5HZz918fMOM14Rc3YhC+KKoa
	 r1FCEtpO3UMQBqnuDaaaOsN9EORMQuH+Hvc2z4/MkMCFmb0RcNH/aw9pORGzNvlPU3eql
	 lH+5nsqg+oYGz70V/JeSVUR3kmTlDzI0OtFbtLN7wQ5tlUuckPv0Xv7VDgh3ZHI0ByGuB
	 +VNkWb/VFJQX1jZx8wkuCUtJ+Ho2yNHNCCQ0qVjXhgadLgB5WqE5NvqRVZde8InbSMUgV
	 UPQ0pfjCVvLhcdHv6Mrgf/iJT0dtUDvQhDgWwdqXSVZqDwvsZIX6DAiYk2oeYbjANGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233220;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=b/L7E5X6jW0n//RekpGHtQmm1welonil8NkoiyB/Wjo=;
	b=TwQ6oAF5pYEZfxZ0d1m03/qIg0PFE4WXDFgH6yVrQJvXNlztchZ82gt9JBCQ87jZvwZl
	 ha4oSFTvNIQ/21aEtpom6mvEqjl0RgXM3iTP5+GHjQIO1a1rRUWFcXQNfoJPa6X60IBWY
	 H2c/hONy57NSgmUNtG/09kTrI89yOuSO6a2cgGHea7ixFuErt7YY8h8XMkxLdNStEkI5r
	 RyPoPOPaqQrSFksRD62BW1UdkA8gO+KiJg/ZhbzLv/ZO5WaUlviSOXAhu7ycAU4fR/W1k
	 FjrqGlxUS/RfpC4Bio6xKXWkmfjJrLl8IvuEpilxMcOUpRA5P5qinBV9hvKWws1ZOjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UypCVB7u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECD0606A325;
	Wed,  2 Dec 2026 17:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UypCVB7u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EF661F00896;
	Wed,  2 Dec 2026 17:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233220;
	bh=b/L7E5X6jW0n//RekpGHtQmm1welonil8NkoiyB/Wjo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UypCVB7uTJfa2QG7AZcrZsWxeEODwe5tDBC2uLpdUo8Pgtq/vQvTuD4sUr17+Uxw8
	 1gtnQcwUi+GsUiEw/87Uw3kj6Hk/4runh8XGk1QQ0YB+Fr2oUGB/okb1sjhYz+BdGR
	 BZ9pGZGU2lKhOolSsLZihjF32QDm3Ohz7kLeajo5f7GgKuUeqrWke/ZcpTZx46yYmx
	 hiyvr2zrTAQJiV6uDX4mKtGzY5itmTVMdt392SB1O44+FOakejMgXRJNM7L+UTscTz
	 qppE+nedgE32JpwVYAcgq7wQQQLGAtl2C03fWatq2KYwpjLe38zSxG9YZGRWqc7l9z
	 Ejmkyyj/xmqow==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 3F2CA3553AF5;
	Wed, 02 Dec 2026 17:40:17 +0000 (GMT)
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v2 3/3] ASoC: codecs: Initialise PCM hardware
 tables at boot for page size
From: Mark Brown <broonie@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Ryan Roberts <ryan.roberts@arm.com>, 
 Cheng-Yi Chiang <cychiang@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
 Guenter Roeck <groeck@chromium.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Benson Leung <bleung@chromium.org>, 
 Oder Chiou <oder_chiou@realtek.com>, chrome-platform@lists.linux.dev, 
 linux-sound@vger.kernel.org
In-Reply-To: <20261202031733.1704898-4-ericcurtin17@gmail.com>
References: <20261202031733.1704898-1-ericcurtin17@gmail.com>
 <20261202031733.1704898-4-ericcurtin17@gmail.com>
Date: Wed, 02 Dec 2026 17:40:09 +0000
Message-Id: <179623320980.888730.4776196005266774354.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=760; i=broonie@kernel.org;
 h=from:subject:message-id; bh=tAJkcIujjLOdmO75+zoLzxExQ6OUQFcTruSClRa0sxk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFIhhtPncaCu2ZrPYjJHjqk7PKfCV3F3Gps76RDptz2
 HtlxYxpHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIFjOG//liiQVKtrYHf80u
 SXnPrXIrfdHjWLe+Q7JL5N79XW6Za8Twv+x0eWCt9+Jv/99OPad+OO9aUsLKhSyVkU37ZnwvYrZ
 t5QQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The snd_pcm_hardware tables in cros_ec_codec.c and rt5514-spi.c use
> PAGE_SIZE in their initialisers. That is not a constant expression with
> arm64 boot-time page size selection, so the tables cannot be static
> initialisers.

> +static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware, hw_param, {
> +	.info = SNDRV_PCM_INFO_MMAP |
> +		SNDRV_PCM_INFO_INTERLEAVED |
> +		SNDRV_PCM_INFO_MMAP_VALID,
> +	.formats = SNDRV_PCM_FMTBIT_S16_LE,
> +	.rates = SNDRV_PCM_RATE_16000,
> +	.channels_min = 1,
> +	.channels_max = 1,
> +	.period_bytes_min = PAGE_SIZE,
> +	.period_bytes_max = 0x20000 / 8,

These numbers don't work for 64k pages, we have a minimum of 64k and a
maximum lower than that.

-- 
Mark Brown <broonie@kernel.org>

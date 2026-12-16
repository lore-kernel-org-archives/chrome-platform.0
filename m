Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430803;
	b=nos6FtJJxRIHXCvFahBbpjO1smza5e2Au64U7jA6CoC/3GIMHl9kujPM6MEvvvcP1Iow
	 P/yuObmTLU4ddpDRteE0tjB5zeBza+8Y6q73XuBEQO9kojdcFe2piBocYKpbnqhi23N5f
	 mhCkyk1gLylsx6SnzGlNk6ucbgLBYWYQth62qWocBhCjDNt5iRJspTRcy1FUwZnFNt3E9
	 jWe0Ix0qN7PCK1RejuM7FhJS1uUDslTBtzmB2rw+m7vx180w+aQpHx6IxPYZeKdGQrlty
	 /u4MZMK1UAn2/0BIHDf0xzfdp+ChisHyITgaoxgEDmRJS3cUHI5jmFPOl+6lbZQM6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430803;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gp+6KZAjNl3pDIzgYDxSVRpPNVwK6b+L9xV1oDkcdeM=;
	b=1BpCrxs9Qw5y4YKdeVJaGQjuWGceFD7Ad6acmE+JN6DgKVd1ROGeM/Ew4RvR3sl+lJ27
	 sOtlsjml39wkIWW91Qw8PZT/rioPO7WQLYWYljAeiRGbLcbKKXDTDickjQ9hbQDTtTdJv
	 WP9rC5cfx5Iman3ndIdWPHBiDQ8ZKxaoro1bfYLNc6EW1YZLXaQ7aYAsr5vPGMxY+Csw7
	 DxWl7hxs+VAc9YXTvc0kjlXtUaktFNrdlVeln73fUohGJex96jcVK8jKNQriZaNT1dn7C
	 9XGunCnMqzAkvIISZR2koxJcnLe4DCIpzUfnr7wlqIKy2PTErPcFllo7DSPA+LWpP1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IZ/xaTRO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77BD606A31D;
	Wed, 16 Dec 2026 14:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZ/xaTRO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2771F00936;
	Wed, 16 Dec 2026 14:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430803;
	bh=gp+6KZAjNl3pDIzgYDxSVRpPNVwK6b+L9xV1oDkcdeM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IZ/xaTROgt14Fb44JOd6oTeqeFXJi8MEaG/ayZFEa6/gVS7DCpPms4gA5eKOFYAqf
	 mA8tmQEYsXT8ZmBv/Gr5z+kJaqC+M+wCb+axjP17InYD1a/gMATb/8ZnnMdEksSlub
	 +LehcGuynqmk1a755Ehr6NwGZcr7q8SZw+HKgqQrGRu3L4CwktT5kexmebfqwLPcuA
	 Qn9FVUBhjvgrEnVEbnwL9OH4L6H1lLGbf40zyGmYB/Vs1qBKQfZEMSnTP2lhxG/A8X
	 m422yMCtnpZh1fYn9SrVw7mmAzsrumuZg7XNJGY4xB+IMU65QGnZ3Ittznr3sh06i4
	 0mQfCJy9GiScg==
Date: Wed, 16 Dec 2026 22:19:59 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Cc: linux-sound@vger.kernel.org, cychiang@chromium.org, groeck@chromium.org,
	lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz,
	tiwai@suse.com, bleung@chromium.org,
	chrome-platform@lists.linux.dev
Subject: Re: [PATCH] ASoC: cros_ec_codec: cancel delayed work on removal
Message-ID: <ayKeDyQAfxUc4Twp@tzungbi-laptop>
References: <20261215233439.64358-1-xinsheng.zhu.ny@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261215233439.64358-1-xinsheng.zhu.ny@gmail.com>

On Tue, Dec 15, 2026 at 06:34:39PM -0500, Xinsheng Zhu wrote:
> The EC event notifier callback wov_host_event() can schedule
> wov_copy_work. However, wov_remove() only unregisters the notifier
> without cancelling any outstanding delayed work.
> 
> Cancel the delayed work synchronously after unregistering the
> notifier to ensure that it is no longer pending or running when
> the component is removed.
> 
> Fixes: b6bc07d4360d ("ASoC: cros_ec_codec: support WoV")
> Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>

Thanks for the fix.

Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>

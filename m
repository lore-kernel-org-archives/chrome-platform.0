Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430773;
	b=oISSaNydRqrBZ7jS54oIo3KxXo99J1sv7jPMdC9cJxPq9shjuHHnlO6+TsxKVb5/5iEb
	 qSJInjhcQoZs99Kd2xXHM4PSf7IRfbR6AqoVqRnsm79bV9WWueyTIAdb1FVYZ15orUZp6
	 e3IVypbyFGFAZBtosASUAPWxkGScJC7Q3doQL9L52QvyvZs/35sA8FzWbNCYVlT2C5NIr
	 amLEuyNp9sdUEKJf36Kf+65reyjTx9pWgxZIq8K7T8RzNRYzX2kG33woNXAGmoPmgtBF7
	 GHlTNTkFNEdr6YHb8Go3toYdYc5g5uvPdMq4j+6mDCHbo5k38viYTKmXPv7T+Yj2+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430773;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J0qZgmoQIdjGNHpDxjg1yLMX3UNttb8dLHW4Dc48yJo=;
	b=KpXk65JzUxkQ3C9m6r+ApquA+8Xw2DJQ0hmESvGtgC1BeEuKp9u6VQgrpOdPTNvZmBhR
	 xAAlM3CWpn0/zG6XpBt0YgKup1UGRlUZ++7ClnYYS+aVmU0D4gwjE2Wz8rQGOsSeHtuAw
	 8WQuIQsqbEwvqq6L3+jvheWxYf50HGA6PUtlApcvfeBAyzQxIxEpt7t8hRGKdBlT7gTYO
	 /PuGioH5vbJffrbeB1HAXNDlfVqjctTTWQDVFYXbOQIWb7ZAKAzMo0tEWDJAsZg5ZmeTc
	 gLvDDdjCVlFcVMHPpnqIfY1dAqJq8VbB87xLvtTJf7D66H52VpGWA2xQ51o7H5mrW6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnVfuEVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDA6606A31D;
	Wed, 16 Dec 2026 14:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnVfuEVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 096FB1F00936;
	Wed, 16 Dec 2026 14:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430773;
	bh=J0qZgmoQIdjGNHpDxjg1yLMX3UNttb8dLHW4Dc48yJo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XnVfuEVcwVE0lIzjd+qtc1GZMrXrHbFldUbV8/Ry5ncJElq6I+Fu42JY97puackZk
	 9Dk7kXeJ8GfhO8nJ09O3dS8KaOe0q6pdIU6SVcAv/92HnaQ2xnkLUP0nX+8A9PtSN2
	 QYJq9YxkuGhEfilEE9yPlT8MGP0mbHSYZtYnBWaKVCMciSsKF+z3Zjws+pli2buOBo
	 bKtBSaovFowtqSkjIVE3LDPqSMpTB3norEqVRfvemu98uOhsVfF5c0JJ8CQjIpV4av
	 9rLBgLXpyf3CX3EOdEJevrZRcdWVlRbZVUJDjiAMwZb5BLCC2m0b5xY27DnhsjcU3+
	 T+STap99eQu5Q==
Date: Wed, 16 Dec 2026 22:19:28 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Cc: linux-sound@vger.kernel.org, cychiang@chromium.org, groeck@chromium.org,
	lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz,
	tiwai@suse.com, bleung@chromium.org, eballetbo@kernel.org,
	chrome-platform@lists.linux.dev
Subject: Re: [PATCH] ASoC: cros_ec_codec: fix notifier cleanup on probe
 failure
Message-ID: <ayKd8ORxx4uV3mKh@tzungbi-laptop>
References: <20261215190419.4740-1-xinsheng.zhu.ny@gmail.com>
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
In-Reply-To: <20261215190419.4740-1-xinsheng.zhu.ny@gmail.com>

On Tue, Dec 15, 2026 at 02:04:19PM -0500, Xinsheng Zhu wrote:
> wov_probe() registers the EC event notifier before mapping shared
> memory and calling dmic_probe(). If any of these operations fails,
> the notifier remains registered.
> 
> The ASoC core does not call the component's remove callback when
> its probe callback fails.
> 
> Since the notifier callback wov_host_event() can schedule
> wov_copy_work, unregister the notifier and cancel the delayed
> work synchronously before returning the error.
> 
> Fixes: b6bc07d4360d ("ASoC: cros_ec_codec: support WoV")
> Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>

Thanks for looking into this.

Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>

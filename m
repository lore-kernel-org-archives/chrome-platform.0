Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821742;
	b=pzegAfW75HWXtjdo+/2vgf+h91O4I6J/ripq7LM6+h5MzZU3w9EgWWBHMjrqUZ10YA3u
	 TNUKOhZFh0Q2KYEAOdkcPiYZ2tUyYbaZlfBcEOGyKkgU3uhzNS9svqQ0zrTbWG0AmN7X+
	 vCbRQGVq8z6z9BXA/CGhHGUzaUlZN79YpmQvxshKvjwioH+dHDvXY+3/5ZX+7sOGuVhin
	 3NGcpVd+ioHzogXOg4eAqOBXy3pBeJ4QKKjf4xdkf6qyWoP8MBZJhnSoisRN8FhEzoXyl
	 e6pFiYRFpPC2rZ3Kv0AmudyP8pKWnXFSKwAABkkoW4zc1q+R9/H+xrUoxmeNwubglew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821742;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4HeMU759qBNUzsgAG1aIrbVrEMALLYZ2webFm9M5oXE=;
	b=u6tl3Ky3PJfYrGPbd/ddY3ugAzgIMkHs7jrqE3JvRBRVqgMcFsUZq9v+KBWJ+DhtyImU
	 Cjfdt1wnbkp2X6mcEwmBiZb8dKqmHvnIN63S/tHb2pmUCGyqrAwVmfRp7kMeTyQZ34Xj5
	 VJggC/mrDofioO7oWbPgSCTlKmrlKGCBf8oNQlS3ktwfOdLCN6dscfndExQpiZqyRkmH6
	 jFflquRTGh0+giRweMqKZr5f3UPWuAxGxksMlZose0V1JTAOoerQjHuTxkD84qnhBC66d
	 lwPOkZK29IT2cT+lS8XT7gpfMi8/ui2Nh1cpIDL5Q0LKTK+0H6+ZvpY45h5/eBWT4fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmaqQLWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6F4606A31D;
	Wed,  9 Dec 2026 13:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmaqQLWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114091F0092B;
	Wed,  9 Dec 2026 13:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821742;
	bh=4HeMU759qBNUzsgAG1aIrbVrEMALLYZ2webFm9M5oXE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jmaqQLWPNakFMtGjmkYPkalsfDVTtCMPvNZMez5Yyv/UELxVn3vFW2JzX89rNrIjo
	 d/3vCHPSxom2F6kWRLAXMFufib6BfdQs0t4V5znvaqgcsA0ySO1LSLy86J89nI47Hz
	 /x4TrSQ7ro8r3szl2sOKDBYJmGhw1fnyH7z1+P9g/UXlDLThuLlyn9RD7gVKwZKusr
	 tqneEaBCYTK/x/GaqLTk5gwmc2+KvYjepncpKWMEWtjBZ6FbtEQkL1KsGAsxdSV1I3
	 g/3tx4+TrrNIb9bkoCDVwEEkDP6Ly/zHNGAAoVLt1AjAiw3rkmzjLZRS9bJ0uT8Vqg
	 2pMxORbGzMWyg==
Date: Wed, 9 Dec 2026 21:08:58 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Wang Yang <yang.wang@deepcomputing.io>
Cc: linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev
Subject: Re: [PATCH v2 04/13] platform/chrome: Allow transports to select EC
 IRQ flags
Message-ID: <axlS6rObZqlmSCLe@tzungbi-laptop>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
 <20261204042112.2985112-5-yang.wang@deepcomputing.io>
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
In-Reply-To: <20261204042112.2985112-5-yang.wang@deepcomputing.io>

On Fri, Dec 04, 2026 at 12:21:02PM +0800, Wang Yang wrote:
> Initialize IRQ flags to IRQF_TRIGGER_LOW | IRQF_ONESHOT when the EC
> device is allocated. Use these flags when registering the interrupt so
> a transport can rely on the trigger type configured by its firmware.

A possible improvement on the commit message:

Allow transport drivers to set their own irqflags.
Use IRQF_TRIGGER_LOW | IRQF_ONESHOT as default.

Will apply once [PATCH v2 02/13] is respun.

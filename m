Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821651;
	b=0GpOc1kAGhWgpE87rJ23pryjainoxtM8hIVT/P6O/IK0d1Ef/FWGj0wWYOBHHFCC4nvJ
	 hc8/TMLXOJmfUofNmzOllzJ0PIT2osh1Q5W6iRZySGiAtzoEnWHfM4ABxVXmk8dysT64F
	 Qji/zRZhC574NxDZtFmYbbP49+G3B+96mvOGm3FBc+KSV680HtYPaNqjMqO1ZZWNDFzVn
	 ua41DRajTT23qkfLenUhwoaKXzGLCcTrh42tiIxx9p+uVlQGEK5n1g/ypyWAaxVtaE/iw
	 NaSZJ+4RN/klhElxat0+al5RcoEQQ6n3fhp/JMG4KpKopT5XeYLFuz95booZrr9/fDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821651;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4pUlk4d8ta8QULUwVSYQFOOVEPzJPNPHSlKUOiH5Vus=;
	b=HeqFTAQt2nYDXSqbIOwDP29dBREIf7vPF01ZeD4XtsqboOANYRW8xFV7ipLOf/aDS2on
	 nMvuuR4Q7+kK1E5JkY0xcM9RRJAqWrZ/D1czPltBmS6ngqovviI3olpUsBAIYVtC0a7Ij
	 fMFI1zBgvOTPf0/+9zwFymxY9Xx2lJV3fxpmd9McAAPB64FFqcBgxMpPGo/BT0Zvr+Lgt
	 fuHaj24U7HgpdPn5QAsOHF7Z+ouxn7zJgsykdDzselCSj8jJH56ZjbkE15XIFxQI5ZMit
	 c1Do5PhhVbziz/miR6Vc0z62ywUKrPC3SsuT4mXFXB80OoD/f8DCTIkhqBuUyrpBweg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yp5i3/Ap";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B09606A32D;
	Wed,  9 Dec 2026 13:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yp5i3/Ap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F881F0092B;
	Wed,  9 Dec 2026 13:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821651;
	bh=4pUlk4d8ta8QULUwVSYQFOOVEPzJPNPHSlKUOiH5Vus=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yp5i3/ApipBTzVHnqTvLOHwTYbJsyBINzJFYT6YEEWGVWQQEzKoVFHPkvU9LOmAZh
	 0Mo5U92yvbrOQ1jRg/Cw6eTJEiX2BNnzEdrTRDrxkxUo7/5juUc6dHRYqBKWy7o3NG
	 pcONXUmEDsWyYvNU9nkLXThINRH2sfGLflosiGQquSzN0+LirN2c3gZfjWVRTc9FRT
	 mKoH2IpTFvER33dSL/HKo1XGJtf8OH63MlIdSegN0BRU8nO+9pwESe9KHL9JRyuu3p
	 QU/GsejDGcCSra/l8yMeIbHBQMrU8P3DQ4Mh1PxcNm6NiRBC0bpEDjWnHFI3oj7Wav
	 QyXBvM7IEpMcA==
Date: Wed, 9 Dec 2026 21:07:27 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Wang Yang <yang.wang@deepcomputing.io>
Cc: linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev
Subject: Re: [PATCH v2 01/13] platform/chrome: Correct LPC EC readmem bounds
Message-ID: <axlSj5qCZZ5pxkso@tzungbi-laptop>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
 <20261204042112.2985112-2-yang.wang@deepcomputing.io>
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
In-Reply-To: <20261204042112.2985112-2-yang.wang@deepcomputing.io>

On Fri, Dec 04, 2026 at 12:20:59PM +0800, Wang Yang wrote:
> Reject offsets outside the EC memory map before calculating the
> remaining space. Allow fixed-length reads ending exactly at the
> end of the map and reject oversized reads without underflow.
> 
> [...]

Applied to

    https://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git for-next

[01/13] platform/chrome: Correct LPC EC readmem bounds
        commit: 7a840a869d5e59d1796a1ba0c79b45e4049bd1e0

Thanks!

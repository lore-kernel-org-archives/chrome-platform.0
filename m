Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183023;
	b=yAe0LsbsscMk2GK0qcGEQDx8klCld9FItin4c2OroztG8HakSXz9DI6641hXrdvPXzRY
	 LVUkgYTSFzK7hHLkTFnbXzQz6A0yVXaYMB4i1xzAbrEUa+G5dLQ5QvL6JGBBgIgZiDIVD
	 U5net+fcmcyhYXNRvezUTNq+bl34k1lUq0NQgytJiQnibYLFTDI1mS0o++JXmm7KdVi/a
	 WEVv6pBVDyFXmb3YDMk/MHQS3K9XYIMcufa5AHbh6M8GUs07NxUZKi2bf6Qr3hkP4H5OE
	 5ie62nmJE+jPQvsarDVA5WgJEvKnOb17Oc2u7F08GNem9vaxmhu77H3ptNu7BuHyofQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183023;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8RMYVMs5Cq6jbt6x9G2hQEumWmpPTeXNOyDTz4sfe0Q=;
	b=HHtRqrKWoYpN3qZUY+4vHodVtrci2wQTn9BKe+OnwCRQ6pWof6tF0PHryFlXxq7LrkvR
	 8q3o2jt/bcVRpLyhc0ytdGbFXycS3Xa9GFe0S4zXC2d8vd1+WEnYUl9huPxH7Q9EDFZ8b
	 Bz/uNyhj55BqLIYRdtyzAIV3DV16BhcwClUfND3/c1wOFEyMm3OdJm+YAuIWbqkZueTUH
	 Ixtd8IBPdho7gYNn9rrrBY3FXVrtr1jctPLFJu16VmsSN8dlDup+0H832R+RZjygQez2G
	 HBaStxxf2k86YKMtPg8JWXHxqeFQe6Ztj+MCrcX1wE8qQsgveW0MyZ22nAcUNJgksQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lkjnqi6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0867606A31A
	for <chrome-platform@lists.linux.dev>; Wed,  2 Dec 2026 03:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lkjnqi6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 953DF1F00893;
	Wed,  2 Dec 2026 03:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796183023;
	bh=8RMYVMs5Cq6jbt6x9G2hQEumWmpPTeXNOyDTz4sfe0Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lkjnqi6ISbEhaKl2QjILTgRKsfdrD+0SOmrFWzVnR5HEEYAvXyjV5CuZHywbNpGEn
	 BxzbpV6Oep9WgNdrkC4xgA2QbB01VhSMNM2yyO6zLX44GDL1/bNzUQ6OEwdRw96F0Q
	 TYt1w1D0xjc6QVleGaWfgJUM6o7ZoEQy79LiY8yiKy6ipLayEdmU6+AF7ZPvYpBqUQ
	 53pa22TdmObHnrVEpYbiJuz2aI+u1LnlDM1fdJYGp1ndToOOmn0UKoMFbdm3H3tFq9
	 4UfaclESlFjs6hyJKdhKpK8d/6+zRV27qsxRQJT4BPl2rp74224aiC7p8xgdyJTGWc
	 6cBIigmDTDU/A==
Date: Wed, 2 Dec 2026 03:43:40 +0000
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Masaharu Noguchi <nogunix@gmail.com>
Cc: Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev
Subject: Re: [PATCH] platform/chrome: cros_ec_proto: use KUNIT_EXPECT_MEMEQ()
 in KUnit tests
Message-ID: <aw-T7ER7R4Lum6db@google.com>
References: <20261202-cros-ec-memeq-v1-1-81835dd60eda@gmail.com>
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
In-Reply-To: <20261202-cros-ec-memeq-v1-1-81835dd60eda@gmail.com>

On Wed, Dec 02, 2026 at 01:20:22AM +0900, Masaharu Noguchi wrote:
> Replace KUNIT_EXPECT_EQ(test, memcmp(...), 0) with KUNIT_EXPECT_MEMEQ()
> in cros_ec_proto_test_cmd_xfer_in_progress_payload_4bytes() and
> cros_ec_proto_test_cmd_xfer_in_progress_payload_gt4bytes().
> 
> KUNIT_EXPECT_MEMEQ() is more readable and prints a hex dump of the
> mismatched buffers on failure instead of just comparing the memcmp()
> return value against 0.
> 
> [...]

Applied to

    https://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git for-next

[1/1] platform/chrome: cros_ec_proto: use KUNIT_EXPECT_MEMEQ() in KUnit tests
      commit: 7f6a0febc88dc88c5cd3f9d27b398eaff6043b91

Thanks!

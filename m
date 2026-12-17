Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591758;
	b=US1DNyvhRcwb06Z2/ipsW4xQVMbxAMl2WTzfI+0VEIjXODLIfGr8g9CUn8KgbKYJocTR
	 RgNNYhLuVtk6+iphwewbcmNt/mIsCklu2OajwoKqzC42MZJo0PyeClC6guRTs7mCSbk4N
	 oox0abos5Xqma5N7rO39QfsdO6vDgI7kdC4BroiBtEiREAaCGTo+JIJq+YpBj5BofBY5b
	 0ETMmmvHBYRvae1BDN8NfcD/0P+Bklj1n1xfWfat4CORdMdNItw2uqBEuDNbrDpbyElYt
	 2nZkqtY6Y/YU85bfjwZhyQiqugLSZ2ZAB4h0xYqPg9WUtKLXsunx5ajRcrrz9Suzz2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591758;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Pv6f240UFnHLx487spP7O//KW3XT6Y10+v4iI39GUbI=;
	b=npxwOPLfTPMUVejUmSYxAXeFaHuC9fstFVjhuI09I4UNmPIA2QRzLZ53aUsn/AV1sLel
	 MRMF37NpSC1c4JskOxtxVGQ34HS8oB0o5BxeJKsORePMTsy1hcptNTkgYB/x2upI3eXO8
	 XUgo/KCnC0qs07Tpx48wM9/4OKtndp7mFESZrjMFDb2kxx57W/mAUw3oEKZuTLyikLMUu
	 JlVq/itlsMy/+GyvF+acQ2p9JlFp8UgOGiEG2hRcx0hcPB/jIRQShqwtqqMRm0k1XUhbe
	 pQfz9GBg0Xyv/VPBSs0x0Wo9XofhXgYp9iJSYL8VVf/iJ28x3Jqiu0EuILOTckYKhow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czSFffr1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B0C606A32D;
	Fri, 18 Dec 2026 11:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czSFffr1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A06A1F000D9;
	Fri, 18 Dec 2026 11:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591758;
	bh=Pv6f240UFnHLx487spP7O//KW3XT6Y10+v4iI39GUbI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=czSFffr1pw2ZEsJlww65mAxWAfj12ZAxweHFYqO1bjBC6MkhHDwgOwyp2iMI4vFnm
	 2UnBs0x82ZerodLTUXWdB1bUwFCd8fx/pRIig5WnZfuU34luE19NR25Kkti1mwQYkv
	 cR7gle/CjQMcrXlAKD/egHkDos23zBb/SyJN7KkIkyzeU1n+Mc67pkL7KK8mTVIiiY
	 KOXh2i0EK7+8x0cnnCi/QjKJynu9oMmxDHnJINNF/V08EmgMKJIorJ9XnJ9q0iJ25k
	 FBGzglHyKmaBnz+wGvgbcloBaaSQjP+oWdchZSdIh9IvdZt43t3yusA/6Sgd5+VinB
	 5CHVKtvr/MU1w==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 4AB8B38FFC77;
	Fri, 18 Dec 2026 11:02:33 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Cc: cychiang@chromium.org, tzungbi@kernel.org, groeck@chromium.org, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, bleung@chromium.org, 
 chrome-platform@lists.linux.dev
In-Reply-To: <20261215233439.64358-1-xinsheng.zhu.ny@gmail.com>
References: <20261215233439.64358-1-xinsheng.zhu.ny@gmail.com>
Subject: Re: [PATCH] ASoC: cros_ec_codec: cancel delayed work on removal
Message-Id: <179752757226.285774.4860021305263878898.b4-ty@b4>
Date: Thu, 17 Dec 2026 17:12:52 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1120; i=broonie@kernel.org;
 h=from:subject:message-id; bh=jH248AfAOHVkyH5KoTYNAhgKsGfSO1aDC8p6ufxIujI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJVhY66sR0o3f2xIkUykMd762kWx1tu6YkPqurZPvm8U
 puvn+7TUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIns9WJk+HCDYeeCrWdmWhdF
 twVsUipbFvt8SpzJQ//ip+t27jhWm8fwP79T+K6UR8Pb6V7+vdenfr60+KoE1/yVnWui7n7k65g
 /nQsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 15 Dec 2026 18:34:39 -0500, Xinsheng Zhu wrote:
> ASoC: cros_ec_codec: cancel delayed work on removal

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: cros_ec_codec: cancel delayed work on removal
      https://git.kernel.org/broonie/sound/c/4d035c8bc1f8

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


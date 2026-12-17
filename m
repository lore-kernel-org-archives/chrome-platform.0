Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988305;
	b=JiwdyJsQD0u4YBDi0Sdre1VD7pYVDKBZTPODlrnhUQiobe83Z0Axm+ymUUTHT9wWDDjE
	 S2UtrKzQz7JrY8MX9TD4imL337YVbF2Uvf/ozFDc7gCiW9M3/mljyLANSLshucYbCOWPE
	 uSuLLC8UIxYuocwlko2bBdmCI3T0gIOsMQYulW4xES9073gjLTfUxsjkd0ZV0SWJnMDQs
	 iPFy04A2UAATq7hT3WjTozDzGiERCqmKrWjdnDMBpcjSb+naUuyzx101wWQJ0oVRN6wxE
	 jF2fOIblsuCqFC2SByEcmKu97urGuIG3YzIXET5SnqGOOPPplVTkjYUnMah6WYKHnpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988305;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=2TjpjVLRcsWphJX8TPhLUD6DfYGDXrSKqsaeEbMIENw=;
	b=Gatsi1A6wbggXo4+3sWKz5C0nPhWRQbFkVFH3gp1EhQt5OP2xJ973sdFt2ra3fEz9WeN
	 mx/MkzE/UA3MsuTIxw1JR5rd9MKO2Km1Qq0/q8DdObLW1TtcGbEPgtP/OkJxr0VDJ2xAp
	 Z26vgA00bCq5bLEzyg2wX9BdL2O9Xm8xnR/jcv5MKjAco2Kpp3fdzXvX6ysxC8QCkBMF6
	 q3G6GDsS+/Wn5bXtAYDIgGDH+zi+Vw0hzuhUrKbHz8EFf9zsZstG78zkt68RU7NtUGT6a
	 CHgRBaGIRd8aPcZMK0e16G8+UvwAlAkW07OBHZSEachkRa0geKwigs/Jr/AlVZRlbNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxYdVLFP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AB6606A31A;
	Wed, 23 Dec 2026 01:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxYdVLFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF54C1F000D9;
	Wed, 23 Dec 2026 01:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988304;
	bh=2TjpjVLRcsWphJX8TPhLUD6DfYGDXrSKqsaeEbMIENw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FxYdVLFPmT+iTrJZy+p76xbDkPXnyvCgcA1xm06BAgQz4lo1Ka8oBw41AtOqXcIT9
	 Cu8COAmputriK8Pt2IQwUE8JwvPqoufvn/LDfn322eNWKP4xrBylx47Rd0cdKHKyD3
	 BJ3tI4uIsXXfDRD2/tMbaifYfvydig4ZuZXZ1YZs15RQfX3Srl9PKruSxJgB2gj6kx
	 T9SwhflAT47vAsv6fAFa1oWhJX1+29r4xujw4O3g1LDrucSBXzmJ/Nmz/hSu54kuP2
	 hXbuSdayfI9gt0nLK1AhseVUBjgIHxPcNSHRS0SwRo3s8rk5tn5aMIkoe0QyFEMgEE
	 Ux6uuqp+HsVqg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id E50EA3AC6307;
	Wed, 23 Dec 2026 01:11:42 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Cc: cychiang@chromium.org, tzungbi@kernel.org, groeck@chromium.org, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, bleung@chromium.org, 
 eballetbo@kernel.org, chrome-platform@lists.linux.dev
In-Reply-To: <20261215190419.4740-1-xinsheng.zhu.ny@gmail.com>
References: <20261215190419.4740-1-xinsheng.zhu.ny@gmail.com>
Subject: Re: [PATCH] ASoC: cros_ec_codec: fix notifier cleanup on probe
 failure
Message-Id: <179752768939.285774.409250214992854949.b4-ty@b4>
Date: Thu, 17 Dec 2026 17:14:49 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1134; i=broonie@kernel.org;
 h=from:subject:message-id; bh=uQrnc54eoaaznXpNzijB5ac/ukfscKGmzHYz2grAys8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK15c9pvsixSiiQ2r7RVfLFr95v637d4WC668Ey/UW/t
 Fvns2fXOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRHl2G//XdHeamZ24pSP+Z
 urA2aGZDzrf0MI+Qg9s/WUbmLNlQbsbwh5eJ79Pu69K+vp47BD4c+B1aV9ea7N+r3L6jsTdKoi2
 bFwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 15 Dec 2026 14:04:19 -0500, Xinsheng Zhu wrote:
> ASoC: cros_ec_codec: fix notifier cleanup on probe failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: cros_ec_codec: fix notifier cleanup on probe failure
      https://git.kernel.org/broonie/sound/c/047df0d0f819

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


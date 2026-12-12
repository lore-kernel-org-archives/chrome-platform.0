Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079324;
	b=KcF8aKz/qII6zQsEMU+MB83BTMsy3CLePYMri4Md3R0tOAYq79oQha73jCTVRIRjkPgu
	 6jzlENF8qAjgzNlivPDJLKqKqhOF8Cc3uz02k4MtcVcLJfKYsiTPb1nkRFlyvPSrqIVXt
	 08rwhWJsx27vvf+vSaAyKUBL0FT3RFVMz7kFR7sKZyWVD7f+LgbgicgDjRNAQMLhzZkdv
	 iou6REq0c1QevAoOri7/hdSRpCq7o+5++oAKSpuZwkM4QqZNn55xQIyHQNmfIykNHy6hf
	 765rxmLSS19/05Pe/1HoHkdHC+hBQByaHvaW46RraPi4uKO5odTO/mVmPnRvrcWS/bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079324;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FPQnMSIzzzsGGfyGPPeT9lXanhIVkcf5bomMiF9Vr7g=;
	b=HY89n1oujoHRXF0G+MROlnTx0M04vvHHOSE7/dNZPy81mG8LtAosmgq5TXRgP6l/2qj9
	 GOm3DrCjsWdSbPLfMWpjiUs/hqvselO2ATOLheptTDqHsnkNsFhsfeHvKwHrtdVEqKFvb
	 /HWPd4XJdpqSKZOEC80IHokCZ8WSotXAD7bMbuOxCncimF3iLTUaVxdEooHjEph7r0ho9
	 r4bXcrK+i0dkdOmZf3dKeQucy8laIvBNlFaNwVJctutU9QX2wA/OE3nfhEAfiEOPCGH0a
	 JXk1DVc7Tgt3Toxub4BUCLdyf4xbMlEOJW/0weTu03CsZf3daA1SBnLa+veLd6Y/+oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYguqjIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF975606A31A;
	Sat, 12 Dec 2026 12:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYguqjIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69501F01562;
	Sat, 12 Dec 2026 12:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797079324;
	bh=FPQnMSIzzzsGGfyGPPeT9lXanhIVkcf5bomMiF9Vr7g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iYguqjIABEaVua8j+YBUzhmMvWjc/bZjItQzHUZrfdFr63IfvauRttj64YSarzhDB
	 yMaaXAJ2lvcPjI80p4sLBc+BGeXyFDLXdjEjeIdPLKUi7avcCga0AG+/wSxPE9iOcM
	 gNwrebjZl28Qf4piKjxPWgy4bEyOwpTwKPerHDza0G1wf3Cmq/FxkgVrcASiTTUvXi
	 lYX2J0yMOLei9CKOj+oNNjklWW0xADzVvZtuVjBBkMOH+uN/htDAx7qmKU2nFlDswq
	 Tc/KnB/y0nUnGAzGZ1EXfiF55xGV2gCc7+vdxURDyE3/TDgq6/8rg/ojV2XMQtIBKH
	 zCEa70g+FJrXg==
Date: Sat, 12 Dec 2026 20:41:59 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>, devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] platform/chrome: of_hw_prober: Support trackpad
 probing on Tarkin
Message-ID: <ax1BF9-B6fAokrmX@tzungbi-laptop>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
 <20261211133756.18950-4-sinha.aryan03@gmail.com>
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
In-Reply-To: <20261211133756.18950-4-sinha.aryan03@gmail.com>

On Fri, Dec 11, 2026 at 07:07:43PM +0530, Aryan Sinha wrote:
> Tarkin ships with either a Pixart or an Elan trackpad on the same bus.
> Both are always powered and expose no reset or enable line, so the dumb
> prober can pick whichever one answers, as it does on the Corsola boards.
> 
> [...]

Applied to

    https://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git for-next

[3/3] platform/chrome: of_hw_prober: Support trackpad probing on Tarkin
      commit: f7f3a34dd8db7dbb19b2373f30a8704997a22a57

Thanks!

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134467;
	b=Fg9pHegIuXel9KoivHIGZGoJS5/Ps3eEvDrdMY25QygWiUqiQ8llvYNcgp0CDRqqWlA8
	 Qj5x2KJUhIeSwhfI/TCzffo6TLAu5h0DLcyRVYqeTHTWkr0g/8hAcvNH8RV7/R7qlCWNP
	 aN/Qe4B0paPKNVKpFKA4ODXAi/LN2yYp8lwIwuDtnR5qV0AXrirFgeog6eBeP/QaltAln
	 W5EEb562AgYbckvM5YAdJY0HyTa3Lt9w4ODpE5Vc9Ld1LsYdqohXkKSbt3RphJ8DH3XqZ
	 9j32uRV5d51I7Idsax2rFvayitf7gAd5GdijuMVDQjILpcRzRDpjy6p/0azm9mYEXvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134467;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=hLzeqwCRau11AXUg0L5HTBxeZGrpiLwaipU/dp81Y+0=;
	b=nolHc7H8FiO6u3thz7k7mHE7DMZyACaPsQOPT/P+K8VRFKSKgLret8RwUZfWBomDCpbz
	 UulhIY8uj5TaQb4rj+Me67VxQf6ue86KidK3Lu/+8C908xoIHQYqQQ+6x/lOAU+rB+5ki
	 xpxnK3nE5JOHzLcPWEZFfDLcY1CwtmmwnyjVmDWpCXnARMw0g3S8JZtR7qLJnDNrtoZVa
	 HGUq51UiXpfRg7hwdMZc+FtjZaE6lkdtfyJDg/qEP4Cz2+ejMXur5DqsmCAMJtpiWSlCw
	 P6Wr/H5zzgocBa4rKtXDSPD9rJPiYghpTtu6N/ox/dfpbZjIjkw+KJSwNZnheksorow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxfU9ZVH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC6F606A31A;
	Tue,  1 Dec 2026 14:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxfU9ZVH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3181F00897;
	Tue,  1 Dec 2026 14:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134466;
	bh=hLzeqwCRau11AXUg0L5HTBxeZGrpiLwaipU/dp81Y+0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AxfU9ZVHih94x+GvoDD+Mv/msfxIOKkUs8QpRbpEJWTfL/+yRxW2wCV8e4f1+ZWf3
	 CL4VcCsvSXMSx5EBB2oyD2+tG29whPfA0A7E8S3gRjVkKWjWNsx4/fzqjHo/J6nqMq
	 /LV/+c5uYdwSkugkpqQJ71/uzSRWawn7SyNdalbJivRD1+GiF3wWtl16EIl1MPcq/R
	 u3h9hvRzkIjegFyPtM7Cvsfda1k99Zg4auCx73c/kWLUddfPEl6V5zwqmnJURGruT5
	 zT8aeItFNrpcLnv1XVn9HQSCZmrWOCh3RJZng74Y8Iy2OA+2zhz9Z6Ick4g7+tk48W
	 Kkb+wS/wiJ9xg==
From: Lee Jones <lee@kernel.org>
To: bleung@chromium.org, lee@kernel.org, tzungbi@kernel.org, 
 Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: groeck@chromium.org, jthies@google.com, chrome-platform@lists.linux.dev, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261123025022.1761-1-laixiangwu@cmss.chinamobile.com>
References: <20261123025022.1761-1-laixiangwu@cmss.chinamobile.com>
Subject: Re: (subset) [PATCH v3] mfd: cros_ec: Drop OF node reference in
 ec_device_probe()
Message-Id: <179613446272.52796.997915705648470427.b4-ty@b4>
Date: Tue, 01 Dec 2026 14:14:22 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Mon, 23 Nov 2026 10:50:22 +0800, Xiangwu Lai wrote:
> ec_device_probe() calls of_find_compatible_node() only to check
> whether a "google,cros-ec-ucsi" node exists in the device tree, but
> the reference held by the returned node is never dropped.
> 
> Scope the lookup to the UCSI block and mark the node pointer with
> __free(device_node), so that the reference is released automatically
> when the block is left.  Keeping the lookup inside the block also
> preserves the short-circuit evaluation of the original condition:
> the device tree is only walked when the EC_FEATURE_USB_PD,
> EC_FEATURE_UCSI_PPM and ACPI checks already passed, instead of on
> every probe of every cros_ec device.
> 
> [...]

Applied, thanks!

[1/1] mfd: cros_ec: Drop OF node reference in ec_device_probe()
      https://git.kernel.org/lee/mfd/c/b6bded8b8625

--
Lee Jones [李琼斯]


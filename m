Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893937;
	b=0TPIoeoJHtRIOiYWKUGWYvN4sHaJOFqHJviX7ACOOuHlQemuFCeP1bSUaDnjOSjbd//M
	 trpxhcEhOOw46TJgxWNyi9FtP0K5KcskZt7C/72qkQz8+LWDcnxPgZC+vSIVvUYZ+7O92
	 bsCkDhYOraqNqfCcV7+nAg/vIsYJl7inFCOXJtxTfBrjRJt+QQGkpTkPLLnT+KJcYqkJd
	 gWC9j1Ag/9ngMONwPYDipq2Rnh6QM0e89cBjxnLXAi2dO2iyzAo50OBAmlXM22EKn34kQ
	 mKxdWiwn0KR53aJ77aiK0GTn6cdRepnVi9ml/808voqgtiMM/L8VU5oGSZHyDME6VGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893937;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QZacQng0OBtDLmMWlKSbEQjy/rNHjH8jlZiaNaAwzyQ=;
	b=l6KJI+1vX8qjCYHG8zB9C2afEU24nc2sirdEacI2evC+qt+3xOUyPnLcf6vfGEqc3wm8
	 OntNPq+uqJbzcl/ihclpA244OgNFl9fswSQAUNVlwTyJpmTnZuy1UNNybpAkEwnHzYHOw
	 2r28+9IoldNebS/mdSgSYTjC7idVIgIzBkBS86FFI8ERT8qAX/K4zDeRbsWGnzzuf8rjv
	 q8x/qAx1kJ6qWKtuqbgWqLZ1pBKPCwexYaXwqr3K3q09UJVvGkgk8ffdBRbh4hCx3ekFs
	 TCZ1QHZ2KDjfWpmZZj9Nq86bZI3LsZrLV2+0Fc3KXskuUAt0WJhFxScXA0xMijfXNFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd8zXGB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE29606A31A;
	Thu, 10 Dec 2026 09:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd8zXGB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BAD21F0092B;
	Thu, 10 Dec 2026 09:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893937;
	bh=QZacQng0OBtDLmMWlKSbEQjy/rNHjH8jlZiaNaAwzyQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fd8zXGB0iTIGuih/Iwm4UZ2xTuCCVrq3X+1zrqkq2BOYEYGuHFdETmabs3LQzYdZO
	 Z7WKjiyy/uXNHt5ruwAaCmmazVsPpSpCmameXPkwZw9Jeoydi1f2w2d1G6ZSQm/4dq
	 ndmaEJ2IfMexZEFH0h26N69hmFt/zsRJIN6doN4AZPUTpXKUpZJAs8+eQ33wS4XHSR
	 Cf/ryj4rqVPTBABxOyO/t3Hrm5z+DStDuuL9ZOmMEJzfCdnT8K/vnP3KYjvccLd9lx
	 eHULAF/MAu58dSBs5sA6g85WW2PH56lGQvQ2bYqhqwszLEVO3riJLwIlcVL7CmZZQm
	 wk8gLU6otBHQQ==
Date: Thu, 10 Dec 2026 17:12:14 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>
Cc: Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/chrome: cros_ec_rpmsg: validate response length
 before copying
Message-ID: <axps7tUH0dPk3kih@tzungbi-laptop>
References: <20261209192801.65774-1-hujt25@mail2.sysu.edu.cn>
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
In-Reply-To: <20261209192801.65774-1-hujt25@mail2.sysu.edu.cn>

On Thu, Dec 10, 2026 at 03:28:01AM +0800, Juntao Hu wrote:
> cros_ec_rpmsg_callback() only rejects len == 0 before subtracting
> offsetof(struct cros_ec_rpmsg_response, data) (4 bytes). If the remote
> firmware sends a short 1-3 byte rpmsg frame with resp->type set to
> HOST_COMMAND_MARK, the signed int len underflows to -3..-1.
> 
> Because len is signed, the subsequent check (len > ec_dev->din_size) is
> bypassed and memcpy(ec_dev->din, resp->data, len) converts the negative
> length to a huge size_t (~2^64), causing a massive out-of-bounds kernel
> memory overwrite and immediate kernel panic.
> 
> [...]

Applied to

    https://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git for-next

[1/1] platform/chrome: cros_ec_rpmsg: validate response length before copying
      commit: f68cde9d19631e9cdfe2fbb69566b54e91dbf746

Thanks!

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821677;
	b=O83QF8TP8V2ns2mTLc5Vsy2FxeQE5k45jzb3R08/yjM6p1J7M6A0pZ6/4pIkqqHBlclA
	 g2XALTAsbf1KBpPM3UUICy9lymineFQoGhEM7tonSg/fXOGgm3hlnY2WaPE5TTTWM60t7
	 c8i5hFPzkxF8mV56EWjsnlniMqpjYHkRX9Hk29NOhLMtP4emhRXptqQMlC5fkdUr0S4Pw
	 xKp/VFz06Y2/UwwpqSr2p/bsjNjyknPL2qZT5RkUTCLo/JZzZv3rTVLrb2fFwmLFiiHfY
	 NrYKr1YxhaO+ZqGq2Ae7acfvWwqxml98Kyz/sv25XjU0JkAci+fCCqaMQk4ckl0yj/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821677;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tMqrKO0LvPiNCvNRlXQ4GB+sOPgFpj0x67bDzi1LZMs=;
	b=AtI3ybt1RNy8CkNflb1DwnVnmunFHaAABenTV6lcHpLU+SrKc+RM5ESGquA0U6rryNKe
	 1EyJtRCvmBvEILFLhFOEKhkuX2lYgvmRekzaPJIYWHGGOe/1ltcYjPaTU2SFkziD1k8/a
	 RG49ij5xMASjQo41dnRirBOZRXxkmH0riLNPa8L9mE+uMWkREbkorqs/1F1UG4C9vhvst
	 JTtQKdXqm8C/RUeVf1kgYYCHw9FsFFZTDx6Xj2Z9YkI8G7nZ5wjm2VDCEhwleECKBNOZT
	 Gixf2jgbp9ZXtVVonnkUE5+TRMexZ7iFdHOUXmw/qBXA3Y87mWI2R4OPsnvV8FXDjig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIvFBwRH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5E7606A31D;
	Wed,  9 Dec 2026 13:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIvFBwRH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF9E1F0092B;
	Wed,  9 Dec 2026 13:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821677;
	bh=tMqrKO0LvPiNCvNRlXQ4GB+sOPgFpj0x67bDzi1LZMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GIvFBwRHnGDjpPjsCuPRu5WKZ28Ze47Nz3HcGWPh0NmDLUPVs+u/vpq/rH2+7JfrM
	 Yn86uSvvBrGe27KSNlafRAwLibrptGMu8oVgDuxO8IKwXmOlKvYLlcOwa0YTGGdUjV
	 scQR/tXpTNuncidxBI/Vi9FKgassR8EiRLaaCoY4c+pHcdCwdMoOdoiWt++oUKTLog
	 TchhzJ6COl7k+CCwicesY9QH20cJBVrnKC73d+q0eERPWXiuHA8jkxfx2O3jVDkMSh
	 zd9clVQYm3XDR1lBjVIXE+gT/N92DWQ/k+Dr7PsGu5KWSSEI2FUK6Snygqo+TdvQqW
	 TpKmK8U7DHgVQ==
Date: Wed, 9 Dec 2026 21:07:54 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Wang Yang <yang.wang@deepcomputing.io>
Cc: linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev
Subject: Re: [PATCH v2 02/13] platform/chrome: Extract LPC-style EC protocol
 helpers
Message-ID: <axlSqqobmLzvRA58@tzungbi-laptop>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
 <20261204042112.2985112-3-yang.wang@deepcomputing.io>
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
In-Reply-To: <20261204042112.2985112-3-yang.wang@deepcomputing.io>

On Fri, Dec 04, 2026 at 12:21:00PM +0800, Wang Yang wrote:
> diff --git a/drivers/platform/chrome/cros_ec_lpc_proto.h b/drivers/platform/chrome/cros_ec_lpc_proto.h
> new file mode 100644
> index 000000000000..7f884ffe823a
> --- /dev/null
> +++ b/drivers/platform/chrome/cros_ec_lpc_proto.h
> @@ -0,0 +1,32 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef __CROS_EC_LPC_PROTO_H
> +#define __CROS_EC_LPC_PROTO_H
> +
> +#include <linux/types.h>
> +
> +struct cros_ec_device;
> +struct cros_ec_command;
> +
> +/**
> + * struct cros_ec_lpc_io - byte access to an LPC-style EC interface
> + * @read: Read bytes, returning their checksum or a negative error.
> + * @write: Write bytes, returning their checksum or a negative error.
> + */
> +struct cros_ec_lpc_io {
> +	int (*read)(struct cros_ec_device *ec, unsigned int offset,
> +		    unsigned int length, u8 *dest);
> +	int (*write)(struct cros_ec_device *ec, unsigned int offset,
> +		     unsigned int length, const u8 *src);
> +};
> +
> +int cros_ec_lpc_pkt_xfer(struct cros_ec_device *ec,
> +			 const struct cros_ec_lpc_io *io,
> +			 struct cros_ec_command *msg);
> +int cros_ec_lpc_cmd_xfer(struct cros_ec_device *ec,
> +			 const struct cros_ec_lpc_io *io,
> +			 struct cros_ec_command *msg);
> +int cros_ec_lpc_readmem(struct cros_ec_device *ec,
> +			const struct cros_ec_lpc_io *io, unsigned int memmap_base,
> +			unsigned int offset, unsigned int bytes, void *dest);
> +

struct cros_ec_lpc_io first, e.g.,

int cros_ec_lpc_pkt_xfer(const struct cros_ec_lpc_io *io,
			 struct cros_ec_device *ec,
			 struct cros_ec_command *msg);

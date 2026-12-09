Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806093;
	b=GCjHKE4FQ54A6yu5tITYUSmavQmER9YHfFXpXC+buA4zzKV4YyyZrVZJl91T80MfyR4L
	 UIrEq6c6IpYe3/r0ZPyKTeOegP5n+IO30wAuspz/7V+gvCREFzf5CLlp1oCqL+6qt43l1
	 LqQG7nfWIcIRWmL8zWf/U/j528CM9i3GKKwlOGRU5uWsziz0mavIdrzambT58rlKYsMI6
	 D+8xAPQeYVwlRye8PZOIHg4Ud5DCTqTpDUW5wGXTwHvtlmR+lMFrGRR1VSpDBLzgYyEl1
	 pR7zd6n7tyMLjX6DaPDEYt67jE74yTbV2CmKuWydIVxdavIEYvWaWreGNz1uCFhJqoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806093;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o+p0zbi/aQtMhIa4MESMhVVtV0xZm1v9iV6zBjkGNWE=;
	b=HItRcrVQ7o4ssNlQ7nIcDVTPxkBulMZ+jdEPwrsXNn/x5AZ6RpJ1QLAx3vBqZ4JxHgF8
	 LeE5uudsLw4FHRIbCBHEzCGAjajjQDZ4Ok/E/4g9am37wa6if4o5/mh0KiFJYiblSMhqW
	 dn1P03ya1g8TAKO603JdzD4r6kGTOeB6sTfVPHmQ1ufh/oeiYjaKscMsvJbRHKhvFD4Jy
	 KyiLUsMZNdNme+U6ZfAr7SKA1VdQ5OIOwl/jSa8vU7OUM0Jr4WM+FmdAHABar1Y8zO2Vn
	 Kc8+yyEyTxB9VrdkN1zYrS1l7ZiQT4BzIRWYDEmI2Oxv52UjBqo7+ekc/Sndf5G5jvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQudrtZz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE472606A31D;
	Wed,  9 Dec 2026 08:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQudrtZz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DCA21F0092B;
	Wed,  9 Dec 2026 08:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806092;
	bh=o+p0zbi/aQtMhIa4MESMhVVtV0xZm1v9iV6zBjkGNWE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EQudrtZzNtUE6TSL6cDPzB8JrAYzvu3e5KV9Pzh85cNCEl5MRg732JWQSQA8Eelwh
	 fRP1UuRyd4sxDVkdCJ22GqCSikChslIofwagPI4PtyJARORDqMTjPiiMQWLOjWnkEH
	 83X5AfpEEwFgWjWRzBS9Oof1vT8b8i0SZ6kFuBw0OZFnvDVSOJ1qSYkXsEAPeDsDIb
	 9RiRUK02zkYPo/1lwB1lkTkKYUU/7RZWRDN/TnvborUOjpl2gaf86OmxNpkJbOUiRz
	 FAFLIUMXBk13TzIKU+Iv/XFTqzdAAZQQxPvyNQNllMCmkES4OzHGTwJyXTTWzi0SRu
	 abi1v41tLR0qw==
Date: Wed, 9 Dec 2026 09:48:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wang Yang <yang.wang@deepcomputing.io>
Cc: linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, devicetree@vger.kernel.org, chrome-platform@lists.linux.dev, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH v2 05/13] dt-bindings: embedded-controller: Add SpacemiT
 K3 EC window
Message-ID: <20261209-worthy-immortal-dinosaur-a8aa15@quoll>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
 <20261204042112.2985112-6-yang.wang@deepcomputing.io>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204042112.2985112-6-yang.wang@deepcomputing.io>

On Fri, Dec 04, 2026 at 12:21:03PM +0800, Wang Yang wrote:
> Describe the K3 non-linear peripheral window before the controller
> binding references it. Reuse the existing keyboard and I2C tunnel

Do not reference some other in-flight patches, unless necessary. Why is
it necessary here?

> schemas. Keep the Google EC binding unchanged.
> 
> Prepared with OpenAI Codex assistance.

This should not be placed in commit msg. Why do you want to advertise
some company's product?

> 
> Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
> ---
>  .../spacemit,k3-cros-ec.yaml                  | 77 +++++++++++++++++++
>  1 file changed, 77 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml
> 
> diff --git a/Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml
> new file mode 100644
> index 000000000000..fa9343e3ebf7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/embedded-controller/spacemit,k3-cros-ec.yaml
> @@ -0,0 +1,77 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/embedded-controller/spacemit,k3-cros-ec.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: ChromeOS EC on the SpacemiT K3 peripheral window
> +
> +maintainers:
> +  - Wang Yang <yang.wang@deepcomputing.io>
> +
> +description: |
> +  The embedded controller implements ChromeOS EC host commands through the
> +  memory-mapped peripheral window of the SpacemiT K3 eSPI controller. The
> +  window uses a non-linear LPC register layout. Offset 0x00 provides host
> +  command writes and status reads; offset 0x01 provides host data/results.
> +  Protocol v2 arguments and parameters are at 0x10 and 0x18, protocol v3
> +  packets at 0x100, and the EC memory map at 0x200. This programming interface
> +  is distinct from an EC connected to an ordinary SPI controller. Child
> +  functions use the common ChromeOS EC host-command interface. Devices on
> +  an EC-controlled I2C bus are described below an I2C tunnel child.
> +
> +properties:
> +  compatible:
> +    const: spacemit,k3-cros-ec
> +
> +  reg:
> +    maxItems: 1
> +    description: EC peripheral memory window, at least 0x300 bytes.
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  wakeup-source: true
> +
> +  keyboard-controller:
> +    $ref: /schemas/input/google,cros-ec-keyb.yaml#
> +
> +patternProperties:
> +  "^i2c-tunnel[0-9]*$":

"^i2c-tunnel(-[0-9]+)$"


> +    type: object
> +    $ref: /schemas/i2c/google,cros-ec-i2c-tunnel.yaml#
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    bus {
> +        #address-cells = <1>;
> +        #size-cells = <1>;
> +
> +        ec@0 {
> +            compatible = "spacemit,k3-cros-ec";
> +            reg = <0x0 0x1000>;
> +            interrupt-parent = <&gpio>;
> +            interrupts = <1 11 IRQ_TYPE_EDGE_RISING>;
> +

Missing keyboard-controller.

Best regards,
Krzysztof


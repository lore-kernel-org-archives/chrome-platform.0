Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358204;
	b=omu8NomFnpHvzfFQMIaAg89vi7UDU64LBIUxtXHenNV36NqLWB+unVmzngPCMWz2KrSR
	 D61QPBx4uCiazDrAtyNnGzQY6J6f6iLln6PlMp0wV7bYgqQMp6S50bK+A+rs4ijAwaYFT
	 RIyoEcLrN5l6f3tW+4/rFcV+xsDQTmf4n8CVph6viyBgUde3X/6srbODOWtaqBzo5dv2r
	 oKeOcHmWfTd+piJapl8kM4eGg1FV73oa6n+JQBzLr/krZgmbFocB9lJxZNPgRgY1Q+ztK
	 7TACfF+ZboXcXD1nR2XulXlb+q31+6VzaueNiiuw4xAaAToc1P5+2/c3Oa6ULRQC3fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358204;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:Content-Type:Received:
	 X-Lms-Return-Path:To:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Transfer-Encoding:X-Mailer:Cc:From:Mime-Version;
	bh=RdN4gsDPczkyLyEBX4H+t97/jwoWA4reUQ//bxuzQzI=;
	b=JrgT413khsllH0Ca7VlFJqagYu/2UNaC3480usE8BdO2H/zxtyiuUw0FhkJak6mkUW5S
	 KlpcRrN4GehHVsbfPwL1CIEuEysnC48QJ+ZyFFeSVdKqjSgL4WIM5jnF9tdlvwWzrbuyO
	 T9k0EOHWiEJdbqmAWfrY1yetaagAyW3/pZYVfN+R3ZPryo+aBKGW3hgZRC3scV17PjIbH
	 9At1eM6RHJ8G173LkmIoHYU+p5oPqDH9nJgulPgRqetSR7ebe2a/VyiGxxqD3BNfE1IPE
	 Rj4Vqj3vRocIWiPdpMw70hFYQpuiAk5EIGON+aOvIFV0PH7xqAi0l8DMvXMuLvbBGbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=oBSHfCPt;
	arc=none smtp.remote-ip=209.127.231.39
Received: from va-2-39.ptr.blmpb.com (va-2-39.ptr.blmpb.com [209.127.231.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADDD606A32C
	for <chrome-platform@lists.linux.dev>; Fri,  4 Dec 2026 04:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DADDD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=oBSHfCPt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358199;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=RdN4gsDPczkyLyEBX4H+t97/jwoWA4reUQ//bxuzQzI=;
 b=oBSHfCPtXoUbNeP75pdPf1sMqnIK9swuE1hCsGb6LWacPqF897pvcwusB269xwwbqdePHF
 CB4IS9PGvsnaXoHVoPmZ+aioiLDufI1dYnm2CeQ2QM7lHYLh8qCEBU8f7O7xAKsX/IWFHW
 owfsPBzHt0S8zJohJZFBOn6a8RD8w1s2CbeUWhRVnOpy7sfI+vZdLHvdWlgVyDN2GY4VVT
 SskSZlfdw3bFTSfD/8fOXknfBt0pJGgSsTbX4hbe5kpPaSO2YubNdSqAE1wtYJdyr8+hAR
 YnB3gh+1O6mk5+tkSAatoGdARKYr4W91Umy4YicX+I1TwTvUBBzz2dV70HnqFA==
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:17 +0800
X-Lms-Return-Path: <lba+26b124036+755adb+lists.linux.dev+yang.wang@deepcomputing.io>
To: "Tzung-Bi Shih" <tzungbi@kernel.org>
Subject: Re: [PATCH 5/9] platform/chrome: Add SpacemiT K3 eSPI EC transport
Date: Fri,  4 Dec 2026 12:23:10 +0800
Message-Id: <20261204042310.2985518-1-yang.wang@deepcomputing.io>
In-Reply-To: <awlv4wDjNQ8nXYiH@google.com>
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>  <20261118085742.1817536-6-yang.wang@deepcomputing.io>  <awlv4wDjNQ8nXYiH@google.com>
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.43.0
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
From: "Wang Yang" <yang.wang@deepcomputing.io>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0

Hi Tzung-Bi,



Thank you for suggesting that LPC and K3 share their protocol helpers.

In v2 they share response polling, protocol v2/v3 transfers and

readmem. The EC core requests the IRQ for both transports. Existing

transports keep their low-level default, and K3 uses the rising edge

from the board DT.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang

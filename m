Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358102;
	b=byaJp4dArmPhTxN0g1t6PBDCJsDt2QwqrgXdB3mRMbh9ox6TtDjx/FmSw4mXT12cEMz8
	 dv3jA/+0HLGzRdYN5Ic3wJmz9B3mJ1tTxYkXzBTMX5L8Bh/VSUUBVE7YX1pr93ol+KshU
	 ODjSn6yZVqr0feOcdc7uAusDAjSUyZcOceCikuiHQK3zHoTc9ff456t5UTcMUfGu0L7Mi
	 Ak7TAP8wcmD6E65eTwCdi3LJ4/ujcLo8KRVIBdgBMDdfTR7gXhNzy2RunA8lqbfpzLqkG
	 5tT+qm4PIy8GxHV1XCPtjeRzppU5nAj328PTEjT4s0zH8leRHLTPNQSsBdzbveJqFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358102;
	h=DMARC-Filter:DKIM-Signature:Cc:X-Mailer:References:Content-Type:To:
	 From:Subject:Date:Content-Transfer-Encoding:Mime-Version:Received:
	 X-Original-From:Message-Id:X-Lms-Return-Path:In-Reply-To;
	bh=D1gQBL25dFSV+ASGA4UzZTXSCoOFWNj1U2zsQ4BDgSE=;
	b=TForvltfZXd8GUnuf4yBSAtPonap+DhiBFWe6WhnEhx/V9MWYi3mPjaEwwBrVBiyWXcL
	 /6WJ9wIMxwg0Fbt7a1WDMPY0bPsnoHt2m1Q0osOz9W4S1o1lYUfGIzlbiftRykLYCTxE3
	 Ig6RDyGsupqdVxiMK3H/c9F2E7W2TGa1BhMxo2LPLHMyD3hwQ4VZK2DjMHI/aKCtabLBA
	 OVd1/Lv9mV/tvavL9lNki0zdnuuZI6Ge9s93cEAbMR+Xp3MfMNWWeRJf2bGF+kG1muaFq
	 5DhUOivZM2QdKwLQB3I5yxPu4NFg5tJcWik8v4PaYkqTPiOsYrkh2pTHsHdOREUJWyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=r70VRAMQ;
	arc=none smtp.remote-ip=209.127.231.37
Received: from va-2-37.ptr.blmpb.com (va-2-37.ptr.blmpb.com [209.127.231.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA2F606A696
	for <chrome-platform@lists.linux.dev>; Fri,  4 Dec 2026 04:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA2F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=r70VRAMQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358096;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=D1gQBL25dFSV+ASGA4UzZTXSCoOFWNj1U2zsQ4BDgSE=;
 b=r70VRAMQue2zibLK9jKSG0nnON1MDuIen2S8oxWEjzJDsBejgMfwAn77edxHmSLjXNcsnp
 gqmsrsyvC/tpSNEe6f901yDk30mhYCmni+vqRYijlRix/LWct4SqjANRkaQQqkN54Z0VOr
 DnTa8xkDiEkZNnvCU53CG/SexHCQx/ZweGXTnTSOMnfMFuTcwGI3B5cDy4tR8w0ff460NL
 DlMLGpemrB0H+HbhL1qWi3f3dxZGxjNon91pMkUXmX/RmXWgO4ubRGFUh9X1SGdYQLkgvE
 kf5GEy0FTxgTd7adirFjL+MFPFzjuN8ejt9mFIdeGoFpy5WdoVlXHMNo+A0olA==
Cc: "Benson Leung" <bleung@chromium.org>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, <chrome-platform@lists.linux.dev>
X-Mailer: git-send-email 2.43.0
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
To: <linux-kernel@vger.kernel.org>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Subject: [PATCH v2 08/13] platform/chrome: Allow ChromeOS platform support on RISC-V
Date: Fri,  4 Dec 2026 12:21:06 +0800
Content-Transfer-Encoding: 7bit
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:33 +0800
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Message-Id: <20261204042112.2985112-9-yang.wang@deepcomputing.io>
X-Lms-Return-Path: <lba+26b123fce+50c6f0+lists.linux.dev+yang.wang@deepcomputing.io>
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>

Allow RISC-V boards to enable ChromeOS EC and its child drivers
without selecting COMPILE_TEST.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 drivers/platform/chrome/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/Kconfig b/drivers/platform/chrome/Kconfig
index 2c11eb4ec95d..2e4fec3820f5 100644
--- a/drivers/platform/chrome/Kconfig
+++ b/drivers/platform/chrome/Kconfig
@@ -5,7 +5,7 @@
 
 menuconfig CHROME_PLATFORMS
 	bool "Platform support for Chrome hardware"
-	depends on X86 || ARM || ARM64 || COMPILE_TEST
+	depends on X86 || ARM || ARM64 || RISCV || COMPILE_TEST
 	depends on !CPU_BIG_ENDIAN || COMPILE_TEST
 	help
 	  Say Y here to get to see options for platform support for
-- 
2.43.0

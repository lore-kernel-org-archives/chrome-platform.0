Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437245;
	b=AIwpQlYfUbK/RJnGmep9+aqLEx326jO7NHgvkn7PXUPX2UQAxdUR/etomJPvq5nSW1Ga
	 mJbTVKqhUYKwZVzD3+5k7CVR5AjpUGC8MtiddJkExqHTDkmm8pr88BX/MIt54cHWbamXs
	 GCVSWrGiNVZYQg+KNEbEBs4LKEuj3Ec6ofocnv9TKPrvS5VOwEfw2vx0bKyfNl/V3B5FC
	 rXCSVhe2/Owo/FLcz3yFoSIfg7+4XrBV4NVa243MWLRZpRBXW7dgiZ8byv9c4/NDLX1W9
	 sfXZYpd6twWvs1ogF7RBG8CGKbYnWscDING4mhZEGiGgO9v8fba/JcX3Xg+EZ5dYG9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437245;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=etg/sj0YgAWCXgbS3ToFIuMsAFD6ZqjVd7IjaurghKU=;
	b=zra5D1/UsIwkd/Y2yfRe9FsMQejC73FZyKxWLJ+VCGQfdNOEc6iLJudcBZb5hMvMsq7W
	 TprJiXQHIR957Qa2SlGl4JwMvPmDLWwNe97gAiCuPmvqxcv9V053jryatsqi4gxuMzmwa
	 i2McIS2UGYhYb5lOJDafp2XGMucfBhQzuH7Zt9icUVUtj7pD0u6+0tvJ925ghMctcXCsH
	 pjWWWb5swFySyf/ZBleGBKkjafhew8ndZR10+lhnOPlHrMldmvZlP7OSZfpK4dMIS3Hjm
	 DIFzgWPH60CkBmLK5MpPB9JWc57Fk6WXPcUzDKUgxypIgPTsUEz5vP0wjaVF58aAREQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pzseL8Aj;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACB0606A31F
	for <chrome-platform@lists.linux.dev>; Mon, 28 Dec 2026 05:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pzseL8Aj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798437235; bh=etg/sj0YgAWCXgbS3ToFIuMsAFD6ZqjVd7IjaurghKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pzseL8AjPr4DV/5+P7TqTcP5uNj9lEIHJNJbm6Ttoe5P40kJ/qncwkAf60ePIZATn
	 J0DQn8dfQ+svirpTbLG8U9Hu3G0WH0fTiDV07NgJz65ZOcz8Wi924sC2vy5G9s+IVf
	 Nh3a1d9TWm/Ek12udm4jPB6zkcAfAFgZ7e9AYdiM=
Received: from [127.0.1.1] ([157.119.172.167])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id D751D873; Mon, 28 Dec 2026 13:53:53 +0800
X-QQ-mid: xmsmtpt1798437233tlmsd09i2
Message-ID: <tencent_960703EBE3299939F27521A6AFD036E5EC05@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+KR6GquPbW3i9zpLa5Ph6cZqCNC+sM6Yft3ihn+owpy5J5A8r6V
	 ibfm+szCbIIvKRnypsX6wgDPRr2c5UubFXXd70TqpZ11mZ6OCaMkaFhJBP4iL6pAscznvZxHbWar
	 M9FA/8qdExdvtuJwiii7xcH3pCaefrgvmpAHxogeYFq6yUfw2gu2AxR7PhKLg7JeA/hjMBjvK+n/
	 4dnpJuVbTEDvagobwQ56DNEBR4Xzz8hNV/I/pYRAzBKumRUoghGMm0E9GdIJecfLToS5WKrmcFdB
	 Waqb7tKQk8ypDtlGcyTaYE74f+DewvUlNOzc61ixaW0qv0txBjgS0DTJU7PAo9tzE2iy5T0k4e3h
	 OaGxeXYBM6x/IZx1XKWA3Zp+oH/Guvhm1nTF8VeGYxkATyVG2BHfJ0vcgFBr7vHzZE4880NA8bbZ
	 lK97C6f9yY7A86deA7ZhDVwarCFYHbJzcLXBp67QmGN56yKXBeTzbLzgDFCgpyIG/cm8+TyMuJoB
	 1Qj1un8I7pftQlQM1SQBngMT6BrygtjapisD3mUDlaWBUfN+ieCBrmrm3NUBZUyYwZUNSENolTEU
	 FVi2X4Zh0ucaomXfEkZZF7uJXI8UM7V36ijH3WhBzx9cpaG3qGee1FoVcvVMG89TjdUPTfIz+1NK
	 8JkE8xS6L/0OwALh12AaC1WFAyaxrAvSS18NvaXcGqLaoCeXn6ZK2x6KdEVMVhg/FCAWTTg+o77z
	 obf8Uj6Q7pAdQ6pYp5iLKevE3B7ZDkRWR7P5Dvmqj8ATQBRFgF6e8pEN5yuErxiIBi5x0qSrA+Ao
	 Wk28EQAqtaN/eFDctWti119C0kOXSSvV3ip8fOkbv5QszDnh4YxktcwoyUy669ch3hUSXYhIIzRk
	 BUMzHMAVL9Zp6Ungfd9XtJ6KbY4V2AKoMmQ2V4WeTWKGxqJor5AbJXoltml/iOJUsm1KEi+Br9gS
	 4vSVMKb/sofQUsjk6RRshiMuGH3LCA/XQ1DCuGTjIQ2D36UGCIKzUNrGooIPYpr+ImfzoAVBH//E
	 DcX6lPPJVM6rrPsdD3ycP5Dv+knxwMXLapW/nAdv4RgmIzvykEHIGo2KdZfgPtu0ndD1MJLFENEH
	 H++Mzh
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Xianzhao Yang <xzyangplus@qq.com>
To: Hans Verkuil <hverkuil@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>,
 linux-media@vger.kernel.org, chrome-platform@lists.linux.dev
Subject: Re: [PATCH] media: platform: cros-ec: Add Kench to the match table
Date: Mon, 28 Dec 2026 13:53:52 +0800
X-OQ-MSGID: <179843723291.183490.9076367225088531114@qq.com>
In-Reply-To: <tencent_368F1916E8D311B3DDEB4FCC6F2157CADC06@qq.com>
References: <tencent_368F1916E8D311B3DDEB4FCC6F2157CADC06@qq.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi all,

A quick follow-up on this patch: I should have mentioned the earlier
attempt by Pedro Nariyoshi when sending it:

https://lore.kernel.org/all/20250628181530.873795-1-pedro.nariyoshi@gmail.com/

That series also added an entry for "Kench" (along with several other
Fizz variants), but it was not merged and I could not find a v2 after
the review comments suggesting matching DMI_PRODUCT_FAMILY instead of
growing the per-product table.

This patch is just for the HP Chromebox G2 (Kench) from Bugzilla
#222463 and follows the current mainline style of per-product-name
entries, as used by the recent Kulnex/Moxoe and Dirkson additions.

If you would prefer that we rework this to match DMI_PRODUCT_FAMILY
and cover the Fizz variants together, I can do that instead.

Thanks,
Xianzhao Yang


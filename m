Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191811;
	b=nY5x9vPaB0YNFmDuHqavVydzSOw9yTeGol7iw92xqRw9ZokRHy6Hl6N+JiVCNdAcy1Hm
	 djsXwXtVqOuE63CpWvIBJAIibe9OFrv0Jg4c3tczMWTirqLYsPvgc5akcSF63CzanV2xz
	 u9E6kBzG24/14hwCucZztVVA2FUM+Qk8h1xu1EHT0dTRf8bvZ0WkPCJtgKPBsxuObmWCR
	 BsQO/DYIPsrWISYYgHIS9G/HIkL+ydblrwR6qpH8K7t25I3TLJchA9r3OfAnXFUSMxyso
	 7TtN1/I2ONqAwNM6AvI3I0m6Ju4q6rOYzHambFxJrrCg+ufazMMdkSUeFIQTPi5yKkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191811;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:
	 Content-Transfer-Encoding:In-Reply-To:References:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=G8fu8mxhRvK5dqmavKkCQpJBIgIZ9LB0wIWu68vQo1o=;
	b=FhF+G1vtSYMMoP5bvUtX5bVJzIt2KKv19OPt13n13Zsa091MEyvFc2yzH1IKCD2IpiNk
	 r5KAsPQTVYlxta+LjbYu7AsY2I3MldPJ1l26ZWOORog06T7kjIscfQ6rXfJlEx5PBiEmP
	 QxAhxZBagj/hbCXLWhyOCC05mh7iMBR7tQPi5PLg0DZv27t9EgHqv/xPTPkyptrCyUeZF
	 jwSlGmfEwZff7zT92ceBG/b2Fvc77l48dOAsmtdQdtBNZUykZo538uIzM/obRcMl36xMZ
	 yX2OIo/CNLHawbeooiavjfCp+lAiYNQ9Peza1tRb19GNjPR4t5EkF39+d3mLbrtqZCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=tkMbfz8B;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A7B606A31A;
	Wed,  2 Dec 2026 06:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=tkMbfz8B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796191763;
	bh=G8fu8mxhRvK5dqmavKkCQpJBIgIZ9LB0wIWu68vQo1o=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=tkMbfz8BMK1LQbs3BadscXwKYQv3qs00VAZJj2mfn/hxi+NmZK0jiygQqWL0t352Q
	 pZwnPKG9PsW+Zbsj86x0JISuU1vLaq510Dw2yxSluvQBfAWiyuUpXpI2M/MzoWyUEm
	 ISllpZ57GyJgm9xwkJaI+Nl8KlkOz5j/bQafsQqk=
X-QQ-mid: esmtpsz19t1796191758t654d0b10
X-QQ-Originating-IP: 0k92JWbGxnnYt8HbGsIfeMv16pS1FnPrAD/eKPZOKg4=
Received: from = ( [183.48.246.22])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 14:09:15 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6977545265845611448
EX-QQ-RecipientCnt: 19
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=31b18ae6a04501e4db0df57873ed3e2cc21fbd0205a36a0a6408b977840c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Wed, 02 Dec 2026 06:09:14 +0000
Message-Id: <DNA0U4DLEMRX.26XHY3E3Z0Q3I@linux.spacemit.com>
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>,
 "Troy Mitchell" <troy.mitchell@linux.spacemit.com>, "Tzung-Bi Shih"
 <tzungbi@kernel.org>, "Guenter Roeck" <groeck@chromium.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>, "Sandie Cao"
 <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>,
 <chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 9/9] riscv: defconfig: Enable the FML13V05 EC keyboard
 modules
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Wang Yang" <yang.wang@deepcomputing.io>
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261118085742.1817536-10-yang.wang@deepcomputing.io>
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>
	<20261118085742.1817536-10-yang.wang@deepcomputing.io>
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MShfLn39PbN28YYtqQKdnUCI4Xx19jxqdMfGwE7EjZyWrE4J/lNrZGU9
	+/hqd9DYGNV05cgSDU2YhOTufbpcD/f1jzzu0TWaFuNzC36Hyt1WgjM+HIpRcBoVhJutc4a
	RW64mpPNgp8xcvqFxdhHqdZQxT5u0w85yM4+nCTk1XEuUjhvYYZGqc1tGBJyLL+JtoWMPzl
	H2LDAYXfSZgvfUCbyjNWdAhU95blL0swzky4/W0D9/T+XOyJsuGAxIlXoCXq1foATPN2GeJ
	F6300w1CaoH/9ba+pCf2V6dd3Q5U435saKIGUeGlJB9P7VqrxPm7qsxpFFDZh/lW5mFjHBo
	kMBWKfznA2zKiV79aGoRWbrvKDMWvUdPX1TUQC7+eO+jbxrFZ3FAEu3YRXnVc/mqBTMosMd
	UroGLjv14ADiUq8uwsAA9a2bKvsUhMC9N8qQmQnkwzL+bxZUnATlvV8/R7uMLYQdUfs/0Fb
	cIprqVx+WmM1twuVIA0y50ztZDfkX8uvANoSWDVsABttZfR+miZgPE52e/Va7C5GPp7X9tt
	2XcSjdcv4zebvPS71wkysulcfYPAgbm3fAgocN7pU7OeBSiQcUSZ88HLM6rDK++MknBtO5R
	wM/RYCYiHYGAdIOb8LB6nO18Ek7o1jGv0JHke2bN9jqlplwOSwU8pXGdAHh5WH1VTmoBC8b
	knxgKfOvyP9+hjQ51rMsZNC8kDO7J9G0SARSzS3oQl/JvC5XLiMv8g0whfyOn4sFJee00lA
	3oplSxuTuji6UlW3KqPr7X4uz2/rEtsxiPESSVfniQ8UjkHAT+BsRt41e4jztEQlNsGQ0Dh
	BsOaISgb19541dn9jV8aY774TqkAfMAalaHWQPAqjwbPXnBgIhtdAc4rTycL9hEwJ/owUCi
	uZCPshOjnIMUCQvriMWGIS1JBCQkYJjSzRz1uGp+xbZe6U/hyBkSe8YSasv0NPytZupUCMq
	M3R76+ZthV8tOKFX2VUSUi0vaAt7BtOeD4OoSBlDh3yagidJyHizorOqldTJ2+1P4nViZGp
	19dqXP36rw9sAmF2Y2ZTVYn/AYgrKMdET4aP8fsXAu8K5GXjrYIKIU7qEgsYA=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

--31b18ae6a04501e4db0df57873ed3e2cc21fbd0205a36a0a6408b977840c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Wed, 18 Nov 2026 16:57:42 +0800, Wang Yang wrote:
> @@ -145,7 +145,9 @@ CONFIG_MICREL_PHY=3Dy
>  CONFIG_MICROSEMI_PHY=3Dy
>  CONFIG_MOTORCOMM_PHY=3Dy
>  CONFIG_INPUT_MOUSEDEV=3Dy
> +CONFIG_SPACEMIT_ESPI_BUS=3Dy
>  CONFIG_INPUT_EVDEV=3Dy

Did you use savedefconfig?

--=20
Troy Mitchell

--31b18ae6a04501e4db0df57873ed3e2cc21fbd0205a36a0a6408b977840c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaw+2CiEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC+7zwD+L1usKt+P18wN
WoDPlXJLDFbXpRnHQKWFao4gjV1AK0YBAJPwRBzx4J3ww0f/Vn3Y7Aul87SxoXjo
sGBDbq1+JocF
=yVtN
-----END PGP SIGNATURE-----

--31b18ae6a04501e4db0df57873ed3e2cc21fbd0205a36a0a6408b977840c--

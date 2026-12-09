Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821708;
	b=fvw9bsPFFPLCW3B41ib3AGsIj9VsgdCltTLe8E7Ot89W797nA/2a81rFC5oAFltoH9RD
	 FoP1c25nfeliwA1d0E7GLrpuGhUGG68nilY/2FH2AbF1glooXDPFQ8bHHymJAV23vwgsr
	 qW7Ae/JGVwncb4BEZ+0mBK7cl2mVs+zRvtmz9M4+Sm0KLmy+8D9zgGxDigUWDnNAO6dBh
	 VKJ2E16hbUuweVZjrupK3dBgQjIJlPnUkOMg9UUQdnMB+I2bW71U9iBFlSRjdG2pwjs2n
	 1XX28Th3Ylaj3JAgnleGlr67lgVNSAqVEnq5raVadnY1eO6RBIrfle3EQqsIiQwGzpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821708;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SSzltfc2YBptiQP2jeSIYWqkAU2V19D+sQ7FMmABJgM=;
	b=vYkX9UegXsubEvP4QGreIRrdpW+yO/6ySYgOPHCHQZNwrU7Q0l0YonjxDDbwCtsoEKXs
	 KUzFWOKF975uakpgTMzqQzk4pLa50WbKwDD6Thx1hIpKifyeqfC2SmDQoFbmbuILrl5u3
	 ru2OteppXJklnRyDG/5b4qqKNKPiW+k/+0KA6pybEgoMW1WHkmsqXqu+XRj5OXG8CyLPM
	 BkLmCdcyrIhS7IBvtG+vfsSMzPRUgyg4dJBPKZPkTmHKOYOsLVszjYJxL1NUoynRfAa67
	 3fI+LSws2yYDjIB9NECMG7QyNMldBfC92OU5uB9gKR3bI9PZbLP3f7QLvxMp6xr9keQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O//EgAJp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69322606A32D;
	Wed,  9 Dec 2026 13:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O//EgAJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C68A1F0092B;
	Wed,  9 Dec 2026 13:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821708;
	bh=SSzltfc2YBptiQP2jeSIYWqkAU2V19D+sQ7FMmABJgM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O//EgAJpWb0ZsDHxuBO0T3iKmO/DZ4qbGl0wFcB6Cise+VmMEZKe3d++w+Des3Mg3
	 ljkmOF7Z+6zMjFItzwe9XqbnOfgBrK+2ex9t1krmRSpcGC/Et8oSVU/zpxavRJeHHK
	 Nm2u+YSjdfUNuAE1WSovAVUSGmBgn0mFZ2V2tHmTi8SbXWMHCNjIH3HrOOs+Bhvb+M
	 t2t3EhoqBQ6QIozEH2oAVd0HQU/6xxp7RqkwMYRWINCRSw4zC+Iue49CBDUK7WGho9
	 5sNJVhIq6mvbHpCpWNTDdTNhGLqweMz5L/hxQ8ac5bfrixRRyUkFn7f6MVWO791n4k
	 2li/pGj/KZlaQ==
Date: Wed, 9 Dec 2026 21:08:25 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Wang Yang <yang.wang@deepcomputing.io>
Cc: linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev
Subject: Re: [PATCH v2 03/13] platform/chrome: Allow transport-specific LPC
 response timeouts
Message-ID: <axlSyeNccn2V3R6j@tzungbi-laptop>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
 <20261204042112.2985112-4-yang.wang@deepcomputing.io>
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
In-Reply-To: <20261204042112.2985112-4-yang.wang@deepcomputing.io>

On Fri, Dec 04, 2026 at 12:21:01PM +0800, Wang Yang wrote:
> Preserve the LPC default of one second and -EIO. Let a transport
> supply a deadline and timeout error without copying the polling loop.

LGTM.  Will apply once [PATCH v2 02/13] is respun.

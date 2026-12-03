Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301181;
	b=xHMkGkhoTH0ALZ/Obawt5OkAuamVva59ZGkCKNoGL7mMv9Pi6ZGYDtAXDQaniKDm+T12
	 T2T79yJu5c7hKxEAbZ3d+gt9vRhnxCixobLX4T5MsQAsUe3epz3Fu2Pey1I2q+UI1i4Qt
	 3/mPFhnjX2kGO2E5deU2b5QyDUqzNud1bHqIe0mvZNR29B1jI7L7rDWhoNgpqYTORg6yB
	 R5M6mEuiDcYtAn0fTfZGa5ZlfMI/5ouSjHyhsNhVeFeI2dShDCJqnoQyUVHJK9vKhgYp7
	 lox9hm5J8tPYpN7hynbapgy+z92SqzukG4oo4FMQHk0zIhj6ggyQbiYfUZlJTNExvYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301181;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=kI/wRQVT/fzoNb0wYRW/+wXO09VmrWKf5ftkdBLXP90=;
	b=uiIpu4jpwijkJdHH/kBgAh5McTDEefwQV68oBAuqJGMC8K4AhIusdnRkuUO++CP2FtdY
	 tITYOkmk23w3Whkpb9xM5UaUTHcLYOfPutqZRib6ayUQ1OGv/KptQGGJGZd1FeMYATofA
	 vflnP/WA+2Owo9wKkqRJINcZ96H4qTl9F+rZAVJCS89aTWlO4FO8nFqVA3fEeUVHWUWnT
	 lea7Mt912nYhfePV1XdBbEdNamkMK2pBnmp47bMTZ4xDVSiy5N+2Ukyt2HhiufE8SXl1Y
	 C0ogV0YZ0DBypw2e3WbhRWEODGez2xyjcIbVNUsRzfj3OfRKT2MQVylAWTVvUol+UMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iVNbXZ3l;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528C7606A32D
	for <chrome-platform@lists.linux.dev>; Thu,  3 Dec 2026 12:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iVNbXZ3l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796301182; x=1827837182;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=kI/wRQVT/fzoNb0wYRW/+wXO09VmrWKf5ftkdBLXP90=;
  b=iVNbXZ3l6hgmG5xGsD8g1D2UIxGANzfT+RRz4H7GwMwuYmnRbULE/jlc
   O36hIgz6wLGFgEAllSLXij5ZPkNQO9C9NJM5RlRYfdK31GKvM4ZCzaLIV
   RXyr/z63QrA72gD/iFOMMdP0lbkdq2XL5EherAQTVdeVkNh9hgWoi/c8i
   bgXXnY0iW6nuY1IGL60oEB8qLZsi/RtgYh8DkdfHsAEydqKFrebJviOBd
   oSXd9KbXciamE9obDxScr3bemo3kY+WOViww4YTy2bOA+g28G1+ViPgDK
   7iOiCtLQb63cFQ6IrPyD6BH6KS0fI56UR26VaoSP+VAJ1JHZ0V5KbAtbL
   Q==;
X-CSE-ConnectionGUID: lsrOicDyTOK71CEHNslPQg==
X-CSE-MsgGUID: rKVaYRldTOeWYNmblfINvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5267605"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5267605"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:09:48 -0800
X-CSE-ConnectionGUID: kmtw26CyTluoLoXGs+Fa5A==
X-CSE-MsgGUID: uIWZIpFjT1ydM7xWRU1BnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13728167"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:09:45 -0800
Date: Thu, 3 Dec 2026 14:09:43 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>, patches@opensource.cirrus.com,
	linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
Message-ID: <axFcB-FEomsVgqOe@ashevche-desk.local>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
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
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 10:45:45PM -0800, Dmitry Torokhov wrote:
> Several GPIO platform drivers attach a parent MFD or underlying protocol
> device's firmware node to their own platform device using
> device_set_node() without taking a reference. On platform device
> teardown, platform_device_release() drops a firmware node reference and
> removes any attached software node, underflowing the parent or protocol
> device's reference count and prematurely tearing down an attached
> software node.
> 
> Assigning gpio_chip.fwnode avoids mutating a registered platform device
> during probe. Calling device_set_node() with fwnode_handle_get() leaks a
> reference on re-probe (unbind/rebind, module reload, or deferred or
> failed probe). Using platform_device_set_fwnode() (introduced in commit
> 8877c06885ce) triggers a WARN_ON() when a secondary or software firmware
> node is already attached (such as an ACPI MFD parent with a secondary
> software node, or any re-probe on a software-node parent) and does not
> exist in older stable kernels. Taking a reference on a shared primary
> node alone also does not prevent device_remove_software_node() during
> platform_device_release() from detaching and putting a shared secondary
> software node on kernels lacking a shared-primary driver core fix.

> Commit 6dbe6c07f94f replaced gpio_chip.of_node one week before
> gpio_chip.fwnode was added in commit 990f6756bb64, making
> gpio_chip.fwnode the direct mechanism for passing a firmware node to
> gpiolib. Leaving the platform device's of_node unset also keeps its
> uevent MODALIAS as platform:<name> and avoids pinctrl_bind_pins()
> conflicts on rebind.

I'm not sure how it's possible. If you look at the Git history you can
see that 990f6756bb64 was the first one followed by 6dbe6c07f94f.

> Update arizona, tps6586x, tps65910, twl6040, and wm831x GPIO drivers to
> pass the firmware node directly via gpio_chip.fwnode while keeping the
> platform device as gpio_chip.parent, since MFD core already propagates
> any parent ACPI companion to those direct children. Because cros-ec
> sits behind an intermediate cros-ec-dev device that does not propagate
> an ACPI companion, set gpio_chip.fwnode explicitly in cros-ec and keep
> attaching the protocol device's firmware node with a devres-managed
> reference cleared on unbind to preserve acpi_gpiochip_add() behavior.

As for the series, 5 out of 6 are the culprit of my single commit (sorry
for the troubles), would it make sense to combine? Otherwise it's easy
to have one in some (custom) kernel and not others.

Nevertheless, I am okay with this approach for backporting, but I think
the problem should be solved in MFD core or platform driver core.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko



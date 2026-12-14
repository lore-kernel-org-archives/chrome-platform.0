Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236849;
	b=TWGanMz+2/fDhMuMLqS/cnIz1srus1pzuwsgZV2NVbejyR9UsfoGME7+Rm5TWHi9J1hz
	 Gjyv2XPciSIA7QMvEv9sCxjUsOA372S8ui+Nkg3HEIWopYE26PhIVto1L3BCDjxTlYngD
	 kbEkn2nT3/Dn5p3gOhmlkZoDO8TLgMYv25/hJa9VE+WATK80a4buo26h/eGERAlcD/laZ
	 uznOtJm4OlJF4PpiPZg0tVdLA7dhNfv5nQVWNXcg8DJd8QktD9n7y6kUPM1Oqhw5OIn6f
	 9HH7c/Z1OXDDu0Z39Hyg4zeMz/x+rPUAXJqw8UuiIZfsTA1acEbJQL/uQCecVHuDjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8VeB0HyypGSRB9dv1kj5Z3SJdOJJqrZFCcK4owlS/OA=;
	b=MM4olt+U24GtDVM0AJAAFi9RUVG6OfKgjP09gaGWKSz6udVLJBK2FzU8gBePxud+YfMV
	 wHg8AbEnHWSQmJtz+ww4U3qLMu01z72D0EJfahAhqlH7JpuAYVnwazvez0UOW9ETeh+ps
	 WEQrMvEqEHZ6mqsLEJwFCJsB0eTzPgbjlyrpXooXgIkcLhT3/sBU9ws5C/k/dgIU2O1Lp
	 onHzTA6OXWqkFxiRH3Dla18fnHUyHODFBHoRftyzgoVE5KFiYute2PfA0OnfMrwR2yYuu
	 aw7/poVTMfYH6uEMxOk5oy023rOrLzxL4MSjIEcnYABUUP4/h9u/b95AJ/lqhZB1uZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BFivZjRr;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE956606A327
	for <chrome-platform@lists.linux.dev>; Mon, 14 Dec 2026 08:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE956606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BFivZjRr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797236848; x=1828772848;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8VeB0HyypGSRB9dv1kj5Z3SJdOJJqrZFCcK4owlS/OA=;
  b=BFivZjRriU24zW/feSx+b/aMnta14iHGTvtcJvvSelenWVW+zPyv2BP9
   zX8dCjFP/wOrezAabCaabxGuxAFvZ5SEoWaDKNba3q/IjQlRC12AQmhfQ
   0q5+8gS8n9U31hHWLGTQwCRrdAB9iRTjV/0+abH/j2NURDwUBGWprG9w2
   dbLukSoVfgJw2AKZNtB3U7e4pEM2zP7WECaP3J2GgXnIid5OOtBAjUIgZ
   10MRvNC6j1bqe6ubSizZswGyeLPkTmO47lKvnDBtjLPLBEJ0ZGrw+rEvF
   iCzpiZxLKm8JJGGtognYfF2I+JP6xvdpGSJ2S5h1pRHjZtjCNFkC79nKj
   Q==;
X-CSE-ConnectionGUID: IylEzN4yQbWi6JRzF+vcQg==
X-CSE-MsgGUID: nuR6pBXbTIa4xZTpf6pHUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6250695"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6250695"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:27:17 -0800
X-CSE-ConnectionGUID: d4OLxgeJQsKxi2Iau4fkQA==
X-CSE-MsgGUID: Asfckv2jS3myuCgYQC1uEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16590310"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa002.jf.intel.com with ESMTP; 14 Dec 2026 00:27:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id C688A99; Mon, 14 Dec 2026 09:27:13 +0100 (CET)
Date: Mon, 14 Dec 2026 09:27:13 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Matt Davis <mattedavis@google.com>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	=?utf-8?Q?=C5=81ukasz?= Bartosik <ukaszb@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Defer cros_ec_ucsi probe until EC is
 registered
Message-ID: <ax-oYc8C69tR5Igp@black.igk.intel.com>
References: <20261203224544.3225503-1-mattedavis@google.com>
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
In-Reply-To: <20261203224544.3225503-1-mattedavis@google.com>

On Thu, Dec 03, 2026 at 02:45:44PM -0800, Matt Davis wrote:
> When bound via OF or ACPI, cros_ec_ucsi can probe before the parent EC
> driver sets drvdata or finishes cros_ec_register(). Defer probe until
> the parent EC device is registered instead of failing with -ENODEV.
> 
> Fixes: 40b17a345d3f ("usb: typec: cros_ec_ucsi: Load driver from OF and ACPI definitions")
> Signed-off-by: Matt Davis <mattedavis@google.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/ucsi/cros_ec_ucsi.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/cros_ec_ucsi.c b/drivers/usb/typec/ucsi/cros_ec_ucsi.c
> index 1a052524ed83..1e7bd832ad39 100644
> --- a/drivers/usb/typec/ucsi/cros_ec_ucsi.c
> +++ b/drivers/usb/typec/ucsi/cros_ec_ucsi.c
> @@ -277,8 +277,8 @@ static int cros_ucsi_probe(struct platform_device *pdev)
>  	else
>  		udata->ec = ((struct cros_ec_dev *)dev_get_drvdata(dev->parent))->ec_dev;
>  
> -	if (!udata->ec)
> -		return dev_err_probe(dev, -ENODEV, "couldn't find parent EC device\n");
> +	if (!udata->ec || !cros_ec_device_registered(udata->ec))
> +		return dev_err_probe(dev, -EPROBE_DEFER, "couldn't find parent EC device\n");
>  
>  	platform_set_drvdata(pdev, udata);
>  
> -- 
> 2.56.1.915.g69d5ec7298-goog

-- 
heikki

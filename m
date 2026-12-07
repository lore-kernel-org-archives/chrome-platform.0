Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643219;
	b=XWJsgE8vuazNTsYP0luTUdrdHtS0OkYaNlrhRIYVKY67qNZWQD5/lHjJYc83ZyLHiAtR
	 uqAcw0UIgoOdbtjXzQqQZFWWaeMB0D93GvnSv8ZAd9lwaxuwMJHErUQNv8OtS+l+vycsh
	 UoXYVoDj2XXjbDQ5cqT7SbxhgLOIRffZxUE7qJn+phKq1zKpy7k1z+ngpDnI0spr54AfM
	 A9ViVAi9AcmfZa1xAgxAJoEpDEsL5p/YTtJt7Y8xUt6x+0M6jS0hH0CF027+Y7y6tO4aP
	 4HNAjjGmu4P/SvXuohrxqFnkHHzBYgzXRGLp2YxPnzjBpX1QiJX2aCyGRtEtcCO/Vyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643219;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4lxDfbbeoFUOxtFu6eZqmWx9SClzTSLlTnO4qizeWlM=;
	b=RhoxCLmODuOwWvNcHACMVtSVxxSOE4OaCL4uZLrb2YPxH2JPZLdIeWd47GS/5HS+IQnN
	 5IukMp0Q6DxghwlmzcJz1jxmBKIo+ymm/vHFUf9RssfXU2/egOPo1FDqtQzei5OM+MK5c
	 JpchSW+7cuJnyYt3fcA8ev/CrZT2YzxOJ6TrczNAjC7ntVTEB1K5HMzqmj0X+kCyk9I0J
	 jav6WvF2DoJTm6AOAkCwXb6cAld0spt3qPKDi/x985M+ZrjhvI2XqtPX+8tjBBa5LoaGf
	 ZufUxKP43mgoiEIfM90+c5qahJ7eAF0UWpCuYunhxpGrl2dJqhOCJ9iKe7x/UdLkQ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bhldtgu7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2759A606A31D;
	Mon,  7 Dec 2026 11:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bhldtgu7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C91A41F0093B;
	Mon,  7 Dec 2026 11:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643218;
	bh=4lxDfbbeoFUOxtFu6eZqmWx9SClzTSLlTnO4qizeWlM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bhldtgu7yU73GLPn6MdLOIWvSALFRJaGOfHb4V8o8f4dbJx7Gi2WyQDMAN7+5Xaym
	 T2nmP5br1AaYX+FSnYfF7wBqLp4Ej9z9nVhkrApq5ZGpKB4NVUYhekTIktAVaA+dk3
	 XLEbwT1WDqJ2jxGuJo+KH7ZD6xxVZOiJkESnLUBK7XfdsfQmYXw1x/1cM2lie/JUw1
	 Jo3x92HCxgHp71s/hAPf7nQXJxzS11GUR9IdU4VRzct7n9+1rSpfGu6ip98AYYyAzj
	 SNYMg0UEntYGWVvf2JuqzWL5a65g0uht3/S3KJpHhFdwEuU1tUpVKupP4FKqTewpjD
	 drCQLoDkUeCSA==
Date: Mon, 7 Dec 2026 19:33:35 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/chrome: cros_ec_chardev: Set .owner =
 THIS_MODULE in chardev_fops
Message-ID: <axaZjzvfXAJel7px@tzungbi-laptop>
References: <20261206172028.3905272-1-irogers@google.com>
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
In-Reply-To: <20261206172028.3905272-1-irogers@google.com>

On Sun, Dec 06, 2026 at 09:20:28AM -0800, Ian Rogers wrote:
> cros_ec_chardev_probe() registers a miscdevice using chardev_fops. When
> userspace opens the device, misc_open() calls fops_get(iter->fops),
> which executes try_module_get(fops->owner) to pin the owning module for
> the lifetime of the open file descriptor.
> 
> Because chardev_fops omits .owner, try_module_get(NULL) silently
> succeeds without taking a module reference. Although
> cros_ec_chardev_remove() deregisters the miscdevice and uses kref plus
> ec_dev_sem to drain open file descriptors across device unbind, nothing
> prevents rmmod cros_ec_chardev (CONFIG_CROS_EC_CHARDEV=m) from unloading
> the module while descriptors are still open, causing subsequent read(),
> poll(), ioctl(), or release() calls to execute freed module text.
> 
> [...]

Applied to

    https://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git for-next

[1/1] platform/chrome: cros_ec_chardev: Set .owner = THIS_MODULE in chardev_fops
      commit: ec9854f07b157ff1108748c526fb7861538e50af

Thanks!

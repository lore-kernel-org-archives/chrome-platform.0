Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675095;
	b=3FsYi7Ij0KMDtTWFj6/ajfY5UdaHXi83ATho6GWS+DC8/mlYAZEF+9hVwRiPka9H3rYG
	 c+/Wqw1J2wfwDK42tomgvUrgDslfk+IdU7s+k/V/u7pZHNN6k5CmYgTZMv8P6itPpm6Vj
	 iFIhSn8O37HS3RGpxFFZl+d6RSKf+xJRheQXs0HjzabaKBtj8SjWwJDwLu6QNRuIC/3G0
	 Ntiab8+dXi1Kt2Yu4HWM3E9UptTnFCWOGSBn1YW43yuCQMoUDPY0UPxCNDScMIatAhxX5
	 +LRKDsRRl0xQAVICeHbbTgqLPsIzIg1UgzAKiKPvR9Zi1lc7lymn6BvtxegilIgQYCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=G163AoQHGfs/gQ1x4cG/X782+TLqNOvZcho2REtU08o=;
	b=wUfh0oH33qwEKdR6a32pAecJ1FPvbG+DKs5STdjthpQWMlXiS4P7+UQ7lf68MYfeUqns
	 UXrheq62TCkw0BCiTdURPu62xLHHYSgLl1fhIBAyUrjKvqkYp1ic+bCZ3E6FZhhaF9LxU
	 aIF5d6aI8SrcRH5QcbCbzlkDv17kiq75gUlbdvZ34pOY3UiqQSqMsw6NR5WVwYTi4am+m
	 bhZn5SSxoVdSElgyxzDk+JXSxwalSwRF/oXykhoBFoY/Jrl29xYwoVzQ+aFJ2gWV9F6wa
	 lE8GA+2JhxoKG1wPkoGNSOAx4pmJ5MkAdq2DQzu4ED1hUCGQjSHE1qe3tbLGazRfbPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hPZAmXAJ;
	arc=none smtp.remote-ip=209.85.167.70
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com [209.85.167.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1CA606A334
	for <chrome-platform@lists.linux.dev>; Mon,  7 Dec 2026 20:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1CA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hPZAmXAJ
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c3988ff3afso838867e87.3
        for <chrome-platform@lists.linux.dev>; Mon, 07 Dec 2026 12:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675093; x=1797279893; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G163AoQHGfs/gQ1x4cG/X782+TLqNOvZcho2REtU08o=;
        b=hPZAmXAJmyJQCsy4yt5yMPI4n4gx8Tv59OYJ3mNII0jE47t1SY49aNFH2irFt5cYd3
         b9sRegLwE0bbWBSs60HVHmzeqDdKqRHamcG3EgIvmD54BmRsWE5bHKRSNsGiUeSmH9V1
         Zese4g88cH7kLemuvRtN8P3OownyjlACn6FqJO0HrPvrkSC7QAP7AUKJ8lbsrtcEU2/n
         zwkJ0biaic61+eciwz/Ue/kgLTFRPDCkGd9fQwnryukJbH+hLzkLaVapP6tWUuIaoVYH
         ZWYYjxMGSPpg2WlyOPKnWmF6ijrVj/Xtt5lfmPqGrvQZ8Ww9Q40ygjsMdCbsjY0GL2nz
         a1kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675093; x=1797279893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G163AoQHGfs/gQ1x4cG/X782+TLqNOvZcho2REtU08o=;
        b=MiJl2cl8YpPpLm71WfZGeqm+IuOlksf5S/kZFDMx0gyvT1IykX08UrD1am+QazMZxr
         7rMlhRits8LVp5LANPBEL/0T/b85fi6dn8LkeWX8/ierhkrJK2H87xxi+28nvpk+L9Cp
         yD6SNU51/6M7LcRpQv6gGmf1FvdIyKTEYTbibTkgywsCV7q4Rf+e3L+kLSQ1mFaLnZsV
         6ES6N6aSYAuhl+RCajO1dL5GATMOGbjpmSlAHY7cyzxW+5+TuGvkEk1HcNxfHr+6l+9Y
         29M++YNvFJ1wDRuLpxVzY58YFF1zuP4cGSl+AO14Kvf4WpdgVV+nrq3lhBnd/gL5mqUV
         Km0A==
X-Forwarded-Encrypted: i=1; AL+hErE+tLniSYX2wkTnZv5I5Q021gQEI7lr7aWnJ9pJiyB8EinI6TuULN8fK6m0dcu/whhxYlZsS/B66VBY3PqmlXU=@lists.linux.dev
X-Gm-Message-State: AB4q+uF9Y01eQtn9tyQV3AUNPSkVCi1jhYNwS+2rcINsF+jlIkvskc+2
	F+q5ucd/W5biZ6kciBxnjHDwZFshpYa0w/q1rNwUimSdpVRFowe3zVTa49iHA7/7jfo6yl4Z5NR
	nQ87VNlrilA==
X-Received: from lfru12.prod.google.com ([2002:a05:6512:20cc:b0:5c3:a740:a9dc])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3c95:b0:5c3:a4ef:df16
 with SMTP id 2adb3069b0e04-5c3a4efe64amr758089e87.11.1796675093526; Mon, 07
 Dec 2026 12:24:53 -0800 (PST)
Date: Mon,  7 Dec 2026 20:24:48 +0000
In-Reply-To: <axbGs0ZZAqMAOyba@tzungbi-laptop>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130201635.3600292-1-dbalint@google.com> <20261130201635.3600292-2-dbalint@google.com>
 <axbGs0ZZAqMAOyba@tzungbi-laptop>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207202448.2750422-1-dbalint@google.com>
Subject: Re: [PATCH v3 1/2] iio: adc: add cros_ec_pwrmon driver
From: Daniel Balint <dbalint@google.com>
To: Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Daniel Balint <dbalint@google.com>, Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 10:46:11PM +0800, Tzung-Bi Shih wrote:
> More of an architectural question: why does this have to rely on MKBP
> events to retrieve the data?  Couldn't the EC gather the data and return
> it in a synchronous host command response?

Hi Tzung-Bi,

Thanks for the review!

Asynchronous delivery via MKBP is mandated by the existing EC power
monitoring interface (synced in commit b57af7f8d194 ("platform/chrome:
cros_ec: Sync host command header with EC")). During the architectural
review of the EC power monitoring subsystem, it was a specific
requirement from EC firmware owners that the EC has to avoid returning
all rails synchronously from the host command handler for latency
reasons: after EC_PWRMON_LATCH refreshes the power accumulators,
reading back up to 64 channels across multiple ADCs over I2C takes
non-trivial time and would block the EC host-command task, risking
host-command timeouts and stalling unrelated EC requests. Returning
immediately from EC_PWRMON_LATCH lets the EC sample/read the latched
rails asynchronously and emit each channel via MKBP.

Since this protocol is already fixed on the EC side, the driver collects
the async MKBP events triggered by EC_PWRMON_LATCH.

> `accumulated_energy` is never reset to 0.  Is it intended?

It is intentional. It exposes a free-running cumulative energy counter
in microjoules since probe, matching standard IIO_ENERGY accumulator
semantics. This is what userspace expects as it computes deltas between
consecutive timestamped buffer frames. I can add a brief comment in v4
about this.

> Consider using `mul_u64_u64_div_u64()` to avoid any potential overflow in
> the multiplication.

Switching to mul_u64_u64_div_u64() in v4.

> `st->lock` looks redundant:
> - This handler runs in a threaded IRQ, so it won't be called concurrently.
> - `cros_ec_pwrmon_stop()` is called via devm after IIO resources have been
>   cleaned up (LIFO), so it cannot race with this handler either.

Good catch. Dropping redundant st->lock in v4.

Thanks,
Daniel

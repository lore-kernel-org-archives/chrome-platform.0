Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897210;
	b=DYVr3gdBMms6A16LlzY+faAzpslRYd9riQPIZsfkk/Z5Pd7Jb9IQxscKv1kl56sLvjbm
	 EHklQRsexG7oUznKq/inNDgAFjwzRNOeC/0V9XIIsJ6bHaHzgiif/r6+1KdIUDIzrstVH
	 Blrc/h779xXzFR+kmwMOdr3hmHPYAVw56zW92xSGB/B+560vcT4diPw8AI8dQkeh20Qb7
	 MZpXe0wPYxL3QY5uE/QqFMTsYhu2MqKoZMwjoYjGOMvEnf8UoK1CZ2ujY28LO3gPAiE5n
	 pfThQQE+3rBNeUixQLksBA4ItIi9l2oSJLoheRWK3aNSDF4yAZGTgZmX5sdjYBXxNpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897210;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=rS7wSZTkJJFb/J6KXIeI2TMBBMP0ATQMyeVNx+dToXM=;
	b=xoHLIieEvuD+AGIjja2uWTb1jnQWPF72nGJ0NNzBt2bblD8ePCIikva/juMej73h40Nm
	 yNFhYsFSnxmiuPP9ng6+PqHw8NnFCClHexeHC9FuBefPl2CyXVcUOAIterRFLMkC3SdJa
	 lPEaUuahU75LKcpy0naavHl7RcYojh70opHUThwlBjEg3BojtN7Js2gKp86gbk2jDeNxi
	 /s/1uQvNjeVnl0lPhPWdnuBdoGTM6gIAbT/aNkHRPiw6Ae/+UGXW+334Tqk0tw/29vZ2V
	 6TE+mX/mwFbRR9gffxzYqcR/ofT+EBOsim+dN5h9ljsbq4ApyrsbumxK2Vu4ltWrbmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlKEYhYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00FE606A334;
	Mon, 21 Dec 2026 23:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlKEYhYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0281F000D9;
	Mon, 21 Dec 2026 23:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897209;
	bh=rS7wSZTkJJFb/J6KXIeI2TMBBMP0ATQMyeVNx+dToXM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=SlKEYhYgPqggrJLguxpaaOt6KgoyMoKZ+R/79MPNhkklIoJHtT0fMQFoZCMExTItL
	 4aQcWMqWpEhH7tqT/gR4xmFLKOxtXzTsMl3mPFOTLdNDf9epjSCFVYAwcfQH1C+ses
	 AiMwJSYLiu+QWGsMaGsjugs8ZrFHe/bcJ8S6voA9dUHOitO8hzpDCit/2ZwYYETrQU
	 lItruvamyzymwiE7s7zO3efI5rMBhbjmPRg+t0HBYoQmXlY87mYd3tBTelBOAvitDP
	 g+j6TZKG6xfVyxGW8ax4esDky9XtjMI1pgFZcfkzD3h2k7jPKT8b5wgpwmokuQ0LcL
	 jxs7q5l/mLs7Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B0E0A3808236;
	Mon, 21 Dec 2026 23:53:29 +0000 (UTC)
Subject: Re: [GIT PULL] chrome-platform updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayeH5zgtg6a1qdAx@tzungbi-laptop>
References: <ayeH5zgtg6a1qdAx@tzungbi-laptop>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayeH5zgtg6a1qdAx@tzungbi-laptop>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git tags/chrome-platform-v7.5
X-PR-Tracked-Commit-Id: f7f3a34dd8db7dbb19b2373f30a8704997a22a57
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7f92d64fb1b1ca2430a62aa0390129a16e8a4eb1
Message-Id: <179789720853.470419.1994563124637075028.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:53:28 +0000
To: Tzung-Bi Shih <tzungbi@kernel.org>
Cc: torvalds@linux-foundation.org, bleung@chromium.org, chrome-platform@lists.linux.dev, tzungbi@kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 15:46:47 +0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git tags/chrome-platform-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7f92d64fb1b1ca2430a62aa0390129a16e8a4eb1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

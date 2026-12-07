Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629764;
	b=dSINa8TKROXZPS2WnzacGf4b4Sa01HtYJBh8CmVdxqXAc3wkF/Lq6jlteQtBEJTwhJNU
	 JsJWz33ZAA3nTihiVe5ttzgPeG+JRqCLHhR+xkdY5CuGt+xMeDehLHBnxBJ/NgOBwt8bG
	 X4ENIteDnkjy+sg3oOwtYqWAhaubNxsNGOYATF+C2sL54sF+/1clD5y7ekzZHIbMpNM1m
	 bv1ru+vV/TI/EoFtV/iWhz3wr5hFLXO6cbAuP73+L2poL4gFP3nNZacsGpPzYVMOBCZ5e
	 ZJC2pvvZfWUPCUsKR+lmk6/wQcf4HTUHeiZ6ZSBaGgOOokLhZ9Orw0RJBFIzbPndqkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=laPwZLXNorjwAa5Oj7T3IDFWinNjN36qeCGtrh4Hu5U=;
	b=HSI3BeOUhnyKOaGgCayLTuYk+04uXGGkGtBIjVrYMw/3P8JWTa9qZGS5HnTSIHC20zgB
	 bNwgd6aUWQNZ8VkjgfNBygWx16J2zoq7QViPAEWtT4cObbi2sCDTVmd2dTcxwUYo7UPD1
	 58PWPIhqMwq/57s5c35YJRpZ5lkWjhPmAPj8IooRcFAgdtfdiKLQCIgqxcy92vt3NKpnY
	 c/rFOMZdZR4hTXM3s4DvW0J6ljfUeDtECDNzmaqaYUEcOBnys/Ci0MlMZ1aRmpjPgC9sa
	 b68Rooo3oVyKj1LcAvGXiC2K06owBsYsbfpv5LRvZbZUxE8lno3LXVPCJvLQlY/vqrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=con1iTlP;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C50606A321
	for <chrome-platform@lists.linux.dev>; Mon,  7 Dec 2026 07:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C50606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=con1iTlP
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so1230197a91.0
        for <chrome-platform@lists.linux.dev>; Sun, 06 Dec 2026 23:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796629763; x=1797234563; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laPwZLXNorjwAa5Oj7T3IDFWinNjN36qeCGtrh4Hu5U=;
        b=con1iTlP3qsu5wcYiFoSHGSzn/Kep5SpebNEmSVuykTs/L2BLIdWtiRKz7c4mCU8Tl
         ss+TTipK+bF1LdW4xCNLh+MZ7iZDQTBYWMYyR4dps7n+RSqINpUFBVg6KTn263WmqgA1
         ncjZcXyv7YcfyZf+ZaeL4JQPhRPPJevkX0qHA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629763; x=1797234563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=laPwZLXNorjwAa5Oj7T3IDFWinNjN36qeCGtrh4Hu5U=;
        b=RFsyKW2o0QOSZ8M2gY2SN0/UMZVknauE+thce8wL8QKq/sx2/+JsAent6pu1LfcUO0
         yuEZMpJee1keuvURAk+vCoxOdGifHcN7Zlwcx+KiuQ9bGOSJ4Ilc+Hzz4J0S+B7QmrGc
         vtdx+01MrHjd2beWLlwfjZZl8prTs9daiB3ELCZRkTp57L/HMKmGNvbTzEgXyy5Hzhtc
         bkECOld7535x4cCEGs99CnhskqZaOfbBaiYhKjfQAN3wy+11TiKX8dkzcFxCjPoOmFbI
         iA3d9F+rv0gaB8dWTnVz1VnBFE182rARpI5qThJ8wwGrr3cBSRdPrKpzChzoQ8FQ+Shj
         JuRw==
X-Gm-Message-State: AB4q+uHc5TzgyM0jn4+vZxHAIE6PlSL+LQNZ/i/ExVWeP/MEG0/qLOtB
	5j+PqLZgtyr06rnhVx0XQ/fW6Agjzg65cB7TzqLPqJqmyNigHUlhk8PVQzSA7Devmg==
X-Gm-Gg: AZFdTZck58sbSaTZ06OHRxfnAIIm/dfK2JLU2k50kyFs7dGlakQJITHplLiXzNgLO8U
	xKKs/wGRGHA5XJkbWSyJ6qzKupfu/XoGxZec71gwnl8lLqWztbn8dGFr8TMIyyC+Nd/XOuXttUb
	Q2u7WMI7YsCCGERcP7sQaQcUwIsnDSTwQsdm61yGxN20ktIMaoCsmL1norYCD59bHRjYAEEi+KD
	C12BFC2JHg2IumbJ0qHdSZ5jwRHZC95hHPL/t4M5zQDR1Lc0jAPPdKCBY4LNsXbBKX0Y78Qywvy
	Cggcz2MHBqv1ppSZW+EWS00nLZyKivwl4QsHn4lxnNbEMKgAbpzShMlDL6YEe7RRApOK0tL9kwh
	lV0LoaN9qMDtfob2DO4P4Hy+kHIp4d4u8V6HQVwyv32rCg5dqGwLXrO5Q2RWw/RMmKO9peDl089
	6vJhTCpJ24p8V0Cx4bkXD0IHwRX2sbqxX2DHOelJ/SvJRIhSxjgfuRykZgPkqt+f3sksnN6rPND
	dN60DJxZTZF69I86w9s2qqlLH5tI4daaGprGHHLRhJgv0TUynQ3aU+cKaXHXW+VdfzE26zFnZUG
	w/z9v3rW9V0zy9GSusTwJfMNZqrig6VSfIqgcBwZLd7fD19/pwfAYQqvX7Kcy09MtW8m5a7TK85
	lE2k=
X-Received: by 2002:a17:90b:278c:b0:3a4:ad5c:d48a with SMTP id 98e67ed59e1d1-3b5e06a6c00mr7821989a91.67.1796629763206;
        Sun, 06 Dec 2026 23:49:23 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c7d78d88sm21634068a91.13.2026.12.06.23.49.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:49:22 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>
Cc: chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	shivakumarmar@google.com,
	shivakumarmar@chromium.org
Subject: [PATCH v2] platform/chrome: cros_ec_typec: Re-register cable on late SOP' discovery
Date: Mon,  7 Dec 2026 07:49:15 +0000
Message-ID: <20261207074915.918809-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261204093848.3212079-1-shivakumarmar@chromium.org>
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the EC negotiates with docks that trigger repeated VCONN swaps
(such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
Currently, cros_ec_typec registers the cable sysfs object early with
blank (0x0) identity VDOs and marks sop_prime_disc_done = true.
Subsequent SOP' discovery notifications are then ignored, leaving the
cable identity VDOs blank and core cable descriptor properties (active,
pd_revision, and plug type) stale.

On systems such as Brya/Redrix connected to a Thunderbolt 4 dock with an
e-marked cable, this blank cable identity causes userspace (typecd) to
reject USB4 mode entry and fall back to DP Alt Mode. Simply calling
typec_cable_set_identity() is insufficient because the cable's active
state, pd_revision, plug_type, and plug alternate modes are all set
during registration and must be updated cleanly as well.

Update cros_typec_handle_status() and cros_typec_handle_sop_prime_disc()
to re-evaluate SOP' discovery when a placeholder cable with zero
id_header is present:
1. Allow cros_typec_handle_status() to re-invoke SOP' discovery if the
   registered cable still has a zero id_header.
2. Keep the existing placeholder cable if valid identity VDOs are still
   unavailable on a subsequent check.
3. Once valid SOP' identity VDOs arrive, tear down the placeholder cable
   (along with its plug and altmodes) via cros_typec_remove_cable()
   before parsing the new identity and re-registering the cable cleanly.

Fixes: 8b46a212ad11 ("platform/chrome: cros_ec_typec: Register cable")
Cc: stable@vger.kernel.org
Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
Changes in v2:
- Return ret directly if EC_CMD_TYPEC_DISCOVERY fails so an existing
  placeholder cable is not removed on transient errors.
- Expand commit message with hardware impact (Brya/Redrix with TB4 dock)
  and explain why full re-registration is needed over
  typec_cable_set_identity().
- Add Fixes and Cc: stable tags, and rebase onto chrome-platform/for-next.
- Link to v1: https://lore.kernel.org/chrome-platform/20261204093848.3212079-1-shivakumarmar@chromium.org/

 drivers/platform/chrome/cros_ec_typec.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/chrome/cros_ec_typec.c
index b13b0914a2cea..5378cc1707ec8 100644
--- a/drivers/platform/chrome/cros_ec_typec.c
+++ b/drivers/platform/chrome/cros_ec_typec.c
@@ -1078,7 +1078,23 @@ static int cros_typec_handle_sop_prime_disc(struct cros_typec_data *typec, int p
 			  disc, EC_PROTO2_MAX_RESPONSE_SIZE);
 	if (ret < 0) {
 		dev_err(typec->dev, "Failed to get SOP' discovery data for port: %d\n", port_num);
-		goto sop_prime_disc_exit;
+		return rey;
+	}
+
+	/*
+	 * If a placeholder cable was registered earlier with zero identity
+	 * (e.g. when SOP' discovery was delayed by VCONN swaps), keep it if
+	 * valid VDOs are still unavailable; otherwise tear it down before
+	 * parsing the new identity so it can be re-registered cleanly.
+	 */
+	if (port->cable) {
+		if (disc->identity_count == 0 || disc->discovery_vdo[0] == 0)
+			return 0;
+
+		dev_dbg(typec->dev,
+			"Port %d: Re-registering cable with valid identity (0x%08x)\n",
+			port_num, disc->discovery_vdo[0]);
+		cros_typec_remove_cable(typec, port_num);
 	}
 
 	/* Parse the PD identity data, even if only 0s were returned. */
@@ -1292,7 +1308,9 @@ static void cros_typec_handle_status(struct cros_typec_data *typec, int port_num
 	}
 
 	if (resp.events & PD_STATUS_EVENT_SOP_PRIME_DISC_DONE &&
-	    !typec->ports[port_num]->sop_prime_disc_done) {
+	    (!typec->ports[port_num]->sop_prime_disc_done ||
+	     (typec->ports[port_num]->cable &&
+	      typec->ports[port_num]->c_identity.id_header == 0))) {
 		u16 sop_prime_revision;
 
 		/* Convert BCD to the format preferred by the TypeC framework */
-- 
2.56.1.915.g69d5ec7298-goog


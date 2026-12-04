Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377154;
	b=N+MxhuQbluVB/7ZJ6iVpDIAl/SNUWbhbTG1RuKsu/aYczJJgR67TdUm3INWxn9vqXU8W
	 F/JZWwyn+XRdN+m02/AHE25KLaPRTrKtEOp3A2X765qgM/BHubQ5aRKbJSghvcFpq5ZPu
	 S91lDc/SeKZ2qIClkDLREQvLGXz9wnd06nXcqui17f6F3aEUTON58V+TWf+UN65dDijlM
	 XQolPywnhL2xKThkaXimHIzNsHLIPzeWJQSWNr3mAnzJ0Qo7lfjZjr5cPEbkqpLbd8PiM
	 0nnt5RGBpL2AQH79a7Y64hnEkseoNd7WAsCLnZB8weHDRDvZhQFCZoAmu6Hn3n2T6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E1U6mz3J1sMul7ia9yCH2Wduo99c+Z/nbXG+T8SWzZI=;
	b=FkoO9EuYAsDCiR8IhVZ4ya71p4KFSvKsFm5n1rIicpFJM825h2/m4kUpJcuKxmFv1DG5
	 aEdxkNns0v4Bd+BxI7sarS/6BcCCpq89MB6vhjFePNQLYJn2NWathuehLefymiPLmJs2R
	 efipr2f4MG7tttBLKjci8EAz8CZNvbeIdpjY+yBN09/SXzFYTClqjXzfotLMHonVYJqrx
	 DxJ1GUJa9dfmsloWLf6CkQKGtbXl5Z0GzYXY7waaEc/3qHrANGx8m20UMT4xOtyQ77D2f
	 VX241Km0CeTjgMnb80ymZdspUra3V/ytJEiYDP1tZ/ygk//6vS05epS3AVmVT5tYHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=E1rvqxZZ;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0007606A32C
	for <chrome-platform@lists.linux.dev>; Fri,  4 Dec 2026 09:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0007606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=E1rvqxZZ
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1242391a91.1
        for <chrome-platform@lists.linux.dev>; Fri, 04 Dec 2026 01:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796377153; x=1796981953; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E1U6mz3J1sMul7ia9yCH2Wduo99c+Z/nbXG+T8SWzZI=;
        b=E1rvqxZZSMcejhDJeFoZlzEGCdOMWeeziqVMqXUlWjQwVPOEekVPi4gGrj9jAWYroI
         5fhvKk6DqlClKHSMBCkC8RjCNImCVeKC+QrzVvtHEfWL6Ru5kMZNuiKWxGtJfKdfPGL9
         F8Q2BFLe1J1OqOwcS33bgyLody9sTjL8Q8cE0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377153; x=1796981953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1U6mz3J1sMul7ia9yCH2Wduo99c+Z/nbXG+T8SWzZI=;
        b=DrowJqtMTFZVXf65Mha1UuGDafmPP3KuBpYGKdR4KEp+eKSw9nqRw+W8tRBpXj17bQ
         QLtWSjdoc3CPwpn8Pxzsgl94QVemsR4Vkr8w9hv0WJBaSNLEq8983+GryUZNunOg9kuK
         +J0WKW/s2h6tGDXbf3/IQgq0sOjJ5zbgDVM6Qv0AV71P6L+noWvMMcv9zxVkCIFOke0Z
         jpZr6s4RDRPNiEPV40ZzLP2XFZo7uaRuiuH/3h1lVAKbmEtOlNiIra3YaFVq4tIReo9S
         eHIehTalaBP0FjodCM7qca8q4hTdRczM/Zn0cVgGbiuHz2IGThOKaX+zzqIUTFnWqD9M
         Bxqw==
X-Gm-Message-State: APuU4Z/LTByXui/tSDbGTsr7zvbjv3uBTZflAlkU7zB0zLl5qGCNkrZH
	V5cO3hr8uT3y2bami8sivbQlgs8c57XuJfoMuwQo6jp5x4k+96hQSvkpRHdzZxpXvg==
X-Gm-Gg: AZFdTZev/AV0n2IltXzUkJKOLRU7hEQ8/AGC7PHP/soRGivW94+uDEk/C7ePfMLq4DI
	pOgu0wlNanWcGB+E3YZ1GEkmCnbrW819GK1BZLraFW91z8w47Y3Rn4Qdz7MgqpAtu0RVwVMEWsZ
	13y0sBnqfBicgNy65q6wr3R0AsmYVpsQI1tG335OkuNuvoI7nQFKfS2a11KubVDQ2VB3YGCT1FG
	8oqCaI1v5afYol8abC6Efd9GfI3j2Sa5L+Kwt4pa1fqRdQb8gz8l3VPYFHT+Ek8GspKb3RaJUfh
	RdYd64Z9hz6TPeY/YzyEH0iOQJ/vg9p6cFgiZfrxNkpeujyknQEGcTe4B11+XhLOKedu6V3A/RH
	4ciyid6Y5+aM+fDkElUCMC1Ce28eevbgU+k1J5c1Z+e+Q/2GkPyicYb3u6yiF0fIFBVNLxsOti5
	UwByDVBxLmkWVUTZwVkO0sYml4YV5W0EpDe+spdRWyCLURSrdcAPCfN20uYExDhZ73NUDb2wcuU
	6VC5gckhru5wGznxyz+wO1ze3Vch28UTAb9cMZ8aiU6pGoOmr394ZQOmVB0iqdkHcv5w6WV494r
	Oe+ptMzYYT7qrkEWvVm7mdBSIcnRRw4NLC+ZEHVeTAShiJP4VuG3S4pvCUpRyoGzDpO91LGgwZs
	KN3Yl
X-Received: by 2002:a17:90b:3b83:b0:3b3:b8dc:5dff with SMTP id 98e67ed59e1d1-3b5cba6f5c0mr3524651a91.9.1796377152993;
        Fri, 04 Dec 2026 01:39:12 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8de0f0101a7sm1195264b3a.2.2026.12.04.01.39.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:39:12 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Benson Leung <bleung@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Guenter Roeck <groeck@chromium.org>
Cc: chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	shivakumarmar@google.com,
	shivakumarmar@chromium.org
Subject: [PATCH v1 1/1] platform/chrome: cros_ec_typec: Re-register cable on late SOP' discovery
Date: Fri,  4 Dec 2026 09:38:48 +0000
Message-ID: <20261204093848.3212079-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
 drivers/platform/chrome/cros_ec_typec.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/chrome/cros_ec_typec.c
index c7781aea0b88b..8cfce61965674 100644
--- a/drivers/platform/chrome/cros_ec_typec.c
+++ b/drivers/platform/chrome/cros_ec_typec.c
@@ -859,6 +859,22 @@ static int cros_typec_handle_sop_prime_disc(struct cros_typec_data *typec, int p
 		goto sop_prime_disc_exit;
 	}
 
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
+	}
+
 	/* Parse the PD identity data, even if only 0s were returned. */
 	cros_typec_parse_pd_identity(&port->c_identity, disc);
 
@@ -1064,7 +1080,9 @@ static void cros_typec_handle_status(struct cros_typec_data *typec, int port_num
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


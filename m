Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949946;
	b=lrrYgtpgVT82+63y0B7aH+cCt3b/YM0whc2pyIle5HKWknFutR5bsK8LVpFeMXyXFE1i
	 BjZ176ZtHwksPdDEistk1/qaF97x1YRqSRftsi5jn6MgikhR5HyqC6TfcsSN7W7guBwkT
	 ntgSMpzp9rF+22R38U4hxXGouAicl2IGOKtulZobeUPzyNlRATC0j3zy4B7X9woBInzDs
	 pg9/JB9lA6jdqdxEqrtvzbHARxJjClWDfMrJSsEjinAJZjOBQcF4BuMWVdo3xJF5FnrZb
	 jz5rnQSHkcLCB7SIDhonC+xedEb4JYRSj0iN1GAGkHeh/GAznYsxYc4kJ480XQRcgJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ysxnig3F5JREDNkABakO8rhnI8ULltoEc5DtJDXiuSU=;
	b=ryP/TYZVsn+dDxMIGTavxdFYFrOAxJzfE76LBGyADLAKM3RVZW3tNYt2UyWeRTRZ4u4U
	 gUhmEipOKb5W5hqSMQ6cSRjP28x6+ABpzpRCdcShTAMBYz378BD1VerEa4+LwMthwoWPR
	 UjkPj0/qD1ltNb1Qka0e4m8d0fwwJTNZ7jizqzq13UmH29r9ZsKx3DiI8d0tQr+S7e/LD
	 95Ebr1b/ZoDTLN/P3CjQ5mIJOJjQDcbYFXk1/AITtBr2tEX51zwXW6tRW9998Y+s2dpGN
	 2jehic5/zrgDtYkURuMBWX31+H3QcQIaQPNwDmlpbl1oC5uhQnrb9E7RJXi6OYFV+Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKilvsOn;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE06606A682
	for <chrome-platform@lists.linux.dev>; Tue, 22 Dec 2026 14:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE06606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKilvsOn
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so8590305e9.0
        for <chrome-platform@lists.linux.dev>; Tue, 22 Dec 2026 06:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797949944; x=1798554744; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ysxnig3F5JREDNkABakO8rhnI8ULltoEc5DtJDXiuSU=;
        b=zKilvsOnSUu/tUNmCdH5+PycoimpbkbpVydaHqVF3tBM1s1pWVXEPrhMaFiLrlzrcF
         4mwzFezxhczqLiFwF9YDyLywejWDfuw4Ic0EsFwOZBScwalChvpzpUleitAXnp1Znap3
         IqGCtkkjAffejqYUPiLuQ6JHq+rF7f6srFMlvS67K2UVFMeB43GPhU1+vrfS2TazfkyD
         0QDfPFmHKRpDXyIJ1p86Vpk8tMsda/SwOkuZdUknjJlMOENr8Ple0RfDxLNWZU5yrZvE
         PwWdGfFc4jUlGp0H/MhzL/n2AKZ3RF6iJLepIYZLMSaM3XBSIkYArC+juDUeOv55F4LU
         nYTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949944; x=1798554744;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ysxnig3F5JREDNkABakO8rhnI8ULltoEc5DtJDXiuSU=;
        b=iSvmuMYjsmGtyGojGOoEttdYFbsTDZnyHGUTbHKGaar/NYeR5Mb5kUaBvUwZ5aP7kF
         RfUNhPpCUXkJxk2dkgOruM8OULnNsgI4ZeX6dHfNGOdKejZqfxVXy2sPklbxnRtforua
         sA/K/0xKtRt91AzgXt4hQMyipnhs41XG30EldFxKzqYRK5tJQl2gWyfl1yN5r8YLJF1D
         6IQdndr+Phy8YiJHLNGY/FT9RhVbFwZ4YaORV4vpjGa8e69q0qtNZlTP/GhPRLXxzlUE
         hGSbosm3FpIl2IuO2fQsVFSyqLgG+dhaQLyAcepsYbOitrD/dsA44N+Xlgm398kdb/3v
         pgzw==
X-Forwarded-Encrypted: i=1; AL+hErEDV4tgbDqlYXUXrcD18Rprz32alT35VoUpWQ/vIQxXKQPJ8o/BxGp6Ma21T+F+dVaKeaM3Iug2UVhdYCMHd7w=@lists.linux.dev
X-Gm-Message-State: AB4q+uGqLzzmhwupDJINpNNBNrxKlvqLJhUn1atB3AC9VkUpKcYVtdHR
	ZbysmYHRRWVcDRKtzV1jzK1NznXxe4wc8TBWsf0M4LmeKpPgzh/z7WkX
X-Gm-Gg: AZFdTZca8Zu9FuhjUGKTHWPU5zu/VAOd2yZzC0drWUX4DKzDN1v0hL0u/GmFaujYbRT
	Xi0aeO05jbdLbdKFumXQXNMwzMWCoxCtnt2hOZknpRZvGdIG+aYicSm4r8jNnD2bRB95lf52y6E
	DFQhz1j1WHeZGgyHJLANXJLGVHQyddHsoPHOzlUa5pIhDGA47KTNPjMknQ1Qev4JlSASdy78HpP
	EqEif1qdZCYf2OU3dkj8l9NuhuvQPCy1fSiFkgJoMfCAc4Bys62Ltos9/BpHwlf10zVEljc5pzJ
	oBM8M258EQ7IURErUROJh5wtNfRCoFXdC5bS/1uoCAbLNzYv4dELYn1d6x1D4REBdKFiKcS6mY0
	i7AflVOrhRkUYcpvT5nx4e9YWTMioM6fvSLDTEPteHmXxT0q4MzoC9PHwUSGWbyAFoR/+UweayU
	Al+OXIrfdNLfj1RKt78XVGcvXQ/loErhcwDG+e7RMu8nB+nyTq05B2r9F0Cyn/U2IsSUMwPMxxh
	OymYca/K06OqHvxeErPbfDRhlhLR5kDDtbU6rnLzw/DEaCQyGrXKJc1M9c2pJznjrwmR6q4E/Oh
	tmE4ixmjdWCUU3W9Hh/uQLRdTCf++Sb0xDldZspQYRxI6Q2ZfoFwaFfjvQ5+CF/FMnUMifvkpwb
	6yAu2tsz+P7AmDQTFr/tRZYMnzUqxcUg0Iw==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr45515455e9.13.1797949943920;
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm242875985e9.2.2026.12.22.06.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Benson Leung <bleung@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] platform/chrome: cros_ec_sysfs: use str_yes_no() helper
Date: Tue, 22 Dec 2026 15:32:19 +0100
Message-ID: <20261222143219.59716-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Replace open-coded ternary operator 'ap_driven_altmode ? "yes" : "no"'
with the str_yes_no() helper in ap_mode_entry_show().

Found by Coccinelle (string_choices.cocci).

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/platform/chrome/cros_ec_sysfs.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_sysfs.c b/drivers/platform/chrome/cros_ec_sysfs.c
index fad593df3..cc6c5524a 100644
--- a/drivers/platform/chrome/cros_ec_sysfs.c
+++ b/drivers/platform/chrome/cros_ec_sysfs.c
@@ -17,6 +17,8 @@
 #include <linux/stat.h>
 #include <linux/types.h>
 #include <linux/uaccess.h>
+#include <linux/string_choices.h>
+
 
 #define DRV_NAME "cros-ec-sysfs"
 
@@ -351,7 +353,7 @@ static ssize_t ap_mode_entry_show(struct device *dev,
 	const bool ap_driven_altmode = cros_ec_check_features(
 		ec, EC_FEATURE_TYPEC_REQUIRE_AP_MODE_ENTRY);
 
-	return sysfs_emit(buf, "%s\n", ap_driven_altmode ? "yes" : "no");
+	return sysfs_emit(buf, "%s\n", str_yes_no(ap_driven_altmode));
 }
 
 /* Module initialization */
-- 
2.53.0


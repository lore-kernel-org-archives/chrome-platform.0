Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142062;
	b=0yPPEqFmNuBKq0tmbTapxf9/dNo6dWplXsoNuQ721juGbU3f6OowKZ8lkOxFDqzQAajC
	 vLivQUAKUNQv6zAu755/diGCjMP0hnMDVFN1ZKW6HqZjm23tHaDv22VnXlii+rBiJDsAN
	 0EZBupt+qKM/qLC4wTBtQGqdFTIa4JP5j+T+aloPe8dsoEsBqiZugOkNjzSIuLDmwDbEy
	 8YvXoq4N3w+LAQzPz3MkdbijJMH4sshCtXmkkWz4JgunVdh+msoKx+Nfn8JZAZkI5rmck
	 1+BrWHEFEtDcKOQyBr5wNK/uyI6J/JZGTXfe5ARKyBpg6tjHY1q+cMKf8QZ6RkRPedg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Oyn+kYt+yRAtxp9oS5oRp35yA+Jkdx/xkXWJPrW8HOI=;
	b=gAIq0uDs7pWTtr0FFhnTIDE8okVnjtkhDAgRPo29gF9yBsqpINGejkJOMTsD1z3RegC+
	 95jH7n4DcebkZI/y2y0MxSGV65GEKJcO6O+14aIKxvZkOFkg8hJgZsuKx/GdaNbCncQjy
	 DqqcYqYhGE2u2IqgKAQu26KnnzSIKfLxH2ymKU+Bx/P2ME24X0lI6c7zaFyY1jdfbm0rO
	 fZazjz+lfvoEzIVglBSGI1exkkZWd+rZHSg+kw6wmbELffp6d8/CUFdF6nS0SJOZrGUYm
	 tHClEgKPj8Z6/9wIM13OSSlOIvWLNFRrMmj541d9bCBHACcc0p2vKCqj6RDJUJc0vJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T22jGd4U;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CB9606A68E
	for <chrome-platform@lists.linux.dev>; Tue,  1 Dec 2026 16:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49CB9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T22jGd4U
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b403511a3eso1880946a91.1
        for <chrome-platform@lists.linux.dev>; Tue, 01 Dec 2026 08:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142058; x=1796746858; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Oyn+kYt+yRAtxp9oS5oRp35yA+Jkdx/xkXWJPrW8HOI=;
        b=T22jGd4UZWkRA1KThKyNbSN3oWbF7IK0x1gCC5VmXtpHloywXTJsr0rmxLz66liVFB
         YuMr5KJ0HhNLzLC79Bz/Pzh/rA/P/D3pDXXvw7aeAUUDzO6msNGtuqOvd8eHbmxWQ5VL
         Eie4y06Flcy2ogI3wxOnXDiYvie+Ra11MsfYNMMHILJtqVJS80HzW6vwnA4IaCMqF3Qh
         2QfewQrngTyyBuqQvDqAVyUAEYrb3dKsbf1j7RVRf9A9deI5etk4b76tOrjtZppxk0Kg
         1sV33gMYx+gk4bHfw7k33jfVpWlqPPaI2s3OTK0NK6ZjOwi0lxpt5bxpOXp7vOgGmHPq
         Ypvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142058; x=1796746858;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Oyn+kYt+yRAtxp9oS5oRp35yA+Jkdx/xkXWJPrW8HOI=;
        b=Uy3WordFJVIYk4YDQyGRu3MZ/SVfIcOGo2gJQyYHw/oeQBfh4BKjCB1c8mrjsMe3be
         pp4ZMj25+2+jK4vyBTZfUNfzFI8RGzk2axj4YVT3wtyBZTLSrfCxOVCyMvdMqPao5C7v
         Tnau64iNXml7tqFumBP/0JbW2BeAOmIfnzucH0EXDRolaD7u42uakNEYfd9xfT98NjF3
         o3P85puaZPzGKdvMX652CgwuCbczGkNbpZfP9ev9v0iqBGOt/7pR+6N9T4ut2V6aKB4o
         hKmmgYlWBgynySsFRftSbQUNPjQN2PLD2o0Ihk8odf1fyKGp53n64/c0bOBxyycZ8F3Z
         QJew==
X-Gm-Message-State: APuU4Z+yCEYnongsmkzPNhURAETYdRsKGZ9QGzTwwZmKAKuaBRBDW3Dx
	Zr3AiYug502x8jdUIQNIzru28FZl3+1D6AjhB/Wm2mKZlTTg1M6+lg71
X-Gm-Gg: AZFdTZdc5qkFfOl/Hj2GGq1pRzPeaNLrd/Py5y2fj4bv1zqJJbh127fBjhgKz9rqPSx
	shiE4DhGFL78xByiXLS3MFwH0mHslufDbGy85jfcCvP9nmGS7W1RAX6wqsoY6pJRQfXttwVIO3j
	PsTvR+6m/tPIM/bWq8sON5tHknIOejMQDNLYj7eL7t2CLGuXHFbJ9Jvg6yX5jd+WFkdonTX8Lld
	4rAOjDxTcmyRIU+uuYEnMPnhWN0fWZuGqjiOZ4M/Ev0Mq/g8BLVWX0zm9f9mvi4WtoFSdRjkL6y
	eRm7vo91UgNj5SdapVkwWhAiA7Fg5qTPNpa0TlfOvBO1dNNdF4zNCwQN0xS1mhQN7VeJgMkc1PL
	DThGZwhz7tpJEZEB7UWnso1/DntWKkWztkEIwRAg2GoGIS4VXAoMPSnxWqP67Hjy9dmFe9NtJG+
	CmsH3kotS5xRzFc1EyQTQ8RWC61f8cpaP4KEKLqA0q+3xmd1MpUSocz+sn0yzp7CV8aV5gGwqpz
	RBBfHBPWp1zPfgoIyGT5m2KKpAp9ie9iX5MmaV3UmtfPwmulfW6ewxKbbbCMukJYtSZrl2nD55u
	3iHFQ5O3ygzF1NTR2GF8/FmZjHGC7svRKzEm
X-Received: by 2002:a17:90b:3903:b0:3b5:a3:4435 with SMTP id 98e67ed59e1d1-3b500a3466dmr21666019a91.6.1796142058052;
        Tue, 01 Dec 2026 08:20:58 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41aab4729sm58071237a91.0.2026.12.01.08.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:57 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Wed, 02 Dec 2026 01:20:22 +0900
Subject: [PATCH] platform/chrome: cros_ec_proto: use KUNIT_EXPECT_MEMEQ()
 in KUnit tests
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-cros-ec-memeq-v1-1-81835dd60eda@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AkootuYq4MPFrZ6G2CYgg3
 r3Qd4B3obIYK6JcKDys2r4him8E+T1uC9UmREFwofPBBc1lr8qsK1d+tR1dej2eOdF5NIJP4Wz
 n/+uH+/4BdEw/VF8AAAA=
X-Change-ID: 20261202-cros-ec-memeq-4a0b837cbe01
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
 Guenter Roeck <groeck@chromium.org>
Cc: chrome-platform@lists.linux.dev, Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142056; l=2321;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=cyQ69X9ChRrKfIFugWSCDaEbDHv6rjpYgmYHmTfJvXw=;
 b=TuArPoEryxPnIyBss9TXRH6hCDgW+TZa8JJPgZ/Ij1TL9SLcOiP+wNWRkLlYrMQTIgvHtiEib
 J8TcrEPF+CrCCh3e/J8Ewuow+BVsrdMWA5XlQ2TLc/fSA7qtyFHabDM
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

Replace KUNIT_EXPECT_EQ(test, memcmp(...), 0) with KUNIT_EXPECT_MEMEQ()
in cros_ec_proto_test_cmd_xfer_in_progress_payload_4bytes() and
cros_ec_proto_test_cmd_xfer_in_progress_payload_gt4bytes().

KUNIT_EXPECT_MEMEQ() is more readable and prints a hex dump of the
mismatched buffers on failure instead of just comparing the memcmp()
return value against 0.

Tested under ARCH=um with:
  ./tools/testing/kunit/kunit.py run \
    --kconfig_add CONFIG_COMPILE_TEST=y \
    --kconfig_add CONFIG_CHROME_PLATFORMS=y \
    --kconfig_add CONFIG_CROS_EC=y \
    --kconfig_add CONFIG_CROS_KUNIT_EC_PROTO_TEST=y \
    'cros_ec_proto_test'
All 56 subtests in cros_ec_proto_test pass.

Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help locate this cleanup opportunity and
    draft the commit message; all changes were reviewed and verified by the
    submitter.
---
 drivers/platform/chrome/cros_ec_proto_test.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec_proto_test.c b/drivers/platform/chrome/cros_ec_proto_test.c
index cbaaf98d6877..ae2a7debd93e 100644
--- a/drivers/platform/chrome/cros_ec_proto_test.c
+++ b/drivers/platform/chrome/cros_ec_proto_test.c
@@ -1850,7 +1850,7 @@ static void cros_ec_proto_test_cmd_xfer_in_progress_payload_4bytes(struct kunit
 	KUNIT_EXPECT_EQ(test, msg->command, 0x1234);
 	KUNIT_EXPECT_EQ(test, msg->insize, sizeof(buf.data));
 	KUNIT_EXPECT_EQ(test, msg->version, 1);
-	KUNIT_EXPECT_EQ(test, memcmp(msg->data, resp_data, sizeof(resp_data)), 0);
+	KUNIT_EXPECT_MEMEQ(test, msg->data, resp_data, sizeof(resp_data));
 
 	/* Verify mock sequence */
 	{
@@ -1927,7 +1927,7 @@ static void cros_ec_proto_test_cmd_xfer_in_progress_payload_gt4bytes(struct kuni
 	KUNIT_EXPECT_EQ(test, msg->outsize, 0);
 	KUNIT_EXPECT_EQ(test, msg->insize, sizeof(buf.data));
 	KUNIT_EXPECT_EQ(test, msg->version, 0);
-	KUNIT_EXPECT_EQ(test, memcmp(msg->data, resp_data, sizeof(resp_data)), 0);
+	KUNIT_EXPECT_MEMEQ(test, msg->data, resp_data, sizeof(resp_data));
 
 	/* Verify mock sequence */
 	{

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261202-cros-ec-memeq-4a0b837cbe01

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>


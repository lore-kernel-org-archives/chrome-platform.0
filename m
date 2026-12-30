Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634693;
	b=dOhA6EXronw+ALZtZ8kpPTwFSnwVIefmzAaodpf8ULQHjAXRIbITc4bGPDy0ILjIKeUG
	 +XH1e9V3T9PAz48mrwc7bG3HRiDwaxyImCeTSUiE7HmpWfczdnr0y4NEiY9Jrqo9ftF/Z
	 nmU55eu2ojqzPSyGYWbffPErduPNww+qwUcGkAcKO8CM6OQqcBbspzEyuZSGkirk7Tcdo
	 w2AsTG5bwhZZPDK7nnodroy1gvr4Vs+u4xwmC8QPEuXqxiaYPhiHeBdOBJgnAyRgQaAE7
	 oLCoUol3f5PEqmXrxSPpauiEGVLoz9WsRYebDFkLCF6IL90FFtg6b7KGbjbYlejOrfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ynRirkvaA0BWjpGmc39/Ao3zWzMuVyP6MV/Ed8M07zE=;
	b=T99OsKhd5daxQcjD6g8VZanY1Tii4MUFXON9FTigNep7US1i8OLu/Dyfe3Q7OKeU56jU
	 nRpPZT9BsqF5KhV+W9bAptQ93b6lfA/YzTsKCXVMRZkPwfNLSX7eEAyHgy/kA1KzQDuYK
	 MFhERnU6ivdxs1kjENq3RsUrzuxOJSSYJbD0rDHEFs3Lb+1uRXbVvt8oBr1CUrXAavh+n
	 WVU9xOOGlbpmGLJFmcjpm8+klfTH0+CGvF31PozL0cl4mctYhc9oK1RWv+MZ79h8ojhWQ
	 mZ1s3ldR8aOgapcoQ+u2dS3mLHqXpA78zCAnXfD8/tTlnxJiKgTVgPQ2UIyLR69CF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YDcCxZ5x;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1600F606A31F
	for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 12:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1600F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YDcCxZ5x
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso3791085a12.3
        for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 04:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798634692; x=1799239492; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynRirkvaA0BWjpGmc39/Ao3zWzMuVyP6MV/Ed8M07zE=;
        b=YDcCxZ5xVspLTFnwTdxcaUQxFj3Hotr3YJe8tYhRlZKHMNa6u52RStQQcOsd3JcYXb
         kwDUc37mwhi/O/WR7OCzXiRW30QxitIFbpqeFOrqGJUdWnDt0i5Qbdkqyam9losJjoPB
         AJ+11dOT15U4d3E1JRNEaXcBulfibsXC+ydOdnGVFmNKMGi4UkfAmBjf9EshnkqXnIoI
         pHfccqMCthwCcTliHhPRz9cOVtPbxDHioUur2WQE/bNTW5WVb9Ysq3Tba0oLYROSkRHa
         s2zVglNybQZN7ph4kTazVN/l3HGW2Mct7PuCJZMV0Evfr17TCHyXXaY6+6Dl2D+ZUCJ0
         o8Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634692; x=1799239492;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ynRirkvaA0BWjpGmc39/Ao3zWzMuVyP6MV/Ed8M07zE=;
        b=EkqSuZuRPYBun7prS0LA7tWwPH4VzVkiMZ4nU9Fldq2TV2OSw3b3n3nI1QB6JLZ3c1
         z0eAbPs2T4Lh3j84pNxL4zLGaYrtDgAX3m7+lxCDOC8nl/SBfp/9BkBV+sn2ur29Vfp9
         etiESK/PP/clYWQiBji6ckV9QienPiECv3ltUiWDoB1qaXkVnaArDvtkf6qV2YNUaIuD
         mTZhcVC8JUv+gZze5Z8/2JC1o+iINDJN+uYK2QS3lSB3dScaosrn4I4OG/Pz2zBNKzJV
         R0g+LuIuDNbHBs1fcVHq2ANqKNLkUcg1kS6BjLbh0HcOIOcray/vYhF17LvkvvcQw9PE
         wsjQ==
X-Forwarded-Encrypted: i=1; AL+hErEBrwHKPxaWF5mX8qQ/Ik63OPBO0trn6cAutY+WWOryFm2SxcGOevaR9BLI+2LONigddDJrjS8fvsxAxN47HQU=@lists.linux.dev
X-Gm-Message-State: AB4q+uFIoM4GaYLndy4GzNNdmjrCUr0snZSxYf+rkkd/F6B3IxlGPy5p
	pie2UO6+aCtPDRicfRRxOUA4Oj2uM9m1l3KpFdvi3+6duz4kRBwyiif2+TE4arz9Woo3rjASScm
	oEv+kSfldTCDlveHiSmdcASfWohFKyHFZeSHhbg==
X-Received: from plhb10.prod.google.com ([2002:a17:903:228a:b0:2ef:f09a:f67e])
 (user=miguelquintero job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:46c8:b0:2f5:3f6f:128 with SMTP id d9443c01a7336-2f7722fcdcfmr183864505ad.13.1798634692373;
 Wed, 30 Dec 2026 04:44:52 -0800 (PST)
Date: Wed, 30 Dec 2026 12:44:33 +0000
In-Reply-To: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230124433.755319-5-miguelquintero@google.com>
Subject: [PATCH v1 4/4] platform/chrome: cros_ec_proto: Validate protocol info
From: Miguel Quintero <miguelquintero@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	chrome-platform@lists.linux.dev
Cc: Guenter Roeck <groeck@chromium.org>, 
	"=?UTF-8?q?=C5=81ukasz=20Bartosik?=" <ukaszb@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Jameson Thies <jthies@google.com>, Ivan Chen <yulunchen@google.com>, 
	Matt Davis <mattedavis@google.com>, linux-kernel@vger.kernel.org, 
	Miguel Quintero <miguelquintero@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Ivan Chen <yulunchen@google.com>

cros_ec_get_proto_info() currently accepts any non-zero response length
(ret != 0) and uses the fields of struct ec_response_get_protocol_info
without validation. If a truncated or corrupted payload is received
(for example, a 4-byte response from a colliding host command instead
of the full 12-byte struct ec_response_get_protocol_info), the trailing
zero-initialized bytes leave max_request_packet_size and
max_response_packet_size at 0.

cros_ec_get_proto_info() then shrinks ec_dev->din and ec_dev->dout to
just the bus overhead bytes and underflows ec_dev->max_request,
ec_dev->max_response, ec_dev->max_passthru, and ec_dev->proto_version
(when protocol_versions is 0). Once ec_dev->dout_size shrinks below
sizeof(struct ec_host_request), prepare_tx() permanently fails all
subsequent host commands with -EINVAL.

Reject responses shorter than sizeof(*info) with -EPROTO, and validate
protocol_versions, max_request_packet_size, and
max_response_packet_size before reallocating din/dout or updating
ec_dev limits. Update existing KUnit mocks to provide valid
protocol_versions and add KUnit tests for truncated and invalid
EC/PD protocol info responses.

Fixes: 878c36f6caa4 ("platform/chrome: cros_ec_proto: handle empty payload in getting proto info")
Fixes: 2c7589af3c4d ("mfd: cros_ec: add proto v3 skeleton")
Signed-off-by: Ivan Chen <yulunchen@google.com>
[Rebased onto chrome-platform/for-next; set protocol_versions in two
 additional KUnit mocks]
Signed-off-by: Miguel Quintero <miguelquintero@google.com>
---
 drivers/platform/chrome/cros_ec_proto.c      |  27 +-
 drivers/platform/chrome/cros_ec_proto_test.c | 258 +++++++++++++++++--
 2 files changed, 260 insertions(+), 25 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec_proto.c b/drivers/platform/chrome/cros_ec_proto.c
index 823fa8879d92..0f1beccac68e 100644
--- a/drivers/platform/chrome/cros_ec_proto.c
+++ b/drivers/platform/chrome/cros_ec_proto.c
@@ -385,7 +385,7 @@ static int cros_ec_get_proto_info(struct cros_ec_device *ec_dev, int devidx)
 {
 	struct cros_ec_command *msg;
 	struct ec_response_get_protocol_info *info;
-	int ret, mapped, din_size, dout_size;
+	int ret, mapped, din_size, dout_size, proto_version;
 	u8 *din, *dout;
 
 	ec_dev->proto_version = 3;
@@ -414,7 +414,7 @@ static int cros_ec_get_proto_info(struct cros_ec_device *ec_dev, int devidx)
 		goto exit;
 	}
 
-	if (ret == 0) {
+	if (ret < sizeof(*info)) {
 		ret = -EPROTO;
 		goto exit;
 	}
@@ -423,6 +423,19 @@ static int cros_ec_get_proto_info(struct cros_ec_device *ec_dev, int devidx)
 
 	switch (devidx) {
 	case CROS_EC_DEV_EC_INDEX:
+		proto_version = fls(info->protocol_versions) - 1;
+		if (proto_version < EC_HOST_REQUEST_VERSION ||
+		    info->max_request_packet_size <= sizeof(struct ec_host_request) ||
+		    info->max_response_packet_size <= sizeof(struct ec_host_response)) {
+			dev_err(ec_dev->dev,
+				"invalid protocol info: versions=0x%x max_req=%u max_resp=%u\n",
+				info->protocol_versions,
+				info->max_request_packet_size,
+				info->max_response_packet_size);
+			ret = -EPROTO;
+			goto exit;
+		}
+
 		ret = -ENOMEM;
 		din_size = info->max_response_packet_size + EC_MAX_RESPONSE_OVERHEAD;
 		din = devm_krealloc(ec_dev->dev, ec_dev->din, din_size, GFP_KERNEL);
@@ -443,11 +456,19 @@ static int cros_ec_get_proto_info(struct cros_ec_device *ec_dev, int devidx)
 		ec_dev->max_response = info->max_response_packet_size -
 						sizeof(struct ec_host_response);
 		ec_dev->proto_version = min(EC_HOST_REQUEST_VERSION,
-					    fls(info->protocol_versions) - 1);
+					    proto_version);
 
 		dev_dbg(ec_dev->dev, "using proto v%u\n", ec_dev->proto_version);
 		break;
 	case CROS_EC_DEV_PD_INDEX:
+		if (info->max_request_packet_size <= sizeof(struct ec_host_request)) {
+			dev_err(ec_dev->dev,
+				"invalid PD protocol info: max_req=%u\n",
+				info->max_request_packet_size);
+			ret = -EPROTO;
+			goto exit;
+		}
+
 		ec_dev->max_passthru = info->max_request_packet_size -
 						sizeof(struct ec_host_request);
 
diff --git a/drivers/platform/chrome/cros_ec_proto_test.c b/drivers/platform/chrome/cros_ec_proto_test.c
index b0997ee3f767..dc791a475619 100644
--- a/drivers/platform/chrome/cros_ec_proto_test.c
+++ b/drivers/platform/chrome/cros_ec_proto_test.c
@@ -365,10 +365,11 @@ static void cros_ec_proto_test_query_all_no_pd_return_error(struct kunit *test)
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -430,10 +431,11 @@ static void cros_ec_proto_test_query_all_no_pd_return0(struct kunit *test)
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -477,6 +479,203 @@ static void cros_ec_proto_test_query_all_no_pd_return0(struct kunit *test)
 	}
 }
 
+static void cros_ec_proto_test_query_all_short_proto_info(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	/* Simulate a 4-byte response (e.g., colliding PD event status). */
+	mock = cros_kunit_ec_xfer_mock_add(test, sizeof(struct ec_response_host_event_status));
+	KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+	ec_dev->cmd_xfer = NULL;
+	ec_dev->max_request = 0x42;
+	ec_dev->max_response = 0x43;
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, -EPROTO);
+	KUNIT_EXPECT_EQ(test, ec_dev->proto_version, EC_PROTO_VERSION_UNKNOWN);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->din, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->dout, NULL);
+	KUNIT_EXPECT_EQ(test, ec_dev->din_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->dout_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_request, 0x42);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_response, 0x43);
+}
+
+static void cros_ec_proto_test_query_all_invalid_max_request(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_response_get_protocol_info *data;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+	KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+	data = (struct ec_response_get_protocol_info *)mock->o_data;
+	data->protocol_versions = BIT(3);
+	data->max_request_packet_size = sizeof(struct ec_host_request);
+	data->max_response_packet_size = 0xef;
+
+	ec_dev->cmd_xfer = NULL;
+	ec_dev->max_request = 0x42;
+	ec_dev->max_response = 0x43;
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, -EPROTO);
+	KUNIT_EXPECT_EQ(test, ec_dev->proto_version, EC_PROTO_VERSION_UNKNOWN);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->din, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->dout, NULL);
+	KUNIT_EXPECT_EQ(test, ec_dev->din_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->dout_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_request, 0x42);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_response, 0x43);
+}
+
+static void cros_ec_proto_test_query_all_invalid_max_response(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_response_get_protocol_info *data;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+	KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+	data = (struct ec_response_get_protocol_info *)mock->o_data;
+	data->protocol_versions = BIT(3);
+	data->max_request_packet_size = 0xbe;
+	data->max_response_packet_size = sizeof(struct ec_host_response);
+
+	ec_dev->cmd_xfer = NULL;
+	ec_dev->max_request = 0x42;
+	ec_dev->max_response = 0x43;
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, -EPROTO);
+	KUNIT_EXPECT_EQ(test, ec_dev->proto_version, EC_PROTO_VERSION_UNKNOWN);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->din, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->dout, NULL);
+	KUNIT_EXPECT_EQ(test, ec_dev->din_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->dout_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_request, 0x42);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_response, 0x43);
+}
+
+static void cros_ec_proto_test_query_all_invalid_proto_versions(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_response_get_protocol_info *data;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+	KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+	data = (struct ec_response_get_protocol_info *)mock->o_data;
+	data->protocol_versions = 0;
+	data->max_request_packet_size = 0xbe;
+	data->max_response_packet_size = 0xef;
+
+	ec_dev->cmd_xfer = NULL;
+	ec_dev->max_request = 0x42;
+	ec_dev->max_response = 0x43;
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, -EPROTO);
+	KUNIT_EXPECT_EQ(test, ec_dev->proto_version, EC_PROTO_VERSION_UNKNOWN);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->din, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->dout, NULL);
+	KUNIT_EXPECT_EQ(test, ec_dev->din_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->dout_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_request, 0x42);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_response, 0x43);
+}
+
+static void cros_ec_proto_test_query_all_short_pd_proto_info(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	ec_dev->max_passthru = 0xbf;
+
+	/* For cros_ec_get_proto_info() without passthru. */
+	{
+		struct ec_response_get_protocol_info *data;
+
+		mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
+		data->max_request_packet_size = 0xbe;
+		data->max_response_packet_size = 0xef;
+	}
+
+	/* For cros_ec_get_proto_info() with passthru: truncated response. */
+	{
+		mock = cros_kunit_ec_xfer_mock_add(test,
+						   sizeof(struct ec_response_host_event_status));
+		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+	}
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_passthru, 0);
+}
+
+static void cros_ec_proto_test_query_all_invalid_pd_proto_info(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	ec_dev->max_passthru = 0xbf;
+
+	/* For cros_ec_get_proto_info() without passthru. */
+	{
+		struct ec_response_get_protocol_info *data;
+
+		mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
+		data->max_request_packet_size = 0xbe;
+		data->max_response_packet_size = 0xef;
+	}
+
+	/* For cros_ec_get_proto_info() with passthru: too-small max_request_packet_size. */
+	{
+		struct ec_response_get_protocol_info *data;
+
+		mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->max_request_packet_size = sizeof(struct ec_host_request);
+	}
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_passthru, 0);
+}
+
 static void cros_ec_proto_test_query_all_fallback_v3_return_error(struct kunit *test)
 {
 	struct cros_ec_proto_test_priv *priv = test->priv;
@@ -869,10 +1068,11 @@ static void cros_ec_proto_test_query_all_no_mkbp(struct kunit *test)
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -962,10 +1162,11 @@ static void cros_ec_proto_test_query_all_no_mkbp_return_error(struct kunit *test
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1050,10 +1251,11 @@ static void cros_ec_proto_test_query_all_no_mkbp_return0(struct kunit *test)
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1139,10 +1341,11 @@ static void cros_ec_proto_test_query_all_no_mkbp_invalid_param(struct kunit *tes
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1227,10 +1430,11 @@ static void cros_ec_proto_test_query_all_no_host_sleep(struct kunit *test)
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1333,10 +1537,11 @@ static void cros_ec_proto_test_query_all_no_host_sleep_return0(struct kunit *tes
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1441,10 +1646,11 @@ static void cros_ec_proto_test_query_all_no_host_sleep_return_error(struct kunit
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1542,10 +1748,11 @@ static void cros_ec_proto_test_query_all_default_wake_mask_return_error(struct k
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1669,10 +1876,11 @@ static void cros_ec_proto_test_query_all_default_wake_mask_return0(struct kunit
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -3105,6 +3313,12 @@ static struct kunit_case cros_ec_proto_test_cases[] = {
 	KUNIT_CASE(cros_ec_proto_test_query_all_normal),
 	KUNIT_CASE(cros_ec_proto_test_query_all_no_pd_return_error),
 	KUNIT_CASE(cros_ec_proto_test_query_all_no_pd_return0),
+	KUNIT_CASE(cros_ec_proto_test_query_all_short_proto_info),
+	KUNIT_CASE(cros_ec_proto_test_query_all_invalid_max_request),
+	KUNIT_CASE(cros_ec_proto_test_query_all_invalid_max_response),
+	KUNIT_CASE(cros_ec_proto_test_query_all_invalid_proto_versions),
+	KUNIT_CASE(cros_ec_proto_test_query_all_short_pd_proto_info),
+	KUNIT_CASE(cros_ec_proto_test_query_all_invalid_pd_proto_info),
 	KUNIT_CASE(cros_ec_proto_test_query_all_fallback_v3_return_error),
 	KUNIT_CASE(cros_ec_proto_test_query_all_fallback_v3_return0),
 	KUNIT_CASE(cros_ec_proto_test_query_all_no_fallback_registered),
-- 
2.98.0.rc2.307.g244b56dba8-goog


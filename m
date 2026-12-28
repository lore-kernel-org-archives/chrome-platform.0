Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429064;
	b=QKN+IbiqU7xmXqslOY9YktkeE4tZqDs4GaXHHK8n/G9h9WgzK3l4MJlVdU5m3InzxW9+
	 ZeZtgbCpRx8K+YxzR+nuEmVwzzHFfYU5kBMNP21qJ5GQPqm/1ntxXyjh83EKquL9jTCrx
	 NWfxXbMjoS67Nr4n6EVSxjtKnDW3RHb+vYzMXBBukANH1XWFHmzQoUw4BRIuxXE611QlZ
	 TYrOBv7omCAvlFEET5NAO52UK4BfZOeOvHJ88ubTMUGnVUsBxfwCngxepIXT1Il+0vIxI
	 5eSp3oRtfAK5MLaqZvgA40+cdTZ5zCWTXqN91HP4ep0jw4CuHip24APWm+gtOY1VRag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429064;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XdJVaQAIZHt6hJnHgH8Ynr8jwIXDPZ6Pgzv9nLjyBmM=;
	b=kScLTZiPmRLldl2nMh3710bMTehdXrqpa9ouWGXkOrUEbV5XiYV+8pri1qYBweWkXKLe
	 jZlZgsGEFyct+Ah63iTE9AQwYcA1MagPxYG0qYHwp2sTMCkwgaaJY/Gr3RHilvc+5+Izn
	 INvYfVizPVwezSoYTk1/GwX6VBsKQr2chz6OK1Tb6d6jXxEOCJWgZjpxAWIpTu4+dMVlD
	 8AJPHBHNgw4BcUNpkjjtEYBgvschWsJnieo0um9Su0KIc6LZXpRG04XMsXwkQwxs+f48f
	 nohbxGFUnin9I8SeWxwWK3pFjz4U2xDGhw7foM8EhFyvSndUxejJuqnzzRmRCDApciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YBMXnpCU;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B96E606A31F
	for <chrome-platform@lists.linux.dev>; Mon, 28 Dec 2026 03:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B96E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YBMXnpCU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798429053; bh=XdJVaQAIZHt6hJnHgH8Ynr8jwIXDPZ6Pgzv9nLjyBmM=;
	h=From:To:Cc:Subject:Date;
	b=YBMXnpCUVewSLEnE+BEerI+BE6E2VilLVlOKZxNZZtUGCR6fThP5rxydY+QvMB5l6
	 noGnmTujiiaPNUQpjRDbkWh2sZUTBR6m6H+yujiK8cWH6IgRxg9UaXWFVBvDtnuNZP
	 7Wr22AaTDZ5uFyOQiUpZJkIA5XZUtFMM+OU9k8Pw=
Received: from localhost.localdomain ([157.119.172.167])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 95E090B3; Mon, 28 Dec 2026 11:37:30 +0800
X-QQ-mid: xmsmtpt1798429050tv5b3ayo0
Message-ID: <tencent_368F1916E8D311B3DDEB4FCC6F2157CADC06@qq.com>
X-QQ-XMAILINFO: Mg/13mbJq/RunIoe9hhgaMJ98RiLwSHubD3Hjz/7yW/zZVm3KNMgnCGBUCf/yZ
	 v4fD5bg9Vc+zjF1mGFUJikOJn6xEEJIdt4Ho/bDaDbjkAtk3OYDH9l6tspyUQ9brXl47OCznaBxt
	 dHdlTQou4XW89z662qu85xfUZlvtDhrX6s4rcT1hpE6m6Ac1hLjr7AdQ2OfeWF1AeCdCdrgnUdcf
	 2zpe5axBGSO1vMJu4vdrGuGqI7oXUjH1ABGCLBNbAp0aiIGBY43qKLdyQH7LSHQwyoeDZzA4D6Iu
	 1Na7skXbtJbmRs4BAX+URnxTlYb+GKNeyGbdEov8I/Hjcw0gM8z7b5h7Lw5g8enkDSJem3kfVHof
	 L9qbFpDlzETK2hiuS8/PYXWDV8eWtZ/ClcMEVWx19BSDgp1O365MyvcQg5K/GRwggtu1Xap3poJo
	 arvHv0Ar5D0NK+IbKVoNzrCkKEcTz0Tro/XWFDeiMO6tDAvUtzzOJdoda2ZUPuGn3U5TpnUhWhUC
	 Wof4UJCnV05YRo80qbbFJITXIHbkKbeBVP4H5JGd6QGJqpq14MA4Fw+IiZouGFLCVOBCiZXxZSfA
	 tF4uG3Dr5EdJw4EPBCsHJKTzIL5yvyzUxgpCyvKhLiNDXFUxb9rJG4fhGcVL2CMtHdTCzV3pNO8/
	 LLAU8PNqvpj87eeQ9bePvJs62jpUpjbj8qoACOyj9ZaPWyDqfpiRxdUO4lGdLAlqGF5NTTxVVq0d
	 6ihw+3QBeVxX3EEFKKKLiEsb2/+SzFm7V3CB49xpspMIi2ABVpN4K4pJ3N6OgdITLjag/oQHyFWb
	 SzELf14KJeTvZJPdXQ0LE4pUHNnqcryfFwamyDQSDZmL9D7x097ldriN6hLEQ3enZzDm27nDS7Oj
	 rW8/0VM1/DeDE9dC+YmIzfXDaA5rjpK1TcY1Ki0KZphV56vTZl9Fy0cLf6q/3eu0n7WXylU2eoyM
	 aZHE8owhNmaQ6Ngo0HzLvIIAqWXXaEgiUG5g/Rs43Olf+kjIFPVDpJyzPLBIAYk3MKYB1e/Gra5g
	 0ZlJ9AGQsOxYNEGN2QYdlTCmj+eCxS045LIMv8ylQV4WqfidjxQAEl9da4W0Z6zS3bjSKAtf6IhF
	 3TPh9+WUe+9MxGuV0=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Xianzhao Yang <xzyangplus@qq.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	linux-media@vger.kernel.org,
	chrome-platform@lists.linux.dev,
	Xianzhao Yang <xzyangplus@qq.com>
Subject: [PATCH] media: platform: cros-ec: Add Kench to the match table
Date: Mon, 28 Dec 2026 11:37:29 +0800
X-OQ-MSGID: <20261228033729.124115-1-xzyangplus@qq.com>
X-Mailer: git-send-email 2.25.1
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

The Google Kench (HP Chromebox G2) uses the same HDMI CEC wiring as the
Google Fizz, with the EC CEC port connected to DDI-B ("Port B"). Add a
DMI match entry for it so the cros-ec-cec driver binds and registers the
CEC adapter.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222463
Signed-off-by: Xianzhao Yang <xzyangplus@qq.com>
---
 drivers/media/cec/platform/cros-ec/cros-ec-cec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/cec/platform/cros-ec/cros-ec-cec.c b/drivers/media/cec/platform/cros-ec/cros-ec-cec.c
index aa517950c..eb8cb9aee 100644
--- a/drivers/media/cec/platform/cros-ec/cros-ec-cec.c
+++ b/drivers/media/cec/platform/cros-ec/cros-ec-cec.c
@@ -339,6 +339,8 @@ static const struct cec_dmi_match cec_dmi_match_table[] = {
 	{ "Google", "Moxoe", "0000:00:02.0", port_b_conns },
 	/* Google Dirkson */
 	{ "Google", "Dirkson", "0000:00:02.0", port_ab_conns },
+	/* Google Kench */
+	{ "Google", "Kench", "0000:00:02.0", port_b_conns },
 };
 
 static struct device *cros_ec_cec_find_hdmi_dev(struct device *dev,
-- 
2.25.1


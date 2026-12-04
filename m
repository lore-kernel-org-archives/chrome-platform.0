Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358092;
	b=YLBSwpqnlbpOFDWWc+xqPtP9G8RgNTukj+e0KIBCrfOSn7QCRYD/8Be2BbEDnvzV+QQN
	 3Z9fJ/atewB+E4xuH3ElhZT6BDHvsHsiVWIpybU+8J99BgjB8DirNKSo6fmz3XGl9XQhb
	 +9B5QCaIZjM1+2m96ktZw79tW6kB6UdNJg2TCBnNWErkd0qSDOi5qitkYGmTRQ5WHvb2T
	 AcQx9WEDoXwoEA4qexNMqlHYIbG0swvRP0RJf3wHOGp5wui9P/L2UzYwsFq1gU5kB9Xog
	 AQDmSjN7ZAmj+dOS/hLpx3fIzYJFWuUYhjXwbJNsvlgL+PSJdEFsJ+E37fn1avbiEiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358092;
	h=DMARC-Filter:DKIM-Signature:Date:Received:X-Lms-Return-Path:
	 Content-Transfer-Encoding:In-Reply-To:Cc:Message-Id:Mime-Version:
	 References:From:Content-Type:X-Original-From:Subject:X-Mailer:To;
	bh=X0h4cqWlQKtt/R+CllOoW4oGRKHsh4atCB5ekOm2nBs=;
	b=tZh5EXSCvfcvOjb3nqmaQG5MDXt1VcHQmgNLw+DaTasP1uJIjYvwaGW/qxDdWpJMhDvB
	 y46G5iisFAJEno0zOlTbOwD1jJzgNPDmU1aCOJAeDBaWTRnOMcrCzmTLfEk9G3Wcg3UOk
	 qrXF6kGI7l1Qau3Nd4ae3yC7pJikRG2xC3C9bhy3LorIc72lVtQjoBPB7ngXclzvGxhrL
	 NUuqKz2c/4gPT12iU+VTmzaBi8hQCI3gNxUFZrBDY1ZfhZE3HMoYRL8wGDtccxCAWF/Zj
	 /o7y/3s1wuNz2UlZuRWRF6a9/Kut8SMkiR63UP1StnIzYebajWB8RnDQdMdSW1mTi8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=2Q1GwL0u;
	arc=none smtp.remote-ip=209.127.231.28
Received: from va-2-28.ptr.blmpb.com (va-2-28.ptr.blmpb.com [209.127.231.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F201606A68E
	for <chrome-platform@lists.linux.dev>; Fri,  4 Dec 2026 04:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F201606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=2Q1GwL0u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358085;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=X0h4cqWlQKtt/R+CllOoW4oGRKHsh4atCB5ekOm2nBs=;
 b=2Q1GwL0uwbU8sINFOnlqXLlzdYWI5WNoaWjpHSH5fVc6qSxp3afi6S0poVDt4yi+M5fJxQ
 ne6H8GpG6Aj4dEGZ2CnzUfffaRPBRhjfIW4KIRSmOfkjDeuVD+fqDqOH6BCDuOTrmKpsMC
 BD33NlBJNm9Y+7HpiM3QFu+zOohUt8YRaQI3rB8ng2idFSXIXfYBTI+lCcKFXX9aFQ+KOo
 5gJcxUqx2mBXS4FZPVTHRWxNyBLvyUB5wxNqfES6RgFi/VH4xn3qgkKLTMYpx0NGQf79Fv
 8ixObc62kIis/kQcWdrEoEhLpTlBHVejiLlGaRCEcb5eNassYPDyMIw88h79Mw==
Date: Fri,  4 Dec 2026 12:21:00 +0800
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:23 +0800
X-Lms-Return-Path: <lba+26b123fc3+2684cc+lists.linux.dev+yang.wang@deepcomputing.io>
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Cc: "Benson Leung" <bleung@chromium.org>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, 
	"Guenter Roeck" <groeck@chromium.org>, <chrome-platform@lists.linux.dev>
Message-Id: <20261204042112.2985112-3-yang.wang@deepcomputing.io>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Subject: [PATCH v2 02/13] platform/chrome: Extract LPC-style EC protocol helpers
X-Mailer: git-send-email 2.43.0
To: <linux-kernel@vger.kernel.org>

Move response polling, v2/v3 host commands and readmem into shared
helpers. Keep LPC ACPI/DMI/MEC enumeration and hardware byte access
in the LPC driver. Use a static byte-access table and pass the device
specific memory-map base to the shared readmem helper.
Link the helpers into the existing cros-ec-proto module so LPC
keeps its existing module filename and protocol dependency.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 drivers/platform/chrome/Kconfig             |   6 +
 drivers/platform/chrome/Makefile            |   3 +-
 drivers/platform/chrome/cros_ec_lpc.c       | 239 ++-----------------
 drivers/platform/chrome/cros_ec_lpc_proto.c | 245 ++++++++++++++++++++
 drivers/platform/chrome/cros_ec_lpc_proto.h |  32 +++
 5 files changed, 309 insertions(+), 216 deletions(-)
 create mode 100644 drivers/platform/chrome/cros_ec_lpc_proto.c
 create mode 100644 drivers/platform/chrome/cros_ec_lpc_proto.h

diff --git a/drivers/platform/chrome/Kconfig b/drivers/platform/chrome/Kconfig
index ca2e8442026e..2c11eb4ec95d 100644
--- a/drivers/platform/chrome/Kconfig
+++ b/drivers/platform/chrome/Kconfig
@@ -140,10 +140,16 @@ config CROS_EC_UART
 	  To compile this driver as a module, choose M here: the
 	  module will be called cros_ec_uart.
 
+config CROS_EC_LPC_PROTO
+	bool
+	help
+	  Include the LPC-style host command helpers in cros-ec-proto.
+
 config CROS_EC_LPC
 	tristate "ChromeOS Embedded Controller (LPC)"
 	depends on CROS_EC && ACPI && (X86 || COMPILE_TEST)
 	depends on HAS_IOPORT
+	select CROS_EC_LPC_PROTO
 	help
 	  If you say Y here, you get support for talking to the ChromeOS EC
 	  over an LPC bus, including the LPC Microchip EC (MEC) variant.
diff --git a/drivers/platform/chrome/Makefile b/drivers/platform/chrome/Makefile
index b981a1bb5bd8..00d3d9fba1e0 100644
--- a/drivers/platform/chrome/Makefile
+++ b/drivers/platform/chrome/Makefile
@@ -25,7 +25,8 @@ endif
 obj-$(CONFIG_CROS_EC_TYPEC)		+= cros-ec-typec.o
 
 obj-$(CONFIG_CROS_EC_LPC)		+= cros_ec_lpcs.o
-cros-ec-proto-objs			:= cros_ec_proto.o cros_ec_trace.o
+cros-ec-proto-y				:= cros_ec_proto.o cros_ec_trace.o
+cros-ec-proto-$(CONFIG_CROS_EC_LPC_PROTO)	+= cros_ec_lpc_proto.o
 obj-$(CONFIG_CROS_EC_PROTO)		+= cros-ec-proto.o
 obj-$(CONFIG_CROS_KBD_LED_BACKLIGHT)	+= cros_kbd_led_backlight.o
 obj-$(CONFIG_CROS_EC_CHARDEV)		+= cros_ec_chardev.o
diff --git a/drivers/platform/chrome/cros_ec_lpc.c b/drivers/platform/chrome/cros_ec_lpc.c
index 4ddd3ca0effa..08b635abbd13 100644
--- a/drivers/platform/chrome/cros_ec_lpc.c
+++ b/drivers/platform/chrome/cros_ec_lpc.c
@@ -27,6 +27,7 @@
 
 #include "cros_ec.h"
 #include "cros_ec_lpc_mec.h"
+#include "cros_ec_lpc_proto.h"
 
 #define DRV_NAME "cros_ec_lpcs"
 #define ACPI_DRV_NAME "GOOG0004"
@@ -206,239 +207,47 @@ static int cros_ec_lpc_direct_write(struct cros_ec_lpc *ec_lpc, unsigned int off
 	return sum;
 }
 
-static int ec_response_timed_out(struct cros_ec_lpc *ec_lpc)
+static int cros_ec_lpc_read(struct cros_ec_device *ec, unsigned int offset,
+			    unsigned int length, u8 *dest)
 {
-	unsigned long one_second = jiffies + HZ;
-	u8 data;
-	int ret;
-
-	usleep_range(200, 300);
-	do {
-		ret = ec_lpc->read(ec_lpc, EC_LPC_ADDR_HOST_CMD, 1, &data);
-		if (ret < 0)
-			return ret;
-		if (!(data & EC_LPC_STATUS_BUSY_MASK))
-			return 0;
-		usleep_range(100, 200);
-	} while (time_before(jiffies, one_second));
+	struct cros_ec_lpc *ec_lpc = ec->priv;
 
-	return 1;
+	return ec_lpc->read(ec_lpc, offset, length, dest);
 }
 
-static int cros_ec_pkt_xfer_lpc(struct cros_ec_device *ec,
-				struct cros_ec_command *msg)
+static int cros_ec_lpc_write(struct cros_ec_device *ec, unsigned int offset,
+			     unsigned int length, const u8 *src)
 {
 	struct cros_ec_lpc *ec_lpc = ec->priv;
-	struct ec_host_response response;
-	u8 sum;
-	int ret = 0;
-	u8 *dout;
-
-	ret = cros_ec_prepare_tx(ec, msg);
-	if (ret < 0)
-		goto done;
-
-	/* Write buffer */
-	ret = ec_lpc->write(ec_lpc, EC_LPC_ADDR_HOST_PACKET, ret, ec->dout);
-	if (ret < 0)
-		goto done;
-
-	/* Here we go */
-	sum = EC_COMMAND_PROTOCOL_3;
-	ret = ec_lpc->write(ec_lpc, EC_LPC_ADDR_HOST_CMD, 1, &sum);
-	if (ret < 0)
-		goto done;
-
-	ret = ec_response_timed_out(ec_lpc);
-	if (ret < 0)
-		goto done;
-	if (ret) {
-		dev_warn(ec->dev, "EC response timed out\n");
-		ret = -EIO;
-		goto done;
-	}
-
-	/* Check result */
-	ret = ec_lpc->read(ec_lpc, EC_LPC_ADDR_HOST_DATA, 1, &sum);
-	if (ret < 0)
-		goto done;
-	msg->result = ret;
-	ret = cros_ec_check_result(ec, msg);
-	if (ret)
-		goto done;
-
-	/* Read back response */
-	dout = (u8 *)&response;
-	ret = ec_lpc->read(ec_lpc, EC_LPC_ADDR_HOST_PACKET, sizeof(response),
-				   dout);
-	if (ret < 0)
-		goto done;
-	sum = ret;
 
-	msg->result = response.result;
-
-	if (response.data_len > msg->insize) {
-		dev_err(ec->dev,
-			"packet too long (%d bytes, expected %d)",
-			response.data_len, msg->insize);
-		ret = -EMSGSIZE;
-		goto done;
-	}
+	return ec_lpc->write(ec_lpc, offset, length, src);
+}
 
-	/* Read response and process checksum */
-	ret = ec_lpc->read(ec_lpc, EC_LPC_ADDR_HOST_PACKET +
-				   sizeof(response), response.data_len,
-				   msg->data);
-	if (ret < 0)
-		goto done;
-	sum += ret;
-
-	if (sum) {
-		dev_err(ec->dev,
-			"bad packet checksum %02x\n",
-			response.checksum);
-		ret = -EBADMSG;
-		goto done;
-	}
+static const struct cros_ec_lpc_io cros_ec_lpc_io = {
+	.read = cros_ec_lpc_read,
+	.write = cros_ec_lpc_write,
+};
 
-	/* Return actual amount of data received */
-	ret = response.data_len;
-done:
-	return ret;
+static int cros_ec_pkt_xfer_lpc(struct cros_ec_device *ec,
+				struct cros_ec_command *msg)
+{
+	return cros_ec_lpc_pkt_xfer(ec, &cros_ec_lpc_io, msg);
 }
 
 static int cros_ec_cmd_xfer_lpc(struct cros_ec_device *ec,
 				struct cros_ec_command *msg)
 {
-	struct cros_ec_lpc *ec_lpc = ec->priv;
-	struct ec_lpc_host_args args;
-	u8 sum;
-	int ret = 0;
-
-	if (msg->outsize > EC_PROTO2_MAX_PARAM_SIZE ||
-	    msg->insize > EC_PROTO2_MAX_PARAM_SIZE) {
-		dev_err(ec->dev,
-			"invalid buffer sizes (out %d, in %d)\n",
-			msg->outsize, msg->insize);
-		return -EINVAL;
-	}
-
-	/* Now actually send the command to the EC and get the result */
-	args.flags = EC_HOST_ARGS_FLAG_FROM_HOST;
-	args.command_version = msg->version;
-	args.data_size = msg->outsize;
-
-	/* Initialize checksum */
-	sum = msg->command + args.flags + args.command_version + args.data_size;
-
-	/* Copy data and update checksum */
-	ret = ec_lpc->write(ec_lpc, EC_LPC_ADDR_HOST_PARAM, msg->outsize,
-				    msg->data);
-	if (ret < 0)
-		goto done;
-	sum += ret;
-
-	/* Finalize checksum and write args */
-	args.checksum = sum;
-	ret = ec_lpc->write(ec_lpc, EC_LPC_ADDR_HOST_ARGS, sizeof(args),
-				    (u8 *)&args);
-	if (ret < 0)
-		goto done;
-
-	/* Here we go */
-	sum = msg->command;
-	ret = ec_lpc->write(ec_lpc, EC_LPC_ADDR_HOST_CMD, 1, &sum);
-	if (ret < 0)
-		goto done;
-
-	ret = ec_response_timed_out(ec_lpc);
-	if (ret < 0)
-		goto done;
-	if (ret) {
-		dev_warn(ec->dev, "EC response timed out\n");
-		ret = -EIO;
-		goto done;
-	}
-
-	/* Check result */
-	ret = ec_lpc->read(ec_lpc, EC_LPC_ADDR_HOST_DATA, 1, &sum);
-	if (ret < 0)
-		goto done;
-	msg->result = ret;
-	ret = cros_ec_check_result(ec, msg);
-	if (ret)
-		goto done;
-
-	/* Read back args */
-	ret = ec_lpc->read(ec_lpc, EC_LPC_ADDR_HOST_ARGS, sizeof(args), (u8 *)&args);
-	if (ret < 0)
-		goto done;
-
-	if (args.data_size > msg->insize) {
-		dev_err(ec->dev,
-			"packet too long (%d bytes, expected %d)",
-			args.data_size, msg->insize);
-		ret = -ENOSPC;
-		goto done;
-	}
-
-	/* Start calculating response checksum */
-	sum = msg->command + args.flags + args.command_version + args.data_size;
-
-	/* Read response and update checksum */
-	ret = ec_lpc->read(ec_lpc, EC_LPC_ADDR_HOST_PARAM, args.data_size,
-				   msg->data);
-	if (ret < 0)
-		goto done;
-	sum += ret;
-
-	/* Verify checksum */
-	if (args.checksum != sum) {
-		dev_err(ec->dev,
-			"bad packet checksum, expected %02x, got %02x\n",
-			args.checksum, sum);
-		ret = -EBADMSG;
-		goto done;
-	}
-
-	/* Return actual amount of data received */
-	ret = args.data_size;
-done:
-	return ret;
+	return cros_ec_lpc_cmd_xfer(ec, &cros_ec_lpc_io, msg);
 }
 
-/* Returns num bytes read, or negative on error. Doesn't need locking. */
-static int cros_ec_lpc_readmem(struct cros_ec_device *ec, unsigned int offset,
-			       unsigned int bytes, void *dest)
+static int cros_ec_cmd_readmem_lpc(struct cros_ec_device *ec,
+				   unsigned int offset, unsigned int bytes,
+				   void *dest)
 {
 	struct cros_ec_lpc *ec_lpc = ec->priv;
-	int i = offset;
-	char *s = dest;
-	int cnt = 0;
-	int ret;
-
-	if (offset >= EC_MEMMAP_SIZE || bytes > EC_MEMMAP_SIZE - offset)
-		return -EINVAL;
-
-	/* fixed length */
-	if (bytes) {
-		ret = ec_lpc->read(ec_lpc, ec_lpc->mmio_memory_base + offset, bytes, s);
-		if (ret < 0)
-			return ret;
-		return bytes;
-	}
-
-	/* string */
-	for (; i < EC_MEMMAP_SIZE; i++, s++) {
-		ret = ec_lpc->read(ec_lpc, ec_lpc->mmio_memory_base + i, 1, s);
-		if (ret < 0)
-			return ret;
-		cnt++;
-		if (!*s)
-			break;
-	}
 
-	return cnt;
+	return cros_ec_lpc_readmem(ec, &cros_ec_lpc_io, ec_lpc->mmio_memory_base,
+				   offset, bytes, dest);
 }
 
 static void cros_ec_lpc_acpi_notify(acpi_handle device, u32 value, void *data)
@@ -645,7 +454,7 @@ static int cros_ec_lpc_probe(struct platform_device *pdev)
 	ec_dev->phys_name = dev_name(dev);
 	ec_dev->cmd_xfer = cros_ec_cmd_xfer_lpc;
 	ec_dev->pkt_xfer = cros_ec_pkt_xfer_lpc;
-	ec_dev->cmd_readmem = cros_ec_lpc_readmem;
+	ec_dev->cmd_readmem = cros_ec_cmd_readmem_lpc;
 	ec_dev->priv = ec_lpc;
 
 	/*
diff --git a/drivers/platform/chrome/cros_ec_lpc_proto.c b/drivers/platform/chrome/cros_ec_lpc_proto.c
new file mode 100644
index 000000000000..1dfc32a6ecd7
--- /dev/null
+++ b/drivers/platform/chrome/cros_ec_lpc_proto.c
@@ -0,0 +1,245 @@
+// SPDX-License-Identifier: GPL-2.0
+// LPC-style host command protocol for ChromeOS Embedded Controllers.
+// Copyright (C) 2012-2015 Google, Inc
+
+#include <linux/delay.h>
+#include <linux/jiffies.h>
+#include <linux/export.h>
+#include <linux/platform_data/cros_ec_commands.h>
+#include <linux/platform_data/cros_ec_proto.h>
+
+#include "cros_ec_lpc_proto.h"
+
+static int ec_response_timed_out(struct cros_ec_device *ec,
+				 const struct cros_ec_lpc_io *io)
+{
+	unsigned long one_second = jiffies + HZ;
+	u8 data;
+	int ret;
+
+	usleep_range(200, 300);
+	do {
+		ret = io->read(ec, EC_LPC_ADDR_HOST_CMD, 1, &data);
+		if (ret < 0)
+			return ret;
+		if (!(data & EC_LPC_STATUS_BUSY_MASK))
+			return 0;
+		usleep_range(100, 200);
+	} while (time_before(jiffies, one_second));
+
+	return 1;
+}
+
+int cros_ec_lpc_pkt_xfer(struct cros_ec_device *ec,
+			 const struct cros_ec_lpc_io *io,
+			 struct cros_ec_command *msg)
+{
+	struct ec_host_response response;
+	u8 sum;
+	int ret = 0;
+	u8 *dout;
+
+	ret = cros_ec_prepare_tx(ec, msg);
+	if (ret < 0)
+		goto done;
+
+	/* Write buffer */
+	ret = io->write(ec, EC_LPC_ADDR_HOST_PACKET, ret, ec->dout);
+	if (ret < 0)
+		goto done;
+
+	/* Here we go */
+	sum = EC_COMMAND_PROTOCOL_3;
+	ret = io->write(ec, EC_LPC_ADDR_HOST_CMD, 1, &sum);
+	if (ret < 0)
+		goto done;
+
+	ret = ec_response_timed_out(ec, io);
+	if (ret < 0)
+		goto done;
+	if (ret) {
+		dev_warn(ec->dev, "EC response timed out\n");
+		ret = -EIO;
+		goto done;
+	}
+
+	/* Check result */
+	ret = io->read(ec, EC_LPC_ADDR_HOST_DATA, 1, &sum);
+	if (ret < 0)
+		goto done;
+	msg->result = ret;
+	ret = cros_ec_check_result(ec, msg);
+	if (ret)
+		goto done;
+
+	/* Read back response */
+	dout = (u8 *)&response;
+	ret = io->read(ec, EC_LPC_ADDR_HOST_PACKET, sizeof(response), dout);
+	if (ret < 0)
+		goto done;
+	sum = ret;
+
+	msg->result = response.result;
+
+	if (response.data_len > msg->insize) {
+		dev_err(ec->dev,
+			"packet too long (%d bytes, expected %d)",
+			response.data_len, msg->insize);
+		ret = -EMSGSIZE;
+		goto done;
+	}
+
+	/* Read response and process checksum */
+	ret = io->read(ec, EC_LPC_ADDR_HOST_PACKET + sizeof(response),
+		       response.data_len, msg->data);
+	if (ret < 0)
+		goto done;
+	sum += ret;
+
+	if (sum) {
+		dev_err(ec->dev,
+			"bad packet checksum %02x\n",
+			response.checksum);
+		ret = -EBADMSG;
+		goto done;
+	}
+
+	/* Return actual amount of data received */
+	ret = response.data_len;
+done:
+	return ret;
+}
+EXPORT_SYMBOL_GPL(cros_ec_lpc_pkt_xfer);
+
+int cros_ec_lpc_cmd_xfer(struct cros_ec_device *ec,
+			 const struct cros_ec_lpc_io *io,
+			 struct cros_ec_command *msg)
+{
+	struct ec_lpc_host_args args;
+	u8 sum;
+	int ret = 0;
+
+	if (msg->outsize > EC_PROTO2_MAX_PARAM_SIZE ||
+	    msg->insize > EC_PROTO2_MAX_PARAM_SIZE) {
+		dev_err(ec->dev,
+			"invalid buffer sizes (out %d, in %d)\n",
+			msg->outsize, msg->insize);
+		return -EINVAL;
+	}
+
+	/* Now actually send the command to the EC and get the result */
+	args.flags = EC_HOST_ARGS_FLAG_FROM_HOST;
+	args.command_version = msg->version;
+	args.data_size = msg->outsize;
+
+	/* Initialize checksum */
+	sum = msg->command + args.flags + args.command_version + args.data_size;
+
+	/* Copy data and update checksum */
+	ret = io->write(ec, EC_LPC_ADDR_HOST_PARAM, msg->outsize, msg->data);
+	if (ret < 0)
+		goto done;
+	sum += ret;
+
+	/* Finalize checksum and write args */
+	args.checksum = sum;
+	ret = io->write(ec, EC_LPC_ADDR_HOST_ARGS, sizeof(args), (u8 *)&args);
+	if (ret < 0)
+		goto done;
+
+	/* Here we go */
+	sum = msg->command;
+	ret = io->write(ec, EC_LPC_ADDR_HOST_CMD, 1, &sum);
+	if (ret < 0)
+		goto done;
+
+	ret = ec_response_timed_out(ec, io);
+	if (ret < 0)
+		goto done;
+	if (ret) {
+		dev_warn(ec->dev, "EC response timed out\n");
+		ret = -EIO;
+		goto done;
+	}
+
+	/* Check result */
+	ret = io->read(ec, EC_LPC_ADDR_HOST_DATA, 1, &sum);
+	if (ret < 0)
+		goto done;
+	msg->result = ret;
+	ret = cros_ec_check_result(ec, msg);
+	if (ret)
+		goto done;
+
+	/* Read back args */
+	ret = io->read(ec, EC_LPC_ADDR_HOST_ARGS, sizeof(args), (u8 *)&args);
+	if (ret < 0)
+		goto done;
+
+	if (args.data_size > msg->insize) {
+		dev_err(ec->dev,
+			"packet too long (%d bytes, expected %d)",
+			args.data_size, msg->insize);
+		ret = -ENOSPC;
+		goto done;
+	}
+
+	/* Start calculating response checksum */
+	sum = msg->command + args.flags + args.command_version + args.data_size;
+
+	/* Read response and update checksum */
+	ret = io->read(ec, EC_LPC_ADDR_HOST_PARAM, args.data_size, msg->data);
+	if (ret < 0)
+		goto done;
+	sum += ret;
+
+	/* Verify checksum */
+	if (args.checksum != sum) {
+		dev_err(ec->dev,
+			"bad packet checksum, expected %02x, got %02x\n",
+			args.checksum, sum);
+		ret = -EBADMSG;
+		goto done;
+	}
+
+	/* Return actual amount of data received */
+	ret = args.data_size;
+done:
+	return ret;
+}
+EXPORT_SYMBOL_GPL(cros_ec_lpc_cmd_xfer);
+
+/* Returns num bytes read, or negative on error. Doesn't need locking. */
+int cros_ec_lpc_readmem(struct cros_ec_device *ec,
+			const struct cros_ec_lpc_io *io, unsigned int memmap_base,
+			unsigned int offset, unsigned int bytes, void *dest)
+{
+	int i = offset;
+	char *s = dest;
+	int cnt = 0;
+	int ret;
+
+	if (offset >= EC_MEMMAP_SIZE || bytes > EC_MEMMAP_SIZE - offset)
+		return -EINVAL;
+
+	/* fixed length */
+	if (bytes) {
+		ret = io->read(ec, memmap_base + offset, bytes, s);
+		if (ret < 0)
+			return ret;
+		return bytes;
+	}
+
+	/* string */
+	for (; i < EC_MEMMAP_SIZE; i++, s++) {
+		ret = io->read(ec, memmap_base + i, 1, s);
+		if (ret < 0)
+			return ret;
+		cnt++;
+		if (!*s)
+			break;
+	}
+
+	return cnt;
+}
+EXPORT_SYMBOL_GPL(cros_ec_lpc_readmem);
diff --git a/drivers/platform/chrome/cros_ec_lpc_proto.h b/drivers/platform/chrome/cros_ec_lpc_proto.h
new file mode 100644
index 000000000000..7f884ffe823a
--- /dev/null
+++ b/drivers/platform/chrome/cros_ec_lpc_proto.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __CROS_EC_LPC_PROTO_H
+#define __CROS_EC_LPC_PROTO_H
+
+#include <linux/types.h>
+
+struct cros_ec_device;
+struct cros_ec_command;
+
+/**
+ * struct cros_ec_lpc_io - byte access to an LPC-style EC interface
+ * @read: Read bytes, returning their checksum or a negative error.
+ * @write: Write bytes, returning their checksum or a negative error.
+ */
+struct cros_ec_lpc_io {
+	int (*read)(struct cros_ec_device *ec, unsigned int offset,
+		    unsigned int length, u8 *dest);
+	int (*write)(struct cros_ec_device *ec, unsigned int offset,
+		     unsigned int length, const u8 *src);
+};
+
+int cros_ec_lpc_pkt_xfer(struct cros_ec_device *ec,
+			 const struct cros_ec_lpc_io *io,
+			 struct cros_ec_command *msg);
+int cros_ec_lpc_cmd_xfer(struct cros_ec_device *ec,
+			 const struct cros_ec_lpc_io *io,
+			 struct cros_ec_command *msg);
+int cros_ec_lpc_readmem(struct cros_ec_device *ec,
+			const struct cros_ec_lpc_io *io, unsigned int memmap_base,
+			unsigned int offset, unsigned int bytes, void *dest);
+
+#endif /* __CROS_EC_LPC_PROTO_H */
-- 
2.43.0

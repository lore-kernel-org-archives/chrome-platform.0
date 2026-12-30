Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651887;
	b=bYyXWuup0jn0BvqkrwMCYQnyghsUALIquFN/692H54BllcAsLS6M9G2WdHHmli+r137B
	 gJv6CPNoOQLBnZ+t/qn+67t4rojNv9OiqLk2TYsqdkK1E73s9WE6LbHO4m8uVq+va/LGV
	 MMRmaWpfxAOR9k+k2kBVjjmRuNFsauDM+Aaf/NEespm6+NYEx1nVj6apklIHA0KFwmiQl
	 +Un2+FbolAHkCkubgbGynocBRQv7EmQ/A12tw/C+Uo81oX9oxntJhqMjx+5RC1NK/AdW+
	 AAdms7thSG/V7fWoo5bq6NS++yC14bT0jMYvJjvPEW7qCEg4/ffdT9cyvatS8y2BYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ib4jWz8UCFndeI45E6bq1sB1kFtXBuNi+dY7qAYzU54=;
	b=OAOGHVdtwIPX+aIK8hNeQepSepNoZHtHvIKhgcMZJX4Ek4pQ7wkGW7o0chWvvIK76g27
	 7+97Dw2fVssvgpY+85E8Wa2YHJwfaxmjMy8DuIi6ajschPT5VvmVt2o0carL3hk75AQRq
	 CNo7QL6iklDZeupvdpxCvy5JgWfRQ5G+lWgFnYohejohFVEnXUHNv9GE+t+SzFjgYYm9+
	 aYQ1RWXkggdfJjFtvUl+ki4hgVDGoBkH6xEdrOIZK3XP1HQZ1coqLIAIuSFFMzzGllJ+5
	 /o1fDMMFQawaQiQ7KIrRUbRyc6GsVHBc6JnLY13U1qRYHe3y8bjWyZUKIzNAJGJfukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtC6Ko2+;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7807E606A31F
	for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 17:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7807E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtC6Ko2+
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-868794f0d31so852926a34.3
        for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 09:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651886; x=1799256686; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib4jWz8UCFndeI45E6bq1sB1kFtXBuNi+dY7qAYzU54=;
        b=xtC6Ko2+L20SEZ/P4cJp33Lz8ULrqh3oviD8zuAqUBmDoEq+u6RF7YHXWs/hP/L1/S
         KaAIiKLtqoir3nLMVgNnCIbxhC4ei+BcH4/WwHC5ZGDfAXCxPvczW0ER1G53YwOdcYmb
         cQqJa/KGNfzGVw4KCdmmS+fBViTzdw9cTzRHdOP4lOLBaMCDkY8lP/CDuM44rRDqylMf
         PPb6nqJmpOa+7bAXJBJOCIWvQSegTaBFdxCqBj3cVyhycKhS/dmhX1oA0t2gY/EckMlf
         EpwfkDreKVRdt9gS5qP7lD1C8kWrKen3EVQY/ybxFK87IKVyt3f4FIvLSL6Fd56b8joa
         pF0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651886; x=1799256686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ib4jWz8UCFndeI45E6bq1sB1kFtXBuNi+dY7qAYzU54=;
        b=F4VZD3k18weunxCOonQIX4jCM6LqTlk97D6Q3Rvd3xxk0nRbA27n4mznnuPl7nGGk8
         t1eeFYj7J1G3A36UGUYaWk8ccNs3I+j8hEhNjAyquXo284dZ+ORkz6p0hQASe3aC3kF5
         iL24mCUhnsNEJ/paUACUUsmvgfZplc1FeJ249VIqzSpnignoOBPvzcPgcnFvfN4ksPKT
         3QfP9Frhlm6jxl/miqDgh0YNbcV6cn6HghvFytBG4ppCTYU7nGk9lDEUigJdRRHgj5lI
         zN0i0LVi9qX63ZY8ldfW3i8A8fNd4D9D4SSw3vdr0HxQTWHPziwona80kAhY/0EyQJvo
         N7zA==
X-Gm-Message-State: AB4q+uGJaGnQg5CIqwcRY1R2R2fdU/dOTCUUXva0KPov1c8d/RJ8n7Tm
	diAEJdqT883oZS4Px+EUd91NEJdq+IAC6D4uTz2E2J2g0wu2osiOmYAu
X-Gm-Gg: AZFdTZcXUbu65Hnomokzt541lLaQIFmKymW7FmY6TouKoXzjzPBqgsrY2IUEn2zS5e6
	bVr/uNiaYLPun61AKytLaWww2qPPvt5rXUP6LqcXdgYxU456JD0HbrOQqj7OuICG4etqtIqw2ro
	JFCma9l1HbugO+6fJCFAtm9BCnS3Nd1LzgRduBLT9cZwc+Ffp/rhCTvLVfwlGRqGk/1CtmF0fx8
	ynI70p4hLX/Md6GVdCmuhz9cKJv1UPWQKPyS3a6A33RfNXDZFuFqjYJ4lRF8uKl4koZ/TbxfCzz
	0DkHrFBqB/KoGC4Sjz1bxlUMDX7+j5/NKR7HXuXZ+eJepFYcwrymoRbInM4kLGQMs2K6qjdFaG8
	cg7rA0pH+1Uyo//uQZYgY4xH49ctEm87jed/mPqlYD19C7cPiKbw/GJwgP/TfqzWs/flS2lpng8
	q1r7pCDtf+2AzmwdQijwfp8o62e2pNVVejpFnTncrdAxB3jMMYxJVm1l+nBoEUkU68qltAvVm5T
	qyk/uGtE5u7r84TySZJaYK/outmzdMiCliza0awFk/ILWFNhIIkumpYq4EBbyBpc/lyKGUWmJUw
	QYVjrd42avBIYiKqCe9zyaYzbnvhS6W2lEK+iO70Qa4YvxRe1p3PoH9RXY91zuUKXqkyl1nkESh
	mFvM33pG1t6toNS9jnFom
X-Received: by 2002:a05:6830:b17:b0:865:b668:f9e5 with SMTP id 46e09a7af769-86683f48025mr23704005a34.4.1798651886238;
        Wed, 30 Dec 2026 09:31:26 -0800 (PST)
Received: from sh170r6.taild616b6.ts.net ([47.221.188.53])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm29117995a34.24.2026.12.30.09.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:31:25 -0800 (PST)
From: Matt DeVillier <matt.devillier@gmail.com>
To: Benson Leung <bleung@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: chrome-platform@lists.linux.dev,
	Matt DeVillier <matt.devillier@gmail.com>
Subject: [PATCH v2] platform/chrome: chromeos_laptop: skip I2C clients already in ACPI
Date: Wed, 30 Dec 2026 11:31:23 -0600
Message-ID: <20261230173123.3323833-1-matt.devillier@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225193536.3188834-1-matt.devillier@gmail.com>
References: <20261225193536.3188834-1-matt.devillier@gmail.com>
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

On boards such as HP Chromebook 14 (Falco), firmware describes the
touchpad as ACPI CYAP0000. chromeos_laptop still matches the DMI
table and instantiates a legacy cyapa client from board info. That
client races ACPI enumeration: the legacy probe can fail to request
the DMI IRQ, occupy I2C address 0x67, and prevent the ACPI device
from registering. The touchpad then fails to probe.

This has been reported on ChromeOS Flex as:

  cyapa 8-0067: failed to request threaded irq: -22
  cyapa 8-0067: probe with driver cyapa failed with error -22
  i2c i2c-8: Failed to register i2c client CYAP0000:00 at 0x67 (-16)

Skip legacy I2C instantiation when ACPI already describes the
device, including leftover alternate touchpads that share the same
DMI name, and attach any leftover software-node properties to the
ACPI client instead.

Signed-off-by: Matt DeVillier <matt.devillier@gmail.com>
---
Changes in v2:
- Mark the HID map and helpers __initconst/__init.
- Use acpi_dev_present() and drop the custom _STA helper.
- Skip leftover legacy I2C entries that share a dmi_name once ACPI
  describes one of them.
- Allocate the peripheral arrays up front and fill them in one pass.

 drivers/platform/chrome/chromeos_laptop.c | 145 +++++++++++++++++++---
 1 file changed, 128 insertions(+), 17 deletions(-)

diff --git a/drivers/platform/chrome/chromeos_laptop.c b/drivers/platform/chrome/chromeos_laptop.c
index c3c4cb6704d13..bc5d55a6220e3 100644
--- a/drivers/platform/chrome/chromeos_laptop.c
+++ b/drivers/platform/chrome/chromeos_laptop.c
@@ -16,6 +16,7 @@
 #include <linux/pci.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/string.h>
 
 #define ATMEL_TP_I2C_ADDR	0x4b
 #define ATMEL_TP_I2C_BL_ADDR	0x25
@@ -77,6 +78,74 @@ struct chromeos_laptop {
 
 static const struct chromeos_laptop *cros_laptop;
 
+/*
+ * Firmware that already describes a peripheral in ACPI does not need a
+ * legacy I2C board-info client. Instantiating one races ACPI enumeration
+ * and can occupy the address so the ACPI device fails to probe.
+ */
+struct chromeos_laptop_acpi_hid {
+	const char *type;
+	const char *hid;
+};
+
+static const struct chromeos_laptop_acpi_hid chromeos_laptop_acpi_hids[] __initconst = {
+	{ .type = "cyapa",		.hid = "CYAP0000" },
+	{ .type = "elan_i2c",		.hid = "ELAN0000" },
+	{ .type = "atmel_mxt_tp",	.hid = "ATML0000" },
+	{ .type = "atmel_mxt_ts",	.hid = "ATML0001" },
+	{ .type = "isl29018",		.hid = "ISL29018" },
+};
+
+static const char * __init chromeos_laptop_i2c_acpi_hid(const char *i2c_type)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(chromeos_laptop_acpi_hids); i++) {
+		if (!strcmp(i2c_type, chromeos_laptop_acpi_hids[i].type))
+			return chromeos_laptop_acpi_hids[i].hid;
+	}
+
+	return NULL;
+}
+
+static bool __init
+chromeos_laptop_i2c_acpi_present(const struct i2c_peripheral *i2c_dev)
+{
+	const char *hid = chromeos_laptop_i2c_acpi_hid(i2c_dev->board_info.type);
+
+	return hid && acpi_dev_present(hid, NULL, -1);
+}
+
+/*
+ * Dual-vendor boards list more than one touchpad with the same dmi_name.
+ * If ACPI already describes one of them, skip the leftover alternate too.
+ */
+static bool __init
+chromeos_laptop_i2c_skip_legacy(const struct chromeos_laptop *src,
+				const struct i2c_peripheral *i2c_dev)
+{
+	int i;
+
+	if (chromeos_laptop_i2c_acpi_present(i2c_dev))
+		return true;
+
+	if (!i2c_dev->dmi_name)
+		return false;
+
+	for (i = 0; i < src->num_i2c_peripherals; i++) {
+		const struct i2c_peripheral *other = &src->i2c_peripherals[i];
+
+		if (other == i2c_dev || !other->dmi_name)
+			continue;
+		if (strcmp(other->dmi_name, i2c_dev->dmi_name))
+			continue;
+		if (chromeos_laptop_i2c_acpi_present(other))
+			return true;
+	}
+
+	return false;
+}
+
 static struct i2c_client *
 chromes_laptop_instantiate_i2c_device(struct i2c_adapter *adapter,
 				      struct i2c_board_info *info,
@@ -744,19 +813,27 @@ chromeos_laptop_prepare_i2c_peripherals(struct chromeos_laptop *cros_laptop,
 	struct i2c_peripheral *i2c_dev;
 	struct i2c_board_info *info;
 	int i;
+	int j;
 	int error;
 
 	if (!src->num_i2c_peripherals)
 		return 0;
 
-	i2c_peripherals = kmemdup_array(src->i2c_peripherals,
-					src->num_i2c_peripherals,
-					sizeof(*i2c_peripherals), GFP_KERNEL);
+	i2c_peripherals = kzalloc_objs(*i2c_peripherals,
+				       src->num_i2c_peripherals);
 	if (!i2c_peripherals)
 		return -ENOMEM;
 
-	for (i = 0; i < src->num_i2c_peripherals; i++) {
-		i2c_dev = &i2c_peripherals[i];
+	for (i = 0, j = 0; i < src->num_i2c_peripherals; i++) {
+		if (chromeos_laptop_i2c_skip_legacy(src,
+						    &src->i2c_peripherals[i])) {
+			pr_debug("skipping %s, already described in ACPI\n",
+				 src->i2c_peripherals[i].board_info.type);
+			continue;
+		}
+
+		i2c_peripherals[j] = src->i2c_peripherals[i];
+		i2c_dev = &i2c_peripherals[j];
 		info = &i2c_dev->board_info;
 
 		error = chromeos_laptop_setup_irq(i2c_dev);
@@ -771,16 +848,23 @@ chromeos_laptop_prepare_i2c_peripherals(struct chromeos_laptop *cros_laptop,
 				goto err_out;
 			}
 		}
+
+		j++;
+	}
+
+	if (!j) {
+		kfree(i2c_peripherals);
+		return 0;
 	}
 
 	cros_laptop->i2c_peripherals = i2c_peripherals;
-	cros_laptop->num_i2c_peripherals = src->num_i2c_peripherals;
+	cros_laptop->num_i2c_peripherals = j;
 
 	return 0;
 
 err_out:
-	while (--i >= 0) {
-		i2c_dev = &i2c_peripherals[i];
+	while (--j >= 0) {
+		i2c_dev = &i2c_peripherals[j];
 		info = &i2c_dev->board_info;
 		fwnode_remove_software_node(info->fwnode);
 	}
@@ -795,19 +879,18 @@ chromeos_laptop_prepare_acpi_peripherals(struct chromeos_laptop *cros_laptop,
 	struct acpi_peripheral *acpi_peripherals;
 	struct acpi_peripheral *acpi_dev;
 	const struct acpi_peripheral *src_dev;
-	int n_peripherals = 0;
+	const struct i2c_peripheral *src_i2c;
+	const char *hid;
+	int max_peripherals;
+	int n_peripherals;
 	int i;
 	int error;
 
-	for (i = 0; i < src->num_acpi_peripherals; i++) {
-		if (acpi_dev_present(src->acpi_peripherals[i].hid, NULL, -1))
-			n_peripherals++;
-	}
-
-	if (!n_peripherals)
+	max_peripherals = src->num_acpi_peripherals + src->num_i2c_peripherals;
+	if (!max_peripherals)
 		return 0;
 
-	acpi_peripherals = kzalloc_objs(*src->acpi_peripherals, n_peripherals);
+	acpi_peripherals = kzalloc_objs(*acpi_peripherals, max_peripherals);
 	if (!acpi_peripherals)
 		return -ENOMEM;
 
@@ -832,13 +915,41 @@ chromeos_laptop_prepare_acpi_peripherals(struct chromeos_laptop *cros_laptop,
 		acpi_dev++;
 	}
 
+	/*
+	 * ACPI-described devices that still need the legacy software-node
+	 * properties, such as the Pixel touchpad keymap.
+	 */
+	for (i = 0; i < src->num_i2c_peripherals; i++) {
+		src_i2c = &src->i2c_peripherals[i];
+		if (!src_i2c->properties ||
+		    !chromeos_laptop_i2c_acpi_present(src_i2c))
+			continue;
+
+		hid = chromeos_laptop_i2c_acpi_hid(src_i2c->board_info.type);
+		strscpy(acpi_dev->hid, hid, sizeof(acpi_dev->hid));
+		acpi_dev->swnode.properties =
+			property_entries_dup(src_i2c->properties);
+		if (IS_ERR(acpi_dev->swnode.properties)) {
+			error = PTR_ERR(acpi_dev->swnode.properties);
+			goto err_out;
+		}
+
+		acpi_dev++;
+	}
+
+	n_peripherals = acpi_dev - acpi_peripherals;
+	if (!n_peripherals) {
+		kfree(acpi_peripherals);
+		return 0;
+	}
+
 	cros_laptop->acpi_peripherals = acpi_peripherals;
 	cros_laptop->num_acpi_peripherals = n_peripherals;
 
 	return 0;
 
 err_out:
-	while (--i >= 0) {
+	for (i = 0; i < max_peripherals; i++) {
 		acpi_dev = &acpi_peripherals[i];
 		if (!IS_ERR_OR_NULL(acpi_dev->swnode.properties))
 			property_entries_free(acpi_dev->swnode.properties);
-- 
2.53.0

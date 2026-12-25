Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227346;
	b=ztbEY/7P1w7Af3EbCe3EZ/DXiTMaBz7pBT0hItIOLEoeitoC8VBMAFHSQk5WLimbcLno
	 nULIavYO+pZ8A/aXgabaDeAaH4vif6WUNlUYNm52min18TvxE3XeWDVfbMi6AbE2NRHRx
	 ixy+drAj6jWahium/J2YZ+JThXvHhGQOiYeRratMZfPGgwNTopqdVfc1sWVkqkYRN+GzL
	 ISG67svCNiSkp+t/z7I4Ry+GSLvHUwpKEGUqs7Hs26JC0auEl1DqcRmMQRpRSnQLZbISr
	 LtMEBUIe0fzdYpvq+ooEfK3zuaFY70qRRC//VkZVU8BtwcGiR6Da7Xu1ICnCdenPnRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ytiAEzXnpsk13GXWcXksxsnYsIoTpqEivvo59O91XC8=;
	b=0H+n+x7GUwFSgJv1KbPJqAsvPFk7ob2m8c21AyHrUy2E4FaxN9MR3m+qpZ4qaEP0u4v4
	 k4upSfbj3Ao3PdWmL/ttiOop0Ggi76Kgu802d6GM6L0B3nITBEUugv3Zu2M6C4hz0Vbeb
	 98CU2eC1tGaph5dzVzmZLYyhEXJMAn9J73mXahm9Uyu8+Ytraxc3gCvuWNoUqioXDlvEA
	 7w144DgCcByBjEwXmjrtOwD29cRVW/XuN88MQ/381sFPcbel9RzEW++nWnmkfhki4DwRL
	 K+Os0ib0PKFoODU4yLaamAbuaRbbYHzYahL29L6r4+Iua4J3KUauvjEIIWTU7UT9IqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ytZRSqqk;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE190606A31A
	for <chrome-platform@lists.linux.dev>; Fri, 25 Dec 2026 19:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE190606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ytZRSqqk
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-528ce8fbad4so38708fac.2
        for <chrome-platform@lists.linux.dev>; Fri, 25 Dec 2026 11:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227344; x=1798832144; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ytiAEzXnpsk13GXWcXksxsnYsIoTpqEivvo59O91XC8=;
        b=ytZRSqqk4QrJ/4i/weernctkNDQmu+OBtpBfiO/1gCHzR3pMDXOXWHgy/px/LOchi8
         Kmfj3H2+ZSzloy3zo0b/0cFQtppQJjJgcDcyVN8i9sQZEM5P46iojc/e5ONegYEfFpJn
         8BQOSFC5ozvD3/6iLf8yD8pTG7UzKW8McpQlGvYExwW/g9XsScMuAC+487rECvIcTbJ7
         /hD2WwiXb2SBKXHjnsRr1XBUpaD22hoa+nPkVWDi6zsqmMs1UWX5n08eWJZMR/7a3EyT
         SCJ7wzXHrqK3Pa2gsAgnSXAK/dhCqWZMdjpGihY0jHBJqohRq5TAfG2WH/DpcxW35jKX
         Ec2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227344; x=1798832144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytiAEzXnpsk13GXWcXksxsnYsIoTpqEivvo59O91XC8=;
        b=qcPTq88SvNhGdXy0S0lOuedtyuGX8U6/cnKxqn+MetmKfG8ikbOHHfIF9LiulckD6J
         UN03vgVUokGfTNrPYxEpkkIecyPZ0Fd1S40kwb8y3y+1Z0vAy4GciYIDVJ2gUZz7wRLM
         aeQXD0Duhm1JA5pUaoJiKrhYfnHYcBOE+uCLjCoxLUxOotYv/M6ZoB0ixt/I5F0RiNHo
         I70VZO+wsl+QUGEpHJ5IBjbANXwQOO6fJYuG2zeylFGmv+pHIrEBRcbIGnSs1lJi0Vm5
         pyuRiSGdWo/RoXOMafvSMMnaVgexRT3gQx+Urw3s8fQ1hy+rzfBWhn/Z32XS1uW/IAHA
         pzvQ==
X-Gm-Message-State: AB4q+uFdObVo6N4UOk/iKYx81T3pTQmOd5K0P9jj7/2nKrEhX4hZtb0z
	B9+BGOFkoBbu0v4x7j0Zn3/DnQoWzmELPQ1YXqKX54uvKIipxfEyH4Ip
X-Gm-Gg: AZFdTZcO5N/MWaE4W/1x0WIZR6CLv+g03DJXf23oCvr0g0+YNcHgflPHRGOPTZ314KM
	bv0ytTHXODK2gDYgKwKtDJG1G8KiHoIzmr7fF1sH/O0TKeexcrUhSgAudzA87epG3y2HB1I2qI4
	MBllwMzjO5yneAZeWBOGCBqFVdbM7xLWTjnGiNaTQhfpk2eDhyYCZz4wvWTU/Rmic9ZyMSLySKJ
	8oNcaiHKvhbO+RGlkzvBmGgdebeyielqSZ0M4lOiP1roCmJrEJCCrCDT2FVsyW7HWTpUdqsBD7b
	0zJM5puSi1797aYH/VP1nLoCUsac0N5IHkxUS+h0aMn/sGKUZIDTjZU4eVS4jblcI0TIWQsVYJn
	Bkpgau+OdMtQpa9RUuhJq4H9Vu4EUOH3N+BRtAz7cwalLTl3zABhJkjVHzZVxVvurcrzsQXfZhB
	9iTiA+1Szyo9GhSQCK/JG/zBCp1+QwbH180lAJabHgpoJQg1U3t79kDzJgSs1NzReA3CiBFVpdO
	BzYs5lT/uhBgMdG+vwLHf0dHnR7TGlHN4iih2KvwckpKnaFkcxf8FbwIpFb6+pRaOEFF1FVjnV8
	EIfB2Jx+joAqve0pGkLcxAL/sWzQCIcabEyOg4qMdIBrOR3NXspk+xDFR7CvNI16MhF/S6N+MWO
	fVBNz9+EhH6JUUponCg4=
X-Received: by 2002:a05:6870:96a1:b0:4e2:f53d:160e with SMTP id 586e51a60fabf-51a77bf32ebmr10658684fac.11.1798227344391;
        Fri, 25 Dec 2026 11:35:44 -0800 (PST)
Received: from sh170r6.taild616b6.ts.net ([47.221.188.53])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098aed69sm17702131fac.4.2026.12.25.11.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:35:44 -0800 (PST)
From: Matt DeVillier <matt.devillier@gmail.com>
To: Benson Leung <bleung@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: chrome-platform@lists.linux.dev,
	Matt DeVillier <matt.devillier@gmail.com>
Subject: [PATCH] platform/chrome: chromeos_laptop: skip I2C clients already in ACPI
Date: Fri, 25 Dec 2026 13:35:36 -0600
Message-ID: <20261225193536.3188834-1-matt.devillier@gmail.com>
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

Skip legacy I2C instantiation when the matching ACPI device is ready
for enumeration, and attach any leftover software-node properties to
the ACPI client instead.

Signed-off-by: Matt DeVillier <matt.devillier@gmail.com>
---
 drivers/platform/chrome/chromeos_laptop.c | 136 ++++++++++++++++++++--
 1 file changed, 124 insertions(+), 12 deletions(-)

diff --git a/drivers/platform/chrome/chromeos_laptop.c b/drivers/platform/chrome/chromeos_laptop.c
index c3c4cb6704d13..9d6ff538c1b72 100644
--- a/drivers/platform/chrome/chromeos_laptop.c
+++ b/drivers/platform/chrome/chromeos_laptop.c
@@ -16,6 +16,7 @@
 #include <linux/pci.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/string.h>
 
 #define ATMEL_TP_I2C_ADDR	0x4b
 #define ATMEL_TP_I2C_BL_ADDR	0x25
@@ -77,6 +78,69 @@ struct chromeos_laptop {
 
 static const struct chromeos_laptop *cros_laptop;
 
+/*
+ * Firmware that already describes a peripheral in ACPI does not need a
+ * legacy I2C board-info client. Instantiating one races ACPI enumeration
+ * and can occupy the address so the ACPI device fails to probe.
+ */
+static const struct {
+	const char *type;
+	const char *hid;
+} chromeos_laptop_acpi_hids[] = {
+	{ .type = "cyapa",		.hid = "CYAP0000" },
+	{ .type = "elan_i2c",		.hid = "ELAN0000" },
+	{ .type = "atmel_mxt_tp",	.hid = "ATML0000" },
+	{ .type = "atmel_mxt_ts",	.hid = "ATML0001" },
+	{ .type = "isl29018",		.hid = "ISL29018" },
+};
+
+static const char *chromeos_laptop_i2c_acpi_hid(const char *i2c_type)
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
+/*
+ * acpi_dev_present() matches HID even when _STA reports the device as
+ * absent. Only treat the HID as present when ACPI will enumerate it.
+ */
+static bool chromeos_laptop_acpi_hid_present(const char *hid)
+{
+#ifdef CONFIG_ACPI
+	struct acpi_device *adev = NULL;
+	bool present = false;
+
+	if (!hid)
+		return false;
+
+	for_each_acpi_dev_match(adev, hid, NULL, -1) {
+		if (!acpi_bus_get_status(adev) &&
+		    acpi_dev_ready_for_enumeration(adev)) {
+			present = true;
+			break;
+		}
+	}
+	acpi_dev_put(adev);
+
+	return present;
+#else
+	return false;
+#endif
+}
+
+static bool chromeos_laptop_i2c_acpi_present(const struct i2c_peripheral *i2c_dev)
+{
+	const char *hid = chromeos_laptop_i2c_acpi_hid(i2c_dev->board_info.type);
+
+	return chromeos_laptop_acpi_hid_present(hid);
+}
+
 static struct i2c_client *
 chromes_laptop_instantiate_i2c_device(struct i2c_adapter *adapter,
 				      struct i2c_board_info *info,
@@ -743,20 +807,35 @@ chromeos_laptop_prepare_i2c_peripherals(struct chromeos_laptop *cros_laptop,
 	struct i2c_peripheral *i2c_peripherals;
 	struct i2c_peripheral *i2c_dev;
 	struct i2c_board_info *info;
+	int n_peripherals = 0;
 	int i;
+	int j;
 	int error;
 
 	if (!src->num_i2c_peripherals)
 		return 0;
 
-	i2c_peripherals = kmemdup_array(src->i2c_peripherals,
-					src->num_i2c_peripherals,
-					sizeof(*i2c_peripherals), GFP_KERNEL);
+	for (i = 0; i < src->num_i2c_peripherals; i++) {
+		if (!chromeos_laptop_i2c_acpi_present(&src->i2c_peripherals[i]))
+			n_peripherals++;
+	}
+
+	if (!n_peripherals)
+		return 0;
+
+	i2c_peripherals = kzalloc_objs(*i2c_peripherals, n_peripherals);
 	if (!i2c_peripherals)
 		return -ENOMEM;
 
-	for (i = 0; i < src->num_i2c_peripherals; i++) {
-		i2c_dev = &i2c_peripherals[i];
+	for (i = 0, j = 0; i < src->num_i2c_peripherals; i++) {
+		if (chromeos_laptop_i2c_acpi_present(&src->i2c_peripherals[i])) {
+			pr_debug("skipping %s, already described in ACPI\n",
+				 src->i2c_peripherals[i].board_info.type);
+			continue;
+		}
+
+		i2c_peripherals[j] = src->i2c_peripherals[i];
+		i2c_dev = &i2c_peripherals[j];
 		info = &i2c_dev->board_info;
 
 		error = chromeos_laptop_setup_irq(i2c_dev);
@@ -771,16 +850,18 @@ chromeos_laptop_prepare_i2c_peripherals(struct chromeos_laptop *cros_laptop,
 				goto err_out;
 			}
 		}
+
+		j++;
 	}
 
 	cros_laptop->i2c_peripherals = i2c_peripherals;
-	cros_laptop->num_i2c_peripherals = src->num_i2c_peripherals;
+	cros_laptop->num_i2c_peripherals = n_peripherals;
 
 	return 0;
 
 err_out:
-	while (--i >= 0) {
-		i2c_dev = &i2c_peripherals[i];
+	while (--j >= 0) {
+		i2c_dev = &i2c_peripherals[j];
 		info = &i2c_dev->board_info;
 		fwnode_remove_software_node(info->fwnode);
 	}
@@ -795,26 +876,39 @@ chromeos_laptop_prepare_acpi_peripherals(struct chromeos_laptop *cros_laptop,
 	struct acpi_peripheral *acpi_peripherals;
 	struct acpi_peripheral *acpi_dev;
 	const struct acpi_peripheral *src_dev;
+	const struct i2c_peripheral *src_i2c;
+	const char *hid;
 	int n_peripherals = 0;
 	int i;
 	int error;
 
 	for (i = 0; i < src->num_acpi_peripherals; i++) {
-		if (acpi_dev_present(src->acpi_peripherals[i].hid, NULL, -1))
+		if (chromeos_laptop_acpi_hid_present(src->acpi_peripherals[i].hid))
+			n_peripherals++;
+	}
+
+	/*
+	 * ACPI-described devices that still need the legacy software-node
+	 * properties, such as the Pixel touchpad keymap.
+	 */
+	for (i = 0; i < src->num_i2c_peripherals; i++) {
+		src_i2c = &src->i2c_peripherals[i];
+		if (src_i2c->properties &&
+		    chromeos_laptop_i2c_acpi_present(src_i2c))
 			n_peripherals++;
 	}
 
 	if (!n_peripherals)
 		return 0;
 
-	acpi_peripherals = kzalloc_objs(*src->acpi_peripherals, n_peripherals);
+	acpi_peripherals = kzalloc_objs(*acpi_peripherals, n_peripherals);
 	if (!acpi_peripherals)
 		return -ENOMEM;
 
 	acpi_dev = acpi_peripherals;
 	for (i = 0; i < src->num_acpi_peripherals; i++) {
 		src_dev = &src->acpi_peripherals[i];
-		if (!acpi_dev_present(src_dev->hid, NULL, -1))
+		if (!chromeos_laptop_acpi_hid_present(src_dev->hid))
 			continue;
 
 		*acpi_dev = *src_dev;
@@ -832,13 +926,31 @@ chromeos_laptop_prepare_acpi_peripherals(struct chromeos_laptop *cros_laptop,
 		acpi_dev++;
 	}
 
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
 	cros_laptop->acpi_peripherals = acpi_peripherals;
 	cros_laptop->num_acpi_peripherals = n_peripherals;
 
 	return 0;
 
 err_out:
-	while (--i >= 0) {
+	for (i = 0; i < n_peripherals; i++) {
 		acpi_dev = &acpi_peripherals[i];
 		if (!IS_ERR_OR_NULL(acpi_dev->swnode.properties))
 			property_entries_free(acpi_dev->swnode.properties);
-- 
2.53.0


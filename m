Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798292651;
	b=UAkKZuxxe7ramXKBL6m2cj4sMvCd30sxW6gXJCXGF7mycQQL7rUYtGjUPOVUFXgAISwI
	 hEmDBP9xa7PvraPvo/69G08x7Z+jW1N2PNHal4st5V3/5nx8RGzkIiNJxBJ1EaT9JXz/T
	 vrROfQVvAzA8VxsIEId7uwED97iaZLUFstXIP8q8LyMVO0sP5YYQLHDVY78Ebh5TnjSfR
	 nXe3llQBDLVeEWrNJMgumRzI/u/yCM/aWYvmWjBTKNc/FU081RQUW2Dk2bWHoLtEc7XYP
	 +m4L6/+S5s/cD382YYbYxRtu4DlT8+kxRaSCDRvrh3+PLmHqsxuwG9+JzWNOuVXGDoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292651;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PR0UePTyx15LcqX/ub0HwzPVBWt45IJXCngWEXQGcsE=;
	b=S+WaTjcsSwivt6THGmkKqkcouOxfcAnJOJCOHU3zsPIL+Rk1aqYUMUSaPrhp3jTZZGQH
	 l+UpbxX9CVl2R1/fPQch2XqUk4hv2MEnxGbZVAKBYJXDUDyC+7/9zj7Z1FRTVo8Lu5Lga
	 9HyFmEQadjPHyImtu0zM/7NCWZXTcMCrRxPb0FCNuylI3dSwq45sWo7Tr4wG2zz7vbqQ0
	 gq56E+as75vxst7CRtdUEA/igUCJptSKD9x9GW7xund6WeP3nPZnoJs7nPOS+A9znEV+2
	 lsMWDZieIlFj6ePGV3QJpmur7q/N+YOhbp4313VyN2NEdwnkWFA6uBg2zK+rGl9w7Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPI9ZVr6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E779606A699;
	Sat, 26 Dec 2026 13:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPI9ZVr6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798292651;
	b=K2AeKJde19BURo6zK0Maoy2D+OG/Yrf7DVFsN9GLN6Q4HZ/VjYgK8AiyG+7DWyWkSUvi
	 a2Dnkjo1hvHdgOOEqm2JdBzh2Zf6LJIgpyi4riyeKuHRjwRESrSiroUk+kWy5qP62ChB/
	 QjnPX6l7i8nSi6xQj01ZqCzIEGgPnr8E6Hxp2I8Cye07ODrLRC4efelIC7lPyeZmhJqLo
	 yjinSEGhL4uYOBieS+X7hHEF/kBfiI+UTvCfAWjwCzlXL4M2W8v9Ko+WINftQ1TCtLyfR
	 iFg/aHg7G3smDa3di2wy+6mIUEADTbm79RdXsDh2s1d/KikxNpc6LsgZDi5sJlfh29A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292651;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PR0UePTyx15LcqX/ub0HwzPVBWt45IJXCngWEXQGcsE=;
	b=IQTaGOW8059CCMeqUxp9NvoT0Hnp1I/ujwYjk7Fryu//FKsk8B076rfnvkltHQlzqV8U
	 7XD2SAVvE9FQus8pJB5yLBEJ3odqA+RO8dJvcNITNN3dV3TkgwZie4QM1E+sRcB0qZq60
	 FcIoM9vWTgxNBiD0Ky3EQ+LvPR2EkS7AfOWW3PPOcTEw9ZXu7LYYSv6nUwhhm4oPqqy5c
	 na/WORgnwckAtCsW+Y3qDRWsBM7M2VSIBs+APWiyezvNmzWMNJoTdI1bl5UMLkVmIgo3y
	 Y68sk94Lutdh3oft481gSZL5e8U99oK0IsVrCE5sB+sT2xBCRD3F7uuHo67e/DWsKhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 81D611F000DD;
	Sat, 26 Dec 2026 13:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292651;
	bh=PR0UePTyx15LcqX/ub0HwzPVBWt45IJXCngWEXQGcsE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gPI9ZVr65CNQdbeqXKnhU0glHyMOH1Sb0BnHA0THwkPUAnsIHMqT/t2u61OisCDYQ
	 QOZlQuzRIreKD3kD4nBIaUj4E4ceEMB6Ys2Zq6dtOv7AdjUkIXvMDmtPEcSBFqUz44
	 zs4WnakjGZaW++l+6fyTJpMK938FyJUGjB3deF662y5u8LJwow71/44zdpQLKKapoG
	 izdmswrkLFKvjVsa3sQMg+/cZEWf+U39g5p6jkNxxAo2ioAjLLKNz/s5owT0xpgpCN
	 XZxvX+vK/qwgd1Y5UyrJUMOsECPOqEZ/yYBBF6+1w0B/Rv21SsmIik9IT+zgJIfwmk
	 BzwutVLqdnvHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06C8B57CE2;
	Sat, 26 Dec 2026 13:44:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 26 Dec 2026 15:43:35 +0200
Subject: [PATCH v2 03/35] usb: typec: Balance the module reference of an
 active alternate mode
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
Message-Id: <20261226-ucsi-glink-altmode-v2-3-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
In-Reply-To: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 RD Babiera <rdbabiera@google.com>, Benson Leung <bleung@chromium.org>, 
 Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, 
 Pengyu Luo <mitltlatltl@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bjorn Andersson <andersson@kernel.org>, Jameson Thies <jthies@google.com>, 
 Andrei Kuchynski <akuchynski@chromium.org>, 
 Tzung-Bi Shih <tzungbi@kernel.org>, Sven Peter <sven@kernel.org>, 
 Guenter Roeck <groeck@chromium.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-usb@vger.kernel.org, chrome-platform@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2283;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ql5E4QBdROnA72O63CksF6rfMIrcIt6TWmB9SLBcoU4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrL8SQPPaDplbAqALGGjQmFMdPtgqMcJOFHAyec
 pTKxMXb/VCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay/EkAAKCRCLPIo+Aiko
 1dx+CACJxKctgGMI4Q4GGs02izK9opn4escd474jaCZPHZUl9W32RqvKRODPgtPcPwYXXw1wXML
 ooI8slKUI97KaFPyP8cSreGF7nyMROiuqD+xUuq9SgvnEBSpnM0XmzacmXMhUCAdEJNDLcQDqUG
 r9PXlOY72uFvIXjGr93SyLHs0TiB7JNd7XoKg39Z4bz0/qBmw70VTVUmKP+qwPMbP8Ul+gCRbuv
 Pwk9a2zokl45ncuayjL5NyKtn+g/gbhvlMmoWpby2+9mfQUy06KlZNohNycboZ8Tk1V4gY1+Vvm
 0NZNEebWLQfC0Q+8KL8ejy6T5LUe77GZwoNPMb8paC5S2Ppz
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

typec_altmode_update_active() takes a reference to the alternate mode
driver module when the mode becomes active and drops it when the mode
becomes inactive, in both cases only if a driver is bound at that point.
If the port driver marks the mode active before the alternate mode driver
is bound to it, no reference is taken, but one is still dropped later.
The reference count gets too low, and the following activations and
deactivations trigger the warnings in typec_altmode_update_active() and
module_put().

Remember the module the reference was taken to and drop only that one.

Fixes: 8a37d87d72f0 ("usb: typec: Bus type for alternate modes")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/bus.h   |  2 ++
 drivers/usb/typec/class.c | 13 ++++++++-----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/bus.h b/drivers/usb/typec/bus.h
index 7df5deb1dd3a..1bb108b1d01a 100644
--- a/drivers/usb/typec/bus.h
+++ b/drivers/usb/typec/bus.h
@@ -23,6 +23,8 @@ struct altmode {
 
 	struct altmode			*partner;
 	struct altmode			*plug[2];
+
+	struct module			*active_owner;
 };
 
 #define to_altmode(d) container_of(d, struct altmode, adev)
diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
index cbd90d36ea95..f95418d020b5 100644
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -299,16 +299,19 @@ static void typec_altmode_put_partner(struct altmode *altmode)
  */
 void typec_altmode_update_active(struct typec_altmode *adev, bool active)
 {
+	struct altmode *altmode = to_altmode(adev);
 	char dir[6];
 
 	if (adev->active == active)
 		return;
 
-	if (!is_typec_port(adev->dev.parent) && adev->dev.driver) {
-		if (!active)
-			module_put(adev->dev.driver->owner);
-		else
-			WARN_ON(!try_module_get(adev->dev.driver->owner));
+	/* The driver can get bound to a mode that is already active */
+	if (!active) {
+		module_put(altmode->active_owner);
+		altmode->active_owner = NULL;
+	} else if (!is_typec_port(adev->dev.parent) && adev->dev.driver) {
+		if (!WARN_ON(!try_module_get(adev->dev.driver->owner)))
+			altmode->active_owner = adev->dev.driver->owner;
 	}
 
 	adev->active = active;

-- 
2.47.3



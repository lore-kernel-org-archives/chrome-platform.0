Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634681;
	b=hzXwWyqBTT0YAT6F8vTpywRsf95ejV09trUercLq+ZgOWq66VCZB87zV5xtm+nPZaIEJ
	 sofVucgUMX3S7L+i/v+4Cj3WnP5hh2QAUzXxB0dahRqluziiNJRuMDYW8vWk/bqdG6TW9
	 AP0oniw8zoe+ThyBCP3Ag2DICJ+zhIAiM5WVnLkwh5Dw8yJFkr8b79UtRv1XPSWrrZZ8V
	 1mGxszpQxhV6c7bm01fTM7t8XRJ5+6r1ryBYmnd1C09EoM8rtOq1oE4LIAMbyItg666BN
	 T4lzGexeL2DsepaoY73fSq+xJKQhy8wJxdZ2/xLyJCu8LsH1WuVBEZM0dBEnxf3za1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3RZckXKy68+KCPqqfFcgiO2QmEiBOf7Zm4h2YO4jlSQ=;
	b=ay87niHtt7dqaZuuJO+Zv559gKN0gUl9y9wSAGsnu3oa4DPJEfWWdguaLHrDNOZ5ccbI
	 ba212PqwaTAuj9hagXZNU5/7mI3lBNBxfKGoXpdkOJK72KDiLlM9mViWUrVevl+cuut9C
	 BYDt3sc3saegMTG2qtkY5bG+gNAeDAggPBRuOt/8flU7hyCgPSAbKKFdTTXpdEW9EBIb6
	 FfChqIRKkzZIJO/++jdfydWn7wrW8kJBt96FoTu0p73CZUapl9KqwvBG0wI4IG1cXa3ja
	 eEBJVIwg/yUZn18HX5iIyOK1T8XHxMru3pWzP7we+Izz+o6krRWxvpoISh2395HdY3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="MbTppxr/";
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E077F606A689
	for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 12:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E077F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MbTppxr/
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so6965255a12.0
        for <chrome-platform@lists.linux.dev>; Wed, 30 Dec 2026 04:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798634680; x=1799239480; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3RZckXKy68+KCPqqfFcgiO2QmEiBOf7Zm4h2YO4jlSQ=;
        b=MbTppxr/a2NsIrB/Iy8CtXRB70plz1TQGmbIk514Gbp3Q3bdnZAHYNng0isFI4TY4f
         py463PT6Jvpje1UfEaW5BZPonVquNXiHNr3uSYMFJjdQReCKXXbu4GGa2IwrBQdL4hVt
         Vwu1BEDlNOTzK8zXgpF54J69+X/sXBRlemnK6k36ncPeINTSYLgh0Reu8ahOibwp0CTq
         1f0/Vx9+m8qvnk/J+bn/EhKgbYRtkk2NRIJVzsWFRS3iV7dDHkgGcbXIWSpp01hAdkak
         Gs/s7CT3YyxaaZiCCQ7iUaumK6jcsc99xHVD2TNG6xF6LOCwd7Ttvu5dpPo93i+mUcV1
         2jWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634680; x=1799239480;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3RZckXKy68+KCPqqfFcgiO2QmEiBOf7Zm4h2YO4jlSQ=;
        b=j4d8zjS5io1lWd6ch1JlBgA47jE7yKyj6lvB3LOl9xxkp4VKu6O/y6KvPBHINrVYXT
         nIEYXQrmGlNgt8GgZSkl/bnskUrYgOQJMfu6sbluOvqlBxbgKDFsf2+0VLwq0LuTuPHk
         XkdHNVI/dTIeJpBjNO6cU1xKgs7u6p1WTVByOCRzdaT3i83DHk8kRs1UJ4dWlglqsAQf
         u39v73HFhS8+0uXFSbN8a5O+xWPFaMtCMOLDdv1i9ZDmztqiIZlTKcv0+hpTAVkn+bVj
         jfgq0wp1rI2WTXdPAEmApum0JytBR5AfICY672hwJ5CLwNMxDxeLNngSbnNmioxTbwJA
         rLAQ==
X-Forwarded-Encrypted: i=1; AL+hErE5INEPSlybHTn4QBCLZzlel7BLCizySYXOjQek0hhHiH6C0Zb6j/RCxNj7wrFOOe3GT0K9TQNhW0RR6j+5qa0=@lists.linux.dev
X-Gm-Message-State: AB4q+uF2E4E/7ok9Rd6CfBoJ+tKc/bzwfJYa+IZLeFjc37mdURHX1Oze
	oakfLMt/Gi7xeSTeMzfcUdCmYfBeclKQBb4xt39I2tP7AQCXgZImxuN2e3Dkc1QEJ57TkvlPzLq
	QUo8X3MoFCSAIXd4jiHuibuG+LDZcqGMSguRA1A==
X-Received: from pjtf14.prod.google.com ([2002:a17:90a:c28e:b0:3b9:5476:bde6])
 (user=miguelquintero job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b88:b0:3ac:b2e6:317d with SMTP id 98e67ed59e1d1-3bbbb4ba889mr22709047a91.35.1798634680004;
 Wed, 30 Dec 2026 04:44:40 -0800 (PST)
Date: Wed, 30 Dec 2026 12:44:29 +0000
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230124433.755319-1-miguelquintero@google.com>
Subject: [PATCH v1 0/4] platform/chrome: cros_ec: Fix parallel boot probe and
 init race
From: Miguel Quintero <miguelquintero@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	chrome-platform@lists.linux.dev
Cc: Guenter Roeck <groeck@chromium.org>, 
	"=?UTF-8?q?=C5=81ukasz=20Bartosik?=" <ukaszb@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Jameson Thies <jthies@google.com>, Ivan Chen <yulunchen@google.com>, 
	Matt Davis <mattedavis@google.com>, linux-kernel@vger.kernel.org, 
	Miguel Quintero <miguelquintero@google.com>
Content-Type: text/plain; charset="UTF-8"

When parallel module loading is enabled on ACPI x86 systems with a
ChromeOS EC, an ACPI child driver (such as cros_usbpd_notify for
GOOG0003 under GOOG0004) can probe and send host commands while
cros_ec_lpc is still initializing the EC inside cros_ec_register().

Specifically, a colliding EC_CMD_PD_HOST_EVENT_STATUS (4 bytes) can race
with an unlocked EC_CMD_GET_PROTOCOL_INFO (12 bytes) during
cros_ec_query_all(). Because cros_ec_get_proto_info() does not validate
the response length or packet-size fields, a truncated response leaves
max_request_packet_size and max_response_packet_size at zero, shrinking
din/dout below the header size and causing every subsequent host command
to fail with -EINVAL.

This series fixes four parts of the race:
- Patch 1 holds ec_dev->lock across cros_ec_rwsig_continue() and
  cros_ec_query_all() in cros_ec_register().
- Patch 2 initializes ec_dev fields and IRQ in cros_ec_lpc_probe()
  before calling platform_set_drvdata(), and clears drvdata on
  cros_ec_register() failure.
- Patch 3 makes cros_usbpd_notify_probe_acpi() defer probe until
  cros_ec_device_registered(ec_dev) is true when parented under
  GOOG0004, matching cros_ec_keyb.
- Patch 4 validates the EC_CMD_GET_PROTOCOL_INFO response length,
  protocol_versions, and packet sizes before reallocating buffers or
  updating ec_dev limits, and adds KUnit coverage.

Sibling ACPI child drivers (cros_ec_typec, cros_typec_switch, and
i2c-cros-ec-tunnel) also read dev_get_drvdata(dev->parent) without
checking cros_ec_device_registered(); those are left for a separate
follow-up.

Testing:
- KUnit cros_ec_proto_test (ARCH=um): 70/70 passed.
- ARCH=x86_64 W=1 build with CONFIG_PM=y and CONFIG_ACPI=y: 0 warnings
  across all four modified drivers.
- ARCH=x86_64 W=1 build with CONFIG_PM=n and CONFIG_ACPI=n: 0 warnings
  across cros_ec, cros_ec_proto, and cros_usbpd_notify (cros_ec_lpc
  depends on ACPI).
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.
- Runtime hardware testing: patches 1-3 verbatim and patch 4 adapted for
  the pre-devm_krealloc cros_ec_get_proto_info() were tested on an x86
  ACPI system with a ChromeOS EC running a 7.3-based kernel across boot,
  reboot, power-button boot/wake, and s2idle suspend/resume (4 boots and
  5 s2idle cycles; cros_ec_lpc, cros_ec_ishtp, and cros_ec_usb
  registered cleanly with no -EINVAL, -EPROTO, or invalid protocol info
  errors). Earlier runtime hardware testing was also performed on a
  6.18-based kernel. On chrome-platform/for-next, the series has been
  build-tested and KUnit-tested only.

Tool-generated content disclosure:
These patches were originally drafted with AI coding-assistant help
(Gemini) from failure logs and root-cause analysis, then rebased onto
chrome-platform/for-next with AI assistance (updating two additional
KUnit mock sites for protocol_versions). All commits were inspected by
the submitter and verified with the builds, KUnit suite, checkpatch.pl,
and 7.3 runtime tests above.

Ivan Chen (4):
  platform/chrome: cros_ec: Lock ec_dev during init
  platform/chrome: cros_ec_lpc: Init ec_dev before drvdata
  platform/chrome: cros_usbpd_notify: Defer until EC registered
  platform/chrome: cros_ec_proto: Validate protocol info

 drivers/platform/chrome/cros_ec.c            |  12 +-
 drivers/platform/chrome/cros_ec_lpc.c        |   4 +-
 drivers/platform/chrome/cros_ec_proto.c      |  27 +-
 drivers/platform/chrome/cros_ec_proto_test.c | 258 +++++++++++++++++--
 drivers/platform/chrome/cros_usbpd_notify.c  |   6 +-
 5 files changed, 273 insertions(+), 34 deletions(-)


base-commit: f7f3a34dd8db7dbb19b2373f30a8704997a22a57
-- 
2.98.0.rc2.307.g244b56dba8-goog


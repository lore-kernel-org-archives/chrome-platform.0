Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797752811;
	b=uAVR1PXp2C+wT4bBMDLjpz6SI70JQvALU6qkCeXj61FMzoTyOX9ip4LB2yPN9JoIg412
	 8DSeJdcpBjxXx0dSLAmkeQqRMhYE+39M5ZyJpcYQA3sI1G04X1oKfGS8iHKBXflXOga1F
	 RAgoDjm1d3eZKCw+yAzc7+EDL6L0ynOC2GqogUcfsYlo8AEJ64TUr5LuEDinCsjxDO/s7
	 pJ0DdHzrTpNYvq6xMNAtvojuU6xG8lmAIrRVdouM4+UsLpmB9GEZrVRTXkcdiZei/dGtx
	 xVbelxZEUuoCfRigG5/YmUUYbeJGQJkHeNn2pT0hkC0FrHngAUjtyng3dGFdKyBZVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797752811;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=T5w+t/hblU2cq4r+sCecNoVm8vdYpAc5f16A87rlCvE=;
	b=l01xrFQubS8AZvsaykUEoXQSmz6vrAY/LqodAwpUjVfWDFpAW8DKULK080DPkrBo2MiK
	 l2hPmZnS4iwCttokHHTVgbMC1TiE6YXVZMDrC4QwvO0Wfolc1acovKtUbezubENeBXmx9
	 w1aSW3lEQVEZ7RaOZQwUCdXRYeZp2Z3Kai/jx4r0s7nmE3Kp/Ab524n1ZtA8+lby64ssy
	 DMrNQ4Ctg8VKqSEcaDr7xfrS07wI0Ys4ZDbvTVphcuW9gV3BJ2HAIfo8lh3PNm5pj42eN
	 Ib80Nos9kewL/uv7uyugglPVwOMfBLBweOnfNXL9O0lb8sX5c4Qj3YFZ0PQt69zxuzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f76JSN/L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0978606A31A;
	Sun, 20 Dec 2026 07:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f76JSN/L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D3DB1F000D9;
	Sun, 20 Dec 2026 07:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797752811;
	bh=T5w+t/hblU2cq4r+sCecNoVm8vdYpAc5f16A87rlCvE=;
	h=Date:From:To:Cc:Subject;
	b=f76JSN/L3QjwcM9iFbAZliLeAU9chixlRpLzwyoL1lCqtB9PLe5c91cl621dUwV8m
	 X1cRq5J/0DMaCKnCrZnucwz2h2l51o0DWhVbaKWE2URKokz0WV/Pzk/apEqfCOmeju
	 uW4vGhhNWuCgat5zP6JiL+FPmZKm1aYvMjjU4it4763/aFMpk5CIEb1Ujbl4X+NyyF
	 wUFRBU/4JKNk2VaGyhtlWCkoeVVGcPaQsErf1Fn+7AuJceqRLGsaqea7Cs5LX2bKK4
	 Q99qXNnlKogk/fqZdjxXJQH+3a4uuUR3Aav/UnExoWSowzgjNnzNBwMxkf+3RGtH/F
	 JURuzA5QYTqEg==
Date: Sun, 20 Dec 2026 15:46:47 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: torvalds@linux-foundation.org
Cc: bleung@chromium.org, chrome-platform@lists.linux.dev,
	tzungbi@kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] chrome-platform updates for v7.5
Message-ID: <ayeH5zgtg6a1qdAx@tzungbi-laptop>
X-Mailing-List: chrome-platform@lists.linux.dev
List-Id: <chrome-platform.lists.linux.dev>
List-Post: <mailto:chrome-platform@lists.linux.dev>
List-Help: <mailto:chrome-platform+help@lists.linux.dev>
List-Subscribe: <mailto:chrome-platform+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:chrome-platform+unsubscribe@lists.linux.dev>
List-Owner: <mailto:chrome-platform+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="mn1S7+fL+M6YzeaD"
Content-Disposition: inline


--mn1S7+fL+M6YzeaD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Please pull chrome-platform updates for Linux v7.5.

Note that there is a trivial conflict in
drivers/platform/chrome/cros_hps_i2c.c with:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom your tree (via linux-next[1]), as commit 2c1aa3d09aad
("platform/chrome: cros_hps_i2c: Fix use-after-free in release() after
unbind") switches `hps` from devm_kzalloc() to reference-counted
kzalloc_obj(*hps).  Please keep the kzalloc_obj(*hps) version when
resolving.

[1] https://lore.kernel.org/all/avtZDbrv2YL6kfQR@sirena.org.uk/

Thanks,
Tzung-Bi
------

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git t=
ags/chrome-platform-v7.5

for you to fetch changes up to f7f3a34dd8db7dbb19b2373f30a8704997a22a57:

  platform/chrome: of_hw_prober: Support trackpad probing on Tarkin (2026-1=
2-12 20:37:44 +0800)

----------------------------------------------------------------
chrome-platform: Updates for v7.5

* New

  - cros_ec_ishtp: Emit a uevent on EC_HOST_EVENT_PANIC.
  - of_hw_prober: Support trackpad probing on Tarkin.

* Improvements

  - cros_ec_proto: Retry commands on -EAGAIN, guard protocol v2
    fallback, propagate feature probe errors, and add corresponding
    KUnit tests.
  - cros_ec_sensorhub:
    - Prevent sample and FIFO timestamps from wrapping into different
      overflow periods across suspend.
    - Reset timestamp history on EC/AP time mismatch, ODR, or mode
      changes, and clamp clock drift slope.
    - Drop out-of-order sensor samples.
  - cros_ec_typec: Enforce priority-based alternate mode selection.
  - cros_kbd_led_backlight: Use the matched ACPI companion handle.

* Fixes

  - cros_ec_rpmsg:
    - Validate response length.
    - Record last_event_time on host events.
  - cros_ec_proto:
    - Reallocate din/dout buffers atomically.
    - Reset msg->result before sending a command.
  - cros_ec_typec:
    - Fix ABBA lock inversion.
    - Re-register cable when late SOP' discovery arrives.
  - cros_ec_chardev: Set .owner in chardev_fops.
  - cros_hps_i2c: Fix UAF in release() after driver unbinding.
  - wilco_ec:
    - Reject out-of-bounds property length.
    - Fix device reference leak.
  - cros_ec_sensorhub:
    - Check FIFO read response length.
    - Fix off-by-one shift index when updating timestamp history.
  - cros_ec_lpc: Fix readmem bounds checking.
  - cros_usbpd_notify: Check ACPI companion presence in probe().

* Cleanups

  - Use KUNIT_EXPECT_MEMEQ() in KUnit tests.

----------------------------------------------------------------
Andrei Kuchynski (2):
      platform/chrome: cros_ec_typec: Enforce priority-based mode selection
      platform/chrome: cros_ec_typec: Reorder altmode registration

Aryan Sinha (1):
      platform/chrome: of_hw_prober: Support trackpad probing on Tarkin

Bin Luo (1):
      platform/chrome: cros_ec_typec: Unlock before typec_altmode_vdm()

Chad Aldreda (1):
      platform/chrome: cros_hps_i2c: Fix use-after-free in release() after =
unbind

Cheng Yueh (1):
      platform/chrome: cros_ec_rpmsg: Record last_event_time on host event

Daniel Balint (1):
      platform/chrome: cros_ec: Fix alignment of ec_params_pwrmon

Ian Rogers (1):
      platform/chrome: cros_ec_chardev: Set .owner =3D THIS_MODULE in chard=
ev_fops

Jiale Yao (1):
      platform/chrome: cros_usbpd_notify: check ACPI companion

Juntao Hu (1):
      platform/chrome: cros_ec_rpmsg: Validate response length before copyi=
ng

Maoyi Xie (2):
      platform/chrome: wilco_ec: Reject out-of-bounds property length
      platform/chrome: sensorhub: Check FIFO read response length

Masaharu Noguchi (1):
      platform/chrome: KUnit: Use KUNIT_EXPECT_MEMEQ()

Matt DeVillier (1):
      platform/chrome: cros_kbd_led_backlight: Use matched ACPI device hand=
le

Satyam Gupta (2):
      platform/chrome: cros_ec_sensorhub: Unwrap sample TS relative to FIFO=
 TS
      platform/chrome: cros_ec_sensorhub: Reset TS filter on EC/AP time mis=
match

Scott Collyer (6):
      platform/chrome: cros_ec_ishtp: report EC_HOST_EVENT_PANIC to userspa=
ce
      platform/chrome: cros_ec_sensorhub: Fix TS filter history shift index
      platform/chrome: cros_ec_sensorhub: Clamp clock drift slope to MAX_DR=
IFT_PPM
      platform/chrome: cros_ec_sensorhub: Reset TS filter on ODR or mode ch=
anges
      platform/chrome: cros_ec_sensorhub: Increase TS_HISTORY_BORED_US to 2s
      platform/chrome: cros_ec_sensorhub: Drop sensor samples with past tim=
estamps

Shiva kumar Martalu Gachanti (1):
      platform/chrome: cros_ec_typec: Re-register cable on late SOP'

Tzung-Bi Shih (9):
      platform/chrome: cros_ec_proto: Reset msg->result before sending comm=
and
      platform/chrome: cros_ec_proto: Retry sending command on -EAGAIN
      platform/chrome: KUnit: Add tests for retrying commands on -EAGAIN
      platform/chrome: cros_ec_proto: Reallocate din/dout buffers atomically
      platform/chrome: cros_ec_proto: Guard protocol v2 fallback
      platform/chrome: KUnit: Update test cases for protocol v2
      platform/chrome: KUnit: Add test cases for protocol fallback
      platform/chrome: cros_ec_proto: Propagate feature probe errors
      platform/chrome: KUnit: Add feature probe unsupported tests

Wang Yang (1):
      platform/chrome: cros_ec_lpc: Correct readmem bounds

Yige Jiang (1):
      platform/chrome: wilco_ec: Fix device reference leak on open failure

 drivers/platform/chrome/chromeos_of_hw_prober.c  |   4 +
 drivers/platform/chrome/cros_ec_chardev.c        |   1 +
 drivers/platform/chrome/cros_ec_ishtp.c          |  43 ++-
 drivers/platform/chrome/cros_ec_lpc.c            |   2 +-
 drivers/platform/chrome/cros_ec_proto.c          | 167 ++++++---
 drivers/platform/chrome/cros_ec_proto_test.c     | 433 +++++++++++++++++++=
----
 drivers/platform/chrome/cros_ec_rpmsg.c          |  11 +-
 drivers/platform/chrome/cros_ec_sensorhub_ring.c | 122 +++++--
 drivers/platform/chrome/cros_ec_typec.c          |  89 ++++-
 drivers/platform/chrome/cros_hps_i2c.c           |  74 +++-
 drivers/platform/chrome/cros_kbd_led_backlight.c |  30 +-
 drivers/platform/chrome/cros_typec_altmode.c     |  27 +-
 drivers/platform/chrome/cros_usbpd_notify.c      |   2 +
 drivers/platform/chrome/wilco_ec/properties.c    |   2 +
 drivers/platform/chrome/wilco_ec/telemetry.c     |   3 +-
 include/linux/platform_data/cros_ec_commands.h   |   2 +
 include/linux/platform_data/cros_ec_sensorhub.h  |   2 -
 17 files changed, 813 insertions(+), 201 deletions(-)

--mn1S7+fL+M6YzeaD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS0yQeDP3cjLyifNRUrxTEGBto89AUCayeH5AAKCRArxTEGBto8
9KoCAQC3oXu+JU+465GoTHWlCo9fmwAsN2o6qvWM/1W9ga4SlQEA2zsJExiFkj4t
dzoUwCGfyvp0B2+Hxxe+e55ghZ1hfA4=
=J2CE
-----END PGP SIGNATURE-----

--mn1S7+fL+M6YzeaD--

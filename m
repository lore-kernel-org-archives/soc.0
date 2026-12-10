Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862693;
	b=P7ivy3+kpGuwEivN6s1dZlVrgDkudSGhEFfxEz0OLuivr/rJWr2i2UJZ4gw2/im/+SY8
	 pi0fnK0g6a2RQgHEZjtWAw1CnPn77fpkPXQzzgBAAqPNIyj0AoOjLg2dWExdw/0eDs8Dk
	 X0ID7gD5icWcZN8wQ6n1bnzrafn6bdhVCZY/UJci5E/yKv5tN5A/XSwqEOH+U1kcxZrFk
	 8MgY2BOjYDEDy/0PJkKLejiRjPn/r4eGGyoh9KOM/xsERIR7PZVnBaknALNGH/JYr+3cN
	 tYJl3Ji4DZVCi0Aoirnkzs6TQlPXWLoBXDM/AwZeEd35Ujgy5OrcA8URG2qEq2Q6hiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862693;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fvKJRAqOGQkbT9kDSLlTCI37mrIpS37v4cLC74HkEdo=;
	b=euSOLq8Pg/YT5x7yAZdDZeKKJ5BpPFZz9QtHpDnwc9Pk6RwHkRRV14Ynor3bOB6Ig2At
	 oLtSSolIPPrXPM9sfXM+FXSpZEVnzJWMC4qPn5VokLzO6Ukx7PF+FyxX9Yv1B7p6YI7C2
	 MZt0CcE9MXYPQOv8p7rm2A3M+IyXQ7cK7RO89OOMS0SYDqNnIHsPD80BmKtLF2DjiEUYw
	 fyPurcdN0oKYcT+GNLdQF3hOZ4tHb0RdGm9vH3uBcf/4d/eLvZniJRHN4eSuEk5xWT5oo
	 CO7n8bjlxK/UmGdIKBHK40ZFty+k9Qnawciy5PpgOTjhxA1garwvYsiFAnvjvoVzH3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ei9JKmwm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172BE606A31D
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 00:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ei9JKmwm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A371F00A04
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 00:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862692;
	bh=fvKJRAqOGQkbT9kDSLlTCI37mrIpS37v4cLC74HkEdo=;
	h=From:Date:Subject:To:Cc;
	b=Ei9JKmwmO0+RDHJyfMFBXQFoQy1nJzGUA2ugBdL2kuUmdC72Iqc/5MdpfBCMshdoN
	 wApFn+J8zprx3gzDPfrKdiyXiZ9UjQPmwj78pBz7u40iVK37bmlcmF1g2W3nj0/xoL
	 HqfgxVgOQiuBcJLaAKRxmQIoayLmHRmopguJrPLhbgTNb6cWLnk+T43ZgIczfVQ3TA
	 dW7JAFgub9oIX0Kk2GuzTq5OmppROlFQWQgMZkDkxymMjRFxt6334sbxVkYzfHTWYD
	 n2ftSyu9PgArkY53SsTPnYSVWmdMKjmEcY74TYibTm8z4/5mNMRyiwAJIix7rLI79R
	 oBR83s2twYqIw==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so3653751fa.0
        for <soc@lists.linux.dev>; Wed, 09 Dec 2026 16:31:32 -0800 (PST)
X-Gm-Message-State: AB4q+uGx5esr+R8sOxhfUK0IcrVDkZynqHma660R+dZzJkxu6NrSqFxo
	RVSaQDWmBLATs5NGF/7shMvgnj0f074TBOnpALwLFjH/mVwzlYN1qsfwB0qct8bFZatVMrbN74S
	0QohqvcG3/YZyvh66tonKLITFLqYHN8M=
X-Received: by 2002:a05:6512:3983:b0:5c3:9ff6:9b72 with SMTP id
 2adb3069b0e04-5c418fd65afmr191000e87.22.1796862691642; Wed, 09 Dec 2026
 16:31:31 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 01:31:19 +0100
X-Gmail-Original-Message-ID: <CAD++jLngBhDPkAFb12-VXAQWesX9Yg94Q8wNDwC_RxcgGYL9Mg@mail.gmail.com>
X-Gm-Features: Aa3M54pRltFb2-uKf8lvurKxcl7j5hK1Cea8_FjVlgdqayZkfl_jtSLpPLDp3iU
Message-ID: <CAD++jLngBhDPkAFb12-VXAQWesX9Yg94Q8wNDwC_RxcgGYL9Mg@mail.gmail.com>
Subject: [GIT PULL] Ux500 DTS cleanups for v7.5
To: soc@lists.linux.dev
Cc: Linux ARM <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi SoC maintainers,

I am trying to get these old device trees (some of the oldest) free from
warnings iteratively.

This is a big set which makes the kernel a better place.

Details in the signed tag. Intended to be pulled on top of earlier
DTS changes to these files, which I guess is the DTS branch
anyway.

Please pull it in!

Yours,
Linus Walleij

The following changes since commit ce2efbd2e360243deaf4b2a7502714da1a50d06d:

  ARM: dts: ux500: Remove DB8500 EPOD regulators (2026-11-22 10:23:53 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-nomadik.git
tags/ux500-dts-cleanup-v7.5

for you to fetch changes up to 297560cb32428b48a594f1f812d8d2f46b4f3a59:

  ARM: dts: ux500: Connect the AB8500 ULP PLL supply (2026-12-10 01:10:20 +0100)

----------------------------------------------------------------
Ux500 DTS file changes for v7.5

This set is essentially starting to remove device tree
warnings that bother us in the Ux500 device trees.

- Unit addresses on memory nodes.
- CPU cooling in a map node.
- Thermistor names and dangling pins (using reserved
  word "gpios")
- Drop unused clock-frequency from all I2C peripherals.
- device-chemistry rather than battery-type for simple-battery.
- Sharp proximity hysteresis shall be bytes.
- Unit addresses on DSI panels.
- Drop unused io-channel-ranges.
- Rename SD regulator nodes so as to avoid reserved "gpio" names.
- Drop unit addresses on GPIO keys.
- Correct clock names on the PL011.
- pins rather than ste,pins spelling error.
- Fix camera unit address.
- Use proper I2C bus node names.
- Unit addresses on some memory-mapped peripherals.
- Fix all Nomadik clock node names.
- Move the pin controller out of the simple bus, it does
  not have an address and no unit name.
- Move other addressless devices out of the simple bus.

The final patch adds a missing supply.

This is applied on top of the previous power domain pull
request.

----------------------------------------------------------------
Linus Walleij (20):
      ARM: dts: ux500: Give memory nodes their unit address
      ARM: dts: ux500: Put CPU cooling properties in a map node
      ARM: dts: ux500: Correct HREF thermistor and pin group names
      ARM: dts: ux500: Remove bus clock rates from I2C peripheral nodes
      ARM: dts: ux500: Use the standard battery chemistry property
      ARM: dts: ux500: Correct STUIB magnetometer supply names
      ARM: dts: ux500: Encode Sharp proximity hysteresis as bytes
      ARM: dts: ux500: Give DSI panels their unit addresses
      ARM: dts: ux500: Remove unused IIO channel inheritance on Janice
      ARM: dts: ux500: Fix SD regulator node validation
      ARM: dts: ux500: Correct GPIO key descriptions
      ARM: dts: ux500: Correct the PL011 functional clock names
      ARM: dts: ux500: Correct the STMPE interrupt pin property
      ARM: dts: nomadik: Correct the camera I2C unit address
      ARM: dts: ste: Use valid I2C bus node names
      ARM: dts: ux500: Correct memory-mapped controller unit addresses
      ARM: dts: nomadik: Correct cache controller and clock unit addresses
      ARM: dts: ux500: Move the pin controller out of the simple bus
      ARM: dts: ux500: Move addressless devices out of the simple bus
      ARM: dts: ux500: Connect the AB8500 ULP PLL supply

 arch/arm/boot/dts/st/ste-ab8500.dtsi               |   1 +
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi               | 147 ++++----
 arch/arm/boot/dts/st/ste-href-family-pinctrl.dtsi  | 369 ++++++++++-----------
 arch/arm/boot/dts/st/ste-href-stuib.dtsi           | 151 +++++----
 arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi   | 136 ++++----
 arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi   | 110 +++---
 arch/arm/boot/dts/st/ste-href.dtsi                 |  19 +-
 arch/arm/boot/dts/st/ste-href520-tvk.dts           |   2 +-
 arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts      |  10 +-
 arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts        |  10 +-
 arch/arm/boot/dts/st/ste-hrefprev60.dtsi           | 107 +++---
 arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dts     |   2 +-
 arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dts       |   2 +-
 arch/arm/boot/dts/st/ste-hrefv60plus.dtsi          | 363 ++++++++++----------
 arch/arm/boot/dts/st/ste-nomadik-nhk15.dts         |   4 +-
 arch/arm/boot/dts/st/ste-nomadik-s8815.dts         |   6 +-
 arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi      | 152 ++++-----
 arch/arm/boot/dts/st/ste-snowball.dts              | 363 ++++++++++----------
 .../boot/dts/st/ste-ux500-samsung-codina-tmo.dts   |  13 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts  |  14 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts  |  16 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts  |  18 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts  |  19 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts    |  15 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts  |  15 +-
 25 files changed, 1028 insertions(+), 1036 deletions(-)

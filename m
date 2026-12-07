Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633949;
	b=SopnaGyv8avh1nLkt5OdQPx0DK6zI1BlP06283aDSCLLslLA64WUCJKk8LjcC0+xfBBP
	 SCi9aZLAjeKJKITQhIjptslksUARpxFhs9pCUOWhi3FVkLfE9PuReX5EGk0RewCBQdyA1
	 1Fp8depHZnWBDilioZtkE7Fnu11XdWYFxZ+ZmzATN/ziXbDJYT26QThVYqhXpwcn38vne
	 M770uTkWY2W5GBlCwpFGT83+M/SlydOqyOGjV/S2clh3WIYqq0s5FzgcEAq/er1JgDZwO
	 LKoB6Rairn8sXfn1z3JgXqUihfdPNkF2Chck+Ux1GoS+8yQy94UK2eOuYwVIYG+Ybag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633949;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=++rH0/012y6T0UpJ6Adk2jYsjDW3PvB5CxE5lKB0HKE=;
	b=C7k061Eifkzl34011SLq8m6Vpv0myQeqkDioFgOwmEMtfgIjti/1xKmypkz3QBlplr+i
	 C2eCqljuZGD365hSvNGl2/161J6l6l3nvOxg27hanSWubr8oVch0pT39fX/X8Ij8k+iYj
	 lH2WJd7xe00QtD99Z7I9ULXek714eBjI/ZcD8MaixEkNVOWju9k24PKdaWJ5ZnjYRQ5BZ
	 vp8GF9Rd2JwCSpslUSJFwZzWMWjpimiG4yMv1P20Qzjhef74FMjW9VXAQGwl8dDCtjedO
	 iKzo74qJ40HG8jwPLJknppeu3NGDDJYyr+g3s9298QrTf/OrqZWFUMl4IM35Drbk70w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OVZtLult;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EA7606A33B
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 08:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OVZtLult
Received: by smtp.kernel.org (Postfix)
	id C2DB61F00A10; Mon,  7 Dec 2026 08:59:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796633948;
	b=pzc8H5ykO7r8yDMczjZttLE+msVUZxO1WscxJkazgGxTRze4SS84YmbtPCKZcJ2Bgt7x
	 hT4NEayc5lN/KiqzqL+zUpr+6CsNlhxegA/lVA3R/jy5RlMq+JlAqNkbKf1Zt0NXZWU+M
	 CR/DCfFOXet13m5SqZT47eX5cdZETLo8yWFbDQ1UPyr7NaP0A86Jfu8H1mJeR3CYP1wt5
	 u2mxSrF+oERJmlS+DdUx/c6onX7rRX4H4L+jE9OoOdcbT+F6i2yegviFQjMLwcGkoHxqw
	 sqsA0xs1Uj0BQvAggmtYFIf6zJKURr+CXxEqIvxq6g3ensn+Ou7vqLP8MzuhLGSR7JA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796633948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=++rH0/012y6T0UpJ6Adk2jYsjDW3PvB5CxE5lKB0HKE=;
	b=eTVDwyHZimMcShgjUSDzuWGvd2Z9IHb+n5D/7oY25qXk6hR3N7oyGZpYULZypyXFcSRs
	 4/P0oFw3dRyxD3kAZhfpJ9/n4LRAT+/HF5nYIIM8hHn8KDKrJw9NRNsEMKdg6OAzfK3A/
	 A/xXyUAzyyipp4cYAgJna2/W2e6IQDVl9j7Ugee35RZXbBHuRPIHKNJtXhuPxcccmVuOw
	 Pwsu3TBYIpUFQd2t/vC+LKhPI0/mAdcEHl54WrTN6PoJhqs90yfqXIC9IoS/FCJjD9uUE
	 ywlR2wB8BlAo+lKIaShcW3feZreVERO1gaGz15HNsoEsF2eDMb/tefnee+8FYCu+X+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OVZtLult;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C85F21F00A12
	for <soc@kernel.org>; Mon,  7 Dec 2026 08:59:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OVZtLult
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org C85F21F00A12
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1849179f8f.1
        for <soc@kernel.org>; Mon, 07 Dec 2026 00:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633945; x=1797238745; darn=kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=++rH0/012y6T0UpJ6Adk2jYsjDW3PvB5CxE5lKB0HKE=;
        b=OVZtLultH3Qy/b5GWSARaEmIn9WhsyVGYGT/JFoRl0ftSuwdj8meWbcmZl1aaNNQs4
         HIXbcMrShm5TrF+LUhdWYbxgVZzXxuaLVxSWOvQKp/QMmXxfOnBANI9AoEC63C7C25Zi
         XFYLNTFvGZ0Ir139Ev6Hk0GdRZxM1YcvT5itoNh2/cZqrizlKpW0nQqS/5nbP/wVwRak
         27+cDXH6GIYoG/aWK3f8NyyMrR+vHkTXEmefZmSNK32cxcZZzzl6PcQCMWi9l0AEH+Z1
         ktkGap2vNVc7q7l8Hi/prV8gp19nB21hN8GMik+cMAO9rSWV6R8AyIeiIvYht1Om2Z7t
         MbOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633945; x=1797238745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++rH0/012y6T0UpJ6Adk2jYsjDW3PvB5CxE5lKB0HKE=;
        b=gIaQNlaFPYkrxK7KfyKie4mtGUbOEI8E7lVe2kfkqHkBKE0N8l+CgEMSUgCKBPqJlN
         4f1nk5ZCCzmK5c1olm34SITy5EXo5QNkSD7d9Ki61mdSnDbFaYJ5SowQJL22uqSZo166
         xtK9VE6hAhGOxni08RhsFwytd0UZEBZniy+O5lWkFPMWlU2Bk/LeBj7qOSCXtXCsJKlk
         arKhZKNH+Tei28gGluDbwtQscCEkXAkhMMRpBMev4GPf6sc1+f7lIZLlRZUmEBpSuTVA
         Zykphp30/Pep15HdiP2wVf+/tJ8gSluhYLnIqRQL0Wil3NgPMH/+2bHh+WR9NUdZj3fh
         JXrw==
X-Forwarded-Encrypted: i=1; AL+hErE0+emvlBVxomhdUeaD0Tx0hVH2Xl32ChKPdw6tN5PN9jRO16NrgVVGB1QRhAJy5zRLph0=@kernel.org
X-Gm-Message-State: AB4q+uE7vkafXTe99bvlRqvNmtSSqo3NgnY6R5Pf3lcZHHtrI3KsGLD5
	VUuYcjYAFeDFPIWUFa9GkqBMugxo8585JTEot+4FPIy2Xf/bwV8xej2uUt4XPXPiN7I=
X-Gm-Gg: AZFdTZfBVPa+quMIS2BaWxdNeSx+3nGe/FlMj6w5nV8npzgnq68OFuCzJCk3m/MZ3VQ
	hxB2HHtq8tvtUtaNbas2zmzg5uF2IZcYTwhx7RAo7+bW3+2SohZKNccKs/G9I2NcjqbZeCf6WDR
	NtYh6NFP0qAjJss+adZPig/lB/+F80vCCq+ywRNZscFr1O41RCqDJ5JjQTN8ANZMSLan/QyAYyZ
	f9D+cSg79WaYhMBana4EIzo8DPouPZFXbsqOfh4M00SpN9w+BIo/1UNug3n26ZXaQsHhycL2o6Y
	+EtlGUrGo0sqnWU3Wmwed4j7fS1Mz3XoxXs+fgZl81lnWVHR10LL5tp3ZT2I/+zneh7o+R8qtaD
	Nu0pDIgaAYrZer4EyF2GAFF29KI9ONf2JTWsr0LDtQ9xuMR0J9XAR+8cwr9sp08kQDU3C30g8rx
	kxHbto5GH3iYfXk60r9kJXKyeS5Fz74yx4yR8tN9PPhSY+fZpqAPGWC9lUbEKfpaK87apt4QBtI
	wvcpxjbI1Tjo09xmNaeiLkIWsmYdoM9ilC1uM3Hk/mID1KqD2z7wiyJoURniavjqB9sK7g6sieQ
	HCYRih7OR8dxf5XkJ76k+cwUf4qQ8AD2dQx50/mRP0zlTp3C1LxIqHXSjD+t
X-Received: by 2002:a05:6000:2c13:b0:494:bf39:21a5 with SMTP id ffacd0b85a97d-4d1e8611ea0mr18060012f8f.10.1796633944618;
        Mon, 07 Dec 2026 00:59:04 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:04 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v6 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
Date: Mon,  7 Dec 2026 10:58:42 +0200
Message-ID: <20261207085848.397481-1-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Tibbo LTPP3G2 is a board based on the Sunplus SP7021 SoC:
https://tibbo.com/store/tps/ltpp3g2.html
It is the platform that underpins Tibbo's industrial IoT products.

This series adds board support:

 - Patch 1: vendor prefix for Tibbo Technology.
 - Patch 2: document tibbo,ltpp3g2 compatible string in the SP7021
             board binding.
 - Patch 3: add device tree nodes for SP7021 peripherals that have
             drivers (PWM, watchdog, eMMC), plus a label on the
             gpio-leds node so board DTS files can override it.
             Also: move memory@0 to the DTSI (512MB is fixed in the
             SP7021 package), and remove unused board-specific pinmux
             nodes (emac_pins, sdcard_pins) from the DTSI.
 - Patch 4: enable SMP via PSCI 0.2 (SMC) on the SP7021.
 - Patch 5: add the board DTS for the LTPP3G2, covering eMMC, a bit-banged
             I2C bus, PWM, watchdog, and two GPIO LEDs.
 - Patch 6: update sp7021_defconfig to enable the drivers used by the
             LTPP3G2 and correct a few defaults.

All six patches are acked: patches 1 and 2 by Conor Dooley, patches 3
to 6 by Qin Jian (SP7021 platform maintainer). SoC maintainers, could
you perhaps take this series through the soc tree?

Tested on LTPP3G2 hardware on next-20261204.

Changes in v6:
 - rebase on next-20261204
 - collect the Acked-by tags from Conor Dooley and Qin Jian
 - use the usual subject prefixes: "ARM: dts:", "ARM: sunplus:",
   "ARM: configs:"
 - patch 6: put sp7021_defconfig in "make savedefconfig" order, and
   drop CONFIG_ARM_PSCI and CONFIG_NVMEM (both are selected by other
   options); the resulting .config is unchanged

Changes in v5:
 - fix a problem reported by sashiko-bot:
   - update patch 3's commit message to explain the removal of emac_pins
     and sdcard_pins (unused board-specific nodes not belonging in the
     SoC DTSI) and the move of emmc_pins to the board DTS

Changes in v4:
 - fix problems reported by sashiko-bot
   - fix PSCI method: use smc (confirmed by boot log: "SMC Calling Convention v1.0")
   - move board-specific mmc0 properties (bus-width, non-removable, etc.)
     from the SoC DTSI to the LTPP3G2 board DTS
 - fix similar problems, i.e. nodes that don't belong in the DTSI
   - move emmc_pins pinmux node from the SoC DTSI to the board DTS
   - remove unused emac_pins and sdcard_pins from the SoC DTSI
   - move memory@0 to the SoC DTSI (512MB is fixed in the SP7021 package)

Changes in v3:
 - fix problems noted by Krzysztof Kozlowski
   - put the Tibbo vendor prefix in correct alphabetical order
   - remove bootargs from chosen
   - name DTS nodes correctly
 - fix problems reported by sashiko-bot
   - add tibbo,ltpp3g2 compatible string to sunplus,sp7021.yaml
   - rename i2c_tps to i2c
   - rename system-led to led-0
   - rename sg-led to led-1
   - add the missing pinmux node: pins_uart3
   - fix pins_i2ctps: use SPPCTL_PCTL_L_OU1|ODR, not L_OUT|ONV|ODR
   - fix pins_btuart: remove SPPCTL_PCTL_L_ONV from BT UART RTS
 - don't disable CONFIG_SMP, instead enable CONFIG_ARM_PSCI
   and add psci to sunplus-sp7021-achip.dtsi
 - increase i2c-gpio,delay-us from 1 to 5

Changes in v2:
 - fix issues spotted by sashiko-bot.

v5: https://lore.kernel.org/all/20260924164922.117236-1-ag@ffroot.co.za/

Andrew Gaylard (6):
  dt-bindings: vendor-prefixes: Add Tibbo
  dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
  ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
  ARM: sunplus: enable SMP via PSCI on SP7021
  ARM: dts: sunplus: add Tibbo LTPP3G2 board
  ARM: configs: sp7021: fix defaults and enable existing device drivers

 .../bindings/arm/sunplus,sp7021.yaml          |   2 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   6 +
 arch/arm/boot/dts/sunplus/Makefile            |   5 +-
 .../dts/sunplus/sunplus-sp7021-achip.dtsi     |   9 +
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |   4 -
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 193 ++++++++++++++++++
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi |  74 +++----
 arch/arm/configs/sp7021_defconfig             |  30 +++
 9 files changed, 276 insertions(+), 49 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549407;
	b=U0MeRV0Wj0Lcmxq3IE6QAjvif31D7oCt++jNCvYnrHKpM1zXhsLGihnH8afvCoPf6HVS
	 Sy2H3xqvwDb4+ffFSzeQQVRRVhEjONYZn05f2lv6657Q+SsbZHptZdhmfFf7qzp+HUJUX
	 jG5JxgjJ+9IoQv4rclPjyo6uDSYBhE+0bWnj4vFkyS9EDT1X6ZhYIHBeek2NahhOGbKXS
	 2OvNZJ5Obq08G9PhNlhiboZGcJ3z5obU9qZdhVCKT8ZidQxBhawFI5XiEGJ9juVHewzAp
	 hXInj/ib1LwvxE6X0+0hfLW+X8UTLOqPssGZ6zqxj+4C94HqpQnn8yn+zdx4A+TlZng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549407;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IMwQ4E+83fkY/NAoPPI3s3Z8j/xG0LIpckI3A4f5dmQ=;
	b=G9AHS8RckRsXBIp28vg8GKvn6bhU3roooGyjNwJ69JrJ1peCTGn+RzlymYKnEgbqDGHH
	 4HLTFLcAbKUIdBsd5WfRjj8S1k97Tewb9aSdktgc0CQeST4mzRy/PFFC40d2x2sEANm+h
	 r44ZcKL8Ps8kfhD9N5L1dYOeB/dozk6Z3NrKGe3FShkFUZcm6a59NSaohFfpFrkqb9lB9
	 +Z5+oae3n/5FHY9swV9qX6svWMAto5FM8E8Ps3wUdG7KspuTi2Mob2L/1kYHnKFxB+2/k
	 giPMlF1bTtDFkKCIq0PaFswNK/aD5yf7ZjQ9ZH1o4rtUWEPJOLiRBjIP58UB2bjtMbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b46ud02n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5FC606A330
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b46ud02n
Received: by smtp.kernel.org (Postfix)
	id A26271F008B4; Tue, 29 Dec 2026 13:03:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549407;
	b=2Otgpo5SMwj8DrNr9tUnnCMdZ76sNBICz9wfgdoP9TjWePdEW0ztzxvkhVpmdbWuGXD1
	 v8rbrMDqb9l+QaDmW/dLm29AogBLiQdZRBqSnmd+e9P1dfO+hnBdSLPnvEIkcGjBi3zri
	 hedgNBr8eSFKhor6dRd0fU1/5bLu2lHIylMRb4P2QzpbySHrdXUZlpbSyCrE8d+qtL1nX
	 nDkP6bCFYZNEnmXQ7Uq3JWVdXAWPMd9Yj0PSTOWrZ8dUVDy/aF7D+eiT43+kA3kGIhsAv
	 0lcWRFrdREK8UDYwnmKSnGIRBMXKW1py0MxusIMFYHSl/z5kNtDEXl/PA0RpXgImMxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IMwQ4E+83fkY/NAoPPI3s3Z8j/xG0LIpckI3A4f5dmQ=;
	b=psaucDYbK8gMePDxbBYoMxzeQK5dYLYjPLy5mFDJClkJvdPY0TRPakCPapvwIxkUon8i
	 itv+vmnqg2ZC1mT44Y/6f6v5R7oYRgfXMWzh2/7f9eIl7RPMEu4a41VJZa/zobG2IXrMZ
	 yhWYbCmAcViNwwc+Pq4hwznEnxh9SBv0dD58SXpWy5dn0r3OLykMDrnmO4IKjhPQFfWCq
	 D9mW1Uk2OETM3SxcbXsy3qqJAblK2hzs9oaqQ2dltC4L2LQ3sN6CJdOU5OEo7ELaF3E0P
	 D04YFaEIuT5dL9oBKixavpMLm6KCf8NPl1yYgmtHMzH32k2CgPjPEg1ZsjxiVkMAX3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b46ud02n;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EEC1E1F000DD
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:03:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b46ud02n
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org EEC1E1F000DD
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd69954c755so4789633a12.3
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549405; x=1799154205; darn=kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMwQ4E+83fkY/NAoPPI3s3Z8j/xG0LIpckI3A4f5dmQ=;
        b=b46ud02neVEL1RuLWyUCe+ytcBYhTylMne24NL+2dqthxziLL/Td3DB5P1J4YO/8AX
         QoN5KKpCeFkR5qFQnAnY3AN91GA6KBxpWN5Xvzg8r2XZba43ToIeTdxg0tpxT/j0hq8S
         FUqcHJrlpEGEKvdTb1Vxz+KNu56YQ0cSX+YuFcn6/ZB7hjo6PLdgkMgqn9SabMOYb/cz
         T1gpmT+S0oDITY5ppVu0HWZ8dmrLCv1TBmyDm1nnXmTKBc9jkLs9RKdVLqrYwaFqfnoL
         KeGcNe4oweK3tsZjeheHwPPePGzUW1t6HFn6OQICYabkitS3fXjjo9QAhg6IqbNUGTCv
         iFBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549405; x=1799154205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMwQ4E+83fkY/NAoPPI3s3Z8j/xG0LIpckI3A4f5dmQ=;
        b=fx/nK1Fl3ZXrKznp82Fl1miU9gzp5YFj6Nx/hF1W6143ZLq4HI32QyChYL3bgIJ3yW
         JouBql5m2+Gd6lNlIrf1Nd0gdDmEVsVpUCNfQlOKayP/gjC6oCuKGBaOL6GRI+GdFSZ1
         MGw4CM5D2VGddbblJYf8fN1wY37E6MUVPT9eOv5pP3ifeD0sJpuSsngdmt8eIrwuNYLW
         VMJrPJ2TRz/QmdSMfg8dZ0p7F/Ga4kndwwWt0HmIMT6CBpMmGHV9D2LZ0tMWk0qgyhDM
         D443agJ9oPWKsAQOc1C7ap+i4UPI4p4hPuxjPtZ9LJZb3WIOt5JSYQdA/Ue01rkZvppV
         X5zA==
X-Forwarded-Encrypted: i=1; AL+hErEQS094isE3P4VCIdDym8WMUtZQRTiBPtQT8x6rNyxyT1g05NSKqIUJvcjBkmcHZ5JaF8s=@kernel.org
X-Gm-Message-State: AB4q+uFff+O5G0v+z5VnXB6OwQxmF3qCkVIJz5nvxE6Vwp6t5ZH7jeMZ
	dgbDG+PVWzie6Tgvx2LtFi6yobkXRnnEVB/AYS50/ZmWvbWWL9TedFPnhx2skXqAvNk=
X-Gm-Gg: AZFdTZf10f3eHOfZqzQ3jtKnvh4WF89atk3KUGTuQ695w+laJYNfdOvUnESiXx99HmM
	xlS7TjA+HPX/vLV/u7/jgUl3mldBgkp2NdOvL8TbbdWNGRryRro+bXqKtGJB9nWovmZBkXPTDrO
	JxYQgc42AKO9Gj3LP+9/Qe5coFxzQIkQYavIszcnKx5yBRJtFkNizFGnrGiURgsCwflwZDzYOI5
	WwjHhHxlsnrTT+WC3wwEDKkFcvcpPRVqKCSvis5IOX1wqPAJcpnxBATsvhPx+TjO6wnq8TljpGf
	LjkXlDhgs5NZGUCwELMKL80t9NUZVoaUvyZKL+ovkTUa+BosrxGAnmhNcP1MxuU8nADob/KkNIn
	u5SVn6QOFNURkNzMkeTBOFkDTQgzWa7tlAB4V9nu3qV/9s0JpUbHRK3TjIrBzWzPBy1JcMrNETz
	HlNa+2Wir/4NFD4XDKexjgn17lW1IkNTR/itsu454w3Q7wTFY0HXErmGv8vkVIJR+Qvm8yuGcX2
	lZlsgAQeev6ihBWLTNUDuUgUTKxbonSrsV55PVbwtUitZNhpvSFQ61zMZhqHEFUwM5IhEgKAMDt
	UuFqnV++bIy9eVuPp5rEHtw0qdJab4oCIY1R3h7BuTtmEaWYprB/rCMmgz7pVllTHbm8Pn05ahr
	tm9Z7
X-Received: by 2002:a17:90b:4d86:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3bbbb4514ffmr16266407a91.20.1798549404837;
        Tue, 29 Dec 2026 05:03:24 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:24 -0800 (PST)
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
Subject: [PATCH v7 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
Date: Tue, 29 Dec 2026 15:03:05 +0200
Message-ID: <20261229130311.189856-1-ag@ffroot.co.za>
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
             drivers (PWM, watchdog, eMMC).
             Also: move memory@0 to the DTSI (512MB is fixed in the
             SP7021 package), remove unused board-specific pinmux
             nodes (emac_pins, sdcard_pins) from the DTSI, and move
             the gpio-leds node to the Demo V3 board DTS.
 - Patch 4: enable SMP via PSCI 0.2 (SMC) on the SP7021.
 - Patch 5: add the board DTS for the LTPP3G2, covering eMMC, a bit-banged
             I2C bus, a PWM buzzer, watchdog, and two GPIO LEDs.
 - Patch 6: update sp7021_defconfig to enable the drivers used by the
             LTPP3G2 (now including the PWM and pwm-beeper drivers for the
             buzzer) and correct a few defaults.

Patches 1 and 2 are acked by Conor Dooley, and patch 4 by Qin Jian
(SP7021 platform maintainer). Qin Jian's acks on patches 3, 5 and 6
are dropped because those patches changed in v7.  Qin, please could
you take another look at them?

Tested on LTPP3G2 hardware on next-20261221: PSCI/SMP (4 CPUs), eMMC,
watchdog, GPIO LEDs, and the PWM buzzer as a pwm-beeper. The I2C EEPROM
sits in a socket for the user to fit, and was not fitted on the test
board, so its node is untested. I don't have a Demo V3 board, so I
checked its DTB with dtbs_check and compared it with the v6 DTB.

Changes in v7:
 - rebase on next-20261221
 - patch 5: describe the PWM buzzer with a pwm-beeper node
 - patch 6: enable CONFIG_PWM and CONFIG_PWM_SUNPLUS, and
   CONFIG_INPUT_PWM_BEEPER for the buzzer
 - drop Qin Jian's Acked-by from patches 3, 5 and 6, which have now changed
 - fixes for sashiko-bot's review of v6:
   - patch 2: mention in the commit message that I'm adding myself as a
     maintainer of the binding
   - patch 3: move the gpio-leds node and its pinmux from the SoC DTSI to
     the Demo V3 board DTS, rename its LED node to led-0, and use
     color:function instead of the label
   - patch 3: mention in the commit message that the Demo V3 LED is renamed
     in sysfs from system-led to red:heartbeat
   - patch 5: give the LTPP3G2 its own gpio-leds node, use color/function
     instead of label (the LEDs are now red:heartbeat and green:disk in
     sysfs), and drop the unused "sleep" pinctrl state
   - patch 5: drop the pins_gpio_nobinded hog and pins_bt_reset: their
     zero-flag GPIO entries had no effect; the bootloader doesn't route
     the L2SW LED functions to pins 30 and 39 on this board.
   - patch 5: put the MAINTAINERS entry in alphabetical order
   - patch 5: drop the uart1 to uart4 overrides and their pin groups: the
     UARTs are disabled, and two groups silently overrode the SoC DTSI's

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

v6: https://lore.kernel.org/soc/20261207085848.397481-1-ag@ffroot.co.za/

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
 .../dts/sunplus/sunplus-sp7021-achip.dtsi     |   9 ++
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |  22 +++-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 120 ++++++++++++++++++
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi |  82 ++++--------
 arch/arm/configs/sp7021_defconfig             |  34 +++++
 9 files changed, 222 insertions(+), 60 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552285;
	b=r5XnruBOuVBmrYdpIMozGwMXHGudsMyjFGz5X9mi71l3F1Gtf3I473GnJDi2jFKrUj5S
	 IJZiyPKAS9alqO1th0LfOSrZlA/zkVYUhn7XqgK5ndcIulonKtL5k2CS4nHQKDrgztevs
	 ALm8BCoNZpg1eG76TWOeMtsC/RJ0bD3bDV7fYUutFbC8w8IwlLKfCKPUvQdm9LrUoeB67
	 h4D6HOumOoJ4ftdPTYW4HtpluzIvPrGxerOr2gSKT9ZbDv62OsvqDEfjyu9NbI+XxDo71
	 3GnbLYZP6xyRj17E866Ouxsg85dsegrv57FQvhvdYnYpit1RzzsTfoeZBXGei19qh2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552285;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/xLRP9alKPNm/90etDXDTTE8rW22ZTjorWqMSqV/EKQ=;
	b=15QEykbClShDEdo2MEjZF3ov2DhOhJf/PKlYCcu2br39p7W1AI1VxaBd2bxN7WLrZqkk
	 jRzD9ANjgKYDzspW3//5XsmqPa/aGzxV33NdjHShpeV/iLuGK/6RCwmeZjZvp7nKjY9Xp
	 DtfSl9IJ4DZFXFpKo6/W3EoNRlzMR0fuZnA04/uzTCanE9NtPNoUWnle6bPXBpexcwiSq
	 E/RKsdS9Mb5sX0XqMe3kBZCU19zZ6t05/rTFbCUnWK7wkv8gK8AZ0RX/gMzYQtNRxYJot
	 wW5g0iUu8AL5h3jw5bpvkeZB5QJ/9rjWj28Eey4zBCO399kCJLL/4s3IdWNIzLNuHww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="kqFjW5A/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1662A606A31F
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kqFjW5A/
Received: by smtp.kernel.org (Postfix)
	id C0DEA1F000D9; Tue, 29 Dec 2026 13:51:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798552284;
	b=BIRfaQL26UxCSYIC3SlKi+utUFcLAGm9HHM7uOFZyVFlq8/I5hn4TPMcOfOylwmSaLvo
	 AX1aYTgFy3XqEEhR0DLw1KJdZkfHY9Dne92ayGPcOkFrN9S8t18ZcEbFNENej8Wnt1w/D
	 zTdbTKUx3s9JFOIVbCBvqdFXgWIbfAKm99zDAbkhLgloF6O3rExhUMTG1P1qLCPolvsyb
	 /I3cq17IGkZVO5SuPNWtgi56c5PE8TDgoug/RVL568pear1KdlLM6cwt0ygpCtjo2vJdq
	 3NKX0DWlCN94QSWc2brZnB4/l81EStFzrbaBiQwpyrUWK05HiZOdrBTL9UdKQPGj64A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/xLRP9alKPNm/90etDXDTTE8rW22ZTjorWqMSqV/EKQ=;
	b=Spvs3+sX5IDTx7sJmRxlaKOSjqlsLxhaIUZLZjnFZQnZY9JIjezU1sAcJX1zKA6evzc/
	 EhBL4Ev+xZP22HIGQiK/56TKVoDl9SFFCtmaOAus4U4G25E9A1u17dkacAaenhYP/BKwG
	 W9oeDl8riHVSdgZr1gD6wej2XStclGpi63JUo9tWjEVYcrr2ePWiPivn9MMrRK5KErEZc
	 NRjwZJehMFTK9apjNcVlraCgMdiyVAnub+AA1eElugASWhYa37na3EQnGs3peFk0pEPMW
	 t4Z2hVJvxCH5i7INeXvJmK7uRUje6SZFfCXzHw7We42DlbvKMOUOH2XsEEiDA5UU1Dw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="kqFjW5A/";
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FA661F000DC
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:51:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kqFjW5A/
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 8FA661F000DC
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso13791060eec.1
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552282; x=1799157082; darn=kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/xLRP9alKPNm/90etDXDTTE8rW22ZTjorWqMSqV/EKQ=;
        b=kqFjW5A/nmvv0epiXtnJwv97gL86X4pKehyCZ1n/FMj2ZCp+9mz7bmg4l4thcgNNhE
         q1clMLNG7ygIlwVj8BCK8pz1X6Zcepfr/odvq4PfPTnlASyGx+wIfzkVpOj0QokE7S+E
         r2wXkwYSksK+KD+Iv/bsNJ+JcUVOhWOwvh69SkJ6k2bJ7KcFSLSQrY4t8QWZCwtqCoG1
         Q6G4hUD+Wc4ZwUOdeHusrnhyHwulJfrFIC6MWr1ecsZajqgAHO4Sd5ennGBQz5AZHfGW
         gGc3uBe9gA8vDBL4Yy5zGf/eMr8u4ZAGMLCrqFsHvC7+sH7v9wVdePBpLPetArfYEK3k
         qqbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552282; x=1799157082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/xLRP9alKPNm/90etDXDTTE8rW22ZTjorWqMSqV/EKQ=;
        b=viLB9frJzUSvd6qP1wvrgdLfV9mJqxtw1+ouZPiOHOnqPXtRtYkT9jf8UKeP+uaav+
         iXrw9dO5jYk0bYwdq/5c9VkHgwc0mWV6A9Ax1oB4QuPlWNcHALU5g7jUNJK0xuimlDpv
         sDba4eIX7BwXQJrIpO1uxgB5Wa5ubIHyCJHuWYkA+kWz1TD19M+4VwFgpY9ZpNRQmGsP
         5RTLeZ5v/YtmsxtlG+ir59YolifEquS8Ry2i1NlZps/4TXFVkk6Tt75f299nosqEu+vi
         008ChuQPXG5kCoMRskZ/pumZDlkqZPvpCutXUJcj787BAiqJX/r7bVZMMX++jBWdpXTQ
         Yo3A==
X-Forwarded-Encrypted: i=1; AL+hErF+likrQtjePWl1MDlwvV/HiPaioRYryZXmMeIesMG514vkWIb6DKQGHUjCKtbRw2h9v7Q=@kernel.org
X-Gm-Message-State: AB4q+uEyYFW15G/iPNFudmK+NBRefineWbBDNDyStP2HtVlZpUO4TCaV
	JRfcrLbVyEhDOI5QGXxaG+ok3/ASSDQ53Ho96LHcvzz8Qit9G3oCXMBAJMKpmXD022M=
X-Gm-Gg: AZFdTZc1qgbKCJopJhHucwYhfsSn+KlWk5NZQOgG07+UuhdSTpDVEIIzthUzfPZTtj6
	QWTw/6+6QI3L1DOT9NXBkIEuMLDco2uCZQBluVA429HcGBCE6SbGomhdk5grkoLWdnaZtNW0nsp
	Pz5qaoKQjZQatQ7KS7zAgFFnFB5hSPikBtE/4bFPMn1lcgD9b3wuL66/OhgyZB/9en46QpdZ1U7
	2UByVfRjYra7LWkpfW8U6841TJXeiSachEG8zStw3Wd0lKO1AqxvV0CVoVYkfHvj1zg3g3gmnUj
	2t3TmO2ZaTp/JL/UziuMXTHGsBLjIhZQhcRYwoWPzNC1owG3wWXOU7eiTQTPwLjno672RFNv/yV
	9KHHl8AlpfXj1H9NuyxVNg6JkXn6YzDqcgjyeurchAGyTAp+L1LcNt1lb/sKdTVgy9xH0+VaB6W
	iGDvgw4o/uDU1NmJOHOBGbG5aGbday4F2W4/wv9etcqXzclsfia88ZtRjjPjrKGy4K82XbtpwYO
	J+efRDOA0yAns6jD13ji264KioTbxZTM1/tAKlRq1KYPiMSm03RJi04Z+6ijx3NUURpRh8QVV6S
	tQEEWndKOrAfTKRH4IHmPA+ZGTrKh98aArsctl2Do3Hd4teJGQcOw8UXpGZX7E/W2RuZTJGhNUN
	SLCla
X-Received: by 2002:a05:7300:80d6:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38b183470famr36660737eec.13.1798552282444;
        Tue, 29 Dec 2026 05:51:22 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:22 -0800 (PST)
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
Subject: [PATCH v8 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
Date: Tue, 29 Dec 2026 15:51:01 +0200
Message-ID: <20261229135107.209293-1-ag@ffroot.co.za>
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
were dropped in v7 because those patches changed. Qin, please could
you take another look at them?

Tested on LTPP3G2 hardware on next-20261221: PSCI/SMP (4 CPUs), eMMC,
watchdog, GPIO LEDs, and the PWM buzzer as a pwm-beeper. The I2C EEPROM
sits in a socket for the user to fit, and was not fitted on the test
board, so its node is untested. I don't have a Demo V3 board, so I
checked its DTB with dtbs_check and compared it with the v6 DTB.

Changes in v8:
 - fixes for the sashiko-bot review of v7:
   - patch 3: keep the label of the Demo V3 LED next to color/function,
     so that its sysfs name stays system-led
   - patch 5: drop disable-wp from the eMMC node: it does not apply to
     eMMC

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

v7: https://lore.kernel.org/soc/20261229130311.189856-1-ag@ffroot.co.za/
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
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |  23 +++-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 119 ++++++++++++++++++
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi |  82 +++++-------
 arch/arm/configs/sp7021_defconfig             |  34 +++++
 9 files changed, 222 insertions(+), 60 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0


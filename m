Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633966;
	b=Ksn/v/pnt9uYf06P90JSZ1qFhMQsmyjEgIuVhwe534n9KBSuyhpXYDUUVmqFL26N2siq
	 uzV1MB/CPFDYH3gb5t5GgDHMsGmy2kdZogwD4GgRORtLLmVOarBUo45fds9/Y+yEjs1F+
	 1pdQ0c2udh9NI2PSwNpYkH7i8Cgjy7DWnOB4AqMWL0Nsfbxdno3hgb0DRLB+O1+lcGqrH
	 viDN33iNQ43oLEeSMfC0jWQa4iY4EnpGicgRGAFumuUN1vZ4zp+IioeveD+HdDhSdRwxL
	 sqo4mvED1X2ZIYNQOgD6zdRo8iXw6W5FA7zCmpfz2wjQiATvF5R2PKQkuNsFzY9MXQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633966;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2uYCbIpuxzOwllvJb44MP4r/YGAnMgDH+Pe9saXrK8U=;
	b=KNL84OC2Wr1qiqYm8DD6JNczljXcvD8pDBMgLoqcwbV3pGZ6MxSGwDKTHoQiouH0b7qK
	 q3NttEMNIj0DmeFAzKsW+yAdK3EjRKS6gqiW837V1ObIuYfgZ6Vlq6Q20f6PsRMKnO/eM
	 7s+PRR5kiD56hJgLyFJ8LHNS8xAJTi33Q2DRcDFJDLJh3sFUskXeAY3JtRW0yDVFUUZ16
	 Iolh1qdKHbs0VVnnsGjmtMiDJwEw2stz72DQMMgEMctAMAy0SzQzUCIv2IStUFT5kPYU7
	 bbsMbrTy8UW94EJUU14ZlrHdrKLlXR0nsZz3Vcxx0MNuAp2qrzavgNck6LfMrZAh9sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i2BUoHbV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A6F606A31D
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 08:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i2BUoHbV
Received: by smtp.kernel.org (Postfix)
	id B4ECB1F00A21; Mon,  7 Dec 2026 08:59:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796633965;
	b=rQJm+OLEiydeJzDncRGAO58VWQhyNpmJfzIuNs0KAjmJMnLOVOyYmHws8UkCc4kxAjMj
	 DdOxymYVRXPdFVAuZLAonL3xSHO2RYrryshvB75qn5Ne3i9dZYlCL56YgIOFtJcztUjFv
	 XmkbQYWL2V9cZzkiSXhreC0Yi+KgoRFu2K14kuWANMXNLV3MKVI10k0mUFZJFvGFXUtd3
	 fe4WD7+8V7lABNVK4qTJGQhg7ZoAtLibsLarDy6o8LB12E5hZaanfPLBNczHwImLhGT/6
	 JbmA4kA6YnwfKSaq+lGFSrzltkhOCI960MiPU+w+k1UAc1/9S819hPD6+42wXRiB3xg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796633965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2uYCbIpuxzOwllvJb44MP4r/YGAnMgDH+Pe9saXrK8U=;
	b=lj1pYwllqS5qlA61pUzMnWUgaQ68oIqZPiBSOx9ZCrXaW5YiX19ul7FiDG28OQ6LHLge
	 3nNA41UsTE6tOAdbldWcS/I4DzX+Go2UW6F/x4QrV6bPGAYISJY5yS3YfZd4c2fwn3MuX
	 DxIepoZymCdChf6gKq00OAegs3DTXjABMrNQosGcf0AyeMPf0606y2C54XaZrrA5F1pvk
	 OoKPYxF94ZeoPn6Bt2Sokn59v2cncq8UjQM9iyuMZewUf/8VA096ZTLFPQHM46M4Ls8A6
	 1B7oUyBansdcqHsnjJbWUu2yfDz8+sEjDTE8SPrsRx+oZx2GNT+f4Fn9tL5BIUUjkIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i2BUoHbV;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B2CE1F0093B
	for <soc@kernel.org>; Mon,  7 Dec 2026 08:59:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i2BUoHbV
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 0B2CE1F0093B
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492690dd5daso2222990f8f.1
        for <soc@kernel.org>; Mon, 07 Dec 2026 00:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633962; x=1797238762; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2uYCbIpuxzOwllvJb44MP4r/YGAnMgDH+Pe9saXrK8U=;
        b=i2BUoHbVsEv+bffVCmDvFiL0m3YcMM0kAbJHEn7gXNmem+Pb5q5Er5e48AL/Irs1fu
         WZ+ouqgkmTPyIhRTZy5e1hPKxsItOVUoc3rnU3ca0+yAW78PccFlHqSBnlPZuqALWI8L
         6qjLq5gUZipskCf/qabZ1RZ1zFxzdLSmL/Z1ITRV/8cGoTMlALDVlQAMGN4ru5Ezci+2
         ZETNMpCZyfXiovPtQ+EbvJ9CJhMytUbsoBYbcszlwGxNChQwRw88rEa4W/riYKbKiRUk
         b07EDi6MeiB7Vv5QeowvnCLiDHroVh5chnXtjK/+108+8IaGPve/BfA0Swsy1oVrjoo/
         lhLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633962; x=1797238762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2uYCbIpuxzOwllvJb44MP4r/YGAnMgDH+Pe9saXrK8U=;
        b=U1FyHvXMkUb3g4GaZdcDxvJqbcI5hYW3D4VhTK52Wd+UFytw6HRPTXkInm7eP9nxIY
         A2X4oCPoCfFFePHajVjELqCyPEogCgEfFG2p0SgQFoSyx1WuxsSFD4k1RtfErs5qWfFJ
         FQtrHvVi1wwavBgkh3BaUr0sXUcoZpmn8kgg53PEI3dnulOGmGErssb1s2DnBW0i/Uz+
         nB5Wy+6hSzhGlbGJTBR+r+zN8H0Zgubl0QwkZtUOm9krMKRhS7aCaqEzlM3Y4wg/X44n
         Qj1qz4Tbrymv9WirI26FqBPD36xbrOUebQPA7leA0zuQC/TnYNYVDzQ9bsXLRq+T7rJ5
         kYYw==
X-Forwarded-Encrypted: i=1; AL+hErE2xTmvlxDhunTQNEG2jtBE7zCmx6s5bWYW77qz8RPR6XvZfT+wthBX48DPvlMeTOIBjpo=@kernel.org
X-Gm-Message-State: AB4q+uFau+xfUNnEFmTOpSZx98H2FWwHEu2c5cTQwsDst7u8f9em9527
	6UBlbXB2TmPHYTfVKMOKYUARLbURtOnkjO4pdEW/7zVRynq+r9B47pcycT9QhpTo4B4=
X-Gm-Gg: AZFdTZc8smp7pJlP1M9tOUVH6RSfjM01qtjUZbit3GxlGvCzKuDQd7nqHFGuwgS9F6M
	TFb80GbWRFHkVLauNSivKiJL7eXFXG1RIzrjyHPaAMbVPuEWV+NqsvlPOaxBuqkaCu+/8cBjNyn
	pAM3wcv6x9Is+jaSuNetYKiTCqFsBOQyT6ZC4e/UDA0KWZ3gV7dTKY/BI9ZyY7PX1GOhcbI+WxG
	q/KYaltvfjlMYcQCMBPsJKcPHq0Ay3Z3x5Nstlq5euPThO0jMEIMVwfIxf5EE7meg1rwYsQUVzc
	wLnZTqV4wGZ9WX7V5OzA8PfX+/F7uG/Nvnx+j+SXbWvYYiavYWd+MkzWJjYsxJS0/ILtEVA+2cL
	u69Sjim4R1HMs7lGfMUAPWNvGfQtcXnzkscJ/i0Fe4BbGlurDELFmV47uUDUzP9CASL+uk0WZFG
	tt5llHUk6fhqbc4h9RuZHFumroS+4vK55BnsS4itznO+dCMZzatwfqgbrt48CaQHuknkTZFhwBM
	c13yoPL/c3dS4aK8W+bcWdFAnNaJkuxdfn0Zf0ATeXs02J/vgjDpNzVlhox4tHazAgeI0qoBV1O
	UKesVvX7Jf438G//7bObuveoFrzgEegALqQiOUXwNdrh0gADR7ak2qbGquAF
X-Received: by 2002:a05:6000:98c:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4d1e291c48emr19252931f8f.3.1796633962527;
        Mon, 07 Dec 2026 00:59:22 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:22 -0800 (PST)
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
Subject: [PATCH v6 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Date: Mon,  7 Dec 2026 10:58:47 +0200
Message-ID: <20261207085848.397481-6-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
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

Add a DTS for the Tibbo LTPP3G2 board, which uses the Sunplus SP7021
SoC. The initial DTS was provided by Sunplus Technology Co. and has
been adapted for upstream with permission.

The board features eMMC, SPI, a bit-banged I2C EEPROM (Atmel 24C16),
PWM output to a buzzer, a watchdog, RTC, and two GPIO LEDs (heartbeat
and MMC activity).

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 MAINTAINERS                                   |   6 +
 arch/arm/boot/dts/sunplus/Makefile            |   5 +-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 193 ++++++++++++++++++
 3 files changed, 201 insertions(+), 3 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts

diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..5cda2447d592 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3855,6 +3855,12 @@ F:	drivers/reset/reset-sunplus.c
 F:	include/dt-bindings/clock/sunplus,sp7021-clkc.h
 F:	include/dt-bindings/reset/sunplus,sp7021-reset.h
 
+ARM/TIBBO LTPP3G2 BOARD
+M:	Andrew Gaylard <ag@ffroot.co.za>
+L:	linux-arm-kernel@lists.infradead.org
+S:	Maintained
+F:	arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
+
 ARM/Synaptics SoC support
 M:	Jisheng Zhang <jszhang@kernel.org>
 M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
diff --git a/arch/arm/boot/dts/sunplus/Makefile b/arch/arm/boot/dts/sunplus/Makefile
index 868f2ea0c127..25ba2e530c35 100644
--- a/arch/arm/boot/dts/sunplus/Makefile
+++ b/arch/arm/boot/dts/sunplus/Makefile
@@ -1,5 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_SOC_SP7021) += \
-	sunplus-sp7021-demo-v3.dtb
-dtb-$(CONFIG_SOC_SP7021) += \
-	sunplus-sp7021-demo-v3.dtb
+	sunplus-sp7021-demo-v3.dtb \
+	sunplus-sp7021-ltpp3g2.dtb
diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
new file mode 100644
index 000000000000..2d321c41067c
--- /dev/null
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
@@ -0,0 +1,193 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Source for Tibbo LTPP board G2
+ *
+ * Copyright (C) 2021 Sunplus Technology Co.
+ */
+
+/dts-v1/;
+
+#include "sunplus-sp7021-achip.dtsi"
+
+/ {
+	compatible = "tibbo,ltpp3g2", "sunplus,sp7021";
+	model = "Tibbo LTPP3G2";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	i2c_tps: i2c {
+		compatible = "i2c-gpio";
+		sda-gpios = <&pctl 2 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+		scl-gpios = <&pctl 1 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+		i2c-gpio,delay-us = <5>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pins_i2ctps>;
+		eeprom: eeprom@50 {
+			compatible = "atmel,24c16";
+			reg = <0x50>;
+			pagesize = <16>;
+		};
+	};
+};
+
+&leds {
+	pinctrl-names = "default", "sleep";
+	pinctrl-0 = <&gpio_leds_pins>;
+	pinctrl-1 = <&leds_s0_slp>;
+	led-0 {
+		label = "system-led";
+		gpios = <&pctl 6 GPIO_ACTIVE_HIGH>;
+		default-state = "off";
+		linux,default-trigger = "heartbeat";
+	};
+	led-1 {
+		label = "SG";
+		gpios = <&pctl 7 GPIO_ACTIVE_HIGH>;
+		linux,default-trigger = "mmc0";
+		default-state = "off";
+	};
+};
+
+&pwm {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pins_pwm>;
+	status = "okay";
+};
+
+&uart1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pins_uart1>;
+	status = "disabled";
+};
+
+&uart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pins_uart2>;
+	status = "disabled";
+};
+
+&uart3 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pins_uart3>;
+	status = "disabled";
+};
+
+&uart4 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pins_btuart &pins_bt_reset>;
+	status = "disabled";
+};
+
+&mmc0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&emmc_pins>;
+	bus-width = <8>;
+	max-frequency = <52000000>;
+	non-removable;
+	disable-wp;
+	cap-mmc-highspeed;
+	mmc-ddr-3_3v;
+	no-sdio;
+	no-sd;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
+
+&pctl {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pins_gpio_nobinded>;
+
+	emmc_pins: pinmux-emmc-pins {
+		function = "CARD0_EMMC";
+		groups = "CARD0_EMMC";
+	};
+
+	pins_pwm: pinmux-pwm-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(48, SPPCTL_PCTL_G_PMUX, MUXF_PWM0, 0)
+		>;
+	};
+
+	pins_gpio_nobinded: pinmux-gpio-nobinded-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(30, SPPCTL_PCTL_G_GPIO, 0, 0)   /* was L2SW_LED_FLASH1 */
+			SPPCTL_IOPAD(39, SPPCTL_PCTL_G_GPIO, 0, 0)   /* was L2SW_LED_ON1  */
+		>;
+	};
+
+	pins_i2ctps: pinmux-i2c-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(1, SPPCTL_PCTL_G_GPIO, 0,
+				     SPPCTL_PCTL_L_OU1 | SPPCTL_PCTL_L_ODR)
+			SPPCTL_IOPAD(2, SPPCTL_PCTL_G_GPIO, 0,
+				     SPPCTL_PCTL_L_OU1 | SPPCTL_PCTL_L_ODR)
+		>;
+	};
+
+	gpio_leds_pins: pinmux-gpio-leds-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(6, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT)
+			SPPCTL_IOPAD(7, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT)
+		>;
+	};
+
+	leds_s0_slp: pinmux-user-leds-s0-slp-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(6, SPPCTL_PCTL_G_GPIO, 0, 0)
+			SPPCTL_IOPAD(7, SPPCTL_PCTL_G_GPIO, 0, 0)
+		>;
+	};
+
+	pins_uart1: pinmux-uart1-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(8, SPPCTL_PCTL_G_PMUX, MUXF_UA1_TX, 0)
+			SPPCTL_IOPAD(9, SPPCTL_PCTL_G_PMUX, MUXF_UA1_RX, 0)
+			SPPCTL_IOPAD(10, SPPCTL_PCTL_G_PMUX, MUXF_UA1_RTS, 0)
+			SPPCTL_IOPAD(11, SPPCTL_PCTL_G_PMUX, MUXF_UA1_CTS, 0)
+		>;
+	};
+
+	pins_uart2: pinmux-uart2-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(12, SPPCTL_PCTL_G_PMUX, MUXF_UA2_TX, 0)
+			SPPCTL_IOPAD(13, SPPCTL_PCTL_G_PMUX, MUXF_UA2_RX, 0)
+			SPPCTL_IOPAD(14, SPPCTL_PCTL_G_PMUX, MUXF_UA2_RTS, 0)
+			SPPCTL_IOPAD(15, SPPCTL_PCTL_G_PMUX, MUXF_UA2_CTS, 0)
+		>;
+	};
+
+	pins_uart3: pinmux-uart3-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(16, SPPCTL_PCTL_G_PMUX, MUXF_UA3_TX, 0)
+			SPPCTL_IOPAD(17, SPPCTL_PCTL_G_PMUX, MUXF_UA3_RX, 0)
+			SPPCTL_IOPAD(18, SPPCTL_PCTL_G_PMUX, MUXF_UA3_RTS, 0)
+			SPPCTL_IOPAD(19, SPPCTL_PCTL_G_PMUX, MUXF_UA3_CTS, 0)
+		>;
+	};
+
+	/* AP6256 Bluetooth */
+	pins_btuart: pinmux-btuart-pins {
+		sunplus,pins = <
+			SPPCTL_IOPAD(40, SPPCTL_PCTL_G_PMUX, MUXF_UA4_RX, 0)
+			SPPCTL_IOPAD(41, SPPCTL_PCTL_G_PMUX, MUXF_UA4_TX, 0)
+			SPPCTL_IOPAD(56, SPPCTL_PCTL_G_PMUX, MUXF_UA4_RTS, 0)
+			SPPCTL_IOPAD(49, SPPCTL_PCTL_G_PMUX, MUXF_UA4_CTS, 0)
+		>;
+	};
+
+	pins_bt_reset: pinmux-bt-reset-pins {
+		sunplus,pins = < SPPCTL_IOPAD(82, SPPCTL_PCTL_G_GPIO, 0, 0) >;
+	};
+
+};
-- 
2.53.0


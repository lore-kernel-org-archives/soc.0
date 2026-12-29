Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552320;
	b=AWqG55Wt7d5RNb4//LNurzDldTh8PRJcenSX6yaytKKrJCIRhbLawWGlGvXC4x8agdXt
	 zcehXvgvVxVWWfblWaWhZeMtvSOr+6fiJwdQ9B1j+S72H2XQR4eWkLf701Rzz1TclhiZQ
	 DrpTsBB5rvW9T0JQG28fJVHOm6pSf4VTaoyt2OiHuKhlTORr8HvfszCqxePh4LvgcXkpi
	 Dp79mNEoZtR6kyPel7RgPJaVBttq1Kw60tWFmV0f62tndsUCuRjR9uBeSJOpZxfbiX1Ss
	 JuuvvRhk+J71z9GJYtgTZhIaU631bR1CoGWI7RWXEJvmEq7sJ0tuXGM9Llo0mWYcpdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552320;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qwbns3mpJmY1BkNTxqiOXd4niTyz0VH6pg+yVKllWBM=;
	b=vF/kdfJJbBGkZ7kga36uST8B5z6NB4n36VUIbyEOICz6m0332wZXU8Vqvm4SFo8yV0gB
	 +sH4b63fUDg1WLbqW6Wdm/mOHX9M3vG5c4DfBmuyHy1XPgtMCB1jC34O+ingQ+8AMP58r
	 7yqh9/hFAq9IpDPz4rr5sJpa6eda2mxgcctTiJoxtzpRpzx4A5NAHnChwVsqkx78nGmjJ
	 AVr5HHUlmvLc4lyefeFbpnMxr5JVV2mvsy6x0caIgT7e3M/cH+sDJpKKd14xzD+89DDB7
	 Q/z42vppbYMBufcAEHDYSZhL7orUW2ell5XKIxePDIvjiMm7asPSPyF/6/GNxMZQNnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bVkUX1iE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C67606A685
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bVkUX1iE
Received: by smtp.kernel.org (Postfix)
	id 495BA1F000D9; Tue, 29 Dec 2026 13:52:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798552320;
	b=hEO/uQUYa2mclnNYi0gg1p91BQS+e7711/Bq9Afjv4WVXwpIacqzxzLC7vnQUJ/tr0YM
	 PhJhjN5Z/LBT3bJRqrfajp7xQFrZ4FB7IZjnR4M3R4iTWZe1z+xucjjIcX1ABlrY8v7/N
	 EqtPpHG7RClUwOaPB6Ett19+symFLeKkcbi9d44HKoTEo7r2Syey/aZaVtdboA/CZPfUp
	 lafPtMrM2ZdwHV/ds+8OVxv08THQQUeXebiP9zSpGb5maAhVt1I/xVwBwD3H0X2zizGsv
	 gkcY0X97UHtUmkI+pa5Qql2bJAYFm0aduAWOgvGMWa/qp3biL0LKf/uLhn4/W9i0pCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qwbns3mpJmY1BkNTxqiOXd4niTyz0VH6pg+yVKllWBM=;
	b=nH+6VHIaj1knP54ffGKq6PfluxPRAQSXTfz41aTrKhV3+xlXoVpsqt9yad3KaAbqLXil
	 FXJITrtAlWehT0dWH4YWaeGI8PM6RgFvxp/IFQOsgZnYf80fdYapOV26W5/fwkOIWQm7c
	 1jJXPbe7BRsItRRz6vZzTx4I+IiRivo6UA4G5Sg6eJUemhdmaOPEy6RBU1mrejE/OtlsS
	 04FzDVSLKP4HB3pPObMsdtgt3JCjREc0sfgt9S0CHES+BYwH/Vkh9gm8M6RFLpi0BVoKh
	 wTZJNm/f8T1Kc1y18DS7c9iuPoB0U3wouzI2zQXH/PNxcGcn6DFEQcx03tEKe6GJBFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bVkUX1iE;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F2081F000DE
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:51:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bVkUX1iE
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 3F2081F000DE
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab58f2d41so14834998eec.0
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552318; x=1799157118; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qwbns3mpJmY1BkNTxqiOXd4niTyz0VH6pg+yVKllWBM=;
        b=bVkUX1iEAOR3qe+9w3l6v2R7TQXEUCd0qhFuRsg8uOJLVOLl55HJA+U0UtB6vyEDbU
         0rMYAiMF3wBM/ToRDPP3WCwqZDk+pAi4TC0Fj/aSOQLyJflCC/hsqSRU7YHcR7gzcB8m
         Rr14wgkmVa1oGRuF7+ahSwRTmhhbxIB3cNwqoM6MVCHlXTOG0p4l2OtN5LHCwb539DKX
         C0xt7Ci75kaKeob1UiKosJJ8gO/hBOplT6kcKZsR3v/YVPNklR2ekwzT88xZNufk+7iu
         SS2QLyYMnu2sW6IpavYP5RBJFpvGnF1QaZYXRxRbJQYA+C8X0h7P2AXGbS+INeFm2Ng7
         giCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552318; x=1799157118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qwbns3mpJmY1BkNTxqiOXd4niTyz0VH6pg+yVKllWBM=;
        b=OR1JAmYP8u+2dRsVIobZD42/VPWqggta1ymaDqJDtY7HF60FJfshIP2T1NX/Gm2cb2
         EGIqZyY9lnathIY+Xks9vtKt2w/IBtlXeOpLjgkxVYq6reEm6AwhzgNnQjnwnYjpTQlf
         ihODJdseFuj8kx1ZfFksRUiTlYnJzjP7kfQeevNGQHVOhxGuTCXQejY5tPYhQe28wOXz
         v2971RLvqEvQe2d+qhRR6wvH3EstkqIJJQ2W/g6MnyBuvBHS9bp9N8u2RpLOoHGtw+5p
         OOO/cGo0mX95V2wWx3JVPcDDCyY8ScTRRsORklpGn72bL/6eJN1htnL7O0xLKtYftJyY
         LGCQ==
X-Forwarded-Encrypted: i=1; AL+hErEmD2DY/3aIKSj71T5ZecVmuh5A1baxk9nCJFlHZoEvgcHJzbTlxrr80knA8rHF5GemsJk=@kernel.org
X-Gm-Message-State: AB4q+uGwCyMJTaDdl9jAhnIMU8WvgeSGQ/DsRbfDlBxhrY/TC7OQ0HDb
	fq5Zrn6e3oh+GbU6VFQq7YZs+5PA1ok6Zw7JBPEDCoGIxsgoq4arRsUFuPRYrRcekB8=
X-Gm-Gg: AZFdTZemkH9FvFWEwvROHaECUnwOFYaxipQ+nrTt2pY74nkulUA0E02PicS8bsjBv77
	cUKINGZMDDvYDlz2tHNPpM3pDp1xtJ3j8U6go/8VtWaznHfmRZYlj/g9i2xEKAfTSARNE87SWzp
	ZRRJuaxGFeFZ5MwyCY7c5eLZVZvSJNi2/yC5GD9OrIOL0ol05Eanrr8EzRuRPcO5XnCBWSHwrL3
	wqiZyJKtEarW2/orgEJnRwGxgmY/WzhOEY8PnjdFfhBo4UO1OFYJGHb9eLHertiYEuHboyhYRPB
	L+Dcv95390sQZFoLzDk47/iRWaKevme2KTDWnesmOO2EReeg8zLtw/AdBSr3mbZGS+PpeP4WMtM
	VuH4cLObSlbdkh/IDWDN9izi6XUf1Q5Hm9+Sn4MIu/H2gV+8jifV7+s1PFVBdbxppyopg/cxd/7
	8dshimSVtLa+ictkt8zYU4XefDfYE6wp8h1FOukApGRxeFDEKyDYmKVWYHv+hjKXVqPZQWSkSlz
	ZoY5C2tUV+qQvxuQwkhy7JFIV328r/hLIhLgL2my7r1eDgI9A3NO9xs3X3XUIEL5YquslXjnepa
	K4wk4dl/qBvaemMSALsdQxz25kTqn2rYLqquaLlajSoBDA2vUUfgQiUFwQCAm/VKY7G3PBA/4m1
	AXu7PaxNFnTBzUw8jNQAWOXgZsg==
X-Received: by 2002:a05:7300:3b1f:b0:38d:2e62:b835 with SMTP id 5a478bee46e88-38d2e62b90bmr20561155eec.24.1798552318308;
        Tue, 29 Dec 2026 05:51:58 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:58 -0800 (PST)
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
Subject: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Date: Tue, 29 Dec 2026 15:51:06 +0200
Message-ID: <20261229135107.209293-6-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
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

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 MAINTAINERS                                   |   6 +
 arch/arm/boot/dts/sunplus/Makefile            |   5 +-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 119 ++++++++++++++++++
 3 files changed, 127 insertions(+), 3 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts

diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..8c5864376b65 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3982,6 +3982,12 @@ F:	Documentation/devicetree/bindings/*/ti,nspire*
 F:	Documentation/devicetree/bindings/arm/ti/nspire.yaml
 F:	arch/arm/boot/dts/nspire/
 
+ARM/TIBBO LTPP3G2 BOARD
+M:	Andrew Gaylard <ag@ffroot.co.za>
+L:	linux-arm-kernel@lists.infradead.org
+S:	Maintained
+F:	arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
+
 ARM/TOSHIBA VISCONTI ARCHITECTURE
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Orphan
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
index 000000000000..967e2639f8bd
--- /dev/null
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
@@ -0,0 +1,119 @@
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
+#include <dt-bindings/leds/common.h>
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
+
+	beeper {
+		compatible = "pwm-beeper";
+		pwms = <&pwm 0 1000000>;
+	};
+
+	leds {
+		compatible = "gpio-leds";
+		pinctrl-names = "default";
+		pinctrl-0 = <&gpio_leds_pins>;
+
+		led-0 {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_HEARTBEAT;
+			gpios = <&pctl 6 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "heartbeat";
+		};
+
+		led-1 {
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_DISK;
+			gpios = <&pctl 7 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "mmc0";
+		};
+	};
+};
+
+&pwm {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pins_pwm>;
+	status = "okay";
+};
+
+&mmc0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&emmc_pins>;
+	bus-width = <8>;
+	max-frequency = <52000000>;
+	non-removable;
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
+};
-- 
2.53.0


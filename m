Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549444;
	b=dd6P49eLjqiuxaSyHwGmZ+tfiNS2SWRDB407OiDGMjOE9eZZk/4s8tl0NuNabd95Bv7F
	 GX8+RGLSY5RFfVvMV27IUkd7IywHQmDsyCRKxDkxTqi4Ov/Ah7FuAWw9Pq8DbA7cYekrj
	 G6H/HI8crel3i64WBED+jLkD8FSego1W07uAalohJ4fR6YWhsbyeaLFCt6Ef0sd4FwltR
	 9TCeZ8o7EE5eoIiY7cAvASlpwGFu5rcQxv78Zc2kl6OgZAJzyYrJNl3yyzrL1I3pyLTFD
	 F0BjUgU+aAO5rIW0EYCn03snfkxWsV7gkG1JzgqtSZZ67FR/COLu7xfW/suAKwbzn2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549444;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nWc/ckxMDbqod6ZVirVz6+zKqBMV3vTZjXR2VBetW58=;
	b=1M9BTrjHIbYy5/3cStJ7qRcsQBkPyWkxqP6nXSjfJDJQ4w3AIhygz1VzrnIBmIN7SmNP
	 1onTz4w78IcvZCT0CitokuDH+Crpd2aYZh4z7WUC2lkXJSK9irc2Ji55Mdg3QaqD3A9Et
	 A5Z71qm/BgddwLF9+P/kH1GlQl4HFyvLesVIFh64LshAXV6ep2ydF5/buRmbpSJvzdA6V
	 dGuYBsHClawW1R6hqwgF0zZ7jWoKB0AvLPGydcJxwz2TJcmU01yaa6aWm+y2SoBDE9TXc
	 FPs7EGR9xCBvPxQNe6TppyqM0JV6alUksNwC2KXn2AxpU0aceyzbfS1vVWymkcq3rZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YmgcgLHA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9578606A31F
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YmgcgLHA
Received: by smtp.kernel.org (Postfix)
	id 9028C1F000DA; Tue, 29 Dec 2026 13:04:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549444;
	b=0KgujYpF9IwZXDVszsEDMUeokEftkjNNtLcFiuY3i09zo58cFu+c9TJYYmKlLRdGR3PW
	 iAo+Sixs/jKgH5IUrXJlzyt+efnrEpSX3i/qQeLEhKxvjmV3LnXzM/gUcenUX7nc/xaMy
	 rF/FUKW/g6jHHS5xklc2PqP/PduayZeUrTqO3IrtVXwrVaRnyuLGNtaQnbo70YwYr+a44
	 UuWMsbZ518lCJEPrDXAyPYOH3v2hsYbyeVWtOMi4MlxkLr1v7Z1LVD4KGQQS3XYVq38f8
	 teorWXNvlgLLShx8ItYbzkt4HaIFxDw6EpTR3JYnPf1JTPdLB6Sjv0yHIs3x4oW8fDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nWc/ckxMDbqod6ZVirVz6+zKqBMV3vTZjXR2VBetW58=;
	b=Iidbu3kJ1VcyxYFnF2G6i9MZaoBQAVAGXqFuwqTfFLk1goohrq2ZSfjTq5j+lyHNijsi
	 zOhM0LFs/9rV7ZD3ptgQP3Ge7+dPqVpyjL56EqaWS3Ck5jmn92+qzP7Yf64W151ZE3sng
	 IW93tVncB2cymrry3iGXI50CoWyX4vPW7cR7ERZ6hULDXGOCSepuBjndAMFRQdgtb8pAq
	 NJYilZZKrbLE+YkgBFRW1heoD7/0I0LnUQUK5jw7bpxkP/yESyfcerE1xG8LpAtO6euuL
	 eo0zE5TtHuNti/q61Uw5gxGWGKNMuO1yUpZNWW7NWE6UlJPMGpIGJYW7PPofdWwlfGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YmgcgLHA;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47AAB1F000DB
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:04:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YmgcgLHA
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 47AAB1F000DB
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso2539985a91.3
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549442; x=1799154242; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWc/ckxMDbqod6ZVirVz6+zKqBMV3vTZjXR2VBetW58=;
        b=YmgcgLHA9bfGHbfGJu5e0eys2pXK5Qjk+iBhuzaNLD6Ne8bhqwhVxvvWUmAfua/sC5
         zBehYsgk5H6/mBdvp86ViCcnf4Nn0+Is7P54ncTSRdGvdCAxjKsiRXcgZJ1YXeFpRlSI
         9J2A/xFf8HQVlAeQgaDXYF23iFQI17VfYDFJStgdjjSmtBmLDX5YO3JxRWnZ6ozI5kRU
         5nPegASsS1varD2pzTpbqXwh1yPKSYwo6/ab5CgkEGtkAmIveuLZXC9o3Mr3Kj96K+SA
         ENkYxm4h/edsoUIRHCD4yf+eJjz+XgFHujOQGa/lRaQJ/gNyZhEr7wrXeGjPEaVHKGc9
         yUPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549442; x=1799154242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWc/ckxMDbqod6ZVirVz6+zKqBMV3vTZjXR2VBetW58=;
        b=sQX5dNYzm8tgMN88Fa40fVNYZnOXGO12XKpYiVtZ6ySHqme3cRLKC7ZGsu6Dq4dgzi
         PlT7eJ5Mjd/drSsj4txh+iiVMfW89uq2Ibs/oLCyHnVn/r4HSfupEzcZ8tzoSL0diHEv
         h3K2fVlV0K+Rq70S0+agbFxAIH+Qe2tutWSu7y435Of4SmrAJ1IY4piWff+ZCpPVJAhW
         WJCMcw8xUUjyLWPXSXgmkiIJmBSZCAu4RClQSI9wvrvWb4GK276psZv9BQWBc7N3XKMH
         GMpJcsTW4Y0r1aZfPWlP/GSIi7knOm6eUFJY3ysNrGXSKX4++lMumJs69oAwQROqmIhY
         z01A==
X-Forwarded-Encrypted: i=1; AL+hErHKP5NdsOZsdJwVeHGjGKcuT8nD/L2g3Zzz7Qz1rBcWKC9irHVQah5HMGGnBZYfxQW/hPA=@kernel.org
X-Gm-Message-State: AB4q+uGtaDSp6FL6pJwLPa2tt0nw4ftB0x+/UA4vBDiPy4OMcWOEcfwm
	dEC0zC6mr46PiznsXQUGFNFxvfNe+FSQAWdrHRpjT2hRoybE8JVPrZmpHFEVKF7tFJcPrRzQRyU
	s214Ryi4=
X-Gm-Gg: AZFdTZdhLS9qFN9MJnYKtnkahn8K5UJtg0PRn5UrArntjdzbc96MwnENuCLWr/lbKFl
	EQShhZCNjBYWFaFlOIs8M+ROZZ1e0C3aWHlhhIEry1RPe+BfQ+hWRTwm63yXB85uxalCL3J9DGd
	15E0GriVc4zvzd04JXWXo3MzGGbDa18l5lpUBJnLubL8PaJgbREXT82Er9zZXdx9t2PwzJCNHZX
	r7m9O7fmdZrDa6GPPQnmvTFsJcbvsfsiKvpXK39099gEe3dhYdmH4usd6yXNaPtcr+qe0IeYXOX
	BHom3ZVbhPivVydxFqNYfH3JG17zJfOtyM1XmqzS3Zc0lNyRpcrDlGzgdz+vEr8PYXIp/S4PDnC
	egYl5tfMeuxXjVbsVD/MIXXkn6D2cicrQeShrtmvdKKw8eP/QprxiEXA59YWXhvr8gU16y6Q5rs
	3X6qDTc9HI0OGzXFJnoHilkEuI/gj9nR6UH1SujsT5FcdY8QmvekNLTIXoR3CvKUqcddFVFO/pC
	E/MBiLDPQJw++i9AYn2NCTE58WCrT5i7O1KekKY/tdG3Huh8oYf3dcdxqwjyC47Pwfb02cvglVK
	M3duWnpbRm0mZ25/TGhTXi5pa0j8hIO7nN/WSfE+A31ggwvpJqMvuOIM4xp3Ezx1fco7sUzzjA6
	tG+p1
X-Received: by 2002:a17:90b:5282:b0:3bc:3119:e855 with SMTP id 98e67ed59e1d1-3bc3119e8b7mr9313748a91.18.1798549442333;
        Tue, 29 Dec 2026 05:04:02 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:04:01 -0800 (PST)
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
Subject: [PATCH v7 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Date: Tue, 29 Dec 2026 15:03:10 +0200
Message-ID: <20261229130311.189856-6-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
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
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 120 ++++++++++++++++++
 3 files changed, 128 insertions(+), 3 deletions(-)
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
index 000000000000..acb6a81976c2
--- /dev/null
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
@@ -0,0 +1,120 @@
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


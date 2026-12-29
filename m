Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549430;
	b=E6RbISweGkeqUeNRUQo5Ygm0uZou5UTWySqWs8i5wsI3k626o+nf9HHFooELVafdv50w
	 EyQdlMVcSyTn2dgAh2Y26vW9HLDSPoJXIuf17q53TaGJXzWMvyl6yfh1IiCh/Fjey6B9a
	 9/mpueVMrRtDmp584rp3ItBc7GUDImTcN46hsFSwLnl3fKAc4pBjPkBu/5jvtUcCitm8F
	 BRE+4XrnwIVeDhFgjxTXpZHWRzBEpqJzx8lTUXANBO3NkpKN1eR8l3uA2bH6b1TJg2fC9
	 u82fhGNfUKCDz7TWOtc9gKiBxjhofLXFJTg/iHdUlvbjTfHm6J8hGhIUWoaEtzWWB+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549430;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HAGiAQHg2jxPAaISlukyMxoUv1RNDq12D1JEctsddlE=;
	b=RqPr6oOIQu6hdiT8o0/TzaedQ1A3/Nv8BElMbGXl1gYq4a5BBESh5FTAtNInfw9+NnBW
	 2qp37fAlThOG/eMGlVmFg1amTVYpwxzSVvVTG+nIVr9ZND+pyOt7G1fKl/kXI2rN3zkcf
	 9Wleno2jZzIbk6QJEPDNs76DzAvkmWaK1gy05hRiVEQgTZIhV6No6RTiyyQVEVeM9x9/+
	 xKmpAhS3fExjG0izqzzFOQUY/aem3mZYk1GcpBE/3+cwfaCq5GHWs/XUgmoewSpxXkd0Z
	 NGDMxvpMDQoERBX4wSauCnl75P9GRL/x/8D5kueiXjTjurZo+UexZzYAXELxhyt5t/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UNSCjiiZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0B7606A31F
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UNSCjiiZ
Received: by smtp.kernel.org (Postfix)
	id CC92B1F000DC; Tue, 29 Dec 2026 13:03:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549429;
	b=3qXsp0gC408Exe6PqThBh8T0uWehJYR9r8od2ryZJah5Ha+XJLTLCI15QOz0WHS6tpcS
	 j7QmOYP2PwcvSGcMNPXZIBgOzNyJ7U95GFqk91e3rsYKfh9BhQfQUi63XiLa4uSljZEwy
	 d3E8/d3npxiu1e9hcWDbjD2aU/5swnzjet09wZiAWmFCYUT+aDaRv4LT3LbzjlhqpSv4R
	 JPs2CW/EEtbWwB/jhFlQbB15lAHG624gDxpodnS88EaSkttZ23UnQPcs6yfXsnS5F3NBN
	 aYU1CjovwbPJAiELT0XnLV5S4wds5oTwNwzQlVLw8iMK2qb++k6bJjxPn8CKtCVha0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HAGiAQHg2jxPAaISlukyMxoUv1RNDq12D1JEctsddlE=;
	b=kSuZbb3IU52BE7Tt2ibxGOLFfoZOH8h0XXktRKpDxqpIXm2pYEZnLjmuLJ0zGeaS2XCT
	 rrobyvMbDP8mwjIV8OJvFSoohYa2DJoufkTPC6VsVzeHtEWnLrN4SvuRXcYcw+/1jRwaK
	 XvYwfg5VnV/ggSeniWzpMXmHioCQfDeNtcJKGJ7Zj0NiK4rtRB9HpRA+zdk3VMhdpJwAt
	 6LY+6WdO7vVSFHl5jQyx4b/AqsOk6npv7bPpIvTn/Oe5smZ9Q61t9ttoGTJnoGD1mBQ62
	 NyByIk3P2ElMK30O2TTwhu4LcI6YdP+HteN8xVvWtFkywTQsqZqAjWeBo9kihj97rNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UNSCjiiZ;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 740681F000DE
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:03:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UNSCjiiZ
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 740681F000DE
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce46f965939so1050384a12.2
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549428; x=1799154228; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HAGiAQHg2jxPAaISlukyMxoUv1RNDq12D1JEctsddlE=;
        b=UNSCjiiZZZ03WuJF020Cq0FAUaKCZOmsNH5zwD2MnU677nw1pSusaelb+iIVLePhC8
         7eHiWA6MObZeMOloILNL7cVM0cU2or6SNPg9nFT6ReW9aNK86h/dTY4mSWFSKB47bTqW
         Qr1W08EZksruCGteMRge2g3yNnaBeXtBHB5P4MFlBkvEBVf9RQtFmIGr9YsvPEZYTgdK
         BJ7lzQ4ZKUThLcuxKMUjqtkN8xYS+cjqnJCANutI357Wow0Fkzie5f33VsG2jFRpNF14
         dvZOonu7KqyZ+6CrwAyaL9jKmWhrPRB6LasJbLkw7gMlF2JCcTsucVoWwDvSgYWHADEi
         XfBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549428; x=1799154228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HAGiAQHg2jxPAaISlukyMxoUv1RNDq12D1JEctsddlE=;
        b=pj5+3eb3DRhbBUQbGWWne6SRDVnC+O6yKSXr7ukc5Di2WIz2JBny/zb8V2PApGcSYE
         cPYCH/PKZrUXoHuAmq4Jk7JFDrWzrYW5wuEnRzImtVwNcJ+tUwRxv03qWAqjcNBtl8O9
         usvx3vDX9OvGSnuN2bwlRSJTcIf1Ow8/8PUD7XvmtmW1+q6eTg81xs74a5bQ5MpgqiXK
         NXgX5ebDN7dpempOH4LKz/QaI0XrJU+sc3VjPGyZ1vIjq4/jTCJHVq9QJvyZnYOXP7Ns
         ZTIqeRqddsWDE90OLbvm/uwKNndvRwefBBXZ2BxOWFX83FevhWzL7pVtraXrfZH+YXuG
         P3nQ==
X-Forwarded-Encrypted: i=1; AL+hErFyIYFFCiVYeS0pNr6s/R9BGwyJuNqB8+HDgKQd6zpvbS5i8sGsz31NDPfGocY0XIe3lAo=@kernel.org
X-Gm-Message-State: AB4q+uF2hZ6RKeQOHPDWOotxYRZLeIFkB9nOXdloSAW/Un0lTrH3eoDD
	sF4WdoftPmBVyIEnB9G9puqup5eLMs7gZDfE/fL/HUpGwfEJ3mhpITnlLPRSBCt221c=
X-Gm-Gg: AZFdTZdE4dZIaTaZL9ttf9qw0AI6XAzcVtr2uMQoj28yXwfWfOuLExBWbZBJfVbzrKt
	k+XGULDlJomFuuEOVYaIdagXJCqobAkzfjRBD2Qy5+aIuSMAXYPL1dLhRfGcyqs6o9OEG21XgAc
	2U8OwfyxJnJltnQ+L7VYWBKJRdnoToR54uYwZT6VxLofWe/2w66tU/mrmETYGBVIa/YEKf7vvFL
	VkBNJS5KBoZfNmjgBvJob0YMLCtKZ2UiBXUMx69X77JYa034GQGrr9s5HsFn19IQAxjFxr8Q+2d
	pd6AT4UmzEwYxBUqGzgwE7rIZ8FPY1HQksApERw5U5Uylgir5Tl5sCZjUk3By+opmxRVwLul5/g
	dyH5TUr6j6gqeHk5h238RpNy/X2sZ2i0L//VdGhBv2GXMYzHpb31uUg1m6/P13pxbimt/kY2PkG
	FE1+OEsfPgI4xcH9bYPsVAw193QwpL77VxP8LFHV5FRVpxh0oHfKylb2w8lxwqrsuODm7nt2xMF
	jAetSpdXB7xckJcENNjwCqPvAeuQf++Ug6YTfFsSoR0KSvK+HhQvu5KaWgLhm7pY3SijVuRiBo1
	+Hs1acqBH1wLVo2Crvh1Oj4YDt6zXAWf8IecC414kVkB+IoF0FWWKBiqF2Y8CtFZQTDeCWlkMTR
	meV2I
X-Received: by 2002:a17:90a:d88c:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3bbbb456e37mr16960431a91.37.1798549427703;
        Tue, 29 Dec 2026 05:03:47 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:47 -0800 (PST)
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
Subject: [PATCH v7 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
Date: Tue, 29 Dec 2026 15:03:08 +0200
Message-ID: <20261229130311.189856-4-ag@ffroot.co.za>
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

Add device nodes for the peripherals that have upstream drivers:
- PWM controller
- Watchdog controller
- eMMC controller

Move the memory node from the DTS into the DTSI; this chip has the RAM
integrated and it's not possible to add external RAM.

Remove three board-specific pinmux nodes that do not belong in the DTSI:
- emac_pins: Ethernet pinmux, unreferenced in any upstream board DTS.
  Will be defined in board DTS files that enable ethernet.
- emmc_pins: eMMC pinmux, moved to the LTPP3G2 board DTS.
- sdcard_pins: SD card pinmux; the SD driver is not yet implemented.

Move the gpio-leds node and its leds_pins pinmux, which are board
hardware, to the Demo V3 board DTS, and rename its LED node from
system-led to led-0, the node name the gpio-leds binding expects. Use
color and function instead of the deprecated label: the LED is red.
This renames the LED in sysfs from system-led to red:heartbeat.

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    | 22 ++++-
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi | 82 +++++++------------
 2 files changed, 47 insertions(+), 57 deletions(-)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
index d5c5ffc20565..a6331087458c 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
@@ -8,6 +8,7 @@
 /dts-v1/;
 
 #include "sunplus-sp7021-achip.dtsi"
+#include <dt-bindings/leds/common.h>
 
 / {
 	compatible = "sunplus,sp7021-demo-v3", "sunplus,sp7021";
@@ -23,8 +24,23 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
-	memory@0 {
-		device_type = "memory";
-		reg = <0x00000000 0x20000000>;
+	leds {
+		compatible = "gpio-leds";
+		pinctrl-names = "default";
+		pinctrl-0 = <&leds_pins>;
+
+		led-0 {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_HEARTBEAT;
+			gpios = <&pctl 0 GPIO_ACTIVE_HIGH>;
+			default-state = "off";
+			linux,default-trigger = "heartbeat";
+		};
+	};
+};
+
+&pctl {
+	leds_pins: pinmux-leds-pins {
+		sunplus,pins = < SPPCTL_IOPAD(0, SPPCTL_PCTL_G_GPIO, 0, SPPCTL_PCTL_L_OUT) >;
 	};
 };
diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
index ae9bbe0320b8..6af90d1ba535 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
@@ -17,6 +17,11 @@ / {
 	compatible = "sunplus,sp7021";
 	model = "Sunplus SP7021";
 
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x20000000>; /* 512MB integrated */
+	};
+
 	clocks {
 		extclk: osc0 {
 			compatible = "fixed-clock";
@@ -84,50 +89,6 @@ pctl: pinctrl@100 {
 			clocks = <&clkc CLK_GPIO>;
 			resets = <&rstc RST_GPIO>;
 
-			emac_pins: pinmux-emac-pins {
-				sunplus,pins = <
-					SPPCTL_IOPAD(49,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_CLK_OUT,0)
-					SPPCTL_IOPAD(44,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_MAC_SMI_MDC,0)
-					SPPCTL_IOPAD(43,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_MAC_SMI_MDIO,0)
-					SPPCTL_IOPAD(52,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_TXEN,0)
-					SPPCTL_IOPAD(50,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_TXD0,0)
-					SPPCTL_IOPAD(51,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_TXD1,0)
-					SPPCTL_IOPAD(46,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_CRSDV,0)
-					SPPCTL_IOPAD(47,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_RXD0,0)
-					SPPCTL_IOPAD(48,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_RXD1,0)
-					SPPCTL_IOPAD(45,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P0_MAC_RMII_RXER,0)
-					SPPCTL_IOPAD(59,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_TXEN,0)
-					SPPCTL_IOPAD(57,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_TXD0,0)
-					SPPCTL_IOPAD(58,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_TXD1,0)
-					SPPCTL_IOPAD(54,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_CRSDV,0)
-					SPPCTL_IOPAD(55,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_RXD0,0)
-					SPPCTL_IOPAD(56,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_RXD1,0)
-					SPPCTL_IOPAD(53,SPPCTL_PCTL_G_PMUX,MUXF_L2SW_P1_MAC_RMII_RXER,0)
-				>;
-				sunplus,zerofunc = <
-					MUXF_L2SW_LED_FLASH0
-					MUXF_L2SW_LED_FLASH1
-					MUXF_L2SW_LED_ON0
-					MUXF_L2SW_LED_ON1
-					MUXF_DAISY_MODE
-				>;
-			};
-
-			emmc_pins: pinmux-emmc-pins {
-				function = "CARD0_EMMC";
-				groups = "CARD0_EMMC";
-			};
-
-			leds_pins: pinmux-leds-pins {
-				sunplus,pins = < SPPCTL_IOPAD(0,SPPCTL_PCTL_G_GPIO,0,SPPCTL_PCTL_L_OUT) >;
-			};
-
-			sdcard_pins: pinmux-sdcard-pins {
-				function = "SD_CARD";
-				groups = "SD_CARD";
-				sunplus,pins = < SPPCTL_IOPAD(91, SPPCTL_PCTL_G_GPIO, 0, 0) >;
-			};
-
 			spi0_pins: pinmux-spi0-pins {
 				sunplus,pins = <
 					SPPCTL_IOPAD(26,SPPCTL_PCTL_G_GPIO,0,0)
@@ -291,17 +252,30 @@ uart4: serial@8780 {
 			pinctrl-0 = <&uart4_pins>;
 			status = "disabled";
 		};
-	};
 
-	leds {
-		compatible = "gpio-leds";
-		pinctrl-names = "default";
-		pinctrl-0 = <&leds_pins>;
-		system-led {
-			label = "system-led";
-			gpios = <&pctl 0 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-			linux,default-trigger = "heartbeat";
+		pwm: pwm@7a00 {
+			#pwm-cells = <2>;
+			compatible = "sunplus,sp7021-pwm";
+			reg = <0x7a00 0x80>;
+			clocks = <&clkc CLK_DISP_PWM>;
+			status = "disabled";
+		};
+
+		wdt: watchdog@630 {
+			compatible = "sunplus,sp7021-wdt";
+			reg = <0x630 0x08>, <0x274 0x04>;
+			clocks = <&clkc CLK_STC0>;
+			resets = <&rstc RST_STC0>;
+			status = "disabled";
+		};
+
+		mmc0: mmc@3b00 {
+			compatible = "sunplus,sp7021-mmc";
+			reg = <0x3b00 0x180>;
+			interrupts = <20 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clkc CLK_CARD_CTL0>;
+			resets = <&rstc RST_CARD_CTL0>;
+			status = "disabled";
 		};
 	};
 };
-- 
2.53.0


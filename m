Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633958;
	b=ie1FJlQOsDM65hu4qlMvsU8J90jm4Vy60uxTwiO5gxC+/EG4aU2YWTC+hr2YdttdRCMN
	 EDIPXqirlhvggSx85XljKW5QQrMMbQutSZd+RY4NSZ0/7EUROSRv5oj3uVWqOysCbS4CP
	 82jsXibULZJ+QJvO6hsdv55IUY18bTlOkeJuymjLW2zKxNXzODgVfJzqOgvdkJgB4u/7o
	 JfgdjR4ERKlHIelt5vAHxITwEcf1BHghP8LgYii2Ms9Nqc162i1falTJVdxrpd/RxESri
	 HYSz4uTNbit6z/uCbn6rGAV79swg8CnqZA9jNTOoILz4sT5/xsupIA2y+QkCV4Sv3CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633958;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=10miYw47qCMHf+qxa7rsdX3E1NsrblD06tAUCoLFmZk=;
	b=paw88R010OiHUsmfLZhqZyB1FCA4s08ccV1X5U1CuZ+tjkrzycc1IgR2r3+VP//K0gaA
	 xhX/y6Esxb4G7bIG9en348+VafcmOc1oDj5dqOcdEjCprk82fzdXhOqwNuIxxU76A65Vp
	 3CB49XaOJzSWI39QjB27VXYQjCw6U0cN3grBOm+qYY+azGU7wdsZk2DFQ7WThxgnNcka+
	 XdTVCUwxapz5BgP8YVXorTPTZXdcIvgOM48m1lUxX/23mV/pGKu8P1HBF2W4UXU7sHgI9
	 3dxn4wn3lu7jxCrGIj7jYH9bGnscOo4jA/NbPvLL7K2ldkKhaejzn4g/awZqo7hFtTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HkliHYNi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5A5606A330
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 08:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HkliHYNi
Received: by smtp.kernel.org (Postfix)
	id 41E4E1F00A1C; Mon,  7 Dec 2026 08:59:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796633958;
	b=IPloiCNA/UI7dGS+7qr0tUDzCf5EniSoOSgiqpVMxgTZzhCDJsd/gkh/+mYaUOrPruYp
	 QJNsbsya2JzuUBI7CkvRL6ecGLvf7rLE5rAqefZTisVSIl+SObxNdIVAuEtxuhiRmI9D5
	 VbkrQzUTBBVzzvkYc8dFqI7aXySucyMNsy5FR1I9rWDDUB/kY4UVUY0w6Dyr+U8ReiR1z
	 C/LtVHkNQyAZoUD8M7/qkvOVSwx71YuQTVq6sBShOBzeDazQ9Kelt8Cnn7qY0/+N/zTTu
	 kSnKYfomTjXyqpR4yv4Hv9L5Ij5aUxyzkhIPJV4Ai1OJHf4Bvta2jJIoK5eL3FV85WA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796633958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=10miYw47qCMHf+qxa7rsdX3E1NsrblD06tAUCoLFmZk=;
	b=ibVdPhc5z7l3GAy4JxQrDlQ+tvBfQANRh+IctLvnsfLwY1fFZ+7KWRU3bUDpgKZ5Fjbj
	 DoBw9/Xw0Yab7lhxkp2YVGDaAieCriGS9LYMmVgt0d7ts/55lUtpWZVAGVbWEvO1mouU0
	 +XXxL/bU8jb6eAQwVagfq5yzQdFT8Khr8mjHgdonC7DE1FhCDf5YD0qp91OBMvEGuuTVV
	 UldVJrvqwINq4wtKZN1wkMjHJd2Xr49gyxzu4TvTKuTo605xILZrs1D4UEKRVfnOSuhP7
	 08BxRQaS8EOKPKTu2MmT0AWkruOb5SsnAn1MV0eQeQGRss3xrpq6JgLNXOXxWn6LG3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HkliHYNi;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D7B81F00A15
	for <soc@kernel.org>; Mon,  7 Dec 2026 08:59:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HkliHYNi
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 0D7B81F00A15
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2591212f8f.1
        for <soc@kernel.org>; Mon, 07 Dec 2026 00:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633955; x=1797238755; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=10miYw47qCMHf+qxa7rsdX3E1NsrblD06tAUCoLFmZk=;
        b=HkliHYNiScRzEbV0HwowQqPr5m7cqljlIPwykU9bEmHzBu8py8mlor6Pn/hd3sAZb+
         sCQnG3ttJGy8CHq6ajGMu/8h0wX79jfrH52oLjR/zXYaszQ3CvNxNDKSLXZ0DnOdWQxu
         lXB4JjDynMz8JeIiKwTh5vNCF7g+P88fCI18nVJAuCUW9Gnlt8Pzx8a3SYIOjY/TKbYp
         f5EXgeG6N9zow5iC34BSkpEJcDCFNYCQC2iOgOyQZgkMygTEavfzZnZ6zo3tyzfVKfVo
         5FFg+Jq9Knnf/CiTyin5UbkjScbkqF1C+/8fWG1AscRLLvSMQQbP+BDv9cQEivk3Gyi/
         D40w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633955; x=1797238755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=10miYw47qCMHf+qxa7rsdX3E1NsrblD06tAUCoLFmZk=;
        b=RqOZodaDoNIvseXiHsoWJ7H5tVPaEKidhW5R4UW+6AIbr+Ph5UhJyFyd3CTD6POCQq
         NDi1nvyFnWuMzGAidEF1qpubpywQtqk58IsYOYremovkuYgodqpnnxOoZMJP88u/PaJX
         OnG11SIl7fUEGqtbB+knbfUnhVLj5U4j+Krdz1B/bQLE71mHXJnif2dHEu8xCjNmEy3+
         GjHkt7OJlf5TfQyGtkvD9rA3Oo+9Abdi+cTsVgGc7EkQj7tG0MPB+u/cl6VNch61BXBc
         02ozNogxbq+b8hKQyyK6pmOmQtyvCNISfXZcCHfMdDgdF4nx/C9kO3G0ocJ7uIms2S8W
         Jy6w==
X-Forwarded-Encrypted: i=1; AL+hErGC6iMGFgL2+u5Z9yqZwFG0Br3FrUaXrLfb5mkzLgof8vOD0lIoVuZrrtyT2xZWjtgrMOg=@kernel.org
X-Gm-Message-State: AB4q+uHkghQaDtIUQNqS62UaJezhjFHFcrW2ptC/y+EMkrOgOC4FuEA2
	QrW2EG05hTYesXATKmdJ9Ip2l/KSe1rXztwD/uIFv6kcxjYCTG0DLevR1CY4Dwi48qE=
X-Gm-Gg: AZFdTZdU2GR1KzYXo5unHrsMNcUXKMenshEZWFCEogLbKwsPwHzx2vuNQVvZSLBer0b
	iEqFHzV6Jy+h6kTQOhp/FVHb7kOw8mQgh/Lee79SvphM2crvoQXI3xRjrlFWnQa223CCIWpj+ev
	2coVcRQgyDrYycZgfgSfvlBMgF/FDJ3v2Yjq/191EbV/c9k3WMPz7VAvw5D5GtEaF+e4oJV/Nvz
	M57C1bShCadaEJwD3gGUKgg/ZJ/HOT92vs/KJHcVO1r5z3iv4d+jEBZVu5TF8vDctwJx+A4YUmN
	7VZAfYpQ5Xyo7n+gX9Zy5kvCjSnPuWb4C8vIgBD1KiafVaC5mGv2z8x5zOSOV1uoa7cbwwNLWPN
	UUhfGH+f6QBzXYpFsD/S62Bo1Uf1G39iG9Wmaj3AYRSdNY73HZ+DL5tdS3CmEOr+aCKfqmWF7eU
	GY0Er+PNms6l4bQUK2o+zk2FKQ0Sfv31J7GpVDhDILD5oUXnR2K/UMTRPVeCxXMloKtzBV+65nW
	9VrIij9sOeaxucmzWFPHxiEEPsE2N4iSxxypeVrPgzqeh9aA+Ys1OXo4tY19c2crWcavoDh+MLe
	i9UhOk5b5PrMHmYxie8mp/7wbVtVrhlLxYi8cqeyzKkQatXmBR6DBTMZopTHVictRHtpn75ezk0
	5MTjIaEw=
X-Received: by 2002:adf:eac2:0:b0:4a9:4dfa:c151 with SMTP id ffacd0b85a97d-4d1e974dfbemr14899333f8f.26.1796633955583;
        Mon, 07 Dec 2026 00:59:15 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:15 -0800 (PST)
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
Subject: [PATCH v6 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
Date: Mon,  7 Dec 2026 10:58:45 +0200
Message-ID: <20261207085848.397481-4-ag@ffroot.co.za>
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

Add device nodes for the peripherals that have upstream drivers:
- PWM controller
- Watchdog controller
- eMMC controller

Add a label to the gpio-leds node so board DTS files can override it.

Move the memory node from the DTS into the DTSI; this chip has the RAM
integrated and it's not possible to add external RAM.

Remove three board-specific pinmux nodes that do not belong in the DTSI:
- emac_pins: Ethernet pinmux, unreferenced in any upstream board DTS.
  Will be defined in board DTS files that enable ethernet.
- emmc_pins: eMMC pinmux, moved to the LTPP3G2 board DTS.
- sdcard_pins: SD card pinmux; the SD driver is not yet implemented.

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |  4 -
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi | 74 ++++++++-----------
 2 files changed, 32 insertions(+), 46 deletions(-)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
index d5c5ffc20565..d764fc1f946e 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
@@ -23,8 +23,4 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
-	memory@0 {
-		device_type = "memory";
-		reg = <0x00000000 0x20000000>;
-	};
 };
diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
index ae9bbe0320b8..9963501b6a41 100644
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
@@ -84,50 +89,10 @@ pctl: pinctrl@100 {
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
 			leds_pins: pinmux-leds-pins {
 				sunplus,pins = < SPPCTL_IOPAD(0,SPPCTL_PCTL_G_GPIO,0,SPPCTL_PCTL_L_OUT) >;
 			};
 
-			sdcard_pins: pinmux-sdcard-pins {
-				function = "SD_CARD";
-				groups = "SD_CARD";
-				sunplus,pins = < SPPCTL_IOPAD(91, SPPCTL_PCTL_G_GPIO, 0, 0) >;
-			};
-
 			spi0_pins: pinmux-spi0-pins {
 				sunplus,pins = <
 					SPPCTL_IOPAD(26,SPPCTL_PCTL_G_GPIO,0,0)
@@ -291,13 +256,38 @@ uart4: serial@8780 {
 			pinctrl-0 = <&uart4_pins>;
 			status = "disabled";
 		};
+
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
+		};
 	};
 
-	leds {
+	leds: leds {
 		compatible = "gpio-leds";
 		pinctrl-names = "default";
 		pinctrl-0 = <&leds_pins>;
-		system-led {
+		led-0 {
 			label = "system-led";
 			gpios = <&pctl 0 GPIO_ACTIVE_HIGH>;
 			default-state = "off";
-- 
2.53.0


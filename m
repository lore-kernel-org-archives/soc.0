Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552305;
	b=4Iu5+y/oWu5Ryaa6ThiNfylDFONyEWQ1mVUyk2IXcYAO1gOK+2qJtzQ+7MFqJR9pFkqR
	 H2eXLyUJWwXhi0omtTSwb6p3byJtgwcP5LNlyAf/PflwgSu29G54Jq+HuBoGs4R+jSJU9
	 DKX9RMDnacVz6pIsijb9a+LDiUcgD11hqVLA+mQbWmqNcthmMroEHDYMRPu7lwP6rPji9
	 /Q8q2f9SGK5tdD5fwX3d94WvvQ4swSMUPqtOjqH9kp7WpVQTX4Z9amv4sgZ1hekZUzmDY
	 ID4m7qWYo4P2Qu+mr39oDTkM3Ocyn69a+ygR2tHSytfLy+T90eV+XKc1hfmWPWlBB8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552305;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r/Lf/QE5INxYMEjW08XO9yHQjYtXFAeV+MaiRv4M0kw=;
	b=CqUzFdTkqAoGRiplNcpdyVm2AIwEviGlpYALDeDalUL9qLXe3m/Kzhly5LBQb+A9cDMI
	 J2QPZQxrbW06GPgegGAKXNkRImUFv5JxwsinDpyDrO1iChtRBOmlemTDFhbd7KHbtIUv8
	 dAaAeRePBVHM7sxyp1HxrafLUE3KeUSb76azzl7ZeiMuoVIWfG6J95vUfFM31FU/mvaPU
	 IeOXlJnQDLL/4EgzQExxRx+tpuB1qFrwnLdMsyp9D9QCwt3hNhef3uwhGF4wmOcaIi6eX
	 5SBAbHEtoeQeZnsPtudwID/2wauZ2vKeuAhVcFReT9fLa2Nt+3CCXSN7NAXS/ooRO4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XW5Z1LvL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5827606A683
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XW5Z1LvL
Received: by smtp.kernel.org (Postfix)
	id B76ED1F008B0; Tue, 29 Dec 2026 13:51:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798552305;
	b=qEa/UX6snXqG6t0E+nWU8fK1sWS9XedgCdZQ0Wcnag0Wxb4D6KWe47Agw0vBkQsYxqhu
	 FUrLh//vg0ONHHlZdZeWF7Jh3zgpy9pR9hIxzzdOWusP+b4vUqo8k6URXatKrpjMBJtob
	 4mfT/h/5aAXSHllb063MDDQ9nyUu7QMAxHuQ3dNVdf4qOs4PHkNX1WxEQMwn3ELzenIFn
	 iyodDEI+fuZQSCnCvDQBuIpUjFob7dA+qtqpWH1dJICEb/H4tVfy3Uumn5+gVPDLVNvHb
	 H7weTLB78ayf5MR2hwaqXwG/kH7udD/9hVQIC7jTdLhgSv8Ms+OkR3wORFiOIF/3t7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/Lf/QE5INxYMEjW08XO9yHQjYtXFAeV+MaiRv4M0kw=;
	b=rwrDYCG3iXO/0xNySN1BmGTXL+udq0tLlZcezKKeuJXuk0CT0P4prJVn9Hg7odNBkQYL
	 Jq0uDU85gYgUJHEMwMffep9TlVojmg3brA0rA3GeIqNogAK7UhOApl4o/rW9DVVS2dNqN
	 rMyC55Df/j7W+0kDcOMksO8kvLM9L/FTmFzga5X0nqTSjA79q8h/2cvPwG8lz3yry7tXc
	 nvvEQ9UgKBWwkOkZZeEc5xKZQ7l1Xxa6LwF44HxapdXp/xZrnvtSg4FiVQNyGThC3xY5H
	 +gRRia9GrQBtvpIVZ05eAxi0bzAlzN3aMaPOC9sDWt7MQcG7MSaa3fm7YbYwdahRurg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XW5Z1LvL;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0DF0D1F000D9
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:51:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XW5Z1LvL
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 0DF0D1F000D9
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso13791801eec.1
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552304; x=1799157104; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/Lf/QE5INxYMEjW08XO9yHQjYtXFAeV+MaiRv4M0kw=;
        b=XW5Z1LvLmQxVEbwTgq0TDeyVfPdicO96zwSOYNSvsKzXyS2d8airhiokQsk4RF04kw
         nHArmRkOmi+yzNQW25Y8DJ0F2y1euHmPE9je+d3vreM3j+TkC+DW8bvoqhKX22PwGlAk
         yT5hl62zy2pMy0/bPbeXm9o1sMMA71XRWLXkyW+lnAKc6Q5DMXj2nQhDpwrn0UGqucbD
         bC/ckh6n1yre164rDtFuRyQR1ZJz1S6Foajd9qKhTaAk+dJwIuOVrtxvmnkAwU+AYNJQ
         QE0uVW/mLVd9qmjst4BajzFtY/TCQzjU6sbpMMT1IqSQ5NPNOnIShUPF1qGJGttpJM2m
         OZWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552304; x=1799157104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/Lf/QE5INxYMEjW08XO9yHQjYtXFAeV+MaiRv4M0kw=;
        b=ln0KRo7qkW4ED70FT3k6ixjHLhcsrAFBYDQFVI+EqqNK8x/G6pv/hyrLXpYJABhEHH
         LWa7Uv1WM5hKDzZXgg4d2krQFhfwAj/Zvta+JvX9tX9pbVZwtU4Wr9lyzwF7I0UFOU2e
         8uLPF2I2CUrCgfugPXdsnNehmUfLhOCAZ7AUcL0NGdVGkbCZggS1a6gxWfGNXcDU3mbi
         fuJEAAPEu7jjX9VeJVLHuMuVMoEdNaWJILzs8HeZbCeN+VbZf1ROM3y946ab3Ynp2nYP
         sIaMNc0Ur6xwvC6SMWC/pIS1dHLxYZjYHepPB/8v3vvWYIPprKEaT07EYVpsmBt3iJ3c
         irBg==
X-Forwarded-Encrypted: i=1; AL+hErHoQ7S6LR5vIT31znRw7jX9KHJvzzdflwaklBJktf/eOkO38b6p5/zc8jOqEXRwyuHADLE=@kernel.org
X-Gm-Message-State: AB4q+uG4ll7D/AfVN3T1ZHIf4dtCqg1WFI72xbkdNT/iq5aKOGPENTNB
	15qBDzqohuIt/ujkVTykFwByLE+a2VFFxkX+idmYqYRHrdS7vshw0M1j8nHWFF4BoHs=
X-Gm-Gg: AZFdTZcRPxQgBlOcIEvKdj2ZP7EyFO1ZefJxeHxsnUx8cUkdrbij+Q1OYgr1FQ8XSC9
	cceV3orol7r0G7hWlkzAKYlneiQkV0q43sFmX5xvIBTn3HYQ+zOkNr/q6N8kF1raNKxvCHDgGSE
	CZs25QXxbaOz7OioNqozgZ1yS7xLC5sTmjqZukYjaV+3U3gmpB1Z836SNxDPUQAu3iXZf5poBZq
	8oIB1v/qyYUlhqstOKNUR/NuxA1CsgECXlWYwnEQe5LAq7N7HPWj345yWT/Og4TzK6ZcqGLSZp4
	Mo/hI+cGOFXU77gKzZgTe+/qcWIxbd6ZUQGoVpRBYnVuDdFVRxBGPNOqbmvt3oVH1QObEKr6qU2
	FZ4oQUgyremeKL9qk9C/ggXNDhOVWCqFITFcmzqsOKjOmZf1XbAx4TqBN6sLqmJ9H9/hARidKvj
	AqR0JnTWc1feCuZScTBqF53OWDAdUSNo/h4YGzo5BemI7TpIXojelOa04E4IfQoGIk/Fb4aJtCJ
	QIVBm+2OuytzreS54+/ia5Qmz2UQCVbByw3DUP1QWuVfyrjEtoGiJSOM8K56Cy/PdiKqJPxD+e2
	ID/rkV3bTwJfYAcPhm4C7Gejs27neap454mTufUYanupIxfdwQOM1Clx2be8s3R/q1ftIpDrg+4
	W/j4m
X-Received: by 2002:a05:693c:a78e:10b0:38d:4026:f22 with SMTP id 5a478bee46e88-38d40261122mr10869634eec.11.1798552304187;
        Tue, 29 Dec 2026 05:51:44 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:43 -0800 (PST)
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
Subject: [PATCH v8 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
Date: Tue, 29 Dec 2026 15:51:04 +0200
Message-ID: <20261229135107.209293-4-ag@ffroot.co.za>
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
system-led to led-0, the node name the gpio-leds binding expects. Add
color and function (the LED is red), and keep its label, so that the
LED keeps its sysfs name system-led.

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    | 23 +++++-
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi | 82 +++++++------------
 2 files changed, 48 insertions(+), 57 deletions(-)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
index d5c5ffc20565..95595e5cc187 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-demo-v3.dts
@@ -8,6 +8,7 @@
 /dts-v1/;
 
 #include "sunplus-sp7021-achip.dtsi"
+#include <dt-bindings/leds/common.h>
 
 / {
 	compatible = "sunplus,sp7021-demo-v3", "sunplus,sp7021";
@@ -23,8 +24,24 @@ chosen {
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
+			label = "system-led";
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


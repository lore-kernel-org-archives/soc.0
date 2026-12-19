Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695699;
	b=tVATgvQlWH6irbmq8PZ0PLxWn+2uYFlAkc/7ftKSYZhT4Oh05L4cniRGAubjDkaZRpeN
	 K7E/2vCNj7io52w8k2J7xRBsJ1Z0R1Uf8yLbi+wXLynETAObXy+Ll1dOhoPt1h0e+vPq2
	 tWvXkyj8rXybDg+VDyN3b08JBPsIPiI6VJ8QJHXsQ/eoiEmdBNgAwjGSKWNGH/drMho/m
	 vqP7TBNC6mC+EPaNV5MXYF44J2WefUz7h2vgDYB9YuHv5ewNTK3zQk9urQErKf8fXntPT
	 LC9H7DQtJNfcelgSNehKItx3dfoqQ6RJcFG7O0SO3uPvfxNo69VOz9PoCVeDqMyaf6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
	b=jnAxCmk30TJHc8eyKOQpYWwwmqnN3AKad4MEbX+ZtqMA37Hb4iBasdegWUp3dy4MOHEt
	 Kxfgxx+7u852huCbdsXFnsZq03TeKj1UOpBEIrtPLTnu0seHme2uchNvsAuO4cReR7jfr
	 QDa4d28XT2iHM30Ozm5S9iH6hbEzk5b1l/6hierCtUI4sjP/LX651FITUcQ0HVI2VrAKl
	 41cifyLCrndF/Na9gMsAJl7Nr4OmzZ2v2EldRrD1Eg504KR9P7PbwG6tTgAcWCiJwswnf
	 mPSrcTaIpvG8wXTFzWHVE/nKR9FbKfXV3IBloFEJBAcFK2IhlHffZH5YoNbi3PMG1aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM+BORg2;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5EC606A332
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 15:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5EC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM+BORg2
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso1591343a91.2
        for <soc@lists.linux.dev>; Sat, 19 Dec 2026 07:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695698; x=1798300498; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
        b=uM+BORg2KvFS22moZW8N8CT6499wBMhOygjDaRf8visYHvoCisRmPmT9zmT3WONK+9
         KGlj5sDBYUvA4Nk9aNnklhQ+vtWecG6EWJRkEpw+dk4VPBDZYUs/AhPB6DnIjVUyW62Z
         NAQ5WEZ+o/Ez1NV5mz9WYp//0JtSr+mwRtsqH6/knrYjD/32yGo17zhDr4AxSpMuq4GK
         HJvm2bqqScVuxRUs8uP/x/0pUBj+bnRCREwq49ieNb7PUJ8BLExYFMBWZQek1b12gWbE
         s3AYYrBvUgZlLFvH90m0DZswp7VlG9mfLF2nWKyWA3tfPdBhO9/LOap8Quf1nZxU318X
         6Hqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695698; x=1798300498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
        b=SCSaYL04PpEuf5ByrsPYWO16xrh+GS3jij18OtGPLCdrCKCa9sQvT/lBGxv1maKxAd
         Wz8Xk1Nvio4EndQ9u7qSUiC1icJA3GUOgMHsKMMnETCDUNAEf2RVow/ba/48FN//it3A
         AS0x/C817SW7TrDbPatTi1ldaoTPJs2MKuxMfedFkddHXeF+QOfejtbtIk8wYZq1H7zV
         bcDiyzFr/GH241SaLgfAHXgzJdT+kJuNnxn/iQYklK70HnLPOBGS5MPon2MK7HICzxAs
         ZVFb0G/ckT+cNBDT96owsyR6yUasO8MZMRRIbpMC75hyBMhivFubCf6WACtOXZBkyrNx
         Sryw==
X-Forwarded-Encrypted: i=1; AL+hErEcoQzQAPrggtlINFka+iUPFkktm+uNZjpS4PHo/14lDOL9N9qp++3WDieiMTLdtW/QHpk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHazwvuNCg2OT7QTt79uW4tsUd3pmU5PawB5C5DJmVfuxOySezJ
	CnnBcvyK5fzXzEumBeeO+k0kYbbYHNoXRqeWaKeMV0ONPyXS7mtZikZN
X-Gm-Gg: AZFdTZd2vwAWoanIjeRzMhCil/Ksjj1P+7m5vaxXKNHod8KLK39ZYiGpCzVkNsYLLS0
	o6upukDMsE/ssAF9q4P0PspIfzCJQZwq6fYd13aPEsDo9YqcS+AYym5eZukMF4dZBluSEds4XGK
	/V/WGDVJPSANwRmvEo8lr5S4pXkRr8gr0BI6OZ3vBC1e36xoaQCV6VGur7vlozZlTgH6Oo65SvJ
	WCNEUDNVvui9d9VggqFncEFlJsjugs3uraKWEpd3VZDBDe5JhRpaEy3cv/CsWplyPWUOzV4HTSs
	QBrQ91fALfLmHoUZXrR2t379eAyBwweqt4zXuXmE3dwYu6P23nQd59lnPgf497Q5WI+SgA+pmNz
	KquhV2uAHdOr5U6+9j2InCQNcl97SbPsAZxRgen8249P1xFrezF9EOA0HWSOgq18yRHEvwBRaKe
	DD71y94tmTLR0XWfShtzGkVaYRgtPQ+Y2zn4lz9nXLaBPOfSXKZPGvDUVm6bQUe3tKj6znf6UwB
	BOeIWuhSL8r7wKn2eWtnqa8hjRCJvYpajVOK996qDCjPhpq1y9S3sk+u2GAQ0mge6OaUYBiJuaj
	3gn6+NQqmzwenWLL83keeX4fBO766PjxT2lbv8Y4xV7tnY6ViStmKJcDUwM=
X-Received: by 2002:a17:90b:4ad0:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b9b35f174emr1925245a91.6.1797695697723;
        Sat, 19 Dec 2026 07:54:57 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:57 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 5/7] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V3 board dts
Date: Sat, 19 Dec 2026 23:54:03 +0800
Message-ID: <20261219155405.37268-6-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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

Add minimal bootable Device Tree sources for the Phytium PE2204 (E2000Q)
SoC and Phytium Pi V3 single-board computer, describing the big.LITTLE
FTC664/FTC310 CPU topology, PSCI, GICv3/ITS with PPI partitions, ARMv8
architected timer, memory node, and PL011 UART console with its fixed
100 MHz clock.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v3.dts  |  33 +++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 226 ++++++++++++++++++
 4 files changed, 262 insertions(+)
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi

diff --git a/arch/arm64/boot/dts/Makefile b/arch/arm64/boot/dts/Makefile
index f2d7cd6eb569..4605ba7f0fc8 100644
--- a/arch/arm64/boot/dts/Makefile
+++ b/arch/arm64/boot/dts/Makefile
@@ -28,6 +28,7 @@ subdir-y += mediatek
 subdir-y += microchip
 subdir-y += nuvoton
 subdir-y += nvidia
+subdir-y += phytium
 subdir-y += qcom
 subdir-y += realtek
 subdir-y += renesas
diff --git a/arch/arm64/boot/dts/phytium/Makefile b/arch/arm64/boot/dts/phytium/Makefile
new file mode 100644
index 000000000000..e7d9cbff5710
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_PHYTIUM) += pe2204-phytiumpi-v3.dtb
diff --git a/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
new file mode 100644
index 000000000000..fbd6915f9266
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
@@ -0,0 +1,33 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Source for Phytium Pi V3 (PE2204)
+ *
+ * Copyright (c) 2023-2024 Phytium Technology Co., Ltd.
+ */
+
+/dts-v1/;
+
+#include "pe2204.dtsi"
+
+/ {
+	model = "Phytium Pi V3";
+	compatible = "phytium,pe2204-phytiumpi-v3", "phytium,pe2204";
+
+	aliases {
+		serial1 = &uart1;
+	};
+
+	chosen {
+		stdout-path = "serial1:115200n8";
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		/* Populated by bootloader via standard FDT memory fixup */
+		reg = <0x0 0x80000000 0x0 0x0>;
+	};
+};
+
+&uart1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/phytium/pe2204.dtsi b/arch/arm64/boot/dts/phytium/pe2204.dtsi
new file mode 100644
index 000000000000..aecf8d3cfd2e
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204.dtsi
@@ -0,0 +1,226 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Include for Phytium PE2204 SoC family
+ *
+ * Copyright (c) 2021-2024 Phytium Technology Co., Ltd.
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	interrupt-parent = <&gic>;
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	sysclk_100mhz: clock-100mhz {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <100000000>;
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu-map {
+			cluster0 {
+				core0 {
+					cpu = <&cpu_b0>;
+				};
+			};
+
+			cluster1 {
+				core0 {
+					cpu = <&cpu_b1>;
+				};
+			};
+
+			cluster2 {
+				core0 {
+					cpu = <&cpu_l0>;
+				};
+
+				core1 {
+					cpu = <&cpu_l1>;
+				};
+			};
+		};
+
+		cpu_b0: cpu@0 {
+			device_type = "cpu";
+			compatible = "phytium,ftc664";
+			reg = <0x0>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			i-cache-size = <0xc000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_b0>;
+		};
+
+		cpu_b1: cpu@100 {
+			device_type = "cpu";
+			compatible = "phytium,ftc664";
+			reg = <0x100>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			i-cache-size = <0xc000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_b1>;
+		};
+
+		cpu_l0: cpu@200 {
+			device_type = "cpu";
+			compatible = "phytium,ftc310";
+			reg = <0x200>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <516>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_little>;
+		};
+
+		cpu_l1: cpu@201 {
+			device_type = "cpu";
+			compatible = "phytium,ftc310";
+			reg = <0x201>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <516>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_little>;
+		};
+
+		l2_b0: l2-cache0 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x100000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+		};
+
+		l2_b1: l2-cache1 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x100000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+		};
+
+		l2_little: l2-cache2 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x40000>;
+			cache-line-size = <64>;
+			cache-sets = <256>;
+		};
+	};
+
+	psci {
+		compatible = "arm,psci-1.0";
+		method = "smc";
+	};
+
+	soc {
+		compatible = "simple-bus";
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+		dma-coherent;
+
+		uart0: serial@2800c000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800c000 0x0 0x1000>;
+			interrupts = <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart1: serial@2800d000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800d000 0x0 0x1000>;
+			interrupts = <GIC_SPI 84 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart2: serial@2800e000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800e000 0x0 0x1000>;
+			interrupts = <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart3: serial@2800f000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800f000 0x0 0x1000>;
+			interrupts = <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		gic: interrupt-controller@30800000 {
+			compatible = "arm,gic-v3";
+			reg = <0x0 0x30800000 0x0 0x20000>,
+			      <0x0 0x30880000 0x0 0x80000>;
+			ranges;
+			#address-cells = <2>;
+			#size-cells = <2>;
+			interrupt-controller;
+			#interrupt-cells = <4>;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			its: msi-controller@30820000 {
+				compatible = "arm,gic-v3-its";
+				reg = <0x0 0x30820000 0x0 0x20000>;
+				msi-controller;
+				#msi-cells = <1>;
+			};
+
+			ppi-partitions {
+				ppi_partition0: interrupt-partition-0 {
+					affinity = <&cpu_l0>, <&cpu_l1>;
+				};
+
+				ppi_partition1: interrupt-partition-1 {
+					affinity = <&cpu_b0>, <&cpu_b1>;
+				};
+			};
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+};
-- 
2.54.0 (Apple Git-157)


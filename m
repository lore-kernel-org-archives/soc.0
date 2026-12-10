Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916510;
	b=J7vamBCcV1u7W8znIjsEezrKdh3h2MsuI4IniHfU0S5mI2+sa49z3DjZJBLvfUsjHURK
	 QUhSKhChI7S1cMh9DAlXe6EImzfzsSco/B1g/LOLrZsXpSMDRrXChoBsUDhVtJXm4E7AN
	 /dRPIc1Ufu9lIiv2TQWzs14ubeEIi1jEJ49e+Aju04S2kfi0/8538Rd5moq5eZ4/n3Vew
	 FgrpuZcjX+vQJJZg95Gi/bdz7WNcCalQLPsrmsgnHiZakjS7KxlfOD+FY8Ye4TXTmAspU
	 nm/jfxuLBAjeqtKoNqaMC/oi0hzc8YJQoKStvIiKWnNR0Soop0q+1hnzmzB8OWeRiww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MmAcwmWl3gCorlQSox3h14d6tQ6XjYmEz6fc3PllbOA=;
	b=kGF4ZQA70qOkqW5+UcNforfCzXWCore12nz2ntM7IkIc6zVUuPXxh1LVUMMTgoXl4jtp
	 oHMXrDzCEk580SWsWREyeesaKQ9zWGEGE+GCFvCGRCy9Dx97JadlDLkT8OkTqeLaX8saG
	 T5iL5k0bM7HQ3obW6I5VxeO5ZnDJcTPUpeSZI2eMp11huzgiYyMsR6nFa3nPqXf+xBNmp
	 A8bs+oQCdS0Ctk5khaDjRGIrBVPdpdryR9py5dXxmX9i2r2KzdyhUn53vBfvqLq/IDjAg
	 K7yoiGRR8UvBPA1eplcVFNR635RyNEdPqQo/Zp6fzd84BvCuMBQD6KWb6qLGpcc83OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1cTwGeq;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD60606A330
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD60606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1cTwGeq
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso7363425ad.0
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 07:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916509; x=1797521309; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MmAcwmWl3gCorlQSox3h14d6tQ6XjYmEz6fc3PllbOA=;
        b=R1cTwGeqkaAymUSSzRhtcxxF9aRQbaZh/1EBcWf3CSmu3oXj17r/nxMDRm/gOayOdW
         SjF7ZOw5zikU7cHlJDNKVB0Uez01uX6+BWLujwb2VZeFhYk+u2JLk33duy7mI+CiyH3B
         1zmBLQbEGsOF+TLgo2aUdxwVAdvKzK9H418i4oZi/V5C0kXoYmaem11zpj0yFDOcm3UQ
         yszcd1J5dkmWmLgNp5FOx/zBiiLLI7SJRrxnLbofwio5rVfN5QTUZ094cdcAqfJIvtJC
         iKm3hjBdW8tzi8ErgYs092/JRtHFT6PYycqybu+CmZczbRfGBdngS30n0v+PsfNrDYhq
         DkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916509; x=1797521309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MmAcwmWl3gCorlQSox3h14d6tQ6XjYmEz6fc3PllbOA=;
        b=aF/m6os5hdMPbN9E+EVy4S4EglqQQxXGQSKhuUho3QMxSh3p3HphSlenjduqTEmrQX
         bc2R5UwVsbKl/XJ4vvAgj2x55yTaHSZCL9r+FiO9lcJhF9P5jvCD6DfFzfIhtzfmd8kC
         enFFe1vlVgVHfAkmStm9/nIfSzoENilG8Fd3MWAq4x5lwCHU5BBsJB3REsyeDh/NkUwu
         MYMBHXVoKod25wrbWXHIkKt1fzvm/Rg541O+EB9lC37cHlhltpQ0/AYcxKZb3lhxiOQw
         veHgJiZFRn/DQ/Irg0XF6nvkVUULgqg7R8rb4Je3K/GV3sjEJLdSMv2tBIDPiUNd9Rhx
         5Png==
X-Forwarded-Encrypted: i=1; AL+hErEmyLyAiV+TG8O2QggPDQ7P0u9/NwZy/sIvBTUTQpJoudpnJ1yIWqWqywqOpVS2W3iOKV0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGVeRECMyo7BvbQQWfdSC+uLWbpS6wWkF3pEl0EqsDRjBuSIOvS
	PgVvEi57YRo8wYJ1PM+C1u+rsAnphoBOUw1Ed5T+UY+7vRemiKXAkZ4Z
X-Gm-Gg: AZFdTZejKHaxKG9Ppx+nL0nQqQIkAe3Cwfm/nk7Ho6IdaLC49dVhbpi60WtcINRAM+w
	FAdqIA56Re6sw8fY67M2os6Tr8FG7R2oqNkdMyMJWqLaOeDWtZvXIqGo35Lg405IDDrrlTKZiE1
	CM7Daxo4+RHEotFS4ysJmJa4+k8Yp6diEuEfiRtcfdAGgxmr6O0u4JzVIEgVs1F33uHmeT0umhU
	B4outk2L+vka0LQwpE6u9FquyeSxiil1ozbhXgn6qbgMwS81FTrGGyHL5ToN3ZH9zugZk0cYZDI
	oNQK4fhcZRxAgS2R+KtbAypr5K23utdjBGCafE9wS2c7Hkf7nAGyTcBxE3bBARNFUBConDUkbuE
	sSdY0dsoWtK+JthhQNG4F5xzHZlW7NhGJjMBXdpmZMzC5/ChcJxIk57bmgF15hxw+UHxRFZGgbn
	+DknHmujHzwTwAolJRV4I6/7Z0TT/l3RSHS1jH+66jQvrsBPkabkZ1QYagSndJDIlSgcXuzM3i3
	AuZM+J47c18nFx/cjXcUt018RuTTgPPMlNosaXOvt7PeJuj5G7hJXajbRH8DognDPlRnNgs+m3s
	mLysjkMUU6tvIUFL01f00nOO
X-Received: by 2002:a17:903:2348:b0:2e9:5178:4e83 with SMTP id d9443c01a7336-2f45737a7fcmr24284625ad.38.1796916508353;
        Thu, 10 Dec 2026 07:28:28 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:27 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v4 7/9] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
Date: Thu, 10 Dec 2026 23:27:29 +0800
Message-ID: <20261210152731.95070-8-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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
SoC and Phytium Pi V2.1 (4 GiB) single-board computer, describing the
big.LITTLE FTC664/FTC310 CPU topology, PSCI, one PMU per CPU type using
GICv3 PPI partitions, GICv3/ITS, ARMv8 architected timer, memory layout,
firmware reserved regions, and PL011 UART console with its fixed 100 MHz
clock.

The low RAM bank ends at 0xfb000000 (omitting the top 80 MiB of the
2 GiB window, 0xfb000000-0xffffffff), which is permanently reserved for
resident SCP/TF-A/OP-TEE secure firmware. The two explicit
reserved-memory nodes protect additional resident TF-A/PBF firmware
regions that the vendor U-Boot does not inject dynamically at boot time.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v2.dts  |  51 ++++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 236 ++++++++++++++++++
 4 files changed, 290 insertions(+)
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi

diff --git a/arch/arm64/boot/dts/Makefile b/arch/arm64/boot/dts/Makefile
index f2d7cd6eb5695..4605ba7f0fc80 100644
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
index 0000000000000..a24bc7f0ff3bb
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_PHYTIUM) += pe2204-phytiumpi-v2.dtb
diff --git a/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
new file mode 100644
index 0000000000000..ba4da6a0ad4b7
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Source for Phytium Pi V2.1 (CEK8903-E2KQ, PE2204, 4 GiB DDR4)
+ *
+ * Copyright (c) 2023-2024 Phytium Technology Co., Ltd.
+ */
+
+/dts-v1/;
+
+#include "pe2204.dtsi"
+
+/ {
+	model = "Phytium Pi V2.1";
+	compatible = "phytium,pe2204-phytiumpi-v2", "phytium,pe2204";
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
+		reg = <0x0 0x80000000 0x0 0x7b000000>,
+		      <0x20 0x00000000 0x0 0x80000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+
+		/* Resident TF-A / PBF secure boot parameter table */
+		firmware@80000000 {
+			reg = <0x0 0x80000000 0x0 0x10000>;
+			no-map;
+		};
+
+		/* Resident secure monitor / firmware high-memory carveout */
+		firmware@2000020000 {
+			reg = <0x20 0x00020000 0x0 0x1e0000>;
+			no-map;
+		};
+	};
+};
+
+&uart1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/phytium/pe2204.dtsi b/arch/arm64/boot/dts/phytium/pe2204.dtsi
new file mode 100644
index 0000000000000..a11a1a065a253
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204.dtsi
@@ -0,0 +1,236 @@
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
+	pmu-ftc310 {
+		compatible = "phytium,ftc310-pmu";
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_partition0>;
+	};
+
+	pmu-ftc664 {
+		compatible = "phytium,ftc664-pmu";
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_partition1>;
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
2.47.3


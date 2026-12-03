Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312213;
	b=ulSvRFiMb39XIntnVQ0vdNJKrnQUwq8luFDs84eicjq/1po2VpHddoY2+S0xSekEvZ3t
	 HkkiPqpb+HfJxgvUqSMlqF3Coro3UbSUJ7pijqqECzzVnLZr6uLF7kdG5FfMClkw5Lw5j
	 8uEaAvMC5h4H78lk+ElAAoohT3KFBW3FBoZ8MtiXcnz/VtIC1VZu13kknvKtviAHawgol
	 qmWAkYWWnvQI3r7bunWe8U8U+J6aZDBHKaNgXDhIQYIT6HYNLycUo4LKAdAERiQV3rIxM
	 bhAzyf+WCxM/wnHF+d5aIJt4uQ8UCFCEQXfp+Dz5Qwna+ZF2nCfJMvPLQmWLsYi3j5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312213;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=MBoF1x2moIv38jsT+us5DzJjdYtaVDB9M/IbrAybDgc=;
	b=DtTkd9kpHYQIjEBEOjyJbp8PIsQUnWUPrsq8qhZGo0zYVDZZ1IIxk8ElQNZsngUU2kOl
	 RfBnZsd1YMIk3Dn4ZozTKrS0PLx/wI7qNUiV0akM2b7ekaUJvsRRXiANHcZlTpQKKQv2E
	 7rzT2MVK51iH5bHzpPUnOgvx0n6KsOF/yBasxPnAUU2drmoSxw+bgybZdvqwWAqrWSS5i
	 3d8mkzpH2gQSo2EW7IZpXAvx0Wc1FJnGysBvbDxGxRgT5i+rU1sH+86Arj7ra3qCiYa3Z
	 YwD4QO/ezXF+pm8Ncy/IV6xZWS5klAF5dfUfI4crgXwWc8oxrsIE5ANa4DCYc4iI1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=em0k4vlh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="pP59tx/h";
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9306F606A330
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 15:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9306F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=em0k4vlh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=pP59tx/h
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.phl.internal (Postfix) with ESMTP id B7C50138036B
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 10:36:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 03 Dec 2026 10:36:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796312211; x=
	1796315811; bh=MBoF1x2moIv38jsT+us5DzJjdYtaVDB9M/IbrAybDgc=; b=e
	m0k4vlhXaIONT/aBoI8Rcy60lYIosiislqjB0ikH9n/ap1liaOoCMJPEK/JY8HsE
	fPipIhqibUZFKTDi5RjaNub1dXFGbmW9syug3jXltVrB6APLk4ILnEWOzbAmPySD
	boWj1pZGfTAcfSd/xis6Ffx81OpQDtBaafjJxYz3n6ZARmg3xYGEHzzvoamw9bbh
	qtZ45HGY4zGP9KaGLpp7LaPAHkwgYY6zPZLDbBKvDXVuKWI4H8NP+rNir2E2gApZ
	DXuMxpyhQjKrjJRdYgv8FtQJEvb3yWSio3+HwkVs1KSNvTmCVlw+Bd/n95COlVKP
	9xj0UkdBIWpa0rH9DcrWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796312211; x=1796315811; bh=M
	BoF1x2moIv38jsT+us5DzJjdYtaVDB9M/IbrAybDgc=; b=pP59tx/hjVBaqLoaR
	kbb7RdLSv+mFb86QSLWc9qc5DaXSA/PA+UuT4yuC3MOQ9B2TyUMZFSBJfiHfY2K0
	9YDHNFeAQNuVz52cII1LdRNHCO0BzAUS3ZBl8VpMs/UopJleGTgG9FIMB9Cuarsz
	9Ndkjrw02nRIMU7017VSWB5JxXgjavmTPIWc3u/svcNy1lBllwZcA9L+D5a5a7Ww
	3dYPxgug9ee/V/ykfidwzWh3pairkcnH347UKcWyr9o5hSOm/KRzzsqZuQpLx0RU
	qLMhudHz8B3j5tJXKHaTtbhJYBR4TDn9PgG9KfjPoq2eTiqmJkB1/vOLvqxDjyu3
	/u5ew==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796312211; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PHNvY0BsaXN0cy5saW51eC5kZXY+;
	s=fm3:rsa-sha256:I/uMvB8W7iILW5ACzwWWFWzrQlIav0tZpio72W/7Hiar+wI
	eTCl8aOt+sQpYqovGimINOpRxN2eDc1Rtd5nfua9Fr8rPqWlI9FlbDXdqcTX7vfL
	0J14WIqBhy3ShdRrZ87PSKVdbUPhL66wCHakgogXLzCvqw6G8/JyAtfkdigAkzDC
	7Ffsl0QrgZcBs3npO6WLpY6u6u7Un8Ys12YfXACi3TyQgvS1lc/YbMn9DNzS9Sdi
	eegumdTlaWTbOmBhoQBJywYRoFzxbet/vwCXYVw6XyuaD9CkhdZjDAAehbJ+Rodc
	/C30QfPg67P7mPgB26XR43z/sXS68pxh/HdfURw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JKqO/BorAf2SYu54X/63Q1mG2Mopl2ZiRqI44ZoQpHI=:bLSf1S3ZIXGiWcfcdfFitRqzrXsAUYRKJyqAMuWm/ek=;
X-ME-Sender: <xms:k4wRaxtHuk2S2SmzNEnYTXuFKR2cmse9Ctoi9d0EAsU7QduI8IZSfA>
    <xme:k4wRa6DHNAnSVRFs1ySpmhtPODCrumUdvpcb1vPDx01GWgX3rOXw4VOEFVR-OoCPn
    v5sVEJOYmKibTAyaj-9Pb1MdE9TWjxuNQnIAvoQDslBIWWKnAB0EQ>
X-ME-Received: <xmr:k4wRa5FSzgDuPejtP8PpeRHD1LLECLbjM6WPFzXKweeNJRGJsjNnLUMx_po>
X-ME-Proxy-Cause: dmFkZTGRcEK4TgfhgJHAsbVy7Z/CQJJytXsil0IKgnvSstT6zR0l+THGB8ooiWfwXF2LuJ
    toQ//OTlslHb90D44zcaLqQaFFJj6MB7YG+fBzy9ZCBpnyznBDvtELQy85PjQRyqb2Nqky
    kAOxlXhis1etiZnVcAEifIi030FpR1XSPt+ZujusDEeYlLXhYk6REAIhSKEH2dpT8zQ6lH
    NbHiHVMiT+sMtucSEoWyjyHLq2fCw/4/nYqq+j0YcuZBT/rU/+vEusO7CifW0CRe19TzNP
    SO6JMHKqmbWb1Gk2ZFoa8reEvJtEHymSpz8BCExWCOQvdB07mkFjsGmTDuxQLZm65zzUG3
    etxxUuS6MIc3z/NrnvNDoBRFCz+K8d2TwJtSm27+7Sly/I7Ltu3BTIFEWExUoiigeSIZ2x
    C4x2Ddvsq71kxhW7XSmxhEb2CE8LJwWhlLIiIOP9TlcBUlawbQbsvKmpoEOjfRjaiEpPiP
    9iXwW/WMbP1/PSCCB/+OJnw+GhzllW11iWBwhIzc/sds9LEJoMhKS6kFFg6utXezyWLIxb
    4LqYOH9jkqV2bB8lYc2bNKb29XQQbwku3306TLXhqCLpOFE3qQe9L9TTqfp6SbmWkdbV/j
    8Dg6J6ZWHb74rfHBLlcV+QNGnPYNBGDzJa2Nlfk1VpIPQB4Gpq3w/SDhX2Uw
X-ME-Proxy: <xmx:k4wRa6vtk9K3CnC0RCHqgkHGjErq1J4VDK30v9E25Tzrinp1Hlqchg>
    <xmx:k4wRa_lk4zbeNXkEeDW212GZVaXTZz0teu9v_rsNaiKTQVfielfz3g>
    <xmx:k4wRa9PISjanJX2AETuhfgdAyWvQP72-fYoEqgN7EQHnQ_V9taSQdA>
    <xmx:k4wRa7yzjxfP0Tru-DP5JmWq_ZS3PkevwXdDAfwB5C5Bgw2n3MJngw>
    <xmx:k4wRa1CRtnkUYRV_99XKF7zTIQgm4nRP3Yg2k3qwxkajc36M_QECcgo8>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 10:36:46 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Evan Zane <evan.zean@fastmail.com>
Subject: [RFC PATCH v3 3/4] arm: dts: novatek: Add NT98560, NT98562 and NT98566 SoCs
Date: Thu,  3 Dec 2026 23:34:39 +0800
Message-ID: <8b9fdf355b46f68acc49312fdd84132ed5103cc9.1796311961.git.evan.zean@fastmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796311961.git.evan.zean@fastmail.com>
References: <cover.1796311961.git.evan.zean@fastmail.com>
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

Describe the shared Cortex-A9 CPU, interrupt controller, timers and
UART0. The NT98560 uses board-specific external DRAM. The NT98562
integrates 64 MiB of DDR2L. The pin-compatible NT98566 reuses its
description with 128 MiB of DDR3.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 MAINTAINERS                            |  1 +
 arch/arm/boot/dts/Makefile             |  1 +
 arch/arm/boot/dts/novatek/Makefile     |  1 +
 arch/arm/boot/dts/novatek/nt98560.dtsi |  7 +++
 arch/arm/boot/dts/novatek/nt98562.dtsi | 12 +++++
 arch/arm/boot/dts/novatek/nt98566.dtsi | 11 ++++
 arch/arm/boot/dts/novatek/nt9856x.dtsi | 75 ++++++++++++++++++++++++++
 7 files changed, 108 insertions(+)
 create mode 100644 arch/arm/boot/dts/novatek/Makefile
 create mode 100644 arch/arm/boot/dts/novatek/nt98560.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt98562.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt98566.dtsi
 create mode 100644 arch/arm/boot/dts/novatek/nt9856x.dtsi

diff --git a/MAINTAINERS b/MAINTAINERS
index 42951d66a72c..5351cdc60447 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3374,6 +3374,7 @@ M:	Evan Zane <evan.zean@fastmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Maintained
 F:	Documentation/devicetree/bindings/arm/novatek.yaml
+F:	arch/arm/boot/dts/novatek/
 F:	arch/arm/mach-novatek/Kconfig
 
 ARM/NUVOTON MA35 ARCHITECTURE
diff --git a/arch/arm/boot/dts/Makefile b/arch/arm/boot/dts/Makefile
index 28fba538d552..5165111e82f9 100644
--- a/arch/arm/boot/dts/Makefile
+++ b/arch/arm/boot/dts/Makefile
@@ -20,6 +20,7 @@ subdir-y += marvell
 subdir-y += mediatek
 subdir-y += microchip
 subdir-y += moxa
+subdir-y += novatek
 subdir-y += nspire
 subdir-y += nuvoton
 subdir-y += nvidia
diff --git a/arch/arm/boot/dts/novatek/Makefile b/arch/arm/boot/dts/novatek/Makefile
new file mode 100644
index 000000000000..a4e40e534e6a
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/Makefile
@@ -0,0 +1 @@
+# SPDX-License-Identifier: GPL-2.0-only
diff --git a/arch/arm/boot/dts/novatek/nt98560.dtsi b/arch/arm/boot/dts/novatek/nt98560.dtsi
new file mode 100644
index 000000000000..ee59c9a964f7
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/nt98560.dtsi
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include "nt9856x.dtsi"
+
+/ {
+	compatible = "novatek,nt98560";
+};
diff --git a/arch/arm/boot/dts/novatek/nt98562.dtsi b/arch/arm/boot/dts/novatek/nt98562.dtsi
new file mode 100644
index 000000000000..7f65ecb975a6
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/nt98562.dtsi
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include "nt9856x.dtsi"
+
+/ {
+	compatible = "novatek,nt98562";
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x04000000>;
+	};
+};
diff --git a/arch/arm/boot/dts/novatek/nt98566.dtsi b/arch/arm/boot/dts/novatek/nt98566.dtsi
new file mode 100644
index 000000000000..58bafdb37ec0
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/nt98566.dtsi
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include "nt98562.dtsi"
+
+/ {
+	compatible = "novatek,nt98566";
+
+	memory@0 {
+		reg = <0x0 0x08000000>;
+	};
+};
diff --git a/arch/arm/boot/dts/novatek/nt9856x.dtsi b/arch/arm/boot/dts/novatek/nt9856x.dtsi
new file mode 100644
index 000000000000..c2f1876ab595
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/nt9856x.dtsi
@@ -0,0 +1,75 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+	interrupt-parent = <&gic>;
+
+	periph_clk: clock-periph {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <120000000>;
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a9";
+			reg = <0>;
+			next-level-cache = <&l2>;
+		};
+	};
+
+	pmu {
+		compatible = "arm,cortex-a9-pmu";
+		interrupts = <GIC_SPI 112 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-affinity = <&cpu0>;
+	};
+
+	soc {
+		compatible = "simple-bus";
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		uart0: serial@f0290000 {
+			compatible = "ns16550a";
+			reg = <0xf0290000 0x1000>;
+			clock-frequency = <24000000>;
+			interrupts = <GIC_SPI 43 IRQ_TYPE_LEVEL_HIGH>;
+			reg-io-width = <4>;
+			reg-shift = <2>;
+
+			status = "disabled";
+		};
+
+		timer@ffd00200 {
+			compatible = "arm,cortex-a9-global-timer";
+			reg = <0xffd00200 0x20>;
+			clocks = <&periph_clk>;
+			interrupts = <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_EDGE_RISING)>;
+		};
+
+		gic: interrupt-controller@ffd01000 {
+			compatible = "arm,cortex-a9-gic";
+			reg = <0xffd01000 0x1000>,
+			      <0xffd00100 0x100>;
+			#address-cells = <0>;
+			#interrupt-cells = <3>;
+			interrupt-controller;
+		};
+
+		l2: cache-controller@ffe00000 {
+			compatible = "arm,pl310-cache";
+			reg = <0xffe00000 0x1000>;
+			cache-level = <2>;
+			cache-unified;
+		};
+	};
+};

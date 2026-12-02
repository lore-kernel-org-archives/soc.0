Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228179;
	b=ByB1t4W/JbwmhmQKaUibxekPycB5WR55h51AeIooajqMF0pDgvF9V3hjRLSem/0sHHoc
	 kxwhbzmA43PiE9krQsV17KCA13BPnWRsra8SGi8+LozEA+uiTlwMw3ESz8HR7AI7iesQ2
	 W/sbrVUrfFwPgeF57xBuxNFXbrjgn5lhLHlFfHpfRd52K149zizwwy1qUQg3uwmcjr6Sr
	 FX5Il64Cw5TeEf1OoIoOgGcWs9qTEl/0WjT+uWpkfRH6UORukHr2kjTSl6u1rDLVQ8yVs
	 X4kg6gb8XbxBM54z0bBUd9+UiCFqwJV1J+a3n9AtpBsga8Qt5Eg1Hcl8zODmENDO9EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228179;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=omNc4871nzKoWv/Oj81HzjARHJTI2U8uq3bBkFXB6P0=;
	b=PXageRIAJJQyiKxeVGoseYY58OYD6p6I6A6SQC3HW1dzHLhY31aWAopMEl7AQDqNyQWV
	 GY0co8rywUiHHkOOF+wuiqpQFYxvX5iIQt0B+9aakvEZ9E2uLN3Rx37MMPQ6j1ykYeiyM
	 n748yuNJTxJqvExCfO2jv5itAfcWz41P88MOXKV2CgrTV2FRMhy/A7p24dh+BqAlCknti
	 6pCZNbxcivu0LEVpAzQbdNP8c25lNIG2XU3+5e17FIQ6/4jsV+NDYqgiAlvJ4vzx5yptk
	 Z2GhuP3rPX+gthUK+6KQgI4ftrB+2xAoK3DrBJ6ipMa7/JdqC3yqzxKxNtNryYcpXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=ONRZMf5A;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=u3nDSPvW;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FD6606A31A
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 16:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=ONRZMf5A;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=u3nDSPvW
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.phl.internal (Postfix) with ESMTP id B529E13801F4
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 11:16:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 11:16:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796228177; x=
	1796231777; bh=omNc4871nzKoWv/Oj81HzjARHJTI2U8uq3bBkFXB6P0=; b=O
	NRZMf5ALYsnBUM5NQJxl7I2p3x5O71M3rqPo7sREvZYeIYM2rc06fWrVVZdpDc6r
	wQ8rjuj84PTABfu9o11AB0FT3LejhPTA8A5Y6fzhr4dry21hcIXVyz3t6El2H+ju
	m9irpllXHe3q7qgIyvS4O4AxHtNHcCpGh7psC/zr5KZeJl2QnHFtbqDNomu7W29j
	cuNn62tYAMJeWXC6oPlryzKihnee6+CBNpwh1fFkbjkQHnuJWZSC6IxT3OOB7G4C
	dBwCJt5jfReXGBeWajGEG8XyEfP5AeY8GeGz2WRWZ75qHJKu1q5U+hK/iIhi4DfZ
	7QB9Ze5nXY+afp/8PblQw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796228177; x=1796231777; bh=o
	mNc4871nzKoWv/Oj81HzjARHJTI2U8uq3bBkFXB6P0=; b=u3nDSPvWuAhAWphK7
	X3fvFAjCH1WqwRUh7om7XQGV84wTUt/Kz8KvENhzd3XW+76i8QLqIZlQ/5oXZbK9
	mymWIABQ9dP2Cr1uKnUA7ROgQ4j8LBT6yuBO4QHJ2PIiKZzLjHv9WRPfnLhw5gA+
	PDEC8qk6QFDaiVCLsKaJFjHeWShsnfS/SwqbCqWiCjQQTVcmaaIvLOAc0Oqus83I
	j+9352uMk6WDxwJp+VA8hbpAFkk2ixEAzT3tlWIjjaQpOfnAsVVKE9GU+SdGtaWF
	ItmGJ9lvPAhtgZqPMwkR0ITf98Blw+9E3jnbP03GQgN9Cdb85XleTRnXuvJL/u7I
	G+SFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796228177; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PHNvY0BsaXN0cy5saW51eC5kZXY+;
	s=fm3:rsa-sha256:hr2IGuyn5wAY2q2GC2uhoowHo/Y4L6Bq1sBkkxp4AmKVT3j
	AINBZpdFiO35LE5FTal7JgvUmSumRfBc9Hx4UymFIAmD1WffbXJdmKmll4/oeFqb
	Cl+HTdOH304NvyFXyTuF6hU8YwN+oIJtkcPIngKDyUQAYqQTkLXqty61buDOdxBK
	Wo8n8ZZ7a07Ahb4Raa3UvqiRzumZZAFWHASnvASK3KsQcKzIQyLHlCVeo5Nq0Bc2
	nqfEbH24rSqRQaTFQRPL11S1QgLtdekT3Mz3JrIRYhvxWZJ7rBnSiwWX42Yqbvad
	PBEjbRN01eqxH7SM76a1Nk1pSJv5cJ9M9Ls5u1g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GhwP5mBkKTTAcasAaVh54lEKcBOAe4/2/aOiDwC7jaw=:cl0Bi8DkPJaNo2p/uSaOSyV+ILwn3mNiRZM6ZMDrjr4=;
X-ME-Sender: <xms:UUQQa0hpdoxY2sGwU7vj2M4eb0CqZDGdqPfKoKI-NjclCy37f3phKA>
    <xme:UUQQazgjzxQy8rqwA1RKh4dVbGk6byRdn9BI1dB8bYN-G7_QSgOhq0TN-mGKyB-df
    F3zDiZYg9JwILOuYi0HKFG1Dyrp4T6BJFnGY2aGdqUYJJb3CEsFCv0w>
X-ME-Received: <xmr:UUQQa6FZYJZ8_ypcvCrWxRSNxnrwFzXVi2G67rUt21UEuEaanMq9XqP6MTwPKlg>
X-ME-Proxy-Cause: dmFkZTEVxPBAuu0VDpNzGeQzuuk6HMgT0LHHgJwvClsQVM6Mil3aRWdyDB/SDoqaKrDwMr
    vX01FUqG82+5sNfBG00fjJFKSHon68k6g6/geM6q408wWZB50Ww6RfVKFY+e4Fffab/p6N
    MG39C6jSa96grcFkvGdlfpE+pW9OnleTCMYtl+WHj+i1i8Dfi1TryYYCQPLJ6Baak80xc8
    c37CRTtJG1Y/6kZXJ2gDgccEjveOpozrbWdMGxHoRXsM7YBbOqT0Alrph9Jx0qpOacf/Dc
    r7XML+VcI7ey1a+TFM5RNO0f9S4a4OJSz5xlaU5C+KWKBfR/P39gJFHtQ9EBB4A5VkjwBH
    GfZsMKtsoPTuvZQmm7wL2Vhj3exU8XWDK4S/MhTjFq268U+XgJWkgpAF987TQB8nyw2RU2
    2vAdNy8jJKclRQoaKGUNFm11G6wBSem4Dkn/MpG8TctgdCVZiAG7uG2OrXYMk8f0AHExa9
    IsMdh96AhbtFUn6bjt41EvKByVzgia2eWM4R2Q+xC+uPLTJB6Ukd8KdrjmEllwT6cSTVA5
    iS7yOq/8XB4SQipu3ynmK0foXqqIkGqOdUK5RwmehrLv8Jmw9ugijMaNQjG39DlA0l77SD
    wcwQO7hYEu6rS+s4inLTRRlbySMHPyNS2gWRDDPxbeTXpJAOV6jU0zxTJg/Q
X-ME-Proxy: <xmx:UUQQa4Abo-NwSTAaQ4-QU0utIIuJoHLORW8R5xNOtSsCyfQ9P8iRpw>
    <xmx:UUQQa4CYFUuyP-xnAzyYzEsjNIJS1jNK5Xw3Q9xSHlwDefv-_3ruzw>
    <xmx:UUQQa-Ph-pKhmhxM3mE0F8q11gJ-fJN4gj7iCxzulkGwC5mIwV0rdA>
    <xmx:UUQQa0Ntf9obS57D-ZekiXuKd6auO7kTRY3ep_dKeHvjzySIovz3Ww>
    <xmx:UUQQa1Vm2Jm9AB2eTnzHjfw-Lvz602k5MeL_H3s01XyLZzGAnSAsFhEC>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:16:11 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: arnd@arndb.de,
	linux@armlinux.org.uk,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	alexandre.belloni@bootlin.com,
	linusw@kernel.org,
	fustini@kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/3] arm: dts: novatek: Add NA51089 SoC
Date: Wed,  2 Dec 2026 16:15:59 +0000
Message-ID: <92aba2aa1f27e27fbc32afbb1c3a8f6b9041cede.1796227386.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796227386.git.evan.zean@fastmail.com>
References: <cover.1796227386.git.evan.zean@fastmail.com>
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

Add the Cortex-A9 CPU, PMU, GIC, global timer, L2 cache and UART0 nodes
for NA51089.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 MAINTAINERS                            |  7 +++
 arch/arm/boot/dts/Makefile             |  1 +
 arch/arm/boot/dts/novatek/Makefile     |  0
 arch/arm/boot/dts/novatek/na51089.dtsi | 76 ++++++++++++++++++++++++++
 4 files changed, 84 insertions(+)
 create mode 100644 arch/arm/boot/dts/novatek/Makefile
 create mode 100644 arch/arm/boot/dts/novatek/na51089.dtsi

diff --git a/MAINTAINERS b/MAINTAINERS
index 42951d66a72c0..34ed78c13bed1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3369,11 +3369,18 @@ F:	drivers/rtc/rtc-ab8500.c
 F:	drivers/rtc/rtc-pl031.c
 F:	drivers/soc/ux500/
 
+ARM/NOVATEK NA510XX SOC SUPPORT
+M:	Evan Zane <evan.zean@fastmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	arch/arm/boot/dts/novatek/na51089.dtsi
+
 ARM/NOVATEK SOC SUPPORT
 M:	Evan Zane <evan.zean@fastmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Maintained
 F:	Documentation/devicetree/bindings/arm/novatek.yaml
+F:	arch/arm/boot/dts/novatek/Makefile
 F:	arch/arm/mach-novatek/Kconfig
 
 ARM/NUVOTON MA35 ARCHITECTURE
diff --git a/arch/arm/boot/dts/Makefile b/arch/arm/boot/dts/Makefile
index 28fba538d5520..5165111e82f98 100644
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
index 0000000000000..e69de29bb2d1d
diff --git a/arch/arm/boot/dts/novatek/na51089.dtsi b/arch/arm/boot/dts/novatek/na51089.dtsi
new file mode 100644
index 0000000000000..90071e53aee4d
--- /dev/null
+++ b/arch/arm/boot/dts/novatek/na51089.dtsi
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/ {
+	compatible = "novatek,na51089";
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
+			compatible = "arm,cortex-a9";
+			reg = <0>;
+			device_type = "cpu";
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
+			status = "disabled";
+		};
+
+		timer@ffd00200 {
+			compatible = "arm,cortex-a9-global-timer";
+			reg = <0xffd00200 0x20>;
+			clocks = <&periph_clk>;
+			interrupts = <GIC_PPI 11
+				      (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_EDGE_RISING)>;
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

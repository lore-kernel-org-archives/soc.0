Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695669;
	b=vpHSiX8sLD/Q150r09Fxqo0mdNTuP9WQrQ/DFw5pOhzfKCSWYHqBwIDYR3vevKa+qa0W
	 kTUVUsz0KcaSfntXZLlai9khLs6q/ApmL/t8PX5IykD/Lczs24sBryiefnsJRKFf009JF
	 8Qh+ABLecQatcVdkNwnDCk3AITFCOvWPrJRy1Xwp0C1Sjdq/xGG0BRWXsnzemydDPI3Gl
	 JNY1mDJ18bQhwlyu7yxrOcuL7lY6stG2JRuYbU7JQBbX38iumB/l3NCITQ7PiDCfmfmI7
	 4E0JVucYK23curEvcHq3CGOzTUlajF2f0uGF0YskQHdZ57ot7oPiCp4U2U3EImEJrhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZR5hk61lgGa7qVdIqrcnB2HTF9nvw/CdceIqqvkGfk0=;
	b=a40ingkEqO8E/RdXkE3VbIyWSPeG7WDX5ervPZDTQIWXyFQ0Z8/SZyPudNWucu1981+r
	 hSrMfsWjbzxdlEdTrroOumRadur8cE/Po3mwqyMRD6Vsyth07Pu9AGUjVUVpttS1q0u58
	 cAxqDefvpwuAZw3cM7ff/oVZepbvauQk/08ELvsIYxFmIkIbI+aV5WFmWB35mSoO3CBpm
	 aW+aGhkem025zxeZFLjOSk2GBOSE4d1QkK2SpumAWlbmRBFLWQsw0MeYHQfHVgHHQyA0w
	 g2Z9A3cJM8OpJYtgi5udb6bRZMApeuQloGOcV/txHj3+Pkjo0GTsmbQo5GT4EaoWUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxRc1PN8;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45421606A333
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 15:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45421606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxRc1PN8
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so106806a91.0
        for <soc@lists.linux.dev>; Sat, 19 Dec 2026 07:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695667; x=1798300467; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZR5hk61lgGa7qVdIqrcnB2HTF9nvw/CdceIqqvkGfk0=;
        b=NxRc1PN8Oz+Ln2AhfmYpWhRquxO8YygkhfzoOKrGobVxtAEaoF8F2pKsvwEPynEt8Z
         NG99/H4ZB6fh4b48r2tZ+yo20gURfzzZ02a8OJ1rHHPjdpSnpH0Hyt9w+7fGkBsFRAEE
         bdYjcj6MZ3gPv8yN8U2c96twsYmZ5pDUo2E2RmrUsSIWKyE6tKE4b/Yuu1KPh27N8RT0
         pvOTs0whmKNjw8tADzu1hcI+I/2wtEsRxZQe1WznLPmSE/TLxa5tSwWx3e0bBw+v6H8W
         YejFJIRvWeaWA/bOVrD+CaGe5iTJVlfwgD/mne/MnQgZogKAedxIlXavov3yb4i/JzZy
         JE+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695667; x=1798300467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZR5hk61lgGa7qVdIqrcnB2HTF9nvw/CdceIqqvkGfk0=;
        b=FNZCReGmdPWcr8klKn/hIW+6OPggVUfLyf3MLop7w4xvQy+vBDk+YvU5LjvGsrwuyA
         PLieu1mJ0kTPQHM9t23T5fNNiNOO3eEmPgdQTWtuU+UrgyahnzBMoI1HVblz9PixgSoF
         gKLY+OJvh4aLCYgf1fFtkRC3vAI8Kjj+uU/tnV3/9CTStaSVNOvP22pAz73xNE0d4xMw
         RZgfrIaqCnpkzeECKbDf9XFXCu79YxcHKjlr9/gnl74q+weLgKK+1PUxFAL0HZ8H5sUW
         gdu8OrrEjB4UhO/rUn06AHfqzXClo5zfIwPiG9QC8QCgQiA8obuW84ydFA+LsFGLn+fe
         wrqA==
X-Forwarded-Encrypted: i=1; AL+hErFkXyh9SbMx9Wd2P+uZMVFN30vOqUtvIcutLF3HmwoeOyjZjCyd1JTTHRhxkqL0d31O7LA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEOn4u9BfNPYSxknLHbjcRIh5OWnZ0Fb76pgg6Ev8QiH/eL5ged
	fysBhSsr/Frm2LwLFkRGyyY7rRwSipTe1s1EeaWttRU7ZzrTvvGX0AvQ
X-Gm-Gg: AZFdTZc/v9kYCtdKLaQ+d6QZ8vLwpwYDj+Fe5fFacZaHGrOtvamrAkqIiZIdKAui/Gs
	CHFixVvGm7Pvkxm7xD/aP9uLVAYkxRctQMmvNQvw81yhIlDSzbrpQjNUqrIXCFDVDTsHLWTmEwQ
	23JgFyvLW4oXeHJjQVTI/iCu5w+MaPtFqWLNJp0VypGU4x+tuJi9ZdnOPWCWw5ye5KPQaI9uvx4
	WO8TAVifBEVrrGn98IAFhJhES4QJqMQ4CID844bQV5T0xrwekBgUMD7Pf1tea9AOj2oNafDRe2K
	TqjhSaNDNO/HliXgnka7hZwTmpOeQcIUFS8R7dSPiMXsTFKjvipVITUpM0wMi7QBh7VoaFmCmtv
	FydukVcCWSrCGvb+60up7gH+avNivmYA2bogLYcHNV5WRlkGTXgCn/Z3N8tDSNsKbsK1J/esV1X
	aHhES0GtFa7va+3RQFdUDkqx8nQKkByI0CJG8sOFGJZ3TMdwwctPu4YOAVHTLGZUZQNfEFBO6O+
	LOprrIPBTCgwvJ02UGuKZ6VBjbUaIIrhN8KPuY89+FqqpIKa44DloZ3BsKgDT9P1tDYbZ3Mqd/Z
	ppunwg7ngl3wdPDBCvL85z9AB7AVwwI9gJ4pKmh15+42sh6gMr80YkmENSM=
X-Received: by 2002:a17:90b:2243:b0:3b9:bdb4:8164 with SMTP id 98e67ed59e1d1-3b9bdb48325mr1151157a91.64.1797695667514;
        Sat, 19 Dec 2026 07:54:27 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:26 -0800 (PST)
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
Subject: [PATCH v5 0/7] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V3 support
Date: Sat, 19 Dec 2026 23:53:58 +0800
Message-ID: <20261219155405.37268-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series introduces initial minimal bootable support for the Phytium
PE2204 (E2000Q) ARMv8 SoC and the Phytium Pi V3 single-board computer:

  1. Add the 'phytium' vendor prefix binding (Acked-by Krzysztof Kozlowski).
  2. Document the Phytium FTC310 and FTC664 CPU compatibles (Acked-by Krzysztof).
  3. Document the Phytium PE2204 SoC and Phytium Pi V3 board bindings.
  4. Add the ARCH_PHYTIUM arm64 platform Kconfig option (Reviewed-by Krzysztof).
  5. Add minimal bootable PE2204 SoC dtsi and Phytium Pi V3 board dts
     (CPUs, PSCI, GICv3/ITS, architected timer, bootloader-populated
     memory node, dma-coherent soc bus, and PL011 UART console).
  6. Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig (Reviewed-by Krzysztof).
  7. Add the ARM/PHYTIUM ARCHITECTURE MAINTAINERS entry (Reviewed-by Krzysztof).

Boot-tested on Phytium Pi V3 (4 GiB, open-source TF-A + U-Boot) on v7.4-rc7.

Changes in v5:
  - Link to v4: https://lore.kernel.org/r/20261210152731.95070-1-idleassetsd@gmail.com
  - Rebase onto v7.4-rc7.
  - Split out the FTC310/FTC664 PMU binding, arm_pmuv3 driver, and DTS
    PMU nodes into a separate series for the arm-perf tree.
  - Switch the target board from Phytium Pi V2.1 to Phytium Pi V3 in
    patches 3 and 5. V3 is the more widely available hardware revision
    and drops the V2 legacy non-standard USB 2.0 host setup, making it a
    cleaner initial target for mainline bringup.
  - Drop Krzysztof's Reviewed-by on patch 3 due to the board compatible
    change (v2 -> v3).
  - Patch 5 (pe2204-phytiumpi-v3.dts):
    - While developing an open-source TF-A and U-Boot boot stack for the
      Phytium Pi, I found that the stock vendor bootloader leaves the DT
      /memory node untouched and requires hardcoded memory sizes and
      firmware carveouts in the DTB, whereas a standard U-Boot boot flow
      populates /memory dynamically via FDT fixup. Leave /memory size at
      zero (reg = <0x0 0x80000000 0x0 0x0>) for bootloader population and
      drop the two vendor-specific reserved-memory nodes.

Changes in v4:
  - Link to v3: https://lore.kernel.org/lkml/20261204005905.29740-1-idleassetsd@gmail.com/
  - Rebase onto v7.4-rc6.
  - Pick up Acked-by from Krzysztof Kozlowski on patches 2 and 3, and
    Reviewed-by on patches 4, 5, 8, and 9.
  - Patch 7 (pe2204.dtsi):
    - Drop the three GICC/GICH/GICV reg entries (0x30840000-0x3086ffff)
      inherited from the vendor tree; the E2000 programming manual and
      hardware tests confirm this range is reserved (causing KVM to
      register vgic-v2 against it).
    - Add dma-coherent to the soc node (PE2204 has a cache-coherent SoC
      interconnect).
    - Drop Krzysztof's Reviewed-by due to these DTS changes.

Changes in v3:
  - Link to v2: https://lore.kernel.org/lkml/20261202083046.13304-1-idleassetsd@gmail.com/
  - Pick up Acked-by from Krzysztof Kozlowski on patch 1.
  - Split pmu.yaml out of the cpus.yaml patch into a separate patch.
  - Expand the series to a full minimal bootable SoC submission per
    Krzysztof's review (platform bindings, ARCH_PHYTIUM, minimal
    PE2204/Phytium Pi V2.1 DTS with GICv3 PPI partitions, arm64
    defconfig, and MAINTAINERS).

Harry Bit (7):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  dt-bindings: arm: add Phytium PE2204 platforms
  arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
  arm64: dts: phytium: add PE2204 SoC and Phytium Pi V3 board dts
  arm64: defconfig: enable ARCH_PHYTIUM
  MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry

 .../devicetree/bindings/arm/cpus.yaml         |   2 +
 .../devicetree/bindings/arm/phytium.yaml      |  24 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   8 +
 arch/arm64/Kconfig.platforms                  |   8 +
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v3.dts  |  33 +++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 226 ++++++++++++++++++
 arch/arm64/configs/defconfig                  |   1 +
 10 files changed, 307 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.47.3

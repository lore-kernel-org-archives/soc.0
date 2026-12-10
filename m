Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916462;
	b=qAgqT6ovtvQsFj1YBC24vsgdKoIzZ2XTNn00vO7vRLGfqtoWVkP+yGaKn5j2nmu9YLD6
	 xBDgiZnyUzx8b96ZwjchYIanJ9wMtoExw0iC00+4zVoD38z2grmGEDBw+DzIvd0pfquAw
	 igKE0vi5K9KmAy7KRhMOjwSS0DShS5Y1tmoQDRNVmIB1CxmC9KLZWFmye/vtE73qItpCI
	 tFIlgcnuJN/SvJKH74zyCTFB2fccAAtSyymXVOwUp+TKeJggJXm7Cj/mJPvondenIHbvd
	 +Kfk/q9iWoZxymmEQMaQkcultgTHBkOrkPOfkQSPjM1ZWsSwws2boKRyL3toZHrlFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
	b=xfR3UsPSaU+EFngfw1KUmFLlyaZ9UHM9CKWgXGQB55JD6NKT1TXS5w6X/gvVAueLS/Pe
	 3nr4bNycRP3BZjUqZGc9VYFch2Ipmk/++s5QRBJWPBLbzfu1FXrzphlL1vGGqSzbvhxU5
	 pcDFT2KW9+9FVfpvAW6LufXxdo+WG0LSwhr9NmOOx8+q372uIMRLRDW1GWz33IO6DO9Fh
	 aDbzU/LCVUomQtBfHVyfbnuq5SkbzdFZbAryhEK0SeEhuwAINMv40BmbaWYBjRnVzbbuX
	 evD5m7eGymnCbRlpqqEw184iULDlhLUBhs1xxuWFh1fyV8R+hE4DOIT0cTOuKMCGxtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWizrSX6;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28E7606A329
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D28E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWizrSX6
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f1d18fbb98so17353765ad.3
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916461; x=1797521261; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
        b=fWizrSX6aWsT//ahoJ62tHV7YII30gXxyL5ljxWizbooczBCZvWZlPF28rS7CqGcp2
         VcHfRbj9yDE2rwTjMlVhWrGbGARcIrtAlu8aW3rzRy3pHP5P9MzUqq45v1qsjcDZH0y2
         jAsTV+hjw40zcGNPLhbTI+3e+JripAkoBYOz8+ripiF1nwIIN1IG+21y/+RgVZitmaK+
         9lTrVM7krdo6XJNKjMgT7/halrCRUnHaJscIo+l7IFcK795mmlkTU+bIXvds53EZlceC
         cvx9yv8iOMbC/oY5YLkUAKI8itg9XdOGgAonQiFdOwNKwx6sG7xWRIo6Ie2LbCmIvhAA
         DhFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916461; x=1797521261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
        b=X4emfi5WUlTUJbyWMIfCYYuh+rqhi6evHDINXfMe2XCINEocghcaca8mQN66ojSq3v
         BxuALJYNXcexfa+BPTQEZ6osGsqKA04HMt633fpt+OECyLigsUvOXGoV1VS1Q+p73h+Z
         gn0pEs62zk5sHUeCBNxZNQ7MLct73mUNC9TtKdqHYsrYmfhhvGUpDlt138Q6BkMAK3k9
         4wcAkQmEqvNAWCI/Neg8l/80UQnt4lwEzOb0o5Bu6MpTpufzQ27JkdWS6UzDVWXeCWK2
         3YooQ+SvehLJyZuIsAK42a4aQ5W0culbRROVkDzZ2T0lR7Vz+/klNJcQz5UkzGJVSVpa
         emvw==
X-Forwarded-Encrypted: i=1; AL+hErH+EOdqyxtnd+hjfZYdzjjr+ylBFUh/C8xNHoh6wxyaOn1NHZr9v9ZDwzQiZ5JVvqG+dzY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHmnalrtc8XANf/J7krz1zbfnIFkdiSB5AmnT+z0OPrm6Bpq+i7
	IoBWrBls0ThyWjilF9+HRkOj1rKJT46k4JGQhWkqh4gsabFu2esKxbaG
X-Gm-Gg: AZFdTZfbrwPJSAUrfhjr6q1CpCvmtnx9lh80waMHysUuHKdZMesqySjgoI6zVD2Dlrb
	zDvN6P9JU5Y+9pfP2sOrePP4hsSUwsV23u+AJ435Ff/GTMU9Q6VclUHPU1pvlJFxaPoznuKZEoi
	4OmhTrMpVC2EN566QA7MXZu93qCEvY2vjK1cabLu9EeSuAXWlObGreD/TtvDYut7ihdUCfD3W63
	0tEl+e4XIrUH/SKDcpRcimtg2765s2NRbZWZyq/WbpHZsRh9RXsI9kZjn03v47DwI9FYSSOmt/E
	rLQdLPFU9he7PLNckPSyV9wdUZMrVlRMWIMXJuEd9VZRD7M8ZWujif4o7I6BtPmea5cSwH3+GSU
	3wbK5kDirN7ff+TC8vbumm34bUxbRqMu4LKjg8ZFH/kWdQJ4GruEikZCmzmy+TuYm+aNakJ8xCl
	oN62QlvlTaUZGeI8qd1QVQtH+Bb310NvsvgHGNllbnMYCwA2iYYjd+QC6EiJFzJ7Ac2dtM3w/pc
	mBWPj43pqD3Y7tHU7eFsjWnB5PnqlOZQdHiIoEgoYJi51u5WZZngz0RQyqCYtTVEkD+7gbbKBk+
	Mkw/dsAsH+LxbS96xrdYqcM=
X-Received: by 2002:a17:903:1a2f:b0:2ef:e500:3aa0 with SMTP id d9443c01a7336-2f42c2711e9mr69233955ad.0.1796916461105;
        Thu, 10 Dec 2026 07:27:41 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:40 -0800 (PST)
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
Subject: [PATCH v4 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Thu, 10 Dec 2026 23:27:22 +0800
Message-ID: <20261210152731.95070-1-idleassetsd@gmail.com>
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
PE2204 (E2000Q) ARMv8 SoC and the Phytium Pi V2.1 single-board computer,
following the SoC subsystem upstreaming guidelines
(Documentation/process/maintainer-soc.rst):

  1. Add the 'phytium' vendor prefix binding (Acked-by Krzysztof Kozlowski).
  2. Document the Phytium FTC310 and FTC664 CPU compatibles (Acked-by Krzysztof).
  3. Document the Phytium FTC310 and FTC664 PMU compatibles (Acked-by Krzysztof).
  4. Document the Phytium PE2204 SoC and Phytium Pi V2.1 board bindings
     (Reviewed-by Krzysztof).
  5. Add the ARCH_PHYTIUM arm64 platform Kconfig option (Reviewed-by Krzysztof).
  6. Add FTC310 and FTC664 PMUv3 support to drivers/perf/arm_pmuv3.
  7. Add minimal bootable PE2204 SoC dtsi and Phytium Pi V2.1 board dts
     (CPUs, PSCI, one PMU per CPU type with GICv3 PPI partitions,
     GICv3/ITS, architected timer, memory, firmware reserved-memory,
     dma-coherent soc bus, and PL011 UART console).
  8. Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig (Reviewed-by Krzysztof).
  9. Add the ARM/PHYTIUM ARCHITECTURE MAINTAINERS entry (Reviewed-by Krzysztof).

The series is intended to be merged through the SoC tree once the arm-perf
maintainers review and ack patches 3 and 6.

Boot-tested on Phytium Pi V2.1 (4 GiB, U-Boot 2022.01 / PBF E2000-v1.08 /
OP-TEE 4.0) on v7.4-rc6.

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

Harry Bit (9):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
  dt-bindings: arm: add Phytium PE2204 platforms
  arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
  perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
  arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
  arm64: defconfig: enable ARCH_PHYTIUM
  MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry

 .../devicetree/bindings/arm/cpus.yaml         |   2 +
 .../devicetree/bindings/arm/phytium.yaml      |  24 ++
 .../devicetree/bindings/arm/pmu.yaml          |   2 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   8 +
 arch/arm64/Kconfig.platforms                  |   8 +
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v2.dts  |  51 ++++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 236 ++++++++++++++++++
 arch/arm64/configs/defconfig                  |   1 +
 drivers/perf/arm_pmuv3.c                      |   5 +
 12 files changed, 342 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.3


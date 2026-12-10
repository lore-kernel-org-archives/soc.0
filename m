Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796917810;
	b=UHeibsva5FNNH8pmE20xTZRZ8QG6SPH+Taw2um2nJiUEcyma0gOkryrGhh+ZWZivKeKi
	 8VsUqx1CQnRNNUAejZBhmufJVbwbgStJMJJwjNAL1la+gFQ1t4BJj+AeZ8j+zc3npctHy
	 7yh7eFJ7Q/zm+BhzmMJD+ltGicEZk0Ra2ee2f1gXX8VBa7VZP7Dwnug3XQaUbhaJoBayp
	 7hPdgGGbWOC0NcZOggfAVkT33Eae2+j2DGaY4bGK4u+vRuWQpuxTyJthgItOtqWwxMUOD
	 R4eSPbY3hVGX9iZqLyFtBogQ+6Moz5BemijHKIQYHPbuGylvCD0ebOrlUwSbnkwAgQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917810;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=hBTe1omZ++SDfg+iLKanUTpgWDc9BzBIk45C2h+SwjI=;
	b=JIHGzKPFC2WVgqk+k2lFPNmIIzGhEadwDm9AlSbxjnTweNRGcFAru1V4RTTWwh3o5BsT
	 ojFgBY8L7osUl6Mg3JeAvA+74fYKOc1kjMD0fptwMdNXWryp9JFVNroy6n0ZlmAhbCuRE
	 buWIkm5TybnQMAsUwoCtGk9sUHX8N8uU+MLiYIQnitkN/LAvopJ1G9t24elACgY2uRTBk
	 p6QSNqntYgQQ2WytTH8b77c0gAZcLx57QFuk87pRHPcma4EwASU52pd1e7DIWFTjXba6f
	 ndGa8YhnUMEWvrGpufx+WchRCXe3sEknYnQnId9xiEbF3Xg0C1kp4LkGEO8o04qXGZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TrV7cwGJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77209606A31D
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TrV7cwGJ
Received: by smtp.kernel.org (Postfix)
	id 693151F00A04; Thu, 10 Dec 2026 15:50:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796917810;
	b=OolSi3e+0iAI2DidyZo4eU/IgsQAFHwHelCeuuhiXvEsmiAcYWJrCm2YKmORtpXwHepe
	 MFSGKsDaY0WqbUmihIPTXQ8s/UDflpgjtOzt+JML92xtcy9L94t/eD8Q3XW3mzBt9/bJb
	 ADq9JgW/ItQgxH2ujSfE84R2NN5QNdk7ZXMqsuyJ9lNpPhz5UXQVwVLZsFrkLucDhrlE6
	 MHGLWImzkGCaPsGqFqsruMeqfYC1Ek908I/9sPDj209q2uGrwwo5Klj37190FmW4v8mK8
	 F9Z5L2w96CwitmlWN7u2KlP1Usv4McG+eUAv1PCLhLImY9zlNy66RSiOnz0G7LK8kOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917810;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=hBTe1omZ++SDfg+iLKanUTpgWDc9BzBIk45C2h+SwjI=;
	b=vqtuyJfdIwHzAHW0b6/V644HbpMV7bzMJuTmjbFMh4EoqFIzCjDPdtRLUHiXS1/qqRD5
	 kuU5grB8lKk/RoWLzrWxqbAeZcizcso9ujK2HF0KhhS5vEcxaR9zYpxC0aoUfgeLJTjQE
	 NWN3cEMydgRMw1Dt+3BoJZdOf0FLP9JJLoAXd6mNjD/2x2zvTQAkmq7SXApTtBOhxcV7q
	 Bz2ZOlchLmPfhPyq4O9FCNE92bITwg4al74JEa9V1iUhrjoX9W6GpapmwezvcN+riCs0L
	 3p/bNVCaKMRcvvAYgOiKe4YKoE/OHeg0HSWkDofHd4IkwugqDPQn0TesJSQ3Z1k9ZkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TrV7cwGJ;
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CD061F00936;
	Thu, 10 Dec 2026 15:50:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TrV7cwGJ
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 7CD061F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=sntech.de
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:In-Reply-To:References;
	bh=hBTe1omZ++SDfg+iLKanUTpgWDc9BzBIk45C2h+SwjI=; b=TrV7cwGJLvn9/Sm/ZtbMA/NqOO
	I41iTDKxgCRifOFy3O4JKkytb0L/fG1PISMzVlzgEg/nPOLlAN+rBbP67KagUCXRDcoFMQGg3ao+V
	R/+f2A1YqqBs1r9bae/p4YeOcPrb2zMBaBADfWgoK0+3WwoExOfRttyRdHKjRUncYAO+Oqyev6QKP
	Rl8nr/3e7+Fo32cv//xhwrPSEielU6hvTehriHBc1t7uIQQxAan/VJBHTdBVdbdFXYJrFUCRila+i
	ZlBCxN2ReQXpMpcB/K72wkm28xK6bs0l4dpwUjQ4HHJtTrioLKJXYpERVRqMNh5TE0f564YudsqsM
	ruLeiWpQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: arm@kernel.org
Cc: soc@kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Rockchip dts64 changes for 7.5 #3
Date: Thu, 10 Dec 2026 16:50:07 +0100
Message-ID: <fL9-NARITYGgQ_Oui_-z2g@sntech.de>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi soc maintainers,

please find below a 3nd part of Rockchip dt changes for arm64
for the next merge window.

And as we're on -rc7 (or close to), I think this should be all for
7.5 too now.

Please pull.

Thanks
Heiko


The following changes since commit e42edb4815efdd4bc402d99c409ae494d0f52c53:

  arm64: dts: rockchip: Add rk356x eDP controller and phy nodes (2026-12-04 14:45:29 +0100)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git tags/v7.5-rockchip-dts64-3

for you to fetch changes up to 3130811628a9e030116ea98c9802da48f3a0ba19:

  arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit (2026-12-08 22:34:00 +0100)

----------------------------------------------------------------
New board: Seeed Studio reComputer RK3576 Dev Kit, FriendlyElec
NanoPC-T6 Plus, ALIENTEK QuarkPi-CA2.

New peripheral: thermal handling for RK3308

A number of changes correct or add DP-altmode definitions for a number
of boards. And the usual bits and bops of per board changes.

----------------------------------------------------------------
Abduwaris Nurmemet (1):
      arm64: dts: rockchip: fix SDIO Wi-Fi on the Sakura Pi RK3308B

Arun Iyengar (4):
      arm64: dts: rockchip: Fix the order of the RK3588 AV1 decoder resets
      arm64: dts: rockchip: use rgmii-id for the Orange Pi 5/5B ethernet PHY
      arm64: dts: rockchip: add the SPI NOR flash supply on Orange Pi 5
      arm64: dts: rockchip: Add USB-C DP AltMode for Orange Pi 5/5B

Bob Hui (2):
      dt-bindings: arm: rockchip: Add ALIENTEK QuarkPi-CA2
      arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2

Cenk Uluisik (1):
      arm64: dts: rockchip: Enable Wi-Fi and Bluetooth on Orange Pi 5B

Chris Morgan (1):
      arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro

Christopher Hoover (2):
      arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
      arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s

Chukun Pan (1):
      arm64: dts: rockchip: enable Type-C for 100ASK DshanPi A1

Coia Prant (3):
      arm64: dts: rockchip: add rk3568 XPCS node
      arm64: dts: rockchip: add rk3568-photonicat RGMII PHY LEDs
      arm64: dts: rockchip: enable SGMII LAN port on rk3568-photonicat

Dang Huynh (1):
      arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro

Daniele Briguglio (3):
      arm64: dts: rockchip: fix LED colors on yy3588
      arm64: dts: rockchip: add GPU and NPU power domain supplies on yy3588
      arm64: dts: rockchip: use the I2S0 MCLK output gate for the yy3588 codec

Diederik de Haas (3):
      dt-bindings: arm: rockchip: Add FriendlyElec NanoPC-T6 Plus
      arm64: dts: rockchip: Move sound cards to board files for NanoPC-T6
      arm64: dts: rockchip: Add support for FriendlyElec NanoPC-T6 Plus

Igor Velkov (4):
      arm64: dts: rockchip: Lower the SPI flash frequency on ROCK Pi 4A/B/C
      arm64: dts: rockchip: Enable SDR104 on the ODROID-M1 SD card
      arm64: dts: rockchip: Add the watchdog reset to RK3399
      arm64: dts: rockchip: Keep the PCIe power of Kobol Helios64 on

Jiaxing Hu (1):
      arm64: dts: rockchip: Add Bluetooth to ArmSoM CM5

Ricardo Pardini (2):
      dt-bindings: arm: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
      arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit

Sebastian Reichel (11):
      arm64: dts: rockchip: Fix USB-C DP AltMode vdo
      arm64: dts: rockchip: Fix USBDP ports for LubanCat 5IO board
      arm64: dts: rockchip: Fix USBDP ports for Indiedroid Nova
      arm64: dts: rockchip: Add USB-C DP AltMode for RK3588 EVB1
      arm64: dts: rockchip: Add USB-C DP AltMode for ROCK 5B family
      arm64: dts: rockchip: Add USB-C DP AltMode for ArmSom Sige5
      arm64: dts: rockchip: Add USB-C DP AltMode for Gameforce Ace
      arm64: dts: rockchip: Add USB-C DP AltMode for RG-Vita-Pro
      arm64: dts: rockchip: Add USB-C DP AltMode for CM5-IO
      arm64: dts: rockchip: Add USB-C DP AltMode for Firefly ITX 3588J
      arm64: dts: rockchip: Add USB-C DP AltMode for RK3588 Jaguar

Sylvain LE FLOCH (2):
      arm64: dts: rockchip: Enable PCIe for the M.2 slot on NanoPi Zero2
      arm64: dts: rockchip: Fix the microSD's default sample phase on NanoPi Zero2

 .../devicetree/bindings/arm/rockchip.yaml          |   11 +
 arch/arm64/boot/dts/rockchip/Makefile              |    3 +
 arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts  |    4 +
 .../boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts  |   12 +
 arch/arm64/boot/dts/rockchip/rk3308.dtsi           |   70 ++
 arch/arm64/boot/dts/rockchip/rk3399-base.dtsi      |    1 +
 .../boot/dts/rockchip/rk3399-kobol-helios64.dts    |    1 +
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts |    2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts |    2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts |    2 +-
 .../boot/dts/rockchip/rk3528-nanopi-zero2.dts      |   16 +
 arch/arm64/boot/dts/rockchip/rk3568-odroid-m1.dts  |    1 +
 arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts |   75 +-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi           |    9 +
 .../boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dts |   94 +-
 .../dts/rockchip/rk3576-anbernic-rg-vita-pro.dts   |  100 +-
 .../boot/dts/rockchip/rk3576-armsom-cm5-io.dts     |   88 +-
 .../arm64/boot/dts/rockchip/rk3576-armsom-cm5.dtsi |   30 +
 .../boot/dts/rockchip/rk3576-armsom-sige5.dts      |   78 +-
 .../boot/dts/rockchip/rk3576-recomputer-devkit.dts | 1169 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi      |    3 +-
 arch/arm64/boot/dts/rockchip/rk3588-evb1-v10.dts   |   92 +-
 .../boot/dts/rockchip/rk3588-firefly-itx-3588j.dts |   93 +-
 arch/arm64/boot/dts/rockchip/rk3588-jaguar.dts     |  182 ++-
 .../boot/dts/rockchip/rk3588-lubancat-5io.dts      |   32 +-
 .../boot/dts/rockchip/rk3588-nanopc-t6-lts.dts     |   39 +
 .../boot/dts/rockchip/rk3588-nanopc-t6-plus.dts    |   91 ++
 arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dts  |   39 +
 arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dtsi |   36 +-
 .../boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi   |   84 +-
 .../boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts  |   13 +-
 .../boot/dts/rockchip/rk3588s-gameforce-ace.dts    |   94 +-
 .../boot/dts/rockchip/rk3588s-indiedroid-nova.dts  |   33 +-
 .../arm64/boot/dts/rockchip/rk3588s-lubancat-4.dts |    2 +-
 .../boot/dts/rockchip/rk3588s-orangepi-5-5b.dtsi   |   92 +-
 .../boot/dts/rockchip/rk3588s-orangepi-5.dtsi      |   10 +
 .../boot/dts/rockchip/rk3588s-orangepi-5b.dts      |   88 ++
 .../boot/dts/rockchip/rk3588s-quarkpi-ca2.dts      | 1230 ++++++++++++++++++++
 38 files changed, 3827 insertions(+), 194 deletions(-)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3576-recomputer-devkit.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-plus.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588s-quarkpi-ca2.dts




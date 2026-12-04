Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414845;
	b=5Zqt4EHIJQCCzpSk1vvl7uL0ThDJoM0fM97Zi4+2v0Ub40zJcW7BLQyM5fkYgFD+bkzK
	 uIeTC9f8rZygYM0OE5ZDZjNkQe78foqy+0UzLeYU/ue9S4KndZ/o2cvUDsQ3XxRuv85FJ
	 vesbJrwklYKfWA7jcULissKvuwGTcQ+Vlaz6cPtfzfYcMgRo7AUlyqmqq/FB1tnI1/0BK
	 AJ/sIfWarCsugPxae8ZWGw09bfZurBC34vIkeHtZYTWDExbobAMEE69fs1quixFl3kVY1
	 rh+UpTUKY6nq9GQkRGY/kXz7Bm2H2xHckSJ7H5V3UqIoPkGoY1HlJYNASV2i28lOGCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pv28lHgTmj3/ZRxTldxNDSlDkEdnfSiiFlsx4erx/S0=;
	b=MX1esSwsgQ2v41nUYISD5FDpflxvDhwqscGRS0p7+I0P8Z2YE5IDHpRRl4Sxj/qo8N/3
	 kEDbUuKeZkX77f0C+n8oRvMCw9HsGpZNwN3eZmYjkUh+XH+QzCpUEMdjZYd0+/Tja46zq
	 a3QHojVmED2HAW4dWXok3anPYFZLrm0XNSnElAL/51kN+sEaj88QKk8fnEgLH1dXtqj0B
	 +ALWeJl3Sl8GY6cYHYN9olhstg/jj8sl4ZSmgFUVuzrGZyaXJRxI5arbP+MCwxH71+vTB
	 VjKXhNwo0y7IMd8taFu3+bQ8haMtwEO/btDI2fq0dulOGxMAn8PWk5vP3cmiOPaft6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHKy7XTs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD76606A32C
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 20:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHKy7XTs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D05E71F0093B;
	Fri,  4 Dec 2026 20:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414845;
	bh=Pv28lHgTmj3/ZRxTldxNDSlDkEdnfSiiFlsx4erx/S0=;
	h=From:To:Cc:Subject:Date;
	b=FHKy7XTsN8KA7YuS5cjDzjwgPKR2Ak7+8KXHugSPDyAue7kBbCg9Z+Y7PdVErtVmY
	 Qfkn3c5is0IPGpotjDzxbdpEOdUxuUP+2HNdFU97slzo/gFv83eSrLvqhuhD5QxOe+
	 QpRBAWLjjz5yR9CiZEWuUOLYzSD1wnAL7t8vnuZY6tPC7w69TuEhg0mSUERKzO4sQM
	 t11uXReXpWS+s28kM7g059Tcu00oIUrUgsi46V6olPgE/K8j/u4jrtHWfY7qgeKLaF
	 OWL4oWgPdai9j1YnESOebAvwjNXX9e5WJ8A5mcbgFTUGZWcQRvLWdKwovBGXzf8t0C
	 Cpm0Mv6uipLIw==
From: Dinh Nguyen <dinguyen@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	soc@lists.linux.dev
Cc: dinguyen@kernel.org
Subject: [GIT PULL] arm: dts: SoCFPGA updates for v7.5
Date: Fri,  4 Dec 2026 14:07:20 -0600
Message-ID: <20261204200723.3832792-1-dinguyen@kernel.org>
X-Mailer: git-send-email 2.42.0.411.g813d9a9188
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git tags/socfpga_dts_updates_for_v7.5

for you to fetch changes up to a9cf6778d8641a145228770fc0e158aac9d47099:

  arm64: dts: socfpga: agilex5: add support for Terasic DE25-Nano (2026-11-30 16:13:20 -0600)

----------------------------------------------------------------
SoCFPGA DTS updates for v7.5
dt-bindings:
- Add the SOCDK eMMC and TSN config2 boards based on Agilex5
- Update the interrupts spec for the Stratix10 Service Layer
- Add Draeger M48 CPU Module
- Add Terasic DE25-Nano board based on Agilex5
dts:
- Agilex5
   - Add FPGA manager, region, and USB3.1 node in the base DTSI
   - Add SD/eMMC on the SoCDK OOBE card
   - Add the SoCDK eMMC daughter board
   - Add support for the debug daughter card
   - Add support for the SoCDK TSN Config2 board
   - Add GMAC support
   - Add EDAC support
   - Add supoort for the Terasic DE25-Nano board
- Add SDM interrupts for Agilex and Stratix10
- Move all Altera SoCFPGA dts files to dts/altera
- Add pinctrl for stratix10 and agilex5
- Add support for the Agilex SoCDK multi-QSPI board
- Add support for the Draeger M48 CPU Module(cyclone5)

----------------------------------------------------------------
Adrian Ng Ho Yin (3):
      arm64: dts: intel: agilex5: add USB3.1 controller node
      arm64: dts: intel: agilex5: remove usb0 in Agilex5 SoCDK
      arm64: dts: agilex5: add support for debug daughter card

Alexandra Østermark (3):
      arm64: dts: socfpga: agilex5: add the service layer interrupt
      dt-bindings: arm: altera: add Terasic DE25-Nano
      arm64: dts: socfpga: agilex5: add support for Terasic DE25-Nano

Dinh Nguyen (9):
      arm64: dts: socfpga: agilex5: add FPGA manager and region nodes
      arm64: dts: socfpga: agilex5: Add SoCDK TSN Config2 board
      arm64: dts: altera: Move all SoCFPGA files to dts/altera
      arm64: dts: socfpga: stratix10: fix i2c node for emmc and nand card
      arm64: dts: socfpga: agilex5: add the pinctrl node
      arm64: dts: agilex5: define the i2c0 pins for pinctrl
      arm64: dts: stratix10: define the i2c1 pins for pinctrl
      dt-bindings: edac: altera: agilex5: document new edac support
      arm64: dts: socfpga: agilex5: add support for the ECC manager

Genevieve Chan (2):
      dt-bindings: arm: altera: add Agilex SoCDK multi-QSPI board
      arm64: dts: socfpga: agilex: add SoCDK multi-QSPI board

Mahesh Rao (3):
      dt-bindings: firmware: Add interrupt specification for Intel Stratix 10 Service Layer
      dts: stratix10: Add support for SDM mailbox interrupt for Intel Stratix10 SoCFPGA
      dts: agilex: Add support for SDM mailbox interrupt for Intel Agilex SoCFPGA

Nazim Amirul (1):
      dt-bindings: arm: altera: Add Agilex5 SoCDK TSN Config2 board

Petko Manolov (3):
      dt-bindings: vendor-prefixes: add Draeger AG
      dt-bindings: arm: altera: add Draeger M48 dual-cpu board
      arm: dts: altera: add Draeger M48 CPU Module

Tanmay Kathpalia (4):
      arm64: dts: agilex5: add SD/eMMC host controller
      arm64: dts: agilex5: enable SD card on SOCDK OOBE card
      dt-bindings: arm: altera: add Agilex5 SOCDK eMMC board variant
      arm64: dts: agilex5: add SOCDK eMMC daughter board

 Documentation/devicetree/bindings/arm/altera.yaml  |   5 +
 .../bindings/edac/altr,socfpga-ecc-manager.yaml    |  90 ++++++---
 .../bindings/firmware/intel,stratix10-svc.yaml     |  10 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm/boot/dts/intel/socfpga/Makefile           |   1 +
 .../intel/socfpga/socfpga_cyclone5_draeger_m48.dts | 102 ++++++++++
 arch/arm64/boot/dts/altera/Makefile                |  16 +-
 .../boot/dts/{intel => altera}/socfpga_agilex.dtsi |   2 +
 .../{intel => altera}/socfpga_agilex3_socdk.dts    |   0
 .../dts/{intel => altera}/socfpga_agilex5.dtsi     | 140 ++++++++++++++
 .../boot/dts/altera/socfpga_agilex5_de25_nano.dts  |  95 +++++++++
 .../boot/dts/altera/socfpga_agilex5_socdk.dts      | 146 ++++++++++++++
 .../socfpga_agilex5_socdk_013b.dts                 |   0
 .../dts/altera/socfpga_agilex5_socdk_debug.dts     | 121 ++++++++++++
 .../boot/dts/altera/socfpga_agilex5_socdk_emmc.dts | 123 ++++++++++++
 .../socfpga_agilex5_socdk_modular.dts              |   0
 .../socfpga_agilex5_socdk_nand.dts                 |  20 ++
 .../socfpga_agilex5_socdk_tsn_cfg2.dts}            |  40 ++--
 .../dts/{intel => altera}/socfpga_agilex72.dtsi    |   0
 .../{intel => altera}/socfpga_agilex72_socdk.dts   |   0
 .../{intel => altera}/socfpga_agilex7m_socdk.dts   |   0
 .../dts/{intel => altera}/socfpga_agilex_n6000.dts |   0
 .../dts/{intel => altera}/socfpga_agilex_socdk.dts |   0
 .../socfpga_agilex_socdk_emmc.dts                  |   0
 .../dts/altera/socfpga_agilex_socdk_multiqspi.dts  | 213 +++++++++++++++++++++
 .../socfpga_agilex_socdk_nand.dts                  |   0
 .../dts/{intel => altera}/socfpga_n5x_socdk.dts    |   0
 arch/arm64/boot/dts/altera/socfpga_stratix10.dtsi  |   4 +
 .../dts/altera/socfpga_stratix10_socdk_emmc.dts    |  22 ++-
 .../dts/altera/socfpga_stratix10_socdk_nand.dts    |  22 ++-
 arch/arm64/boot/dts/intel/Makefile                 |  12 --
 31 files changed, 1135 insertions(+), 51 deletions(-)
 create mode 100644 arch/arm/boot/dts/intel/socfpga/socfpga_cyclone5_draeger_m48.dts
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex.dtsi (99%)
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex3_socdk.dts (100%)
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex5.dtsi (86%)
 create mode 100644 arch/arm64/boot/dts/altera/socfpga_agilex5_de25_nano.dts
 create mode 100644 arch/arm64/boot/dts/altera/socfpga_agilex5_socdk.dts
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex5_socdk_013b.dts (100%)
 create mode 100644 arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_debug.dts
 create mode 100644 arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex5_socdk_modular.dts (100%)
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex5_socdk_nand.dts (77%)
 rename arch/arm64/boot/dts/{intel/socfpga_agilex5_socdk.dts => altera/socfpga_agilex5_socdk_tsn_cfg2.dts} (73%)
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex72.dtsi (100%)
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex72_socdk.dts (100%)
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex7m_socdk.dts (100%)
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex_n6000.dts (100%)
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex_socdk.dts (100%)
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex_socdk_emmc.dts (100%)
 create mode 100644 arch/arm64/boot/dts/altera/socfpga_agilex_socdk_multiqspi.dts
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_agilex_socdk_nand.dts (100%)
 rename arch/arm64/boot/dts/{intel => altera}/socfpga_n5x_socdk.dts (100%)

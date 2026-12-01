Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119800;
	b=uM7A47HEe8gM2IHSq42MlS4ZNYPnMP1X0ihA9IXXAnkGeMbPvnX1yXvhvdr5In3dze7Y
	 iboSeCogiHsGcqcSVroEIYwzNNq6zf8hznCt3kMOioVBIYBUZdewTXRXFZp+IZXr96Vt1
	 b1u7zM2VEPx/PpkTI7PC7vgb24ZVpWNUCJKWux2nUuKy/K7niNNbYEOepkyxJQ/qZ4qls
	 JAbPLc8PJ9GtVZlCP6uTnEVdYMYSWnF7oArVeXVcwxSheDfrTJciq73GkMRpOT4o9Qp5Q
	 FuytvFtX591eE2g+jKeMqsE145rJug9fNGmMa5THzB/somUDHwxj9L7CiSdRyElDQWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119800;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w6q1Jj2L30qvF8MEi98ANxTAquXQ+zsfzxL/ZHhm9/A=;
	b=EP3HjJCfMyXlyNLrcqamgA8oyieEIUTahy1NMtBecwmldYx6X+k/UPsmIvEl3zQtaT1C
	 tPcPvDLFaIjI2oaWImJGAXnsRyoepd4fJ+EmKiFXf22ncAYbrNueZNLvg3W4MtX7x6GnT
	 +0YeXtu383EVVFo6E2cpcdgHhc1G90RAEzoaU7vFQNC8ZVBZnZ21wE63YKCKdB7/bEYGE
	 nMufIMtTLsZJRtR1+A4jJvoOh/J5km4KKr1+ZTl31hohLXMFz1aGlkyL4cQnIzid6oE2q
	 p3vpYUKrqzFMsmLvnhEEfDnOqJYeZybmZBQ3cWEq8+Aue58ZXFrT0a/FnplQkUy9fYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RBWjps48;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBC0606A320
	for <soc@lists.linux.dev>; Tue,  1 Dec 2026 10:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RBWjps48
Received: by smtp.kernel.org (Postfix)
	id 89DB51F00898; Tue,  1 Dec 2026 10:10:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796119800;
	b=yMwEa2/iqldL4IB6YrPmt8ZujJFJMmepWD5PSuOQmBpzrCQ7B+XvwlHB7eumQaIPaLZX
	 S2sJmXHcAdfqkyVBR7TCfn4AVmazaesSRYsI91edDIb+V8jmroLiXpjkHhiT8beTwSmQT
	 hO/0nXEIviCCY1Zt00lzO3SornuDrFjPBKyuhzVwrMK0tbGS0K7w2MO8MxBsbW9NKYrjj
	 tAOYWLB0M4v4y/5Zi6s/XLkcdI6L+Tj55dZ+nTrPcQ5QkgM3ZlO18UzjxFZ9JmUB4L4uF
	 nSInfI/fS69xjn+0LIkzV17rLXUpVEZIpeyE03vh4C9J18185BUD+B3GND0/+gf5CIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796119800;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w6q1Jj2L30qvF8MEi98ANxTAquXQ+zsfzxL/ZHhm9/A=;
	b=CypO1XnKAXPq6PF/CCmaOyTl2V5gpXP6H8qHr/5tYksLcwU/KtPKNuE6W7ZLlX97iT+h
	 4faE/kL5U7bJuHuTsX50oN0ARToZoeLK++C75rvuJsHh6fgEoo3emE+kFtZBq6YCs2pBM
	 2XcfKFXNRwhLpgl9oq6IELqPew3fp/vNMvBPJApEoK8TQ0NjyUeM+vNhnsVoYkqDGIYQQ
	 LmJpIUiujQ3sUce/LpsnUFjNrUMF1TRk4INLue9xYGdtQwkp+DEkRWUXr6vqEvVhhbMBv
	 lpXHkt0dA8+Xt/TXJ6ZRNMDUc8JqTMhjCJiSBQYtzM+nQzLwiI+eW5rwm/ai9evyxSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RBWjps48;
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9F861F00893;
	Tue,  1 Dec 2026 10:09:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RBWjps48
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org A9F861F00893
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=collabora.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796119794;
	bh=XIqrpseK5OmsxGos+S9iDIoh52gGgOQN6DgcW+gPFqI=;
	h=From:To:Cc:Subject:Date:From;
	b=RBWjps48q2eTeThKqpj/nJQG6z2XcTWty2j8AbY6vahoaHNLG/gbRokjUBEL3FKt7
	 glmlV47OK02ryMdHjgNK5g/2gv7XHZBEHnsxv/tPkreVpOjeOvL8wyt47YxoKzVj0k
	 DZqzMox7RD8yFB/9CQOrdgxZARzSrJttyN+dcq3BSlA+ZL6sjWFGEfMC6GrtqPKf4c
	 LhJElJ8eJmkqbdvV9P8PZb8vVL+es+ICjAt34tojqXUf6aBllyOmNQeHMhsv0zdjMf
	 ZnhdiIP13yzjKOOxwzSnv9wSBMlQ16rm2LVJBNi4yIjUWWezdfcIpqqFWwLDqKzAWb
	 Uqvr31gCGoVfw==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A408A17E03C7;
	Tue, 01 Dec 2026 11:09:54 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: arm-soc <arm@kernel.org>,
	soc <soc@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	matthias.bgg@gmail.com
Subject: [GIT,PULL,1/2] MediaTek ARM64 Device Tree updates for v7.5
Date: Tue,  1 Dec 2026 11:09:45 +0100
Message-ID: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.55.0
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

  https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git tags/mtk-dts64-for-v7.5

for you to fetch changes up to c9b3683042200620c60d4b89c4a95628f676d9c4:

  arm64: dts: mediatek: Move watchdog disable external reset to chromebooks (2026-11-24 15:28:36 +0100)

----------------------------------------------------------------
MediaTek ARM64 DeviceTree updates

This mainly fixes a couple of issues in the currently supported
MediaTek SoC and device(s) devicetrees, and starts adding some
support for one new machine; in particular:

- MediaTek MT8173 SoC
  - New machine compatible for the MT8173 Amazon Fire HD 10 2017
  - Addition of keypad controller node in MT8173 (to be used in
    tablet form factor devices, such as the Suez Fire HD 2017)
  - Fixes for the DA9212 and MT6397 regulator nodes found on the
    MT8173 Google Elm Chromebook
- MT8186, MT8192, MT8195 SoCs
  - Regulators related fixes for MT8186 Google Corsola Voltorb,
    MT8192 Google Asurada, MT8195 Google Cherry
- MediaTek Genio boards
  - Type C port mode/connection, and on-board USB Hub related
    fixes for all of the MT8390 (and MT8395) Genio EVK boards
  - Fixes for the DSI panel power supplies on MT8390/95
  - Important fix for the MT8370 (variant of MT8390) SoC changing
    the CPU map for the last two cores, moved from being number
    6-7 to 4-5, fixing scheduling issues and computation of CPU
    capacity parameters
- General fixes
  - Moved watchdog external reset disablement to Chromebooks as
    only those are handling reset through EC, fixing issues with
    board reboot on Genio and other IoT, smartphone and tablet
    form factor boards

----------------------------------------------------------------
Chen-Yu Tsai (11):
      arm64: dts: mediatek: mt8173-elm: Fix DA9212 compatible, node names and labels
      arm64: dts: mediatek: mt8173-elm: Fix DA9212 regulator names
      arm64: dts: mediatek: mt8173-elm: Tighten MT6397 regulator voltage ranges
      arm64: dts: mediatek: mt8173-elm: Tighten DA9212 regulator voltage ranges
      arm64: dts: mediatek: mt8390-genio-common: Fix type C port mode and connection
      arm64: dts: mediatek: mt8390-genio-common: Split out USB hub enable pin mux
      arm64: dts: mediatek: mt8390-genio-common: Fix swapped USB hub labels
      arm64: dts: mediatek: mt8192-asurada: Add ramp-delay for MT6315 regulators
      arm64: dts: mediatek: mt8195-cherry: Fix ramp-delay for Vgpu
      arm64: dts: mediatek: mt8186-corsola-voltorb: Add MT6319 ramp-delay
      arm64: dts: mediatek: mt8192-asurada: Fix swapped regulator ramp delays

David Lechner (2):
      arm64: dts: mediatek: mt8390-genio-common: add the panel vddp-supply
      arm64: dts: mediatek: mt8395-genio-common: fix the panel supplies

Louis-Alexis Eyraud (1):
      arm64: dts: mediatek: mt8370: fix CPU map core ordering

Luca Leonardo Scorcia (1):
      arm64: dts: mediatek: mt8516: remove cpu3 armpll clock-name

Marc Zyngier (1):
      arm64: dts: mediatek: Add EL2 virtual timer interrupt

Nícolas F. R. A. Prado (1):
      arm64: dts: mediatek: Move watchdog disable external reset to chromebooks

Ryan Brue (2):
      dt-bindings: arm: mediatek: Add MT8173 Amazon suez
      arm64: dts: mediatek: mt8173: Add the keypad controller

StarField Xu (1):
      arm64: dts: mediatek: Fix malformed SRAM ranges property

 Documentation/devicetree/bindings/arm/mediatek.yaml      |  1 +
 arch/arm64/boot/dts/mediatek/mt6779.dtsi                 |  3 ++-
 arch/arm64/boot/dts/mediatek/mt7981b.dtsi                |  2 +-
 arch/arm64/boot/dts/mediatek/mt7986a.dtsi                |  2 +-
 arch/arm64/boot/dts/mediatek/mt7988a.dtsi                |  2 +-
 arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi             | 52 ++++++++++++++++++++++-----------------------
 arch/arm64/boot/dts/mediatek/mt8173.dtsi                 | 10 +++++++++
 arch/arm64/boot/dts/mediatek/mt8186-corsola-voltorb.dtsi |  1 +
 arch/arm64/boot/dts/mediatek/mt8186.dtsi                 |  3 ++-
 arch/arm64/boot/dts/mediatek/mt8188-geralt.dtsi          |  4 ++++
 arch/arm64/boot/dts/mediatek/mt8188.dtsi                 |  4 ++--
 arch/arm64/boot/dts/mediatek/mt8192-asurada.dtsi         |  3 +++
 arch/arm64/boot/dts/mediatek/mt8192.dtsi                 |  3 ++-
 arch/arm64/boot/dts/mediatek/mt8195-cherry.dtsi          |  6 +++++-
 arch/arm64/boot/dts/mediatek/mt8195.dtsi                 |  4 ++--
 arch/arm64/boot/dts/mediatek/mt8370.dtsi                 | 12 +++++++++--
 arch/arm64/boot/dts/mediatek/mt8390-genio-common.dtsi    | 77 ++++++++++++++++++++++++++++++++++++++-----------------------------
 arch/arm64/boot/dts/mediatek/mt8395-genio-common.dtsi    | 21 +++++++------------
 arch/arm64/boot/dts/mediatek/mt8516.dtsi                 |  2 +-
 19 files changed, 126 insertions(+), 86 deletions(-)


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726052;
	b=fu2FPjePQwUC9KicxEwCaLUtEvO9g0sKpVliXCVy6czjLl+QnbgZdZfHh6OU1vfryZHN
	 VR53Ctc0lFV5P69RK60XWrHzmPpqBC6+ITd27DIaqOfIDreitdZ8NA1DK3rNQuDV4lcOb
	 /55QBbVHXL+RO3vHxd5yJ8LGRrC3w4OF0CSQfYWrWyY/pTHUC2Dh28qhY9nZbJyUFJxKR
	 0r2+3M2klFw/VkvpNpHpUl7mpUT0N2qXdmHQTcO8mu3fW3zqo4yigrVqUP9DSj0t/0qSF
	 AuJL76DA/Uy5nauHczP86LijCeN2DxWoxCcSPfL4oQ624NCNUkVBKf+rmgLPo3mLAdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726052;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=fSxSYjR0G01ozYyzumOK7qg797d3+vVOKOrDbaxM2pU=;
	b=1p2ToCWYFH9ab2gAFgq70OKmM7BR+qjRJUvM4Jjr6mtsW3ffAFywKEVR0PsiQgeIUVt4
	 M/f5HFPF9yz6pskz3ciFl+a5+bxD9/DGzK1CHSZtjHYsnlEwtSI01Two3nNWnqUP3duuO
	 SOTg9C7aHU9xxth1y7zKwsYIJz/01gZvZQNRk7g2SfWPc+PGzUETC5zKigX8p/IyUrWuK
	 39TULgnK1uUrJPYM+vL64yizFLl4HMsfiBKJ1LZb9a+59qaUpCTdMOMMObGzdZElxAt4t
	 5PDykTwYmEy7v1/9xy/e1b7asYMNHlrEplbQoX+4Wwr7TjiOcHXY/6AaV6CSNMEHKyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=pbR8FzoK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCC0606A31D
	for <soc@lists.linux.dev>; Tue,  8 Dec 2026 10:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=pbR8FzoK
Received: by smtp.kernel.org (Postfix)
	id BE61D1F00A06; Tue,  8 Dec 2026 10:34:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796726051;
	b=uT/A4IHOvqEL2wPpSvJjhIt5HlxgFRLMIAzW5F7a1uliXfNF6gZDB/oUo/DbvDqHbJfh
	 51dtKrnyXSzNLI6Kd0Otin1XkUXGEb6NHDCceBGkP+Gy+CRE4BqeET6x+WVdkuBz6clFY
	 8qdaFwNHHWWwzPIajb3lL4yLEdoW0g1IEhfPiPeP62rhwf0We9/ZHmGsD7thbzllmqTfQ
	 RAKE8BOqV0xqKT6k9djibRu9qYjdE9s8z2nSmT/4APM8lKZ2q3DjBG2HlU6eX/kPURYBp
	 GB7eRZQSU2QOT6vNCn7mCr1MMq73f1/RYJ48IAOus5w0RGhy9kk3cHxSb2Mdpd9NSHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726051;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=fSxSYjR0G01ozYyzumOK7qg797d3+vVOKOrDbaxM2pU=;
	b=CjB49j4kcY9zR/o1g3ogNsNAxwobBbSmjsOF+yHuAIq+fOE03e7U3IZJHaxSI21qhcz+
	 DcvbF5JIDVTeYo5h5pnUMt2l/b0RDK1r7oT4LYg32ndgmbhFm3gUeCDHZVC/0qCakUGeU
	 Hp37zD/5ihVs9BDt2SVbPTUGktA75xC+/T0KlY5GR/udGDYjylfxmONwPu3SO+ftCuWVi
	 tf68ed1tmUfMoQ0D0HFKPQAE/1XuPEVK0IQqTL8r1/d1i8H+kD66N9+DgVf0axjiKKAI+
	 RuOJPvjDfjxauyGYIbI6YK3UGKjSWUKJtbtA/8gDVVbsZ6TRx4y1JJyyzds9pdPEJeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=pbR8FzoK;
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CF071F0092B;
	Tue,  8 Dec 2026 10:34:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=pbR8FzoK
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 3CF071F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=sntech.de
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:In-Reply-To:References;
	bh=fSxSYjR0G01ozYyzumOK7qg797d3+vVOKOrDbaxM2pU=; b=pbR8FzoKUFaojrXZ218lqPGUzm
	wbSmXbANdCd0ynng9pWDXj6D9aPVzT3VrS+oxXQuFDm2Ht//zd+JAeHOF3b7Cxm3KkiZs5Ok7Vkhe
	LRvAl98IBRCPyTmor0Gd523kazMXR1ICdBiR1yMrVYotQ1hGihK0JH9MUJs+jF8VfPOqfPT/wSZaV
	R+/E6QJXmDkIa6ISaQJeSvS6lCZv97F4LvrWf1sz0nItKHkY87ELPzfFX6p2R9FeUkyllvaWZH/ga
	Jn11i+ulD5JepdNlI7Tu3Fub4vSv4ksodFEvXhlSIuDLpKZhw4jJY5lQIHZ9SVyHHGE9DbHH/tqJC
	snAEN38Q==;
From: Heiko Stuebner <heiko@sntech.de>
To: arm@kernel.org
Cc: soc@kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Rockchip dts64 changes for 7.5 #2
Date: Tue, 08 Dec 2026 11:34:06 +0100
Message-ID: <xsEQq-QpSdeml0THAvavCQ@sntech.de>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi soc maintainers,

please find below a 2nd part of Rockchip dt changes for arm64
for the next merge window.


Please pull.

Thanks
Heiko


The following changes since commit 30eb5fd93649928b9e4149d24fa182c8521fdc20:

  arm64: dts: rockchip: Enable all CPU OPPs on Kobol Helios64 (2026-11-13 2=
1:35:29 +0100)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git =
tags/v7.5-rockchip-dts64-2

for you to fetch changes up to e42edb4815efdd4bc402d99c409ae494d0f52c53:

  arm64: dts: rockchip: Add rk356x eDP controller and phy nodes (2026-12-04=
 14:45:29 +0100)

=2D---------------------------------------------------------------
New boards: Forlinx OK3568-C on Forlinx FET3568-C SoM, FriendlyElec
NanoPi NEO3 Plus, Axelera Embedded 111c

New peripherals: RK3566/RK3568 eDP, DFI (DDR load monitoring) on RK3576

And of course a number of board-specific bits and pieces.

=2D---------------------------------------------------------------
Alexey Charkov (4):
      arm64: dts: rockchip: Describe the Type-C port on RK3576 EVB1
      arm64: dts: rockchip: Describe NanoPi M5 Ethernet PHYs by their ID
      arm64: dts: rockchip: Drop NanoPi M5 PHY reference clocks
      arm64: dts: rockchip: Enable ALDPS on NanoPi M5 Ethernet PHYs

Chris Morgan (2):
      arm64: dts: rockchip: Add cpu-idle-states for RK356x
      arm64: dts: rockchip: describe PCIe RTL8111 ethernet on Indiedroid No=
va

Coia Prant (5):
      arm64: dts: rockchip: fix GMAC clock parents on 9Tripod X3568 v4
      arm64: dts: rockchip: fix GMAC clock parents on Graperain G3568 v2
      arm64: dts: rockchip: fix GMAC clock setup on BPI-R2 Pro
      arm64: dts: rockchip: fix GMAC clock parent on Photonicat
      arm64: dts: rockchip: fix modem power supply topology on Photonicat

Damon Ding (1):
      arm64: dts: rockchip: Add rk356x eDP controller and phy nodes

Dmitry Yashin (4):
      dt-bindings: arm: rockchip: add Forlinx FET3568-C
      arm64: dts: rockchip: add Forlinx FET3568-C
      arm64: dts: rockchip: add Forlinx OK3568-C
      arm64: dts: rockchip: add FIT-PCIE-SATA overlay

Heiko Stuebner (1):
      Merge branch 'v7.5-shared/clkids' into v7.5-armsoc/dts64

Igor Velkov (2):
      arm64: dts: rockchip: Name the GPIO lines on Kobol Helios64
      arm64: dts: rockchip: Enable SD UHS-I modes on ROCK Pi 4

Jan Sch=C3=A4r (1):
      arm64: dts: rockchip: Enable HDMI RX for Orange Pi 5 Ultra

Jonas Karlman (2):
      dt-bindings: arm: rockchip: Add FriendlyElec NanoPi NEO3 Plus
      arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board

Krzysztof Kozlowski (1):
      arm64: dts: rockchip: Correct double space in rk3576-anbernic-rg

Leonard Lausen (1):
      arm64: dts: rockchip: Fix GPU domain supply on NanoPi M5

Midgy BALON (1):
      arm64: dts: rockchip: describe the Ethernet PHY LEDs on rk3568-rock-3b

Nicolas Frattaroli (4):
      dt-bindings: clock: rk3588: add PCLK_DDR_MON_CH clocks
      dt-bindings: clock: rk3576: add more DFI clocks
      arm64: dts: rockchip: add dfi clocks on RK3588
      arm64: dts: rockchip: add DFI node to RK3576

Patrick Barsanti (3):
      dt-bindings: vendor-prefixes: Add Axelera AI
      dt-bindings: arm: rockchip: Add Axelera Embedded 111c
      arm64: dts: rockchip: Add Axelera Embedded 111c

Pufan Jin (2):
      arm64: dts: rockchip: add USB-C PD support to LubanCat 4
      arm64: dts: rockchip: add USB-C DP altmode support to LubanCat 4

Tim Surber (1):
      arm64: dts: rockchip: Fix HDMI RX 5V detection pin on CM3588 NAS

 .../devicetree/bindings/arm/rockchip.yaml          |  13 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/rockchip/Makefile              |   8 +
 .../boot/dts/rockchip/rk3399-kobol-helios64.dts    |  74 ++
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4.dtsi |   7 +-
 .../boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts  |  96 +++
 .../boot/dts/rockchip/rk3568-9tripod-x3568-v4.dts  |   4 +-
 arch/arm64/boot/dts/rockchip/rk3568-bpi-r2-pro.dts |   4 +-
 arch/arm64/boot/dts/rockchip/rk3568-fet3568-c.dtsi | 332 +++++++++
 .../dts/rockchip/rk3568-graperain-g3568-v2.dts     |   4 +-
 .../rockchip/rk3568-ok3568-c-fit-pcie-sata.dtso    |  16 +
 arch/arm64/boot/dts/rockchip/rk3568-ok3568-c.dts   | 566 ++++++++++++++
 arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts |   4 +-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    |  34 +
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      |  61 ++
 .../dts/rockchip/rk3576-anbernic-rg-vita-pro.dts   |   2 +-
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts   | 150 +++-
 arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts  |  16 +-
 arch/arm64/boot/dts/rockchip/rk3576.dtsi           |  13 +-
 .../dts/rockchip/rk3588-axelera-embedded-111c.dts  | 810 +++++++++++++++++=
++++
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi      |   4 +
 .../rockchip/rk3588-friendlyelec-cm3588-nas.dts    |   4 +-
 .../boot/dts/rockchip/rk3588-orangepi-5-ultra.dts  |  17 +
 .../boot/dts/rockchip/rk3588s-indiedroid-nova.dts  |  15 +
 .../arm64/boot/dts/rockchip/rk3588s-lubancat-4.dts | 172 ++++-
 include/dt-bindings/clock/rockchip,rk3576-cru.h    |   6 +
 include/dt-bindings/clock/rockchip,rk3588-cru.h    |   4 +
 27 files changed, 2416 insertions(+), 22 deletions(-)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3568-fet3568-c.dtsi
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3568-ok3568-c-fit-pcie-s=
ata.dtso
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3568-ok3568-c.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-axelera-embedded-11=
1c.dts




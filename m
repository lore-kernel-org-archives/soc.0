Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796917609;
	b=lgee/y6ydSZXK/F/ymeLtDob2S/4mbfS3TWsPianx/eQ8OgTSFd4JYc4k4vCXNoiAE1e
	 Iy1HAiKcaIdEksiChl3q6gvTt0Nro/5kUtbu03uqqWVusR85ya6wUuMDg0vdboydu9xgc
	 2DEUUfGTXS6oa6lAr5e+CTCze6u1Gf7rcIrT3n2uHPP8k5934v8wk5r2I6JHzqUP6vsDq
	 n7IBDWlM1on+iGdfAZ2YEAr6bbwtkwz7oRQEvULxiuO9UvqEQDsLy94ChBn1k4AERXT4o
	 Pbh7ZOG2nU3P9FDxad3NX9OPeleGSMyw/UGU2atcVwAPhpykdCDeKtU58khvxP8SWMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917609;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=OItf/lyX8g0+zGDlXLMiv4J4001lqvNvYAylm+x6iNQ=;
	b=ccsZUB6LBPvnOYcrret1g66cL8z031HEB5g1pXFGYpasTTBNEBgjIqHtKuBvhtAJOpXk
	 SM6OhWybXwypX16UZTyJ6ooXAaz/qQ/AJP8R9OGWLqMRf9pZvwgX2DUYoaE1wb1tKOfaI
	 OA+47+OZoWU2Kw3yh9O9iE1h0KpMzxt5e5wfYROKJLn6QI8CjeNadP66+KTltfrAKtMe9
	 Hjdi8+IX2HP6Pui9y9rGwIzmW55N+MqpxgOGoNCJLwe+hzkJ9ni2Hc22T+7QFzPGAXeam
	 BRL01zXnhkfy1eq+0JSG/mIQzbGL92YjKT9vNJKCH7UWQJdGvlX/tAHrIAvdsY4zoMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=srw1CtvE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355B5606A31A
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=srw1CtvE
Received: by smtp.kernel.org (Postfix)
	id 192461F00A04; Thu, 10 Dec 2026 15:46:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796917609;
	b=s+zRRfkzQ0B7XN3HPoKVeruRTjjugesEMZSSyPo60UFtgdeNG9fHI/X8/J9Tb9rHX5MF
	 idoSpK82SEctI633OJQZbiwHVNKk4WIExdT4CJE/QsNDDF8iEWmiNsxWI9v8kGoDWN9kC
	 LYHUkzXA3RAN65UV4iv0+q5elYKV/IMlowmGVIwnzHeCHoCU3b2g4v0GcmWVi4g7Gib06
	 gH7HY+ltVHOq0or+C3a84Igr+IbpsASyviXYF73U7VZBnMuZl0TFERJAjNJtBjUG97sv0
	 dgnZuYeYu1nLiXqizLugzP9MqEy3LMQqL1rSVszyIXHGZnO5i4INxheZD6QuXeXRrUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917609;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=OItf/lyX8g0+zGDlXLMiv4J4001lqvNvYAylm+x6iNQ=;
	b=rR+kjdMHmxKFCq2T1bbVNvk0zDCoNEp4NaWIcO8e72Qe9GOQjCqwrYCiBwzFYgkDWXRc
	 6bE77L1/VvwUj9qjcchMimyJUcaOrDMA9GXS2/nMlP1WJAJkxgdygWeuMFHMPLVRzr8ii
	 LcBWEB8bOiS4HkdscayOnfzZEqiGtdGOcyEBcIPIn04cmMqkF1Q4TT6U/G0VFw8giGtJc
	 0Hl9NCrtVLDGXDKBlASSOPpyqkSLDtAkVVIYBNXraBAn7BkUR5avujzfj2lafT2YfrwcQ
	 2AFXE1/ad/Uc/bLGdVHiSSCMElRH7dB9ayzkFGXyrttMQXf0/ZIogt4CwciOWMv0GLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=srw1CtvE;
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 68CCE1F00936;
	Thu, 10 Dec 2026 15:46:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=srw1CtvE
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 68CCE1F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=sntech.de
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:In-Reply-To:References;
	bh=OItf/lyX8g0+zGDlXLMiv4J4001lqvNvYAylm+x6iNQ=; b=srw1CtvEU30Q1qTY5yY9StaCZs
	dX9JOPbC1AMCFtdFj2dq/zh1OggXGpHz7TaKQ4Xkv3a1OqFXElJ/GA5oR9ER8E+wymaqnSB1gy2hv
	Bj0oLCNzoX9tPp3tZ3pu6lllv0zpCOo3UbVbi+x45iWjjzPVF4dybefAP5N9VMS5jdRfB8T6vI5cH
	nA54UYnb60OTL9CsZutzEXXDcEjCL833RhE9kCDUz7RfdcfMpbaSHcR59bDOiGFnuXL0hhBOHCtek
	3QSZSw+MuXUzF59+SmXojSLvSFZOvlVvheBstBuPwDJ4MNurvzKhf3dZIO8ceU3KO4MBgefO+xaVf
	pQYFYH/g==;
From: Heiko Stuebner <heiko@sntech.de>
To: arm@kernel.org
Cc: soc@kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Rockchip dts32 changes for 7.5
Date: Thu, 10 Dec 2026 16:46:44 +0100
Message-ID: <Oux4kJLHSvagSi-q1mRfHA@sntech.de>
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

please find below a collection of 32bit devicetree changes for 7.5, so
for the next merge window.

I guess the most interesting addition here is the new RK3506 SoC with
three Cortex-A7 cores and some boards using it.


Please pull.

Thanks
Heiko


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git tags/v7.5-rockchip-dts32-1

for you to fetch changes up to 743ba54aef42bc937f304ec421e0dc8dd3368385:

  ARM: dts: rockchip: Add virtual and hypervisor timer irqs to rv1103b (2026-12-09 15:43:32 +0100)

----------------------------------------------------------------
New SoC: RK3506 triple-core Cortex-A7
New boards: ArmSoM Forge1, Luckfox Lyra variants

Virtual+hypervisor irqs on rv1103b and a bunch of per-board changes
and cleanups.

----------------------------------------------------------------
Detlev Casanova (3):
      ARM: dts: rockchip: Rename rk3066a HDMI audio card
      ARM: dts: rockchip: Rename rk3288-miqi HDMI audio card
      ARM: dts: rockchip: Rename rk3288-tinker HDMI audio card

Jonas Karlman (8):
      dt-bindings: soc: rockchip: grf: Add RK3506 compatibles
      ARM: dts: rockchip: Add support for RK3506
      dt-bindings: arm: rockchip: Add Luckfox Lyra boards
      ARM: dts: rockchip: Add Luckfox Lyra and Lyra Plus boards
      ARM: dts: rockchip: Add Luckfox Lyra Ultra board
      ARM: dts: rockchip: Add Luckfox Lyra Zero W board
      dt-bindings: arm: rockchip: Add ArmSoM Forge1
      ARM: dts: rockchip: Add ArmSoM Forge1 board

Krzysztof Kozlowski (1):
      ARM: dts: rockchip: Replace spaces indentation with tabs on rk3229-xms6

Shawn Lin (1):
      ARM: dts: rockchip: Remove cap-mmc-highspeed from Omega4 sdmmc0

Weihong Guan (1):
      ARM: dts: rockchip: Add virtual and hypervisor timer irqs to rv1103b

 .../devicetree/bindings/arm/rockchip.yaml          |  14 +
 .../devicetree/bindings/soc/rockchip/grf.yaml      |   6 +
 arch/arm/boot/dts/rockchip/Makefile                |   7 +-
 arch/arm/boot/dts/rockchip/rk3066a.dtsi            |   2 +-
 arch/arm/boot/dts/rockchip/rk3229-xms6.dts         |   4 +-
 arch/arm/boot/dts/rockchip/rk3288-miqi.dts         |   2 +-
 arch/arm/boot/dts/rockchip/rk3288-tinker.dtsi      |   2 +-
 .../boot/dts/rockchip/rk3506-luckfox-lyra-plus.dts |  31 ++
 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra.dts |   9 +
 .../arm/boot/dts/rockchip/rk3506-luckfox-lyra.dtsi | 123 +++++
 arch/arm/boot/dts/rockchip/rk3506-pinctrl.dtsi     | 594 ++++++++++++++++++++
 arch/arm/boot/dts/rockchip/rk3506.dtsi             | 614 +++++++++++++++++++++
 .../dts/rockchip/rk3506b-luckfox-lyra-ultra.dts    |  31 ++
 .../dts/rockchip/rk3506b-luckfox-lyra-zero-w.dts   |  23 +
 .../boot/dts/rockchip/rk3506b-luckfox-lyra.dtsi    |  99 ++++
 .../boot/dts/rockchip/rk3506j-armsom-forge1.dts    | 223 ++++++++
 arch/arm/boot/dts/rockchip/rv1103b-omega4.dtsi     |   1 -
 arch/arm/boot/dts/rockchip/rv1103b.dtsi            |   4 +-
 18 files changed, 1781 insertions(+), 8 deletions(-)
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra-plus.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-pinctrl.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506b-luckfox-lyra-ultra.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506b-luckfox-lyra-zero-w.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506b-luckfox-lyra.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506j-armsom-forge1.dts




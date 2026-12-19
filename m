Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690850;
	b=KNRYJ6dDbZcrTeLugR0PdCcXrIRu+yVA6gh60Eqf1hWjrlRgvDEw6+K9IORdMf3bFHjQ
	 ebo3WdNs0sFrFUh2KwFI6AjNm48Orqg1uailbuewW+hmovf7s8Yh8h0s61Yhp/kdYMU2T
	 x5vDNPDepiUOFs/IWm9qSb+gl7t6LxNLBgJhK70VgwhSbd3KenBsDf3Vpe6Aag5XyNVvT
	 POTV895fPReLO5UwX5vlBgo71ZEQQoIHWpSFBkqLf4tAuQ86XcjtF/A0uCNWSW5TTuWAp
	 eRTpBwBkQT/N8/5h7cX4I88xhSLAbYVMlBntfMAKo/djhTWC9VARZZ/N7Bjlf7FYPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690850;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3/sF0tsD0E4rhZ/P7uzFkZK2xxmfaGcTcETeZo3kS3g=;
	b=ZJacMd1ipJNisVn9rvzfx0UUC2znRYOgRjTQnsdTB9RPiJn53w3C9+1b3YDazrXrNark
	 JGyGPNfMkTfirrtflexisJ72/WHJkl9BVcEkTMyvshEtusKhHitofMXiNnUhGHZVezEuR
	 NGK4pVW9F34jhNkbKOt8BNtsz2vyckxrOG2+vz1HXqQH7D2u/QRGj1NXcZ/8GrW5F8R4B
	 TJnuIo01XRyAwdZAx7iMvL4G0LqtPhM9WR7UtfhOtVk8cCoEA7rMPEcO8vZ/e5CM0ML+m
	 aFcWt81AWgBHpKACEpL+3x7QCpJ9psxYF4ggPJFllJPKrpYh3lFU2DKJyXHBAuCay+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgtPAuKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE82606A32F
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 14:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgtPAuKl
Received: by smtp.kernel.org (Postfix)
	id B8A601F000DB; Sat, 19 Dec 2026 14:34:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02EAA1F000D9;
	Sat, 19 Dec 2026 14:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797690849;
	bh=3/sF0tsD0E4rhZ/P7uzFkZK2xxmfaGcTcETeZo3kS3g=;
	h=From:To:Cc:Subject:Date;
	b=lgtPAuKlJRMFisAHINHCDTYCKxCK+o7Zv7/OkV+ssuuTz9pUUDJGXuQAAVrqvvmsq
	 mprjR9uRBEtLpgdc6lySxdCw9S+zFcCPquUDvQTaHwL7hv3D1KWHJxHDgX8/HI1D22
	 M8b9s+Ymu62JdZm9Ldz6tQfppQFVP+YraJjIui2kqfUCmerpFFT+LZpfjp7jlyrdgc
	 9sy55WbSKf3bEADbDUU4l8rJlXW7FL/ZFYHw3LGlvDuCu24hJFtH7QvHwyF6ocGzJ6
	 deDdXCZApfBP2uZIUGzuJF7VKb5zQC9gDZA1mp4zsjVIHCmYEq7nwmoBEaLmxQJKoC
	 Ab+jE8xnL4OlQ==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: soc@kernel.org,
	arm@kernel.org
Cc: nicolas.ferre@microchip.com,
	conor@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	claudiu.beznea@tuxon.dev
Subject: [GIT PULL] Microchip ARM64 device tree updates for v7.5
Date: Sat, 19 Dec 2026 16:34:05 +0200
Message-ID: <20261219143405.223666-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/at91/linux.git tags/microchip-dt64-7.5

for you to fetch changes up to f1ac0d69c4a25dbe4eac162d6114faa5b620fe7f:

  arm64: dts: microchip: lan969x: add fan controller (2026-12-13 15:52:45 +0200)

----------------------------------------------------------------
Microchip ARM64 device tree updates for v7.5

This update includes:
- cleanups for the Microchip SparX-5 device trees
- fan controller support for the Microchip LAN9691 SoC

----------------------------------------------------------------
Rob Herring (Arm) (4):
      arm64: dts: microchip: sparx5: Fix spi-mux mux control
      arm64: dts: microchip: sparx5: Drop SPI "reg-shift"
      arm64: dts: microchip: sparx5: Disable switch nodes by default
      arm64: dts: microchip: sparx5: Correct switch "reg-names" entry "devices"

Robert Marko (1):
      arm64: dts: microchip: lan969x: add fan controller

 arch/arm64/boot/dts/microchip/lan9691.dtsi             | 7 +++++++
 arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts     | 8 +++++++-
 arch/arm64/boot/dts/microchip/sparx5.dtsi              | 5 +++--
 arch/arm64/boot/dts/microchip/sparx5_pcb125.dts        | 2 +-
 arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi | 2 ++
 arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi | 2 ++
 6 files changed, 22 insertions(+), 4 deletions(-)

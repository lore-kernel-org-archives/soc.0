Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294595;
	b=ECfSIAEvXkaUDP9GwNoFFVBR8pFFvQboDnXZ9NwBerNyOElIER+3Rg8eOlTFqmqzH0R7
	 +zUjJAWh6ANSUaEQtolrxI8vXR1aW4JYp/M6hPdvOpAdge6KiAkkQfWKDapgeE7Had+4u
	 4J0EE0KelSlrNxK4aQOwkXzLbcGLo6fG+LrXBQpWt/VSHD5vMYp7ZUzhw4Wlv+ckC9SEc
	 RRMpuEqPa5WS8wZOpGl0SrtOWMjL3b3GXqY87jxo6am+9HDbrcf2XUTFT575ARtlukG2M
	 pHNJuRBzPI5ozfsgMNbZCuH/JbIoul/lE3X6RuyLw0LnvkASz97zY3yrL2dRcWazQyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294595;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=6T46157/RCboi+rpkHCijDHiA/zWKmzJnsG0JBdB8JU=;
	b=IwA66jFrDKRIH5QNbPO8SXPpNrnrL6TW7TJyZ+Zbx7mc3x2B+NzpsCcN0yRHp4DBUhIz
	 telWeD8SwudaJmwiVi9J7HGpd5DpcAZAyRPPnQgjDLIgHvHCGw1i9qGtfCal/03zIcNym
	 XziJ4QuK1tP2SxjdM5CgpTMUvzYE0s8XD9miKT99SIQ4MpoK1M4GEzOXwlwCInvTLONWh
	 QZYXEnvXDcyejqvK9rnjC2Q93lwZwh2BKkhD++cwHIORRWXIRAc2JJ9z2Og4AxSDDsgZy
	 X8LvysgYAQkvrQQlu3CG1V6BYA3dSXQ0lj1/aVc5QcacBOwcj0AY8r2uB8uThfG9isA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8AJvMyL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1FE606A322
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 10:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8AJvMyL
Received: by smtp.kernel.org (Postfix)
	id B717F1F00899; Thu,  3 Dec 2026 10:43:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CED1F00896;
	Thu,  3 Dec 2026 10:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796294594;
	bh=6T46157/RCboi+rpkHCijDHiA/zWKmzJnsG0JBdB8JU=;
	h=Date:From:To:Subject;
	b=Z8AJvMyL8wXyn3Y1HxTz3t7sYp+QOQyprraaK0BYgJP8ptoUQxEGZHUP6n0LLLLUX
	 3GZKRAA0H1o+JVKFp8SFtFFtcve7xheU+Kq4VUVaR6fDlHrGg4VgPV22IMCyuspYLh
	 ziYEBYCQSXWWap5Yqfev6DPkvHVeLWMzHA31lQNOYGY4taYEXouyySK+BMQeFiPFCw
	 0PBwEzByL+MRkMteTDToCRznQ7UcTjury+S/KfSJAZ6usVd6hmYjuHNxqbtoo1VNXD
	 3FBxXSoO+v8gcACrXi1KmGWt7rZqOBUNydcSfNnnGQoRwOdb0AIXYFL+X0o/AUqaUy
	 U/YdeK4zMCGwg==
Date: Thu, 3 Dec 2026 02:43:13 -0800
From: Drew Fustini <fustini@kernel.org>
To: soc@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Joel Stanley <jms@oss.tenstorrent.com>,
	Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Drew Fustini <dfustini@oss.tenstorrent.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [GIT PULL] RISC-V Tenstorrent devicetree changes for v7.5
Message-ID: <axFHwSsA1y9iZ_Dy@thelio>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tenstorrent/linux.git tags/tenstorrent-dt-for-v7.5

for you to fetch changes up to 77d9e5c06412cd8ce25bd350f86e50d83e3ca2b5:

  riscv: dts: tenstorrent: Add Atlantis platform (2026-11-29 22:00:38 -0800)

----------------------------------------------------------------
Tenstorrent device tree changes for v7.5

Add the Atlantis platform, based on the Atlantis SoC with eight
RVA23-compliant Ascalon-XG cores:
- Document the Atlantis and Ascalon-XG compatibles and the Smrnmi
  extension
- Add the SoC device tree with the cores, APLIC, IMSIC, the PRCM clock
  controller and the UARTs
- Add the EVB, an internal bring-up board with UART1 as the console

----------------------------------------------------------------
Drew Fustini (Tenstorrent) (1):
      dt-bindings: riscv: add Smrnmi extension description

Joel Stanley (5):
      dt-bindings: aplic: Add Tenstorrent Atlantis compatible
      dt-bindings: imsics: Add Tenstorrent Atlantis compatible
      dt-bindings: riscv: cpus: Add Tenstorrent Ascalon
      dt-bindings: riscv: Add Tenstorrent Atlantis platform
      riscv: dts: tenstorrent: Add Atlantis platform

 .../bindings/interrupt-controller/riscv,aplic.yaml |   1 +
 .../interrupt-controller/riscv,imsics.yaml         |   1 +
 Documentation/devicetree/bindings/riscv/cpus.yaml  |   5 +
 .../devicetree/bindings/riscv/extensions.yaml      |   6 +
 .../devicetree/bindings/riscv/tenstorrent.yaml     |   4 +
 arch/riscv/boot/dts/tenstorrent/Makefile           |   1 +
 arch/riscv/boot/dts/tenstorrent/atlantis-evb.dts   |  29 ++
 arch/riscv/boot/dts/tenstorrent/atlantis-soc.dtsi  | 467 +++++++++++++++++++++
 8 files changed, 514 insertions(+)
 create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-evb.dts
 create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-soc.dtsi

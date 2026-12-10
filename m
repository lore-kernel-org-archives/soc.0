Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945996;
	b=wtISyx2KxXYTwSDI21YQLwpZnhNWjk054MsX3Z8jVVoMfQRSXFmSr6MVEO7My33NmiVm
	 MfiFiQYOaXm3n6MUJ5M4Zh670Z6JuxkGeg45XDebX5zctMaQ0vhN4+4CScGE9BOHat9k6
	 oPrnBNLzcC3P2nJmPqcJ9FNqGYWE1HEJMc+wXi0OTGV5HCO1+/gZqzY8u/QKKQk7rZzXg
	 uvUQhp3PRLl0samcZovSwI+05ivo5TVH78GZCHepLZL2cS/i9UTp7nl2KhpU0Oj0uVpve
	 YSGOHJ83KdtFTkHQs1LK2TA5oxHes+EuspxVliRBDJ7hD9e2+8BYZHqcfyyhqDQUGEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945996;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=qC4YL6DZWttE9dGN+ps0KmBnyLz9zc4pG3MODAjQE0I=;
	b=L+jaxrRnOsHyvDxD9nx4tascs8UaScXAcADHGGtXz65iAUsrC/Koenksq2IKLq0aNn8P
	 Hqv3pRXKWfQ5XnfYl8Gwxi32u2TIER2WbcAB5Ppc3e1i/whCgozBqJjX/Ny3BfH84w78M
	 D51NECZvcJuapus7lESiKGozrDngcjgSGv47lJTt5Ju8SmO7EYJdrfCG7kpUCA6k+WbDn
	 Jp0kGzdvTg/GwshXdvhJ7uSPW2ny00bG3pLFY7AzoaLXMdLBPhKY4tOxUwW38n5y3caDY
	 22Byz2nwhxXDqhO9ie8pLfQZHm2lIeu3CxejjibLtfkBS+iY5R0qJArnoy822rMLyQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcJ4YJe9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A44606A31A
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 23:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcJ4YJe9
Received: by smtp.kernel.org (Postfix)
	id 863C11F0092B; Thu, 10 Dec 2026 23:39:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2878B1F00936;
	Thu, 10 Dec 2026 23:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945995;
	bh=qC4YL6DZWttE9dGN+ps0KmBnyLz9zc4pG3MODAjQE0I=;
	h=Date:From:To:Cc:Subject;
	b=IcJ4YJe90KDN3X3vG1DphDYLWei+5nSHHpzVuWwhEwyDOP/M6M1E1JZlU47X98Xp+
	 LB9kWmTuh3k6NWAQx/ZzQ/4YZQQ4Adi9/x6yTThfvmV4gBGoHa+TPeWMAvEyD+w8TX
	 49PXGryfCwsXSDejwatBcqlmQukI98Acq9MPPIlQXmfsJoNIx206hGcSKcLttvLOux
	 2Y5rW0hWTlrCLtA0YFEFGnXsdJR4PnPWPJOwOtM7jEp0OUbxeGzJcRD+xHx/NYlZQT
	 9BH8xP0v2oPqDP2Q+iblI0/qCGozTObOCkabcsLklkCJPWDy25WTvjctdEmZlBEzhI
	 xS9hKLq/zsmjg==
Date: Thu, 10 Dec 2026 23:39:52 +0000
From: Conor Dooley <conor@kernel.org>
To: arnd@arndb.de, soc@kernel.org
Cc: conor@kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, soc@kernel.org
Subject: [GIT PULL 4/4] RISC-V devicetrees for v7.5
Message-ID: <20261210-earthy-zookeeper-69b72fb56ad2@spud>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="kzwxs5uYRY9ChvX5"
Content-Disposition: inline

--kzwxs5uYRY9ChvX5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hey folks,

Last patch here I only applied today, so hasn't seen linux-next although
I assume it will have by the time that this gets pulled.

Two new platforms and relatively little outside of that. The jhb100 stuff
misses again this time (still no clock drivers landed to my knowledge) but
the ultrarisc stuff that missed last time has arrived.

k210 is deprecated (marked BROKEN) as discussed at LPC, but I'm curious when
I should actually delete it. ASAP or give it a while for persons unknown to
realise that you can't build it?

Cheers,
Conor.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/ riscv-dt-for-v7.5

for you to fetch changes up to 8b4d5df4ece5b689989327aac3b809e29525b033:

  riscv: dts: microchip: add beagle qspi pinctrl configuration (2026-12-10 15:56:57 +0000)

----------------------------------------------------------------
RISC-V devicetrees for v7.5

Microchip:
Low priority fixes and minor updates, such as whitespace or adding
pinctrl configuration.

Canaan:
Deprecate the k210. I was speaking to Jesse Taube who intends actually
trying to maintain nommu so perhaps there's some legs - but the boards
for this device can't really even boot any more and what did exist was
arguably not even functional as a toy so any nommu support on an ongoing
basis is gonna have to use a different device anyway.

OpenHW Group:
Another string in my bow it seems.. The expectation is that this will be
a low volume platform, so I don't mind being the applicator of patches
for it. Either this, or the RISC-V MIPS Boston development platform, will
be the first FPGA based thing on RISC-V - both meet the minimum standard
we have set for entertaining such things of having clear and versioned
images/releases. There's two devicetrees added, for 32- and 64-bit
versions of their reference implementation and bindings for the generic
RISC-V bits that all platforms reuse.

Ultrarisc:
Another new platform for me, although this should be on a transitional
basis (IOW it's gonna be permanent isn't it?) as the original submitter
left the company and their replacement on the upstream support wasn't
ready to handle things yet. I hope that ultrarisc will take over for
this platform next time around!
For now, there's two devicetrees added for Milk-V and Shenzhen Rongda
boards along with bindings for the generic bits that all platforms
reuse.

Misc.:
Reorder some maintainers entries, add an Andes compatible, add clocks
for the anlogic dr1v90 and add the clint for the SiFive fu750 to match
what's in U-Boot etc.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

----------------------------------------------------------------
Conor Dooley (4):
      RISCV: canaan: Deprecate (oficially) the K210
      MAINTAINERS: Add openhwgroup to RISC-V MISC SOC entry
      MAINTAINERS: merge ANLOGIC SOCs into RISC-V MISC SOC entry
      riscv: dts: microchip: add beagle qspi pinctrl configuration

Han Gao (2):
      dt-bindings: timer: add the FU740 CLINT
      riscv: dts: sifive: describe the FU740 CLINT

Jamie Gibbons (1):
      riscv: dts: microchip: update SEV kit memory map

Jia Wang (7):
      dt-bindings: vendor-prefixes: Add shenrongda
      dt-bindings: riscv: cpus: Add UltraRISC CP100 compatible
      dt-bindings: riscv: Add UltraRISC DP1000 board compatibles
      dt-bindings: timer: Add UltraRISC DP1000 CLINT
      riscv: dts: ultrarisc: Add initial device tree for UltraRISC DP1000
      riscv: dts: ultrarisc: Add Shenzhen Rongda M0 board device tree
      riscv: dts: ultrarisc: Add Milk-V Titan board device tree

Junhui Liu (1):
      riscv: dts: anlogic: add clocks and CRU for DR1V90

Krzysztof Kozlowski (1):
      riscv: dts: microchip: Correct missing space

Marouene Boubakri (7):
      dt-bindings: vendor-prefixes: add OpenHW Group
      dt-bindings: riscv: cpus: add OpenHW Group CVA6 compatibles
      dt-bindings: timer: sifive,clint: add OpenHW Group CVA6 APU
      dt-bindings: interrupt-controller: sifive,plic: add OpenHW Group CVA6 APU
      dt-bindings: riscv: add OpenHW Group CVA6 APU boards
      riscv: add ARCH_OPENHWGROUP Kconfig option
      riscv: dts: openhwgroup: add CVA6 APU on Digilent Genesys 2

Mina Hui-Min Chou (1):
      dt-bindings: riscv: add Andes A27L2 CPU compatible

 .../interrupt-controller/sifive,plic-1.0.0.yaml    |   1 +
 Documentation/devicetree/bindings/riscv/cpus.yaml  |   4 +
 .../devicetree/bindings/riscv/openhwgroup.yaml     |  33 +
 .../devicetree/bindings/riscv/ultrarisc.yaml       |  27 +
 .../devicetree/bindings/timer/sifive,clint.yaml    |   3 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   4 +
 MAINTAINERS                                        |  27 +-
 arch/riscv/Kconfig.socs                            |   6 +
 arch/riscv/boot/dts/Makefile                       |   2 +
 arch/riscv/boot/dts/anlogic/dr1v90-mlkpai-fs01.dts |   4 +
 arch/riscv/boot/dts/anlogic/dr1v90.dtsi            |  28 +-
 .../riscv/boot/dts/microchip/mpfs-beaglev-fire.dts |   7 +-
 arch/riscv/boot/dts/microchip/mpfs-pinctrl.dtsi    |  20 +
 arch/riscv/boot/dts/microchip/mpfs-sev-kit.dts     |  31 +-
 .../boot/dts/microchip/pic64gx-curiosity-kit.dts   |   6 +-
 arch/riscv/boot/dts/openhwgroup/Makefile           |   2 +
 .../riscv/boot/dts/openhwgroup/cv32a6-genesys2.dts |  30 +
 .../riscv/boot/dts/openhwgroup/cv64a6-genesys2.dts |  32 +
 arch/riscv/boot/dts/openhwgroup/cva6-genesys2.dtsi | 134 ++++
 arch/riscv/boot/dts/sifive/fu740-c000.dtsi         |  11 +
 arch/riscv/boot/dts/ultrarisc/Makefile             |   3 +
 .../dts/ultrarisc/dp1000-milkv-titan-pinctrl.dtsi  | 108 +++
 .../boot/dts/ultrarisc/dp1000-milkv-titan.dts      | 201 +++++
 arch/riscv/boot/dts/ultrarisc/dp1000-pinctrl.h     |  63 ++
 .../ultrarisc/dp1000-shenrongda-m0-pinctrl.dtsi    |  79 ++
 .../boot/dts/ultrarisc/dp1000-shenrongda-m0.dts    | 113 +++
 arch/riscv/boot/dts/ultrarisc/dp1000.dtsi          | 865 +++++++++++++++++++++
 27 files changed, 1809 insertions(+), 35 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/riscv/openhwgroup.yaml
 create mode 100644 Documentation/devicetree/bindings/riscv/ultrarisc.yaml
 create mode 100644 arch/riscv/boot/dts/openhwgroup/Makefile
 create mode 100644 arch/riscv/boot/dts/openhwgroup/cv32a6-genesys2.dts
 create mode 100644 arch/riscv/boot/dts/openhwgroup/cv64a6-genesys2.dts
 create mode 100644 arch/riscv/boot/dts/openhwgroup/cva6-genesys2.dtsi
 create mode 100644 arch/riscv/boot/dts/ultrarisc/Makefile
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000-milkv-titan-pinctrl.dtsi
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000-milkv-titan.dts
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000-pinctrl.h
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000-shenrongda-m0-pinctrl.dtsi
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000-shenrongda-m0.dts
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000.dtsi

--kzwxs5uYRY9ChvX5
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxs4SAAKCRB4tDGHoIJi
0rqzAP9mu/cmBqwZZHW5bSvPBfhBOowBRyZCcN6Z5jQFbEI+7AD/RAwB+FMM3K6a
30sprEu6jg375xXohoXdPF6GMj19OAA=
=L/Fc
-----END PGP SIGNATURE-----

--kzwxs5uYRY9ChvX5--

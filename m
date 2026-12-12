Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056774;
	b=1v2QTzp0O9gz48J3tYj7Mn6q99NItIV9MecxxTKwjhu3ddHU9cHbCcOHrh1WAqqXhtEU
	 ADbwN0OzyDAm4/P3ZwRnOkvMcVjABQNohiSYg8gOGAakw6TrIXLPHITQ9XBipX9yLNJUu
	 up1VdL0idLMh9Ni8pQT/zA/EFhNUolja21XTwDNKiIvtHBdTNidfb2U267/RL19ITnpBQ
	 tgf1cJsr4jyz3uRPBhU0bXwVFuiJnMePETRW830w0ADbQvjJVA56ci5arSPhQSf3/PuBR
	 Oa9SwgNs3h4eE31Dh5Qe+NGGt/jtmy6kZghPLt4Syp/7auz23MtsZ9VcXTkyoqwPzBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056774;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=r1+YiVt8Y2/qm30DNw6NXDuh/xhJQyHOUbWPW+Mo5co=;
	b=aaPD1HJ623wY8wJ8o3Br2e0nvcTT6yMQoI5R7yFJYt7StpKXrB0uwapXB00FVacNVXRd
	 1ESFwmJSh6reUN7w2guUm095jubQ1cqbKdkuqGJMiln2UzJwyCe4E/mvyEVDsT05qGLNm
	 MsV+uyivARLYTBkNVI7DxnAvbjzRRg53XzDPYEGaonOolyuDRkijjhteZjKz6DTvmq0r7
	 BXGx5MLsZ/LYdi0rA6CTcPdcm2BQAljDOG8kNwRGNVFz6oQ7zUg9EDgiCLHJZAFSZPKEP
	 eO8FRDj93YBd1uIOIGTsfu3Wb4OrcXsStnB9gWfqqsmz2r69CinDlVwcILEdKBOvNrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lfneHQdd;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CE4606A331
	for <soc@lists.linux.dev>; Sat, 12 Dec 2026 06:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CE4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lfneHQdd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797056772;
	bh=r1+YiVt8Y2/qm30DNw6NXDuh/xhJQyHOUbWPW+Mo5co=;
	h=Subject:From:To:Cc:Date;
	b=lfneHQddcYW27JLXyZ7wS9jLU4T5kmMWzSQFAujiGAhJHbZa+82GzOCn5aLhLn00s
	 08rP7eqVWwom8WLHSrrBSIPL4odJ+1EhBvTyBkf1IUTFFdDbfZFYAxFPcNVi2cVvv3
	 fSC3DjGKEdNcI26C+gE1dcnPoT9hamq/mcDBirrakoVf7eRy0RFvFUqpaVEFwS2X+5
	 WkZal3D2t6d8emNOnrg0PdnkDNf2wXmLUwoUX/yBkeNyympE4dZ3ShQOOrHGHyLLvR
	 U7ID0JvcCwlnGrxH+WVpG5v4YMuW5QRgZnlX/juvkFvYQjpfnpgFyoNke5HkjfuUwm
	 WOns0EI0QDv8A==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 041A160866;
	Sat, 12 Dec 2026 14:26:11 +0800 (AWST)
Message-ID: <740a32b8d72393b93eaf0c5aa6942589358d7684.camel@codeconstruct.com.au>
Subject: [GIT PULL] nuvoton: First batch of arm64 devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, openbmc@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 16:56:11 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hello SoC maintainers,

We have added the NuMaker MA35D DTS from Miquel this time around, with
some other smaller additions to the broader MA35D support.

Please pull!

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/nuvoto=
n-arm64-7.5-devicetree-0

for you to fetch changes up to 16f04d7fb5ed4ba7f83228dc061e9ed8a63e7959:

  arm64: dts: nuvoton: Add WDT node for MA35D1 SoC (2026-12-10 12:02:10 +10=
30)

----------------------------------------------------------------
nuvoton: First batch of arm64 devicetree changes for v7.5

New platforms:

- NuMaker

  Nuvoton MA35D SoC is used on the NuMaker SoM, itself plugged onto a carri=
er
  board labelled NuMaker.

Updated platforms:

- MA35D1: Add CAN, QSPI and WDT nodes

----------------------------------------------------------------
Miquel Raynal (3):
      dt-bindings: nuvoton: Add NuMaker compatible
      arm64: dts: nuvoton: Add QSPI0 node
      arm64: dts: nuvoton: Add NuMaker board

Zi-Yu Chen (2):
      arm64: dts: nuvoton: ma35d1: add CAN nodes
      arm64: dts: nuvoton: Add WDT node for MA35D1 SoC

 .../bindings/arm/nuvoton/nuvoton,ma35d1.yaml       |  6 +-
 arch/arm64/boot/dts/nuvoton/Makefile               |  1 +
 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts     | 42 ++++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts    | 32 +++++++++-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi            | 74 ++++++++++++++++++=
++++
 5 files changed, 153 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts

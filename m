Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797715363;
	b=gaWNzl8OKDaW1dQimnTDtWWb2FmJAmBqgPuPm2gN/CyiTgpyGas8E+jN5rL158Xa1zJe
	 IYK3SVR0EL5M19y/Ttrj518HtzDLfyxM7dfnk+Z51xKbt1C15Y0P0E3pAvSjh2WdrK3mF
	 /WbTBEqy1MMykjoNQp19OOKdHI1KY3uRlDjPpKqiJM0BnbgojAZzDK6skovEFnwfsl/W0
	 xzkJbcQn2h0CCdBhmKFchDQPjGOMp05aMsHa2zmvd2e5D5JlFfTpR90P3qqSYRe+MWkUx
	 80nY/KXrvK9hS8AMYEvo+TxUnLJlxzx56Swse5TqcG/62tyGJShZeuPt+JQlWXHjLLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715363;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=YEJ0aVn86ozP4E+g6VBME/vwi6A51YRly3dy2+iLFDE=;
	b=Qhhm8aY2aWDf0jt2LimaiNqpuyS+C0a+yqxNrxuk9A0dJHtBHlFi1M5s/LbxOmWlfDjB
	 FzyCemQTFCmQA5wwi55MwltC6F4NrnhZxs67toc5KaTjc75fMaSxXVQFj/pK7mK/VszPe
	 6tQsCDbm02EgXZzjw5Fiow8X41mfOUu1k/wgSmkEsd8bt2jZZukMJtQ23XTeH0kms8lQ/
	 DPzU5wb1viu/vUhRBClEuIaSjjakTzhiwArDz70Lzqn1o3jsPnh4CSpOrLaSbdYTjZQOA
	 u76vb3t5WoZSECYc8cLhh3p7FXPVq1rbOQhPVLXkRrbBLDepF+VN7D18BgppkpN/DUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D5LyXOzL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B5E606A32F
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 21:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D5LyXOzL
Received: by smtp.kernel.org (Postfix)
	id D9D171F000DB; Sat, 19 Dec 2026 21:22:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797715362;
	b=ACo/qwXZFyGSkZLZP4gdnV2PN6HuRiUyjtCKX+pAJ3bkz8/ka3GPlDFrL649IyUgbK8K
	 YHtnBtnpVwr+wYqvu0canSBWiQOlGWnMDPBGZ/tQYhnqU3N1gpGjIHtj7a/Fcds9YmnYe
	 VCn9xdIxD+VV6/Z4F64AYmJtDLogrwepXCthdDBd3fAWxQJ1UWKndrGKGPLDeLym3KRJZ
	 YgUUkhQ4AWZLwHZNYBvhxNLoK7TAnaAnVUAjD+1Vsuer+XeEDvIOg/zHztVKIqFFyE2ln
	 pVnrcjHn2rOVH2HLlFtpLaq+Fl3sdFnzHk39RxRObTHo27HKOqJVKIUByJ1Gkov88sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797715362;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Type:
	 X-Last-TLS-Session-Version;
	bh=YEJ0aVn86ozP4E+g6VBME/vwi6A51YRly3dy2+iLFDE=;
	b=Nf9yvwJYzedzMj9QWO5C8/JXynZdvkJmdTCpBjBlvBO923dy7MRvfa0clL2pHH2cnzj2
	 fcqV06PupXtQ68hTSKQDZ1EjMJ/ophX158EtmjmL2uheTo9wic9d61IdF9dEdlPcg44gn
	 Uz4jr00NrLWbtGYjmbtXQu05POyJxEnZ/Bojp7u1YH3lEOKOE9d9wlihUL3/L2Rw6db+B
	 oXGMCcuS6ZT8ZObQSG0IgM/tUmSE+IH5LZlpLdj7b9J4/rN2QQBTlKrF7Lt0z7oKk/QQB
	 ofhQ3ydo8I4bYMP6GPDfBAbN5eFy2dqkhrnIaFHIrKukaq6hLPkvgZdFf11xqg5y+QA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D5LyXOzL;
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 934781F000D9
	for <soc@kernel.org>; Sat, 19 Dec 2026 21:22:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D5LyXOzL
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 934781F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E08E64E41A4D;
	Sat, 19 Dec 2026 21:22:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AD8F16088C;
	Sat, 19 Dec 2026 21:22:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8F8C1103C100E;
	Sat, 19 Dec 2026 22:22:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797715351; h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=YEJ0aVn86ozP4E+g6VBME/vwi6A51YRly3dy2+iLFDE=;
	b=D5LyXOzLu+pLA1PXkZ/OyuAT4zt3XRO1h2cj+4E2Ojwe55sm/o9gVZIz3dRJGMK1j2tkgJ
	xX0gnopH2L+tntzsvAeE+QExnyeUaLE62wZEqAtIx/me1oTwSZqihB0cPMn4L9bUd0awCe
	pKWvoPR0AdAlxUAsvUeU4+ivzmpdM0xh+D+pzAe+hK7aQzwvfL8pXZEPIqsrd+bLPAiNPx
	Rw0WCiYNMi0po3U1swqxPN6Y4Ipe8sELZncOyRS2HbsYLZfga51uA3VOSuGFcew4wUuhS1
	nxQuTs/75UstjOtApheJp9f25timQ3+sFoGUyjcG4C5e8fOokuCkNIDo6T6ADA==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Arnd Bergmann <arnd@arndb.de>,  <arm@kernel.org>, soc@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, <linux-arm-kernel@lists.infradead.org>
Subject: [GIT PULL] ARM: mvebu: dt for v7.5 (#2)
Date: Sat, 19 Dec 2026 22:22:28 +0100
Message-ID: <87bj6h0xuz.fsf@BLaptop.bootlin.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

Hi,

Here is the second/late pull request for dt for mvebu for v7.5.

Gregory

The following changes since commit 276cef61eb25ac1a141a751b915049c784ab9764:

  ARM: dts: kirkwood: Rename netxbig LED child nodes to led-* (2026-11-27 16:56:16 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gclement/mvebu.git tags/mvebu-dt-7.5-2

for you to fetch changes up to d0fd217d21c00c6c6214b785a7fed441839130ce:

  ARM: dts: marvell: orion5x: describe the SPI controller clock (2026-12-18 13:51:57 +0100)

----------------------------------------------------------------
mvebu dt for 7.5 (part 2)

Fix the netxbig regulators and SATA LEDs, and the WRT3200ACM (rango)
wifi resets.

Sort the Helios4 pin groups and add the Orion5x SPI controller clock.

----------------------------------------------------------------
Gregory CLEMENT (1):
      ARM: dts: kirkwood: fix netxbig regulators bus and net5big LEDs

Michele Salerno (1):
      ARM: dts: marvell: armada-385-linksys-rango: fix wifi card resets described as LEDs

Rosen Penev (2):
      ARM: dts: helios5: sort pins alphabetically
      ARM: dts: marvell: orion5x: describe the SPI controller clock

 .../boot/dts/marvell/armada-385-linksys-rango.dts  |  31 +++--
 arch/arm/boot/dts/marvell/armada-388-helios4.dts   |  38 +++---
 arch/arm/boot/dts/marvell/kirkwood-nas2big.dts     |  40 +++----
 arch/arm/boot/dts/marvell/kirkwood-net2big.dts     |   5 +-
 arch/arm/boot/dts/marvell/kirkwood-net5big.dts     | 131 ++++++++++-----------
 arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi    |  29 ++---
 arch/arm/boot/dts/marvell/orion5x.dtsi             |   1 +
 7 files changed, 131 insertions(+), 144 deletions(-)

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058969;
	b=JtRwl0ZEC2ZSu4LAiqWZNTfPF3uB+DL/M5d8dvbs987xBDT6ntOPmVGnA/PxuO+MeOZt
	 lxZ0hWzucvlPZDYP6kc+ffrkrhgV8qOya8QN5aF9J+qX0KnR1QunZ7769+kl4B2e1Gq+8
	 OTm97CwO2OIo8q78nAiiYuwzv3dMfTL+mcTK3QdyLckB6zn/aZP0wbUUpjTHN5D0pR380
	 64VyqIA/28Y4tcA5F/D8A7LfCtIvHwSMiu2wDqoQIhSgJNmfayIhDiqy0arg6P0yKPHqh
	 Thp27TUps5OgqiULIb/Go31yVsJQnYVXWkipn1DafNJvs/HYICD4NupjLpaMj9WSGBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058969;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Mj5gWy9pMxEEG4ikmk+ga3thTAWrUfk84lsjuabERqk=;
	b=pn8YxeJks1KbLSJo9TIgUdG+blRD0jMR8FNE+FKht/c8kw5A2YZxNj5rHpPaAJr/jyzh
	 rhG9Jw2g5nTfc0KwaCVq46ecJMwDTauxjOXEdZ/qU3NDoKCeiIgKn8nbfMgcAWIsz557v
	 wnRBxmKBGZB4SrsWacis5cnT98I1uP5bZtw++DwmJAfRBk9NIyPuSmIw3INMGb1Nb/lr/
	 jTpr6/X5T7RlHhqrNLQ8h3dJNGbMgmMKUJqYHhlmqdyP12gft/SEKOY7Ju6Z0KRPwiLQe
	 G1sShkTOC8LBH13ixF1GXPr6LOnSrRlhYExWp/D+rWsSvVV7oVO9VF7OU94h3UOoFrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CSIVyWTs;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A97606A31D
	for <soc@lists.linux.dev>; Sat, 12 Dec 2026 07:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CSIVyWTs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797058966;
	bh=Mj5gWy9pMxEEG4ikmk+ga3thTAWrUfk84lsjuabERqk=;
	h=Subject:From:To:Cc:Date;
	b=CSIVyWTst8G/rQv4Kenikb7SxxfAo0vuhvgoXtcwjNqZboC77gBhZIvdI6qH9pcSP
	 MBCLWbuCULSLgFRltJQkLFmXFKNniegC49I5kzLhC4YNXwJeORJHvgxrxZpZAFiK5P
	 2xGeo/wzvZzgktv4t54tAd7CmgXcEypR3oBeJLwQGPvSea7tn1Dg2gks9t7iCiBQET
	 dWG2vgXExtDV4FF/7fakr2jXJFr294vofSSdwArfhWrbuYPcSB/jiT7zpGLmCqbTeF
	 ec948ZJXaPAHmGMfV7b9q1q+iSX+0l9cm+Vdx9EHExYSYhiBMp1FhffVf0mDooToxe
	 Ik29iWT36ncQg==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 9D7A060866;
	Sat, 12 Dec 2026 15:02:46 +0800 (AWST)
Message-ID: <a19015d03d889bffd20be3c6d02d0a24cd2cbcb2.camel@codeconstruct.com.au>
Subject: [GIT PULL] nuvoton: First batch of ARM devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc <soc@lists.linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, openbmc@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:32:46 +1030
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/nuvoto=
n-arm-7.5-devicetree-0

for you to fetch changes up to ab4a5520322a625b314febfd7d695424097fc2b2:

  ARM: dts: nuvoton: npcm7xx: Add nuvoton,sysgcr to watchdog nodes (2026-12=
-04 11:52:50 +1030)

----------------------------------------------------------------
nuvoton: First batch of ARM devicetree changes for v7.5

Only a couple of fixes this time around, for the PECI and WDT
controllers.

----------------------------------------------------------------
William A. Kennington III (2):
      ARM: dts: nuvoton: npcm7xx: Fix PECI controller reg offset in APB
      ARM: dts: nuvoton: npcm7xx: Add nuvoton,sysgcr to watchdog nodes

 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

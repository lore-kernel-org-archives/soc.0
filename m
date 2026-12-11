Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000774;
	b=eFOZj0xN/YH4O4rZ/jGtRBfTbdx+CV0Sv0fJN5DzAGCiEmTEvfE+0F7BBRk/VTRXRmXn
	 XNZYZe+MB4P8yBpy6Rw63T8MP22OyrHYCH2vq+KrtMUNum7LN4btEM6lXI69VVLaxtBRJ
	 ERmie0S0pnT1Nm9OjKUmUmrhQHyvu82aKSzctCSi1nkG7x46mOCwlrHhsho2RpbqQIqv2
	 1JfDBIrYJ73Qgx/K+hZKUnsxsDONF2qsA75f4p/BLRLH0rZvg8/CasWPYzk9pwC1a/Nq8
	 FLt+3VXR1CGJtPSgP/Kb1OhDaEztPrBHTbURGX2b3u39X/Sr4goX0P+NrY8hlCEeAHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000774;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=jJVmd+NvgXJPT5Zgl+k0X9XkBQg/foUNIpcoMCY9KCQ=;
	b=me1yxVbPp53DRwgHgadlu9E4ekqWy03HoUBUVP0lqQKPUTiFjpml1O3bGOmXEyIcvcWf
	 LgaSX07pqm64XvK2LZfFSyHXAqyiHjVDElnVWg4e47V90IqeF0mJ+qk+BarL7YtEIsrDE
	 gKUFfgOCMiln9qCRn8xIcFKxhjwhKZNj0jB8HxjFWrfkBYX1817fR50pEeGyjH8FcH/62
	 Gxy4RZahu7xn4n0M5GOsPPhgA75E1pUZTwbomjB3HYVp1l0iXGhODo81oJsu7xfR+1DUz
	 YELje2Y52sf19RpkEEio/xCGjXHbYrzk7I9AvzKx6/dsVgHVJ8q4uGUrqFTjv8OcNBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=c+3lGf0r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5124C606A33B
	for <soc@lists.linux.dev>; Fri, 11 Dec 2026 14:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=c+3lGf0r
Received: by smtp.kernel.org (Postfix)
	id 068DE1F01564; Fri, 11 Dec 2026 14:52:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797000773;
	b=tk/rJW3Lteq7d9sphsnr4uiXHEfvYrWqID6nSURVFGnv5PsMhRwKkvS/+tqt4h1edAci
	 w4vmM2cEVNWdG8FMdhQ/cx7idPYIXJxxxnig28ZBLmTf/1+2hn05rHW7RsFnKWzzT6tz1
	 bVLEIswc7oLIa4ukL3GYnPflkdmW0wJP7ywFP+dKFuP8QdQq/zE7CX0rr+5KvAvLI2cpy
	 +gObS2tQ/RDAg/9NUlPK7OuDn2eL196hfKnmztuPPvNVWWo6G5ZdgoaFw5ioVLObc+Tkb
	 jXlx53WtLNsgubkKS+yxW9biDTMThJwOhQTehxegxNII1PeqktLFmgDujcJ+k6dEGSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797000773;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Type:
	 X-Last-TLS-Session-Version;
	bh=jJVmd+NvgXJPT5Zgl+k0X9XkBQg/foUNIpcoMCY9KCQ=;
	b=yhZtI9oTnlmJgR32YF90bDyZVS007JpI5t023UIVgKUE7x6O6x/4w7/xeJd7wiNyOLXV
	 5tCYK7ih0Gs2qI6WGWRaeFLRY1raDTjEO60UgW7c5ppk+UePrbMzvOPaQ63b0MqTiwwFo
	 KacCxkfUSU4XHVv4i0GDLjcLk6Oj2bdNovYOo2CMgVxp+h1ROwMIfEQtW0BmDzUQvgqJN
	 E9PDNSf1QLUli4Jn0WTmYmDXNGZsm5/8HD29aUnAe1eifNYCVI9zlFbHfG+uvS6TsAb01
	 WqjtvI24FPOHAV0FTNOLSA/WIR7USOGzCE6Z+Y9LWZJaTo2RyggOVN90YQtTHS7xu5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=c+3lGf0r;
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E2841F01563
	for <soc@kernel.org>; Fri, 11 Dec 2026 14:52:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=c+3lGf0r
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 8E2841F01563
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 29B194E4196E;
	Fri, 11 Dec 2026 14:52:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F361060223;
	Fri, 11 Dec 2026 14:52:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A16A911ED014D;
	Fri, 11 Dec 2026 15:52:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797000766; h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=jJVmd+NvgXJPT5Zgl+k0X9XkBQg/foUNIpcoMCY9KCQ=;
	b=c+3lGf0rQhhctBUdAMi6fWzqzDhJpBxW5+Z+y6LimnPFgCUkBSk1P9VYVvX/rrf73v8NRo
	RACIVN6CwYSyybFccc29NoYOlfSPZqzc6+RwF9xVy73dC3P1vlvJ2GjiKUzKpSjIVWV08r
	ZZg2U086YsxF1QJnhCXFTXkL/DniOgoJdi3ObzL+gbVsldop7EQxV6G9yC14OBeK9QWdKV
	KsWvwbS7q2wE4mkmP+dcBxvY+A2j3IxY2qXszjdfEgoeExLTUhu0fuqLWEQYz3KrlzoWB/
	9Yo2/sZIHePyyAN6aMKDZzPTkY0v/PPhdY2al+mD2jpIYtj4FBY0UKkjedDdiA==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Arnd Bergmann <arnd@arndb.de>,  <arm@kernel.org>, soc@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, <linux-arm-kernel@lists.infradead.org>
Subject: [GIT PULL] ARM: mvebu: dt64 for v7.5 (#1)
Date: Fri, 11 Dec 2026 15:52:44 +0100
Message-ID: <87a4mb3m4j.fsf@BLaptop.bootlin.com>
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

Here is the first pull request for dt64 for mvebu for v7.5.

Gregory

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gclement/mvebu.git tags/mvebu-dt64-7.5-1

for you to fetch changes up to 0b91a91769c046f67ac2a4dd86e7a4a7faee10d0:

  arm64: dts: marvell: ac5-98dx25xx: Rework 'behind-32bit-controller' bus (2026-11-27 16:28:11 +0100)

----------------------------------------------------------------
mvebu dt64 for 7.5 (part 1)

- Add AP806/CP110 system controller schema and compatibles

- Various DT warning fixes for Armada 8K, CN913x, AC5 and 3720 boards

- Replace the denx.de links with the official location in turris-mox

----------------------------------------------------------------
Quentin Schulz (1):
      arm64: dts: turris-mox: replace denx.de links with official location

Rob Herring (Arm) (9):
      dt-bindings: mfd: Add Marvell AP806/CP110 system controller schema
      arm64: dts: marvell: Add AP806/CP110 syscon compatibles
      arm64: dts: marvell: Drop SPI max frequency
      arm64: dts: marvell: armada-8040: Fix node names
      arm64: dts: marvell: Fix w25q32 compatible strings
      arm64: dts: marvell: Drop unused USB 'phy-names'
      arm64: dts: marvell: cn9131-cf-solidwan: Drop st,m41t80 reset-gpios
      arm64: dts: marvell: armada-3720-gl-mv1000: Add switch fixed-link
      arm64: dts: marvell: ac5-98dx25xx: Rework 'behind-32bit-controller' bus

 .../mfd/marvell,ap806-cp110-system-controller.yaml |  59 ++++++++++++
 arch/arm64/boot/dts/marvell/ac5-98dx25xx.dtsi      | 101 +++++++++------------
 .../boot/dts/marvell/armada-3720-gl-mv1000.dts     |   6 ++
 .../boot/dts/marvell/armada-3720-turris-mox.dts    |   8 +-
 .../dts/marvell/armada-8040-clearfog-gt-8k.dts     |   4 +-
 arch/arm64/boot/dts/marvell/armada-8040-mcbin.dtsi |   2 +-
 .../boot/dts/marvell/armada-8040-puzzle-m801.dts   |  10 +-
 arch/arm64/boot/dts/marvell/armada-ap80x.dtsi      |   6 +-
 arch/arm64/boot/dts/marvell/armada-cp11x.dtsi      |   6 +-
 arch/arm64/boot/dts/marvell/cn9130-crb-A.dts       |   2 -
 arch/arm64/boot/dts/marvell/cn9130-sr-som.dtsi     |   2 -
 arch/arm64/boot/dts/marvell/cn9131-cf-solidwan.dts |   1 -
 .../boot/dts/marvell/cn9131-db-comexpress.dtsi     |   4 +-
 13 files changed, 131 insertions(+), 80 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/marvell,ap806-cp110-system-controller.yaml

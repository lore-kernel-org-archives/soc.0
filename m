Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000372;
	b=Bq3l3ytqbfNQgt4vEoVHYG0KgJx76e1TxfVtU8UPK0HhTZJFMvw3FiAyZP3WLEia9kDk
	 bgF7oQO3kha+BVOxms9VRLv40T6UToYAPZuLOlQYd8nVV+KIuvGIXV79vgZk7wzqJA9qG
	 xkMY/Nzn31RA+dHEPthM6QzCY50w9Cb95iJQQP8rHUw8k+jnJmifxgqlNCrRAYlWmUyzJ
	 8ymS1NJ5QMc/VfdOl3Giw8YWVaM9xNCLVDy/n5SeJm/ok1BCq69RM3SZ1XzeM4hNnCize
	 I2CGlKpSqniB2XbyQyzLFVOVZdEQhElrONgGSMRM5utpEWJLawRFKThiWX9WlRG0fvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000372;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=PJFioJUwHyyL49ci8OLKhSl9FiaJVPk5SVMBCtmEkwo=;
	b=nWxXocR7ATup+d5a5/WWJq+ZR43P9QGvJav8qG7JrGSGrO+jsFkPxZwGeHctuERG5a2N
	 uxviUhdIxslPal18pQeNsXessq9muCSBzbtV2LWWXL1kUCyFv+UxK/dXf60fTIUKuQSfb
	 5eL9gblzmwVcT2LsWcpJV9Pu4zFHmetWCuaTdhJiyOrcF5mrckQlfhif1vr4ZUiS+czVQ
	 OubAg0ESU6aWnN1axQq1YMehJZnxBZRKDEnVbZ4WLDphtG7o5BtZqldX6gTtox8QhUgEI
	 r4TMgzsWNvK9wZlfDWmU4zHftJpqcwD2cnte2GPJGoMTe+Ye3rGphhJfYML0OoIj+Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EMoP6LQQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2026F606A325
	for <soc@lists.linux.dev>; Fri, 11 Dec 2026 14:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EMoP6LQQ
Received: by smtp.kernel.org (Postfix)
	id E4FA01F01562; Fri, 11 Dec 2026 14:46:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797000371;
	b=PcrPXxuj44iqpwyB79ENWFWcIRIHiXX1ZyafAllBYtz593+bS8nKWlHU8/+JIcutEKb7
	 Fme6LgnlF/hbwn3xlQKqnauc4feT3B1AxN8EgmEKl9uh1vZc/07TVEtljVBRrGupuI/ZR
	 ZdF2cDCyUJw/TdZSoaYHeJEchFE0ypOsoLCrrUfEa4rAncwuznjNTwylK+BjWh3E8SgwB
	 nCNJRYOHrdvM9G0Q/ZEWEOlVKODSBgb8paRZUTn0juQrZymS46mOKQrTrNosdCQNw9jRj
	 AU/IP4US4Qvhy4X02VY3Ld5zp8cwhfQvFW7XRpdgUo+kkcaBsi7EBs/RV/rENZVZMZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797000371;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Type:
	 X-Last-TLS-Session-Version;
	bh=PJFioJUwHyyL49ci8OLKhSl9FiaJVPk5SVMBCtmEkwo=;
	b=icnQ/1XlOdqmJQbnyV1yIqXN7VfY2CxUcNUI6KyU2QYZTcqIL45Xwoc8onBEzY7eOGO8
	 u7j1tQi5ZbzbnIfXJB6BP1EIAP8YiZ+AK/nco3UiioLjyXd7jM/M+bIvU4t1fCgVmz6gE
	 lN4TqCbmQDUQZH8+C1IlD2uv3gzEtLT3MafybgjM8w65tE75OGYJXnIA40tS8RJfSjP/K
	 hRVHMi6Mpe0sMZDXoQaQyckKnN5ugw8aYOfVAUCUg2ytrPcqp35EIyd89d/QfRc/74dl9
	 s2mZRumSLOITrNFY93dJ46n3TO//nMiPYd9zd5nwg+QKRj5WKPI62H3O+wog1DJ/6wQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EMoP6LQQ;
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E10B1F01566;
	Fri, 11 Dec 2026 14:46:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EMoP6LQQ
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 2E10B1F01566
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 85D7A4E4196E;
	Fri, 11 Dec 2026 14:46:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5A7EC60223;
	Fri, 11 Dec 2026 14:46:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4B05711ED0B63;
	Fri, 11 Dec 2026 15:46:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797000368; h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=PJFioJUwHyyL49ci8OLKhSl9FiaJVPk5SVMBCtmEkwo=;
	b=EMoP6LQQ17MBa2CK8TSWxzC0/EMat/Ol6/0ChUdQYealU06HM4PrK5AYH6DlclmoESoqDf
	VmG2U9ZleUdmWUBNR9o+Sjw209aYLunY0J6QAce/s81SWhJb3gdJqcv4F6AouoR/IZYRzk
	OWPqcDbzoWoDwAlHoiM4p258MmXmFuhA62V1T5a+ZzIqIozfJVvqgVxR+wOJA0zxR44/oo
	dWCkKB8RepHEW3FaY21eqEiEAxpqGax7KrSzF7YzZWZK6hqEspq4GDHdKJwBaLZZrHpdOt
	CiNjRq5VNd7Ci6Fe/8kWdrG2S8xij7wSr6Ure3yPDf+jDGEKYh/15UHkEd0Jiw==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Arnd Bergmann <arnd@arndb.de>,  <arm@kernel.org>, soc@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, <linux-arm-kernel@lists.infradead.org>
Subject: [GIT PULL] ARM: mvebu: fixes for v7.4 (#1)
Date: Fri, 11 Dec 2026 15:46:06 +0100
Message-ID: <87fqw33mfl.fsf@BLaptop.bootlin.com>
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

Here is the first pull request for fixes for mvebu for v7.4.

Gregory

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gclement/mvebu.git tags/mvebu-fixes-7.4-1

for you to fetch changes up to c4ed2d0162282f49aab6763eaa2f857622b0c0ca:

  ARM: dts: armada-38x: rename sdhci@d8000 node to mmc@d8000 (2026-12-04 17:31:49 +0100)

----------------------------------------------------------------
mvebu fixes for 7.4 (part 1)

Fixes mmc node name for Armada 38x dtsi

----------------------------------------------------------------
Gregory CLEMENT (1):
      ARM: dts: armada-38x: rename sdhci@d8000 node to mmc@d8000

 arch/arm/boot/dts/marvell/armada-385-clearfog-gtr.dtsi | 2 +-
 arch/arm/boot/dts/marvell/armada-385-turris-omnia.dts  | 2 +-
 arch/arm/boot/dts/marvell/armada-388-clearfog.dtsi     | 2 +-
 arch/arm/boot/dts/marvell/armada-388-db.dts            | 2 +-
 arch/arm/boot/dts/marvell/armada-388-gp.dts            | 2 +-
 arch/arm/boot/dts/marvell/armada-388-helios4.dts       | 2 +-
 arch/arm/boot/dts/marvell/armada-388-rd.dts            | 2 +-
 arch/arm/boot/dts/marvell/armada-38x.dtsi              | 2 +-
 8 files changed, 8 insertions(+), 8 deletions(-)

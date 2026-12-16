Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435021;
	b=KFWf8ftBx8N+fWrgAVYeOD0ero+i/Mov/nkJ0QsPwBNPNJMLmwB9KA6Ilou2xOgntcnH
	 DY03wPL8LgIYLXRORbGiw07wfaP4Lhdqq5OCSnbEqGxaISwCqofO2odRRVSrbTtm2V5HG
	 I/b06zstMwuGPHDxzTD6199sxm64feCPmIYd3nl9zyKrPKKFynlQ9RtorNfUlwXgXGZE0
	 xgbVV/f4HDpezut8W+3x6ak3TD5RCu1SNgZ1A3nFjtmkTrQYjSlfGHm4kAvi8xw2CRmPK
	 nhdrRLkGQeLhNmMRH1OxiONufdhi0f7LttterX1cRWHhuLD01OZgn/0zNq1GXNsP8Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435021;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 To:Cc;
	bh=tMiJaKzbFCydvL8zGoB7vLskZdNTUwbqm5K9mInFRDM=;
	b=nwCRwqumMkzen9+vzqA2kapB77jBz9JkPSkxMX1C7XCoJ/fz/3wP1izl4j+RDbQNM+Ua
	 c9GUzidkI5l6Zgo5pKZcRuGK/kZC8XIhBNQtOBKNAFULw4xtJkUYm5F+nWqp34gZDtbhI
	 NYBOYeaMe6aueiBZqWm7EaE+UN2vWfI7iJ8cRu0F4yVmkklKatDXYtix92pR82NmIaTz2
	 amviMcFbYNqOjAGAFgaQg/aN2WRoeG3aDTnkDvuS/usCz3JAIfCgKpHCc9Xt0TPHjno8Q
	 wYOQLVnKMiYB/UTVZdpE77q2wdCnmFrbjbJYDvlylG/iL0gqL2Zx0u2WAEQSwVz9P3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReoNGmKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2C7606A32D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReoNGmKB
Received: by smtp.kernel.org (Postfix)
	id 19C311F01565; Wed, 16 Dec 2026 15:30:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03EB51F00936
	for <soc@kernel.org>; Wed, 16 Dec 2026 15:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435021;
	bh=tMiJaKzbFCydvL8zGoB7vLskZdNTUwbqm5K9mInFRDM=;
	h=Subject:From:Date:To:Cc;
	b=ReoNGmKBa3xFFAeFqdj1VMFhye5bnoH8GLPoWru3J14TvdKbac7wF8QErcnbohzSD
	 lTHvnACKXJhYsxII0FzpuMtMwUw4E44W0tW8nEEUMpUeBbDQ2lHmPMIlB4+RA/LWFv
	 kp4T05BByWN+mutJhmoJw+MmV+afgMfxxF8Vb4Cf4cYtqX6rfyx84WrG0mATBjdcwG
	 6UrTSnpPtQSeroIv5CGpiHQK58PEYnaWDiX5y1coAfK0l9NQi+9MS97VJkrp1JxqxW
	 W8EKxUfq5kP6WRdzFudr6f15n78c7meQd+nKUDKnn9npK2pXbM5aePxxRlv79jH7X2
	 VYFzCyVOiP87g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D61AC3808236;
	Wed, 16 Dec 2026 15:30:20 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Patchwork summary for: linux-soc
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743501955.1240647.10308196156531974170.git-patchwork-summary@kernel.org>
Date: Wed, 16 Dec 2026 15:30:19 +0000
To: soc@kernel.org
Cc: soc@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
soc/soc.git (for-next):

Patch: [GIT,PULL] OP-TEE update for v7.5
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230372/
  Lore link: https://lore.kernel.org/r/20261203090653.GA138817@rayden

Series: [GIT,PULL,1/7] dt-bindings: Changes for v7.5-rc1
  Submitter: Thierry Reding <thierry.reding@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1234378/
  Lore link: https://lore.kernel.org/r/20261207131120.1407443-1-thierry.reding@kernel.org
    Patches: [GIT,PULL,1/7] dt-bindings: Changes for v7.5-rc1
             [GIT,PULL,2/7] ARM: tegra: Core changes for v7.5-rc1
             [GIT,PULL,3/7] soc/tegra: Changes for v7.5-rc1
             [GIT,PULL,4/7] firmware: tegra: Changes for v7.5-rc1
             [GIT,PULL,7/7] arm64: tegra: Default configuration changes for v7.5-rc1

Series: Renesas SoC updates for v7.5 (take two)
  Submitter: Geert Uytterhoeven <geert@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1234530/
  Lore link: https://lore.kernel.org/r/cover.1796654055.git.geert+renesas@glider.be
    Patches: [GIT,PULL,1/2] Renesas driver updates for v7.5

Series: [GIT,PULL,1/3] samsung: drivers for v7.5
  Submitter: Krzysztof Kozlowski <krzk@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230787/
  Lore link: https://lore.kernel.org/r/20261203152537.145637-4-krzk@kernel.org
    Patches: [GIT,PULL,1/3] samsung: drivers for v7.5

Patch: [GIT,PULL,2/5?] standalone cache drivers for v7.5
  Submitter: Conor Dooley <conor@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1239134/
  Lore link: https://lore.kernel.org/r/20261210-copy-dizzy-4b95b571e308@spud

Patch: [GIT,PULL] SOC FSL for 7.5
  Submitter: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1245088/
  Lore link: https://lore.kernel.org/r/28049cc6-19d1-46f6-9c4b-2de77c4bbd5a@kernel.org

Patch: [GIT,PULL] Rockchip 32bit arch changes for 7.5
  Submitter: Heiko Stübner <heiko@sntech.de>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1238705/
  Lore link: https://lore.kernel.org/r/Ax_m1MJmSoi2YC0mVH7iUA@sntech.de

Patch: [GIT,PULL] Reset controller updates for v7.5
  Submitter: Philipp Zabel <p.zabel@pengutronix.de>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1237292/
  Lore link: https://lore.kernel.org/r/20261209164557.373207-1-p.zabel@pengutronix.de

Series: [GIT,PULL,1/2] arm64: dts: ti: k3: DT updates for v7.5
  Submitter: Vignesh Raghavendra <vigneshr@ti.com>
  Patchwork: https://patchwork.kernel.org/series/1237887/
  Lore link: https://lore.kernel.org/r/69a38c12-9505-4e6b-a9da-86b993f2b05d@ti.com
    Patches: [GIT,PULL,1/2] arm64: dts: ti: k3: DT updates for v7.5
             [GIT,PULL,2/2] arm64: defconfig: TI K3 defconfig updates for v7.4

Patch: [GIT,PULL] ARM: soc: omap updates for v7.5
  Submitter: Kevin Hilman <khilman@baylibre.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1234909/
  Lore link: https://lore.kernel.org/r/7h1p7sonmy.fsf@baylibre.com

Patch: [GIT,PULL] memory: drivers for v7.5
  Submitter: Krzysztof Kozlowski <krzk@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1241995/
  Lore link: https://lore.kernel.org/r/20261213144512.45253-2-krzk@kernel.org

Patch: [GIT,PULL,1/5?] RISC-V soc fixes for v7.5
  Submitter: Conor Dooley <conor@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1239133/
  Lore link: https://lore.kernel.org/r/20261210-skillful-opt-ab6b1eb1680b@spud

Patch: [GIT,PULL] firmware: arm: Updates for v7.5
  Submitter: Sudeep Holla <sudeep.holla@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1229299/
  Lore link: https://lore.kernel.org/r/20261202102136.2959764-1-sudeep.holla@kernel.org

Patch: [GIT,PULL] Amlogic drivers updates for v7.5
  Submitter: Neil Armstrong <neil.armstrong@linaro.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1231700/
  Lore link: https://lore.kernel.org/r/beb42add-31de-4391-8a3c-572576942979@linaro.org

Patch: None
  Submitter: Conor Dooley <conor@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1239137/
  Lore link: https://lore.kernel.org/r/20261210-tusk-lifter-a0e659c563bf@spud

Patch: [GIT,PULL] arm64: AMD/Xilinx SOC changes for v7.5
  Submitter: Michal Simek <monstr@monstr.eu>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1234599/
  Lore link: https://lore.kernel.org/r/CAHTX3dJ=XT=G50wTq2J8HW4nXUS2SyRmSVApPxw0QfSuLy+SRQ@mail.gmail.com

Series: [GIT,PULL,1/5] Broadcom defconfig changes for 7.5
  Submitter: Florian Fainelli <florian.fainelli@broadcom.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1239160/
  Lore link: https://lore.kernel.org/r/20261210235020.1277655-1-florian.fainelli@broadcom.com
    Patches: [GIT,PULL,1/5] Broadcom defconfig changes for 7.5

Patch: [GIT,PULL] Apple SoC driver changes for v7.5
  Submitter: Sven Peter <sven@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1234955/
  Lore link: https://lore.kernel.org/r/20261207211537.42352-1-sven@kernel.org

Patch: [GIT,PULL] soc: drivers: OMAP updates for v7.5
  Submitter: Kevin Hilman <khilman@baylibre.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1234910/
  Lore link: https://lore.kernel.org/r/7hzeugn927.fsf@baylibre.com

Patch: [GIT,PULL] aspeed: First batch of driver changes for v7.5
  Submitter: Andrew Jeffery <andrew@codeconstruct.com.au>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240791/
  Lore link: https://lore.kernel.org/r/08cf881529c9edc4797efac85cc5f627b7894ef1.camel@codeconstruct.com.au


Total patches: 25

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



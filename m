Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677210;
	b=qz6eT5sk8HOt1lR/QczEdup4IY4cJqr6pIsciQ2cAKuRKibJ8aIkL7apMRmjeW2A4cZa
	 39SNo3FwA/s47tSA9JrvuoT21uZ7JcPLFN+lt9nxEszDnZbZ2miaVCBM5h+BOy+arsEub
	 fuDTJaiJgFGRVfyCFTJ+u7PxojekMIqLMXipTfiidRHGYcEXLRKTMDJM0KfYL5ZAOdGkp
	 jmstEValWTrNB3FgNeH9xOetklNVQQ5RtPNiFOB9I/IN7x1sCE170D79xBcjuHYnfDDa9
	 iB3hSNMbyB+jCMmY0e1zAYJXop0+vnKw5dxM3f883QFf+9qwZkIx2LBPF1EVta2HIXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677210;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 To:Cc;
	bh=bCxIOKwYtU3K/eH7QXLrZwZRznZy38ZuCsRIuPRDW70=;
	b=wISNRgDyt3fUlByueYXwUVt/gkGhsjpE6ILFnhi8T2wceUL7k0lUCcbNf2z1qDI+B5fF
	 +wyzouvuKLyuP5+vQNcv6xrhxMJr6CjYE1XDp/p7Xv2mHa0O47mo9CAiXUELQLX5P/TQh
	 13Gh+oKf19crp+ptHg8b/eXYKEthoSL4ovVg8ZAHeMyme1t+IQXGgk11mz9Gi1EF8/GYR
	 Mrb3mdoLuvw62+TTRfTR/sp1evLjzkZsEWaEKxznK4loczQBVJXV3Z1889xyT+kugSJhT
	 VZrWYwI1bCcDF4Hnk9jzR3K4N/aqmdkM+KnpqMfzlJblzfU+RE2UxcJdHOmxZHy++Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcWW3+MQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C905606A68B
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcWW3+MQ
Received: by smtp.kernel.org (Postfix)
	id 7E97C1F00A14; Mon,  7 Dec 2026 21:00:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 677EF1F00A07
	for <soc@kernel.org>; Mon,  7 Dec 2026 21:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677210;
	bh=bCxIOKwYtU3K/eH7QXLrZwZRznZy38ZuCsRIuPRDW70=;
	h=Subject:From:Date:To:Cc;
	b=FcWW3+MQkWwVT6qOVkRRnFrCjugq0KPbLonBTVNhEqAUi0JaO2f8nIuxm81zrQTI9
	 AqWx1R26T2tSV5T7ePFv0ADxJ3eiq73L95EHBSsarvu/McTb4IWd7GHHbr6iQF/BEr
	 L+679Ixh52LuT1ttOH94BoG6ukGnMzCdaLaGRKA5/kByUMwsSo37xm83zXryF7+w/x
	 ZCChUHAhdIjZVHGqU0XkBGWbNvrAYvMygxPtpLWkoWO7p85HezuMqkB/cekn8FGWWV
	 Iy/mPf435j/4jPNYtD6rzoggF7OmWzw4CmdB+HjjK0PRX0bigLT64uRA8SpCCrXpUM
	 lkqzCJkCAWauA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59E17380044D;
	Mon,  7 Dec 2026 21:00:10 +0000 (UTC)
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
 <179667720884.252489.18424793282774478324.git-patchwork-summary@kernel.org>
Date: Mon, 07 Dec 2026 21:00:08 +0000
To: soc@kernel.org
Cc: soc@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
soc/soc.git (arm/fixes):

Patch: [GIT,PULL] QTEE fix for v7.4
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1224317/
  Lore link: https://lore.kernel.org/r/20261127104759.GA2747365@rayden

Patch: [GIT,PULL] Qualcomm Arm64 DeviceTree fixes for v7.4
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1223663/
  Lore link: https://lore.kernel.org/r/20261126193202.6214-1-andersson@kernel.org

Patch: [GIT,PULL] Qualcomm driver fixes for v7.4
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1223657/
  Lore link: https://lore.kernel.org/r/20261126192334.5073-1-andersson@kernel.org

Patch: [GIT,PULL] TEE fix4 for v7.4
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230319/
  Lore link: https://lore.kernel.org/r/20261203083447.GA135282@rayden

Patch: pinctrl: spear: replace GPLv2 license headers with SPDX-License-Identifier
  Submitter: Ethan Nelson-Moore <enelsonmoore@gmail.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1233644/
  Lore link: https://lore.kernel.org/r/20261206214649.216303-1-enelsonmoore@gmail.com

Patch: [GIT,PULL] OP-TEE fix for v7.4
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230346/
  Lore link: https://lore.kernel.org/r/20261203084741.GA136796@rayden

Patch: [GIT,PULL] TEE fix2 for v7.4
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230282/
  Lore link: https://lore.kernel.org/r/20261203075108.GA132277@rayden

Patch: [GIT,PULL] TEE fix3 for v7.4
  Submitter: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230286/
  Lore link: https://lore.kernel.org/r/20261203075722.GA132907@rayden

Series: [GIT,PULL,1/2] soc/tegra: Fixes for v7.4
  Submitter: Thierry Reding <thierry.reding@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1234365/
  Lore link: https://lore.kernel.org/r/20261207130458.1402943-1-thierry.reding@kernel.org
    Patches: [GIT,PULL,1/2] soc/tegra: Fixes for v7.4
             [GIT,PULL,2/2] arm64: tegra: Fixes for v7.4


Total patches: 10

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



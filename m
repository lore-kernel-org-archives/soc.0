Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438696;
	b=mbQzUm91a8Y7bK16uz3c1yuDAlUu1VHqlymAlXGk6uSBH0onXvyi51ctlD3CfCEvOHAB
	 yvMjDLvCwPQlo5NMGuS2gKEtMOR3Q3WqvNxptlYORAW2Z2V+9rwGprFpaReo0nqaGGYBm
	 YBqyliX4E4lajfR418EzBkvBd1buSE95uM0YsaGTXbsuw3aqUML5YcMbLQ6cKZWQrPUbf
	 2R0kwilSzYCz2kvSRwRd93bpJzTpSQjJNpPukorPvKVDtb1ZPoyIoToEJnE+Ltp72t3Du
	 SAYEvZ5imU26beF7NKNNI2iUWt52xnn+tH/p544da5sT7s9LqfpqKmox8IVLyHGMYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438696;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=QvluEoaQ7oE9CRE8+SBRILCWPnRxqVSQU7pptKDm/AM=;
	b=bvcoMK7GQjQImFGBCkPs00P3km55QYXhs0pJ/sbPeX3zg1TkBeAOImDP0ggREq3zUB6q
	 zVgzfEGaDfp5HbPzQ/2cq7ULX5avzXmPy6m3NEH3Kc5yd0QpP980zv9xjLBrw6+ES7tFM
	 fdukYyRtNv/gLmmn5hkcncBEguZvHgUwg007w6rKh2qdtxGGM8+Ap97lRjrUAWvv6lS+k
	 TD4hF0VZdbdpCLcymDcskTJiV/GQG3jF8lm9uXZ5kxY1L3Fsxhg0Iq+HEykDXdim7dpqW
	 C2gGKpzIFNGqgOqx6xkwsNkmw8Mpy8Nr85wiYo9LN+XxmqXDYYV4koh0tLIaHsVKPlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PY/BNrXB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69249606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PY/BNrXB
Received: by smtp.kernel.org (Postfix)
	id 3F5AB1F01562; Wed, 16 Dec 2026 16:31:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285DE1F00936;
	Wed, 16 Dec 2026 16:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438696;
	bh=QvluEoaQ7oE9CRE8+SBRILCWPnRxqVSQU7pptKDm/AM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PY/BNrXBAJeC1I8+vpyM8D1luaLFNtRdIwSd03JJreP+TBUVKEGvLR53L840s+GRQ
	 NB34ZVmzqHHo7ST1CM/H3goCN0gyFcHDb1mazDvesGw1ndBAcAlx3RWu/EZx2GSbLb
	 4HqOtkEmIbN8M7s1QNCk79kfo03rKRx5H6e1MxDI1CcgoATav+0q5anuLEQgHFlKWm
	 zGKxtI+hXdIpgOgY8hiKdIWNfp3T3vBV/jrBOCh2mH4d5DPIaDgGKIvHSfzd5s/AM0
	 EsiYD5WPc+OoSyoM+3Ad/g2cG+pXc9wEgvSH7CuzIkJClNyHrrJpMcI4mYxtcloEIq
	 j5c/JBMRtGpUA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA483808236;
	Wed, 16 Dec 2026 16:31:36 +0000 (UTC)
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
Subject: Re: [GIT PULL] More Qualcomm Arm64 DeviceTree updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743869464.1764740.15917799404891058570.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:34 +0000
References: <20261214222347.1457734-1-andersson@kernel.org>
In-Reply-To: <20261214222347.1457734-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon, 14 Dec 2026 16:23:45 -0600 you wrote:
> I know we're getting close to v7.5 merge window, hoping you can consider taking
> this (and the following two PRs) for v7.5 as well. If not, I'll rebase them on
> the upcoming -rc1.
> 
> Happy holidays,
> Bjorn
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] More Qualcomm Arm64 DeviceTree updates for v7.5
    https://git.kernel.org/soc/soc/c/91cf133e94fa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



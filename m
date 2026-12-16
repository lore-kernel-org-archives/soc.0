Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430806;
	b=h+eOepGtF8R6hLu6mgkC2XW+VrMqR27ROqs3jHBInBzIPnTJHfKgfCCgCxhbY+0pZw3A
	 pbYvhHUG3aEOMKbdaNuPsxZv0081sXbwRHZhegmf8oar8kEVQUOlGevoTRdlbXjGsWrTA
	 KBng2wADPmmzlF1KBfcNk5Bb+Oi84HptxK2ldymzNF3GcmGKZNL5o5ZbFNbiJL0t3Pe/6
	 d1r9Tci//WsXp5UYS7BOrSI26/tKO225bbiQJu91fcuM+Aj3GiCyB5oJBevZxqe+76T0G
	 wzeD1z2ooxORyVbLUJPTkvpiPZ8y1MGw19D0u5G/jm6pv0wU6ifSWbx1642P77nqkAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430806;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=W4qomo+31kl0xF3S+x1S+95BxPYWPniu18fgij3HaLE=;
	b=0n358AfG1B3Zo2/lRvMU6lD5sSet6hmm0IrlpXwNXrpsp5emdfWRYCbkC7MTHsX9UrsC
	 IEPzvAzULpuSeqrr5rArbMi++clKnmGXCOCYKO78XJSihSBdSYdzgq1yndTFpX7hS4vxz
	 3TU5Va6LaRzjmV6Ge4hOEqiisejXktJqvjz7EQBaFXRWf8L3BHi85AXLmIPYOQmgbeByI
	 5tTDOwC/e3hj7gq/MXDOCHxGM8YnxTM/7/HvHU3XwH+XeQ4RTqQj8bNe3l9CeV0E9y4rh
	 f5jlSa8WTy50GEu5SSFfNammiQwbBfluYNUofBqoIbV2BIp+uaDnJHgNHqFSi5ePkBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSU48q1y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261BF606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 14:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSU48q1y
Received: by smtp.kernel.org (Postfix)
	id BAABC1F01565; Wed, 16 Dec 2026 14:20:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A34DB1F01562;
	Wed, 16 Dec 2026 14:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430805;
	bh=W4qomo+31kl0xF3S+x1S+95BxPYWPniu18fgij3HaLE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OSU48q1y968QHJ0C6KgSRuRAFgswh+ov2quwhKBx96PuEwK69KAAmDKR1qel5m+tJ
	 f4++zjEPygwT32fJoVPq5Y1zyrpV4ZXOTsxgS9qs+lnSji4EmjGHYb4BRrF4/w/HFo
	 yzM/f5NsjxIU13WtWyRXl4Bfa+JdcSw13Cszd0p2axwFvvP/8WPPCp3rNgTpYseIl0
	 Su7+cEdnw7Szg1execbd1Ew9c/sflZAWpqw+S6m9kA5M/nh2akJnvl1JeeX+ZIlTba
	 qG1ysR1A3D2mCO/iI5B/0gxfCTz/xP8smqgjcjKRoTrU0ZXT8nMXTI+GqgRcQThjIq
	 /y9X0P5vu6hnw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B47392EE0D;
	Wed, 16 Dec 2026 14:20:05 +0000 (UTC)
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
Subject: Re: [GIT PULL] One more Arm64 DeviceTree fix for 7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743080434.1194160.4556102288302273728.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 14:20:04 +0000
References: <20261211033918.825137-1-andersson@kernel.org>
In-Reply-To: <20261211033918.825137-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 21:39:17 -0600 you wrote:
> The following changes since commit 67b58fac77db8d2653e53266f62964cba96397fb:
> 
>   arm64: dts: qcom: ipq6018: Drop undocumented 'qcom,ipq6018-wcss-pil' (2026-11-07 18:49:24 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-fixes-for-7.4-2
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] One more Arm64 DeviceTree fix for 7.4
    https://git.kernel.org/soc/soc/c/c5b326c93820

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438726;
	b=tx7kk5cFnTnPkylifssCuKI2s9LSs1J+ZUJ2vZzd1JUKjcSvMl40NANJcygUBxEkVE17
	 KlbPWqLWFdcxScqrWAv59d4Mc0fpyQWSc2oijw9kshQtbrzCO85+cN1P1JIAsgob233fS
	 Ay2ISMV5gPGp+9UavjQdPqXmSjJWbKCfKualvjUtsvXXH+IhOFS/fQZsdS73IftcZXKWa
	 5JVadg8K1Tw8AWtGZl4iwDw5iAIQ4kjy+VCwyO8TmNEAezvIYrMc1AALVi3nHt6/MN8Ez
	 sNYR5hBGEcL7REk1F3QBwe8kk+qVzCt6BGYqoL3VAEpqEArum6nnLLrUxtkDa+D4bWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438726;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=djDeE6d3yVR9ImnUn/ZdcmupJm3rGTH+hmUUYHI3N0I=;
	b=cwzoa6o8UarqGbIwT6rMKGqFV1OMqKfq659v2itYlAKA3IdZM8sF/snl931X0te93YYj
	 3c9J02CngD3mVqMHpR7Z//S12+3qlP8qNbcDBtNKBPrDuQqNWlHpfEfGvFY+w6ptLVSAk
	 yzYzztYlak9hTZa0uDjhEv9GuWS/xKz7LvIDXHNIzMi2vTVN9y2sNs4+yTCI2YvoWEgRn
	 OlSkYvx1AbX8LeHY4Tfg5f5H623N0caXWZS0Ss1AAJxvlwVxCjvuEsO/rp4DdgAlhCOeI
	 ouE42TwsiFPk8TCA71hVH7AFNBsG53MlXbbWua2mVZ8SkQMG2M0P9kzqs0GrsHy3n0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfVMJpGa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494D0606A320
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfVMJpGa
Received: by smtp.kernel.org (Postfix)
	id 3BB561F01565; Wed, 16 Dec 2026 16:32:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2520C1F01562;
	Wed, 16 Dec 2026 16:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438726;
	bh=djDeE6d3yVR9ImnUn/ZdcmupJm3rGTH+hmUUYHI3N0I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PfVMJpGaR+07CTqqkmECov/djS2hzuxP0JPSczlv5QZ9WTQ1r+oNllu5Hy5WkPNEV
	 fLHvnpKVC/B04/gWjYVZWH0fEPMQV3PwN5/sG2xHo/GkDcv1yJl9lnl3SHnbV/EuOo
	 EplHQ1ELADsZ8sN17hB7dt0RXvqitVZR8B0JvJGutamDDWmMHuH6JUE78yz+OxUiF+
	 Iw1iXwsTYztLglC2jGS8pRTXI8YcMOgYGvCWXLGGjkQ3XFEUjWZEJqy4ne8xklSMPo
	 qHfLuvB9cVsJ6hb19usvMRDTwGlfauYaaM22TX67Jq/YjIbSM0VyH0Z8LA+Y/AVUXp
	 5gNXI8AtoanvA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9A53808236;
	Wed, 16 Dec 2026 16:32:06 +0000 (UTC)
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
Subject: Re: [GIT PULL] RISC-V Tenstorrent devicetree changes for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743872464.1764740.13747393156938318295.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:32:04 +0000
References: <axFHwSsA1y9iZ_Dy@thelio>
In-Reply-To: <axFHwSsA1y9iZ_Dy@thelio>
To: Drew Fustini <fustini@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 3 Dec 2026 02:43:13 -0800 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/tenstorrent/linux.git tags/tenstorrent-dt-for-v7.5
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] RISC-V Tenstorrent devicetree changes for v7.5
    https://git.kernel.org/soc/soc/c/f6039ad549bb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



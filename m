Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529838;
	b=oUWB5vIuVTA260IxhAtSWcixA+WboSQzSaEMjymZ9uTt/2S/x1lG0dU7cATy7O7SsI0a
	 +n7DLHEePUdeHoZjXKWX6MWT8qI0ObVuMF2heDRki6vPjGDVHS1CY6hk+ZobwqZwu1ukA
	 yKoBaaGXbQFc6GlvUn0t+TsyVWFv1nUEuiSompucqD6f/kl2WrAvjpaHMzjdJ2JnuIOcy
	 gwkbRLEarDYoNuzWC7X6bMSnS45LjMgPCZd/RWwN0l7ioDIl97ziuuKhQuYF1TVq4rz1R
	 yYz4zbTwThsusU7ncJuJykLT5/wNXw3Kei2IvFIKiFOxSE/WHa5oMAcYkURZrguqtmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529838;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=pYjti5VytVcYLlDzxxlkRcdVbvhMSInDSMbqwuM7VbQ=;
	b=mIvUhvvJp8RqlBuOcEayDGzYi0dkaBPT+wlYsP5CBrVncHoKJRgFKuOOjJIVklFmtbQ6
	 EZmddOZvS2QFNeypZ57hFm9TJHIVVVOdXRpWndHAKkwZbnCJVH7HkTvlKwuUgE7gfDlAT
	 Ejqckh/DFibYjIhIWOi6Xc26+XF5VrxseHubMmRGeG3aGPvKA9qC715K803qjVk33db3z
	 3Jjnjt1o74J1nfnkc0VuYXaJM5L56pwz5cyK9QG+oEbItoNemnVouhEBmSL0CaG6g5P0F
	 VJWxp4JkEl3e1BBbQidaX+isDJPdsSYHN9wnNHw33lMdmLEVGg5OPwVWByydvAtcwQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTZrW5uq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4AD606A31D
	for <soc@lists.linux.dev>; Thu, 17 Dec 2026 17:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTZrW5uq
Received: by smtp.kernel.org (Postfix)
	id 8DF7F1F000DE; Thu, 17 Dec 2026 17:50:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77CA01F000DA;
	Thu, 17 Dec 2026 17:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529838;
	bh=pYjti5VytVcYLlDzxxlkRcdVbvhMSInDSMbqwuM7VbQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UTZrW5uqxc75+PKj6SMzlKUPyVcXu2AfvqGslKmTX8eCCqphfFEZx448gR43K0i2I
	 QI2Gn/PkgXTdGHKkqP269YnsH25MfPySy+6NczAXWo/k54C0uxExSO/Jna90rZZ9gh
	 mFru4HspULvR1ZoWv6YySkogUOfW3mIPPOdmREbOAAMecBcx/4Gtlf92muqbEAX6bt
	 FTsgTHU929qPXsOWAkXmonW4h7Y8osC1L/e4apdtEy3qmdbGUKk4z2OoYFYIBjzCpb
	 4XO9h/KEZYakTIlYXfLozQ809x5Iqmo4AAR0gPThL3S4nEyKaM1PR7brxN8DmS+x/j
	 O+BC9LB7P3kmg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB72380823D;
	Thu, 17 Dec 2026 17:50:38 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/5] Broadcom defconfig changes for 7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179752983699.594610.16384064472934052566.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 17:50:36 +0000
References: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
In-Reply-To: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 15:50:16 -0800 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/defconfig
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/5] Broadcom defconfig changes for 7.5
    (no matching commit)
  - [GIT,PULL,2/5] Broadcom devicetree changes for 7.5
    https://git.kernel.org/soc/soc/c/de65d93b1c3b
  - [GIT,PULL,3/5] Broadcom devicetree-arm64 changes for 7.5
    https://git.kernel.org/soc/soc/c/c6494d79825d
  - [GIT,PULL,4/5] Broadcom drivers changes for 7.5
    https://git.kernel.org/soc/soc/c/68ab942374ed
  - [GIT,PULL,5/5] Broadcom soc changes for 7.5
    https://git.kernel.org/soc/soc/c/e1e83c74d831

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



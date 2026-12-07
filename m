Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677233;
	b=s1pttSJ2h/1OO6E4IzfRM5Yv2GLuMdB4gcGS67rLjo3X/U3es0ZU940O+cS5Yuvg5Kep
	 fO7pYvL6ZmAXsb8/EBpUP7XBm8Hkg9wA6Uw9jj5EvnNiNwW/hvUp9exlC3PjzqwAZZZvN
	 AQ0DBI0rKpuqgXftN+TBz+DLBoaqa/2UraagqxWqHoJJlU+Lef8pxe0R6XiUi4jRT4iql
	 1R71C7VzXWdwwW/Mpq20x/NB+V6/7yLgq/2ykwAi0G03WvJKC1sSpn6DRvvHHBIJbDe8E
	 q5jyqaNzDC7uZDhdSulw1PC6e4Hfu6BLp0vgQnxOeuRQoDbt+Bk3cIlJDVUzlq4Gd7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677233;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=fUCSZdv/+SpqvlLWj30bfgkxKcDy/Jyxzq6W2aq/I2I=;
	b=0c0+fCZwkjn5QVPpNJRstyTs3ZCTdpJCKjFYAKPwbe21nDNjYwEorjI/kjmBFaF5o4C8
	 S2apP5oCrFKn2GqhQtgkgczt1nEglOL+i283LHAs15/Ti0NW4TbF/eaM6XGO8n9wv9+fW
	 IbdKZQPhpr2cklqGCsRAfogt+3vKzLRtWstptHVtk9FxXeeD/q2W2PmBBBPxS0dOeDBuG
	 ejYw/7EHzrw86e+o4eyAxtUnm9wMm1l7kD4ZwHevd3Y6yv9/pIF019lHtsJNFXeP6WYdq
	 B6gTolQ49TmSWwPPscaLc3+Iue6Aq92Q6j+aJTXq7WWwwMRkWc+TNHBQSZZYox7JIeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NO0UYlT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C493B606A31D
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NO0UYlT6
Received: by smtp.kernel.org (Postfix)
	id B83E91F0093B; Mon,  7 Dec 2026 21:00:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A20181F00936;
	Mon,  7 Dec 2026 21:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677233;
	bh=fUCSZdv/+SpqvlLWj30bfgkxKcDy/Jyxzq6W2aq/I2I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NO0UYlT6/It3PoDfXCMc9zMk1QY8hc4mZSf4soW/ze4Sf0vB5bZ6lXKg/Jt8jDguz
	 o9PrPfXfojO6+2WSwwt+AWozqIpyrxqkpHmo5IencfOPQL+jRTX6H8X5yOEh9/ZzNc
	 f8oCXBPerDjfHrOAKSjLN2HwJlTGkvZxjn4iFquQsc0dmzG+7VNjQN8J1+6EGKUZET
	 ZKXvMTgYu+IUibM1lq30beSEIFKqQotYoxLBba40t9UMMubhOJ/YZEySMoxtX5EF3K
	 WYLliZ9THcosfgR/1dlNfU5RPzpbHUCRW+RiU9QW8fKgbxmZKxOuQTxTiC06LchFei
	 r3lCrkcAXY3Uw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A37380044D;
	Mon,  7 Dec 2026 21:00:33 +0000 (UTC)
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
Subject: Re: [GIT PULL] Qualcomm driver fixes for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667723214.252489.11000154486294537361.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:32 +0000
References: <20261126192334.5073-1-andersson@kernel.org>
In-Reply-To: <20261126192334.5073-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 26 Nov 2026 20:23:33 +0100 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-drivers-fixes-for-7.4
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Qualcomm driver fixes for v7.4
    https://git.kernel.org/soc/soc/c/0f33b455ba8b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



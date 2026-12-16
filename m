Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435023;
	b=ygcSSqBROMcJ5bHP3gfF6OuUMSDq3eHrw8328FQdwfKJ0UPhYy0IJ2j9khBz78zY9l5l
	 WWAeZq7z//8yYCcbR7iNx5Tpl2IK9G07TaWVzRwIi0vH+UiU4gbVVPrFPUjyu8BIIZEzw
	 41udbuUU1Y5kTAuEhzs4dzcSxkvXyxrJ4x7EML+mKroYHFMwY/rNe8u+kjRHN756wqwjF
	 4ivj1cmnvrUtCt4ZJfuX+iX1wFJ2vmDANiCMFC3u6vEXTbY6Ib7nEhzQlZOBwKdEEg9Vv
	 gdhghdKpoOBXL1h+O984g2gWogfJ9ZiSbXN1yyeq5lKuCK+zaXY/+oznJBEouXzWopA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435023;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=XbBEu/2Ch38c6FeVL06rYlDiq+rjrxUKV69mujIwV4c=;
	b=a4iM96hoPKeK/Uvx1+YecpFEsVLWchpip3c1fPwIU3AaD82jXS3BiBguvkkNYc6NgL+C
	 QDcvtKsfURg6+yHhSO/Xcp7PYT+H30FTMbZFBhN3fEZNlDsgsTN1gQKtkuAhxxsdua3+x
	 sftqqcxYa7hT504k7P0nVpgKOezTsNZ78y5tMy2AQyNoABG1Ru6ZhEM0PdOzE+q8eoNiQ
	 jvV5HhiNlR6EGCDdN8N14b623OyIZhvMx+lIO0iZvd36a6sqrdypCeN9xe2kt81Uf7j78
	 GSR2zUK0jTn2fEktUU/dz70J3FxIyzSz1KIFNYvwXcr9tIX0RyT5DulyPtPt4WUI7fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMGaR2D4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6B7606A32D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMGaR2D4
Received: by smtp.kernel.org (Postfix)
	id BB6B21F0156C; Wed, 16 Dec 2026 15:30:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3D841F01566;
	Wed, 16 Dec 2026 15:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435023;
	bh=XbBEu/2Ch38c6FeVL06rYlDiq+rjrxUKV69mujIwV4c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gMGaR2D4r0GFCcI6kYP+bcuqgdj5eXq0vvs7DeU4H2tG2oszYNjZa4tF7pMvEr2zV
	 9Fzw5WOLzlfwyPZ+iLM7KJflyBa6iESTxNN2I0tMiyHDEgo2NOQvrXlTTn4IkZdsTn
	 A8UfbK7MuqXO4BSNMzTUxHEIs8O6PvgYV0TaDwQAFIYEIOqitABnpaZCUtDMcxZXGK
	 mO/0YakMAX1LktL+U5cxHiL1IruI6e1UXK+i8iOi6dHArZRLUsh1xAfenTRTmfNiF8
	 UkzzEDmCVlHnJ5Btdra1qpJaJ7XaeGB05I4lnE13s2srOU57V13RkTocJe57S7W4DS
	 zM0aFY4OSCfuw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A153808236;
	Wed, 16 Dec 2026 15:30:23 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/7] dt-bindings: Changes for v7.5-rc1
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743502214.1240647.1558093835216995035.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:22 +0000
References: <20261207131120.1407443-1-thierry.reding@kernel.org>
In-Reply-To: <20261207131120.1407443-1-thierry.reding@kernel.org>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon,  7 Dec 2026 14:11:12 +0100 you wrote:
> From: Thierry Reding <thierry.reding@gmail.com>
> 
> Hi ARM SoC maintainers,
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/7] dt-bindings: Changes for v7.5-rc1
    (no matching commit)
  - [GIT,PULL,2/7] ARM: tegra: Core changes for v7.5-rc1
    https://git.kernel.org/soc/soc/c/6104f90e6416
  - [GIT,PULL,3/7] soc/tegra: Changes for v7.5-rc1
    https://git.kernel.org/soc/soc/c/6e76dfb2759b
  - [GIT,PULL,4/7] firmware: tegra: Changes for v7.5-rc1
    https://git.kernel.org/soc/soc/c/1e64172b0b6e
  - [GIT,PULL,5/7] ARM: tegra: Device tree changes for v7.5-rc1
    (no matching commit)
  - [GIT,PULL,6/7] arm64: tegra: Changes for v7.5-rc1
    (no matching commit)
  - [GIT,PULL,7/7] arm64: tegra: Default configuration changes for v7.5-rc1
    https://git.kernel.org/soc/soc/c/ed3b82ee60fa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



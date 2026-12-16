Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435038;
	b=TPo80KP69B0PJPmnHYpIDsBQ9RzJXS/5d+49Q4bhI6jTPVpcw6AfbAWahdwAKpYN/5WE
	 LO5MjG+WkQ+p1A5++PDGchk5oU3YZCMAhYmDwFzUrN4UKzUs8BDFxvZr6Zj5+PrJ13g7G
	 i1perfgHcoo4p3O3HFSyIB7nGqFJn51fYTD4FZvvOFe2obWNeJAjfSKxj1e0WhwRETGMI
	 Aoqbgh6xrE6wVK3ZocY+WeW8O5wBHIDqhixB01sQCNakwdJpfJmocxPU/rQUZz7WO+BGR
	 I9rqWtC1MTUz9aHZQ2Y8xlSBa0VoI9LMfnbO3OuuwcTjaM3Q2QJV4aY9WaKxTM7e3SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435038;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=fzFHlE9f0c58LhuNBMftXBjbwbDd4kQzIh8EOBMa8zM=;
	b=TOr2GD3K5vkCWK4O07+CuJ2NiEA4YJnI57NaVt46mTuVYP9SMK8YAiPe9RBMV+mZwfkB
	 bUiOEBkvYzFgfpBnWY1+ZjLUl2CxEg4XWijOfN5fl2BIutqZAB+9bH+3C+VC7rZ+s9TUJ
	 g6BiKZAuF1SGJIaDh8jL3C4j2yTNUF4z95P/C3FrWojevPWVX44lO5D/IJB0ebcD5MiNZ
	 l++9dfIsblyGLE9xCfxGDHLi67Hm3/4j4Qm63gM3l9Bmbm3//0nBs0GSUaJ3bHcnyFzi+
	 qRyu/97lJhZD8tHViYQu/a3+CXEnE93ypdWmg9CU40L6HdJOxwXvcxKPg7JpBNO/+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PnMe4/K5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB849606A331
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnMe4/K5
Received: by smtp.kernel.org (Postfix)
	id BCCD41F01570; Wed, 16 Dec 2026 15:30:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5CA11F01565;
	Wed, 16 Dec 2026 15:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435038;
	bh=fzFHlE9f0c58LhuNBMftXBjbwbDd4kQzIh8EOBMa8zM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PnMe4/K5OP1BB8n7wj3cJYPtI1x3+bNj6H46dZ5llmQD37KcgPZqCXuSKtsZmXnld
	 +QhUFzol/19EZkGnbzbj8fL95lSJbHTSvEwrw4efOmRnHt0Xd3RUuANHhjB1SAmsvY
	 6o3HIPHG/thlif9pf0KA7CUfNXJ3IwqWMMOzpl98ezyqvR3DYdaFinhUmVfwp4zwNy
	 BRiz4xKZ5Fbf959pTbb4Kl6x4zceT45Hs55QRHlh4AKOPxBFFpkW1mXLYy79kuFxPe
	 4W2b6tV9l3XVRkWsMTM7dBO9tUASVkOggwX7pk4xWAa8Ixn5mQN9EKpO6Cc/QxcEwR
	 jfgLyE3W9enLg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A473808236;
	Wed, 16 Dec 2026 15:30:38 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/5?] RISC-V soc fixes for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743503714.1240647.5480158352106505533.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:37 +0000
References: <20261210-skillful-opt-ab6b1eb1680b@spud>
In-Reply-To: <20261210-skillful-opt-ab6b1eb1680b@spud>
To: Conor Dooley <conor@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 23:09:25 +0000 you wrote:
> Hey folks,
> 
> This is basically a fixes PR that never got sent because I never got a fix
> that I deemed required sending the PR post-haste, and can be merged as a
> normal part of the merge window.
> 
> Cheers,
> Conor.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/5?] RISC-V soc fixes for v7.5
    https://git.kernel.org/soc/soc/c/c5d890fb20e8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



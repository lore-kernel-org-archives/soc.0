Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435049;
	b=TlwF1LdrmplnDjuw4V0n0dkzhpmEjIMBI2hq89dYNuniVZs4a9gldK4khZdVcoiJpPWM
	 84Fv10vwlP/+B2yRIse9GtqnDKNW43BHBlBc2W1m8IvsZauba6QljLTWoXwIVdAtidCxO
	 f0/TK3nHKGk4nAgzDBLBvXkvcb4bzB6UZj2/oBhcJaEm9Ku/H3RXN8sXxjKXzVpoYWw3y
	 hMYEiwv2HoPq5B5NXOsqVySxSGX6gpvYuUexyIpWTFm8Wm6RP4qKTc361KJuk5YghdBBF
	 HR5pUltWl2RJFoyN8khi+PxS2KwbOmPjM5K3fD00LLcX2xh6Vj6oXPfWT+teIMG09OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435049;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=ueI7+JRSG0lb0Az7VONzPlqaJlVhf626NqJDjzoTerE=;
	b=NmfZ2lPKvu1OO5uJFtCLMPp875jYD+VVNqCEOa85uInyzMQvdajg9Yz78qWKeTFwV4xA
	 wp8ACtrND/84jYkxDDDeOreZxrTttHkY/H+5ShLbZoU9awtPzzeAJHi4uA4sHBZhC8erJ
	 cMxwWNATn4Rk4lvkjQA10gflpNMZKGFy+zdyg/gksDzWIn2iivLBT4zYraVML2TReRvnR
	 677J377lw5LtdMTiJB7QvC85lvD76AlhG5Br6Y16qNVf/8cX8xF0cOFKgglV1raudiCJG
	 lMavlqh1b4tGtVCOPbcNacsVfWth3jpRPvVy6U6ISqbw991HbTg3oaBOi4K/qusuxTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPQnAu4p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C74606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPQnAu4p
Received: by smtp.kernel.org (Postfix)
	id B7BA31F01565; Wed, 16 Dec 2026 15:30:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7281F01562;
	Wed, 16 Dec 2026 15:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435049;
	bh=ueI7+JRSG0lb0Az7VONzPlqaJlVhf626NqJDjzoTerE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mPQnAu4pjOMqbjp+MD2s/RaY0wizNnJTa2ppv072Df8oD1S4eLTw9EAX+GIKU9icQ
	 XMYzSgM5GzNZ8c/fnyoNrFP2FdBWB/qMkCesUjLK9FgcWzv5WjNXXXSoqeXxRVGMja
	 6cA/c+CzwJ7o2be/R4AQIcgrlFMkTcH3ocrOhL3arITygRjB1e9sPMyzsuTzpK1CEu
	 HWSTX1xih8lNAPpgCehl3uteI2liOFq/4Gdkfc0DF76cSRGysp+afOmNtepgA9IaiP
	 QtF/h54QgTD20Ar7ZwZi25TGKwaAeU8A4PPNJ4FYFLwf6zdwgXS6WytxANyo+gDXly
	 IXvD7hzEK9SBA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 969403808236;
	Wed, 16 Dec 2026 15:30:49 +0000 (UTC)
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
Subject: Re: [GIT PULL] aspeed: First batch of driver changes for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743504824.1240647.2905874128350492684.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:48 +0000
References: 
 <08cf881529c9edc4797efac85cc5f627b7894ef1.camel@codeconstruct.com.au>
In-Reply-To: 
 <08cf881529c9edc4797efac85cc5f627b7894ef1.camel@codeconstruct.com.au>
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Sat, 12 Dec 2026 17:22:03 +1030 you wrote:
> Hello SoC maintainers,
> 
> A small one this time for the ASPEED SoC drivers.
> 
> Please pull.
> 
> Andrew
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] aspeed: First batch of driver changes for v7.5
    https://git.kernel.org/soc/soc/c/4e97242ce674

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



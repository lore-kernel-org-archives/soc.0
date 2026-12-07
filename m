Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677223;
	b=VeZiH67JULk6SZNZuUnkyqCF3seB0Z2lCXaS+VHUndUlmGw8zXfFLLC3NGdf5WkGTt4J
	 SBdGdT7uHL7tbXTkhrbX8Og60QPqQ0KicuxDBf9BOuDM4KsjQG4h2mNIvX2sKx1WVo6zg
	 sU9+Ywd+WXp1erHR6vOdvHAZjTwZJJvvLIgaijAfsAKUEXJMOGZ8OhkL/7TnHxt5/V0sL
	 rGyur9HsG9aPH8U/hgcejkdtrLWPCUrZRjvhMFFJDyLAz8HggvvU+N5iWlSEs68Tz20Be
	 E+6TGVdE3VyX+ztA9/X3pBvkoHXR1KUQe0IzfOgyv4SbYDi1XKFeO8ySB3gAUiocDLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677223;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=OGHLPO6jcr4vww0On7fKGEU28CzdFFiHE7RzpRJWdmg=;
	b=NjAxZrStDIt+vV9EgYaTqAxEZ1pwup4uI9+bDT51yfCOHIpjm1+HNWaEM//GJN0dxoxD
	 obipbOk/bYzJGpfNgfzDMaiwj4g3ErwFnxB284yaXm4+Gk0zGLs90I1dk0/CEJXKlol/H
	 PdkOKKeX4UyhE+bAKruyPZFGkWkvgxP4BjX9nMrAwiSOV5P4eyOqnnK5moemvFJnLJ/NQ
	 lZVFPm0+8DiUwDWMIAlePFOGe42uX3Rp/aCZGpBau/na6TH7mp62ITxhgEJpGkpQOGNDj
	 cwAQg+FjAITI78ybf7mIafbCRDCgUyGeJEk3svrKtbDeLkj+smBQ39iYmEBeRzSEnFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRcOYDhU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49DA606A690
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRcOYDhU
Received: by smtp.kernel.org (Postfix)
	id B7EBB1F00A25; Mon,  7 Dec 2026 21:00:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C661F00A11;
	Mon,  7 Dec 2026 21:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677223;
	bh=OGHLPO6jcr4vww0On7fKGEU28CzdFFiHE7RzpRJWdmg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iRcOYDhUWhVaJZXNI2EVzJOdpuZ1+2Fny8JLhL3tEvFvbkrourLxa20AkgsnmA5Jf
	 eNeNM8JX/PzsMmEPaBkvdUCkL4hwumw1SmyaAKbzDT3w5KJ9s8LV8R2IqlICHIbZb7
	 lEMrzs6AptRMYjZyHUuttpyNR6ZfaBIuzWThNWiJnzEkoifLZRCctMSdAEa7r1HOUe
	 YFnWu3L2sXH9XftJiHb76t/tX4lFsrCLVQJPKJ2KcSN55XNP454smROW9r+lMB+njZ
	 yEFOg1QAJWnFzLe57f7ZdNoA+RR65HPdhgyGeaTHEA82rpFpqsAEcsgDjB7FCFxhKp
	 CSc0lhFLHIE7Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BEF380044D;
	Mon,  7 Dec 2026 21:00:23 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/2] soc/tegra: Fixes for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667722214.252489.9664634727466217121.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:22 +0000
References: <20261207130458.1402943-1-thierry.reding@kernel.org>
In-Reply-To: <20261207130458.1402943-1-thierry.reding@kernel.org>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Mon,  7 Dec 2026 14:04:55 +0100 you wrote:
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
  - [GIT,PULL,1/2] soc/tegra: Fixes for v7.4
    https://git.kernel.org/soc/soc/c/06ccd4fd3ea0
  - [GIT,PULL,2/2] arm64: tegra: Fixes for v7.4
    https://git.kernel.org/soc/soc/c/21e896692e1d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



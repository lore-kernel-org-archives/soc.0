Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435032;
	b=f9gkYquRBonZE7HcNRYf1NxVetN4n+YSAgIeAjB794hTe/wVuh4DxNc1ffOvDkNILn39
	 PyZZySFI0dhbcLxGdBCITK8VbklUzCfouf/hjSReAKE30Bvh1rWmBY2LSce6aKKurHqeQ
	 39Pwmp0KmpdVTUAVosHAoOhxEki4hjwze+DIOh2BQ738OiY4KrYOpjv9Vwl0AqaxXOidS
	 KM2R6GI4Kv68k5zvzcJIc8Ueywk1MCYRj37lfn0W0fPDJ6zcCqfNZIr5lTwkuhukrUS+L
	 kwxEWDnp5lEVDOOlMvxmMJw7NK1vZG6xWqKnqn+AYNx7+tYDQdJ9bVzTmFh/bBFHYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435032;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=Svqe8vm9/yusqqdPSSpSbfiSoIRBZSh57CwxkHsdq+Y=;
	b=Kc0HWdbiDUYKZKrP9CqAMBc4Id0JjYNlD/5FqRyf9OTN7nLiXWV+lPO23FqaRrd9qBAj
	 VFmSIY2ZrJJzejEvT0Txe4u+Ggk/vYLmsjh2jbdbKoLWScOJc6kYyPmByGt1a9/y0PTaQ
	 0dQWepoFx+AWOtqjjI/XBdbOals4LB6oiNeR77SdAIOMgeVe2sUIxCtFcJnvU/tTTKnbk
	 RBMoEtFhQIXiA2c8MudvqZiRCkLkkWd430kHcMJVZrlij3eRHlfRaExRu7l8hNC+WWEMe
	 40TSKwjlzblbTJmwaQIm2sDBG5Q4FGqobsO+qShp7uEeh8iPW2NRBfy9GDD24UA74JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuyBsTOa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E97606A32C
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuyBsTOa
Received: by smtp.kernel.org (Postfix)
	id BA6141F01565; Wed, 16 Dec 2026 15:30:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3BAB1F01562;
	Wed, 16 Dec 2026 15:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435032;
	bh=Svqe8vm9/yusqqdPSSpSbfiSoIRBZSh57CwxkHsdq+Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iuyBsTOarMMxXid1FCHI3STYddRUl+JSOwwrMSebrdwnXnIxmYSXZhWdJF2xGg+QE
	 juxMQyuz4mY6cxpZweLVIoMhN9lYyFuhwcyY0+LXSGY+dNqM5NQXjxcFC50Yq3cigi
	 fl+Xqpxm1UFdawnAvMm4f/QNpPJbQH6JeCGZP6P1SM8u9CKCNNa7Ethgjg/4fyWXEO
	 Co5VIHSWKYSICn//haB2BSZnPlD2vi67F9z1Zn/TBN0IRDytSj2d+SFmhRXv8RQxJk
	 TUvLLSulW3h8axMTEHGtsbY0KkryKHyED0SOjLJHdPgPopVvpTPwptqM2bfWvKWzvB
	 8jgjcsplDQWUg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A873808236;
	Wed, 16 Dec 2026 15:30:32 +0000 (UTC)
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
Subject: Re: [GIT PULL] Reset controller updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743503114.1240647.14981794657461494287.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:31 +0000
References: <20261209164557.373207-1-p.zabel@pengutronix.de>
In-Reply-To: <20261209164557.373207-1-p.zabel@pengutronix.de>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Wed,  9 Dec 2026 17:45:51 +0100 you wrote:
> Dear arm-soc maintainers,
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Reset controller updates for v7.5
    https://git.kernel.org/soc/soc/c/73f59e465ee5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



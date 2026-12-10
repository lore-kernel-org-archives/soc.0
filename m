Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891407;
	b=aWKfS/ISnumWdehn/o7QAFnpPDNRreclZrBhc4TD3deLuF0KY6+cUptSsQemMOoTYO8T
	 PUlKXME0Zw4hDFad723lrApN3URb0tiN7xnZv3QX/sHR8JIi/XDlbPWxBTE2D+uD+awdZ
	 co5AWf1I2hp26lAw90HI9T5pPOvFbgK3s9yOb2DGeIWldKU1C8YKyTdk+ZEiaFcEvLbQu
	 +Ge/HoLRbLM4KsQ6MKbIMlsTrEIOpPKcqQ2vo8yoQgbav0qYNxB++EpqBOXgpxNsn8EsJ
	 rpSN4dyZdJWL3+IEa6Z2Q+yy/KbcrSWsmVn7VF4jYShx6iGc2vAD7Q1b+ETmIpVsWmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891407;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=TVL7MfR3BeiDeNfmN7VNfgiF0JjgtIqjlUXz8CBT+Po=;
	b=yNspDQOoVLiIMkIfK1y6AVXaumxavvoXQ6SBwBOAwA37MuPI12sEQQZM1XD8NDeZHU00
	 s4LDZdN5v/ZmpFtWaZ3IORPNTYTjq1YE0bQSEFRBFztP3b+9fDIimPrJLD/XLTefNQ3/l
	 +OE25l7rhJw64ke7j1JUwKJeC5hciuwHWf0H9nBK7Tm3k+rWqDFY48YA79kPjKNDDIrak
	 BPGf6mNjOWXELYVS/XiPDMpWQxS9tOtBWmMLMJt9HBT+1DMhhPXmj+MyWg+2ejg2Xm3DE
	 XZ8a7Hib/KF7Xg8s11LebD78Zfu/C2Jbx6qCtQ1Ex3mhMHUOjOghVO5a2ytjUwZVTTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEUpgVA5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21A3606A329
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 08:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEUpgVA5
Received: by smtp.kernel.org (Postfix)
	id B5F261F00A10; Thu, 10 Dec 2026 08:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02521F00A04;
	Thu, 10 Dec 2026 08:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891407;
	bh=TVL7MfR3BeiDeNfmN7VNfgiF0JjgtIqjlUXz8CBT+Po=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eEUpgVA5iB4k54HaqW7mB+TTjM80Nemxc9PzYRnJ9CsTEf7X9NBkCOTwzhDR2Zj4r
	 kqDJpwr5LtSc6lbfyvM+hzEplFGfdhoUJ87GKL088c8DSUYOwQdl1ftSN3t86DxyRF
	 pxF4p/6i0cHeMvkle3fDGR0WQDe+lLpmoAvdR86yRfnGGFCvcblnGSEr9UCzdlYRMN
	 215xVuj22meMVrfuKHaJM8vFQBnhqyH+Dhe/e0ymHoNqnLF2NsXkbxWpK288BjH4lv
	 QwET1AFRbh3AUr1/mBmF9dj+1nFnS210IdtsqrbocqVgr2Vcf6HijV3zFKR0J80Dhc
	 j0ciL3VQB65Rw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BD5380AAE8;
	Thu, 10 Dec 2026 08:30:07 +0000 (UTC)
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
Subject: Re: [GIT PULL] arm64: dts: ti: K3 fixes for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179689140614.2920335.15111966768397880001.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 08:30:06 +0000
References: <54c6b224-640c-41b5-9be1-d082948c13ac@ti.com>
In-Reply-To: <54c6b224-640c-41b5-9be1-d082948c13ac@ti.com>
To: Raghavendra@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	Vignesh <vigneshr@ti.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Wed, 2 Dec 2026 05:36:15 +0000 you wrote:
> Hi ARM SoC Maintainers
> 
> Below is small set of non urgent fixes for v7.4
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] arm64: dts: ti: K3 fixes for v7.4
    https://git.kernel.org/soc/soc/c/7c8130ccb954

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435028;
	b=rWbiQ7VLx2IYkUtTbawJCuMEo135KQoJYDI75xcQ6Kz3S7NYxgzOHMZtzuHEsx0BWwQ9
	 yiphP6sV/QjK3zV+VR3+IbhHQXPmKKi68cd7/Q7qGqg0hmMGMljq/wBujQ/SJ3z8/X8qU
	 9n7BwFVe1+gmQE2nFSlh6t7O7ZE2LIURmm/RyOVwcaL7iciBuWRMthxq94/yEePMDSHcu
	 G6OMFwcstOlUDyLq2rKfJ2qf15AjdXUmjCRWCmLkwfsvXWUfOgm4/7H0StGQ+02TCbU9X
	 ZIfuK6WS3QJhj3XJZ9NlBBpGaGgdTQOkpYDelNDsccoABM/LlDC7qdsasIeRfmKmePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435028;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=UweopFPL98EudHxqTOyDRVqTeMilHYOKwZPoSCzp0vw=;
	b=cTBnCCs2CmwjWeZNRZEk37WMebaD6/WSnEoXTYsaZICI3SVTNU+2tnXxskeir22WZ3ac
	 Dqv0Gpno54CVr0/LTf4dh2Sqh8LrCw4ddoOat2auByf9huxH6aGaHOk0TjMv9NROTbskQ
	 g7KhAmWHJnlZpxJ4kBAxPJpI6lacyd2jdSl2kEPJ/aooF+1MbbLVHicyMEojJzbsKhFdH
	 oSF3ecigwtYVRQvSTLKQ0mZt2AN3LH5b1v80soL2lmUdui1+UytStYNmUljHOIkNfPLRJ
	 qZ20ByCJY7lSr++gXTOMjwrgLtneAd/lZjbat0ij7ThD9ys0kyraBeui/7/iSWYvD3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgMlPQAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7C1606A329
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgMlPQAx
Received: by smtp.kernel.org (Postfix)
	id 3EEAF1F01574; Wed, 16 Dec 2026 15:30:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27EBA1F01572;
	Wed, 16 Dec 2026 15:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435028;
	bh=UweopFPL98EudHxqTOyDRVqTeMilHYOKwZPoSCzp0vw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SgMlPQAxDDFuiF+O8qBGpXuS2FgTIhufgFlkz9j6no8kRX8NJ6K+rLFRVSxKTm1Al
	 5NHw+rUgJQSqpCIfSFlyP2YeTfyoZY/k7KtHB/a6AwoG5WwlrYcxU6B2gSo+bqZwiE
	 4eG9UbcpgLv+3v5WO114SOj4zEbo3QI1bIQaIlePvWY/8+7x+hrMhwehzLXI+wHDiF
	 Xoh4uO8lUVqv1h2EzKh8qQiVfVtvVx+D6KME2zi+8yIu6zq0UoBzx66bYbY5bcKAWt
	 RAOb0COjqx0JwPfPEaEfo0jGfVerhy3mYX9/zPns9VoOvVJXwYarL7kamhOhygSWIS
	 Xl8m3Xk/HmfoQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9613808236;
	Wed, 16 Dec 2026 15:30:28 +0000 (UTC)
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
Subject: Re: [GIT PULL 2/5?] standalone cache drivers for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743502664.1240647.6551798303953536793.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:26 +0000
References: <20261210-copy-dizzy-4b95b571e308@spud>
In-Reply-To: <20261210-copy-dizzy-4b95b571e308@spud>
To: Conor Dooley <conor@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 23:14:46 +0000 you wrote:
> Hey folks,
> 
> I feel like I am constantly repeating myself every release, because I
> seem to expect stuff to land that does not land and my PRs are tiny.
> This time around, it's a "big" patchset for the ax45mp cache that I
> thought would be ready but isn't, leaving us with just one patch..
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,2/5?] standalone cache drivers for v7.5
    https://git.kernel.org/soc/soc/c/70b78f956081

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



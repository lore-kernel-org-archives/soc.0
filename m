Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435047;
	b=lsmeYOmnvKo5pNbsTpc7BAeQVsLS6u7j2zDY83yrZCiFq9di2M7JV4MYqI2H2j3heC+d
	 qhfynbunup7DQk7qtqsb+3UViSJzqm1CnShkKDII+OwN1RwNM4ckAK2MTEj3M5fwNhfyt
	 tD/LrAkFrgjzksOtbkKao+R397ifr/7siCEBBvTx+et5JU7s6RSL2DRcO1RWlJWryuAiS
	 O7Vg4FE5Y1woVeDEvJwYCINO9qgLiRaiO8wUdHgWdZGsK140ZNebfnb6oT7qArnA2yzBL
	 4ApFjeWGGYYyV2xcewLIM+KA4q/nU7hCtn2wo7J/iIS+nxSAQTDqSJXbyOUko/L6AfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435047;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=a020gou0OUqCHMGdy4tUhMu7bi3ggiWh9nqFi+F39YA=;
	b=bgG+jBTfI16YWJrz3iUziPM5eRvTMIPbNAg4LHk5flaZxRuqVlD+PT2Gdqyvt5Ey6CdS
	 65brhpl1XsdNxC+w+oYWJIJzbQjedsn2xVMXXi5oqvcFK4Y634RVsvLjDwugFJg+SWkxJ
	 8kwOjr3eF8MjE3aRzlicG7PcD2351EZ0pBeO8CnYtvL8jIyklw36gsS+0z3cxeukDeouM
	 A6u6xYoXASwcmoo7wSdOkBZQe0c3s41lxyGK8O50F7znzhmGwhH2QSsd8Z2IP5lcL4V94
	 37k7SHAYX+6W6gmmmpGQNrLJAzKoZVv5S7mOPtD19CpRsGC/oWn6s8Q/KNxiuP+hEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z060KDFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B10B606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z060KDFG
Received: by smtp.kernel.org (Postfix)
	id 3CE6B1F01569; Wed, 16 Dec 2026 15:30:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D231F01562;
	Wed, 16 Dec 2026 15:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435047;
	bh=a020gou0OUqCHMGdy4tUhMu7bi3ggiWh9nqFi+F39YA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Z060KDFGZMk/gw+AoEPT6z7SJkKRI2Jo032zdZgSGPYPdgw2f/VpJJKfkZ5zsv7qo
	 +zTUgmnOifOlrt8DLizIrDLmliQ7fj3Gs/Sf21k35gIA7L61hUy/VtPhsOrCQ/ajZT
	 86ANH+yggo2YmL4uyHdKsehcQzdNyYwA2z4XN15fIqE7XUuGYuYNvwOEo8DYejOzgX
	 7LO3vK1HZhWQmWwQlJ8gPME7lc462ngnz9bZef3poDMzvpni8dBDRDjqqq3xPGGRmF
	 e6uEZiXeGpF8CklBc3zbTX66q+9PBILm3x2JwEPnoHeXksT4tExBNH78VRvUnyWvag
	 QgEVeSp6JpEUw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA4D3808236;
	Wed, 16 Dec 2026 15:30:47 +0000 (UTC)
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
Subject: Re: [GIT PULL] Apple SoC driver changes for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743504571.1240647.17724188105799096601.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:45 +0000
References: <20261207211537.42352-1-sven@kernel.org>
In-Reply-To: <20261207211537.42352-1-sven@kernel.org>
To: Sven Peter <sven@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon,  7 Dec 2026 22:15:36 +0100 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/sven/linux.git tags/apple-soc-drivers-7.5
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Apple SoC driver changes for v7.5
    https://git.kernel.org/soc/soc/c/b9498dd52c8f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



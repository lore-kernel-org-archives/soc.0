Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435030;
	b=jyp9fqH1Mg2C4P/N2Wi7GPs5vjTBIQYdOIlFIZBNA6Y9GqsA2QpoXIN2jcHL5Bmivqwx
	 gc80fXXS8NI1LlnQyI8Do58u88VBCkB6cJJDYadyNDhBE9apyFJ5z86K4myC6aZ1gos9Z
	 8TH8g0YHSvm2f2v3VEx9o3pJ5YamADkC834D8KlHGQTb1erGvm1Q/GhTEPlf0qmnLpE4K
	 JP4BpgE8Ld9O9Ode4r5yqrJGTC1P1TnJ+XUj2OYkzoDLlLtACGwAglB5wKfZ4ZAqWr4n9
	 7maVApV393DoZUwD5ydrf18lMIYKP1d/cKDYQ9KYaEnwKLZIXMyMwa66TPM1V3Krn9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435030;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=0dfojaaTq8lbkQuLYl2kY5rIwnatcdV+Tf9ErddsbL0=;
	b=3iEXZee1YWUYO5vsNqEDoBbY+OeMBGsczC9hBY/XtvDEzqVIoBJ4GIXfXrcrcG2MQaI0
	 RfQIVyVMwIZsAiBXjnNZamR0VYfxhghSIj8ixFUMOosaSaQrARpBoJAOiLOKdUqLUV35y
	 BCqbDZbtR9J+r9iXd/xUwoH92BSohffTOAlVSNZdLUpb9BG9rx0Lfm1nvFRaTc2xav7Lk
	 WfCzaX5oZS3N70rvEFckEN7omxkLD6S1dYGrXqLeD5WK2pVnp3bKJYq6zlpdaqL3e3RU9
	 hRzf5ojqTckO/amPtxS33U18X1CirfeR2bRKpD+fJwb038sLf6ukA2y401P8xWLG6lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3c8zZ+m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F31606A334
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3c8zZ+m
Received: by smtp.kernel.org (Postfix)
	id BF45D1F01805; Wed, 16 Dec 2026 15:30:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68B11F01562;
	Wed, 16 Dec 2026 15:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435029;
	bh=0dfojaaTq8lbkQuLYl2kY5rIwnatcdV+Tf9ErddsbL0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=T3c8zZ+mPit5oLbivKVpbJRsnwe+j021Uym65+RxgMQRZgE39enMqaLQIHB5otL+r
	 NknPhEFn1wCu955BGDxaRyAKAYFTgJe+GJNlULUjPsm/TpTYllqZCfdrCSPLhOAyiF
	 rpiKIADu5327URXJGUCYKHGSCUoH+VLj+erez4kBGtHdJQBp8tfe03U/lHX1PGyn1/
	 B2srDf1n0ed7PA82T4c/ZqA9Ji++3cZ3mlWj6pQemenrHr3PIHybH8MKPi2vffy0Cz
	 bj10TyoLBpgKC4nbJaHFiVCm0v3InSo3NqwEX6LRCNGLxpuloChFa1P1c3juL/BrPv
	 1OLeU2dd59AXA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A703808236;
	Wed, 16 Dec 2026 15:30:29 +0000 (UTC)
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
Subject: Re: [GIT PULL] SOC FSL for 7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743502814.1240647.2794989467488094221.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:28 +0000
References: <28049cc6-19d1-46f6-9c4b-2de77c4bbd5a@kernel.org>
In-Reply-To: <28049cc6-19d1-46f6-9c4b-2de77c4bbd5a@kernel.org>
To: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Wed, 16 Dec 2026 09:01:32 +0100 you wrote:
> Hi Arnd,
> 
> Please pull the following Freescale Soc Drivers changes for 7.5
> 
> Only fixes this time, they spent approx one week in linux-next.
> 
> Thanks
> Christophe
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] SOC FSL for 7.5
    https://git.kernel.org/soc/soc/c/76ce49db2496

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



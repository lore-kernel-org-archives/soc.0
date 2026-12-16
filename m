Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438723;
	b=2XHwu0GBnCJh07oCUHgyMTA/5Cf8t8v2WOPzo8PM/v72HE3NeuJtEiMyXlgT99dZXpTr
	 At1tleS1ccKHtDKoSRsHF4zPgzSUrRIDLoDVGBfWHAGR09CTKKj41JEGIQnQ/Kkzt1iPf
	 T/papRENdMR6xyEWuf9k/bdL820N5mu/nw6+eR7yR37blSESge6mudbxcdFMdIH5g4KGp
	 PXsnWu1gFBh87ZBW914RpnYAlXV8lhv1P2pjCWUHy9O/XZAD3YiBuGXDnilBXUMJA3hk4
	 5gEBp7nLoZlaOdCE2Y4Av1vrZExbwzZqbZb+I9etAoXYFXPSiG7D4c20LHaEyvTNPPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438723;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=7btRIu7aii8D8+Ucwb9KtRyTkwTv31+QMDeFnzoT0IQ=;
	b=gJa9Dwif14Up5ky+cBW2nhYEi9gCSZdLSztyBoQLf4TqWcManBj1EqgI9l8ViivWwnwq
	 TrcfSN16qCC45ff1RCeYBpsaLiPoLg8rt05fI6yXLrwp98zZz8Or+0UiP9QaEa4IAmtD3
	 z57Z67+X2YzbWAviq2PoJ1Dp+lYEMbzpBQ9d8FnLWWpSSc0y1uukQVF4svVSR8lIJxGqY
	 deyQeiISu37eIHZCKsMiMlifwisqPC22GIOjO5zPAxW/QB/2m2yx3BzLbbQ8hIPXfAD3B
	 paZxEg7kiduObJD4e7eU/lqnSMQUpicmGWvMxR8V8WMLXfVDlHDSaRo2gPgUOO5fEvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBZ+mQwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62856606A321
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBZ+mQwv
Received: by smtp.kernel.org (Postfix)
	id 3FAB61F0156C; Wed, 16 Dec 2026 16:32:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2912C1F0156B;
	Wed, 16 Dec 2026 16:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438723;
	bh=7btRIu7aii8D8+Ucwb9KtRyTkwTv31+QMDeFnzoT0IQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lBZ+mQwveAPPyG8cOEF8FqF867JwtM87RZp/tsg2Sw4Ir3XlNgZZQ0k9cwv72sj2b
	 Pqn/OmHiOyTSW4QO5qcdx39pQZLCwvMo4wgRxNoJlldlS4w0nFhNvrGpQwvb7MMALp
	 2soD1SsFeeEmQOJeYDDOqS4eHFR1XJUDarIozB1bAt8/WZmbWNUvWyWa4dGvw8jD1Q
	 VYyV58Or1ZLoXBseEN7ALIfUkdoHQAlz3I2I0jnX1NyO0bT24Hfta9WiJKJfYjpA+3
	 viBtkDF13R06Nkyxt2oF2vcT95pVxGQRuCuloAy4NO1evu1XXjX79VM4KwnNxd9qa8
	 UUL6qY6Vvlj9A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA043808236;
	Wed, 16 Dec 2026 16:32:03 +0000 (UTC)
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
Subject: Re: [GIT PULL] Apple SoC DTS changes for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743872165.1764740.209968251462689817.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:32:01 +0000
References: <20261210195327.44010-1-sven@kernel.org>
In-Reply-To: <20261210195327.44010-1-sven@kernel.org>
To: Sven Peter <sven@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 20:53:26 +0100 you wrote:
> Hi SoC team,
> 
> please pull these DTS changes for Apple SoC for 7.5, details are in the
> signed tag and the commits have been in -next for at least a few days as
> usual.
> 
> Sorry if this PR arrives twice, I thought I already sent it out a few days
> ago but don't see it on any lists.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Apple SoC DTS changes for v7.5
    https://git.kernel.org/soc/soc/c/b0c34473a8c7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



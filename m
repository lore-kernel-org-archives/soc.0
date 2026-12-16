Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438718;
	b=BKZ7md8fxWY62GGm99ArKTKZPPvKKTWHRreMnom76+pvxNwv4qYMQguVNj4dpSJ8rgKB
	 UwoGO+owvSZ6P91bmUB1Jk5AWQ0sZudF8rkED0e+nVRnSfx4tGEPewVcRSepcriJNH7GG
	 q5uVtDEmyOcDsQOXaFk4YQ6WfVsYp06AN4nIuF5VE687xeRjVsosQz5XcUv/2olUuXwn7
	 nALZ4cBKlfBpRk5ioBa3PvlEPl5TdOuqNN5dZeSnoxjwwNjuk8zmTD8bOibATjBk6+fxl
	 99ck9vR1XOw4K41oYv/1jV8YTDwukCIn/wthpbnCRi7bN3VlOaOgJnKaMOy/13Prh9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438718;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=YI3ypJrCu7v0HkaPPH+AZO+omxUGc0s803ynZG3E6K4=;
	b=2AinEh7p0L7GSf7H3TpPs0TsbnTwi4X8RnX9NL9t5s7OgqhiH2bgEXhOSy7xZku41sa8
	 56V/b4kWcx0LHeuL0uIP1ZiWd+CyO9aLs/9/zLzuUpApntGz4TxudDvGMEVo17m7R7dIw
	 jDNrPXMnK599dqCJw9d2OMe5cbHCfy2sXtwcqAveJReRFX/MQsIOTo7k4oRVCSjy4J9oK
	 tQ9KKWjm2OV1rLCdkehuxLrgPHhobqcmXldhlfGjX0K5SAVWHgV9vjmU/+/Q2y2z9mbI9
	 TRClp0BkKSUcujxxyRgYMOg2/rNel8yC7SEqwM1H6Xa7A6Cp5rZw1872s5IcuK+UOnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHO2WXad;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0CA606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHO2WXad
Received: by smtp.kernel.org (Postfix)
	id BB4381F01562; Wed, 16 Dec 2026 16:31:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2FF41F00936;
	Wed, 16 Dec 2026 16:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438718;
	bh=YI3ypJrCu7v0HkaPPH+AZO+omxUGc0s803ynZG3E6K4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DHO2WXadj933yYnsY0Osh9Jw1GU+Cp818psIXEoJg8ZhMuJ5SprP+7pFm4Fls5SqG
	 0V6yIw/0ro8BF6R8x/cNEHevClsaobbzRSU2TJytYlOevH7bM9veScmS9QPJd5vkBo
	 i6zCpaMmbfmzGWQGOgFqjh9SyBmx4F61tfJIwZ+mL70Gt4RdG/s3YBUFq5zQLGuN/R
	 StjQKK57WVU1pEh/8XHv9z8CvXH0YhZqFyXb/TNCd5yqqL780G+Gf0BUYMXe2AHeaq
	 WdnugpuQykx8ktvc/MDKV+fpLWpk4lvFHbQHA4sbomrL4Z03wHko0cJd28NIpFPK1B
	 CoXtb1apiWL5Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AF13808236;
	Wed, 16 Dec 2026 16:31:58 +0000 (UTC)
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
Subject: Re: [GIT PULL 0/2] Renesas SoC updates for v7.5 (take two)
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743871714.1764740.3494864269638752347.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:57 +0000
References: <cover.1796654055.git.geert+renesas@glider.be>
In-Reply-To: <cover.1796654055.git.geert+renesas@glider.be>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: soc@kernel.org

Hello:

This series was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon,  7 Dec 2026 15:58:30 +0100 you wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> 	Hi SoC folks,
> 
> This is my second pull request for the inclusion of Renesas SoC updates
> for v7.5.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/2] Renesas driver updates for v7.5
    (no matching commit)
  - [GIT,PULL,2/2] Renesas DTS updates for v7.5 (take two)
    https://git.kernel.org/soc/soc/c/c9aad6bb9fee

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



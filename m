Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430810;
	b=5hRLIMpKgFFgR89eGmKy9Db5R8TG8SuWBcN7E+HzyaZDqcMjly4WGn5MFqquNAHTS1iY
	 Ow2cCLW26zBNpxtynfjL2y+nwf5LDuIescXkdn8HWlfha1jUnufLaTOM5vCTklNV8EpiM
	 XEpFfANe7q57x8IeC4mDFjZgObucfi8bhi8qZhWeNEJe8ixUVgJOKpiOomj2FcrIohRB6
	 g5FXKLPNTXELSNVV/T4IMwwrzpwZGi+e+mL9wzDd0ZmUv69P2YXDu/MeEcUTpNeIWRweQ
	 xifNlSjJMmQP7ER6YtB/YJoAbDHKLFwHvnXOKDUAI04WSRoLfNfVtE6YCP5cj0YZa7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430810;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=syuzg/1bbLCYcSP0wcO4SxyJDmI3+1z40Y1BToPmgTI=;
	b=oQFOU3ww6Unrd6TojIlxYhdZUamEqRpWda8vRj1ykn7h45+YsbXk43jut37l874SInaA
	 FDTg/hf5cbAs4dil/cw3Udm0zzoJuyDvKYd4Abo22EnNlPPBPBmy5YIRDC/4B+N8baeWw
	 H/V9y7iU7fVej7UGMDuuJZ3DsgB5KJ0XMdQvONwFpyoSEPle2xBOXNRm2lk39USMIbmVu
	 +Vs1xxOdUUNPWiPMTpPEj0/FhH/zvIFZUjdIS++pGSZvuXLx5cfWYZYWRNSiwYdoZmSK6
	 ctxjMOcosylxDLQ3TgGvck6qjTYZP1D/xlr4ZS87qH5A0M0MIsMDnqDCgPH17zNh8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbbQzbOK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457B5606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 14:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbbQzbOK
Received: by smtp.kernel.org (Postfix)
	id F2AE81F0156B; Wed, 16 Dec 2026 14:20:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9091F01569;
	Wed, 16 Dec 2026 14:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430809;
	bh=syuzg/1bbLCYcSP0wcO4SxyJDmI3+1z40Y1BToPmgTI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UbbQzbOKvt1Z5UInKxb6NahVm6lqlhLTAiARZnLtOm4QUDLe3H1+Id8Qbt7VXFbr3
	 W5tX8Hz8ioHSrWa5tb67S9zhHeSxB7jZYdiSZ9nuuNm80j4SHOBZpjyyiYr7bwqLkN
	 E3Qcc3BrtvPqzMNt2xWIzU6vtce/B73/m/Hg9GAK1i4g3hDo/+6rzljugaV6k7FPRd
	 xt6eqEQsCs/I/OaV+2cj/Xui65yehZoZ9zLC+fiJ1SogkwBRjSeXwumpzh6P976395
	 9cQh2cBwEIVi0maMgxNUq1ML2GFFLd6/kIqI5fJl3ioVVD+TEz12MyshQEsTAA0EjU
	 5jRHKkL+1sbPw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D39D4392EE0D;
	Wed, 16 Dec 2026 14:20:09 +0000 (UTC)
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
Subject: Re: [GIT PULL] ARM: mvebu: fixes for v7.4 (#1)
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743080856.1194160.7113858188579624726.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 14:20:08 +0000
References: <87fqw33mfl.fsf@BLaptop.bootlin.com>
In-Reply-To: <87fqw33mfl.fsf@BLaptop.bootlin.com>
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 11 Dec 2026 15:46:06 +0100 you wrote:
> Hi,
> 
> Here is the first pull request for fixes for mvebu for v7.4.
> 
> Gregory
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] ARM: mvebu: fixes for v7.4 (#1)
    https://git.kernel.org/soc/soc/c/f942d71bdf5f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



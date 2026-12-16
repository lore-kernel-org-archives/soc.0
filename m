Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460215;
	b=K+VFl3R7CB0dzuIt+gg62AeH1bI5SbWZGsL4jrU3nRiH7Ew96S1Y+pnOkfZ9gBHMu21T
	 WEoTlm2OolthF6i9fAVmkYCB8GQqWu7qlMjuljxNI2bc/jLGejG/vpJpo5RKzbYcH5Ewd
	 y6UdeofZHvhYVT26JcU8Qj/5Ui1Dt53VeZgczcLahb2IFO//mQwM5bAI0Q5P7ACqxY7lL
	 1oOcBG6olrxfmqy+jAhpj01uPIDzx0Q7/4B4el4yi/PS7800tyMmMF7raKXSdHG94bEzp
	 RwOHoJ7vwsN9RdsaMe9jVx5bXBOFxiNGWTaRtf/NUp8h0geIItknloW4rbujb6S3uEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460215;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=uEo1N4w2ENqtBCt59J3lqymjmHkotWQRhYMVJ1hh8bU=;
	b=olFtUli8Uc9wCCAGo3UYiiRuHSAOCpdMtDgGb1MGM2yF+SWZ9Ay283Xlj08SSlJpzJVp
	 yIvjLnq3edmjlZYLxMmjX+WgIbvXhJjYYlsiTUpSqelTfg5P08Eb3+/HN8nGJSkKfByEv
	 8Av0f7qcF30Qci8sG2hC6hTmJS/ngEA7Smijo9z1f23eO9RO1/+CqHc9aPDprZvS870fL
	 WYw0FZvZMbSfbEMf9XGkaboFMmKZD7Zo0P7+0xClzqpAo0mhLKPDvO01WP99A9qfYrlRw
	 +ooqGk2eHcKqRHobvlK4GRKeltybUDONxRqAQJzkXi1vLclDB2bHetIYIUd4l91FJhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/gIGmWd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49327606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 22:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/gIGmWd
Received: by smtp.kernel.org (Postfix)
	id 3B3591F0156D; Wed, 16 Dec 2026 22:30:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 244191F0156A;
	Wed, 16 Dec 2026 22:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460215;
	bh=uEo1N4w2ENqtBCt59J3lqymjmHkotWQRhYMVJ1hh8bU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=D/gIGmWdhjS8rg/k1rK3dW+e0L2S73PBnBuW3eS0JUMKfR/q+7CLBrGJaVPciiTwn
	 BDk/MMvmH4fYa53UbHyrPZiVnkfamHdLb16dI0DUPp6BFQ8wOrG7SyRZ84J2rotXvr
	 Qh+NPUDNCaZ2ilD+adyQ5o9OjVVq56rrBSQiDLL8oHTH/tVfmjzldrobylsSa+/RjZ
	 7zoNjBInWbWhSvNY9paEAL6cWu//uvuC28MbwhQUoPseTe2ss01MWgWy5Ek3JcYqEl
	 k4byg0nWc2Ko0ykPTxh9CPEHMigy/E0nrWuowflT6EAAIcoufofdlT6VAQWzu2rLrA
	 tkwEsPxTteIZg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C97D3808236;
	Wed, 16 Dec 2026 22:30:15 +0000 (UTC)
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
Subject: Re: [GIT PULL] RISC-V MIPS devicetree for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179746021364.1970262.15961014302818930332.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 22:30:13 +0000
References: <20261211150110.4035296-1-aleksa.paunovic@htecgroup.com>
In-Reply-To: <20261211150110.4035296-1-aleksa.paunovic@htecgroup.com>
To: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 11 Dec 2026 15:01:25 +0000 you wrote:
> Hi Arnd,
> 
> Please pull these changes which add support for MIPS P8700 on
> the Boston board. All changes come from [1], which I posted.
> The binding patches were acked by Conor and I tested the series on the
> Boston board configured with a P8700 bitfile. In addition to the P8700
> dts and binding changes, a MAINTAINERS entry is added as well.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] RISC-V MIPS devicetree for v7.5
    https://git.kernel.org/soc/soc/c/bf1a2298b90e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



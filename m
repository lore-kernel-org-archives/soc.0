Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460216;
	b=pFVBNtLBcliNeDZtbw7vO9Fw8JzKOtxBKCvdqTtPXmyHlw3lMo/sEWmy/1RL0jpadfYZ
	 IU+KCkqQRksBPP7XHPqONDWQhzOezU8i6y1ttsMgO53I+FUNL+I143/XwTN81LGgS2vOP
	 I7BqPcB+yd3IOJeoS3Rd8EaTuSTBUK5huh/8i/R6XVKrGg/8EasIYWEB7O1NCBK6TiaOz
	 61JStv1pQe1MV0hlmq5xYYndg7qrGlROM5Fl4WeFSLqESH3LmnoqWNH8tc1JlE99Ldsrq
	 c7h7GlF+vJAkJIOvBEqy6Kk4N2VxBn2QBi084riHHfm60dGqCb/dTSG7i8QDTjG3D+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460216;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=6CjpoY/Reew24wTFrVimVDXIzfNzPk5/yybR+VEVxEA=;
	b=FRW4QddYDBbzoXN8o5Imb99bznxrVq00RZPW3LxNip/TCJWw39KbgAqI3/vEkOcldkVl
	 bGrf41XtBzmA9n4FmPWJ4ATN6MPNXxkt17r/KKz/Mpp40jSi9gu9Y5Oa1Rw4PdFfT+dRI
	 A7hUlSkuieIiizLihDBT8U6cuIRvfLsd6cNzhLbRiieIqXTrsol8W1MqCJiMgm4t8LRZY
	 AEyzuOl6pcVnMPEd569YE4CGBu6PfxrkdLYjpLwizaLjIKd4e6AvXZfyYKLMeXvauTjCx
	 v4eHjGKSe4a6eI4vQgxZL3X6qhm7MbLH+qSsNkIeAl56YqKtEahv6jTOS2s/Xgo6nzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbnTf6ca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38AD606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 22:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbnTf6ca
Received: by smtp.kernel.org (Postfix)
	id B58211F0156F; Wed, 16 Dec 2026 22:30:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB941F01568;
	Wed, 16 Dec 2026 22:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460216;
	bh=6CjpoY/Reew24wTFrVimVDXIzfNzPk5/yybR+VEVxEA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HbnTf6ca4uNut4JW9d3uStmtub1a6sCLuN2D1cbQSfBvE9CLCBowD5lQB6pZNrMWZ
	 BLFGUTwhCV1kwzDKwNJMPePNjOGWQXA8aLiDTn63npLvRRD16UgJ/Uc8MzgiYE8tMV
	 V0GTfU/fpOkjg2D1BsA0SThtd9vKr0ZVkrNpekH2Anx9muN7hG8RnGMC8L0d+pvBzT
	 CObNVqj07HFqA2zWdOI3ni/AbWxN5/YPq9tpkaj3l7ret38IrsCgK8+lBH6EKNDP5H
	 eZVRJQQ+yF8zkvWhAgHbeErPYfY9n5DARWnA9F0xFagwcisWrSImlJJqDDt+YqFSgv
	 prHahkDb2BE6g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 969823808236;
	Wed, 16 Dec 2026 22:30:16 +0000 (UTC)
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
Subject: Re: [GIT PULL] aspeed: First batch of arm devicetree changes for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179746021514.1970262.1477114040876205805.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 22:30:15 +0000
References: 
 <e82fd43655a30b4136d5513bf93c1e475207fad8.camel@codeconstruct.com.au>
In-Reply-To: 
 <e82fd43655a30b4136d5513bf93c1e475207fad8.camel@codeconstruct.com.au>
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Sat, 12 Dec 2026 16:39:18 +1030 you wrote:
> Hello SoC maintainers,
> 
> A bit of activity on the ASPEED front this time around, having not had
> much time to dedicate to merging patches last cycle.
> 
> Please pull!
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] aspeed: First batch of arm devicetree changes for v7.5
    https://git.kernel.org/soc/soc/c/72e11076c573

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



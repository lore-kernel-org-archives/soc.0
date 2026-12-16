Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438714;
	b=Iwbtiz2JHRel/2UO9wJvTDcNPX/8f0P0q7dgjtIXa1SfTVVbyELnd1ztDhAGXBz6jyqY
	 HS6e6i14v6JbqJljfuRP9db3sgCqhwgJiAQLFrby7pSVu29gSBBOi0IDXZru9az+RA/Yv
	 dP9Ik4WLi1GYPfeTLZsJHn4BtjyF5CT2BXQT3g2h2h4l+J6M11i1gwDNTcJ3V0qWirhka
	 zV+wHIWY9bwNOooylushwxJy2pAjZmDIcFvJISecBsJpGMDexzt9l33aM8HLrusoSvBCe
	 T5iq8vNGexmdhzkHwzu8QAXw6nA9oNqan3BYsHW95aPZGuGBT2RCNHJZ21fL1Mu2xOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438714;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=esBZLLZlXuq0AkCcoCvLZv1cpGv/DJlLkWv+PW0rpXY=;
	b=sFLiO5a8aacc+kP7cmpjb2NQghVox6MFZv/rqs+sHzMTX+BV8hcRTyu81rEyaeE/UNGx
	 rU527v5UR2p0vWvKNKEmrzEt6FRAyWFOJTJFiwwaFu8YX2tngr1YXgXwumb+/19ZxPKw/
	 wYclAKVewSM9+wyHsZ4rfenhmX3ZP23Vd+Uf3utCrOtppNiEwiSZH3Ing5U156A3c+XDq
	 O5+HkGIVEvR5QazDSfFzZaSXV8Rcvi73DylctwETZy6ynQyqwxzGmO7kS/OL8tXtLGByN
	 7zX3SZAkykqT5JG34v5ofh+rXsH+bzDBssq9W7VT0bhZkCFBYTfoiIVI1l0ekMelVQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oA5ORJLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4F7606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oA5ORJLz
Received: by smtp.kernel.org (Postfix)
	id 3DB9C1F01567; Wed, 16 Dec 2026 16:31:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26A111F01566;
	Wed, 16 Dec 2026 16:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438714;
	bh=esBZLLZlXuq0AkCcoCvLZv1cpGv/DJlLkWv+PW0rpXY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oA5ORJLz7yLX9tadZ5Rj+T+Si2Y6K7jX/vMG8Wr1mnTG1byNkF1Vz6wrn49aAbUBl
	 5s/N6Mj1s+/1h/WwYUPfyoIHMioqa64qeLO6al9KgvKuGuxTn0lRkUv0fXRmfckmmt
	 kqJGYNImw6t8rJsHXzNc9ym+nzDqvHEUwz3iLhloBVxM5Nqv4Rc+fIL9ZMBG3Fq9D7
	 P6vqkHLeVEQnXIEJHwhYCceo3ffXFNfwhqlYAGnOqlEJZI8X6IqKJG1wnJo0PDWEHN
	 fzpSlihCdqyr8Xn3zQ2vd2gDGl9wrGSxj8OOIqPIze8PwnqvHkQtEpUJTiJudw2Rdm
	 RDwmd/yuH56rw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9063808236;
	Wed, 16 Dec 2026 16:31:54 +0000 (UTC)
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
Subject: Re: [GIT PULL] Rockchip dts32 changes for 7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743871264.1764740.3652143066755642971.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:52 +0000
References: <Oux4kJLHSvagSi-q1mRfHA@sntech.de>
In-Reply-To: <Oux4kJLHSvagSi-q1mRfHA@sntech.de>
To: =?utf-8?q?Heiko_St=C3=BCbner_=3Cheiko=40sntech=2Ede=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 16:46:44 +0100 you wrote:
> Hi soc maintainers,
> 
> please find below a collection of 32bit devicetree changes for 7.5, so
> for the next merge window.
> 
> I guess the most interesting addition here is the new RK3506 SoC with
> three Cortex-A7 cores and some boards using it.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Rockchip dts32 changes for 7.5
    https://git.kernel.org/soc/soc/c/8093652b9f9d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



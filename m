Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438706;
	b=XAxFdOgCJ7nT8Ztt2O+LVTDvyUhr7wwBwy3LH75nlBog6R5NLR/PTtcB0L4QUPLoOt0e
	 00J0HH06kpHhnGExvT0fuWlTieWZJOcbz6U7KPV18/XdBor/zo3W45/1tPdVeZT8ZvdVU
	 Zz1oFkfdWvvXLa55QO2vyvXXpedOwTV80FlDO9B5wRWlLVUZ46rlo5xlzYj8LFj1oZrC0
	 HkwS3+XHSN+ywpWa5Vf11lpccQYzfE8XkVzGoV8Bfpr2FLUC22j7nO7axIDX37oECoMIr
	 03n5/bpQ3gsfoc7jSjeNpcQW22CBtRbU4gi6+fE27YiYJbF+Nk8/mVYshWmmkWsivoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438706;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=e7rOpWQg6GmA3tyhJUmEmhTdvD6T+17uEocr05ZlWSw=;
	b=HxZcgguWK1N7qB/LVJqASPb6eTmOVt21p9rFRz7gj9PUO9H5kiTwLMXmArh4sgc428G4
	 9Po+186flLU2bl8oxQlazwHp6KrU506xa9boV1WTZHy0C7Syxg4DuKr5Vxhj/9t+8wO2A
	 lVndNHLUV3ajoxKzuNopaQCasDl1i9wYuAMsyjPJXp8lTye722RoraJ3iwVjIxiLjFSsb
	 dkDBPF8xViVMPQClAhfI0aJ8G9g0zQrRxHo3j1ND8OawaV0g5qcds1EeAGRgTnla5RS0s
	 AiCsTjuVPOeJ8pJFACzXO4njItaYijB/PtErg+dupM2FGziUjgRjGB2jAgwemCTj0GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahFoW+0n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BD0606A321
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahFoW+0n
Received: by smtp.kernel.org (Postfix)
	id B9C981F00936; Wed, 16 Dec 2026 16:31:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29A51F01566;
	Wed, 16 Dec 2026 16:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438706;
	bh=e7rOpWQg6GmA3tyhJUmEmhTdvD6T+17uEocr05ZlWSw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ahFoW+0n5B0AHmIlL3LOzE/3oSfXJRJXGtY4/IrAld8MLOzGim6Y/jpvVW2wKveSL
	 UxEziu9cEwZrv/+OzK+L3I13XOLf+NJoRk6Hxc5gt/UowZEwa4J+T1ujpiYz6k4dng
	 RvmEpMvdv8Vsim0TV+FRsh3WC7BSe/TCzgSk3gXdqu5JMhCRlKg5t/u2zPb4CQGKql
	 4UUcofNo+Q5b3f2iFfhnqccVvef0EoZeuPMBWHN+4oxADBIZBV7iVvdcYBOcSkv8yG
	 0XHmWddWjEI0+WV37EFBXVigMX9D86hYK/01RkPBVuRL0YQweS3+4RTBSStPA11PuR
	 WHWTLF3xB1yvg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BF23808236;
	Wed, 16 Dec 2026 16:31:46 +0000 (UTC)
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
Subject: Re: [GIT PULL] Rockchip dts64 changes for 7.5 #3
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743870514.1764740.15215477105795812527.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:45 +0000
References: <fL9-NARITYGgQ_Oui_-z2g@sntech.de>
In-Reply-To: <fL9-NARITYGgQ_Oui_-z2g@sntech.de>
To: =?utf-8?q?Heiko_St=C3=BCbner_=3Cheiko=40sntech=2Ede=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 16:50:07 +0100 you wrote:
> Hi soc maintainers,
> 
> please find below a 3nd part of Rockchip dt changes for arm64
> for the next merge window.
> 
> And as we're on -rc7 (or close to), I think this should be all for
> 7.5 too now.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Rockchip dts64 changes for 7.5 #3
    https://git.kernel.org/soc/soc/c/7af3a1c3aaa6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



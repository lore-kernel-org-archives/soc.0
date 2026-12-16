Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438708;
	b=QbE/5FWtE/fff4vcXB3PTaizuUsRw0HyWrxE6bs8EaLQLHltF5uvEtxWj2l8eaQSlRFq
	 oL7mg5/DmTiXMtgbS0U6HCk964RkDk6fMVfFX89sBBvIfpkiUKyyi+nxL82stM1yWw/EB
	 5nb+4nnBQ/Wx1CnnQqJXfa88PMmA8bVAxuZLx3lwvsMteXw5JeCLoLslx0mVsUwJ775jK
	 vpMdBQdt9Ef0AaOYCXa3RG2qFbJsgwGKyk2XRmBgMfr0e1AGAvdi5Pn6CiKW42575NdG+
	 OREMCsPoFTdB23netZMFS/vy4WMseDfQ7dtuXymVngj0AHqWjElPuH2Dha3/lS9Bq+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438708;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=J++zr59WMfeMnM4t27Lg/Lck+FGVFv8jzrHG/z2jEq4=;
	b=u10xu+TYMNRy3vngrkPik9fyPbqXMlEDu1ah3uVhmzKYAqmX6ceXAjc1cztES9FIAhcI
	 ulLnaunk7zCCGQzxElxr17yU+burUHlSN9YFABHBL3tjrQzcQMCIeHc7rw05n0VBhtB5Y
	 8HUtdeCYdRTTpFS+Gf52XC1w6ZQHkcAA28/RlZpqzzTIOJInuFns7ZVDI9LX67D8e9uwO
	 5g5zzxMwrPXwkUEox2Twkad8RbU+iQBfsTt50xWBRyh8kVsEEQ0rIyowUM13qowgiWw6b
	 ZmXEwia5ojBcXXIfI9W6MuKKgaO+URtoS9wbXryhne2wWfZnGvoi5D3H38/tS6KZPhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e0Lo/OaB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA10606A320
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0Lo/OaB
Received: by smtp.kernel.org (Postfix)
	id 3E9FD1F0156B; Wed, 16 Dec 2026 16:31:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 278591F01565;
	Wed, 16 Dec 2026 16:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438708;
	bh=J++zr59WMfeMnM4t27Lg/Lck+FGVFv8jzrHG/z2jEq4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=e0Lo/OaBFhGY93FBfeUd3Cx/VQlgWxICyqi54jWegYTifqeuF0xqLjPoctMG+Hdsj
	 1vSgE+L/rMJ6tfbUUWqqhx3Xxz3FIQzji+H1T6WKh0sw5sT1uZQEnJp1+a9dx4oz7p
	 VPCzV+ryhOm7QrjNR800ykaNCdrvn37hfnlAl1/4pF/JXMM7Q8bhmId267Bh5AWaYf
	 uFiH75VtdLYvZ2Ac/nv6v/YVdsJG0AI1cfIxyYHGpPnDb6z35tNfKG7EtdJ7AEtWXt
	 xYhCeXf2/+4AtlcTgQCla9IWLtQHqrOuP6dKYs8UknAu+uIRwfGZGbbokuvwc4GDdW
	 u5VCtlBvLsYQQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAAB3808236;
	Wed, 16 Dec 2026 16:31:48 +0000 (UTC)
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
Subject: Re: [GIT PULL] Ux500 DTS cleanups for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743870664.1764740.6813863940217324037.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:46 +0000
References: 
 <CAD++jLngBhDPkAFb12-VXAQWesX9Yg94Q8wNDwC_RxcgGYL9Mg@mail.gmail.com>
In-Reply-To: 
 <CAD++jLngBhDPkAFb12-VXAQWesX9Yg94Q8wNDwC_RxcgGYL9Mg@mail.gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 01:31:19 +0100 you wrote:
> Hi SoC maintainers,
> 
> I am trying to get these old device trees (some of the oldest) free from
> warnings iteratively.
> 
> This is a big set which makes the kernel a better place.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Ux500 DTS cleanups for v7.5
    https://git.kernel.org/soc/soc/c/0f38b8ca95b1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



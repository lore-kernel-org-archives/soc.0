Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438709;
	b=LTQJRe5fDyKm7Hzja32UTrOOlHUhdBZeX63Whcbi0Yc2c04yzXYpB0ro6FKbKQr3YI9R
	 oCnfbp81CIOEYg55G2GwZg9JfR2KECZ/TXBdd8Gb/cHrfHW4KRSNGetM8F61OMOHRG6CK
	 9S0v71NuWpW1dzcT1RLtuSpH/9Hu9ge7fMxiSKPf3sDvNqo77O55M+uU+v4lIpAWAwdb9
	 B205f+sdKvAe3KRYIvR0TZQakeyn0lbvu/Um0UU6gYVHtEkcCS1zd+8y3jh1sq54qrOmd
	 EAoq2vXT0NvAO4X0syzhK16UUunLz0TLZ5scu4pQtE9h+UE9tQh+0yAFJRMzaBLKNVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438709;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=sVNtG5lpd5YgfFNGv/9c+Di/xwTFydCjTgm1Lhb7lx4=;
	b=IvXqQUoJJABDYlQGNoWjHcPhwYrNp1AZeKwd4uSY9D+sB6Nvf4lpEVD4ufakn6dZ67uK
	 9fziuWv434bUBvGXoimQlpg2CEEThSze+7bdcB/jn4todgTbodSpUfgfoMrbJoLj5I7I4
	 o5qEnhgypR6adbn673ZZk1pVPHrSiqh3pRyvWM6RYbp6L9MVqibpiAFMCkF+SGuExN2+2
	 eVJFqtVf4jQBiAt9lMVnsZz9hnrmiiR5DsUYgNtbB0I3rgL71zljpMkO0H0eIuqS94cu5
	 0VN4YHsCI/pYiTllIEpMt4H9K/UPghcSSVYJYWVDkT8kpXKCSm6MccGA6odssbtKz5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRV2KEHr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9B3606A326
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRV2KEHr
Received: by smtp.kernel.org (Postfix)
	id BB6531F01565; Wed, 16 Dec 2026 16:31:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2E451F0156B;
	Wed, 16 Dec 2026 16:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438709;
	bh=sVNtG5lpd5YgfFNGv/9c+Di/xwTFydCjTgm1Lhb7lx4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KRV2KEHrD0Xy5q8lFWRMugBqF7kqeW4L+yyRoYFzRj6Fuec8YQqU2xMumH93y2A3y
	 6tzFDk+aGsN9xWIAAOdhrQ9c3CKIB7zslajWla00htzY6qySB9GmDYJIimZz2lpVs1
	 d7NlfRFapH5Vc0i5XDy1DOBbRu7n0m7IIHDZshv/bm98Wl6Y+QCt9cJR0qU0DEniEk
	 dpATmx/59UWWUmpwL7VRZFPNiDfup/2pHkOiWKxoZnULNodCvVWbpQSyAF90yS6CJE
	 vZnKqD7haMhvMHPk/Gdo4SDqpnLZLhVGOndG+rAj0Dwa7OLgEhclVnLXFeQu2xFzTf
	 ARjye3cXFm5zg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B0C3808236;
	Wed, 16 Dec 2026 16:31:49 +0000 (UTC)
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
Subject: Re: [GIT PULL] ARM: mvebu: dt64 for v7.5 (#1)
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743870814.1764740.7705375043073588753.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:48 +0000
References: <87a4mb3m4j.fsf@BLaptop.bootlin.com>
In-Reply-To: <87a4mb3m4j.fsf@BLaptop.bootlin.com>
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 11 Dec 2026 15:52:44 +0100 you wrote:
> Hi,
> 
> Here is the first pull request for dt64 for mvebu for v7.5.
> 
> Gregory
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] ARM: mvebu: dt64 for v7.5 (#1)
    https://git.kernel.org/soc/soc/c/aba9dcfbbb65

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



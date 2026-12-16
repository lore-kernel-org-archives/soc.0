Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457216;
	b=oN4wzdxHQxlruPmCT3GrRae/qjLikMehH7igKmYRSj6xaBHmo421BWd14GvQyGceYrLX
	 DUjgYBxgDYUHoUB9PYSau0dfUbkuRlQQVnZ5hTsrTq8OrL/nP4PAkXxjhpvV5n+dXmC6a
	 EUi8/QRzNCQnNxyOe5m7PE1LpNKrK6mNPKcbIwtLMdk213/Dw5jJZH0ort1Ci49voC3Sl
	 +CS7Pt5QjGLAEHsJ4dBTMLSfvDFd6fUgmRWPTtsc3ESZrEcnfoOR0JQhvBZ/dwScvo87m
	 f3JZM2tJlGoGgiKDQWoULHXolEAvU1J5p0fMeC6TtxLXj9h4N6Fs6vsy4mtMtMmRvsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457216;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=HYKeMkt9g+ZVIxhPkVbjJ+rlpWumdO8OZ6FpAubYuks=;
	b=zuS5I8b/h6Miqn+jnron8KmUWzaH07CaxncG1T0SWlYY50AM1UHHLk0LKA3Lf22O2gKQ
	 jT2/zoXs4MyBcLvcADNW/JDPExb04lM+By3JhXHFLeE5VVJZEuikJB+XpkYfalAqxLgDA
	 RtLUSOx9X3DOeEZmHpTMaFSMsK91G5MgBT+Zx2KaGdk+juQqhKMapf7b5I7Sk2KpwcnE8
	 vstSdil4Kbo68hbQcTNgSx8TCWPTRWAXskLZgABJOuCrw4j8++BQGQw4tpge/5pqe4HCU
	 TbyTzS7lt3zAq0z1pOgXhbmgQTmL8H4MrK6eqGnO21FHE7xLNDlxOyfCBaGsNq5DN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SYC6RNr/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E95606A693
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 21:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYC6RNr/
Received: by smtp.kernel.org (Postfix)
	id BD9CA1F01570; Wed, 16 Dec 2026 21:40:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A562A1F0156B;
	Wed, 16 Dec 2026 21:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457215;
	bh=HYKeMkt9g+ZVIxhPkVbjJ+rlpWumdO8OZ6FpAubYuks=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SYC6RNr/zgQhwX8CcPzeaYbTcDFM0UCHwOZzjRTiVVy1pLEFcEpakP5I7dPKEzyaN
	 Kg6f0Xj/Pvi+cf+8LW15u0/PxvlgLLmJftCPe54FQ7Ms5c5b6yznbOA0MAtVpjVb8S
	 Hjsyj1FNMvOhUnePJEBGbpCslQ0wKL8+XPL2pgsjkxv2YaYT+6TVweuYSozP4Ojp7I
	 /UV82Be9I1vZZg44LhE7Z/X3ErZO7KwqOdBHxIXVh14Dhx1OF8dlvZDsX1U84no3hy
	 sySsGQBWkEanuVAyl3EM025ssRVEvAGiCIzE619Hw4vHbT3QVyKaQ1DS05atFyPrpG
	 qWWaa3NY6BPxg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A7F3808236;
	Wed, 16 Dec 2026 21:40:15 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/2] Allwinner driver changes for 7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179745721414.1947054.13984691235305528078.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 21:40:14 +0000
References: <axroy3xDDCfHJRFT@home.wens.tw>
In-Reply-To: <axroy3xDDCfHJRFT@home.wens.tw>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 11 Dec 2026 02:00:43 +0800 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git tags/sunxi-drivers-for-7.5
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/2] Allwinner driver changes for 7.5
    https://git.kernel.org/soc/soc/c/a2ecc437f5af
  - [GIT,PULL,2/2] Allwinner device tree changes for 7.5
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



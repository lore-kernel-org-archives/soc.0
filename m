Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435031;
	b=VcLdCoCO2UkmDCEGba59iy0W86qrR5xUT5eMEqhyLFbw664YnhMoETs4r6Sis8F9VvT6
	 Wnk9o9f94HZlejuwu5DGdMv58kEud4JuJxTZcU1ghjqmAeu9HSeQ4u7/wWur2v3ZJLUSW
	 sF75mI3yqBEY3TcEvpw2NwaNp+VzLExdGDuBB7yom0l+KJRj/JrgX6gVlVnxcjnf2JRCq
	 EsYzvBI2vYJ5iDXHlcyJ/TNZm74kzcw7S7m1LTS6Ug9mFdv21lswvIGJUvUnrs+mLN0yu
	 4+2YnITd4s03Bd6nEndCjaCgCftJf9Fq9srV4vS7pXI5DIBj8kfIw6JSQH1OiGejf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435031;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=PhgZaSMD0fYgZ/Iy1et1SSmkI8BcQvY9rxTtvgq35S8=;
	b=GGk6Fsqt7t0Df9Q1BZ4Afhl1JSWAvCS1/NaUb1CZmeQuKte4H2vz+9Cy/JAPZPkjWq/d
	 VytRX2hS9PTz8nXbJcgUgfW6Ao9jjxYJ8lJLhcm701vf9NF0a2/UlpQznmUqa4QMXMk+B
	 5bVlDoARmPXNOUSIuVUyRz6nuWlxXaPcBv/dwrI56EaEUV8PzC5et7y3haNmKOLV2DsL+
	 vq2qeuPZXchXsv7k3DTWj2Ln6H5e5iX//f4xU/wHEo7DVKYPLnW8flCjNitxT6KMs96Pa
	 +ur6z2H+WgMiH622xqlJ/zvPw3G9ajX4w/BZHe49kwhEs9N0oBjeg7Kn2xiiEcTv8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rif4ytcx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6454E606A322
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rif4ytcx
Received: by smtp.kernel.org (Postfix)
	id 4504C1F0156D; Wed, 16 Dec 2026 15:30:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD181F01568;
	Wed, 16 Dec 2026 15:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435031;
	bh=PhgZaSMD0fYgZ/Iy1et1SSmkI8BcQvY9rxTtvgq35S8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Rif4ytcxy/Tjw+LDm9DpC3Xaz3T6isFn2JqmV3Ma61awNJRade0Gaet8+Vsarlxe3
	 fymMwi2PbBEsufZ0gDmdDNiqgxXyf5vyndbHC13g0kp9Y59uZimCCycbP/zKdoNAb3
	 ZmmoFE1wKUlghJ4FMyIojNy3JYPTdSN4qCQuxFDsq2yDt3LJ7mD1jvrRt9p5M3gxES
	 TkuusqHFzJd+Svfn77RgFr60varc8T5EtEArZdiDTaaqqYfF1Hslh3/mO1meDmAA91
	 NQN+7v617XbjycGxoRnXEzWfujEhNXPx6zx36I/I4zWJ1dkTKh20h7gm7996zQB6//
	 0vZHHgC/j8kFw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9CF3808236;
	Wed, 16 Dec 2026 15:30:31 +0000 (UTC)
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
Subject: Re: [GIT PULL] Rockchip 32bit arch changes for 7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743502964.1240647.10966612490560223938.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:29 +0000
References: <Ax_m1MJmSoi2YC0mVH7iUA@sntech.de>
In-Reply-To: <Ax_m1MJmSoi2YC0mVH7iUA@sntech.de>
To: =?utf-8?q?Heiko_St=C3=BCbner_=3Cheiko=40sntech=2Ede=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 16:48:57 +0100 you wrote:
> Hi soc maintainers,
> 
> please find below a collection one change for the Rockchip 32bit
> architecture code, that makes the SMP bringup nicer, while also solving
> an issue newer u-boots caused.
> 
> Please pull.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Rockchip 32bit arch changes for 7.5
    https://git.kernel.org/soc/soc/c/13800808c600

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



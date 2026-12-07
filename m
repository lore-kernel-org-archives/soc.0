Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677220;
	b=l8TiKV7mrxK1boV7Wbr0MNJ9zfuwVg/HijsW2zsHXC+2lu6SxeFChRfxAjt0VRz0OaXe
	 7gJbgXNMGr6wB/qnAG/TTkH0LQrjInVnwtoC2L1Udtv8MSOzskd0K5lBQ8RnqH6R0XdoA
	 D6cb5s/2SsWKH4/50QAZgz8gfNINr/V854Sv8Qe4hj76xNJj7reLzMDUVcM+JQ+RG8xsn
	 guxEqWBMcjlLKkAqjBcbdwq+hnulHwq78hd3TjWdN4SW26nq61jE2XV1O2uaKhX2jCZZA
	 HfdeLyknC5bO5YpO2KfGxavglEzxLddxG10lJxe8R37sWCuIAdBjil04+6ex7nRy6hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677220;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=SK9BzF4gO8t2JlNKRq3PZGh2NziMj7Kob8v7ZCOwLpU=;
	b=p6YAdvxaavj5Ex2lQBA/NYBy8AU78rCCaP7+2ryZ44MIVEO9mMMtmQd0pkpM/NcTjNs2
	 z5YxbRaJ5VGBlsAzjXbIEPPjubVBLh4sfDjAEQjiNyCCgZWcXMTyUHUbNkGtRT07EWmqo
	 KqmZOYF4x8+3vybxuWGr0NUX6o1JoaA7YgNFrMW5jKGmMU/ZnQw/nC+v3zQ0nNdCbI29+
	 85RajRQ+DeqdtcalTon4zD6kikPshCUNDfvRag4XmbFpR3P1cbWBhdWmdjX0eSghQCiou
	 m1BrANkoYxvEB6BRB9TUzaKV5mro2WGYjtByeT7eJ/8NtMEU2fq8jiwzx9eibnTbAdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHO+ZPF1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AC5606A339
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHO+ZPF1
Received: by smtp.kernel.org (Postfix)
	id B8FBF1F00A21; Mon,  7 Dec 2026 21:00:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A217E1F00A25;
	Mon,  7 Dec 2026 21:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677220;
	bh=SK9BzF4gO8t2JlNKRq3PZGh2NziMj7Kob8v7ZCOwLpU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PHO+ZPF1zy96bDndrREiQE2wQwiR1zcV56SoRznuVqaSwd2ZY+7BW9Z7wtfKptUVL
	 KZOaVZy5fKWT58uPgdlObl67QXfnGctC9ExQiYLAyU+pl3Yg8ltav7Bf9YCumFK5Kr
	 G+ayUkG9NyhD9jwlht2Y1OIiqrG1F/pxL/qx+EDIbaOXdzvEW2hDgtZWEkrkf6VDXA
	 eXgf1wd+nb0XWBh+u1riFfrbwkcWgueCKY4KM86gY+zVe9XiFkWGLfzW3Dw+rNFliB
	 Bius5u/wo2DRj0V5ONjNgOZhmJCfB8m+8krtpNmKRxVw9ylBxhKxRrSF8nzByusLZ9
	 M3c34YI/QFKQg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96DB8380044D;
	Mon,  7 Dec 2026 21:00:20 +0000 (UTC)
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
Subject: Re: [GIT PULL] TEE fix2 for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667721914.252489.6182646283490761997.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:19 +0000
References: <20261203075108.GA132277@rayden>
In-Reply-To: <20261203075108.GA132277@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 3 Dec 2026 08:51:08 +0100 you wrote:
> Hello soc maintainers,
> 
> Please pull this small fix for the TEE subsystem.
> 
> Thanks,
> Jens
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] TEE fix2 for v7.4
    https://git.kernel.org/soc/soc/c/05ba20cabde6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



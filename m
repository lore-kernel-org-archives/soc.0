Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438703;
	b=cYcPDY9j+LyIw576D9dkehy/5m7x/XPqHJjzg/YiTHqtJYULZEDf3/UGug0JofoEkK/t
	 Bw5CxD2Hc3EmihEnsGjEXfjKSc2IiEAq9RCNqTzGm9+5MJbFpnYeJ0fRTB4cSFMu94z6W
	 ascpJVV8YmmPV/ytRIlBTv0RqoZrbntepc2fHB800ZnNtdjfe3aebH0zd6qF0i8impR4H
	 78GDvJ+hdP/C4HKKcJF4kruYBhDTbDI6PEATvBBmw3w/lKRg2ntLkQ9+be+RocNy6D1cf
	 qoFRphPabP5lQVSSDkFPjp3xLQzHPScab+IKgN68+yxWVusrPzKhFNG75WX8a+BjY2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438703;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=pEJ5yInhLBzWiROLzYOV8JjNSASopMTNFMiefFe+Nik=;
	b=fMbBEjS1YyzVm1lsav4nHNJEiI6WnYh8CCOuFuaO0Gwar5u6hHc5UIGuBt6zbo3jMmP8
	 I2MLTKq7gp5N1j8mpzB71Q/GCAGdoo4z03uQP6sXTF8fZ6i41U97IhHm0nvW1cCxlH13v
	 HDJMcJy7dCopYmKQHeyLD40QxUxp9o8PFPHDMCYhkA+xTVA1kpy76YuGKDb7g725GWH+Y
	 9c6XmCdLc/CVIxb3rb9PcrU4xIq1rLxaHI3u/+bNbv45Ku+2F8EkiFmICOjrIkRf2ve4R
	 yY5VPeK5ZoViAweMP+mrUrCnwgIRGAwG9xvwa4kpAH71NlJ6zYDWl/peFu4GQk+YiKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6oISLUm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71C9606A320
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6oISLUm
Received: by smtp.kernel.org (Postfix)
	id BA7331F0156F; Wed, 16 Dec 2026 16:31:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F101F01562;
	Wed, 16 Dec 2026 16:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438703;
	bh=pEJ5yInhLBzWiROLzYOV8JjNSASopMTNFMiefFe+Nik=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=a6oISLUmyeYZfacxA3QaLG2cUzR4r8warmU6CVryOy6l8CAHsbIccV/NsmvLDdOno
	 YJVMKp4th7YZo7rmGKa1r4rEmtRFbo+aTLi1M3CUwt5rw0/jmX0qjoS/ybG5KM9mQD
	 fyp3u80a3mPWN+Hl9lp/sQy9AuWO/pY4pr1BcZm7LoKifHk6Fr2cO96TLxmY1j1Ut6
	 LzpYJwPH/M0izmlSfS0xRF75ZKZ1cF6UmNzrtOdudlvntD/g6pw/M4cGiZ8E6gWf1b
	 z/JTlgX4884LXDjFgWXWiUa5NYPgMlQ6Snwrgic2dtQXa8ln3RQj6hHoWSZwsY/eCm
	 bI5WOxmiLGN6A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B863808236;
	Wed, 16 Dec 2026 16:31:43 +0000 (UTC)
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
Subject: Re: [GIT PULL] ARM: vexpress: Updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743870214.1764740.2871996857121646086.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:42 +0000
References: <20261130155815.2036474-1-sudeep.holla@kernel.org>
In-Reply-To: <20261130155815.2036474-1-sudeep.holla@kernel.org>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon, 30 Nov 2026 15:58:13 +0000 you wrote:
> Hi ARM SoC Team,
> 
> Please pull !
> 
> Regards,
> Sudeep
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] ARM: vexpress: Updates for v7.5
    https://git.kernel.org/soc/soc/c/2f8f538728bf

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



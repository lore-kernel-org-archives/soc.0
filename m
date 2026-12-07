Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677230;
	b=kAhXuHHYEQfWVexzA0DA1hFNdaD6h+PWgeHqdrxQ58ry3p4GjHhj9BnioEvcPe3UpCKC
	 axIfgGTocDKFl3peRx7nDnII0Wmy+GPeCLyhTRcCncAKtq1szZQTY3Os4UbSLokLKNfeT
	 gUJt6ejpJUGBBG1Q7Ng3N0rfq1pSI9bJBYaEwpsOR8S4jOK/ZHfXycxqxumU1ym7FbaFI
	 JgqCmGaHvNvs/wyUUijIKNMymUXz/z31mYuoYL/40CEDSDZ66im+Zr0JzhiSRwRu7MWI/
	 ksmoJi6h2dj1GpmHhlSWvnR3sgoM0v1yMT9NWfK62PIq+xgHhFYSfrihKE6cyd8baYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677230;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=J4/Br/lJrGChNRRwcMG+EUH5qG6vWeTUVXllZK+G7jA=;
	b=dLmqtdqDh6Gc3gWHizAEe8ElANHZ47FARpya7ZSp/lXGAezOg/u4bHuTGsAbA5RvelW/
	 FCSg0sxdzoH2N7KZcu4cELBcGz1LwmzVI88bLgaIZpmCsgVGQrWxHKaFSRVOIUq/93qs0
	 NGchArk/aiEM5h6HldSDQq/L22yNbdPWmBAQyzjOlpIx8wXfCSU0nWtq8mCz+yYJI+pY6
	 1Wcqd5sJVrveOqrWDoX2goCV9IvI5+k0fF3pc4OYxndZ4eK1S96FFgK2JpraUwC/Xn1/x
	 nE71VKbPGFwTI+6I8ChOKMNzNfTpxlPuVBOors+82r9x3Te1E2iLW5Zxtvgo2f/weSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTS4sB9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9046606A689
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTS4sB9x
Received: by smtp.kernel.org (Postfix)
	id BB7951F00A1B; Mon,  7 Dec 2026 21:00:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4EEF1F00936;
	Mon,  7 Dec 2026 21:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677230;
	bh=J4/Br/lJrGChNRRwcMG+EUH5qG6vWeTUVXllZK+G7jA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CTS4sB9x0cthQ2SwVZxXLBnHbZOAMeIGNvBWmU/aQmgwABERo/PQ/u0kCOdMe8roY
	 3qVQFlmWB+lVLMNnU0KpWtoMHmyRxjnM0XstqNYR7qEnXrQPEDurjDo0swGry8QGxW
	 tRhvnJx0yVLrvm4Iumk0gku32a+Y8gQ+w0RlyP4iQvHcuAQ6LTuAL/E14GjQggNBsV
	 tptugp9wwsErypM7C9F6azWkox3VtD1TaHnWWkav1/ORpgg7oMIqO779mneRjbyJTg
	 xYtVq/GFxobSnAWx1kj5VuvUHX4CfweKPxU7yzxkUhxImiImqd0Vgapg/z8yO9YmW3
	 AVToa2TWqAkgA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BE0380044D;
	Mon,  7 Dec 2026 21:00:30 +0000 (UTC)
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
Subject: Re: [GIT PULL] QTEE fix for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667722914.252489.9141305922542758285.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:29 +0000
References: <20261127104759.GA2747365@rayden>
In-Reply-To: <20261127104759.GA2747365@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 27 Nov 2026 11:47:59 +0100 you wrote:
> Hello soc maintainers,
> 
> Please pull this small fix for the QTEE driver in the TEE subsystem.
> 
> Thanks,
> Jens
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] QTEE fix for v7.4
    https://git.kernel.org/soc/soc/c/435848f23dfb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



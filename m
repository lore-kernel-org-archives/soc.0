Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438693;
	b=ogdTJPTVp1giE/VK1DKSmvptxPvLdkxGueHf0Me+p5zRmvrSqEjabbnlJc7STP+8pkY8
	 1SBA+AKms6PmRHFMhvc6j5EgRnuZIjwzfKoQLwGjUfHR8g09P4feNLRFSiSScpzgPmq3B
	 /JutcdjzNNZpmESq0yDglLHu89Ic1LdrR2LYbCgNH2PhTf3wFpv6TCe4oZ96Lb9wVcpPg
	 vjud56l2g8CvKSf6c9WIWOmI2/i9tZTJ6KqZcykd0Dn2kUY9iq/QeJQuLDnF4smut6Iza
	 4zqwghbLwGFPG7raMlcQD+VMFvFSvEO760lLWErSmCsZWn7MRUnu80OtNaFEKWvTQkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438693;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=Ite9LcFxF4PcTsHg6kdb4LPFwZPiuX0orz7CLS2zxSg=;
	b=2gXqD61TPuKPqpsHiWPpSihHi/Lhuwu3XgtnqL84g5do5t7KKDjyoMz7kXCxMX8IuJNX
	 Q2V7VKty08CMK/EQWSJ04RuGUKuBGXlsQo1IzdjfRwasZI9yFSMAoIOsH7D5uAOvBi869
	 TE0FeuxUM1Jw1W2xRb7onUgc83xCh9DJFLqL0N4oael+bPVLD979OkM0hr62H+0i//ar1
	 JMM3BS4yFO4phPE8IJ5nWl7XONVR4wp2G0lPzgNWkPhOPNszogS/iZ7GmFRSNeD88yebB
	 6ulk3DA/Ee/fmF86UbcSi6PzmHn52QXrxn/IcwAIsy15dxxyeNFu9GK3foDA7IU9tlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cFZ/jK7q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE8F606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFZ/jK7q
Received: by smtp.kernel.org (Postfix)
	id 3DEF31F01562; Wed, 16 Dec 2026 16:31:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274D51F00936;
	Wed, 16 Dec 2026 16:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438693;
	bh=Ite9LcFxF4PcTsHg6kdb4LPFwZPiuX0orz7CLS2zxSg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cFZ/jK7q1AuuLehZTEg1l3YcvSNDn/rnL2INOporovxmq+XxSJosevHQocHkDfECr
	 4rWA6qmXlzQk+meFtwCQYW6EDtv1SwNSsNfJyeL9VwK1CR5rBJVZMwOHy68HQNFE91
	 PPalZt+LmEoCUnOdBKCoJOeKTHZ0scbAsAo0PN1vAKGbzqpX2NzU0wXjxBEt0Cq6Zu
	 a6SPQzenGw2ASjefnKNUSBsrqsnttLKZoLE29tD+oALTWAystoDIADyHBY1HU0W2/n
	 4le9gjlj8kl2bEcw2BifU2d5xt3rzfRy2qVVNyXwomIwu8yt1bKXT3iZhoZ6DLAL6V
	 Jns8nXQccJvjA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA8D3808236;
	Wed, 16 Dec 2026 16:31:33 +0000 (UTC)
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
Subject: Re: [GIT PULL] RISC-V T-HEAD devicetree changes for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743869164.1764740.12185631640383981227.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:31 +0000
References: <axKEFpB4qD-ReMkS@thelio>
In-Reply-To: <axKEFpB4qD-ReMkS@thelio>
To: Drew Fustini <fustini@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 4 Dec 2026 01:12:54 -0800 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/fustini/linux.git tags/thead-dt-for-v7.5
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] RISC-V T-HEAD devicetree changes for v7.5
    https://git.kernel.org/soc/soc/c/5470df2870be

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



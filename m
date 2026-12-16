Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435043;
	b=yAA0OFJl45tgSh6pNfBK2XDBcUoOrDlbkZ3MggFHl24IK2vKX+DbdDu6AV1fV7kJYkz9
	 ofL8dB9xXr3UoqkQ9Uf3gEZ209G7yHW/RzLa5Q3s0xiRp6/n1lk/5TE2O8SH6J4ru7aHy
	 p3/WQz8AuTgkYS+B456CzKHCdfO8tsNRMvRS1F8h1NQs5sCT9JmNm8AUuutF9IgwtKyCb
	 2/9J9XWjVruLm5b/jnCDLzPZkLxl7+SDzZ0JsyarH5F8SwKDkntUWXxibXSpS9+AfcQlX
	 ZQDgyR/h43VWijiQG/eVEZHqVmeYOn8vTFCDRa2SaA4NJbDIMkIKDFQsRVMteqx9Cnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435043;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=eBzKSrwZs8V9y/dqV8QQ+T4HQ4IMPgqNqRgApeHnLjA=;
	b=uNV868jA81+g8PGzQqaMIAX9OiC51XeMLj+oIKupRWmSlu1AfbkLI3pMXY2+olU4XBL8
	 DXLqpI/0wiGwC40ld+N+8LnW43CiFM4q4Dwou+iuV6PBycNTlCFpedC+ORKW0gqLAq/YH
	 KPC5AxsPJJJG0tjA7EvFA3758BrpvhCsS6+hQsiDM2fSNzfX7ZVMyaQRNiSB1gFenEnxl
	 nRlpomKpTMu79AXcSPJqzYxvqIk4txZAIJ/jH3pxMggcqlLMnRbJnlyznrcZazFBx09d4
	 XpkUyab+YTcqAQPsMoky0Q8nI+QY+BGmdcvlmtUqjVYFe8lOVwd3LyiLP76qOOuq5UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeyMXvoG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4E3606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeyMXvoG
Received: by smtp.kernel.org (Postfix)
	id 3F10A1F01566; Wed, 16 Dec 2026 15:30:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287F11F0156A;
	Wed, 16 Dec 2026 15:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435043;
	bh=eBzKSrwZs8V9y/dqV8QQ+T4HQ4IMPgqNqRgApeHnLjA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZeyMXvoG3zIH2nYiSHDfPUIUmgjzLhjo9POTSWZHk+M/ew0ckZlkXY933ypBJOi7z
	 up51DKT0bTX1CbEYuw6ca6jPBl9A93O3e7Ags/Cx3zDQPjMOMuD+FxFr6oerv+vlfH
	 Zj0gIQii5E/eJJj4Hic3dSzeVbau7Q6xSwOU06hOq3XlqV+rPPZnw/73Rqg6l448zf
	 896J0TAEzNPrEb7yhcjO554zWrCr4+rCpW/+KTe9XY5TftqpYJx60J6bO7P+GrVEdM
	 /4wCvcD1ZdJ5NM4A5jgH7u3eA44dko/rFTi9+DXmfS0W8K/GTkFdxuij1JAvXRjxiz
	 RriCUw5UknDSA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9303808236;
	Wed, 16 Dec 2026 15:30:43 +0000 (UTC)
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
Subject: Re: [GIT PULL 3/4] RISC-V config for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743504164.1240647.117349403644099346.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:41 +0000
References: <20261210-tusk-lifter-a0e659c563bf@spud>
In-Reply-To: <20261210-tusk-lifter-a0e659c563bf@spud>
To: Conor Dooley <conor@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 23:17:02 +0000 you wrote:
> Hey folks,
> 
> Another trivial one...
> 
> Cheers,
> Conor.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,3/4] RISC-V config for v7.5
    https://git.kernel.org/soc/soc/c/438a63b2d8ec

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



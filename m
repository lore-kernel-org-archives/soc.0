Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460214;
	b=VjMk9po6445tGS6eYzZ2yiFMrZGVCs0ZtiPYA2mWGEQNhqqXueAYzmngQ30B831LZRbw
	 pApfwsNjLfIeUc7Snot4Pjvzlwmgmo2ItO3q1PE9Ft5ZBJbbRS6crkWUTWT/XZDDnNZZa
	 5ZH3mV6mUABiru2jgwGArR3WJfkj/YyTBlICXl6HxMIr1dg5g3q0wRt2y3NKQT8yTuwaE
	 94xd+AzWPj5W2aG2tvLfdd8TpTN1GpdpRG/OuL2rvp2GjIMqidxVOh5sdLxweGdQrmt/G
	 WL+cmsRCu1HrsCtQu3sw+MzbyfEes+DstBe5k5Cl2r21Ge1hVmJe9Xe075yF7ZAEanQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460214;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=qEMEQS6rwIgoGuzWyjLzrXgbW7RYCYH0nxrF8vwi1Sw=;
	b=5L9a6d++6YgnIn3/cRGQNCUABhtXKFWTAHPaOHq7Gf+snQAOZwJFGFyysHG2CDIRU7bM
	 FGlKJS2HCJ8KQv9mr9/UreYXPltePRGQsHaz4C0eExkXBINCIHRNiEzWqgKofWSMrX1O8
	 bcQqS5l6sNs3uslgO3afLAfJENhJtnsQTXd7ET3qComXLHZtQsKXyNpZScomqEUuwpiWt
	 0k2PMaukm24dhuLRHaY7sR2eEAjiIqpPK78EWw8xgZQd2qaa4XDrizF6uUHsKiS+k2r+a
	 dg273tai24AbdMM4G32qxCiT+5z+UD0DsyRq/DEYnkHFnzvyMtXQkXg26kLWnPKVfLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTVTWdO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A20606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 22:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTVTWdO8
Received: by smtp.kernel.org (Postfix)
	id B57B11F0156A; Wed, 16 Dec 2026 22:30:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F1931F01567;
	Wed, 16 Dec 2026 22:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460213;
	bh=qEMEQS6rwIgoGuzWyjLzrXgbW7RYCYH0nxrF8vwi1Sw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VTVTWdO8JZz5uCXTVonGqBpyoBDOAX7EFqXVp99w+awrD0i4Rjl9HwVxsvIEBoeaw
	 deT45qaYAsdepXk/qB2Q+EpKMPYCPqSkAvowK/DbDtmOuCruKt8im+MnIog2SW1HNA
	 e7UQJCYHA6wfozSjw4FYNlnf5YnjpgOemsue8eoadyFx5pjSvPm7N4fIiLkYX1Otbg
	 o5Wn9RDqz6NvxD6QVsDI6swvkiHmeTduJM5zNqCkcjQGLd97TQDBnEGqvYAavgxjqS
	 GfjST/63hLQRxFIHn95+h0i2tyzKkyyQohZ8O/hK9NBN5MM6PGX0bZ12S1dXufmRh2
	 k9gKp6N2/BYZw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A333808236;
	Wed, 16 Dec 2026 22:30:13 +0000 (UTC)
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
Subject: Re: [GIT PULL] aspeed: First batch of arm64 devicetree changes for
 v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179746021214.1970262.3602239423969261407.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 22:30:12 +0000
References: 
 <16cef29f19d4844fa4817c7c05405a7b19fd34a6.camel@codeconstruct.com.au>
In-Reply-To: 
 <16cef29f19d4844fa4817c7c05405a7b19fd34a6.camel@codeconstruct.com.au>
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Sat, 12 Dec 2026 17:08:16 +1030 you wrote:
> Hello SoC maintainers,
> 
> A couple of updates for the AST2700 here, chiefly the EVB flash layout
> change to accommodate larger kernel FIT images. As discussed below, I
> feel this is less drastic than it might otherwise be as it's only the
> EVB that's affected, and better to tackle it sooner than later.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] aspeed: First batch of arm64 devicetree changes for v7.5
    https://git.kernel.org/soc/soc/c/e71272ea463e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



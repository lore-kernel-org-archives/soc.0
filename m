Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438711;
	b=TDof5yVcoR3IkuiAhTvJVBAKUlbr6DrXygxbFnN0GmyQWT0NjU0Vxy+tsrD2zUO2uok/
	 g3taC7j84OkWxKYYoVRPQf3WdqayzwbIxNhll3YRHSStFdzJi7iyVFvR1CdP+QHEj/3s6
	 nlG4jEGsBsDr/m2KM2wCPnfhs9VBuHMMH/MMHDniXZQ4LrCEerWn2/aXb1l7IdFxrl4sf
	 aiwR/AuLHxfPeIN6jjt0cQ/HbwI1UBgR08DGp77qyPXBO/TotRDS54GLXjaXeWTi3Zsoa
	 kGUisZt8hQq5K6hJRMX6xbF1a5tm7nepy10FqSS00icl/ZJfo29sgHhAmsAw11/j7rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438711;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=FnRkxd6oxgCahX17HhQJv2JFaJZDkP245bwnRrP8j7s=;
	b=b1QOH7CHlLhlaYzM2YEayk2CC9s8s0woBrbUmpdOjcSeFmMAhf5s143BvftPgfHPARSr
	 33jgBVc7z03aVc77UCL953Nj03i7g3NoY+Dtum9nPuAbX8YKC0PMZ0cyAJZ49ZRJ05zDL
	 MKv9WX2YipQR3KYfT1FZjw6+3krIalEdcdWVLuqChdvgUS/LJJ0AbJBn9vNqvi801nO0t
	 y+hflE/ZR5NSQDTW/oIHWMKK3bOw6aOZBPvy7wO/BB5k9J2jOmYHPznOF0bdjPEkmK4B0
	 9yxMD2kGa9eBHX6OErelNxRslLC863rPFk/ngiB5c+3HUIXJXOsBcFHjR2UoWewyv8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXQ9Kb1Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95839606A326
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXQ9Kb1Z
Received: by smtp.kernel.org (Postfix)
	id 3E0731F01572; Wed, 16 Dec 2026 16:31:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256F51F01567;
	Wed, 16 Dec 2026 16:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438711;
	bh=FnRkxd6oxgCahX17HhQJv2JFaJZDkP245bwnRrP8j7s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jXQ9Kb1ZgQkAUHD6dE+bLGu1yhJXONKPgs9zHbOaidmeDXs7ORPC46xZnvPqWqgbq
	 DYOPJys9Up22eSWTLyQhud6AxSm2rhGXj20bw++UF8bIO4JHh/MoyIsKlGwLWSE6vQ
	 uYIly8iuG33NiMGpCAMEZ/xHJA9tLRUMSEB8ddBamXA1pRZTvstcdB7SL65VgFn3dh
	 hoNmLh0nTFX42YXgLMS4LazC+vW71xZSS8i9+xfA8S8OFyFHaNk0yAJPlyLf0KshY1
	 KeYkxRf1yb9iyLTaRXa5WzZBhCk1pzQXp/F3RrZIRxwk9tIC7Y3wDhnNerZxCGXVEM
	 pbHm8K0iyZbYw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA433808236;
	Wed, 16 Dec 2026 16:31:51 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/7] dt-bindings: Changes for v7.5-rc1
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743870964.1764740.7975382759244697060.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:49 +0000
References: <20261207131120.1407443-1-thierry.reding@kernel.org>
In-Reply-To: <20261207131120.1407443-1-thierry.reding@kernel.org>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon,  7 Dec 2026 14:11:12 +0100 you wrote:
> From: Thierry Reding <thierry.reding@gmail.com>
> 
> Hi ARM SoC maintainers,
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/7] dt-bindings: Changes for v7.5-rc1
    https://git.kernel.org/soc/soc/c/112d4a36c472
  - [GIT,PULL,2/7] ARM: tegra: Core changes for v7.5-rc1
    (no matching commit)
  - [GIT,PULL,3/7] soc/tegra: Changes for v7.5-rc1
    (no matching commit)
  - [GIT,PULL,4/7] firmware: tegra: Changes for v7.5-rc1
    (no matching commit)
  - [GIT,PULL,5/7] ARM: tegra: Device tree changes for v7.5-rc1
    https://git.kernel.org/soc/soc/c/c0c9970d9927
  - [GIT,PULL,6/7] arm64: tegra: Changes for v7.5-rc1
    https://git.kernel.org/soc/soc/c/1e83776bcc94
  - [GIT,PULL,7/7] arm64: tegra: Default configuration changes for v7.5-rc1
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



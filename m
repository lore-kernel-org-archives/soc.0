Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438690;
	b=GHCNtdpXHsoGgPQzNAP8eZlzCS7+e3IkDxWzJ2gW6CxE1iIIyXM6wswMZFTpKAmocfSj
	 w+ouxhin1PUfPXjg3huss5nUuxTI/NeVX+Wjb8DY1Vm40Y0sVuRj5XklnmTTlWCTUHj/I
	 vybQb5x6zy+5u5dTu4/iRhlPnaV3JheG53J4Sfk4VaeUzg0GTbmv2gWpMplbYKFgqvSt9
	 1XDqPUVIphukFRb5kg1c0q/XNMIgBYAmbG+wVZbW3kH3rTmtCGWaq+exyoXFAE812WW8a
	 WHraYNqVpBBdM74h+25zwApiIAOQVF1kjLmFiJxDx9yQBgq4+bfUwhJ//yABe452ycw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438690;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=CkYPHjsHoTBYWwdXU/6BuKRSrC3dZfykNqFtGyfUkoE=;
	b=uBsGS7+15GCexjB8RoxxxKEnbk063wBAOLVKI4jXIokH6ZZI8DLbJgNefXWFpkzr3nZq
	 QnTqrYKd9k3OrOwNps7OqDJmNHbTpkmJupFIiR0AdKzBqUqVOvtjswCaopghW05Z4dUgV
	 KG5aR0CcLQx3IsVkvcZjQTNKXimzeE3lv9LbGbYwaZpws3U8bLYGCSVlLaZnde4Lr1af+
	 qpqvunI4Hc743wSNPQUKmJx7osUOvQg20p+oWgOGO+tlPTuG2+xSAJTt3q2hFTUq/VWzA
	 1qUpRPy/TU5tOZm3g2nI2kqdsuCZq/wRnurG+zrv1aUEZ4DIa8zyMTbC3BpU+PbuotQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7PSkbZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74936606A326
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7PSkbZC
Received: by smtp.kernel.org (Postfix)
	id 440001F01562; Wed, 16 Dec 2026 16:31:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8B01F00936;
	Wed, 16 Dec 2026 16:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438690;
	bh=CkYPHjsHoTBYWwdXU/6BuKRSrC3dZfykNqFtGyfUkoE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=M7PSkbZCAQ7+/kBmNpWKDs9ttHXVRIjY1SFjEUDejfuvRvGN0/9+q7iGF0BvPGmJV
	 vzn2e5ylJE04dGqM8RiUzdAENI0SSjc8WHo4C6SU6xzx2+wHsZsSU24HfN9dCDYlp8
	 Fmg1xW2cmk38CnGYijLL35oMFtw7XN2mSMdWaqtAMcLIx+/ggPCgQJYo0d33c//TvR
	 qVYP+/LYrsUIE3AaBn6iLhsrwBoRReJDdO+8GFAqkz5nKeyIsXR+F9LushzVUifDR0
	 GgMxqox7UlShGrLpf4geXeyk5UPkYYBXRxg69jZVX1XCpG2y82eMns/0GLemJKC1HW
	 sRTBwunIfp0Ig==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA4B3808236;
	Wed, 16 Dec 2026 16:31:30 +0000 (UTC)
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
Subject: Re: [GIT PULL] arm64: realtek: Device tree updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743868898.1764740.16734315637101530845.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:28 +0000
References: <20261207015536.3176338-1-eleanor.lin@realtek.com>
In-Reply-To: <20261207015536.3176338-1-eleanor.lin@realtek.com>
To: Yu-Chun Lin <eleanor.lin@realtek.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon, 7 Dec 2026 09:55:36 +0800 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/yu_chun/linux.git/ tags/realtek-dt-v7.5
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] arm64: realtek: Device tree updates for v7.5
    https://git.kernel.org/soc/soc/c/67cd7eb7ef21

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435045;
	b=QnEHaCfhfO4JSQcnxG0Zs2J5R2+2DX2gB/nasWr8J0sShLUaAREVr4tCFAttDpueLCOH
	 AJ/tfJc5a02aXzgrpBim4HCa9t3B0jHKFIngepHtf6gl/5+1gx6Dvd1j3e6AdGoVDlWoe
	 UENIdQxQpPzsIyuPqhXzUuOT7IsEQR1YR5uEip4B6JId/cD0MAnmsBYr3n3z8T0/oRuxY
	 MQRblbsvSSnSvelwhIKJbVfBhBsToeQHJapGYnU3BGFg3tWZBBdR21TBZG9ivCzYtS3YE
	 7PddBGUxTeZtDYRA/oeRagZx4pSQyje7yihgBeqU70WaNWGI+FKmTjgOnjk6rFj+kkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435045;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=6vwrJg3DGnIYzWk/vdcQV2Jl6zKltygYegb5fl4JrJE=;
	b=MHfrJgWe9Btc45OxzY1qunUGbDJjSvSAT6qLuvrq87bTBsAB3Upc2qoJEzBarRucTza/
	 pKwprIwm8O4YfYagph9XougF0jrAUP8b9FUpL4z7gKg1y/R42HWXaE4mF3vUO2I302EGI
	 P1grCBpZV3SwrwZJ2W3k157/ffprbwVTdgvlY8MBDQT/7j8IGvYKTAsdcpw2KSmFWQn03
	 FzA1nxKnhjgxvZS3FqJjYzzFAZvjw2LPpxnIRJatuucp3/YgphmovmK8lVO6SmxQIPQ4n
	 q3kjD+uCAO8r7Xik3kR8Iho56aij+dgyfoc1cITYDrCA/r0mHvkoehs09GH7QxJi42w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNoOmENa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B77606A329
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNoOmENa
Received: by smtp.kernel.org (Postfix)
	id CAA5E1F0156A; Wed, 16 Dec 2026 15:30:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B44FC1F01562;
	Wed, 16 Dec 2026 15:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435045;
	bh=6vwrJg3DGnIYzWk/vdcQV2Jl6zKltygYegb5fl4JrJE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZNoOmENa0ECtws4PUCY+3Qxt0onx4KrPjrHCwlefrDfNK1ZPZTyocbcD8ULyB/l6q
	 SnxuBny9QI0GIpeacdNW6+XlVhOehe852W2QGpVSg3KyIBQXGx2VCADvopJlOjUwyv
	 byLzNMckbrvWseE8sw779QX0yc2s5Kgh9ZsSdvwawhnoEMIgDPYnY/6AV1WPYJN2Us
	 fbfIcZh8Kfr1ZvOf4jhhIm1kQQ2UTBeUtnjxQLq14zvpcyH3nlu7RXIAaI7222Seq7
	 Ge+n0Uav0neUZsV8sjcvaZubti7NJHMKIiW4nSTUTziZTmhKtqSfapgiP+0us2EE5A
	 mFdxKaMVxfTQA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id A709D3808236;
	Wed, 16 Dec 2026 15:30:45 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/5] Broadcom defconfig changes for 7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743504439.1240647.11933475875783199697.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:44 +0000
References: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
In-Reply-To: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 15:50:16 -0800 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/defconfig
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/5] Broadcom defconfig changes for 7.5
    https://git.kernel.org/soc/soc/c/e1e4606fe5fe
  - [GIT,PULL,2/5] Broadcom devicetree changes for 7.5
    (no matching commit)
  - [GIT,PULL,3/5] Broadcom devicetree-arm64 changes for 7.5
    (no matching commit)
  - [GIT,PULL,4/5] Broadcom drivers changes for 7.5
    (no matching commit)
  - [GIT,PULL,5/5] Broadcom soc changes for 7.5
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



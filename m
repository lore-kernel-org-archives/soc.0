Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435034;
	b=1ntOeprsd9gkjBz0TXRXUn/5MKzJjy2UlNJrumejHPU3HHxR+GsrLGdOgFtw0le29WzE
	 kj5wo/nC9LpZBDZODzKqTxQ1C8pB9/K0l9/xHmpecYezzedCELtztyaoe2wsTlwTCiny1
	 9EU7PXIBq9V/Cqleg/lU9u3xRdwom4g7CqHzltUXME3qGrTzt3RvKK6TUC2fRBDILhzWk
	 8svLj2LHwcA4eYX39GM5LeOX6qLx1OrpfgZugjEemOnjZU+JcIRRYBM6ZnTbNLrDiSC+S
	 27ji+AOGgwhL3/NOzwCcl3g+YitJP/Oix/XjfMdDRZUuDXOgsGqHh3L20sqwCw3V+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435034;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=hjTBwlSkbS0dW+YzLzCX4ttOwrwnnPEA3X330FfSK3I=;
	b=LMGzmHcAenpSl0lLh6iauB98YjnGVy5spZfmTH0kWhXt/XpB6q0AmJWDzqENu+QoVK8P
	 6K9QvKS8xQyj4Mdi6iktxsA1eq4CRWPp7JcyRth9te5L/laxjiv7r3Ms4Kq9fyblIyZ70
	 f+ElSg1mWthpNRGqy9YQoB1MoYsxvdfpJvBhsYFM3kuvLArNKcFImwbTYux3c0z8B8+yu
	 guXMlyqdGklVNXaH4hpDX5s4WzwwMvF44a+qYHTetU0G6e7p43gmrouujrt4EoSfRWuP0
	 hZEoNIFu94D0wN71PdAwRbGA5lN+PgnBEBOshPmFaKileSc9yvbPyO1JsxQdoazZfPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hb0ViFL/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50048606A33C
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hb0ViFL/
Received: by smtp.kernel.org (Postfix)
	id 4205C1F0156B; Wed, 16 Dec 2026 15:30:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AA071F01568;
	Wed, 16 Dec 2026 15:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435034;
	bh=hjTBwlSkbS0dW+YzLzCX4ttOwrwnnPEA3X330FfSK3I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Hb0ViFL/whtTzVI5M7lwhSlQ8ImOZg353fazAQQUnrM79D9IMisQ8K6Mp/4ckY0rO
	 /Caht9hSG4j+wV7rSGKdbKOz3to2Ze0GeokuL6Xpcs8XqIZPs5WD4NM9IbIQ3YjISL
	 qqOirxsP5BqBqfgiXrc2wbM0g0MD+6qj5HlI76WTUfArTw7VjLw3+YmjEfSQKTKsWn
	 /IvwlE+5OCCzcQtqDjYXwf9LS4tL1GUVD52TyCYLvoYWbjqxyAU7dt8qXg8mKt3n4C
	 XyQTzLa1SszOHIAsVE520fHoLeil1O5GSlNhLKFH0Kgxe9QNcPo8VNNfCO5DVlf3k7
	 bW+JQbA4MwbvA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA283808236;
	Wed, 16 Dec 2026 15:30:34 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/2] arm64: dts: ti: k3: DT updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743503264.1240647.18068761719975258924.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:32 +0000
References: <69a38c12-9505-4e6b-a9da-86b993f2b05d@ti.com>
In-Reply-To: <69a38c12-9505-4e6b-a9da-86b993f2b05d@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 10 Dec 2026 07:04:26 +0000 you wrote:
> Hi ARM SoC Maintainers,
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/2] arm64: dts: ti: k3: DT updates for v7.5
    (no matching commit)
  - [GIT,PULL,2/2] arm64: defconfig: TI K3 defconfig updates for v7.4
    https://git.kernel.org/soc/soc/c/693416704bd4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



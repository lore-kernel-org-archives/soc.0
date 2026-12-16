Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435037;
	b=PfVy1reO+cOuNtx2/e5gHldU/OJtHOmyZDXAgm/YBQWHllZ7/ZztEdo/J5N5F0PE6+NR
	 EiLjpnyR+pImyzZ4+PFW2Z28qCI1zdVcyfCYLl2QHdGmKFUVVIi8OSZYDVaZZ4ZE/fiLk
	 hIqcbZCIx8ILAtafkjOh7f6RL4XpNzQ7yFAMagaahRrEQaHR1Vq6OUHaRyloaXmgy468s
	 0i+k83enSu0AWgpaH8pD63VLGr/88d9fgQn4201LcjyWkoDSb1a+/A9MuqraogMVlDX+N
	 1uPMuO1W3t5cX9XvdpJE+bj71WJTIob5AnoSd9Pgqf8weP3cRNCd+d3w/k103iWQ8Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435037;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=YUhTrGDRfhHHrH8x5Iv8Q9jyaJeK0MaH7KlVqgPjaG4=;
	b=ZG2duCUmHPpJQKOJfKWkcVLJ/pqQD2i9OYo2q29FI9/2R1T+de/kp2PK0NlSgSOr0Zki
	 o9LYDB5gVhYOrkcx7WDNhBii7bVrU1zxGe37FPBiATOOCSFvobWYci8Ssh8lzsMFvA8bg
	 0UqXAdtzDHdmOMRqvdp1R9GxEWK4SZF0a17IjnGTsSy5RuMwO3dmGOZZlyz7ALNXkAp+V
	 JAvR/x/Zy8upbUOSZSFAWJ0g/RbHkTU6ToR22/AUVxCAOG0Xo9dfiMYE21AMSG6GG6Ac+
	 T7kpRHggJGxaXX1Ki4FEM9eHJssoCK+X8GackXj0acF/eHXrbYSr54FVKNYFG+cuK5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1jPeFfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D21F606A32C
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1jPeFfE
Received: by smtp.kernel.org (Postfix)
	id 3F7AF1F01568; Wed, 16 Dec 2026 15:30:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279D71F01565;
	Wed, 16 Dec 2026 15:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435037;
	bh=YUhTrGDRfhHHrH8x5Iv8Q9jyaJeK0MaH7KlVqgPjaG4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=a1jPeFfEE3jrotsePvZk2PeWwhZOC0lr4JTSfO4X+wpK1ROfXVjPXwVhCuvRtW5qs
	 IXvjmPmPdBckiVCWUS8r3ttHMxf0hG/njx3Ko42zZ+q/kjYQxzUcV3Qfx+2PI+l9C2
	 ZtQXHmOYyexgEy9Sb23j8bufGSLpQidcchscQ4HknFJYESNbtgIlyTk8EpRy4NA0aQ
	 dzyMX3+huIbqBY3aXpeUALEJpGGbS2k+wLc+21OLafFK1CFcml2TE2Zyf+MwVppHFZ
	 X4CyYYCMcrTOl4bpRy84R5t+KoifteD/dkujn/+gB53zI3+/Hx/0WaHHrvBXwKVh4j
	 q28HvbkA+26IA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9703808236;
	Wed, 16 Dec 2026 15:30:37 +0000 (UTC)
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
Subject: Re: [GIT PULL] memory: drivers for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743503564.1240647.331043670769739666.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:35 +0000
References: <20261213144512.45253-2-krzk@kernel.org>
In-Reply-To: <20261213144512.45253-2-krzk@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Sun, 13 Dec 2026 15:45:11 +0100 you wrote:
> Hi Arnd and SoC folks,
> 
> All my commits were put on a branch based on v7.4-rc1 but Linus' tree got
> conflicting changes related to devm_kzalloc_obj causing conflicts. Therefore I
> back-merged v7.4-rc2 and solved the conflicts myself, so SoC tree merge should
> be conflictless and easy.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] memory: drivers for v7.5
    https://git.kernel.org/soc/soc/c/08c2006c9a7b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



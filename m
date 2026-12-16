Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460212;
	b=AuiWOl/CokP1UPycHxKqIEMTS3IVmqvZcq5aBSJL7Y3LC/9SmKR0BDya78wj1iOzNlhP
	 vTyWno91eYYmItia6sUbUQBtvWjI0Lm0t6Q6xFpN1O/Pq31M4WThfXqZUlCqdn5n7B3S7
	 X9loqlLQ/axCClf5i2oVFWrjb7olc04jz59TasB3d+A29hkmBvfuKU7U95cu7T+spbea2
	 GAwAtHkQnWISPZisvH5Q1UxN1OIrfP/is4t7gJA02KU9xnkN0u6D6tqOXbJ6i/vjeNmAK
	 zisrLWhjpR6tdN7uIltogsJ8S2CMwIBHozZNTgP25DUQ5qnEB8S+4yn44PeP6G0FiSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460212;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=hnV20csisWri3ptRLJxuTsB353hoXrrAJbGpTTYc92w=;
	b=oWQrbENucnb0ijd4TdWe6Iek7UzeXvATeUCGg+GNHFfCRoOX8o0R6CStUmQhLGIUIVGs
	 2IBprG+oyZN2eRKIjzikYT3LTZOWXfJH3+o3D11bkq16ceHk09PYzNjH1lkLj7D/Oc/KC
	 4+wGkR1ybbLj/5wdt8LJ2NlD8X2I/rK8m+a3eWSv10mP8113wn0f1iA5rXOdMwm5eMf2k
	 XD9flrLu1ZojcQx/g3Js5VdS6p148hKXtliXWO2mDgnmFQswPMB2BfjI1tcC7owJitjlI
	 JQ/PYcNIhBvhKxb32Jxo/N28CIrUukCxoSPl1FBWCvRb5h/YWZi9uRVcsILekBhV1WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7RBak1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91594606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 22:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7RBak1H
Received: by smtp.kernel.org (Postfix)
	id 3CF521F01569; Wed, 16 Dec 2026 22:30:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26C661F01567;
	Wed, 16 Dec 2026 22:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460212;
	bh=hnV20csisWri3ptRLJxuTsB353hoXrrAJbGpTTYc92w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=E7RBak1HTskFEnwBqc+bTwRO7CtPOEayqaj2xSgSeOCKm8vGWXvVSbiqG1e2PcoKr
	 ZJ+nignLa9Hz2e0JynnUxpqBErV3W6vs4Uf/hW5Yxpnfl7OalGd4PX2apzwgU3e6pV
	 KMj4XMvSaV1Vyo0bJtLiCWrq5eJNDg/dKG2kYTPbeN6KT+b0CunB0CgOHgCi6Rj00g
	 Ou5o5fK7yuRyLicHIjMX9xVo6RmFPeFDX6b0SPqVzM+qf9sDW98Lrn39R2Cl2q4gtQ
	 +OzYrzOZk96Jnw6LjY5rrytrNIAqOybbmr8XDcknvMqRl+gBmHSvxRkJzgk93gbu5i
	 6pmNMDe/V1Jdw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA003808236;
	Wed, 16 Dec 2026 22:30:12 +0000 (UTC)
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
Subject: Re: [PATCH] ARM: dts: ux500: Use the HASH1 peripheral clock for HASH1
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179746021064.1970262.6686681171853333822.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 22:30:10 +0000
References: <20261211-ux500-hash-fixes-v1-1-1a63b837b51d@kernel.org>
In-Reply-To: <20261211-ux500-hash-fixes-v1-1-1a63b837b51d@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: soc@kernel.org

Hello:

This patch was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 11 Dec 2026 21:43:40 +0100 you wrote:
> The hash accelerator at 0xa03c2000 is HASH1. The ST-Ericsson clock
> lookup assigns PRCC6 gate 4 to this instance. Gate 2 supplies HASH0.
> 
> With the HASH0 clock selected, DB8500 can return incorrect SHA-1 and
> SHA-256 digests, including HMAC, after unused clocks are disabled.
> Point the node at gate 4.
> 
> [...]

Here is the summary with links:
  - ARM: dts: ux500: Use the HASH1 peripheral clock for HASH1
    https://git.kernel.org/soc/soc/c/7610a7ce6b05

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



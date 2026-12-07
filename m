Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677219;
	b=RDkVrUUvUkcge1ieNj55L0Vza2olpktyiIOOxq43bIuvtbGG7cjrgkZhZ72S6sag8Tj8
	 vvEtl/oxqtR5IjMpFyd5wCVBMg/TBB9hi9+u7MIa5EHvn2S7q6PYuKEU3Hg/A/704jEJY
	 QTgyUymu0TH9eaznzMzl4hmSBdb5WMWa7+bIy0oaQpXmaPxnr7IqlreZtm+vHuEptwRo4
	 dGUxkhxgNMzmFQX++IqLIQz9hyZqTNIbu2RS7tdG2WEgHgDTJDVQVF+w9QVKPIa6oZFRF
	 ZOxA7Sby61IUPyBIRETsOfbPZeMNxrngKHWiaL1txsP0SuJ0/8Lb0GWHQ+RKE4iGMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677219;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=S1mO1LP7uWcU1c+Xt+O0BIjwCV5QyNGFdVtEoOLU33A=;
	b=WvA4AXwoPJ3vqYO0o2qd1wrBRSZUdxKVHIsZ7TN8x0xVYaxNxA+Lumwh0xzf+fzlWkVE
	 FX7iITjwsnhgEt879PAlpxDF89sLPMXp1HU1Wxm+2PYP1kjMgawcOX/Ulod7xgyJf+A2s
	 h5ZgRFKaXMOSNCq2RpUSukuYeaiwgARI1Hvl3RBuUNA8vDd8DvloPhN3/8P0h3WnP0F5l
	 99OzAW1pa5t/wNv0y6SpFKRSmrMmSGvWFuPsywH7YuyJUH5tHOGlEf1mIx4tDj2Vxi+t1
	 WM5WOmkr3+jajEGU47cVcaHETfkpzSLJUsYRk+P5w+xnfR3QayUqfTNx8Gn7LB8bkVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSwo6e+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C89606A6AE
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSwo6e+5
Received: by smtp.kernel.org (Postfix)
	id 3C6231F00A15; Mon,  7 Dec 2026 21:00:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251C81F0093B;
	Mon,  7 Dec 2026 21:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677219;
	bh=S1mO1LP7uWcU1c+Xt+O0BIjwCV5QyNGFdVtEoOLU33A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mSwo6e+588j6i5HHktiMzsBxf59xJbUrAvegWXkLjCbPb9jTPHAdtFoYk5fS2Epvu
	 7ujYi4WQajD+0aEfQBEPYY62RXk8ztr6fZkAd1s0gt4qN3HHONYw4jNt7tLDgtofTr
	 Werj/SKCPiH9krj+OD/c9ZEM2wshAqNn1/E/37X/MEnwFcxsOpRH8IwR9s86yfw37Z
	 LGxuAuXEup0JNKqZ5ZHm/eHd5NQQyOXLQ8rroasxZrlgXRIpZ2z/SDGEnx3NAsp9Hm
	 0xsirAuAw6c3NlOGCgiTAPgH6e3CWPvho+sbJRxGCdt80nhONXQI2PEqdZdqNWnChn
	 oOwGygBBdwlXw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C95D380044D;
	Mon,  7 Dec 2026 21:00:19 +0000 (UTC)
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
Subject: Re: [GIT PULL] OP-TEE fix for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667721764.252489.669984706374494205.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:17 +0000
References: <20261203084741.GA136796@rayden>
In-Reply-To: <20261203084741.GA136796@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 3 Dec 2026 09:47:41 +0100 you wrote:
> Hello soc maintainers,
> 
> Please pull this small fix for the OP-TEE driver.
> 
> Thanks,
> Jens
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] OP-TEE fix for v7.4
    https://git.kernel.org/soc/soc/c/b723dbb723f9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



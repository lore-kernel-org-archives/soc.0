Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460218;
	b=gSBWWcGM2YAH99yqjDTlnxFWBBtvTWlJ9BrRwJRZCC2qAKZPTcKX3Nq1U3OYY6D92qGe
	 JDLcCd6uaeRtWkvY3aDynH+2l6xkJ/EjGwuB+72RBayCv9mo++EKVd9GnJtnxbL7P7hAV
	 QEbesGEUxVWyULKV43+hA4TuqlPQgCM8/jAbp30b8VKVU1fRsyjO7RRN5GQFueuo8AWsY
	 45AtlSr+bpCcE5HqO23nwIJzq1Q2DfXbq5Bd8zs06NRRoUDAk4/kUzuQlSBak3z3SN+In
	 IWyEb+HeZDaKx7VpGzR8XaQe+7eaR0i/QVVo0br6n8TiG4haxYfc3X4sL1hE1ISjZUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460218;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=rLjwVj/skK/QGt5sOf/htEhp+bwlFkQCIejEbdJIrSw=;
	b=0qop+vWeVrgW2QsnDxWEQ1q3v5mh3/OUJXYVfL8zY2y74cAk8PwwlWsncPC91L7fTgV0
	 oa67pD1JDMn93TRAQUBBapZYE5exHB6XTqDFlBIoVBxQnifymR6YVjVRmsdB/1x/LBzcu
	 Gih2YL4olfGQ4eQXva5TmFHSlwKsew3R7/btqzsfzCoDlyJY4hd6pYEFFXq6JF2aciTIR
	 CZd6a2f2LrR3fHXtIyGl3ZzMd5NAeaz2r4lj1Swdz4GZPzdupE2Rrc12ovKo60FEBySkg
	 vfOBscMNA6SvgPk29B+9hSLTijvtkRd8Gfcmh8ohf3iXY1d4Ly7o5dFMqonWDRRDVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjAWaiir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941AD606A324
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 22:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjAWaiir
Received: by smtp.kernel.org (Postfix)
	id 3D0131F0156C; Wed, 16 Dec 2026 22:30:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265EF1F01569;
	Wed, 16 Dec 2026 22:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460218;
	bh=rLjwVj/skK/QGt5sOf/htEhp+bwlFkQCIejEbdJIrSw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PjAWaiirR+OT36s+kAyyhYWkBcPgOtJbltXBKU05y+tT3wY9j4ZvkTmbsbksPCJqf
	 nerwreXv9CEQElebCrfTMBY6sLPsNOtZ9RoDkrIcMVPQp3avB9FV3AItAIHAw5Qs6U
	 5IX0qb4OBK67yWE63JsIu3PlB/1YeFGgQsAGiSUk1ArQ8Ni3ETQRnnwamP9LuNzT+D
	 pI3j6E+y95P1M8DT5YmA1gUw8PhCSJ+MXhIa6cdakLUPuy8KHo9ysapBZhocR6uO/D
	 6PR9VyQYftHmsjSkiLma1b89o62uuBV7L56J3r6//bycGJ2va8eYK+APiJg4JRya4C
	 tQnGZ6JNEh2oQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C8BD3808236;
	Wed, 16 Dec 2026 22:30:18 +0000 (UTC)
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
Subject: Re: [GIT PULL] nuvoton: First batch of ARM devicetree changes for
 v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179746021664.1970262.5304561164326671926.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 22:30:16 +0000
References: 
 <a19015d03d889bffd20be3c6d02d0a24cd2cbcb2.camel@codeconstruct.com.au>
In-Reply-To: 
 <a19015d03d889bffd20be3c6d02d0a24cd2cbcb2.camel@codeconstruct.com.au>
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Sat, 12 Dec 2026 17:32:46 +1030 you wrote:
> Hello SoC maintainers,
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] nuvoton: First batch of ARM devicetree changes for v7.5
    https://git.kernel.org/soc/soc/c/c50e2a0c1a73

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438720;
	b=HTnc2wmhQapRsAlCTTsrsH1Z24VhF+lfiD3cBmxVnkEWwTYCJUFLO8XGEvP/Svf/lutv
	 ebhcngCRD2RvBb8yiFuzccZqf8IHdKGgFGQpsqrFYLol222un2kUVBLO5CbnwK5RWus6C
	 SAOLXjuuAuXeEHEWTnE1Xrg1mafexehsSFXetUQvqxtgTKPOVjRqD4TAvSs6NVDe/P9vF
	 Jyu1AI6iD91FrAe6TST/rz5oQ09npIsO71n7DaSqgSOS6zu6SU2ulPjw+F2JnDOz0YwRp
	 pDU+U/G16xFn/P3NU+PmTrgE2tDDfyrV6QVqU6it/Gq4Ch0GjMcrpuYYb/YmM2MNc9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438720;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=ET4PG5qYEzR1r3eY8ZIiwC4N3YUaBcwypVtyF14qiOE=;
	b=bMbVA0yLbH0pLABDHEeDqlBUCB05+YyyfAxNOPlk3mEEC985HPctSPl60P5mnWxXcBEV
	 EdX/92eRbAi+jd+FNVGlCRytV9c+ViKmNdz4yY8cS7XUjXNrbxhQQt2UlEHxf8pgJ+Lgc
	 lgB7KTX8Z33HwDaZ2g4FOk4R+5ELgCIp3tgYHswNXrWkutjeFGWmvkhrZamqU1jCpYPBE
	 1q+B2SWUfxSTelhaVU6mg9D+FPWw1mB20L2BGW9VNuh6HZr4ZSABEGNVT3dXpc4Mn6cKX
	 Va0GT/M8JApWuaVFhxraU0Q+JJRMMLFU3/OTvX+Fxhp3KEUd1O6GBTs8cGYv4kp8U3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j86oRUlW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81163606A32E
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j86oRUlW
Received: by smtp.kernel.org (Postfix)
	id 6FE111F01569; Wed, 16 Dec 2026 16:32:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54EB51F0156B;
	Wed, 16 Dec 2026 16:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438720;
	bh=ET4PG5qYEzR1r3eY8ZIiwC4N3YUaBcwypVtyF14qiOE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j86oRUlW5T8fltIDau/C+NVTpl8CqeOLjR8Ub+dFE8RQdU69EudfHyFhrlvIqwH8m
	 ctjAJlB7Yi+35QX8dNYyZRcsaeL0kSMFLeluOAoDRo8Aquy1Rpo6nEH/NI0eWpUHHO
	 qNc9esICnMdwnN5mGPbm4Q0Z5pM8i68YxU8cvxObAkkfhzmW0gc+HbzlfWMcfOH0p7
	 9oRSqaLKqu+0gW6ALxIiQfJlsh0wgeIf8iYXVT1R7C+TSlucMQIqliYEcoGGAuAUUQ
	 EACZZBlL8WdV3Nwi3LaS3KFEKsC+WHx+EfXN0j8D8JYFz3dm0F1o6w5virJ3XSRsrN
	 j7Hb/DZEvqc1A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9693808236;
	Wed, 16 Dec 2026 16:32:00 +0000 (UTC)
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
Subject: Re: [GIT PULL] RISC-V SpacemiT Devicetrees for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743871864.1764740.15383730235262074857.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:58 +0000
References: <20261209050003-KYC7716605@kernel.org>
In-Reply-To: <20261209050003-KYC7716605@kernel.org>
To: Yixun Lan <dlan@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Wed,  9 Dec 2026 05:09:16 +0000 you wrote:
> Hi SoC Maintainers,
> 
>    Please pull SpacemiT's DeviceTree changes for v7.5
> 
> Yixun Lan
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] RISC-V SpacemiT Devicetrees for v7.5
    https://git.kernel.org/soc/soc/c/d4938de14ae8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435040;
	b=gbbUiYUwPiBUyYYeL87O+O2st3TF35FE8hyRpNqG8PxeLbqjWh3xPXkiqDqTFm7qHBuk
	 b6YRInEwM/1B8w0T6IMN5gMk0ri7aqJktU9AoJgikog617UfYIFw9+FwH2KFQOgziWX/I
	 BQdztcipc1t8Ya8DFwlNdksr1WOlTTbcv6dCQNnu2ZAaTpr6ugM08nsrlYD/TLDmeZSOp
	 vSpO+LcjLDahdWhi50l0d3e0MbL0+B+SWebdZRY/afQw+KZwJlGU8WZlCEawlZau/iqTH
	 P4HgamLTU5k8LBSK4GHehI48J67GnO5N4my6KyziqMzK5OgWjtdmJSy9sgHXxmGeRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435040;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=7lonAXwdNbPAKYERTwcEaMUXAUfXN/QYvzOcdBR+k+g=;
	b=DXrz0lNXnOTnYRf4QIen398VwssNMkZO9tniW93fQUr0XfxlUp8ruTVXzWE8Uj0A3enw
	 Vv3xkwxsLG3y7Z+8lqAwtBa+1d/JfFAxbB8cbofoLFH5WBVjI4B6OVr3444whDPyif57i
	 SYvvgjNbvUXkNAl6iw9Wx1K4ofqjtSqF4d+Xe6vkzvei7w1LPjGT2rnmUMC9ZvOhs6XDd
	 J+GEDJlkGm52r0b0AXWjiegu1UPs7DYvtnFxKF5F8nTPQ2Q0t6gLKer2poEOZR3uZTaMS
	 6glBl6rPb7UoZnXa/iM0iAfxNdXdDJJKahNLf7VFglSU34vXETdtXERT98WhkEFVIwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jT9LJmrq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4FB606A320
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jT9LJmrq
Received: by smtp.kernel.org (Postfix)
	id 3DA9C1F01572; Wed, 16 Dec 2026 15:30:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B3D1F0156B;
	Wed, 16 Dec 2026 15:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435040;
	bh=7lonAXwdNbPAKYERTwcEaMUXAUfXN/QYvzOcdBR+k+g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jT9LJmrqgrPEP0IBVYJjtto8tSbKHprzSKOYD7EcWpG033ylMV4y4atVyLBcLGvRL
	 vrWX3AfosdGohbI6vZ93zHKTHM6EYFdjepCKx61PyrHt24du+QB9IiYbj0Np9W+tee
	 rQ/NVMPt18o+M8O3h/kVwlKkqggtZy+1hLOtdK88GCB1DZoPX/gA+vh1/f73lPqGNJ
	 8e/K1izBwrXI0xp3tfHvKT9YEZ0zZxA8wy0eiRmhhTFsL1cBHi/D1Tm+NOBDrXMcmO
	 dLIAD0eHfNW75amR6xyq+GfKJCrqDARsPBSxQlh6RwgE5IMTOQeuC1+sAhVpa68jEe
	 WU5TwlqGUOQHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9703808236;
	Wed, 16 Dec 2026 15:30:40 +0000 (UTC)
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
Subject: Re: [GIT PULL] firmware: arm: Updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743503864.1240647.5010136905786208724.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:38 +0000
References: <20261202102136.2959764-1-sudeep.holla@kernel.org>
In-Reply-To: <20261202102136.2959764-1-sudeep.holla@kernel.org>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Wed,  2 Dec 2026 10:21:28 +0000 you wrote:
> Hi ARM SoC Team,
> 
> Please pull !
> 
> Regards,
> Sudeep
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] firmware: arm: Updates for v7.5
    https://git.kernel.org/soc/soc/c/8eb9f0408e01

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435022;
	b=phjnnrJstVQTMA36U1BHb7dJB2r718z2/BmbD5ApltgqyJYeQ6RjxzgO+LxBhzwf/gl3
	 /SJpTvv9ltb1eedvvl3oaoDJ54zWKKWo6fvh+lmw4FTP/F0roWpKxFB09DgrI2n0j8KyW
	 QH/qR9zRmlDqu0JD6MFrCiaoDfiUHxeSiIeHmXzB7CNraNq9YzmWU0ThmKRaia3CnrFCJ
	 X7b8+bdKryN5j4Clq8Djbj6Z8UTYPWMctwxOsIKCPwWwaU+y88ASZxEjOEc7W9GXNaoNt
	 xmbdp7zpezmMh27JeRXuZTMbOvGHGj/3nZCm5QD1CQosGPBR/2qWipn2uQmaPB0Veeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435022;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=g5NT3I3yUiubpkzyatCO7yg2UiO2SlDmtLXgrGwJsTA=;
	b=AUTdjuirnL58kFoISWPsmZJBh2tGiCDngdFMenQiRYSbNdg8iy3k2iJTMEuecInMjDQE
	 QEOnlCOuKIXey2SqTOwi6o3nwmE6+5JyBL8KuAajEXjrYIPyO3YfDr3jK5rzTwI8opYLb
	 BCVvUgzTxl2JywexqJ0zHKRM5sjOoXkKPSNVVPdpoYih0Htdz7sBgtPhSNR1YifEYD6tL
	 OA9aCsO13Bo2Q5PBp80ICkZz5DCKeSaOGDSvvFBK5VeAYjx2pgZnFk3+kQgLg5m+yhCHh
	 QGyl/jqZHPWaoFwOhWXzLKEwuoEL1ms6+r31C1DCjNCDQNra+GjYySdJB5kritCngDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRMLoXmQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B499606A331
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRMLoXmQ
Received: by smtp.kernel.org (Postfix)
	id 3DC4F1F01567; Wed, 16 Dec 2026 15:30:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C111F00936;
	Wed, 16 Dec 2026 15:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435022;
	bh=g5NT3I3yUiubpkzyatCO7yg2UiO2SlDmtLXgrGwJsTA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kRMLoXmQwxyjXz48VjqpA6n3ewt4iUwohFiqZEQV+5yQK41vpW9GbOZx1l4lnBmnZ
	 pJtd4rkXkdnc7MJOOpTyP6nHPxw4Yj32pyOZM7MyGazuvF/hFofsBIgSM9zwMoMF5f
	 kb/h0c3aAbZLI5xX2NLgPoW5Vg0BL36pposLPalnH1f89ZQPng8E8vFlikAZSIyXa3
	 H3xRHjSea6vZg/u+djgWDqm+Azp31QolwRmaZKG0HiwZd7fL9yogD9eZpb92Dht/Kj
	 POMJkjiIo2vIb5QvH8yXBrkxikUsl3dDnFBKn04nSeCKzmVF9y1DHS62yEK6HqFZnK
	 bSnGez94OV7nA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA5C3808236;
	Wed, 16 Dec 2026 15:30:22 +0000 (UTC)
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
Subject: Re: [GIT PULL] OP-TEE update for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743502090.1240647.6863086349543444916.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:20 +0000
References: <20261203090653.GA138817@rayden>
In-Reply-To: <20261203090653.GA138817@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 3 Dec 2026 10:06:53 +0100 you wrote:
> Hello soc maintainers,
> 
> Please pull this patch to only build the SMC and FF-A code where supported.
> The OP-TEE driver is still only built for Arm, but that will change in a
> not too distant future. This is a respinn of [1] as requested.
> 
> [1] https://lore.kernel.org/op-tee/20261002145140.GA784348@rayden/
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] OP-TEE update for v7.5
    https://git.kernel.org/soc/soc/c/dc10b7d2f425

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



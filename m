Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430807;
	b=Zp3k0q9ZrJezs9tcFmXqpuwjkY2skRjeP7E5rkwBIybLeYm3o936E8wcc7xE61qxFBXv
	 Gg1T0VahbyWeaErDzAGYGj2/TPMMhiN/+2yr8BUUaSFm2KXa+/lkqgR9B2ypzfV2SvdFl
	 ceyDN2cmaEmT10p2svBbVjrY9+nPWCDFbI7fr98qP395UZUPcq7zJ43etoKMhqQO/ffE8
	 lsxPBRU8CAxpC182hL8r/FspJTLTRHsTkiKpmsocuMO2gZTCGuhSX2p5CIwbTMHiwhGoO
	 2+gwaKcWzTIcobk71aU0FOrJ6RGRUMSsa91N6jR4Zo/HkS51C0qFhdZ/R3ifVliQdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430807;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=0eX9gWh3FsrxXGlHVRLgbI0zrt2nz1aFwe1EsIM5+xo=;
	b=aPtPBKIuTV3zmPnNibFy1Q3z/hL6wmudMZg47vCStq1H6A4xuZHVIY0cN0ZPHGsf65F9
	 DKTlqMaRZ0xKcPJl/vrFv25vlTL9ujuSj2WPs3Lbvql3q+9KRqi9/BPIuP07pSmjUNwxu
	 pxDrnTp2v0xV+YnPwmUpoU37XWPEew4keRv5p6SevC+g8YzW/bKm/j1Gr5X/f/6jYwTuz
	 N+rCHVv/EG7Npdq+mMzB4OE3T28/u7l4WhaUCsF6nftNc9QYTPrIboGsh+2H5k9NqMgt4
	 hn5E/+EZDFFzLbIAKDVgEl6Pw2Tsw7Tsb4X6XTwnxflWQZ0BhIACsSZsWOGpX39wZXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMHLAnXB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C79606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 14:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMHLAnXB
Received: by smtp.kernel.org (Postfix)
	id 01B7F1F01568; Wed, 16 Dec 2026 14:20:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEBAC1F00936;
	Wed, 16 Dec 2026 14:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430806;
	bh=0eX9gWh3FsrxXGlHVRLgbI0zrt2nz1aFwe1EsIM5+xo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UMHLAnXB5uLzH8FOmzxi7UIyAfN9ObxBww4juD0AMJIdZsbL4AA7IeP7ZGLlw+ttv
	 ogDj/rE9Az8l+FA8dMKkWhTiX4Q878i7pzGQiq9dneDI18io3CWuQ5ADi6kVfGUjDk
	 AORtR4RG5B3o0Oj1tO8cWh4wKDkrj1IG8EAxJCLZ5yv5AiBTNmuAqkTydVfGm0vq+j
	 38F8bMxHUGYhm8fd6LocYuW47w6mkUg5QTtmN0UgfcZsbkjqFtrTZnJwAguSoUlvm8
	 2lS6w/EfNJ0NFyjJMhj/dUu0YYJ5g1Y2EHVkB2iAlkNR7LejWWKPi74tvH3SFMJ/Vu
	 XTtOBDWVp2zdQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B6F392EE0D;
	Wed, 16 Dec 2026 14:20:06 +0000 (UTC)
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
Subject: Re: [GIT PULL] ARM: mvebu: fixes for v7.4 (#1)
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743080564.1194160.10339948694521641102.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 14:20:05 +0000
References: <87fqw33mfl.fsf@BLaptop.bootlin.com>
In-Reply-To: <87fqw33mfl.fsf@BLaptop.bootlin.com>
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 11 Dec 2026 15:46:06 +0100 you wrote:
> Hi,
> 
> Here is the first pull request for fixes for mvebu for v7.4.
> 
> Gregory
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] ARM: mvebu: fixes for v7.4 (#1)
    https://git.kernel.org/soc/soc/c/f942d71bdf5f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



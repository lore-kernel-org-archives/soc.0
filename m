Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677218;
	b=cSLwMYh6R/N5kDKLjDwF1cy6BdSvPfPA9kZkgv4G/5fRJhvyxMOWNVK2M0P92XRlHbCw
	 xDPWKna7pJw0OXxcLtI4+uYtTdOrCLzxVsTD7ZRUYNf/1vr/d/2SvQc4LKyI0MOoic+G0
	 c/3QJ6V9oWedCDCtjqJ3MmLEoMDOOkmU2O/UzIW9jHY9a/pgIFdlvm4H+R3VFpyP/dMzq
	 mgUgvXQE1a5rY7dg6dzWpEEYAF2e0hoLsSVRH1d9CTGhMRMIBpmxmmseGPKQ2Xkr+WWIU
	 kvVyB6s9WH37gi6s2VNntzBtQpC66eo3qoevjx6FUNKtRpmaOYnppXLcS1dvH6oWDEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677218;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=caqwa4LJyT0dwDD9863cyfB9uUhwBWzkJDecL5L4ffk=;
	b=ZwoaVFJ/D6sfrDan/bSft/MzrHd2uqUngbVGRuzSKW0wUpcyqe8BPg7eSZ6kE8U6+9y+
	 Lja1ofh5Lvw+zvzDNXfIZFT6U2PBrOYnQ0jQ03CQAERXu7LTiin7VBecWaRQUi8oM8ZSu
	 Mip8NEpcWJBujBTuW4HkpG/Txt+OB8hYSvtBLlx9i+C0v+shmIY31Snwxw4uXsh8Fyjfz
	 kU0Zud7ouLNX0U+NB0GDx+hdEhflLLpDvDsruKfIkF4VpuVsLSuamAWiIukEeNkz5pMsw
	 4TpffzzRiapIpf+mHVPuwZA9+0yBryxAaMk6jbajtSP6otFx5gUO8ZeA+I4+RP2zSqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwtD8wxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F83606A687
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwtD8wxD
Received: by smtp.kernel.org (Postfix)
	id D27491F00ACC; Mon,  7 Dec 2026 21:00:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF61B1F00AC8;
	Mon,  7 Dec 2026 21:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677217;
	bh=caqwa4LJyT0dwDD9863cyfB9uUhwBWzkJDecL5L4ffk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RwtD8wxDpxvrcE3jF/fKQICTomfR6ouFS6rMiDTVxVRZmcFFEgdkFgplbZ8zUyEo9
	 /KOuARdhob4imeaUXpUSqMowj6qJH8raKKF0xWLEwhavbHvPY+h1i4m6Yh4xOSfStL
	 MnfL/FLlf+Mngdpfd1snXu9OlvEpylXoF5Mfo2WSzYBmIVfJ2NozkHvGtf1v8sekwu
	 Xzx/xNtgbQJF78k+kHHIvoQPYkruCIjTavIiYDYWAXiOQ2gTQt4t+EJFIV84ZzDFwt
	 ZAPXoi64/qkSvMWu/H7fXUmP+rNHcov2ErHP3AJmSntGSx0yQYX/CfMkWZf195nMzV
	 wPhqh3WkWu+bA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C28380044D;
	Mon,  7 Dec 2026 21:00:17 +0000 (UTC)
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
Subject: Re: [PATCH] pinctrl: spear: replace GPLv2 license headers with
 SPDX-License-Identifier
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667721614.252489.14671221503119127896.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:16 +0000
References: <20261206214649.216303-1-enelsonmoore@gmail.com>
In-Reply-To: <20261206214649.216303-1-enelsonmoore@gmail.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: soc@kernel.org

Hello:

This patch was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Sun,  6 Dec 2026 13:46:46 -0800 you wrote:
> Many files in drivers/pinctrl/spear contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> 
> [...]

Here is the summary with links:
  - pinctrl: spear: replace GPLv2 license headers with SPDX-License-Identifier
    https://git.kernel.org/soc/soc/c/e45a7566ae0c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



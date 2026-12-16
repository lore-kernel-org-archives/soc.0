Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435041;
	b=pLLYNPApPSihMCfiXhbZj2uHFAY1jz3UuKjnzlTD7ae52U+5odgsLQek9R2VuTTud52H
	 v7YQreVEF0cd+/NMRKSwFE3X3MblnW1dJopojk0lsaT92T1yCMwpP420ddiK2tKaeiBm0
	 NWAAQeTUFQbgplVBHVsejtvh/0uxINvza3DlX4IsRWm7El6huJO2qIzxgF0UE8deK5Uou
	 E51PMmhwvpnJyZs6TWuNDwkatOf54Z5XhMcbHN/nCbdgqj3913HgJE+qxhBBAlHmoYAoU
	 O6srIqXM2pPmcXcrAfjmvgqBiwRB9fUleviqig4o089GoM7DJm/n3ITTDRtQJknp5Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435041;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=dN3n70Imdma3OR9GH9youWHG0xdlG0ZcAucgRxQahPE=;
	b=q5ztx5xEEOZc1GqbaVPNg1RLPDIFQgHFS0GhxXsehUPLHVOQ5Uhe2zhMmmHP0QhE2J4F
	 PYqyor55CnAWUK0qzm6LihvLpFG8XcSBxR1/klcUZNl7I08iQcL+CO+KRK77+7fOVfmxN
	 JoFQzcnBYPt3B8SRsPMC1lM2qMU4Cino/F8UGgKLmzZBPfya3rZJW6wxgV6eKXzn65AKI
	 ppXYJ/QI/7zh4QvgBzbtnSmQ91ikmVtJPoj2aMqzoy8/Y/5xmAGjpyyUFPbKpfOaOeZ8s
	 Y9tXqwF07LD1RAd+BD1CMWcDJjOT79oPJSIL+HDa4FG6JXQQCc9q5Y6jN3SKXa4uQJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+E8urTc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5636606A327
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 15:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+E8urTc
Received: by smtp.kernel.org (Postfix)
	id B84231F01567; Wed, 16 Dec 2026 15:30:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A25EA1F00936;
	Wed, 16 Dec 2026 15:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435041;
	bh=dN3n70Imdma3OR9GH9youWHG0xdlG0ZcAucgRxQahPE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=f+E8urTcnAdEPkC1xz3gc0dnLa/KxpwyqleF6umD3bFH+e7JO9njwsSI2eBBGmbPL
	 wPH6aZF2xIuQknMRQXhkoP96YC6ZMlRh6Ei3wxn+3v+hY9+3XbwoQhj90H9EajZPHh
	 4VMJvuzwNsTW822Jwkc3+z7VbRdCac8WoEoUfJ/UQZZ0ii3B4XQuYCdq6yjUdFOzVw
	 2Bf7cW4gygp3n4o3rs7hMD/NKyDQdOzZkouafCsA7kYhs+VCfxGMaNf8wQ26iVbsT2
	 K9vVswsHk3aIkrHhQ1p8I1ZQ+EkFBH58Z93KQSav2PBPLZe66DMkx4CqjhMRsZ5b4x
	 3v7PsYvK6m69Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A833808236;
	Wed, 16 Dec 2026 15:30:41 +0000 (UTC)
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
Subject: Re: [GIT PULL] Amlogic drivers updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743504014.1240647.10141870570588982154.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 15:30:40 +0000
References: <beb42add-31de-4391-8a3c-572576942979@linaro.org>
In-Reply-To: <beb42add-31de-4391-8a3c-572576942979@linaro.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 4 Dec 2026 09:20:38 +0100 you wrote:
> Hi,
> 
> Here's drivers updates for Amlogic SoCs for v7.5, single fix for clk-measure
> and support loading the video decoder firmware via the secure monitor for the
> upcoming stateless video decoder driver.
> 
> Thanks,
> Neil
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Amlogic drivers updates for v7.5
    https://git.kernel.org/soc/soc/c/91edea794c9e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



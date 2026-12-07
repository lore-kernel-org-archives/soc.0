Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677239;
	b=rgvHjwjbivurqBSTh1b48YvwOMI2La2fUBS8HMM3wSGtv+voY1bqxvnDHVzYRoI1JWIo
	 BNTytylZarVtgblfVTtshu+cSuE+1asFDrGbEV6lUiudkfQBupK8XQIfpr2GEcZ8n0zNy
	 rD9d12whMdpHK/LaGya0D/IWyYIMGpEvgTtbWapXPnOIrvlBzaMt7/7BtpR1l5luIbd8I
	 FT0wgJ5D3EUd/4xysrQO43pG7MuR4DjNRtvy7LntPIA06GscigXamJz4u5Gw8dsB26bIS
	 ZCjnRDZTtg7bFuhXmn+/sgppfXK0SCNL3NO5cNzthr7Ref6csxuZTXZApcvMl+HjAsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677239;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=BJJQQ8SmVTKlpmtZsKIVymRlbJmV8+WuaOgJCbO7sgg=;
	b=CY224/wfddb4D+sGb6kWt0N+hHlogJy8l3oDaDwLQaJ68KsNXiwuQ25wLdiWTNP4LyAq
	 pLgPVG8G5PnDv820ft3kZvqIP85/6LVBysFE4ax7P4T0CrErj8+UKYjRwquaN4bPBauL9
	 BtkobS2+5kgf0dD3gbNdl51sMYMNWxpfXpLK0uiHMFD6cNHIUom4zO7Oqh2IXohS3xuhb
	 xCUUnMECWw7ZIUfJ58daj4V+c3xoOTEUPRsSdOCDwktIFjsAByZm3ImUJFwaMQ/NSRA0g
	 ZyoceALDQIpga4qUMTQt43x+qp+EgD2AQfoYWR0HySoyG3AbvzJUAzvQh2MjZElypgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJj18acx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DDA606A334
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJj18acx
Received: by smtp.kernel.org (Postfix)
	id B77241F00A14; Mon,  7 Dec 2026 21:00:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1EED1F0093B;
	Mon,  7 Dec 2026 21:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677239;
	bh=BJJQQ8SmVTKlpmtZsKIVymRlbJmV8+WuaOgJCbO7sgg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MJj18acxdA4DTM3IEdSAhG3aeBDUqaKHXxB2d48StMMUSWbl/CyMRzlcj6ygOF8GE
	 ulc05Jdd6K3iPyqiXm4mtzDokrdsLRre6GQe8f9zD14CBtEd9x5SQaslpL8E2XTcFR
	 PvQnF2bkOGxFfqAqf7AD80+Pyifx6uZKg1hNkVvrUDxp89iUNxwYEHoCZJifSSHo17
	 zSd416w4VgfoDGzDCFJdXExINAQuph3stLMqDmJl7FC0l/ee+u+kIyD/tVhi7e3FsG
	 BQuTEAFgk6RSr74/NvhwoHW5xc8fmQ+XuPbr+LVnChNNAdMqJx6j2i7zCcS1zjuKKC
	 ZFTFvlu46q6LQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A98380044D;
	Mon,  7 Dec 2026 21:00:39 +0000 (UTC)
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
Subject: Re: [GIT PULL] TEE fix3 for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667723814.252489.14356270528892800738.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:38 +0000
References: <20261203075722.GA132907@rayden>
In-Reply-To: <20261203075722.GA132907@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 3 Dec 2026 08:57:22 +0100 you wrote:
> Hello soc maintainers,
> 
> Please pull this other small fix for the TEE subsystem.
> 
> Thanks,
> Jens
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] TEE fix3 for v7.4
    https://git.kernel.org/soc/soc/c/60c084c2f6b3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



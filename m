Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438715;
	b=Z0FZtp/6BLkdc8xxZRfQnK7N2QTzgWm7KtpWkhUWtiI7MDzOT5yArSQ7el1XdvaD55G/
	 paPkmpF/j5dZmOA3FrigpoFmf304nSu7AUYpPLEwXCuAjqZDuhwO27UATG/YAwASem0nn
	 8kEwpGknDZEk92jsRhlXtL0PVLkbRcI6re0gbGhWboBeiKY+/vbuzrEgYdzp5PA/XXnGT
	 gBr8ET3ijMOv0vefF9oZ3PGE+8geXjhdQWxAD7gc0xsj583J2R/19dHldV6249Btb4cYw
	 oKQScBbp9kNr5lBW4oTYO6c8XLlOEQ2LiJhPuvma6ld2at69aMBxJfHWYyvvLLTKWMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438715;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=ZnqKM9V5WSMytyRT+LyWBWzkINVLiWgvcViuSuzkSCo=;
	b=E39RQ2rI/PTqRFii2kAYCRGDWFnf8q1eW13NotsYRCDhFMBeAIrwVM573JGPbXjndDY4
	 ZqmkV1/2FvVeTBcwKH7l1wBiL0fLLa6IUkynItdSYj66yMv8puDNX45+BAG1xzpNoTLQG
	 X531lvm1MLCCKyeeR7I0xPOBG7DeX0XWX+Za0kD7VESS8fMR1jHhuZikboW3P1Sc+I32v
	 yFmRRt/Lvcm1O8dQxVGmXs2h1giLSoBmuKaJxnfCC0s07oLONjgoynA4SXX3khRUKvfjx
	 RE+0Lcpmes82SUKmaWNvkcuwghjfKE6ZgMN2Iaqx4++LE9Zx0Ue6TtOEHKuXchzLieQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq9tpBYN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DC0606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq9tpBYN
Received: by smtp.kernel.org (Postfix)
	id BA1921F01568; Wed, 16 Dec 2026 16:31:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2EF01F01566;
	Wed, 16 Dec 2026 16:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438715;
	bh=ZnqKM9V5WSMytyRT+LyWBWzkINVLiWgvcViuSuzkSCo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Rq9tpBYNoo3h+aO2nVP1D217QwLQi2kmenMx8TUmubrw1B22eZH+GnhrAcRuu0XMM
	 phzILjBHVFaGdKJKgse35ZnDIg9aqABKjITihJYbuJggozLLvGxVatK4v++MwBVBAg
	 Ffd9bnDR7OCzzC9vxuLO9JDKAtiL1npBg4B9l7tSXaXfC2Qs6m+AZAab382j3RSdfP
	 S4hR4A/M6vDAJZ7KDmYGtJr0uyF4eFCXdQF+iPBIt3V0vTqBm4LCe2psBfkDtXvbA5
	 Y72cE3fHGjN6HqlQimgciIQdMCaxE2qVgyPcicVY63gVU00YiLNlOgec/mqqXINCIC
	 k+fkJqrNkTSyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A8A3808236;
	Wed, 16 Dec 2026 16:31:55 +0000 (UTC)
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
Subject: Re: [GIT PULL] Rockchip dts64 changes for 7.5 #2
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743871414.1764740.14552104578306812502.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:54 +0000
References: <xsEQq-QpSdeml0THAvavCQ@sntech.de>
In-Reply-To: <xsEQq-QpSdeml0THAvavCQ@sntech.de>
To: =?utf-8?q?Heiko_St=C3=BCbner_=3Cheiko=40sntech=2Ede=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Tue, 08 Dec 2026 11:34:06 +0100 you wrote:
> Hi soc maintainers,
> 
> please find below a 2nd part of Rockchip dt changes for arm64
> for the next merge window.
> 
> 
> Please pull.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Rockchip dts64 changes for 7.5 #2
    https://git.kernel.org/soc/soc/c/cda989fe944f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



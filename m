Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438692;
	b=Z812SYq16GqzzmTBrmn1TX9Eo+1SDZG6NITumvnI0STaaM4jybxNU34DoYrXQoTTSYq5
	 IRG1/6KoUz3S/q7XCEYwh6y9uYkXVYV8C6RXM3BruwLn8AIP2S+ujaNbkHQGuEIEGjRMv
	 4Uw1k1H0u47VnNmc+7D8EOc6yjC7P9QRVhi4hHzo5Vxunl0/96B99x4V67Ic7YYghsMZ0
	 +ffa2HDfP762MbOrONlVZZZszFsUL6S6QO2d4Mpv5LvRCaY4tgqA7ogfSO2+v9wx4cgXY
	 pOBoOmlp6ffT5W7Tp/cbcyF9CdslbBpBbzVZT4fxSU/zXrD7GeB6XMXEyEJKppFTpsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438692;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=tCCecogb7Np+B/QpEKZ+XGf+lJMm4DmCpBoZZQRjTB0=;
	b=srqzZT0MLGTcT1P2BXiL3FthThw60OwoanmGxjVW/opj7eOIHNoBuGumbaadFBwdgpXP
	 BG7YrzkEES6anQScukQLfEa98CMNzRZ5dWxjWI47uh44WQop85JcDAe8vakyHpvPOWa1s
	 od/zwE5LTgAi3sStmzhO00acOdkGPaB6Iaqa/POWWqXRbPFuRJXsbZ3VzhySBeg2B/kFM
	 JJStWf+aruxEQChuhZhiRbTqNGMe6S2rOrNQ1JFVcC1sWbQo8GB0RnwHkVaNj4IK1rXYb
	 OLov79J2cwS0hknzeSnuucKZuql0YrOm7BpQY/TollKelduwo0K4xjmcWhFhE3CnDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOBkDJTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BDD606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOBkDJTh
Received: by smtp.kernel.org (Postfix)
	id B65721F0156A; Wed, 16 Dec 2026 16:31:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00631F00936;
	Wed, 16 Dec 2026 16:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438691;
	bh=tCCecogb7Np+B/QpEKZ+XGf+lJMm4DmCpBoZZQRjTB0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dOBkDJThg0YSqg3Sg7ADXiqik9qOcgZUAqLuvFXOIvYnWuabKs3tKffpVz2tfiiN3
	 Nsws19+AL9qRURACkxrJVILfmA6n2a9jLih8INlIxehRaBJsWK1W+cx/eCVGKOdoVN
	 H199dhk4nnKMmaEA1MWJ0FoVb06kOQpHZRpfj0WwT2IZbm+Go4w+RbPIkwkTBOfjtP
	 Qw9ktHrlNtZsp5RXJdjcspmEvND8DsV6rX4D7JKrkKAGZn3rD6pXnN9D07DBf6U1/1
	 n7OL3LemT3oI99oF7GuX2Wj0RtmdPCdMGxfd2igWk/faU/CtNO30e3XTxqSrZy1rP6
	 vx8mKlsMYDW7g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96CAC3808236;
	Wed, 16 Dec 2026 16:31:31 +0000 (UTC)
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
Subject: Re: [GIT PULL] amlogic ARM64 DT updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743869014.1764740.7754622558226711705.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:30 +0000
References: <f4f3f78c-dadc-45e2-933f-061d5c21b17b@linaro.org>
In-Reply-To: <f4f3f78c-dadc-45e2-933f-061d5c21b17b@linaro.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Fri, 4 Dec 2026 09:25:15 +0100 you wrote:
> Hi,
> 
> Here's the Amlogic ARM64 DT changes for v7.5, supporting 2 new boards: Khadas VIM 5
> & Xiaomi Mi Box 4, fixing ranges to periphs pinctrl node, adding cooling support for
> the Khadas VIM4, adding RTC and fan tachometer to the Odroid HC4, and properly getting
> the Ethernet MAC from eFUSe and fix the LEF properties for the Odroid C2.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] amlogic ARM64 DT updates for v7.5
    https://git.kernel.org/soc/soc/c/0b7e67b0651f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



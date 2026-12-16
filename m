Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438721;
	b=0k91mumtwqG46vPmUCCjgVjKI6K5LLIAxALxeEUInLSg4b8gTbTkaDmJ4FuoAZVRLIdY
	 twqDPUYeFKZ0tKiR9frJacLYdXuRe8wspIKL60iVFn1TlKCbzvd8OsUByCcuzgK3ITqCG
	 O4c2DlvYu+gFdFI/2uXpyEOvT9WBsXQ783F9zZMaO7ZvNwmD3uYlpBzJeKhTcuXwEBIjm
	 7cXWMqD7eHyFwyu130rM/D9HXI9JoxyfUyvgEP7Uje+zjWuJS/+6g4jNoibntnDsYAB5z
	 essB8l1Cp0JEXK/oiBgJKYJU6P+MNz26x5ffNTyevTNa3E+YdQpBPiOD7IL/kNDovKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438721;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=KKqc8+8sd6dYSsFGEhtW1sOgLFT1TSifgfGxowNO9Ec=;
	b=1crbFMoEndxjAuJh6G02ZmcmexsTP8ufgIDolO3VLHgYHLxcZkNL0hcJ0dRsc+6dIMXP
	 6ryOVRTRYMg1ZPjowhSHU4E5+QOubymSwYCSLXcGT9ZbzESEPK2bYFS8iqjO95FtwnPd2
	 X4h5jBx9Ovwy/e+migeEkmnL6Iwbe7qz28beSkJN/8E9Awn3Jv95WJdwwLU9J85JMBkvZ
	 DjmO3FMcos1qrkjHsrNCHk1YpuqVdhEsAOpVPLp5pPk3gj21f5sYBu3byrNhW71D4uQM3
	 jVu5o6OQYfwbfvDYhsI5anc3XJA+GZtefO4Foyic5eM+JelmG6f1RnlkgH+Y0Q5YSFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQA8nLBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCC5606A320
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQA8nLBb
Received: by smtp.kernel.org (Postfix)
	id C127C1F01566; Wed, 16 Dec 2026 16:32:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAD9F1F00936;
	Wed, 16 Dec 2026 16:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438721;
	bh=KKqc8+8sd6dYSsFGEhtW1sOgLFT1TSifgfGxowNO9Ec=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lQA8nLBbN24iLxJudjcSuczVYRBQoBmIqbqvOSmIFjk7koGKH7871uUq4CNEE24SO
	 4md8U4TboknqZtQa3jsXIg6a0fG6kJMuzJMneSGGFUA1LUem9cRbv717Pk4WNTkyi+
	 i94zd0ihpoKnn6pgz9wgHRN7hZ9qyUEHwkFaqAhgQNAnWoZwtWbvtUq6gQlPWVCeAb
	 cYSZri5vNeuJ5iHAm8ziTR1YoMdSLPGMIorgN8E89bFxGu0zC4PajgIO0X/ADpGkW9
	 z8Ff6hUK0LsKTIEb5rWDPfmgYpfV3DyZnx0WZhf5I2xJ6fA3lAL6T7qDoL3EqfR1EY
	 PF/IdT5RKGgnw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96CBE3808236;
	Wed, 16 Dec 2026 16:32:01 +0000 (UTC)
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
Subject: Re: [GIT PULL] arm: AMD/Xilinx DT changes for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743872014.1764740.13407450821782087968.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:32:00 +0000
References: 
 <CAHTX3d+b3TLG=UaCNC+UJUHYWKirk6mUmsUbo-DxtocoFy7+qQ@mail.gmail.com>
In-Reply-To: 
 <CAHTX3d+b3TLG=UaCNC+UJUHYWKirk6mUmsUbo-DxtocoFy7+qQ@mail.gmail.com>
To: Michal Simek <monstr@monstr.eu>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon, 7 Dec 2026 16:18:47 +0100 you wrote:
> Hi,
> 
> please pull these DT changes to your tree. It is arm32 and arm64
> together. If you want me to split it to two
> pull requests please let me know.
> 
> Thanks,
> Michal
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] arm: AMD/Xilinx DT changes for v7.5
    https://git.kernel.org/soc/soc/c/d0e4277c7886

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



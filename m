Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677213;
	b=Gr+AfW886OYFHutUuyXNTYJzzNWhvue3cJCmhhJxQ9xwFUacROnGAXVoA+5cvpiWgZyY
	 tDXO66oY9o8zAs4Tr/Ct0X3pLUiCqBnSS1n6EADnbJ0yG/hV90oGBzBsrF8WCsAuAzMSj
	 jIkwhbBbREma+Vf9k6Rei74e5ALJX0bQ9aUlGyjO4NlBCwSRQ802C5PlKUZIP/brrlVUn
	 iVEsFZn3a/p2NiaYLShWZkB8dQnQ/7SuDIluTzOuj0h2XrgENs47AEIXaeVuWdFxQqwHj
	 /R2hRZMuek/Jfj/U0fvnQhDxuEzLN9MX6LUZ79ql2hiVK1JoWEMr5BWLb+9HImoubZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677213;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=v6k00sb/g0ylQ6YNijUtdvnr5TztMqG+cxkbVVhWc1k=;
	b=JQ2Baxjj6GthCcNKX46CEdFaNsJvPzB5xJZkJtJmAm5q9e+AYiBWsUAujCAua1t5CQX5
	 HfToUFoj+6DRBDAg1nNMfI6SXWEp7K+8KLBBB0TG+LpAUwClUZzkf3Ih0o2TutGJnDTJ/
	 JOHmkBkpi5YD0X1lO2BI0hGnpNmRbvw8zU4IlSfB5It7zzbORNu5u3TR4kuaRHO5us9bp
	 ItSRHd2Iy26qEqhj6oJ4sRcPiOS2RzQA0JyR0ZplNKRmJvwrA4TmoDoD0fd0KSgMbdvsb
	 2EVMDPH2YXBCHdWBaWWGk/rTl4CFUKuR4EB6nW8juRNDms35zOKOAnJmfRkz/C1ek8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6FlXEIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87217606A68A
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6FlXEIG
Received: by smtp.kernel.org (Postfix)
	id 795EB1F00A14; Mon,  7 Dec 2026 21:00:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D151F00936;
	Mon,  7 Dec 2026 21:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677213;
	bh=v6k00sb/g0ylQ6YNijUtdvnr5TztMqG+cxkbVVhWc1k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L6FlXEIGKXwwTZ3KBllxWGbGL7prQ1WSRKwWjtZPv/CPUXop4l629JV5DDQHdAR0I
	 xA3N6KJ8f8PutDReeFoEblSErK+DPQBCowLfmskGCaB4br9vsAjzZyuTAEqGFlJD9T
	 L3u2wj1lsKHyNvjS1l2s1vLfZIBXr/31SMdvDPdkgCM2Niir7Ae1DwsEUzQ6fA/p4p
	 +uOAFYpH0HCtGtAyTGTClZk1JQJWjjK6qlqgNrBINYBWHJtgljU6teU41vbg/sO4Kj
	 2yS2DUx6vyeDA/wW47oj+JvXtzQUuMCSDQR2eKMHfJOQBdAim35vphE1SZZyZ/4/mY
	 4RMKbqm51RrLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A56380044D;
	Mon,  7 Dec 2026 21:00:13 +0000 (UTC)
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
Subject: Re: [GIT PULL] Qualcomm Arm64 DeviceTree fixes for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667721189.252489.16257084024353127858.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:11 +0000
References: <20261126193202.6214-1-andersson@kernel.org>
In-Reply-To: <20261126193202.6214-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 26 Nov 2026 20:32:01 +0100 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-fixes-for-7.4
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Qualcomm Arm64 DeviceTree fixes for v7.4
    https://git.kernel.org/soc/soc/c/d60beea5799b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



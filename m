Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438695;
	b=2omPjcuU+lGfK8IHmIPMtUnROhyi6BjALf8cCgt+M84Q7pJMQiWgJUIqjIeg/tHiOCm4
	 udD7XATINSOwymnN4wrF+qb4smVFbUdvIF3w01FTBiFcUxDtm6GkYTzONkSY0YIpyh6UY
	 Gj18nGArzf+4ils7CVu/iQJsa9V5LlLVWek49EYXn2kA7tLSjENTUU2QHhBDyaWK2Z8xI
	 3vr7ALOhfD+wZgJ9ggjTedVlWhDG/wdhTEFXvIV2jAGQRc4PiHZlBrBjKGRQzZXoa6jg/
	 Aq/qa8Yjmt0/CbOhs0OFLXGvY2XtPWKkh843jfDSZ3D63Zi0Blv0Wv5Tf8mGp1pWMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438695;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=rOY6qkZbMYcIdJV3INGdsnUxHoWH5+71ji9CKdW3b6g=;
	b=yiObaSh6GDA8IFpfZ1y9GMo7vAnE1Lyn3KEDGutzAfk/x33a1Nlyp6qP3kzEgLrxIKo5
	 SGhum/0YwktJKqp3hSNGBV45ZPMsJ7EFYSFqZqIPEHhBhNcsxHy4rp29Hc7sJR/P+MdD8
	 JYbi+WPbHlUbjzggbyy4J7J62FiBFe9sbBOmMRhiLoDeyh4G3hxk4hwNcF/S2RClS0d3m
	 ZnVhIkeDY238sJYuGYBuwu73C4W/uCjMfM0t07Tt8T7/yTDE8Yup/vpcfBqRIRYbsicdW
	 8FUp/SOAYzCmi690eeFABM8I7buIq6re3uEikyfmllFy2gmXUAcnd+E4hRpRdjhiZCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApVCeNxE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E274B606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApVCeNxE
Received: by smtp.kernel.org (Postfix)
	id BBF7D1F0156A; Wed, 16 Dec 2026 16:31:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3CA91F01562;
	Wed, 16 Dec 2026 16:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438694;
	bh=rOY6qkZbMYcIdJV3INGdsnUxHoWH5+71ji9CKdW3b6g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ApVCeNxEy5A94Pn0KWIsMjAHS+yzs3nQ2K4WF8mQgSVl4NxTjGhzEavzhFcZZEvwp
	 YB90fY1xDYn5cjQLB+3O3K54DN9yPPQIoHum1fsD0/j1ywuL+4re/Kk4MXqMjhgl5O
	 bmaLLiqYMz3FKr0KPme4DGR2AW9Hkgf4DLvmEYTI7iqq1zGRsl1WuJyHfH/3NtKViG
	 CVsoWJBpWA9ztIe3SVDkSPTDT8I5GZAEqbN7GXg3HtZwK8a63NqqlYus6WiuKEu7Zb
	 K2gyBhpbXLqRBvPbyoh6RO4Nr311cSbIlCUoBRkr5Q426mdLYfFIqzYYKaldiP4bpF
	 7y4OonmlG1lVQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AD63808236;
	Wed, 16 Dec 2026 16:31:34 +0000 (UTC)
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
Subject: Re: [GIT PULL 1/3] samsung: drivers for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743869314.1764740.5805642295134521526.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 16:31:33 +0000
References: <20261203152537.145637-4-krzk@kernel.org>
In-Reply-To: <20261203152537.145637-4-krzk@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Thu,  3 Dec 2026 16:25:35 +0100 you wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git tags/samsung-drivers-7.5
> 
> [...]

Here is the summary with links:
  - [GIT,PULL,1/3] samsung: drivers for v7.5
    (no matching commit)
  - [GIT,PULL,2/3] arm64: dts: samsung: for v7.5
    https://git.kernel.org/soc/soc/c/6838fa524547
  - [GIT,PULL,3/3] ARM: dts: samsung: for v7.5
    https://git.kernel.org/soc/soc/c/2ca0c9c30bb7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


